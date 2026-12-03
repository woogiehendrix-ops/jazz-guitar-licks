/*!
 * JGAMELODY — 재즈 스탠다드 테마 선율 엔진 (v19)
 * ---------------------------------------------------------------
 * 코드 차트(마디·코드·박)로 **박자가 정확한** 테마 선율을 만든다.
 *
 *  · 모든 리듬은 그루브의 격자 위에만 놓는다.
 *      스윙  : 1/3박 격자 — 엇박 8분음표는 반드시 `박 + 2/3`
 *              (backing.js 드럼 라이드 스킵과 같은 값). 스트레이트 0.5박 없음.
 *      보사노바: 1/2박 격자 — 스트레이트 8분음표·싱코페이션.
 *  · 화성 골격(가이드톤 라인)을 먼저 정하고, 그 사이를 스케일 계단으로 잇는다.
 *      → 마디마다 코드톤(3·7도)에 닿고, 음정은 대부분 한 칸(2도) 진행.
 *  · 4마디 프레이즈 = 진술(a) · 응답(b) · 진술(a) · 카덴스(c). 카덴스는 길게
 *    착지하고 마지막 박을 비워 숨을 쉰다. 같은 코드 진행이 돌아오면 같은 선율.
 *  · 곡별 데이터(data/melodies.json)가 있으면 그 선율을 그대로 쓴다.
 *    (사용자가 코드 차트만 입력한 곡은 같은 엔진으로 즉석에서 만든다.)
 *  · 반주와 반음(단2도·b9)이 부딪히는 음은 이웃 스케일 음/쉼으로 정리.
 *
 * 순수 함수 — Node 테스트에서 그대로 쓴다.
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

  var LO = 60;              /* C4 */
  var HI = 84;              /* C6 */
  var CENTER = 67;          /* G4 — 노래하기 좋은 중심 */
  var TPQ = 12;             /* 1박 = 12틱 (1/3박 = 4틱, 정확한 셋잇단) */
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

  function symbolOf(ch) { return (ch && (ch.orig || ch.symbol)) || ""; }

  function chordAt(chords, beat) {
    if (!chords || !chords.length) return null;
    var found = null;
    for (var i = 0; i < chords.length; i++) {
      var b = Number(chords[i].beat) || 0;
      if (b <= beat + 1e-9) found = chords[i];
    }
    return found || chords[0];
  }

  /* ================================================================
   * 1. 리듬 — 그루브 격자 위의 프레이즈 세포
   *    단위: 틱 (1박 = 12틱). 스윙 엇박 = 박 + 8틱(=2/3박).
   * ============================================================== */

  /* 4박 마디 세포: a(진술) · b(응답) · c(카덴스) */
  var CELLS = {
    swing: {
      dense: [
        { a: [[0, 8], [8, 4], [12, 8], [20, 4], [24, 12], [36, 12]],
          b: [[0, 12], [12, 8], [20, 4], [24, 8], [32, 4], [36, 8]],
          c: [[0, 24], [24, 12]] },
        { a: [[8, 4], [12, 12], [24, 8], [32, 4], [36, 12]],
          b: [[0, 8], [8, 4], [12, 8], [20, 4], [24, 24]],
          c: [[0, 30]] },
        { a: [[0, 12], [12, 8], [20, 4], [24, 12]],
          b: [[0, 8], [8, 4], [12, 12], [24, 12]],
          c: [[0, 24], [24, 12]] }
      ],
      medium: [
        { a: [[0, 12], [12, 8], [20, 4], [24, 12], [36, 12]],
          b: [[0, 12], [12, 12], [24, 16], [40, 8]],
          c: [[0, 24], [24, 12]] },
        { a: [[0, 12], [12, 12], [24, 12], [36, 12]],
          b: [[0, 12], [12, 12], [24, 24]],
          c: [[0, 30]] },
        { a: [[0, 8], [8, 4], [12, 8], [20, 4], [24, 12], [36, 12]],
          b: [[0, 12], [12, 8], [20, 4], [24, 24]],
          c: [[0, 36]] }
      ],
      ballad: [
        { a: [[0, 24], [24, 12], [36, 12]],
          b: [[0, 36]],
          c: [[0, 30]] },
        { a: [[0, 12], [12, 24], [36, 8]],
          b: [[0, 24], [24, 12], [36, 8]],
          c: [[0, 24], [24, 12]] },
        { a: [[0, 12], [12, 24], [36, 12]],
          b: [[0, 24], [24, 24]],
          c: [[0, 24], [24, 12]] }
      ]
    },
    bossa: [
      { a: [[0, 12], [12, 6], [18, 6], [24, 12], [36, 12]],
        b: [[0, 6], [6, 6], [12, 12], [24, 18], [42, 6]],
        c: [[0, 24], [24, 12]] },
      { a: [[0, 18], [18, 6], [24, 12], [36, 12]],
        b: [[0, 12], [12, 12], [24, 12], [36, 12]],
        c: [[0, 30]] },
      { a: [[0, 6], [6, 6], [12, 6], [18, 6], [24, 12], [36, 12]],
        b: [[0, 12], [12, 18], [30, 6], [36, 12]],
        c: [[0, 24], [24, 12]] }
    ]
  };

  /* 3박 마디(3/4) 세포 */
  var CELLS3 = {
    swing: [
      { a: [[0, 12], [12, 8], [20, 4], [24, 12]], b: [[0, 12], [12, 12], [24, 12]], c: [[0, 24]] },
      { a: [[0, 8], [8, 4], [12, 12], [24, 12]], b: [[0, 12], [12, 8], [20, 4], [24, 12]], c: [[0, 12], [12, 12]] },
      { a: [[0, 12], [12, 12], [24, 12]], b: [[0, 12], [12, 8], [20, 4], [24, 12]], c: [[0, 24]] }
    ],
    bossa: [
      { a: [[0, 12], [12, 6], [18, 6], [24, 12]], b: [[0, 6], [6, 6], [12, 12], [24, 12]], c: [[0, 24]] },
      { a: [[0, 18], [18, 6], [24, 12]], b: [[0, 12], [12, 12], [24, 12]], c: [[0, 12], [12, 12]] }
    ]
  };

  function densityFor(groove, tempo) {
    if (groove === "bossa") return "bossa";
    if (tempo <= 96) return "ballad";
    if (tempo >= 176) return "dense";
    return "medium";
  }

  function cellsFor(groove, tempo) {
    if (groove === "bossa") return CELLS.bossa;
    return CELLS.swing[densityFor(groove, tempo)];
  }

  /** 마디 길이에 맞는 세포(없으면 4분음표 골격) */
  function cellForBar(beats, groove, cell) {
    var n = Number(beats) || 4;
    if (n === 4) return cell;
    var list = CELLS3[groove === "bossa" ? "bossa" : "swing"];
    if (n === 3) return list[0];        /* 3/4 곡은 첫 세포로 통일 */
    var out = [];
    for (var b = 0; b < n - 1e-9; b++) out.push([b * TPQ, TPQ]);
    return { a: out, b: out, c: [[0, Math.max(TPQ, (n - 1) * TPQ)]] };
  }

  /* ================================================================
   * 2. 화성 골격 — 가이드톤 라인
   * ============================================================== */

  function isChordPc(info, pc) {
    for (var i = 0; i < info.tonePcs.length; i++) if (mod12(info.tonePcs[i]) === mod12(pc)) return true;
    return false;
  }

  /** 마디에서 목표로 하는 코드톤 고르기 — 목표 음높이에 가깝고, 직전 음에서 크게 벌어지지 않게 */
  function pickGuide(info, ref, prev, wantAnchor) {
    var pcs = (info.guidePcs && info.guidePcs.length) ? info.guidePcs : info.tonePcs;
    if (!pcs.length) pcs = info.tonePcs;
    var best = null, bestCost = Infinity;
    var up = prev != null && ref > prev + 0.5;
    var down = prev != null && ref < prev - 0.5;
    for (var i = 0; i < pcs.length; i++) {
      var pc = mod12(pcs[i]);
      for (var m = LO; m <= HI; m++) {
        if (mod12(m) !== pc) continue;
        var cost = Math.abs(m - ref);
        if (prev != null) {
          cost += Math.abs(m - prev) * 0.3;
          if (Math.abs(m - prev) <= 2) cost -= 0.5;    /* 반음·온음 진행을 살짝 선호 */
          if (up && m < prev) cost += 2.4;             /* 목표가 위면 올라가는 쪽으로 */
          if (down && m > prev) cost += 2.4;
        }
        if (Math.abs(m - CENTER) > 11) cost += 2;
        if (wantAnchor && !isChordPc(info, pc)) cost += 6;
        if (cost < bestCost) { bestCost = cost; best = m; }
      }
    }
    return best == null ? Math.round(ref) : best;
  }

  /* 프레이즈 아치(반음) — 1마디 출발, 2마디 상승, 3마디 꼭대기, 4마디는 아래로 착지 */
  var ARCH = [0, 3, 6, -4];
  /* 프레이즈마다 시작 음높이를 조금씩 옮겨 32마디가 같은 높이에 머물지 않게 */
  var PHRASE_SHIFT = [0, 1, -2, 3, 0, -1, 2, 1];

  function chordChanges(bar, groove) {
    var cs = (bar.chords || []).filter(function (c) { return c && (c.symbol || c.orig); });
    var step = groove === "bossa" ? 2 : 3;
    var seen = [];
    cs.map(function (c) { return quantBeat(Number(c.beat) || 0, step); })
      .sort(function (a, b) { return a - b; })
      .forEach(function (b) { if (seen.indexOf(b) === -1 && b < bar.beats - 1e-9) seen.push(b); });
    if (!seen.length) seen = [0];
    /* 한 마디에 세 개 이상 바뀌면 첫 코드와 마지막 변화만 (선율이 정신없어지지 않게) */
    if (seen.length > 2) seen = [seen[0], seen[seen.length - 1]];
    return seen;
  }

  /** 박 위치를 그루브 격자에 맞춘다 — 스윙 k/3, 보사노바 k/2 */
  function quantBeat(beat, subs) {
    var n = Number(beat) || 0;
    return Math.round(n * subs) / subs;
  }

  function anchorsFor(list, groove) {
    var out = [];
    var prev = null;
    var phraseBase = null;
    list.forEach(function (bar, i) {
      var chords = (bar.chords || []).filter(function (c) { return c && (c.symbol || c.orig); });
      if (!chords.length) return;
      var pos = i % 4;
      var phraseIdx = Math.floor(i / 4);
      if (pos === 0) {
        var ch0 = chordAt(chords, 0);
        var info0 = chordInfo(symbolOf(ch0));
        var target = CENTER + PHRASE_SHIFT[phraseIdx % PHRASE_SHIFT.length];
        if (prev != null) target = (target * 2 + prev) / 3;   /* 앞 프레이즈와 너무 동떨어지지 않게 */
        phraseBase = pickGuide(info0, target, prev, true);
        if (phraseBase < LO + 3) phraseBase += 12;
        if (phraseBase > HI - 3) phraseBase -= 12;
      }
      chordChanges(bar, groove).forEach(function (bt) {
        var ch = chordAt(chords, bt);
        if (!ch) return;
        var info = chordInfo(symbolOf(ch));
        var ref = (phraseBase == null ? CENTER : phraseBase) + (bt === 0 ? ARCH[pos] : ARCH[pos] * 0.4);
        var midi = pickGuide(info, ref, prev, true);
        out.push({ beat: bar._offset + bt, midi: midi, info: info });
        prev = midi;
      });
    });
    return out;
  }

  function anchorAround(anchors, beat) {
    var p = null, n = null;
    for (var i = 0; i < anchors.length; i++) {
      if (anchors[i].beat <= beat + 1e-6) p = anchors[i];
      else { n = anchors[i]; break; }
    }
    return { prev: p, next: n };
  }

  /* ================================================================
   * 3. 선율 만들기
   * ============================================================== */

  function scaleMidis(info, lo, hi) {
    var out = [];
    for (var m = lo; m <= hi; m++) if (info.scalePcs.indexOf(mod12(m)) !== -1) out.push(m);
    return out;
  }

  function toneMidis(info, lo, hi) {
    var out = [];
    for (var m = lo; m <= hi; m++) if (info.tonePcs.indexOf(mod12(m)) !== -1) out.push(m);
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

  /** 스케일 위에서 한 칸 이동 */
  function stepMidi(info, midi, dir) {
    var list = scaleMidis(info, LO - 12, HI + 12);
    var idx = list.indexOf(midi);
    if (idx === -1) return nearestOf(list, midi);
    idx = Math.max(0, Math.min(list.length - 1, idx + (dir >= 0 ? 1 : -1)));
    return list[idx];
  }

  function composeSection(bars, groove, tempo, seed, sectionIndex) {
    var anchors = anchorsFor(bars, groove);
    if (!anchors.length) return [];
    var cells = cellsFor(groove, tempo);
    var rng = seeded(seed ^ 0x51ed270b);
    var cellOffset = Math.floor(rng() * cells.length);
    var notes = [];
    var prevMidi = null;
    var phraseCount = Math.ceil(bars.length / 4);

    for (var bi = 0; bi < bars.length; bi++) {
      var bar = bars[bi];
      var beats = Number(bar.beats) || 4;
      var chords = (bar.chords || []).filter(function (c) { return c && (c.symbol || c.orig); });
      if (!chords.length) continue;
      var pos = bi % 4;
      var phraseIdx = Math.floor(bi / 4);
      var cell = cells[(cellOffset + phraseIdx) % cells.length];
      var kind = pos === 0 ? "a" : pos === 1 ? "b" : pos === 2 ? "a" : "c";
      var shaped = cellForBar(beats, groove, cell);
      var rhythm = (shaped[kind] || shaped.a || []).filter(function (e) {
        return e[0] < beats * TPQ - 1e-9;
      });
      if (!rhythm.length) continue;

      /* 프레이즈 첫 마디는 첫 음을 앞박(픽업)으로 두지 않는다 — 노래의 시작을 뚜렷하게 */
      if (pos === 0 && rhythm[0][0] !== 0) rhythm = [[0, TPQ]].concat(rhythm);

      for (var ni = 0; ni < rhythm.length; ni++) {
        var onsetT = rhythm[ni][0];
        var durT = rhythm[ni][1];
        var onset = onsetT / TPQ;
        var absTick = bar._offset * TPQ + onsetT;
        var abs = Math.floor(absTick / TPQ) + (absTick % TPQ) / TPQ;
        var ch = chordAt(chords, onset + 1e-6);
        if (!ch) continue;
        var info = chordInfo(symbolOf(ch));
        var limit = beats * TPQ;
        for (var ci = 0; ci < chords.length; ci++) {
          var cb = (Number(chords[ci].beat) || 0) * TPQ;
          if (cb > onsetT + 1e-6 && cb < limit) limit = cb;
        }
        durT = Math.min(durT, limit - onsetT);
        if (durT < 3) continue;

        var strong = (onsetT % (TPQ * 2) === 0);      /* 1·3박 */
        var anchor = anchorAround(anchors, abs);
        var onAnchor = anchor.prev && Math.abs(anchor.prev.beat - abs) < 1e-6;
        var midi;

        if (onAnchor) {
          midi = anchor.prev.midi;
        } else {
          var P = anchor.prev, N = anchor.next;
          var base, delta, frac;
          if (P && N && N.beat - P.beat > 1e-6) {
            frac = (abs - P.beat) / (N.beat - P.beat);
            base = P.midi; delta = N.midi - P.midi;
          } else if (P) {
            frac = 0.5; base = P.midi; delta = 0;
          } else if (N) {
            frac = 0.5; base = N.midi; delta = 0;
          } else {
            frac = 0.5; base = CENTER; delta = 0;
          }
          var amp = pos === 3 ? 0 : (pos === 2 ? 2.6 : pos === 1 ? 0.8 : 2.2);
          var ideal = base + delta * frac + amp * Math.sin(Math.PI * frac);
          var pool = scaleMidis(info, LO, HI);
          if (!pool.length) pool = [Math.round(ideal)];
          midi = nearestOf(pool, ideal);
        }

        /* 직전 음에서 너무 크게 튀지 않게 (프레이즈 첫 음은 5도까지 허용) */
        if (prevMidi != null && !onAnchor) {
          var maxLeap = 7;
          while (midi - prevMidi > maxLeap) midi = stepMidi(info, midi, -1);
          while (prevMidi - midi > maxLeap) midi = stepMidi(info, midi, 1);
        }
        /* 같은 음이 연달아 오면 한 칸 움직인다 (중요한 착지음은 예외) */
        if (prevMidi != null && midi === prevMidi && !onAnchor) {
          var dir = (anchor.next && anchor.next.midi < midi) ? -1 : 1;
          var moved = stepMidi(info, midi, dir);
          if (moved >= LO && moved <= HI) midi = moved;
        }
        /* 강박은 반드시 코드톤 — 직전 음과 겹치면 다른 코드톤으로 */
        if (strong && !onAnchor) {
          var tones2 = toneMidis(info, LO, HI);
          if (tones2.length) {
            var t2 = nearestOf(tones2, midi);
            if (prevMidi != null && t2 === prevMidi) {
              var alt = null;
              tones2.forEach(function (m) {
                if (m === prevMidi) return;
                if (alt == null || Math.abs(m - midi) < Math.abs(alt - midi)) alt = m;
              });
              if (alt != null) t2 = alt;
            }
            midi = t2;
          }
        }
        /* 음역 */
        while (midi < LO) midi += 12;
        while (midi > HI) midi -= 12;

        var cadenceEnd = (pos === 3 && ni === rhythm.length - 1);
        var vel = strong ? 0.80 : 0.66;
        if (pos === 1) vel += 0.02;
        if (cadenceEnd) { vel = 0.74; durT = Math.max(durT, Math.min(TPQ * 3, beats * TPQ - onsetT)); }
        notes.push({
          b: abs,
          d: durT / TPQ,
          n: midi,
          v: Math.round(vel * 100) / 100
        });
        prevMidi = midi;
      }
    }
    return notes;
  }

  /* ================================================================
   * 4. 곡 구조 (섹션·반복) · 곡별 데이터
   * ============================================================== */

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
      return bar.beats + ":" + (bar.chords || []).map(function (c) {
        return (Number(c.beat) || 0) + ":" + symbolOf(c);
      }).join("|");
    }).join("/");
  }

  function signature(bars) {
    return strHash(chordsKey(withOffsets(bars))).toString(36);
  }

  /* 곡별 멜로디 데이터 (data/melodies.json → window.JGAMELODIES) */
  var DATA = (typeof window !== "undefined" && window.JGAMELODIES) ? window.JGAMELODIES : null;
  function setData(obj) {
    DATA = (obj && obj.songs) ? obj : (obj || null);
    return true;
  }
  function getData() { return DATA; }

  function storedNotes(bars, opts, groove, list) {
    if (!DATA || !DATA.songs) return null;
    var key = opts.songKey != null ? String(opts.songKey) : (opts.seed != null ? String(opts.seed) : "");
    var entry = DATA.songs[key];
    if (!entry) return null;
    if (entry.bars != null && Number(entry.bars) !== list.length) return null;
    if (entry.sig && entry.sig !== signature(list)) return null;
    var variant = entry[groove] || entry.swing;
    if (!variant || !variant.length) return null;
    return variant.map(function (a) {
      return { b: a[0] / TPQ, d: a[1] / TPQ, n: a[2], v: a[3] / 100 };
    });
  }

  /**
   * 곡 전체 멜로디.
   * bars: [{beats, chords:[{beat,symbol,orig}], section}]
   * opts: {groove:'swing'|'bossa', seed:곡 slug, songKey, tempo, transpose}
   */
  function build(bars, opts) {
    opts = opts || {};
    var groove = opts.groove === "bossa" ? "bossa" : "swing";
    var list = withOffsets(bars);
    if (!list.length) return [];
    var tempo = Number(opts.tempo) || 120;
    var out = storedNotes(bars, opts, groove, list);

    if (!out) {
      var seed = strHash(opts.seed == null ? "jazz" : opts.seed);
      var sections = splitSections(list);
      var seen = {};
      out = [];
      sections.forEach(function (sec, si) {
        var key = chordsKey(sec.bars);
        if (seen[key]) {
          var src = seen[key];
          src.notes.forEach(function (n) {
            out.push({ b: n.b + (sec.bars[0]._offset - src.offset), d: n.d, n: n.n, v: n.v });
          });
          return;
        }
        var notes = composeSection(sec.bars, groove, tempo, seed, si);
        notes.sort(function (a, b) { return a.b - b.b; });
        seen[key] = { notes: notes, offset: sec.bars[0]._offset };
        notes.forEach(function (n) { out.push({ b: n.b, d: n.d, n: n.n, v: n.v }); });
      });
    }

    out.sort(function (a, b) { return a.b - b.b || a.n - b.n; });
    /* 한 성부 — 다음 음이 시작하기 전에 놓아준다 */
    for (var i = 0; i < out.length - 1; i++) {
      var room = out[i + 1].b - out[i].b - 0.03;
      if (room > 0.08 && out[i].d > room) out[i].d = room;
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
        var tones = info ? candidates(info.tonePcs, LO - 12, HI + 12) : [];
        var order = tones.concat(pool.filter(function (m) { return tones.indexOf(m) === -1; }))
          .sort(function (a, b) { return Math.abs(a - note.n) - Math.abs(b - note.n); });
        for (var i = 0; i < order.length && i < 30; i++) {
          if (order[i] === note.n) continue;
          if (!clash(order[i], note.b, note.d)) { midi = order[i]; moved = true; break; }
        }
        if (!moved) return;       /* 쉼 */
      }
      while (midi < LO) midi += 12;
      while (midi > HI) midi -= 12;
      out.push({ b: note.b, d: note.d, n: midi, v: note.v });
    });
    return out;
  }

  function candidates(pcs, lo, hi) {
    var out = [];
    for (var m = lo; m <= hi; m++) {
      if (pcs.indexOf(mod12(m)) !== -1) out.push(m);
    }
    return out;
  }

  return {
    build: build,
    avoidClashes: avoidClashes,
    chordInfo: chordInfo,
    chordAt: chordAt,
    splitSections: splitSections,
    cellsFor: cellsFor,
    signature: signature,
    setData: setData,
    getData: getData,
    TPQ: TPQ,
    VERSION: VERSION,
    LO: LO,
    HI: HI
  };
});
