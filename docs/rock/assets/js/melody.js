/*!
 * RGMMELODY — 락·블루스 곡의 리드 멜로디 (v19)
 * ---------------------------------------------------------------
 * 곡의 키·코드·마디·튜닝만으로 **박자가 어긋나지 않는** 리드 멜로디를 만든다.
 *
 *  · 박자 격자를 곡에서 먼저 읽는다.
 *      셔플/12·8 곡: 곡의 노트가 1/3박에 많이 놓여 있으면 1/3박 격자.
 *                    엇박 8분음표는 `박 + 2/3` (백킹 드럼과 같은 값).
 *      스트레이트 곡: 1/2박 격자.
 *    어떤 곡이든 멜로디 음은 이 격자 밖으로 나가지 않는다.
 *  · 마디 배열(song.bars)의 실제 박 수를 그대로 따른다 (2/4·3/4 마디 포함).
 *  · 프레이즈 = 4마디(진술 a · 응답 b · 진술 a · 카덴스 c). 카덴스는 길게
 *    착지하고 마디 끝을 비운다. 절/코러스/솔로에 따라 음역·셀 밀도를 바꾼다.
 *  · 강박은 코드톤, 그 사이는 키 스케일·펜타토닉 계단. 리프(낮은 음역)와
 *    겹치지 않도록 G4~D6에서 노래한다.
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
  var HI = 86;              /* D6 */
  var TPQ = 12;             /* 1박 = 12틱 (셔플 1/3박 = 4틱) */
  var VERSION = 19;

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

  /* ---- 리듬 세포: 4박 마디 (1박 = 12틱) ---- */
  var CELLS = {
    straight: [
      { a: [[0, 12], [12, 12], [24, 12], [36, 12]],
        b: [[0, 12], [12, 6], [18, 6], [24, 12], [36, 12]],
        c: [[0, 24], [24, 12]] },
      { a: [[0, 6], [6, 6], [12, 6], [18, 6], [24, 24]],
        b: [[0, 12], [12, 12], [24, 24]],
        c: [[0, 30]] },
      { a: [[0, 12], [12, 6], [18, 6], [24, 12], [36, 12]],
        b: [[0, 18], [18, 6], [24, 12], [36, 12]],
        c: [[0, 12], [12, 12]] },
      { a: [[0, 24], [24, 12], [36, 12]],
        b: [[0, 12], [12, 24], [36, 12]],
        c: [[0, 24], [24, 12]] }
    ],
    shuffle: [
      { a: [[0, 12], [12, 8], [20, 4], [24, 12], [36, 12]],
        b: [[0, 8], [8, 4], [12, 12], [24, 12], [36, 12]],
        c: [[0, 24], [24, 12]] },
      { a: [[0, 12], [12, 12], [24, 8], [32, 4], [36, 12]],
        b: [[0, 12], [12, 8], [20, 4], [24, 24]],
        c: [[0, 30]] },
      { a: [[0, 8], [8, 4], [12, 8], [20, 4], [24, 12], [36, 12]],
        b: [[0, 12], [12, 12], [24, 12], [36, 12]],
        c: [[0, 24], [24, 12]] },
      { a: [[0, 24], [24, 12], [36, 12]],
        b: [[0, 12], [12, 24], [36, 12]],
        c: [[0, 30]] }
    ]
  };

  /** 3박 마디(3/4) 세포 */
  var CELLS3 = {
    straight: [
      { a: [[0, 12], [12, 12], [24, 12]], b: [[0, 12], [12, 24]], c: [[0, 24]] },
      { a: [[0, 6], [6, 6], [12, 12], [24, 12]], b: [[0, 12], [12, 12], [24, 12]], c: [[0, 12], [12, 12]] }
    ],
    shuffle: [
      { a: [[0, 12], [12, 8], [20, 4], [24, 12]], b: [[0, 12], [12, 12], [24, 12]], c: [[0, 24]] },
      { a: [[0, 8], [8, 4], [12, 12], [24, 12]], b: [[0, 12], [12, 8], [20, 4], [24, 12]], c: [[0, 12], [12, 12]] }
    ]
  };

  /* ---- 곡의 박자 격자 읽기 ---- */
  function barStarts(bars) {
    var acc = 0, out = [];
    (bars || []).forEach(function (b) { out.push(acc); acc += Number(b) || 4; });
    return { starts: out, total: acc };
  }

  /** 곡의 노트가 1/3박에 얼마나 놓여 있는지 → 셔플(12/8) 곡 판별 */
  function detectGrid(song) {
    var third = 0, half = 0;
    (song.tracks || []).forEach(function (t) {
      if (t.role === "drums") return;
      (t.notes || []).forEach(function (n) {
        var f = (Number(n.b) || 0) % 1;
        if (Math.abs(f - 1 / 3) < 0.03 || Math.abs(f - 2 / 3) < 0.03) third++;
        else if (Math.abs(f - 0.5) < 0.03) half++;
      });
    });
    var h = (song.tracks || []).filter(function (t) { return t.role === "drums"; })[0];
    if (h) {
      (h.notes || []).forEach(function (n) {
        var f = (Number(n.b) || 0) % 1;
        if (Math.abs(f - 1 / 3) < 0.04 || Math.abs(f - 2 / 3) < 0.04) third += 1;
      });
    }
    return third >= Math.max(4, half * 0.35) ? "shuffle" : "straight";
  }

  /** 마디 길이에 맞는 리듬 세포 */
  function cellForBar(beats, grid, cell) {
    var n = Number(beats) || 4;
    if (n === 4) return cell;
    if (n === 3) return CELLS3[grid === "shuffle" ? "shuffle" : "straight"][0];
    if (n === 2) {
      var a = cell.a.filter(function (e) { return e[0] < 24; });
      if (!a.length) a = [[0, 12], [12, 12]];
      return { a: a, b: a, c: a.slice(0, 1) };
    }
    var out = [];
    for (var b = 0; b < n - 1e-9; b++) out.push([b * TPQ, TPQ]);
    return { a: out, b: out, c: [[0, Math.max(TPQ, (n - 1) * TPQ)]] };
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

  /* ---- 화성 골격 ---- */
  function isChordPc(info, pc) {
    for (var i = 0; i < info.tonePcs.length; i++) if (mod12(info.tonePcs[i]) === mod12(pc)) return true;
    return false;
  }

  function notesWithPcs(pcs, lo, hi) {
    var out = [];
    for (var m = lo; m <= hi; m++) if (pcs.indexOf(mod12(m)) !== -1) out.push(m);
    return out;
  }

  function nearestOf(list, ref) {
    var best = list[0], bestD = Infinity;
    for (var i = 0; i < list.length; i++) {
      var d = Math.abs(list[i] - ref);
      if (d < bestD) { bestD = d; best = list[i]; }
    }
    return best;
  }

  function stepIn(list, midi, dir) {
    var idx = list.indexOf(midi);
    if (idx === -1) return nearestOf(list, midi);
    idx = Math.max(0, Math.min(list.length - 1, idx + (dir >= 0 ? 1 : -1)));
    return list[idx];
  }

  /** 코드톤 중 목표에 가장 가까운 음 (직전 음에서 크게 벌어지지 않게) */
  function pickTone(info, ref, prev, keyPcs) {
    var pcs = info.tonePcs.concat(keyPcs || []);
    var pool = notesWithPcs(pcs, LO, HI);
    if (!pool.length) return Math.round(ref);
    var up = prev != null && ref > prev + 0.5;
    var down = prev != null && ref < prev - 0.5;
    var best = null, bestCost = Infinity;
    pool.forEach(function (m) {
      var cost = Math.abs(m - ref);
      if (prev != null) {
        cost += Math.abs(m - prev) * 0.4;
        if (Math.abs(m - prev) <= 2) cost -= 0.7;
        if (up && m < prev) cost += 2.2;
        if (down && m > prev) cost += 2.2;
      }
      if (cost < bestCost) { bestCost = cost; best = m; }
    });
    return best == null ? Math.round(ref) : best;
  }

  var ARCH = [0, 2, 4, -3];

  function sectionAt(song, barIdx) {
    var sec = (song.sections || []).filter(function (x) {
      return barIdx >= Number(x.startBar) && barIdx < Number(x.endBar);
    })[0];
    var name = sec ? String(sec.name) : "";
    return {
      name: name,
      chorus: /chorus|코러스/i.test(name),
      solo: /solo|솔로/i.test(name),
      intro: /intro/i.test(name)
    };
  }

  /* ---- 멜로디 생성 ---- */
  function build(song, opts) {
    opts = opts || {};
    var chords = (song.chords || []).filter(function (c) { return c && c.name; });
    var bars = song.bars || [];
    if (!chords.length || !bars.length) return [];

    var k = songKeyInfo(song);
    var shift = tuningShift(song.tuning);
    var grid = opts.grid || detectGrid(song);
    var cells = CELLS[grid];
    var rng = seeded(strHash(song.id || song.title || "rock"));
    var cellOffset = Math.floor(rng() * cells.length);
    var bs = barStarts(bars);
    var keyPcs = k.scale.map(function (iv) { return mod12(k.rootPc + iv); });
    var pentaPcs = k.penta.map(function (iv) { return mod12(k.rootPc + iv); });

    /* 마디별 앵커(코드톤) — 프레이즈 아치를 따라 */
    var anchors = [];
    var prev = null;
    bars.forEach(function (beats, bi) {
      var base = bs.starts[bi];
      var barEnd = base + (Number(beats) || 4);
      var sec = sectionAt(song, bi);
      var pos = bi % 4;
      var lift = sec.chorus ? 3 : sec.solo ? 2 : sec.intro ? -2 : 0;
      var ch = chordAt(chords, base);
      if (!ch) return;
      var info = chordInfo(ch.name);
      var ref = 74 + lift + ARCH[pos];
      if (prev != null) ref = (ref + prev) / 2 + (pos === 2 ? 1 : 0);
      var midi = pickTone(info, ref, prev, keyPcs);
      anchors.push({ beat: base, midi: midi });
      prev = midi;
      /* 마디 안에서 코드가 바뀌면 그 지점에도 코드톤 앵커 */
      chords.forEach(function (c) {
        var cb = Number(c.b) || 0;
        if (cb > base + 1e-6 && cb < barEnd - 1e-6) {
          var inf2 = chordInfo(c.name);
          var m2 = pickTone(inf2, midi + ARCH[pos] * 0.5, midi, keyPcs);
          anchors.push({ beat: cb, midi: m2 });
          prev = m2;
        }
      });
    });
    if (!anchors.length) return [];

    function around(beat) {
      var p = null, n = null;
      for (var i = 0; i < anchors.length; i++) {
        if (anchors[i].beat <= beat + 1e-6) p = anchors[i];
        else { n = anchors[i]; break; }
      }
      return { prev: p, next: n };
    }

    var melody = [];
    var prevMidi = null;
    var prevPos = null;

    for (var bi = 0; bi < bars.length; bi++) {
      var barBeats = Number(bars[bi]) || 4;
      var base = bs.starts[bi];
      var sec = sectionAt(song, bi);
      var pos = bi % 4;
      var phraseIdx = Math.floor(bi / 4);
      var cell = cells[(cellOffset + phraseIdx) % cells.length];
      var kind = pos === 1 ? "b" : pos === 3 ? "c" : "a";
      var shaped = cellForBar(barBeats, grid, cell);
      var rhythm = (shaped[kind] || []).filter(function (e) { return e[0] < barBeats * TPQ - 1e-9; });
      if (!rhythm.length) continue;
      if (pos === 0 && rhythm[0][0] !== 0) rhythm = [[0, TPQ]].concat(rhythm);

      for (var ni = 0; ni < rhythm.length; ni++) {
        var onsetT = rhythm[ni][0];
        var durT = rhythm[ni][1];
        var absTick = base * TPQ + onsetT;
        var beat = Math.floor(absTick / TPQ) + (absTick % TPQ) / TPQ;
        var onset = onsetT / TPQ;
        var ch = chordAt(chords, beat + 1e-6);
        if (!ch) continue;
        var info = chordInfo(ch.name);
        var end = chordEnd(chords, beat, base + barBeats);
        durT = Math.min(durT, (end - beat) * TPQ);
        if (durT < 3) continue;

        var strong = (onsetT % (TPQ * 2) === 0);
        var a = around(beat);
        var onAnchor = a.prev && Math.abs(a.prev.beat - beat) < 1e-6;
        var midi;

        if (onAnchor) {
          midi = a.prev.midi;
        } else {
          var P = a.prev, N = a.next, frac;
          if (P && N && N.beat - P.beat > 1e-6) frac = (beat - P.beat) / (N.beat - P.beat);
          else frac = 0.5;
          var baseMidi = P ? P.midi : (N ? N.midi : 74);
          var delta = (P && N) ? N.midi - P.midi : 0;
          var amp = pos === 3 ? 0 : (pos === 2 ? 2.4 : 1.8);
          var ideal = baseMidi + delta * frac + amp * Math.sin(Math.PI * frac);
          /* 펜타토닉을 뼈대로, 강박은 코드톤 */
          var pool = notesWithPcs(strong ? info.tonePcs.concat(keyPcs) : pentaPcs.concat(info.tonePcs), LO, HI);
          if (!pool.length) pool = notesWithPcs(keyPcs, LO, HI);
          if (!pool.length) pool = [Math.round(ideal)];
          midi = nearestOf(pool, ideal);
        }

        /* 직전 음에서 크게 튀지 않게 */
        if (prevMidi != null && !onAnchor) {
          var scale = notesWithPcs(keyPcs, LO, HI);
          if (scale.length) {
            while (midi - prevMidi > 8) midi = stepIn(scale, midi, -1);
            while (prevMidi - midi > 8) midi = stepIn(scale, midi, 1);
          }
        }
        /* 같은 음 연속 금지 */
        if (prevMidi != null && midi === prevMidi && !onAnchor) {
          var dir = (a.next && a.next.midi < midi) ? -1 : 1;
          var mv = stepIn(notesWithPcs(keyPcs, LO, HI), midi, dir);
          if (mv >= LO && mv <= HI) midi = mv;
        }
        /* 강박은 코드톤 */
        if (strong && !onAnchor) {
          var tones = notesWithPcs(info.tonePcs, LO, HI);
          if (tones.length) {
            var t2 = nearestOf(tones, midi);
            if (prevMidi != null && t2 === prevMidi) {
              var alt = null;
              tones.forEach(function (m) {
                if (m === prevMidi) return;
                if (alt == null || Math.abs(m - midi) < Math.abs(alt - midi)) alt = m;
              });
              if (alt != null) t2 = alt;
            }
            midi = t2;
          }
        }
        while (midi < LO) midi += 12;
        while (midi > HI) midi -= 12;

        var sounding = midi + shift;
        var posn = positionFor(sounding, song.tuning, prevPos);
        if (!posn) continue;

        var cadenceEnd = (pos === 3 && ni === rhythm.length - 1);
        var vel = strong ? 98 : 80;
        if (sec.chorus) vel += 6;
        if (sec.solo) vel += 2;
        if (cadenceEnd) { vel = Math.min(116, vel + 2); durT = Math.max(durT, Math.min(TPQ * 3, barBeats * TPQ - onsetT)); }

        melody.push({
          b: Math.round(beat * 1e4) / 1e4,
          d: Math.round((durT / TPQ) * 100) / 100,
          n: sounding,
          v: Math.min(120, Math.round(vel)),
          s: posn.s,
          f: posn.f
        });
        prevMidi = midi;
        prevPos = posn;
      }
    }

    melody.sort(function (x, y) { return x.b - y.b; });
    for (var i = 0; i < melody.length - 1; i++) {
      var room = melody[i + 1].b - melody[i].b - 0.02;
      if (room > 0.08 && melody[i].d > room) melody[i].d = room;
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
      var ch = chordAtBeat(n.b);
      var info = ch ? chordInfo(ch.name) : null;
      var kk = songKeyInfo(song);
      var keyPcs = kk.scale.map(function (iv) { return mod12(kk.rootPc + iv); });
      var pcs = info ? info.scalePcs.concat(info.tonePcs, keyPcs) : keyPcs;
      var tonal = [];
      for (var mm = LO + shift; mm <= HI + shift; mm++) {
        if (pcs.indexOf(mod12(mm - shift)) !== -1) tonal.push(mm);
      }
      tonal.sort(function (a, b) { return Math.abs(a - n.n) - Math.abs(b - n.n); });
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
    detectGrid: detectGrid,
    VERSION: VERSION,
    TPQ: TPQ,
    LO: LO,
    HI: HI
  };
});
