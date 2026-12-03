/*!
 * RGMMIDI — Standard MIDI File (.mid) 인코더/파서
 * ---------------------------------------------------------------
 * 외부에서 받은 .mid 파일을 그대로 열어 트랙별로 나눠 재생하고,
 * 앱에서 만든 곡을 .mid 로 내보낼 수 있게 하는 최소 구현입니다.
 * (SMF format 0/1 읽기, format 1 쓰기, PPQ 480)
 */
(function (root, factory) {
  var api = factory();
  if (typeof module === "object" && module.exports) module.exports = api;
  else root.RGMMIDI = api;
})(typeof self !== "undefined" ? self : this, function () {
  "use strict";

  var PPQ = 480;

  /* ---------------------------------------------------------------- utils */

  function vlq(value) {
    var buffer = value & 0x7f;
    var out = [];
    while ((value >>= 7)) {
      buffer <<= 8;
      buffer |= (value & 0x7f) | 0x80;
    }
    for (;;) {
      out.push(buffer & 0xff);
      if (buffer & 0x80) buffer >>= 8;
      else break;
    }
    return out;
  }

  function readVlq(bytes, pos) {
    var value = 0;
    var b;
    do {
      b = bytes[pos++];
      value = (value << 7) | (b & 0x7f);
      if (b === undefined) throw new Error("MIDI: 파일이 잘렸습니다 (VLQ)");
    } while (b & 0x80);
    return [value, pos];
  }

  function strBytes(text) {
    return Array.from(new TextEncoder().encode(text));
  }

  function u32(n) {
    return [(n >>> 24) & 0xff, (n >>> 16) & 0xff, (n >>> 8) & 0xff, n & 0xff];
  }

  function u16(n) {
    return [(n >>> 8) & 0xff, n & 0xff];
  }

  function chunk(id, data) {
    return strBytes(id).concat(u32(data.length), data);
  }

  var ROLE_CHANNEL = { lead: 0, rhythm: 1, melody: 3, bass: 2, drums: 9 };

  /* ------------------------------------------------------------- encoding */

  function encode(song, options) {
    options = options || {};
    var transpose = Math.max(-6, Math.min(6, Math.round(Number(options.transpose) || 0)));
    var tracks = (song.tracks || []).filter(function (t) {
      return t.notes && t.notes.length;
    });
    var chunks = [header(tracks.length + 1), conductor(song), ];
    tracks.forEach(function (track) {
      chunks.push(instrumentTrack(song, track, transpose));
    });
    var total = [];
    chunks.forEach(function (c) {
      total = total.concat(c);
    });
    return new Uint8Array(total);
  }

  function header(ntrks) {
    return chunk("MThd", u16(1).concat(u16(ntrks), u16(PPQ)));
  }

  function meta(type, payload) {
    return [0xff, type].concat(vlq(payload.length), payload);
  }

  function conductor(song) {
    var events = [];
    var bars = song.bars && song.bars.length ? song.bars : [4];
    var t = 0;
    events.push({ tick: 0, data: meta(0x03, strBytes("Conductor")) });
    events.push({ tick: 0, data: meta(0x51, tempoBytes(song.tempo || 120)) });
    // 박자표: 마디별로 4박이 아니면 변화 지점에 기록
    var meter = song.meter || [4, 4];
    var last = meter[0];
    var tick = 0;
    events.push({ tick: 0, data: meta(0x58, [meter[0], Math.round(Math.log2(meter[1])), 24, 8]) });
    bars.forEach(function (beats, i) {
      if (beats !== last) {
        events.push({ tick: tick, data: meta(0x58, [beats, 2, 24, 8]) });
        last = beats;
      }
      // 섹션 마커
      (song.sections || []).forEach(function (sec) {
        if (sec.startBar === i) events.push({ tick: tick, data: meta(0x06, strBytes(sec.name || "")) });
      });
      tick += Math.round(beats * PPQ);
    });
    events.push({ tick: tick, data: meta(0x2f, []) });
    return trackChunk(events);
  }

  function tempoBytes(bpm) {
    var us = Math.round(60000000 / Math.max(20, bpm));
    return [(us >> 16) & 0xff, (us >> 8) & 0xff, us & 0xff];
  }

  function instrumentTrack(song, track, transpose) {
    var channel = track.channel !== undefined ? track.channel : ROLE_CHANNEL[track.role];
    if (channel === undefined) channel = 0;
    var isDrum = channel === 9 || track.role === "drums" || track.instrument === "drums";
    var shift = isDrum ? 0 : (Number(transpose) || 0);
    var events = [];
    events.push({ tick: 0, data: meta(0x03, strBytes(track.name || track.id)) });
    if (channel !== 9) {
      events.push({ tick: 0, data: [0xc0 | channel, track.program || 0] });
    }
    var noteOns = [];
    var noteOffs = [];
    track.notes.forEach(function (note) {
      var pitch = Math.max(0, Math.min(127, note.n + shift));
      var start = Math.round(note.b * PPQ);
      var end = Math.max(start + 1, start + Math.round(note.d * PPQ));
      noteOns.push({ tick: start, order: 1, data: [0x90 | channel, pitch & 0x7f, clampVel(note.v)] });
      noteOffs.push({ tick: end, order: 0, data: [0x80 | channel, pitch & 0x7f, 0] });
    });
    events = events.concat(noteOffs, noteOns);
    var endTick = 0;
    track.notes.forEach(function (note) {
      endTick = Math.max(endTick, Math.round((note.b + note.d) * PPQ));
    });
    events.push({ tick: endTick + PPQ, data: meta(0x2f, []) });
    return trackChunk(events);
  }

  function clampVel(v) {
    if (v === undefined) return 96;
    return Math.max(1, Math.min(127, Math.round(v)));
  }

  function trackChunk(events) {
    events.sort(function (a, b) {
      return a.tick - b.tick || a.order - b.order;
    });
    var data = [];
    var last = 0;
    events.forEach(function (ev) {
      data = data.concat(vlq(Math.max(0, ev.tick - last)), ev.data);
      last = ev.tick;
    });
    return chunk("MTrk", data);
  }

  /* ------------------------------------------------------------- decoding */

  function decode(input) {
    var bytes =
      input instanceof Uint8Array ? input : new Uint8Array(input);
    if (bytes.length < 14 || String.fromCharCode(bytes[0], bytes[1], bytes[2], bytes[3]) !== "MThd") {
      throw new Error("MIDI 파일이 아닙니다 (MThd 헤더 없음)");
    }
    var headerLen = read32(bytes, 4);
    var format = read16(bytes, 8);
    var declaredTracks = read16(bytes, 10);
    var division = read16(bytes, 12);
    if (division & 0x8000) throw new Error("SMPTE 타임코드 MIDI는 지원하지 않습니다");
    var ppq = division || 480;
    var pos = 8 + headerLen;
    var tracks = [];
    var tempo = 120;
    var meter = [4, 4];
    var markers = [];
    var trackIndex = 0;

    while (pos + 8 <= bytes.length && trackIndex < declaredTracks + 8) {
      var id = String.fromCharCode(bytes[pos], bytes[pos + 1], bytes[pos + 2], bytes[pos + 3]);
      var len = read32(bytes, pos + 4);
      var start = pos + 8;
      var end = start + len;
      if (id !== "MTrk") {
        pos = end;
        continue;
      }
      var parsed = parseTrack(bytes, start, end, ppq);
      parsed.index = trackIndex++;
      if (parsed.tempo) tempo = parsed.tempo;
      if (parsed.meter) meter = parsed.meter;
      markers = markers.concat(parsed.markers);
      tracks.push(parsed);
      pos = end;
    }

    var all = [];
    tracks.forEach(function (t) {
      t.notes.forEach(function (n) {
        all.push(n);
      });
    });
    if (!all.length) throw new Error("MIDI 안에 연주할 노트가 없습니다");
    var maxBeat = all.reduce(function (m, n) {
      return Math.max(m, n.b + n.d);
    }, 0);

    return {
      format: format,
      ppq: ppq,
      tempo: Math.round(tempo),
      meter: meter,
      markers: markers,
      maxBeat: maxBeat,
      tracks: tracks,
    };
  }

  function parseTrack(bytes, pos, end, ppq) {
    var name = "";
    var program = 0;
    var channel = null;
    var tempo = null;
    var meter = null;
    var markers = [];
    var notes = [];
    var active = {};
    var tick = 0;
    var running = 0;

    while (pos < end) {
      var pair = readVlq(bytes, pos);
      tick += pair[0];
      pos = pair[1];
      if (pos >= end) break;
      var status = bytes[pos];
      if (status & 0x80) {
        pos++;
        if (status < 0xf0) running = status;
      } else {
        status = running;
        if (!status) throw new Error("MIDI: 러닝 스테이터스 오류");
      }

      if (status === 0xff) {
        var type = bytes[pos++];
        var lp = readVlq(bytes, pos);
        var len = lp[0];
        pos = lp[1];
        var data = bytes.slice(pos, pos + len);
        pos += len;
        if (type === 0x03) name = decodeText(data);
        else if (type === 0x06) markers.push({ tick: tick, text: decodeText(data) });
        else if (type === 0x51 && len >= 3) {
          tempo = 60000000 / ((data[0] << 16) | (data[1] << 8) | data[2]);
        } else if (type === 0x58 && len >= 2) {
          meter = [data[0], Math.pow(2, data[1])];
        }
        if (type === 0x2f) break;
      } else if (status >= 0xf0) {
        // sysex / etc: 길이만 건너뜀
        var sp = readVlq(bytes, pos);
        pos = sp[1] + sp[0];
      } else {
        var cmd = status & 0xf0;
        var ch = status & 0x0f;
        if (channel === null) channel = ch;
        if (cmd === 0xc0 || cmd === 0xd0) {
          var p = bytes[pos++];
          if (cmd === 0xc0) program = p;
        } else {
          var d1 = bytes[pos++];
          var d2 = bytes[pos++];
          if (cmd === 0x90 && d2 > 0) {
            active[d1] = active[d1] || [];
            active[d1].push({ tick: tick, velocity: d2 });
            if (!(d1 in active)) active[d1] = active[d1];
          } else if (cmd === 0x80 || (cmd === 0x90 && d2 === 0)) {
            var queue = active[d1];
            if (queue && queue.length) {
              var start = queue.shift();
              notes.push({
                b: start.tick / ppq,
                d: Math.max(1 / ppq, (tick - start.tick) / ppq),
                n: d1,
                v: start.velocity,
                channel: ch,
              });
            }
          }
        }
      }
    }

    // 닫히지 않은 노트 처리 (파일 끝까지)
    Object.keys(active).forEach(function (key) {
      (active[key] || []).forEach(function (start) {
        notes.push({ b: start.tick / ppq, d: 0.5, n: Number(key), v: start.velocity, channel: channel });
      });
    });

    notes.sort(function (a, b) {
      return a.b - b.b || a.n - b.n;
    });
    return {
      name: name,
      program: program,
      channel: channel === null ? 0 : channel,
      isDrum: channel === 9,
      tempo: tempo,
      meter: meter,
      markers: markers,
      notes: notes,
    };
  }

  function decodeText(data) {
    try {
      return new TextDecoder("utf-8").decode(new Uint8Array(data));
    } catch (e) {
      return String.fromCharCode.apply(null, data);
    }
  }

  function read16(bytes, pos) {
    return (bytes[pos] << 8) | bytes[pos + 1];
  }

  function read32(bytes, pos) {
    return ((bytes[pos] << 24) >>> 0) + (bytes[pos + 1] << 16) + (bytes[pos + 2] << 8) + bytes[pos + 3];
  }

  return {
    PPQ: PPQ,
    encode: encode,
    decode: decode,
    vlq: vlq,
    _internals: { readVlq: readVlq, meta: meta },
  };
});
