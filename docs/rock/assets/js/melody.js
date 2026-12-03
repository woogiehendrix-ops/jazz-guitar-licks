/*!
 * RGMMELODY — 락·블루스 곡의 리드 멜로디 생성
 * ---------------------------------------------------------------
 * 곡의 키·코드·마디·튜닝만으로 기타 리드 멜로디 트랙을 만든다.
 *  · 리프/리듬(낮은 음역)과 겹치지 않도록 한 옥타브 위(G4~D6)에서 노래한다.
 *  · 키의 펜타토닉 + 코드톤을 중심으로, 강박은 코드톤·프레이즈 끝은 근음/3도.
 *  · 4마디 동기를 반복·변주하고, 코러스는 조금 높고 세게, 솔로는 길게 뽑는다.
 *  · 6줄 TAB·실시간 지판에 쓰도록 줄/프렛(s·f)도 함께 계산한다.
 *  · 리듬·베이스와 반음(단2도)이 부딪히는 음은 이웃 음으로 옮기거나 쉼으로 둔다.
 *
 * 순수 함수 — Node 테스트에서 그대로 쓴다.
 */
(function (root, factory) {
  var TAB = null;
  if (typeof module === "object" && module.exports) {
    TAB = require("./tab.js");
    module.exports = factory(TAB);
  } else {
    TAB = root.RGMTAB;
    root.RGMMELODY = factory(TAB);
  }
})(typeof self !== "undefined" ? self : this, function (TAB) {
  "use strict";

  var LO = 66;              /* F#4 */
  var HI = 86;              /* D6 (표준/Eb 튜닝 22프렛 안) */
  var CENTER = 74;          /* D5 */
  var VERSION = 1;

  function mod12(n) { return ((Number(n) % 12) + 12) % 12; }

  function hash32(x) {
    x = (x | 0) ^ 0x9e3779b9;
    x = Math.imul(x ^ (x >>> 16), 0x21f0aaad);
    x = Math.imul(x ^ (x >>> 15), 0x735a2d97);
    return (x ^ (x >>> 15)) >>> 0;
  }

  function strHash(s) {
    var h = 2166136261;
    s = String(s == null ? "" : s);
    for (var i = 0; i < s.length; i++) { h ^= s.charCodeAt(i); h = Math.imul(h, 16777619); }
    return h >>> 0;
  }

  function seeded(seed) {
    var a = hash32(seed) || 1;
    return function () {
      a = (a + 0x6d2b79f5) | 0;
      var t = Math.imul(a ^ (a >>> 15), 1 | a);
      t = (t + Math.imul(t ^ (t >>> 7), 61 | t)) ^ t;
      return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
    };
  }

  var NOTE_PC = { C: 0, D: 2, E: 4, F: 5, G: 7, A: 9, B: 11 };
  var MAJOR = [0, 2, 4, 5, 7, 9, 11];
  var MINOR = [0, 2, 3, 5, 7, 8, 10];
  var PENTA_MIN = [0, 3, 5, 7, 10];
  var PENTA_MAJ = [0, 2, 4, 7, 9];

  /** "F#m7", "Bb", "C/G", "E7#9" → {root, quality, bass} */
  function parseChord(name) {
    var s = String(name == null ? "" : name).trim();
    var bass = null;
    var slash = s.indexOf("/");
    if (slash !== -1) { bass = s.slice(slash + 1).trim(); s = s.slice(0, slash).trim(); }
    var m = /^([A-G])([#b]?)(.*)$/.exec(s);
    if (!m) return { root: 0, quality: "maj", bass: null, ok: false };
    var pc = NOTE_PC[m[1]];
    if (m[2] === "#") pc += 1;
    if (m[2] === "b") pc -= 1;
    var rest = (m[3] || "").toLowerCase();
    var quality = "maj";
    if (/m7b5|ø/.test(rest)) quality = "m7b5";
    else if (/maj7|maj9/.test(rest)) quality = "maj7";
    else if (/m7|min7/.test(rest)) quality = "m7";
    else if (/m(?!aj)/.test(rest)) quality = "m";
    else if (/7/.test(rest)) quality = "7";
    else if (/5/.test(rest)) quality = "5";
    else if (/aug|\+/.test(rest)) quality = "aug";
    return { root: mod12(pc), quality: quality, bass: bass, ok: true };
  }

  var CHORD_QUAL = {
    maj: { iv: [0, 4, 7], scale: MAJOR },
    maj7: { iv: [0, 4, 7, 11], scale: MAJOR },
    m: { iv: [0, 3, 7], scale: MINOR },
    m7: { iv: [0, 3, 7, 10], scale: MINOR },
    m7b5: { iv: [0, 3, 6, 10], scale: [0, 1, 3, 5, 6, 8, 10] },
    "7": { iv: [0, 4, 7, 10], scale: [0, 2, 4, 5, 7, 9, 10] },
    "5": { iv: [0, 7], scale: PENTA_MIN },
    aug: { iv: [0, 4, 8], scale: [0, 2, 4, 6, 8, 10] }
  };

  function chordInfo(name) {
    var p = parseChord(name);
    var q = CHORD_QUAL[p.quality] || CHORD_QUAL.maj;
    return {
      name: name,
      rootPc: p.root,
      quality: p.quality,
      tonePcs: q.iv.map(function (iv) { return mod12(p.root + iv); }),
      scalePcs: q.scale.map(function (iv) { return mod12(p.root + iv); })
    };
  }

  function songKeyInfo(song) {
    var m = /^([A-G])([#b]?)(.*)$/.exec(String(song.key || "E").trim());
    var pc = m ? NOTE_PC[m[1]] : 4;
    if (m && m[2] === "#") pc += 1;
    if (m && m[2] === "b") pc -= 1;
    var minor = !m || !/^maj/.test(m[3] || "");
    return {
      rootPc: mod12(pc),
      minor: minor,
      scale: minor ? MINOR : MAJOR,
      penta: minor ? PENTA_MIN : PENTA_MAJ
    };
  }

  /** 튜닝 반음 보정 (Eb = -1) */
  function tuningShift(tuning) {
    if (tuning === "Eb") return -1;
    if (tuning === "DropD") return 0;
    return 0;
  }

  /** 곡의 코드 타임라인에서 beat 위치의 코드 */
  function chordAt(chords, beat) {
    var found = null;
    (chords || []).forEach(function (c) {
      if (Number(c.b) <= beat + 1e-9) found = c;
    });
    return found || (chords && chords[0]) || null;
  }

  function chordEnd(chords, beat, fallback) {
    var end = fallback;
    (chords || []).forEach(function (c) {
      var b = Number(c.b);
      if (b > beat + 1e-9 && b < end) end = b;
    });
    return end;
  }

  /* ---- 리듬 세포 ---- */
  var CELLS = [
    [[0, 1], [1, 0.5], [1.5, 0.5], [2, 1], [3, 1]],
    [[0, 0.5], [0.5, 0.5], [1, 1], [2, 0.5], [2.5, 0.5], [3, 1]],
    [[0, 2], [2, 1], [3, 1]],
    [[0, 0.5], [0.5, 0.5], [1, 0.5], [1.5, 0.5], [2, 2]],
    [[0, 1.5], [1.5, 0.5], [2, 0.5], [2.5, 0.5], [3, 1]],
    [[0, 0.25], [0.25, 0.25], [0.5, 0.25], [0.75, 0.25], [1, 1], [2, 1], [3, 1]],
    [[0.5, 0.5], [1, 1.5], [2.5, 0.5], [3, 1]]
  ];

  function degreeMidi(info, deg) {
    var iv = info.scalePcs;               /* pc 목록이지만 반음 간격으로 다시 계산 */
    var scale = (CHORD_QUAL[info.quality] || CHORD_QUAL.maj).scale;
    var len = scale.length;
    var oct = Math.floor(deg / len);
    var idx = ((deg % len) + len) % len;
    var base = 60 + mod12(info.rootPc);
    return base + oct * 12 + scale[idx];
  }

  function scaleLen(info) {
    var scale = (CHORD_QUAL[info.quality] || CHORD_QUAL.maj).scale;
    return scale.length;
  }

  function degreeNear(info, midi) {
    var len = scaleLen(info);
    var best = 0, bestD = Infinity;
    for (var d = -len; d <= len * 3; d++) {
      var dist = Math.abs(degreeMidi(info, d) - midi);
      if (dist < bestD) { bestD = dist; best = d; }
    }
    return best;
  }

  function isChordDeg(info, deg) {
    var len = scaleLen(info);
    var idx = ((deg % len) + len) % len;
    var scale = (CHORD_QUAL[info.quality] || CHORD_QUAL.maj).scale;
    var toneIvs = info.tonePcs.map(function (pc) { return mod12(pc - info.rootPc); });
    return toneIvs.indexOf(scale[idx]) !== -1;
  }

  function snapChord(info, deg) {
    if (isChordDeg(info, deg)) return deg;
    if (isChordDeg(info, deg + 1)) return deg + 1;
    if (isChordDeg(info, deg - 1)) return deg - 1;
    return deg;
  }

  /** MIDI → (줄, 프렛). 손이 가까운 위치 우선 */
  function positionFor(midi, tuning, prev) {
    var strings = TAB ? TAB.tuningStrings(tuning) : [40, 45, 50, 55, 59, 64];
    var best = null, bestScore = Infinity;
    for (var s = 0; s < strings.length; s++) {
      var f = midi - strings[s];
      if (f < 0 || f > 22) continue;
      var score = 0;
      score += s < 2 ? 3 : s < 4 ? 0.5 : 0;      /* 높은 줄 선호 */
      if (f < 3) score += 1.2;                    /* 개방현 근처는 살짝 감점 */
      if (f > 19) score += 2.2;
      if (prev) {
        score += Math.abs(f - prev.f) * 0.35;     /* 손 이동 최소 */
        if (prev.s === s) score -= 0.4;
      }
      if (score < bestScore) { bestScore = score; best = { s: s, f: f }; }
    }
    return best;
  }

  /* ---- 멜로디 생성 ---- */
  function build(song, opts) {
    opts = opts || {};
    var chords = (song.chords || []).filter(function (c) { return c && c.name; });
    var bars = song.bars || [];
    if (!chords.length || !bars.length) return [];

    var k = songKeyInfo(song);
    var shift = tuningShift(song.tuning);
    var rng = seeded(strHash(song.id || song.title || "rock"));
    var totalBeats = bars.reduce(function (a, b) { return a + (Number(b) || 4); }, 0);

    /* 마디 시작 박 */
    var barStart = [];
    var acc = 0;
    bars.forEach(function (b) { barStart.push(acc); acc += Number(b) || 4; });

    /* 섹션별 성격 */
    function sectionAt(barIdx) {
      var sec = (song.sections || []).find(function (x) {
        return barIdx >= Number(x.startBar) && barIdx < Number(x.endBar);
      });
      var name = sec ? String(sec.name) : "";
      return {
        name: name,
        chorus: /chorus|코러스/i.test(name),
        solo: /solo|솔로/i.test(name),
        intro: /intro/i.test(name)
      };
    }

    var melody = [];
    var prevMidi = null;
    var prevPos = null;
    var motif = null;        /* {cells:[...], deltas:[...]} 4마디 동기 */
    var lastSection = null;
    var phraseIdx = 0;

    for (var bi = 0; bi < bars.length; bi++) {
      var barBeats = Number(bars[bi]) || 4;
      var base = barStart[bi];
      var sec = sectionAt(bi);
      if (sec.name !== lastSection) { lastSection = sec.name; phraseIdx++; }
      var posIn4 = bi % 4;

      if (posIn4 === 0) {
        var r = rng();
        motif = {
          cells: [
            Math.floor(r * CELLS.length),
            Math.floor(rng() * CELLS.length),
            0, 0,
          ],
          deltas: null,
          center: CENTER + (sec.chorus ? 3 : 0) + (sec.solo ? 2 : 0)
        };
      }
      var cellIdx;
      if (posIn4 === 0) cellIdx = motif.cells[0];
      else if (posIn4 === 1) cellIdx = motif.cells[1];
      else if (posIn4 === 2) cellIdx = motif.cells[0];
      else cellIdx = motif.cells[1];
      if (posIn4 === 3 && rng() < 0.18) cellIdx = 2;      /* 가끔 긴 음으로 숨 */
      if (sec.solo && posIn4 === 3) cellIdx = 2;

      var cell = CELLS[cellIdx].filter(function (e) { return e[0] < barBeats - 1e-9; });
      if (!cell.length) continue;

      for (var ni = 0; ni < cell.length; ni++) {
        var onset = cell[ni][0];
        var dur = cell[ni][1];
        var beat = base + onset;
        var ch = chordAt(chords, beat);
        if (!ch) continue;
        var info = chordInfo(ch.name);
        var end = chordEnd(chords, beat, base + barBeats);
        dur = Math.min(dur, end - onset);
        if (dur < 0.2) continue;

        var downbeat = Math.abs(onset) < 1e-6;
        var strong = Math.abs(onset - Math.round(onset)) < 1e-6 && Math.round(onset) % 2 === 0;
        var isLast = posIn4 === 3 && ni === cell.length - 1;
        var rest = sec.solo ? 0.52 : sec.chorus ? 0.26 : 0.36;
        if (!isLast && rng() < rest && !(downbeat && posIn4 === 0 && ni === 0)) continue;

        var deg;
        if (posIn4 === 2 && motif.deltas && motif.deltas[ni] != null && prevMidi != null) {
          deg = degreeNear(info, prevMidi + motif.deltas[ni]);
        } else if (prevMidi == null) {
          deg = snapChord(info, degreeNear(info, motif.center));
        } else {
          var want = motif.center + (posIn4 === 1 ? 1 : posIn4 === 2 ? 2 : posIn4 === 3 ? 0 : 0);
          var targetDeg = degreeNear(info, want);
          var bias = targetDeg - degreeNear(info, prevMidi);
          var dir = bias > 0 ? 1 : bias < 0 ? -1 : (rng() < 0.5 ? 1 : -1);
          var q = rng();
          var step = q < 0.55 ? 1 : q < 0.85 ? 2 : q < 0.96 ? 3 : 4;
          deg = degreeNear(info, prevMidi) + dir * step;
        }
        if (strong && !isLast) deg = snapChord(info, deg);
        /* 같은 음이 강박마다 되풀이되지 않게 — 코드톤 안에서 한 칸 옮긴다 */
        for (var guard = 0; prevMidi != null && degreeMidi(info, deg) === prevMidi && !isLast && guard < 3; guard++) {
          deg += 1;
          if (strong) deg = snapChord(info, deg);
        }

        if (isLast) {
          /* 프레이즈 끝: 근음·3도로 길게 */
          var tones = [];
          for (var d0 = -scaleLen(info); d0 <= scaleLen(info) * 2; d0++) {
            if (isChordDeg(info, d0)) tones.push(d0);
          }
          var land = tones.reduce(function (a, b) {
            return Math.abs(degreeMidi(info, b) - motif.center) < Math.abs(degreeMidi(info, a) - motif.center) ? b : a;
          }, tones[0]);
          deg = land;
          dur = Math.max(dur, Math.min(3.2, barBeats - onset));
        }

        var midi = degreeMidi(info, deg);
        var len = scaleLen(info);
        if (prevMidi != null) {
          while (midi - prevMidi > 8 && midi - 12 >= LO) { deg -= len; midi -= 12; }
          while (prevMidi - midi > 8 && midi + 12 <= HI) { deg += len; midi += 12; }
        }
        while (midi < LO) { deg += len; midi = degreeMidi(info, deg); }
        while (midi > HI) { deg -= len; midi = degreeMidi(info, deg); }

        /* 실제 울리는 음(튜닝 보정)에 맞춰 줄/프렛 */
        var sounding = midi + shift;
        var posn = positionFor(sounding, song.tuning, prevPos);
        if (!posn) continue;

        var vel = strong ? 96 + Math.round(rng() * 14) : 78 + Math.round(rng() * 12);
        if (sec.chorus) vel += 6;

        melody.push({ b: Math.round(beat * 1e4) / 1e4, d: Math.round(dur * 100) / 100, n: sounding, v: Math.min(120, vel), s: posn.s, f: posn.f });
        if (posIn4 <= 1) {
          motif.deltas = motif.deltas || [];
          if (motif.deltas.length < 12) motif.deltas.push(prevMidi == null ? 0 : midi - prevMidi);
        }
        prevMidi = midi;
        prevPos = posn;
      }
    }

    /* 같은 악기 한 성부 — 겹치지 않게 */
    melody.sort(function (a, b) { return a.b - b.b; });
    for (var i = 0; i < melody.length - 1; i++) {
      var room = melody[i + 1].b - melody[i].b - 0.02;
      if (room > 0.1 && melody[i].d > room) melody[i].d = room;
    }
    return avoidClashes(melody, song);
  }

  /** 리듬·베이스와 단2도가 부딪히는 음을 이웃 음/쉼으로 */
  function avoidClashes(notes, song) {
    var others = [];
    (song.tracks || []).forEach(function (t) {
      if (t.id === "melody" || t.role === "drums") return;
      (t.notes || []).forEach(function (n) {
        others.push({ b: n.b, d: n.d, n: n.n });
      });
    });
    if (!others.length) return notes;
    var shift = tuningShift(song.tuning);
    function chordAtBeat(beat) {
      var cur = null;
      (song.chords || []).forEach(function (c) { if (Number(c.b) <= beat + 1e-9) cur = c; });
      return cur;
    }
    var out = [];
    notes.forEach(function (n) {
      var clash = others.some(function (o) {
        if (!(o.b < n.b + n.d - 1e-6 && o.b + o.d > n.b + 1e-6)) return false;
        var d = Math.abs(mod12(n.n) - mod12(o.n));
        return d === 1 || d === 11;
      });
      if (!clash) { out.push(n); return; }
      /* 1순위: 그 코드의 스케일·코드톤 (조성 유지), 2순위: 반음 이웃 */
      var ch = chordAtBeat(n.b);
      var info = ch ? chordInfo(ch.name) : null;
      var kk = songKeyInfo(song);
      var keyPcs = kk.scale.map(function (iv) { return mod12(kk.rootPc + iv); });
      var pcs = info ? info.scalePcs.concat(info.tonePcs, keyPcs) : keyPcs;
      var tonal = [];
      if (pcs.length) {
        for (var mm = LO + shift; mm <= HI + shift; mm++) {
          if (pcs.indexOf(mod12(mm - shift)) !== -1) tonal.push(mm);
        }
        tonal.sort(function (a, b) { return Math.abs(a - n.n) - Math.abs(b - n.n); });
      }
      var cands = tonal.concat([n.n + 1, n.n - 1, n.n + 2, n.n - 2, n.n + 3, n.n - 3]);
      for (var i = 0; i < cands.length; i++) {
        var m = cands[i];
        if (m < LO + shift || m > HI + shift) continue;
        var bad = others.some(function (o) {
          if (!(o.b < n.b + n.d - 1e-6 && o.b + o.d > n.b + 1e-6)) return false;
          var d = Math.abs(mod12(m) - mod12(o.n));
          return d === 1 || d === 11;
        });
        if (bad) continue;
        var pos = positionFor(m, song.tuning, { s: n.s, f: n.f });
        if (!pos) continue;
        out.push({ b: n.b, d: n.d, n: m, v: n.v, s: pos.s, f: pos.f });
        return;
      }
      /* 옮길 곳이 없으면 쉼 */
    });
    return out;
  }

  /** 곡에 멜로디 트랙을 붙인다 (여러 번 불러도 한 번만) */
  function attach(song) {
    if (!song || !song.tracks) return song;
    if (song.tracks.some(function (t) { return t.id === "melody"; })) return song;
    if (song.format === "midi" && song.builtin === false) return song;   /* 사용자가 올린 .mid 는 그대로 */
    var notes = build(song);
    if (!notes.length) return song;
    song.tracks.push({
      id: "melody",
      name: "Lead Melody",
      role: "melody",
      program: 30,
      volume: 0.78,
      instrument: "guitar",
      generated: "rgm-melody-v" + VERSION,
      notes: notes
    });
    if (song.tabTracks && song.tabTracks.indexOf("melody") === -1) {
      /* TAB은 기존 Lead/Rhythm 그대로 — 멜로디는 믹서·지판에서 */
    }
    return song;
  }

  return {
    build: build,
    attach: attach,
    avoidClashes: avoidClashes,
    chordInfo: chordInfo,
    parseChord: parseChord,
    positionFor: positionFor,
    songKeyInfo: songKeyInfo,
    VERSION: VERSION,
    LO: LO,
    HI: HI
  };
});
