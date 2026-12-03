/*!
 * JGAMELODY — 코드 차트로 만드는 스탠다드 테마 멜로디
 * ---------------------------------------------------------------
 * iReal Pro식 코드 차트(마디·코드·박)만으로 리드 멜로디 라인을 만든다.
 *  · 곡의 섹션 구조(AABA 등)를 따라 8마디 테마를 만들고, 같은 코드 진행이
 *    반복되는 섹션은 같은 선율을 그대로 다시 쓴다 → 머리(헤드)처럼 들린다.
 *  · 스윙은 셋잇단 8분음표(2/3박), 보사노바는 스트레이트 8분음표 리듬 세포.
 *  · 강박(1·3박)은 코드톤, 약박은 코드 스케일의 경과음. 프레이즈 끝은
 *    근음·3도·5도로 착지한다.
 *  · 반주(베이스·컴핑)와 반음(단2도·b9)이 부딪히는 음은 이웃 스케일 음으로
 *    옮기거나 쉼으로 바꾼다 (avoidClashes).
 *
 * 순수 함수라 Node 테스트에서 그대로 쓸 수 있다.
 */
(function (root, factory) {
  if (typeof module === "object" && module.exports) {
    var JGA = require("./theory.js");
    var api = factory(JGA);
    JGA.Melody = api;
    module.exports = api;
  } else {
    var api = factory(root.JGA);
    root.JGAMELODY = api;
    if (root.JGA) root.JGA.Melody = api;
  }
})(typeof self !== "undefined" ? self : this, function (JGA) {
  "use strict";

  var LO = 60;              /* C4 — 컴핑(G3~C5)보다 위에서 시작 */
  var HI = 84;              /* C6 */
  var CENTER = 70;          /* Bb4 */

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

  /* ---- 화음 성질 → 멜로디 스케일 (반음 간격) ---- */
  var SCALES = {
    maj7: [0, 2, 4, 5, 7, 9, 11],
    maj: [0, 2, 4, 5, 7, 9, 11],
    "6": [0, 2, 4, 5, 7, 9, 11],
    add9: [0, 2, 4, 5, 7, 9, 11],
    m7: [0, 2, 3, 5, 7, 9, 10],
    m: [0, 2, 3, 5, 7, 8, 10],
    m6: [0, 2, 3, 5, 7, 9, 10],
    "7": [0, 2, 4, 5, 7, 9, 10],
    "7sus": [0, 2, 5, 7, 9, 10],
    "7alt": [0, 1, 3, 4, 6, 8, 10],
    "7#5": [0, 1, 3, 4, 6, 8, 10],
    "7b5": [0, 2, 4, 6, 8, 10],
    m7b5: [0, 1, 3, 5, 6, 8, 10],
    dim7: [0, 2, 3, 5, 6, 8, 9, 11],
    dim: [0, 2, 3, 5, 6, 8, 9, 11]
  };

  function chordInfo(symbol) {
    var p = JGA.parseChord(symbol);
    var q = JGA.QUALITIES[p.quality] || JGA.QUALITIES.maj7;
    var rootPc = mod12(JGA.pc(p.root));
    var scale = SCALES[p.quality] || SCALES.maj7;
    var tones = q.intervals.map(function (iv) { return mod12(rootPc + iv); });
    var guides = q.guide.map(function (i) { return tones[i]; });
    return {
      symbol: symbol,
      rootPc: rootPc,
      quality: p.quality,
      scalePcs: scale.map(function (iv) { return mod12(rootPc + iv); }),
      tonePcs: tones,
      guidePcs: guides
    };
  }

  /* ---- 리듬 세포 (마디 안 onset·길이, 박) ---- */
  var SWING_CELLS = [
    [[0, 1.0], [1.0, 0.66], [1.66, 0.34], [2.0, 1.33], [3.33, 0.67]],
    [[0, 0.66], [0.66, 0.34], [1.0, 1.0], [2.0, 0.66], [2.66, 0.34], [3.0, 1.0]],
    [[0, 1.5], [1.5, 0.5], [2.0, 0.5], [2.5, 0.5], [3.0, 1.0]],
    [[0.66, 0.34], [1.0, 1.0], [2.0, 2.0]],
    [[0, 2.0], [2.0, 0.66], [2.66, 0.34], [3.0, 1.0]],
    [[0, 0.66], [0.66, 0.34], [1.0, 0.66], [1.66, 0.34], [2.0, 1.0], [3.0, 0.5], [3.5, 0.5]]
  ];
  var BOSSA_CELLS = [
    [[0, 1.0], [1.0, 0.5], [1.5, 0.5], [2.0, 1.0], [3.0, 1.0]],
    [[0, 0.5], [0.5, 0.5], [1.0, 1.0], [2.0, 1.5], [3.5, 0.5]],
    [[0, 1.5], [1.5, 0.5], [2.0, 1.0], [3.0, 1.0]],
    [[0, 2.0], [2.0, 1.0], [3.0, 1.0]],
    [[0, 0.5], [0.5, 0.5], [1.5, 0.5], [2.0, 1.0], [3.0, 1.0]]
  ];

  function cellsFor(groove) { return groove === "bossa" ? BOSSA_CELLS : SWING_CELLS; }

  /** 코드 심볼 — 원키(orig)가 있으면 그걸로 만든다 (이조해도 같은 선율) */
  function symbolOf(ch) { return (ch && (ch.orig || ch.symbol)) || ""; }

  /** 마디의 beat 위치에서 울리는 코드 */
  function chordAt(chords, beat) {
    if (!chords || !chords.length) return null;
    var found = null;
    for (var i = 0; i < chords.length; i++) {
      var b = Number(chords[i].beat) || 0;
      if (b <= beat + 1e-9) found = chords[i];
    }
    return found || chords[0];
  }

  /** 코드가 바뀌는 다음 시각 (마디 안) */
  function nextChange(chords, beat, barBeats) {
    var out = barBeats;
    (chords || []).forEach(function (c) {
      var b = Number(c.beat) || 0;
      if (b > beat + 1e-9 && b < out) out = b;
    });
    return out;
  }

  function pcIn(pc, pcs) { return pcs.indexOf(mod12(pc)) !== -1; }

  /** midi 후보 중 pc 집합에 속하는 음 */
  function candidates(pcs, lo, hi) {
    var out = [];
    for (var m = lo; m <= hi; m++) if (pcIn(m, pcs)) out.push(m);
    return out;
  }

  /** ref 근처에서 가장 가까운 스케일 음 */
  function nearest(midis, ref) {
    var best = midis[0], bestD = Infinity;
    midis.forEach(function (m) {
      var d = Math.abs(m - ref);
      if (d < bestD) { bestD = d; best = m; }
    });
    return best;
  }

  /* ---- 화음 스케일의 도수(degree) 공간 ----
   * 도수 0 = 근음, 7 = 한 옥타브 위 근음. 이 공간에서 한 칸씩 움직이면
   * 음정이 아니라 음계의 계단으로 움직여서 선율이 자연스럽다. */
  function scaleSteps(info) {
    return SCALES[info.quality] || SCALES.maj7;
  }

  function scaleLen(info) {
    return scaleSteps(info).length || 7;
  }

  function degreeBase(info) {
    return 60 + mod12(info.rootPc);       /* 근음이 C4~B4 사이에 오도록 */
  }

  function degreeMidi(info, deg) {
    var iv = scaleSteps(info);
    var len = iv.length || 7;
    var oct = Math.floor(deg / len);
    var idx = ((deg % len) + len) % len;
    return degreeBase(info) + oct * 12 + iv[idx];
  }

  /** midi 에 가장 가까운 도수 */
  function degreeNear(info, midi) {
    var best = 0, bestD = Infinity;
    var len = scaleLen(info);
    for (var d = -len; d <= len * 3; d++) {
      var m = degreeMidi(info, d);
      var dist = Math.abs(m - midi);
      if (dist < bestD) { bestD = dist; best = d; }
    }
    return best;
  }

  /** 도수 → 코드톤(근음·3도·5도·7도) 도수 집합 */
  function chordDegrees(info) {
    var iv = scaleSteps(info);
    var toneIvs = info.tonePcs.map(function (pc) { return mod12(pc - info.rootPc); });
    var out = [];
    for (var i = 0; i < iv.length; i++) {
      if (toneIvs.indexOf(iv[i]) !== -1) out.push(i);
    }
    return out;
  }

  function isChordDegree(info, deg) {
    var len = scaleLen(info);
    var idx = ((deg % len) + len) % len;
    return chordDegrees(info).indexOf(idx) !== -1;
  }

  /** 강박이 코드톤이 되도록 위아래 한 칸 안에서 조정 */
  function snapToChordTone(info, deg) {
    if (isChordDegree(info, deg)) return deg;
    var up = deg + 1, down = deg - 1;
    var upOk = isChordDegree(info, up), downOk = isChordDegree(info, down);
    if (upOk && downOk) return up;        /* 위로 향하는 편이 밝게 들린다 */
    if (upOk) return up;
    if (downOk) return down;
    return deg;
  }

  /** 마디별 목표 음높이 — 8마디 프레이즈의 아치 (반음) */
  var ARCH = [0, 1, 2, 4, 3, 2, 1, -2];

  /** 8마디 프레이즈의 마디별 리듬 세포 번호 */
  function phraseCells(groove, rng, nBars) {
    var n = cellsFor(groove).length;
    var a = Math.floor(rng() * n);
    var b = Math.floor(rng() * n);
    var out = [a, b, a, b, Math.floor(rng() * n), Math.floor(rng() * n),
      groove === "bossa" ? 2 : 1, groove === "bossa" ? 3 : 3];
    return out.slice(0, nBars);
  }

  /** 한 섹션(보통 8마디)의 테마 만들기 */
  function makeTheme(block, startBeat, groove, seed, phraseIndex, restProb) {
    var rng = seeded(seed ^ hash32(phraseIndex * 2654435761));
    var rest = restProb == null ? 0.3 : restProb;
    var cells = cellsFor(groove);
    var notes = [];
    var prevDeg = null;
    var prevMidi = null;
    var dir = 1;
    var motifDeltas = [];      /* 1~2마디의 음정 진행(반음) → 3~4마디에 변주 반복 */
    var motifCells = phraseCells(groove, rng, 8);

    var nBars = block.length;
    for (var bi = 0; bi < nBars; bi++) {
      var bar = block[bi];
      var barBeats = Number(bar.beats) || 4;
      var chords = (bar.chords || []).filter(function (c) { return c && c.symbol; });
      if (!chords.length) continue;
      var pos = bi % 8;
      var isLast = bi === nBars - 1 || pos === 7;
      /* 숨 고르는 마디: 프레이즈에 여백을 만들어 선율이 숨 쉬게 한다 */
      var breath = pos !== 7 && pos !== 0 && rng() < Math.min(0.42, restProb * 0.95);
      var cellIdx = motifCells[pos];
      var cell;
      if (breath) {
        cell = [[0, 2.2], [rng() < 0.5 ? 2.5 : 2.66, 1.2]];
      } else {
        cell = (cells[cellIdx] || cells[0]).filter(function (e) { return e[0] < barBeats - 1e-9; });
      }
      if (!cell.length) continue;

      var barBase = bar._offset || 0;
      var target = CENTER + ARCH[pos] + (phraseIndex % 2 ? 1 : 0);

      for (var ni = 0; ni < cell.length; ni++) {
        var onset = cell[ni][0];
        var dur = cell[ni][1];
        var ch = chordAt(chords, onset);
        if (!ch) continue;
        var info = chordInfo(symbolOf(ch));
        var strong = Math.abs(onset / 2 - Math.round(onset / 2)) < 1e-6;
        var end = nextChange(chords, onset, barBeats);
        dur = Math.min(dur, end - onset);
        if (dur < 0.18) continue;

        var downbeat = Math.abs(onset) < 1e-6;
        if (!breath && !(isLast && ni === cell.length - 1) && rng() < 0.12) continue;

        var deg;
        if ((pos === 2 || pos === 3) && motifDeltas[ni] != null && prevMidi != null) {
          /* 3~4마디: 1~2마디의 음정 윤곽을 되풀이 (같은 모양, 다른 화음) */
          deg = degreeNear(info, prevMidi + motifDeltas[ni]);
        } else if (pos === 6) {
          /* 6마디: 하행 카덴스 */
          var step = rng() < 0.7 ? 1 : 2;
          deg = prevDeg == null ? degreeNear(info, target) : prevDeg - step;
        } else if (prevDeg == null) {
          var start = snapToChordTone(info, degreeNear(info, CENTER));
          deg = start;
        } else {
          var targetDeg = degreeNear(info, target);
          var bias = targetDeg - prevDeg;
          if (bias > 1) dir = 1;
          else if (bias < -1) dir = -1;
          else if (rng() < 0.28) dir = -dir;      /* 같은 방향만 계속 가지 않게 */
          var r = rng();
          var stepSize = r < 0.5 ? 1 : r < 0.82 ? 2 : r < 0.95 ? 3 : 4;
          deg = prevDeg + dir * stepSize;
        }

        /* 같은 음이 계속 반복되지 않게 먼저 한 칸 움직인다 */
        if (prevMidi != null && degreeMidi(info, deg) === prevMidi && !isLast) deg += dir;

        /* 강박은 코드톤 — 단, 카덴스 마지막 음은 아래에서 착지 */
        if (strong && !(isLast && ni === cell.length - 1)) deg = snapToChordTone(info, deg);

        /* 코드톤으로 맞춘 뒤에도 직전 음과 같으면 한 칸 더 움직인다 */
        for (var g2 = 0; prevMidi != null && degreeMidi(info, deg) === prevMidi && !isLast && g2 < 3; g2++) {
          deg += dir;
          if (strong) deg = snapToChordTone(info, deg);
        }

        /* 프레이즈 마지막 음: 코드톤(3도·근음 우선)으로 길게 착지 */
        if (isLast && ni === cell.length - 1) {
          var tones = chordDegrees(info);
          var want = [1, 0, 2].filter(function (d) { return tones.indexOf(d) !== -1; });
          var landDeg = want.length ? want[0] : tones[0];
          var near = landDeg;
          var octs = scaleLen(info);
          for (var k = octs; k >= -octs; k -= octs) {
            var candDeg = landDeg + k;
            if (Math.abs(degreeMidi(info, candDeg) - target) < Math.abs(degreeMidi(info, near) - target)) near = candDeg;
          }
          deg = near;
          dur = Math.max(dur, Math.min(2.4, barBeats - onset));
        }

        /* 음역 유지 */
        var stepOct = scaleLen(info);
        while (degreeMidi(info, deg) < LO) deg += stepOct;
        while (degreeMidi(info, deg) > HI) deg -= stepOct;
        var midi = degreeMidi(info, deg);
        var len2 = scaleLen(info);
        /* 옥타브 도약으로 튀지 않게 — 직전 음에서 7반음 안쪽 옥타브로 맞춘다 */
        if (prevMidi != null) {
          while (midi - prevMidi > 7 && midi - 12 >= LO) { deg -= len2; midi -= 12; }
          while (prevMidi - midi > 7 && midi + 12 <= HI) { deg += len2; midi += 12; }
        }
        while (midi < LO) { deg += len2; midi = degreeMidi(info, deg); }
        while (midi > HI) { deg -= len2; midi = degreeMidi(info, deg); }

        var vel = strong ? 0.78 + rng() * 0.08 : 0.62 + rng() * 0.1;
        notes.push({
          b: barBase + onset,
          d: Math.max(0.2, dur * 0.94),
          n: midi,
          v: Math.round(vel * 100) / 100
        });
        if (bi <= 1 && motifDeltas.length < 12) {
          motifDeltas.push(prevMidi == null ? 0 : midi - prevMidi);
        }
        prevDeg = deg;
        prevMidi = midi;
      }
    }
    return notes;
  }

  /** 마디 오프셋(플레이리스트 시작 기준 박) 계산 */
  function withOffsets(bars) {
    var acc = 0;
    return (bars || []).map(function (bar) {
      var copy = {
        beats: Number(bar.beats) || 4,
        chords: bar.chords || [],
        section: bar.section || "",
        _offset: acc
      };
      acc += copy.beats;
      return copy;
    });
  }

  /** 섹션 나누기 — section 라벨이 있으면 라벨, 없으면 8마디씩 */
  function splitSections(bars) {
    var out = [];
    var cur = null;
    (bars || []).forEach(function (bar, i) {
      var label = bar.section || ("__" + Math.floor(i / 8));
      if (!cur || cur.label !== label) {
        cur = { label: label, bars: [], start: i };
        out.push(cur);
      }
      cur.bars.push(bar);
    });
    return out;
  }

  function chordsKey(bars) {
    return bars.map(function (bar) {
      return (bar.chords || []).map(function (c) {
        return (Number(c.beat) || 0) + ":" + c.symbol;
      }).join("|");
    }).join("/");
  }

  /**
   * 곡 전체 멜로디.
   * bars: [{beats, chords:[{beat,symbol}], section}]
   * opts: {groove:'swing'|'bossa', seed:'song id', transpose:반음}
   */
  function build(bars, opts) {
    opts = opts || {};
    var groove = opts.groove === "bossa" ? "bossa" : "swing";
    var seed = strHash(opts.seed == null ? "jazz" : opts.seed);
    /* 발라드는 성기게, 비밥은 촘촘하게 — 곡 템포로 프레이즈 밀도를 정한다 */
    var tempo = Number(opts.tempo) || 120;
    var restProb = Math.max(0.16, Math.min(0.46, 0.44 - (tempo - 80) * 0.0018));
    if (groove === "bossa") restProb = Math.min(restProb, 0.3);
    var list = withOffsets(bars);
    if (!list.length) return [];
    var sections = splitSections(list);
    var seen = {};
    var out = [];

    sections.forEach(function (sec, si) {
      var key = chordsKey(sec.bars);
      if (seen[key] != null) {
        /* 같은 코드 진행이 돌아오면 같은 테마를 그대로 (머리 반복) */
        var src = seen[key];
        src.forEach(function (n) {
          out.push({ b: n.b + (sec.bars[0]._offset - src.offset), d: n.d, n: n.n, v: n.v });
        });
        /* 반복 테마의 기준 오프셋 저장 */
        return;
      }
      var notes = [];
      /* 섹션이 8마디보다 길면 8마디 프레이즈로 나눠 만든다 */
      for (var i = 0; i < sec.bars.length; i += 8) {
        var block = sec.bars.slice(i, i + 8);
        notes = notes.concat(makeTheme(block, block[0]._offset, groove, seed, si * 7 + Math.floor(i / 8), restProb));
      }
      notes.sort(function (a, b) { return a.b - b.b; });
      seen[key] = notes;
      seen[key].offset = sec.bars[0]._offset;
      notes.forEach(function (n) { out.push({ b: n.b, d: n.d, n: n.n, v: n.v }); });
    });

    out.sort(function (a, b) {
      return a.b - b.b || a.n - b.n;
    });
    /* 부동소수 오차 제거 — 섹션 반복이 정확히 같은 값이 되도록 */
    out.forEach(function (n) {
      n.b = Math.round(n.b * 1e6) / 1e6;
      n.d = Math.round(n.d * 1e6) / 1e6;
    });
    /* 같은 멜로디 악기라 겹치지 않게: 다음 음 시작 전에 놓아준다 */
    for (var i = 0; i < out.length - 1; i++) {
      var room = out[i + 1].b - out[i].b - 0.03;
      if (room > 0.1 && out[i].d > room) out[i].d = room;
    }
    if (opts.transpose) {
      var t = Math.round(Number(opts.transpose) || 0);
      out.forEach(function (n) { n.n += t; });
    }
    return out;
  }

  /**
   * 반주와 반음(단2도)이 부딪히는 멜로디 음을 정리한다.
   * events: buildEvents 결과 중 bass·comp 이벤트 (beat 기준 전체 박)
   * 반환: 새 배열. 부딪히는 음은 스케일 안의 이웃 음으로 옮기고,
   *       옮길 곳이 없으면 그 음을 쉼으로 만든다.
   */
  function avoidClashes(notes, events, bars, transpose) {
    if (!notes || !notes.length) return [];
    var sonor = (events || []).filter(function (e) { return e.type === "bass" || e.type === "comp"; });
    var list = withOffsets(bars);
    var t = Math.round(Number(transpose) || 0);
    function shiftInfo(info) {
      if (!info || !t) return info;
      function sh(pc) { return mod12(pc + t); }
      return {
        symbol: info.symbol,
        rootPc: sh(info.rootPc),
        quality: info.quality,
        scalePcs: info.scalePcs.map(sh),
        tonePcs: info.tonePcs.map(sh),
        guidePcs: info.guidePcs.map(sh)
      };
    }
    function chordInfoAt(beat) {
      var acc = 0;
      for (var i = 0; i < list.length; i++) {
        var b = list[i];
        if (beat < acc + b.beats - 1e-9) {
          var ch = chordAt(b.chords || [], beat - acc);
          return ch ? shiftInfo(chordInfo(symbolOf(ch))) : null;
        }
        acc += b.beats;
      }
      var last = list[list.length - 1];
      var ch2 = last && chordAt(last.chords || [], 0);
      return ch2 ? shiftInfo(chordInfo(symbolOf(ch2))) : null;
    }
    function pcDist(a, b) {
      var d = Math.abs(mod12(a) - mod12(b));
      return Math.min(d, 12 - d);
    }
    function soundingAt(beat, dur) {
      var out = [];
      sonor.forEach(function (e) {
        if (e.beat < beat + dur - 1e-6 && e.beat + (Number(e.dur) || 0) > beat + 1e-6) {
          if (e.type === "bass") out.push(e.midi);
          else (e.midis || []).forEach(function (m) { out.push(m); });
        }
      });
      return out;
    }
    function clash(midi, beat, dur) {
      var s = soundingAt(beat, dur);
      for (var i = 0; i < s.length; i++) {
        if (pcDist(midi, s[i]) === 1) return true;
      }
      return false;
    }
    var out = [];
    notes.forEach(function (note) {
      var info = chordInfoAt(note.b);
      var pool = info ? candidates(info.scalePcs, LO - 12, HI + 12) : [note.n];
      var midi = note.n;
      if (clash(midi, note.b, note.d)) {
        var moved = false;
        /* 코드톤을 먼저, 그다음 스케일 음 — 강박의 화성 닻을 지킨다 */
        var tones = info ? candidates(info.tonePcs, LO - 12, HI + 12) : [];
        var order = tones.concat(pool.filter(function (m) { return tones.indexOf(m) === -1; }))
          .sort(function (a, b) { return Math.abs(a - note.n) - Math.abs(b - note.n); });
        for (var i = 0; i < order.length && i < 30; i++) {
          if (order[i] === note.n) continue;
          if (!clash(order[i], note.b, note.d)) { midi = order[i]; moved = true; break; }
        }
        if (!moved) return;       /* 쉼 */
      }
      /* 음역 유지 */
      while (midi < LO) midi += 12;
      while (midi > HI) midi -= 12;
      out.push({ b: note.b, d: note.d, n: midi, v: note.v });
    });
    return out;
  }

  return {
    build: build,
    avoidClashes: avoidClashes,
    chordInfo: chordInfo,
    chordAt: chordAt,
    splitSections: splitSections,
    cellsFor: cellsFor,
    LO: LO,
    HI: HI
  };
});
