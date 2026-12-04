/*!
 * RGM MIDI CORE — Standard MIDI File (.mid) 리더/라이터 (v20)
 * ============================================================================
 *  · Format 0 / 1 / 2 지원, 한 트랙 안에 여러 채널이 섞여 있어도
 *    (트랙, 채널) 단위로 나누어 드럼(ch10)과 멜로디·베이스·기타가 뭉개지지 않게 한다.
 *  · Running status · SysEx(0xF0/0xF7) · Meta event · 닫히지 않은 노트 처리.
 *  · 멀티 템포 맵(곡 중간 BPM 변화) · 박자표 변화(4/4 → 2/4 → 6/8 …) 지원.
 *  · GM Program Change 보존 + GM 악기 이름 라벨 자동 생성.
 *  · 앞부분 빈 마디(무음) 자동 트림 옵션.
 *  · 곡 → .mid 내보내기 (format 1, PPQ 480).
 *
 *  노트 단위: b(시작 박), d(길이 박), n(음높이), v(벨로시티). 1박 = 4분음표.
 * ============================================================================
 */
(function (root, factory) {
  var api = factory();
  if (typeof module === "object" && module.exports) module.exports = api;
  else root.RGMMIDI = api;
})(typeof self !== "undefined" ? self : this, function () {
  "use strict";

  var PPQ = 480;

  /* ----------------------------------------------------------- GM 악기 이름 */
  var GM_NAMES = [
    "Acoustic Grand Piano", "Bright Acoustic Piano", "Electric Grand Piano", "Honky-tonk Piano",
    "Electric Piano 1", "Electric Piano 2", "Harpsichord", "Clavinet",
    "Celesta", "Glockenspiel", "Music Box", "Vibraphone",
    "Marimba", "Xylophone", "Tubular Bells", "Dulcimer",
    "Drawbar Organ", "Percussive Organ", "Rock Organ", "Church Organ",
    "Reed Organ", "Accordion", "Harmonica", "Tango Accordion",
    "Acoustic Guitar (nylon)", "Acoustic Guitar (steel)", "Electric Guitar (jazz)", "Electric Guitar (clean)",
    "Electric Guitar (muted)", "Overdriven Guitar", "Distortion Guitar", "Guitar Harmonics",
    "Acoustic Bass", "Electric Bass (finger)", "Electric Bass (pick)", "Fretless Bass",
    "Slap Bass 1", "Slap Bass 2", "Synth Bass 1", "Synth Bass 2",
    "Violin", "Viola", "Cello", "Contrabass",
    "Tremolo Strings", "Pizzicato Strings", "Orchestral Harp", "Timpani",
    "String Ensemble 1", "String Ensemble 2", "Synth Strings 1", "Synth Strings 2",
    "Choir Aahs", "Voice Oohs", "Synth Voice", "Orchestra Hit",
    "Trumpet", "Trombone", "Tuba", "Muted Trumpet",
    "French Horn", "Brass Section", "Synth Brass 1", "Synth Brass 2",
    "Soprano Sax", "Alto Sax", "Tenor Sax", "Baritone Sax",
    "Oboe", "English Horn", "Bassoon", "Clarinet",
    "Piccolo", "Flute", "Recorder", "Pan Flute",
    "Blown Bottle", "Shakuhachi", "Whistle", "Ocarina",
    "Lead 1 (square)", "Lead 2 (sawtooth)", "Lead 3 (calliope)", "Lead 4 (chiff)",
    "Lead 5 (charang)", "Lead 6 (voice)", "Lead 7 (fifths)", "Lead 8 (bass + lead)",
    "Pad 1 (new age)", "Pad 2 (warm)", "Pad 3 (polysynth)", "Pad 4 (choir)",
    "Pad 5 (bowed)", "Pad 6 (metallic)", "Pad 7 (halo)", "Pad 8 (sweep)",
    "FX 1 (rain)", "FX 2 (soundtrack)", "FX 3 (crystal)", "FX 4 (atmosphere)",
    "FX 5 (brightness)", "FX 6 (goblins)", "FX 7 (echoes)", "FX 8 (sci-fi)",
    "Sitar", "Banjo", "Shamisen", "Koto",
    "Kalimba", "Bag pipe", "Fiddle", "Shanai",
    "Tinkle Bell", "Agogo", "Steel Drums", "Woodblock",
    "Taiko Drum", "Melodic Tom", "Synth Drum", "Reverse Cymbal",
    "Guitar Fret Noise", "Breath Noise", "Seashore", "Bird Tweet",
    "Telephone Ring", "Helicopter", "Applause", "Gunshot"
  ];

  /* GM 이름의 한국어 짧은 라벨 (트랙 목록에 표시) */
  var GM_KO = {
    0: "그랜드 피아노", 1: "브라이트 피아노", 2: "일렉 그랜드", 3: "호너 피아노",
    4: "로즈 EP", 5: "EP 2", 6: "하프시코드", 7: "클라비넷",
    11: "비브라폰", 12: "마림바", 14: "튜블러 벨",
    16: "드로바 오르간", 17: "퍼커시브 오르간", 18: "록 오르간", 19: "처치 오르간",
    21: "아코디언", 22: "하모니카",
    24: "나일론 기타", 25: "스틸 기타", 26: "재즈 기타", 27: "클린 기타",
    28: "뮤트 기타", 29: "오버드라이브", 30: "디스토션", 31: "하모닉스",
    32: "어쿠스틱 베이스", 33: "핑거 베이스", 34: "피크 베이스", 35: "프렛리스",
    36: "슬랩 베이스", 37: "슬랩 베이스 2", 38: "신스 베이스",
    40: "바이올린", 41: "비올라", 42: "첼로", 43: "더블 베이스",
    44: "트레몰로 스트링", 45: "피치카토", 46: "하프", 47: "팀파니",
    48: "스트링", 49: "스트링 2", 50: "신스 스트링",
    52: "코러스", 53: "보이스", 55: "오케스트라 히트",
    56: "트럼펫", 57: "트롬본", 58: "튜바", 59: "뮤트 트럼펫",
    60: "프렌치 호른", 61: "브라스", 62: "신스 브라스",
    64: "소프라노 색스", 65: "알토 색스", 66: "테너 색스", 67: "바리톤 색스",
    68: "오보에", 69: "잉글리시 호른", 70: "바순", 71: "클라리넷",
    72: "피콜로", 73: "플루트", 74: "리코더", 75: "팬 플루트",
    80: "신스 리드", 81: "신스 리드", 82: "신스 리드", 83: "신스 리드",
    88: "신스 패드", 89: "신스 패드", 90: "신스 패드", 91: "신스 패드",
    104: "시타르", 105: "밴조", 106: "샤미센", 107: "고토",
    112: "팅클 벨", 113: "아고고", 114: "스틸 드럼", 115: "우드블록",
    116: "타이코 드럼", 117: "멜로딕 톰", 118: "신스 드럼"
  };

  function gmName(program) {
    var p = Number(program);
    if (!isFinite(p)) return "Acoustic Grand Piano";
    p = Math.max(0, Math.min(127, Math.round(p)));
    return GM_NAMES[p] || "Program " + p;
  }

  function gmKo(program) {
    var p = Math.max(0, Math.min(127, Math.round(Number(program) || 0)));
    return GM_KO[p] || gmName(p);
  }

  /* 악기 계열 — 내장 신스 음색 선택에 쓴다 */
  function familyOf(program, isDrum) {
    if (isDrum) return "drums";
    var p = Number(program) || 0;
    if (p <= 7) return "piano";
    if (p <= 15) return "chromatic";
    if (p <= 23) return "organ";
    if (p <= 31) return "guitar";
    if (p <= 39) return "bass";
    if (p <= 47) return "strings";
    if (p <= 55) return "ensemble";
    if (p <= 63) return "brass";
    if (p <= 79) return "reed";
    if (p <= 95) return "synth";
    if (p <= 103) return "fx";
    if (p <= 111) return "ethnic";
    return "percussive";
  }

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
    var guard = 0;
    do {
      b = bytes[pos++];
      if (b === undefined) throw new Error("MIDI: 파일이 잘렸습니다 (VLQ)");
      value = (value << 7) | (b & 0x7f);
      if (++guard > 4) throw new Error("MIDI: VLQ 가 너무 깁니다");
    } while (b & 0x80);
    return [value, pos];
  }

  function strBytes(text) {
    var enc = new TextEncoder().encode(text);
    return Array.prototype.slice.call(enc);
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

  function read16(bytes, pos) {
    return (bytes[pos] << 8) | bytes[pos + 1];
  }

  function read32(bytes, pos) {
    return ((bytes[pos] << 24) >>> 0) + (bytes[pos + 1] << 16) + (bytes[pos + 2] << 8) + bytes[pos + 3];
  }

  function decodeText(data) {
    if (!data || !data.length) return "";
    var out = "";
    try {
      out = new TextDecoder("utf-8", { fatal: false }).decode(new Uint8Array(data));
    } catch (e) {
      out = "";
      for (var i = 0; i < data.length; i++) out += String.fromCharCode(data[i]);
    }
    /* 0x00 패딩·제어문자 제거 */
    return out.replace(/[\u0000-\u001f]+/g, " ").trim();
  }

  /* ============================================================== DECODING */

  /**
   * @param {ArrayBuffer|Uint8Array} input
   * @param {Object} opts  { trim:true|false }  앞부분 무음 자동 트림
   */
  function decode(input, opts) {
    opts = opts || {};
    var bytes = input instanceof Uint8Array ? input : new Uint8Array(input);
    if (bytes.length < 14 || String.fromCharCode(bytes[0], bytes[1], bytes[2], bytes[3]) !== "MThd") {
      var head = "";
      for (var hi = 0; hi < Math.min(4, bytes.length); hi++) head += String.fromCharCode(bytes[hi]);
      if (head.indexOf("RIFF") === 0) throw new Error("이 파일은 .mid 가 아니라 오디오(WAV)입니다");
      throw new Error("MIDI 파일이 아닙니다 (MThd 헤더 없음)");
    }
    var headerLen = read32(bytes, 4);
    var format = read16(bytes, 8);
    var declaredTracks = read16(bytes, 10);
    var division = read16(bytes, 12);
    var smpte = null;
    var ppq = division || PPQ;
    if (division & 0x8000) {
      /* SMPTE: 초 단위 시간 → 480 PPQ 로 환산 */
      var fps = 256 - (division >> 8 & 0x7f);
      var ticksPerFrame = division & 0xff;
      smpte = { fps: fps, ticksPerFrame: ticksPerFrame };
      ppq = 480;
    }

    var pos = 8 + headerLen;
    var rawTracks = [];
    var guard = 0;
    while (pos + 8 <= bytes.length && guard++ < 512) {
      var id = String.fromCharCode(bytes[pos], bytes[pos + 1], bytes[pos + 2], bytes[pos + 3]);
      var len = read32(bytes, pos + 4);
      var start = pos + 8;
      var end = Math.min(bytes.length, start + len);
      if (id === "MTrk") {
        rawTracks.push({ start: start, end: end, index: rawTracks.length });
      }
      pos = start + len;
    }
    if (!rawTracks.length) throw new Error("MIDI 안에 트랙(MTrk)이 없습니다");

    var tempoMap = [{ beat: 0, bpm: 120, tick: 0 }];
    var timeSigMap = [{ beat: 0, num: 4, den: 4, tick: 0 }];
    var keySigMap = [];
    var markers = [];
    var textTitle = "";
    var parsedTracks = [];

    rawTracks.forEach(function (tr) {
      var t = parseTrack(bytes, tr.start, tr.end, ppq, smpte, tr.index);
      t.tempos.forEach(function (e) {
        tempoMap.push({ beat: e.tick / ppq, bpm: e.bpm, tick: e.tick });
      });
      t.timeSigs.forEach(function (e) {
        timeSigMap.push({ beat: e.tick / ppq, num: e.num, den: e.den, tick: e.tick });
      });
      t.keySigs.forEach(function (e) {
        keySigMap.push({ beat: e.tick / ppq, sf: e.sf, mi: e.mi });
      });
      t.markers.forEach(function (m) {
        markers.push({ beat: m.tick / ppq, text: m.text });
      });
      if (!textTitle && t.title) textTitle = t.title;
      parsedTracks.push(t);
    });

    tempoMap = dedupeSorted(tempoMap, "beat");
    timeSigMap = dedupeSorted(timeSigMap, "beat");
    keySigMap = dedupeSorted(keySigMap, "beat");
    if (!tempoMap.length) tempoMap = [{ beat: 0, bpm: 120, tick: 0 }];
    if (tempoMap[0].beat > 0) tempoMap.unshift({ beat: 0, bpm: tempoMap[0].bpm, tick: 0 });
    if (!timeSigMap.length) timeSigMap = [{ beat: 0, num: 4, den: 4, tick: 0 }];
    if (timeSigMap[0].beat > 0) timeSigMap.unshift({ beat: 0, num: 4, den: 4, tick: 0 });

    /* ---- (트랙, 채널) 단위로 노트 분리 ---- */
    var tracks = [];
    parsedTracks.forEach(function (t) {
      var byChannel = {};
      var chOrder = [];
      t.notes.forEach(function (n) {
        if (!byChannel[n.ch]) {
          byChannel[n.ch] = [];
          chOrder.push(n.ch);
        }
        byChannel[n.ch].push(n);
      });
      /* 노트가 하나도 없는 트랙(메타 전용)은 건너뛴다 */
      if (!chOrder.length) return;
      /* 한 트랙이 여러 채널을 쓰면 채널별로 트랙을 나눈다 */
      var multi = chOrder.length > 1;
      chOrder.forEach(function (ch) {
        var notes = byChannel[ch];
        if (!notes.length) return;
        notes.sort(function (a, b) { return a.b - b.b || a.n - b.n; });
        var isDrum = ch === 9;
        var program = t.programs[ch];
        if (program === undefined) program = isDrum ? 0 : (t.programs[Object.keys(t.programs)[0]] || 0);
        var name = t.name || "";
        if (multi) name = (name ? name + " " : "") + "ch" + (ch + 1);
        var tname = name.trim();
        if (!tname) tname = isDrum ? "Drums" : gmName(program) + " ch" + (ch + 1);
        var lo = 127, hi = 0;
        notes.forEach(function (n) { if (n.n < lo) lo = n.n; if (n.n > hi) hi = n.n; });
        tracks.push({
          index: tracks.length,
          midiTrack: t.index,
          name: tname,
          rawName: t.name || "",
          channel: ch,
          program: program,
          isDrum: isDrum,
          family: familyOf(program, isDrum),
          instrumentName: gmName(program),
          instrumentKo: isDrum ? "드럼" : gmKo(program),
          notes: notes,
          noteCount: notes.length,
          lowNote: lo,
          highNote: hi,
          sourceEnd: t.endTick / ppq
        });
      });
    });

    if (!tracks.length) throw new Error("MIDI 안에 연주할 노트가 없습니다");

    /* ---- 앞부분 무음 트림 ---- */
    var firstBeat = 0;
    tracks.forEach(function (t) {
      var f = t.notes[0].b;
      if (!firstBeat || f < firstBeat) firstBeat = f;
    });
    var trimBeats = 0;
    if (opts.trim !== false) {
      var barLen = timeSigAt(timeSigMap, 0).num * 4 / timeSigAt(timeSigMap, 0).den;
      trimBeats = Math.floor(firstBeat / barLen - 1e-9) * barLen;
      if (trimBeats < 0) trimBeats = 0;
    }
    if (trimBeats > 0) {
      tracks.forEach(function (t) {
        t.notes.forEach(function (n) { n.b = Math.max(0, n.b - trimBeats); });
        t.sourceEnd = Math.max(0, t.sourceEnd - trimBeats);
      });
      tempoMap = shiftMap(tempoMap, trimBeats);
      timeSigMap = shiftMap(timeSigMap, trimBeats);
      keySigMap = shiftMap(keySigMap, trimBeats);
      markers = markers.map(function (m) { return { beat: Math.max(0, m.beat - trimBeats), text: m.text }; });
      firstBeat = 0;
    }

    var maxBeat = 0;
    tracks.forEach(function (t) {
      var last = t.notes[t.notes.length - 1];
      var end = last.b + last.d;
      if (end > maxBeat) maxBeat = end;
      t.notes.forEach(function (n) {
        var e = n.b + n.d;
        if (e > maxBeat) maxBeat = e;
      });
    });

    var bars = buildBars(timeSigMap, maxBeat);
    var totalBeats = bars.reduce(function (a, b) { return a + b; }, 0);
    var timeline = buildTimeline(tempoMap, totalBeats);

    /* 채널별 program 이 트랙 안에서 바뀌는 경우(프로그램 체인지 후반) 대표값만 보존 */

    return {
      format: format,
      ppq: ppq,
      smpte: smpte,
      tempo: Math.round(tempoAt(tempoMap, 0)),
      meter: [timeSigAt(timeSigMap, 0).num, timeSigAt(timeSigMap, 0).den],
      tempoMap: tempoMap,
      timeSigMap: timeSigMap,
      keySigMap: keySigMap,
      markers: markers.sort(function (a, b) { return a.beat - b.beat; }),
      title: textTitle,
      tracks: tracks,
      bars: bars,
      totalBeats: totalBeats,
      maxBeat: maxBeat,
      lengthSeconds: timeline.timeAt(totalBeats),
      timeline: timeline,
      trimmedBeats: trimBeats
    };
  }

  function shiftMap(map, delta) {
    var out = map.map(function (e) {
      var c = Object.assign({}, e);
      c.beat = Math.max(0, c.beat - delta);
      return c;
    });
    return dedupeSorted(out, "beat");
  }

  function dedupeSorted(list, key) {
    var out = [];
    list.sort(function (a, b) { return a[key] - b[key]; });
    var lastVal = null;
    list.forEach(function (e) {
      if (lastVal !== null && Math.abs(e[key] - lastVal) < 1e-9) {
        out[out.length - 1] = e;  /* 같은 위치면 뒤에 온 값(나중 이벤트)이 이긴다 */
        return;
      }
      out.push(e);
      lastVal = e[key];
    });
    return out;
  }

  function tempoAt(tempoMap, beat) {
    var bpm = 120;
    for (var i = 0; i < tempoMap.length; i++) {
      if (tempoMap[i].beat <= beat + 1e-9) bpm = tempoMap[i].bpm;
      else break;
    }
    return bpm;
  }

  function timeSigAt(map, beat) {
    var sig = { num: 4, den: 4 };
    for (var i = 0; i < map.length; i++) {
      if (map[i].beat <= beat + 1e-9) sig = { num: map[i].num, den: map[i].den };
      else break;
    }
    return sig;
  }

  /** 박자표 맵 → 마디별 박 수 배열 (boxes: [{beat, num, den}]) */
  function buildBars(timeSigMap, maxBeat) {
    var bars = [];
    var beat = 0;
    var guard = 0;
    var limit = Math.max(maxBeat, 1);
    while (beat < limit - 1e-9 && guard++ < 4000) {
      var sig = timeSigAt(timeSigMap, beat + 1e-6);
      var len = Math.max(0.25, sig.num * 4 / sig.den);   /* 4분음표 기준 박 수 */
      /* 박자표가 마디 중간에서 바뀌면 그 지점에서 마디를 끊는다 */
      var nextChange = null;
      for (var i = 0; i < timeSigMap.length; i++) {
        if (timeSigMap[i].beat > beat + 1e-6) { nextChange = timeSigMap[i].beat; break; }
      }
      if (nextChange !== null && nextChange < beat + len - 1e-9) {
        bars.push(nextChange - beat);
        beat = nextChange;
        continue;
      }
      bars.push(len);
      beat += len;
    }
    if (!bars.length) bars.push(4);
    /* 마지막 마디를 박자표 단위로 자른다 (예: 3박만 남은 4/4 마디) */
    return bars;
  }

  /** tempo map + 박 수 → 시간(초) 변환기 */
  function buildTimeline(tempoMap, totalBeats) {
    var segments = [];
    var t = 0;
    for (var i = 0; i < tempoMap.length; i++) {
      var startBeat = tempoMap[i].beat;
      var bpm = tempoMap[i].bpm;
      var endBeat = i + 1 < tempoMap.length ? tempoMap[i + 1].beat : Math.max(totalBeats, startBeat);
      if (endBeat < startBeat) endBeat = startBeat;
      segments.push({ start: startBeat, end: endBeat, bpm: bpm, startTime: t });
      t += (endBeat - startBeat) * 60 / bpm;
    }
    if (!segments.length) segments.push({ start: 0, end: Math.max(1, totalBeats), bpm: 120, startTime: 0 });

    function timeAt(beat) {
      var seg = segments[0];
      for (var i = 0; i < segments.length; i++) {
        if (segments[i].start <= beat + 1e-9) seg = segments[i];
        else break;
      }
      if (beat > seg.end) beat = seg.end;
      return seg.startTime + Math.max(0, beat - seg.start) * 60 / seg.bpm;
    }

    function beatAt(time) {
      var seg = segments[0];
      for (var i = 0; i < segments.length; i++) {
        if (segments[i].startTime <= time + 1e-9) seg = segments[i];
        else break;
      }
      return seg.start + Math.max(0, time - seg.startTime) * seg.bpm / 60;
    }

    return {
      segments: segments,
      timeAt: timeAt,
      beatAt: beatAt,
      totalSeconds: timeAt(Math.max(totalBeats, segments[segments.length - 1].end)),
      bpmAt: function (beat) {
        return tempoAt(tempoMap.map(function (e) { return { beat: e.beat, bpm: e.bpm }; }), beat);
      }
    };
  }

  /* 한 MTrk 청크 파싱 */
  function parseTrack(bytes, pos, end, ppq, smpte, index) {
    var name = "";
    var title = "";
    var tempos = [];
    var timeSigs = [];
    var keySigs = [];
    var markers = [];
    var programs = {};
    var notes = [];
    var active = {};
    var tick = 0;
    var running = 0;
    var endTick = 0;

    function tickOf(rawTick) {
      if (!smpte) return rawTick;
      /* SMPTE → 480ppq 환산 */
      return rawTick * (ppq / (smpte.fps * smpte.ticksPerFrame));
    }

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
        if (!status) throw new Error("MIDI: 러닝 스테이터스 오류 (트랙 " + (index + 1) + ")");
      }

      if (status === 0xff) {
        var type = bytes[pos++];
        var lp = readVlq(bytes, pos);
        var len = lp[0];
        pos = lp[1];
        var data = bytes.slice(pos, pos + len);
        pos += len;
        var at = tickOf(tick);
        if (type === 0x03) {
          if (!name) name = decodeText(data);
        } else if (type === 0x01) {
          /* 텍스트 이벤트 — 제목 후보 */
          if (!title) title = decodeText(data);
        } else if (type === 0x06 || type === 0x07) {
          var mk = decodeText(data);
          if (mk) markers.push({ tick: at, text: mk });
        } else if (type === 0x51 && len >= 3) {
          var us = (data[0] << 16) | (data[1] << 8) | data[2];
          if (us > 0) tempos.push({ tick: at, bpm: 60000000 / us });
        } else if (type === 0x58 && len >= 2) {
          var num = data[0] || 4;
          var den = Math.pow(2, data[1] || 2);
          timeSigs.push({ tick: at, num: num, den: den });
        } else if (type === 0x59 && len >= 2) {
          keySigs.push({ tick: at, sf: data[0] > 127 ? data[0] - 256 : data[0], mi: data[1] });
        }
        if (type === 0x2f) {
          endTick = Math.max(endTick, at);
          break;
        }
      } else if (status === 0xf0 || status === 0xf7) {
        var sp = readVlq(bytes, pos);
        pos = sp[1] + sp[0];
      } else {
        var cmd = status & 0xf0;
        var ch = status & 0x0f;
        if (cmd === 0xc0) {
          programs[ch] = bytes[pos++];
        } else if (cmd === 0xd0) {
          pos++;
        } else {
          var d1 = bytes[pos++];
          var d2 = bytes[pos++];
          if (d1 === undefined) break;
          if (d2 === undefined) d2 = 0;
          var at2 = tickOf(tick);
          if (cmd === 0x90 && d2 > 0) {
            var k = ch + ":" + d1;
            (active[k] = active[k] || []).push({ tick: at2, velocity: d2 });
          } else if (cmd === 0x80 || (cmd === 0x90 && d2 === 0)) {
            var key = ch + ":" + d1;
            var q = active[key];
            if (q && q.length) {
              var st = q.shift();
              pushNote(notes, st.tick, at2 - st.tick, d1, st.velocity, ch, ppq);
            }
          }
        }
      }
      endTick = Math.max(endTick, tickOf(tick));
    }

    /* 닫히지 않은 노트: 트랙 끝까지 */
    Object.keys(active).forEach(function (key) {
      var parts = key.split(":");
      var chn = Number(parts[0]);
      var pitch = Number(parts[1]);
      (active[key] || []).forEach(function (st) {
        var dur = Math.max(ppq / 8, endTick - st.tick);
        pushNote(notes, st.tick, dur, pitch, st.velocity, chn, ppq);
      });
    });

    return {
      index: index,
      name: name,
      title: title,
      programs: programs,
      notes: notes,
      tempos: tempos,
      timeSigs: timeSigs,
      keySigs: keySigs,
      markers: markers,
      endTick: endTick
    };
  }

  function pushNote(notes, startTick, durTick, pitch, vel, ch, ppq) {
    var d = durTick / ppq;
    if (d < 1 / 64) d = 1 / 64;      /* 최소 길이 보정 */
    notes.push({
      b: startTick / ppq,
      d: d,
      n: pitch,
      v: vel,
      ch: ch
    });
  }

  /* ============================================================== ENCODING */

  var ROLE_CHANNEL = { lead: 2, rhythm: 3, melody: 4, bass: 1, drums: 9, keys: 5 };

  function encode(song, options) {
    options = options || {};
    var transpose = Math.max(-6, Math.min(6, Math.round(Number(options.transpose) || 0)));
    var tracks = (song.tracks || []).filter(function (t) {
      return t.notes && t.notes.length;
    });
    var chunks = [header(tracks.length + 1), conductor(song)];
    tracks.forEach(function (track, i) {
      chunks.push(instrumentTrack(song, track, transpose, i));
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

  function tempoBytes(bpm) {
    var us = Math.round(60000000 / Math.max(20, bpm));
    return [(us >> 16) & 0xff, (us >> 8) & 0xff, us & 0xff];
  }

  function conductor(song) {
    var events = [];
    var bars = song.bars && song.bars.length ? song.bars : [4];
    events.push({ tick: 0, order: 0, data: meta(0x03, strBytes("Conductor")) });
    events.push({ tick: 0, order: 0, data: meta(0x51, tempoBytes(song.tempo || 120)) });
    var meter = song.meter || [4, 4];
    events.push({ tick: 0, order: 0, data: meta(0x58, [meter[0], Math.round(Math.log2(meter[1])), 24, 8]) });
    var tick = 0;
    var last = meter[0];
    bars.forEach(function (beats) {
      if (Math.abs(beats - last) > 1e-6) {
        events.push({ tick: tick, order: 0, data: meta(0x58, [Math.round(beats), 2, 24, 8]) });
        last = beats;
      }
      tick += Math.round(beats * PPQ);
    });
    (song.sections || []).forEach(function (sec) {
      var t = 0;
      for (var i = 0; i < Math.min(sec.startBar || 0, bars.length); i++) t += Math.round(bars[i] * PPQ);
      if (sec.name) events.push({ tick: t, order: 0, data: meta(0x06, strBytes(sec.name)) });
    });
    events.push({ tick: tick, order: 0, data: meta(0x2f, []) });
    return trackChunk(events);
  }

  function instrumentTrack(song, track, transpose, index) {
    var channel = track.channel;
    if (channel === undefined || channel === null) {
      channel = track.isDrum || track.role === "drums" ? 9 : ROLE_CHANNEL[track.role];
    }
    if (channel === undefined) channel = (index % 15 === 9 ? 10 : index % 15 === 10 ? 11 : index) % 16;
    var isDrum = channel === 9 || track.isDrum || track.role === "drums" || track.instrument === "drums";
    if (isDrum) channel = 9;
    var shift = isDrum ? 0 : (Number(transpose) || 0);
    var events = [];
    events.push({ tick: 0, order: 0, data: meta(0x03, strBytes(track.name || track.id || "Track")) });
    if (channel !== 9) {
      events.push({ tick: 0, order: 0, data: [0xc0 | channel, track.program || 0] });
    }
    var endTick = 0;
    track.notes.forEach(function (note) {
      var pitch = Math.max(0, Math.min(127, note.n + shift));
      var start = Math.round(note.b * PPQ);
      var end = Math.max(start + 1, start + Math.round(note.d * PPQ));
      events.push({ tick: start, order: 1, data: [0x90 | channel, pitch & 0x7f, clampVel(note.v)] });
      events.push({ tick: end, order: 0, data: [0x80 | channel, pitch & 0x7f, 0] });
      endTick = Math.max(endTick, end);
    });
    events.push({ tick: endTick + PPQ, order: 0, data: meta(0x2f, []) });
    return trackChunk(events);
  }

  function clampVel(v) {
    if (v === undefined || v === null) return 96;
    return Math.max(1, Math.min(127, Math.round(v)));
  }

  function trackChunk(events) {
    events.sort(function (a, b) {
      return a.tick - b.tick || (a.order || 0) - (b.order || 0);
    });
    var data = [];
    var last = 0;
    events.forEach(function (ev) {
      data = data.concat(vlq(Math.max(0, ev.tick - last)), ev.data);
      last = ev.tick;
    });
    return chunk("MTrk", data);
  }

  /* ------------------------------------------------------------ 유틸 export */

  /** 노트 배열의 음역 */
  function range(notes) {
    var lo = 127, hi = 0;
    (notes || []).forEach(function (n) {
      if (n.n < lo) lo = n.n;
      if (n.n > hi) hi = n.n;
    });
    return { low: lo, high: hi };
  }

  /** 곡의 마지막 박 */
  function songBeats(song) {
    if (!song) return 0;
    var max = 0;
    (song.tracks || []).forEach(function (t) {
      (t.notes || []).forEach(function (n) {
        var e = n.b + n.d;
        if (e > max) max = e;
      });
    });
    (song.bars || []).forEach(function (b, i, arr) {
      var total = 0;
      for (var k = 0; k <= i; k++) total += arr[k];
      if (total > max) max = total;
    });
    return max;
  }

  return {
    PPQ: PPQ,
    GM_NAMES: GM_NAMES,
    gmName: gmName,
    gmKo: gmKo,
    familyOf: familyOf,
    decode: decode,
    encode: encode,
    vlq: vlq,
    tempoAt: tempoAt,
    timeSigAt: timeSigAt,
    buildTimeline: buildTimeline,
    buildBars: buildBars,
    songBeats: songBeats,
    range: range,
    _internals: { readVlq: readVlq, meta: meta, parseTrack: parseTrack }
  };
});
