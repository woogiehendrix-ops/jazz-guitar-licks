/*!
 * JGABACKING — 재즈 백킹 트랙 엔진 (스윙 / 보사노바)
 * ---------------------------------------------------------------
 * iReal Pro처럼 코드 차트만으로 드럼·워킹 베이스·컴핑을 만들어
 * 현재 템포·이조와 함께 재생합니다.
 *
 *  · 스윙: 라이드(스윙 8분) + 하이햇(2·4박) + 킥(1·3박) + 림샷(2·4박)
 *          워킹 베이스(루트·5도·3/7도·다음 코드로의 접근음), 찰스턴 컴핑
 *  · 보사노바: 하이햇 스트레이트 8분 + 킥(1·3박) + 클라베(림샷) + 싱커페이션 컴핑
 *  · 4박자 카운트인, 구간 반복(전체/섹션/마디), 트랙별 켜기·끄기와 볼륨
 *
 * 브라우저에서는 window.JGA.Backing, Node 테스트에서는 module.exports 로
 * 순수 생성 함수(buildBarEvents 등)까지 그대로 쓸 수 있습니다.
 */
(function (root, factory) {
  if (typeof module === "object" && module.exports) {
    module.exports = factory(require("./theory.js"));
  } else {
    var api = factory(root.JGA);
    root.JGABACKING = api;
    if (root.JGA) root.JGA.Backing = api;
  }
})(typeof self !== "undefined" ? self : this, function (JGA) {
  "use strict";

  var LOOKAHEAD = 0.18;
  var TICK_MS = 25;
  var A = (typeof window !== "undefined" && window.JGA) ? window.JGA.Audio : null;
  var M = null;
  try { M = (JGA && JGA.Melody) || (typeof require === "function" ? require("./melody.js") : null); } catch (e) { M = null; }

  function clamp(v, lo, hi) { return Math.max(lo, Math.min(hi, v)); }

  /* ---- 시드 기반 결정론적 난수 ----
   * 같은 곡·같은 마디는 재생할 때마다 똑같은 강약·고스트 노트가 나오도록
   * Math.random 대신 마디·코드에서 뽑은 시드로 값을 만든다. */
  function hash32(x) {
    x = (x | 0) ^ 0x9e3779b9;
    x = Math.imul(x ^ (x >>> 16), 0x21f0aaad);
    x = Math.imul(x ^ (x >>> 15), 0x735a2d97);
    return (x ^ (x >>> 15)) >>> 0;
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

  function strHash(s) {
    var h = 2166136261;
    s = String(s == null ? "" : s);
    for (var i = 0; i < s.length; i++) { h ^= s.charCodeAt(i); h = Math.imul(h, 16777619); }
    return h >>> 0;
  }

  /** 4마디 프레이즈 안에서의 위치 (0·1·2·3) */
  function phraseSlot(barIndex) {
    return ((Math.floor(Number(barIndex) || 0) % 4) + 4) % 4;
  }

  /** 미세 휴머나이즈(초) — 늦게만 밀어서 박이 겹치거나 음수가 되지 않게 한다 */
  function humanize(r, amount) { return r() * amount; }

  /** 0.25~1.0 범위로 정리한 벨로시티 (값이 없으면 기본값) */
  function clampVel(v, fallback) {
    var n = Number(v);
    if (!isFinite(n) || n <= 0) n = fallback == null ? 0.85 : fallback;
    return clamp(n, 0.2, 1);
  }

  /* ---- 강약에 따라 음색까지 바뀌는 톤 설계 ----
   * 약한 음은 로우패스가 낮아 부드럽고 먹먹하게, 강한 음은 컷오프가 열려
   * 단단하고 밝게 들린다. 벨로시티 → 음량/컷오프 값은 순수 함수라 테스트한다. */
  function bassTimbre(vel) {
    var v = clampVel(vel, 0.9);
    return { vel: v, peak: 0.085 + 0.28 * v, cutoff: 380 + v * 780, q: 0.85 + (1 - v) * 1.5 };
  }

  function compTimbre(vel) {
    var v = clampVel(vel, 0.85);
    return { vel: v, peak: 0.028 + 0.055 * v, cutStart: 900 + v * 1800, cutEnd: 700 + v * 420 };
  }

  /* ================================================================
   * 1. 순수 생성 함수 (오디오 없이 테스트 가능)
   * ============================================================== */

  /** 코드 루트를 lo~lo+11 사이 MIDI로 */
  function rootMidiFor(name, lo) {
    lo = lo == null ? 36 : lo;
    var p = JGA.pc(name);
    var base = lo + (((p - (lo % 12)) % 12) + 12) % 12;
    return base;
  }

  /** 기준음 근처(±6도)로 옥타브 보정 */
  function fitNear(midi, ref) {
    while (midi - ref > 7) midi -= 12;
    while (ref - midi > 7) midi += 12;
    return midi;
  }

  /* ================================================================
   * 베이스 라인 — 워킹(스윙) / 투필(보사노바)
   * ----------------------------------------------------------------
   * 실제 콘트라베이스처럼 33(A1)~55(G3) 안에서 순차로 움직이고,
   * 마디의 마지막 박은 **다음 마디 코드**의 근음으로 접근한다.
   * 다음 코드가 없거나 같은 근음이면 반음 위(root+1) 대신 화성음(5도·b7·3도).
   * ============================================================== */

  var BASS_LO = 33;          /* A1 */
  var BASS_HI = 55;          /* G3 */
  var ROOT_LO = 33;          /* A1 */
  var ROOT_HI = 55;          /* G3 */
  var FIFTH_CEIL = 52;       /* 5도는 E3 위로 올리지 않는다 (라인이 너무 높아지지 않게) */
  var FIRST_ROOT_REF = 41;   /* 곡 첫 근음의 기준 (F2) */

  function mod12(n) { return ((Number(n) % 12) + 12) % 12; }
  function pcOf(name) { return mod12(JGA.pc(name)); }

  /** lo~hi 사이에서 pc 음이름을 갖는 모든 MIDI */
  function pcMidis(pc, lo, hi) {
    var out = [];
    var target = mod12(pc);
    for (var m = lo; m <= hi; m++) if (mod12(m) === target) out.push(m);
    return out;
  }

  /** lo~hi 안에서 ref 에 가장 가까운 pc 음 */
  function nearestPc(pc, ref, lo, hi) {
    var list = pcMidis(pc, lo == null ? BASS_LO : lo, hi == null ? BASS_HI : hi);
    if (!list.length) return null;
    var best = list[0], bestD = Infinity;
    for (var i = 0; i < list.length; i++) {
      var d = Math.abs(list[i] - ref);
      if (d < bestD) { bestD = d; best = list[i]; }
    }
    return best;
  }

  function qualityFor(symbol) {
    var p = JGA.parseChord(symbol);
    return { p: p, q: JGA.QUALITIES[p.quality] || JGA.QUALITIES.maj7 };
  }

  function tonePc(rootPc, iv) { return mod12(rootPc + iv); }

  /** 슬래시 코드의 베이스음(예: Am/G# → G#, Fm7/C → C) */
  function bassRootName(symbol) {
    var p = JGA.parseChord(symbol);
    return p.bass || p.root;
  }

  /** 근음 자리 — 이전 베이스 음에서 가까운 옥타브 (없으면 곡 기준음 근처) */
  function placeRoot(rootName, prevMidi) {
    var ref = prevMidi == null ? FIRST_ROOT_REF : prevMidi;
    var m = nearestPc(pcOf(rootName), ref, ROOT_LO, ROOT_HI);
    if (m == null) m = rootMidiFor(rootName, 36);
    return m;
  }

  /** 5도 — 위로, 너무 높아지면 아래로 */
  function fifthOf(root, q) {
    var iv = q.intervals[2] == null ? 7 : q.intervals[2];
    var up = root + iv;
    if (up <= FIFTH_CEIL) return up;
    var down = root - (12 - iv);
    return down >= BASS_LO ? down : up - 12;
  }

  /** 다음 코드 근음으로의 접근음 (반음·온음). 다음 코드가 없거나 같은 근음이면 null */
  function approachNote(symbol, prevMidi, nextSymbol) {
    if (!nextSymbol) return null;
    var curPc = pcOf(bassRootName(symbol));
    var nextPc = pcOf(bassRootName(nextSymbol));
    if (nextPc === curPc) return null;                 /* 같은 근음 반복 → 화성음으로 */
    var target = nearestPc(nextPc, prevMidi, ROOT_LO, ROOT_HI);
    if (target == null) return null;
    var cands = [target - 1, target + 1, target - 2, target + 2].filter(function (m) {
      return m >= BASS_LO && m <= BASS_HI;
    });
    if (!cands.length) return null;
    var best = null, bestScore = Infinity;
    cands.forEach(function (m) {
      var d = Math.abs(m - prevMidi);
      var score = Math.abs(m - target) === 1 ? 0 : 1.2;   /* 반음 접근이 가장 자연스럽다 */
      score += d * 0.15;                                  /* 가까운 음 우선 */
      if (m === prevMidi) score += 2;                      /* 같은 음 반복 회피 */
      if (d > 6) score += (d - 6) * 1.2;                   /* 큰 도약 감점 */
      if (score < bestScore) { bestScore = score; best = m; }
    });
    return best;
  }

  /** 다음 코드가 없거나 같은 근음일 때: 5도·b7·3도·옥타브 근음 중 자연스러운 화성음 */
  function closeWithTone(symbol, prevMidi, usedPcs, preferRoot) {
    var info = qualityFor(symbol);
    var rootPc = pcOf(bassRootName(symbol));
    var order = [2, 3, 1, 0];
    if (preferRoot) order = [0, 2, 3, 1];
    var best = null, bestScore = Infinity;
    order.forEach(function (idx, rank) {
      var iv = info.q.intervals[idx];
      if (iv == null) return;
      var pc = tonePc(rootPc, iv);
      var m = nearestPc(pc, prevMidi, BASS_LO, BASS_HI);
      if (m == null) return;
      var d = Math.abs(m - prevMidi);
      var score = d + rank * 0.8;
      if (preferRoot && pc === rootPc) score -= 1.4;
      if (usedPcs && usedPcs.indexOf(pc) !== -1) score += 4;
      if (d === 0) score += 6;
      if (d > 7) score += (d - 7) * 2;
      if (score < bestScore) { bestScore = score; best = m; }
    });
    return best == null ? prevMidi : best;
  }

  /** 2박짜리 코드의 2박: 5도 또는 3도 — 다음 코드 근음과 반음·온음으로 이어지는 쪽 */
  function twoBeatTone(symbol, root, q, nextSymbol) {
    var rootPc = mod12(root);
    var nextPc = nextSymbol ? pcOf(bassRootName(nextSymbol)) : null;
    var target = nextPc == null ? null : nearestPc(nextPc, root, ROOT_LO, ROOT_HI);
    var best = null, bestScore = Infinity;
    [2, 1].forEach(function (idx, rank) {
      var iv = q.intervals[idx];
      if (iv == null) return;
      var pc = tonePc(rootPc, iv);
      if (pc === rootPc) return;
      var m = nearestPc(pc, root, BASS_LO, BASS_HI);
      if (m == null) return;
      var score = rank * 1.1;                       /* 5도 먼저, 3도 다음 */
      if (target != null) {
        var step = Math.abs(m - target);
        if (step <= 2) score -= 1.5;                /* 다음 근음과 반음·온음 */
        else if (step <= 4) score -= 0.4;
        else score += (step - 4) * 0.6;
      }
      var d = Math.abs(m - root);
      if (d === 0) score += 6;
      if (d > 7) score += (d - 7) * 2;
      if (score < bestScore) { bestScore = score; best = m; }
    });
    return best == null ? fifthOf(root, q) : best;
  }

  /** 스윙 워킹 베이스 — 1박 루트 · 2박 5도 · 3박 3/7도 · 마지막 박 다음 근음 접근
   *  각 음에 vel(강약)을 붙인다: 1박은 목직하게, 2박과 어프로치는 가볍게. */
  function walkLine(symbol, beats, opts) {
    var q = qualityFor(symbol).q;
    var root = placeRoot(bassRootName(symbol), opts.prevMidi);
    var r = seeded(strHash(symbol) ^ Math.imul(Math.floor(opts.barIndex || 0) + 1, 0x27d4eb2d) ^ 0x2545f491);
    var slot = phraseSlot(opts.barIndex);
    var lift = slot === 0 ? 0.04 : (slot === 3 ? -0.02 : 0);
    var out = [{ beat: 0, midi: root, dur: 0.95, vel: 0.875 + lift + humanize(r, 0.04) }];
    if (beats <= 1.05) return out;

    if (beats <= 2.05) {
      /* 2박 코드: 1박 루트 → 2박 코드톤 (반음 충돌 어프로치 금지) */
      var second = opts.final
        ? placeRoot(bassRootName(symbol), root)
        : twoBeatTone(symbol, root, q, opts.nextRoot);
      out.push({ beat: beats - 1, midi: second, dur: 0.95, approach: !!opts.final, vel: 0.70 + humanize(r, 0.06) });
      return out;
    }

    var rootPc = mod12(root);
    var fifth = fifthOf(root, q);
    out.push({ beat: 1, midi: fifth, dur: 0.95, vel: 0.69 + humanize(r, 0.06) });
    var usedPcs = [rootPc, mod12(fifth)];
    var prev = fifth;

    if (beats >= 4) {
      /* 3박: 3도 또는 7도(가이드톤)를 앞 음에서 가까운 쪽으로 */
      var thirdIv = q.intervals[1];
      var seventhIv = q.intervals[3];
      var thirdPc = thirdIv == null ? null : tonePc(rootPc, thirdIv);
      var seventhPc = seventhIv == null ? null : tonePc(rootPc, seventhIv);
      var evenBar = (Math.floor(opts.barIndex || 0) % 2 === 0);
      var wantPc = evenBar ? thirdPc : seventhPc;
      var altPc = evenBar ? seventhPc : thirdPc;
      if (wantPc == null) wantPc = altPc;
      if (altPc == null) altPc = wantPc;
      var guide = null, guideScore = Infinity;
      [[wantPc, 0], [altPc, 0.9]].forEach(function (pair) {
        var pc = pair[0];
        if (pc == null || pc === rootPc || pc === mod12(fifth)) return;
        var m = nearestPc(pc, prev, BASS_LO, BASS_HI);
        if (m == null) return;
        var d = Math.abs(m - prev);
        var score = d + pair[1];
        if (d === 0) score += 6;
        if (d > 7) score += (d - 7) * 2;
        if (score < guideScore) { guideScore = score; guide = m; }
      });
      if (guide == null) guide = fifthOf(root, q);
      out.push({ beat: 2, midi: guide, dur: 0.95, vel: 0.80 + humanize(r, 0.05) });
      usedPcs.push(mod12(guide));
      prev = guide;

      /* 마디가 5박 이상이면 남는 박은 화성음으로 채운다 */
      var fillIdx = 1;
      for (var b = 3; b <= beats - 2 + 1e-9; b++) {
        var ivs = q.intervals;
        var iv = ivs[(fillIdx % (ivs.length - 1)) + 1];
        fillIdx++;
        var fm = nearestPc(tonePc(rootPc, iv == null ? 7 : iv), prev, BASS_LO, BASS_HI);
        if (fm == null || fm === prev) fm = prev < BASS_HI - 2 ? prev + 2 : prev - 2;
        out.push({ beat: b, midi: fm, dur: 0.95, vel: 0.72 + humanize(r, 0.06) });
        prev = fm;
      }
    }

    /* 마지막 박 = 다음 마디 코드로의 접근음 (곡 끝이면 근음으로 착지) */
    var lastBeat = beats - 1;
    var approach;
    if (opts.final) approach = placeRoot(bassRootName(symbol), prev);
    else approach = approachNote(symbol, prev, opts.nextRoot);
    if (approach == null) approach = closeWithTone(symbol, prev, usedPcs, !!opts.final);
    out.push({ beat: lastBeat, midi: approach, dur: 0.95, approach: true, vel: (opts.final ? 0.84 : 0.77) + humanize(r, 0.07) });
    return out.sort(function (a, b) { return a.beat - b.beat; });
  }

  /** 보사노바 베이스 — 1박 루트(점4분) + 5도 8분음표의 투필 패턴 */
  function bossaLine(symbol, beats, opts) {
    var q = qualityFor(symbol).q;
    var root = placeRoot(bassRootName(symbol), opts.prevMidi);
    var fifth = fifthOf(root, q);
    var r = seeded(strHash(symbol) ^ Math.imul(Math.floor(opts.barIndex || 0) + 1, 0x85ebca6b) ^ 0x3c6ef372);
    var out = [];
    if (beats >= 4) {
      out.push({ beat: 0, midi: root, dur: Math.min(1.45, beats * 0.9), vel: 0.88 + humanize(r, 0.05) });
      out.push({ beat: 2.5, midi: fifth, dur: 0.45, vel: 0.60 + humanize(r, 0.06) });
      var tail = opts.final
        ? placeRoot(bassRootName(symbol), fifth)
        : approachNote(symbol, fifth, opts.nextRoot);
      if (tail == null) tail = closeWithTone(symbol, fifth, [mod12(root), mod12(fifth)], !!opts.final);
      out.push({ beat: 3.5, midi: tail, dur: 0.45, approach: true, vel: 0.64 + humanize(r, 0.06) });
    } else if (beats >= 2.5) {
      out.push({ beat: 0, midi: root, dur: Math.min(1.4, beats * 0.9), vel: 0.87 + humanize(r, 0.05) });
      out.push({ beat: 1.5, midi: fifth, dur: 0.45, vel: 0.60 + humanize(r, 0.06) });
    } else if (beats >= 1.5) {
      out.push({ beat: 0, midi: root, dur: 0.95, vel: 0.86 + humanize(r, 0.05) });
      out.push({ beat: 1, midi: fifth, dur: 0.45, vel: 0.60 + humanize(r, 0.06) });
    } else {
      out.push({ beat: 0, midi: root, dur: Math.max(0.4, beats * 0.9), vel: 0.85 + humanize(r, 0.05) });
    }
    /* 곡(구간) 마지막 코드는 근음으로 착지 */
    if (opts.final && out.length > 1) {
      out[out.length - 1].midi = placeRoot(bassRootName(symbol), out[out.length - 2].midi);
    }
    return out;
  }

  /** 스윙 4마디 프레이즈 중간에 끼우는 스킵/고스트 노트
   *  우드베이스가 손을 얹었다 떼는 뮤트 소리처럼 짧고 낮·먹먹하게 (dur 0.22, vel 0.32~0.42). */
  function ghostNote(line, beats, opts) {
    if (!line.length || opts.groove === "bossa") return null;
    if (beats < 3.4) return null;                        /* 2박짜리 코드 구간엘 넣지 않는다 */
    var bar = Math.floor(opts.barIndex || 0);
    var slot = phraseSlot(bar);
    /* 4마디 프레이즈의 2마디째는 3박 앞(2+2/3)에 한 번,
     * 16마디마다 한 번은 4박 앞(3+2/3)에 한 번 더 — 너무 촘촘하지 않게. */
    var at;
    if (slot === 1) at = 2 + 2 / 3;
    else if (slot === 3 && bar % 16 === 3) at = 3 + 2 / 3;
    else return null;
    var r = seeded(0x6c078965 ^ Math.imul(bar + 1, 0x27d4eb2d));
    var prev = null, next = null;
    line.forEach(function (e) {
      if (e.beat < at - 1e-9) { if (!prev || e.beat > prev.beat) prev = e; }
      else if (!next && e.beat > at + 1e-9) next = e;
    });
    /* 다음 음 혹은 앞 음의 이웃 반음 — 훼과음처럼 스쳐 가는 뮤트
     * 단, 코드 근음의 반음 위(b9)는 불협이라 고스트로도 쓰지 않는다. */
    var rootPc = opts.symbol ? pcOf(bassRootName(opts.symbol)) : null;
    var base = next ? next.midi : (prev ? prev.midi : line[0].midi);
    var ref = prev ? prev.midi : base;
    var pick = null, best = Infinity;
    [base - 1, base + 1, base - 2, base + 2].forEach(function (m) {
      if (m < BASS_LO || m > BASS_HI) return;
      if (rootPc != null && mod12(m) === mod12(rootPc + 1)) return;
      var score = Math.abs(m - ref) + (mod12(m) === mod12(ref) ? 3 : 0);
      if (score < best) { best = score; pick = m; }
    });
    if (pick == null) return null;
    var g = r();
    return { beat: at, midi: pick, dur: 0.22, vel: 0.32 + g * 0.10, ghost: true, hum: 0.002 + g * 0.004 };
  }

  /** 한 코드 구간(마디 안 일부일 수 있음)의 베이스 라인 */
  function bassLine(symbol, beats, opts) {
    opts = opts || {};
    beats = Number(beats) || 4;
    var o = Object.assign({}, opts, { symbol: symbol });
    var line = (o.groove === "bossa") ? bossaLine(symbol, beats, o) : walkLine(symbol, beats, o);
    /* 음역 보정 — 어떤 경우에도 A1(33)~G3(55) 밖으로 나가지 않는다 */
    line.forEach(function (e) {
      while (e.midi < BASS_LO) e.midi += 12;
      while (e.midi > BASS_HI) e.midi -= 12;
      e.vel = clampVel(e.vel, 0.85);
      if (e.hum == null) e.hum = 0;
    });
    var ghost = ghostNote(line, beats, o);
    if (ghost) line.push(ghost);
    return line.sort(function (a, b) { return a.beat - b.beat; });
  }

  /** 다음 코드 루트로 반음 접근하는 베이스 음 (외부 호환용) */
  function approachMidi(rootMidi, nextRootName) {
    var nextPc = pcOf(nextRootName || "C");
    if (nextPc === mod12(rootMidi)) {
      /* 같은 근음이면 반음 위(root+1) 대신 5도로 */
      var f = rootMidi + 7;
      return f <= BASS_HI ? f : rootMidi - 5;
    }
    var target = nearestPc(nextPc, rootMidi, ROOT_LO, ROOT_HI);
    if (target == null) return fitNear(rootMidi + 7, rootMidi);
    var cand = target > rootMidi ? target - 1 : target + 1;
    cand = fitNear(cand, rootMidi);
    var guard = 0;
    while ((cand < BASS_LO || cand > BASS_HI) && guard++ < 3) cand += cand < BASS_LO ? 12 : -12;
    return cand;
  }

  /** 드럼 한 마디 — 재즈처럼 1·3박은 목직하게, 스킵(2/3)은 가볍게, 프레이즈 끝은 살짝 킥 */
  function drumBar(groove, barIndex, beats) {
    var ev = [];
    var b;
    var bar = Math.floor(Number(barIndex) || 0);
    var slot = phraseSlot(bar);
    var r = seeded(0x2c1b3c6d ^ Math.imul(bar + 1, 0x9e3779b1));
    if (groove === "bossa") {
      for (b = 0; b < beats - 1e-9; b += 0.5) {
        var on = Math.abs(b % 1) < 1e-6;
        ev.push({ beat: b, kind: "hat", accent: on, dur: 0.14, vel: (on ? 0.78 : 0.52) + humanize(r, 0.05) });
      }
      ev.push({ beat: 0, kind: "kick", accent: true, vel: 0.88 });
      if (beats >= 4) ev.push({ beat: 2, kind: "kick", accent: false, vel: 0.66 });
      var clave = (bar % 2 === 0) ? [0, 1.5, 3] : [1, 2, 3];
      clave.forEach(function (c, i) {
        if (c < beats) ev.push({ beat: c, kind: "rim", accent: i === 0, dur: 0.12, vel: i === 0 ? 0.9 : (i === 2 ? 0.7 : 0.64) });
      });
      return ev.sort(function (x, y) { return x.beat - y.beat; });
    }
    /* 스윙 */
    for (b = 0; b < beats - 1e-9; b += 1) {
      var onBeat = (b % 2 === 0);                    /* 1·3박 */
      ev.push({ beat: b, kind: "ride", accent: onBeat, dur: 0.5, vel: (onBeat ? 0.90 : 0.73) + humanize(r, 0.05) });
      var off = b + 2 / 3;
      if (off < beats - 1e-9) {
        /* 스킵 노트 — 스틱을 살짝 얹는 느낌 (낮은 vel) */
        ev.push({ beat: off, kind: "ride", accent: false, dur: 0.35, vel: (onBeat ? 0.45 : 0.33) + humanize(r, 0.05), skip: true, hum: 0.001 + humanize(r, 0.004) });
      }
      if (b % 4 === 1 || b % 4 === 3) {
        ev.push({ beat: b, kind: "hat", accent: false, dur: 0.12, vel: 0.72 + humanize(r, 0.06) });
        ev.push({ beat: b, kind: "rim", accent: false, dur: 0.1, vel: 0.50 + humanize(r, 0.05) });
      }
      if (b % 4 === 0 || b % 4 === 2) ev.push({ beat: b, kind: "kick", accent: false, dur: 0.16, vel: 0.78 + humanize(r, 0.04) });
    }
    /* 4마디 프레이즈 끝 — 가벼운 스네어/킥 컴핑 (과하지 않게) */
    if (beats >= 4 && slot === 3) {
      ev.push({ beat: 3 + 2 / 3, kind: "rim", accent: false, dur: 0.1, vel: 0.42 + humanize(r, 0.05), phrase: true });
      if (bar % 8 === 7) ev.push({ beat: 3 + 1 / 3, kind: "kick", accent: false, dur: 0.16, vel: 0.52 });
    }
    return ev.sort(function (x, y) { return x.beat - y.beat; });
  }

  /* 스윙 컴핑 리듬 — [박, 길이, 강도]. 프레이즈 안에서 돌려 쓴다.
   * 0: Charleston · 1: 2박 뒤 push · 2: 3-hit · 3: 앞박 쉬고 2박 · 4: 2+2/3 싱커 · 5: 늦게 catching */
  var SWING_COMPS = [
    [[0, 2.2, 1.0], [1.5, 1.1, 0.74]],
    [[1, 1.1, 0.86], [2.5, 1.3, 0.70]],
    [[0, 1.15, 1.0], [1.5, 0.5, 0.60], [3, 1.55, 0.80]],
    [[0.5, 0.55, 0.58], [2, 1.85, 0.94]],
    [[0, 1.5, 0.98], [2.67, 0.85, 0.64]],
    [[1.5, 0.55, 0.58], [3.33, 1.2, 0.82]]
  ];
  var BOSSA_COMPS = [
    [[0, 2.2, 1.0], [1.5, 0.9, 0.58], [2.5, 1.2, 0.72]],
    [[0, 1.6, 0.95], [2, 1.4, 0.70], [3.5, 0.45, 0.54]],
    [[0.5, 0.8, 0.62], [1.5, 0.7, 0.56], [2.5, 1.3, 0.74]],
    [[0, 2.0, 0.98], [3, 0.9, 0.66]]
  ];

  /** 그루브·마디(프레이즈 안 위치)에 따른 컴핑 리듬 선택 */
  function compPattern(groove, barIndex) {
    var bar = Math.floor(Number(barIndex) || 0);
    if (groove === "bossa") {
      if (bar === 0) return BOSSA_COMPS[0];
      if (phraseSlot(bar) === 2) return BOSSA_COMPS[1];
      var rb = seeded(0x51ed270b ^ Math.imul(bar + 1, 0x27d4eb2d));
      return BOSSA_COMPS[2 + Math.floor(rb() * 2)];
    }
    if (bar === 0) return SWING_COMPS[0];          /* 첫 마디 Charleston */
    if (bar === 1) return SWING_COMPS[1];          /* 2마디는 2박 뒤 push */
    var pools = [[0, 2, 4], [1, 3], [2, 5, 1], [3, 4]];
    var r = seeded(0x7f4a7c15 ^ Math.imul(bar + 1, 0x9e3779b1));
    var pool = pools[phraseSlot(bar)];
    return SWING_COMPS[pool[Math.floor(r() * pool.length)]];
  }

  /** 컴핑(피아노/기타 코드) 한 마디 — 리듬 변주 + 타격 별 강약 */
  function compBar(groove, barIndex, beats) {
    var pat = compPattern(groove, barIndex);
    var r = seeded(0x1b873593 ^ Math.imul(Math.floor(Number(barIndex) || 0) + 1, 0x85ebca6b));
    var slot = phraseSlot(barIndex);
    var lift = slot === 0 ? 0.05 : (slot === 3 ? -0.04 : 0);
    return pat.filter(function (x) { return x[0] < beats - 1e-9; }).map(function (x, i) {
      var vel = x[2] + lift + (i === 0 ? 0.02 : -0.02) + humanize(r, 0.03);
      return {
        beat: x[0],
        dur: Math.min(x[1], beats - x[0]),
        vel: clamp(vel, 0.45, 0.98),
        hum: i === 0 ? 0 : humanize(r, 0.005)
      };
    });
  }

  /* ---- 보이스 리딩 ----
   * 컴핑은 베이스가 있는 반주라 **근음을 넣지 않는(rootless) 3·7도 중심 보이싱**을 쓴다.
   * 근음을 넣으면 워킹 베이스 바로 위에서 근음·7도가 반음(장7/단9)으로 부딪혀
   * 뭉개지고, 4성부 밀집 화음이 저음역을 덮어 불협하게 들린다.
   * 컴핑 음역은 bass 최고음(G3) 위인 G3~C5 로 두어 베이스와 겹치지 않게 한다. */
  var COMP_LO = 55;   /* G3 */
  var COMP_HI = 72;   /* C5 */

  function numeric(a, b) { return a - b; }

  /** 성부 이동 합(평균) — 두 보이싱의 평균 거리 */
  function motionCost(a, b) {
    var x = (a || []).slice().sort(numeric);
    var y = (b || []).slice().sort(numeric);
    var n = Math.min(x.length, y.length);
    if (!n) return Infinity;
    var sum = 0;
    for (var i = 0; i < n; i++) sum += Math.abs(x[i] - y[i]);
    return sum / n;
  }

  function permutations(n) {
    if (n <= 1) return [[0]];
    var out = [];
    (function walk(prefix, rest) {
      if (!rest.length) { out.push(prefix.slice()); return; }
      for (var i = 0; i < rest.length; i++) {
        var next = rest.slice();
        var pick = next.splice(i, 1)[0];
        prefix.push(pick);
        walk(prefix, next);
        prefix.pop();
      }
    })([], Array.from({ length: n }, function (_, i) { return i; }));
    return out;
  }

  /** 직전 보이싱에서 가장 적게 움직이는 옥타브 배치 (C3~B4 안) */
  function voiceLead(pcs, prev) {
    var n = pcs.length;
    if (!n) return null;
    var prevSorted = (prev || []).slice().sort(numeric);
    if (!prevSorted.length) return null;
    var refs;
    if (prevSorted.length >= n) refs = prevSorted.slice(prevSorted.length - n);
    else {
      refs = prevSorted.slice();
      while (refs.length < n) refs.push(refs[refs.length - 1] + 4);
    }
    var opts = pcs.map(function (pc) {
      var list = [];
      for (var m = COMP_LO; m <= COMP_HI; m++) if (mod12(m) === mod12(pc)) list.push(m);
      return list;
    });
    if (opts.some(function (l) { return !l.length; })) return null;
    var perms = permutations(n);
    var best = null, bestCost = Infinity;
    perms.forEach(function (perm) {
      var used = {}, picks = new Array(n), cost = 0;
      for (var v = 0; v < n; v++) {
        var list = opts[perm[v]];
        var ref = refs[v];
        var pick = null, pd = Infinity;
        for (var k = 0; k < list.length; k++) {
          var m = list[k];
          if (used[m]) continue;
          var d = Math.abs(m - ref);
          if (d < pd) { pd = d; pick = m; }
        }
        if (pick == null) return;
        used[pick] = 1; picks[v] = pick; cost += pd;
        if (pd > 8) cost += (pd - 8) * 3;              /* 큰 도약 감점 */
      }
      var sorted = picks.slice().sort(numeric);
      for (var s = 1; s < sorted.length; s++) if (sorted[s] - sorted[s - 1] > 12) cost += 2;
      if (cost < bestCost) { bestCost = cost; best = sorted; }
    });
    return best;
  }

  /** 컴핑 보이싱의 구성음 — 근음을 뺀 3·7도(없으면 3·5도) + 색채음(9도/5도/4도) */
  function compIntervals(p) {
    var q = JGA.QUALITIES[p.quality] || JGA.QUALITIES.maj7;
    var ivs = q.intervals;
    var out = [];
    /* 3도 → 7도 → 9도(add9는 4도) → 5도 순. 근음(0)은 베이스가 맡는다. */
    [1, 3, 4, 2].forEach(function (idx) {
      var iv = ivs[idx];
      if (iv == null) return;
      if (out.indexOf(iv) !== -1) return;
      out.push(iv);
    });
    if (!out.length) out = ivs.slice(1);
    return out.slice(0, 3);
  }

  /** 근음 기준 보이싱 — 모든 음이 근음 + 고정 간격이라 이조해도 똑같이 평행 이동한다 */
  function compVoicing(symbol) {
    var p = JGA.parseChord(symbol);
    var root = rootMidiFor(p.root, 48);
    var notes = compIntervals(p).map(function (iv) { return root + iv; });
    notes = notes.map(function (m) { while (m < COMP_LO) m += 12; return m; });
    return notes.sort(numeric);
  }

  /** 코드 심볼 → 컴핑용 MIDI (G3~C5, 근음 없는 재즈 보이싱)
   *  prevMidis 를 주면 성부를 최소 이동시킨 보이싱을 돌려준다. */
  function compMidis(symbol, prevMidis) {
    var base = compVoicing(symbol);
    if (!base.length) return [];
    if (!prevMidis || !prevMidis.length) return base;
    var pcs = [];
    base.forEach(function (m) { var pc = mod12(m); if (pcs.indexOf(pc) === -1) pcs.push(pc); });
    if (pcs.length !== base.length) return base;      /* 중복음이 있는 화음은 기본 보이싱 */
    var led = voiceLead(pcs, prevMidis);
    if (!led) return base;
    /* 리딩이 오히려 더 벌어지면 기본 보이싱 유지 */
    return motionCost(led, prevMidis) <= motionCost(base, prevMidis) ? led : base;
  }

  /**
   * 한 마디(코드 1~3개)의 전체 이벤트 — beat 는 마디 안 기준
   * opts.nextChord: 다음 마디 첫 코드 심볼 (마디 마지막 코드의 어프로치 대상)
   * opts.prevMidi : 앞 마디에서 이어진 베이스 음 (순차 진행용)
   */
  function buildBarEvents(bar, barIndex, groove, opts) {
    opts = opts || {};
    var beats = Number(bar.beats) || 4;
    var chords = (bar.chords || []).filter(function (c) { return c && c.symbol; });
    if (!chords.length) return [];
    chords = chords.slice().sort(function (a, b) { return (a.beat || 0) - (b.beat || 0); });
    var events = [];
    drumBar(groove, barIndex, beats).forEach(function (e) {
      events.push({ beat: e.beat, type: "drum", kind: e.kind, accent: !!e.accent, dur: e.dur, vel: e.vel, hum: e.hum || 0 });
    });
    var prevBass = opts.prevMidi == null ? null : opts.prevMidi;
    var prevComp = opts.prevCompMidis && opts.prevCompMidis.length ? opts.prevCompMidis : null;
    chords.forEach(function (c, i) {
      var start = Number(c.beat) || 0;
      var end = i + 1 < chords.length ? (Number(chords[i + 1].beat) || 0) : beats;
      var span = Math.max(0.5, end - start);
      /* 마디 마지막 코드는 '다음 마디의 첫 코드'로 접근한다 (자기 자신으로 돌아오지 않음) */
      var nextRoot = i + 1 < chords.length ? chords[i + 1].symbol : (opts.nextChord || null);
      var line = bassLine(c.symbol, span, {
        barIndex: barIndex + i,
        nextRoot: nextRoot,
        groove: groove,
        prevMidi: prevBass,
        final: !!(opts.finalBar && !nextRoot)
      });
      if (line.length) prevBass = line[line.length - 1].midi;
      line.forEach(function (e) {
        events.push({
          beat: start + e.beat, type: "bass", midi: e.midi,
          dur: Math.min(e.dur, span - e.beat), vel: e.vel, ghost: !!e.ghost,
          approach: !!e.approach, hum: e.hum || 0
        });
      });
      if (i === 0) {
        compBar(groove, barIndex, beats).forEach(function (e) {
          var at = e.beat;
          var chordAt = chords.filter(function (x) { return (Number(x.beat) || 0) <= at + 1e-9; }).pop() || chords[0];
          var midis = compMidis(chordAt.symbol, prevComp);
          if (!midis.length) return;
          prevComp = midis;
          /* 코드가 바뀌면 반드시 놓아준다 — 앞 코드의 3·7도가 다음 코드 위로
           * 늘어져 울리면 근음과 반음(b9)으로 부딪히는 진짜 불협이 된다. */
          var limit = beats;
          chords.forEach(function (x) {
            var b = Number(x.beat) || 0;
            if (b > at + 1e-9 && b < limit) limit = b;
          });
          var room = limit - at - 0.03;
          if (room < 0.1) return;                /* 코드가 곧 바뀌면 치지 않는다 (들리지도 않는 조각) */
          var dur = Math.min(e.dur, room);
          events.push({ beat: at, type: "comp", midis: midis, dur: dur, vel: e.vel, hum: e.hum || 0 });
        });
      }
    });
    return events.sort(function (a, b) { return a.beat - b.beat; });
  }

  /** 마디의 첫 코드 심볼 */
  function firstChordSymbol(bar) {
    if (!bar) return null;
    var cs = (bar.chords || []).filter(function (c) { return c && c.symbol; })
      .slice().sort(function (a, b) { return (a.beat || 0) - (b.beat || 0); });
    return cs.length ? cs[0].symbol : null;
  }

  /** 플레이리스트(마디 배열) 전체 이벤트 — beat 는 플레이리스트 시작 기준 */
  function buildEvents(bars, groove, opts) {
    opts = opts || {};
    var out = [];
    var offset = 0;
    var prevMidi = null;
    var prevComp = null;
    (bars || []).forEach(function (bar, i) {
      var evs = buildBarEvents(bar, i, groove, {
        nextChord: firstChordSymbol(bars[i + 1]),
        prevMidi: prevMidi,
        prevCompMidis: prevComp,
        finalBar: i === (bars || []).length - 1
      });
      var bass = evs.filter(function (e) { return e.type === "bass"; });
      if (bass.length) prevMidi = bass[bass.length - 1].midi;
      var comps = evs.filter(function (e) { return e.type === "comp"; });
      if (comps.length) prevComp = comps[comps.length - 1].midis;
      evs.forEach(function (e) {
        out.push(Object.assign({}, e, { beat: e.beat + offset }));
      });
      offset += Number(bar.beats) || 4;
    });
    /* 멜로디 — 반주 이벤트를 먼저 만든 뒤, 반음 충돌을 피해 얹는다 */
    if (opts.melody !== false && M && bars && bars.length) {
      var mel = buildMelody(bars, groove, opts);
      mel = M.avoidClashes(mel, out, bars, opts.transpose || 0);
      mel.forEach(function (n) {
        out.push({ beat: n.b, type: "melody", midi: n.n, dur: n.d, vel: n.v, hum: 0 });
      });
    }
    return out.sort(function (a, b) { return a.beat - b.beat; });
  }

  /** 코드 차트 → 테마 멜로디 (순수) */
  function buildMelody(bars, groove, opts) {
    if (!M) return [];
    opts = opts || {};
    return M.build(bars, { groove: groove, seed: opts.seed || "jazz", tempo: opts.tempo, transpose: opts.transpose || 0 });
  }

  function totalBeatsOf(bars) {
    return (bars || []).reduce(function (a, b) { return a + (Number(b.beats) || 4); }, 0);
  }

  /** 플레이리스트에서 beat 위치의 마디/박 */
  function locate(bars, beat) {
    var acc = 0;
    for (var i = 0; i < (bars || []).length; i++) {
      var beats = Number(bars[i].beats) || 4;
      if (beat < acc + beats - 1e-9) {
        return {
          index: i,
          bar: bars[i],
          beatInBar: Math.max(0, beat - acc),
          beatIndex: Math.min(beats - 1, Math.floor(Math.max(0, beat - acc)))
        };
      }
      acc += beats;
    }
    var last = (bars || [])[bars.length - 1] || null;
    return last ? { index: bars.length - 1, bar: last, beatInBar: 0, beatIndex: 0 } : null;
  }

  /* ================================================================
   * 2. 재생 엔진
   * ============================================================== */

  var state = {
    bars: [],
    bpm: 120,
    groove: "swing",
    seed: "jazz",
    songTempo: 120,
    transpose: 0,
    mix: { drums: true, bass: true, comp: true, melody: true, volumes: { drums: 0.85, bass: 0.9, comp: 0.7, melody: 0.78 } },
    playing: false,
    loop: false,
    countIn: false,
    total: 0,
    events: [],
    ctx: null,
    gains: null,
    srcs: [],
    timer: null,
    chunk: 0,
    chunkTime: 0,
    cursor: 0,
    anchor: { beat: 0, time: 0 },
    countBeats: 0,
    noise: null,
    onEnd: null,
    onLoop: null
  };

  function ctx() {
    if (!A) return null;
    return A.ensure();
  }

  function masterBus() {
    if (A && typeof A.bus === "function") return A.bus();
    var c = ctx();
    return c ? c.destination : null;
  }

  function buildGains() {
    var c = ctx();
    if (!c || state.gains) return;
    var bus = masterBus();
    var mk = function (v) {
      var g = c.createGain();
      g.gain.value = v;
      g.connect(bus);
      return g;
    };
    var v = state.mix.volumes || {};
    state.gains = {
      drums: mk((state.mix.drums ? 1 : 0) * (v.drums == null ? 0.85 : v.drums)),
      bass: mk((state.mix.bass ? 1 : 0) * (v.bass == null ? 0.9 : v.bass)),
      comp: mk((state.mix.comp ? 1 : 0) * (v.comp == null ? 0.7 : v.comp)),
      melody: mk((state.mix.melody ? 1 : 0) * (v.melody == null ? 0.78 : v.melody))
    };
  }

  function applyMix() {
    if (!state.gains) return;
    var v = state.mix.volumes || {};
    var c = ctx();
    var t = c ? c.currentTime : 0;
    var set = function (key, on, vol) {
      var g = state.gains[key];
      if (!g) return;
      try { g.gain.setTargetAtTime(on ? vol : 0, t, 0.02); }
      catch (e) { g.gain.value = on ? vol : 0; }
    };
    set("drums", state.mix.drums, v.drums == null ? 0.85 : v.drums);
    set("bass", state.mix.bass, v.bass == null ? 0.9 : v.bass);
    set("comp", state.mix.comp, v.comp == null ? 0.7 : v.comp);
    set("melody", state.mix.melody, v.melody == null ? 0.78 : v.melody);
  }

  function noiseBuffer(c) {
    if (state.noise) return state.noise;
    var buf = c.createBuffer(1, Math.floor(c.sampleRate * 0.6), c.sampleRate);
    var d = buf.getChannelData(0);
    for (var i = 0; i < d.length; i++) d[i] = Math.random() * 2 - 1;
    state.noise = buf;
    return buf;
  }

  function track(node) {
    state.srcs.push(node);
    if (state.srcs.length > 500) state.srcs.splice(0, state.srcs.length - 500);
  }

  function envGain(c, when, peak, decay) {
    var g = c.createGain();
    g.gain.setValueAtTime(0.0001, when);
    g.gain.linearRampToValueAtTime(peak, when + 0.004);
    g.gain.exponentialRampToValueAtTime(0.0001, when + decay);
    return g;
  }

  /* ---- 드럼 보이스 ----
   * vel 이 붙으면 음량·필터가 함께 움직인다 (약한 음은 먹먹하게, 강한 음은 밝게). */
  function vRide(when, accent, dur, dest, vel) {
    var c = ctx();
    var v = clampVel(vel, accent ? 0.92 : 0.72);
    var src = c.createBufferSource();
    src.buffer = noiseBuffer(c);
    var hp = c.createBiquadFilter();
    hp.type = "highpass"; hp.frequency.value = 4700 + v * 900; hp.Q.value = 0.8;
    var bp = c.createBiquadFilter();
    bp.type = "bandpass"; bp.frequency.value = 5800 + v * 2400; bp.Q.value = 1.7 + v * 0.8;
    var g = envGain(c, when, 0.030 + 0.100 * v, dur || 0.45);
    src.connect(hp); hp.connect(bp); bp.connect(g); g.connect(dest);
    src.start(when); src.stop(when + (dur || 0.45) + 0.05);
    track(src);
  }

  function vHat(when, accent, dur, dest, vel) {
    var c = ctx();
    var v = clampVel(vel, accent ? 0.9 : 0.7);
    var src = c.createBufferSource();
    src.buffer = noiseBuffer(c);
    var hp = c.createBiquadFilter();
    hp.type = "highpass"; hp.frequency.value = 7600 + v * 1200; hp.Q.value = 1.2;
    var g = envGain(c, when, 0.018 + 0.075 * v, dur || 0.1);
    src.connect(hp); hp.connect(g); g.connect(dest);
    src.start(when); src.stop(when + (dur || 0.1) + 0.03);
    track(src);
  }

  function vKick(when, dest, vel) {
    var c = ctx();
    var v = clampVel(vel, 0.85);
    var osc = c.createOscillator();
    osc.type = "sine";
    osc.frequency.setValueAtTime(96 + 32 * v, when);
    osc.frequency.exponentialRampToValueAtTime(44 + 6 * v, when + 0.11);
    var g = envGain(c, when, 0.10 + 0.36 * v, 0.2);
    osc.connect(g); g.connect(dest);
    osc.start(when); osc.stop(when + 0.25);
    track(osc);
  }

  function vRim(when, accent, dest, vel) {
    var c = ctx();
    var v = clampVel(vel, accent ? 0.9 : 0.6);
    var osc = c.createOscillator();
    osc.type = "triangle";
    osc.frequency.setValueAtTime(820 + 400 * v, when);
    var g = envGain(c, when, 0.028 + 0.135 * v, 0.09);
    osc.connect(g); g.connect(dest);
    osc.start(when); osc.stop(when + 0.12);
    track(osc);
    var src = c.createBufferSource();
    src.buffer = noiseBuffer(c);
    var hp = c.createBiquadFilter();
    hp.type = "highpass"; hp.frequency.value = 3000;
    var g2 = envGain(c, when, 0.018 + 0.045 * v, 0.05);
    src.connect(hp); hp.connect(g2); g2.connect(dest);
    src.start(when); src.stop(when + 0.08);
    track(src);
  }

  function vClick(when, accent, dest) {
    var c = ctx();
    var osc = c.createOscillator();
    osc.type = "square";
    osc.frequency.value = accent ? 1700 : 1150;
    var g = envGain(c, when, accent ? 0.14 : 0.08, 0.06);
    osc.connect(g); g.connect(dest);
    osc.start(when); osc.stop(when + 0.08);
    track(osc);
  }

  /* ---- 베이스 ---- */
  function vBass(midi, when, dur, dest, vel) {
    var c = ctx();
    var tim = bassTimbre(vel);
    var freq = 440 * Math.pow(2, (midi - 69) / 12);
    var osc = c.createOscillator();
    osc.type = "triangle";
    osc.frequency.value = freq;
    var sub = c.createOscillator();
    sub.type = "sine";
    sub.frequency.value = freq;
    var sg = c.createGain(); sg.gain.value = 0.5;
    var lp = c.createBiquadFilter();
    lp.type = "lowpass"; lp.Q.value = tim.q;
    /* 강하게 칠수록 컷오프가 열려 단단하고, 약하게 칠수록 먹먹하게 */
    lp.frequency.setValueAtTime(Math.min(12000, tim.cutoff * 1.6), when);
    lp.frequency.exponentialRampToValueAtTime(tim.cutoff, when + 0.09);
    dur = Math.max(0.15, dur);
    var g = c.createGain();
    g.gain.setValueAtTime(0.0001, when);
    g.gain.linearRampToValueAtTime(tim.peak, when + 0.012);
    g.gain.exponentialRampToValueAtTime(tim.peak * 0.59, when + 0.12);
    g.gain.setTargetAtTime(0.0001, when + dur * 0.7, 0.06);
    osc.connect(lp); sub.connect(sg); sg.connect(lp);
    lp.connect(g); g.connect(dest);
    var stop = when + dur + 0.2;
    osc.start(when); sub.start(when);
    osc.stop(stop); sub.stop(stop);
    track(osc); track(sub);
  }

  /* ---- 컴핑(기타/피아노) ---- */
  function vComp(midis, when, dur, dest, vel) {
    var c = ctx();
    var tim = compTimbre(vel);
    midis.forEach(function (midi, i) {
      var freq = 440 * Math.pow(2, (midi - 69) / 12);
      var t = when + i * 0.012;
      var osc = c.createOscillator();
      osc.type = "triangle";
      osc.frequency.value = freq;
      var osc2 = c.createOscillator();
      osc2.type = "sine";
      /* 2배음 2.002(약 3.5센트) → 정확한 2.000. 맥놀이로 흔들리는 소리 제거 */
      osc2.frequency.value = freq * 2;
      var g2 = c.createGain(); g2.gain.value = 0.18;
      var lp = c.createBiquadFilter();
      lp.type = "lowpass";
      lp.frequency.setValueAtTime(tim.cutStart, t);
      lp.frequency.exponentialRampToValueAtTime(tim.cutEnd, t + Math.max(0.25, dur));
      var peak = tim.peak;
      var g = c.createGain();
      g.gain.setValueAtTime(0.0001, t);
      g.gain.linearRampToValueAtTime(peak, t + 0.008);
      g.gain.exponentialRampToValueAtTime(peak * 0.25, t + 0.14);
      g.gain.exponentialRampToValueAtTime(0.0001, t + Math.max(0.3, dur));
      osc.connect(lp); osc2.connect(g2); g2.connect(lp);
      lp.connect(g); g.connect(dest);
      var stop = t + Math.max(0.3, dur) + 0.1;
      osc.start(t); osc2.start(t);
      osc.stop(stop); osc2.stop(stop);
      track(osc); track(osc2);
    });
  }

  /* ---- 멜로디 (따뜻한 재즈 기타/혼 리드) ----
   * 컴핑보다 한 옥타브 위에서 노래하도록 벨로시티·로우패스·비브라토를 잡는다.
   * 기음과 2배음은 정확한 정수 배율 — 맥놀이(음정 흔들림) 없음. */
  function vMelody(midi, when, dur, dest, vel) {
    var c = ctx();
    var v = clampVel(vel, 0.7);
    var freq = 440 * Math.pow(2, (midi - 69) / 12);
    var osc = c.createOscillator();
    osc.type = "triangle";
    osc.frequency.value = freq;
    var osc2 = c.createOscillator();
    osc2.type = "sine";
    osc2.frequency.value = freq * 2;
    var g2 = c.createGain(); g2.gain.value = 0.12;
    var lp = c.createBiquadFilter();
    lp.type = "lowpass";
    lp.frequency.setValueAtTime(1600 + 2200 * v, when);
    lp.frequency.exponentialRampToValueAtTime(1200 + 900 * v, when + Math.max(0.25, dur));
    lp.Q.value = 0.7;
    /* 비브라토 — 0.18초 뒤부터 5.2Hz, 약 6센트 */
    var lfo = c.createOscillator();
    lfo.type = "sine";
    lfo.frequency.value = 5.2;
    var lg = c.createGain();
    lg.gain.setValueAtTime(0, when);
    lg.gain.linearRampToValueAtTime(freq * 0.0035, when + 0.18);
    lfo.connect(lg);
    lg.connect(osc.frequency);
    lg.connect(osc2.frequency);
    var peak = 0.045 + 0.055 * v;
    var t = Math.max(0.16, dur);
    var g = c.createGain();
    g.gain.setValueAtTime(0.0001, when);
    g.gain.linearRampToValueAtTime(peak, when + 0.022);
    g.gain.exponentialRampToValueAtTime(peak * 0.78, when + 0.16);
    g.gain.setValueAtTime(peak * 0.78, when + Math.max(0.16, t * 0.8));
    g.gain.exponentialRampToValueAtTime(0.0001, when + t + 0.12);
    osc.connect(lp); osc2.connect(g2); g2.connect(lp);
    lp.connect(g); g.connect(dest);
    var stop = when + t + 0.2;
    osc.start(when); osc2.start(when); lfo.start(when);
    osc.stop(stop); osc2.stop(stop); lfo.stop(stop);
    track(osc); track(osc2); track(lfo);
  }

  /* 실제 악기(GM 사운드폰트) 로 — 없으면 아래 내장 신스로 폴백 */
  function instr() {
    return (typeof window !== "undefined" && window.RGM && window.RGM.Instruments) || null;
  }
  var DRUM_NOTE = { kick: 36, snare: 38, hat: 42, ride: 51, rim: 37, crash: 49, tom: 45 };
  var BACKING_PROGRAMS = { comp: 0, bass: 32, melody: 27 };

  function vel127(v) {
    var x = typeof v === "number" ? v : 0.8;
    if (x > 1) return Math.max(1, Math.min(127, Math.round(x)));
    return Math.max(1, Math.min(127, Math.round(x * 127)));
  }

  function playEvent(ev, when) {
    if (!state.gains) return;
    var I = instr();
    if (ev.type === "drum") {
      if (!state.mix.drums) return;
      var dest = state.gains.drums;
      if (I) {
        I.play({
          isDrum: true, midi: DRUM_NOTE[ev.kind] || 42, when: when, dur: ev.dur || 0.2,
          vel: vel127(ev.accent ? Math.max(0.9, ev.vel || 0.9) : (ev.vel || 0.7)), dest: dest
        });
        return;
      }
      if (ev.kind === "ride") vRide(when, ev.accent, ev.dur, dest, ev.vel);
      else if (ev.kind === "hat") vHat(when, ev.accent, ev.dur, dest, ev.vel);
      else if (ev.kind === "kick") vKick(when, dest, ev.vel);
      else if (ev.kind === "rim") vRim(when, ev.accent, dest, ev.vel);
    } else if (ev.type === "bass") {
      if (!state.mix.bass) return;
      if (I) {
        I.play({ program: BACKING_PROGRAMS.bass, family: "bass", midi: ev.midi, when: when, dur: ev.dur, vel: vel127(ev.vel), dest: state.gains.bass });
        return;
      }
      vBass(ev.midi, when, ev.dur, state.gains.bass, ev.vel);
    } else if (ev.type === "comp") {
      if (!state.mix.comp) return;
      if (I) {
        ev.midis.forEach(function (m, i) {
          I.play({ program: BACKING_PROGRAMS.comp, family: "piano", midi: m, when: when + i * 0.006, dur: ev.dur, vel: vel127(ev.vel), dest: state.gains.comp });
        });
        return;
      }
      vComp(ev.midis, when, ev.dur, state.gains.comp, ev.vel);
    } else if (ev.type === "melody") {
      if (!state.mix.melody) return;
      if (I) {
        I.play({ program: BACKING_PROGRAMS.melody, family: "guitar", midi: ev.midi, when: when, dur: ev.dur, vel: vel127(ev.vel), dest: state.gains.melody });
        return;
      }
      vMelody(ev.midi, when, ev.dur, state.gains.melody, ev.vel);
    }
  }

  /* ---- 스케줄러 ---- */

  function tick() {
    if (!state.playing) return;
    var c = ctx();
    if (!c) return;
    var now = c.currentTime;
    var spb = 60 / state.bpm;
    var guard = 0;
    while (state.chunkTime < now + LOOKAHEAD && guard++ < 80) {
      var chunkEnd = Math.min(state.total, state.chunk + 1);
      if (chunkEnd <= state.chunk + 1e-9) break;
      while (state.cursor < state.events.length && state.events[state.cursor].beat < chunkEnd - 1e-9) {
        var ev = state.events[state.cursor++];
        if (ev.beat >= state.chunk - 1e-9) {
          var hum = Number(ev.hum) || 0;
          if (!(hum > 0)) hum = 0;
          playEvent(ev, state.chunkTime + (ev.beat - state.chunk) * spb + hum);
        }
      }
      state.chunkTime += (chunkEnd - state.chunk) * spb;
      state.chunk = chunkEnd;
      if (state.chunk >= state.total - 1e-9) {
        if (state.loop) {
          state.chunk = 0;
          state.cursor = 0;
          state.anchor = { beat: 0, time: state.chunkTime };
          if (typeof state.onLoop === "function") {
            var fireAt = Math.max(0, state.chunkTime - now);
            setTimeout(function () { if (state.playing) state.onLoop(); }, fireAt * 1000);
          }
        } else {
          finish();
          return;
        }
      }
    }
  }

  function finish() {
    var cb = state.onEnd;
    stop();
    if (typeof cb === "function") cb();
  }

  function stop() {
    state.playing = false;
    if (state.timer) { clearInterval(state.timer); state.timer = null; }
    var c = state.ctx;
    var t = c ? c.currentTime : 0;
    state.srcs.forEach(function (src) {
      try { if (src.stop) src.stop(t); } catch (e) { /* 이미 끝남 */ }
    });
    state.srcs = [];
  }

  /** 재생 시작. opts: { bars, fromBar, toBar, loop, countIn, onEnd, onLoop } */
  function play(opts) {
    opts = opts || {};
    var c = ctx();
    if (!c) return false;
    stop();
    if (opts.bars) state.bars = opts.bars;
    var from = Math.max(0, (opts.fromBar == null ? 0 : opts.fromBar));
    var to = Math.min(state.bars.length - 1, opts.toBar == null ? state.bars.length - 1 : opts.toBar);
    if (to < from) to = from;
    state.playBars = state.bars.slice(from, to + 1);
    state.total = totalBeatsOf(state.playBars);
    state.events = state.events || [];
    state.events = buildEvents(state.playBars, state.groove, { seed: state.seed, tempo: state.songTempo, transpose: state.transpose });
    state.loop = !!opts.loop;
    state.countIn = !!opts.countIn;
    state.onEnd = opts.onEnd || null;
    state.onLoop = opts.onLoop || null;
    buildGains();
    applyMix();
    var I = instr();
    if (I && I.preparePrograms) {
      try { I.preparePrograms([BACKING_PROGRAMS.comp, BACKING_PROGRAMS.bass, BACKING_PROGRAMS.melody]); } catch (e) { /* noop */ }
    }
    state.ctx = c;
    state.chunk = 0;
    state.cursor = 0;
    state.srcs = [];
    var startAt = c.currentTime + 0.09;
    if (state.countIn) {
      var spb = 60 / state.bpm;
      state.countBeats = 4;
      for (var i = 0; i < 4; i++) {
        vClick(startAt + i * spb, i === 0, state.gains ? state.gains.drums : masterBus());
      }
      startAt += 4 * spb;
    } else {
      state.countBeats = 0;
    }
    state.chunkTime = startAt;
    state.anchor = { beat: 0, time: startAt };
    state.playing = true;
    state.timer = setInterval(tick, TICK_MS);
    tick();
    return true;
  }

  /** 현재 위치(박). 카운트인 중에는 음수(−4~0) */
  function position() {
    if (!state.playing) return state.lastPos || 0;
    var c = ctx();
    if (!c) return 0;
    var spb = 60 / state.bpm;
    var pos = state.anchor.beat + (c.currentTime - state.anchor.time) / spb;
    var total = state.total || 1;
    if (state.loop && pos >= 0) pos = ((pos % total) + total) % total;
    state.lastPos = pos;
    return pos;
  }

  /** 현재 마디/박 정보 (UI 하이라이트용) */
  function positionInfo() {
    var pos = position();
    var bars = state.playBars || [];
    if (!bars.length) return null;
    if (pos < 0) {
      return { countIn: Math.min(4, Math.ceil(-pos + 1e-9)), bar: null, index: -1, beatIndex: -1 };
    }
    var loc = locate(bars, pos);
    if (!loc) return null;
    return {
      countIn: 0,
      index: loc.index,
      barNumber: loc.bar.number,
      section: loc.bar.section,
      beatInBar: loc.beatInBar,
      beatIndex: loc.beatIndex,
      beatCount: Number(loc.bar.beats) || 4
    };
  }

  function setBpm(bpm) {
    var next = clamp(Math.round(Number(bpm) || 120), 30, 300);
    if (next === state.bpm) return;
    var pos = state.playing ? position() : 0;
    state.bpm = next;
    var c = ctx();
    if (state.playing && c && pos >= 0) {
      state.anchor = { beat: pos, time: c.currentTime };
      var spb = 60 / next;
      if (state.chunk > pos + 1e-6) state.chunkTime = c.currentTime + (state.chunk - pos) * spb;
    }
  }

  function setGroove(groove) {
    var next = groove === "bossa" ? "bossa" : "swing";
    if (next === state.groove) return;
    state.groove = next;
    if (state.playBars && state.playBars.length) {
      state.events = buildEvents(state.playBars, state.groove, { seed: state.seed, tempo: state.songTempo, transpose: state.transpose });
    }
    if (state.playing) {
      var wasLoop = state.loop;
      stop();
      if (state.playBars && state.playBars.length) {
        play({ bars: state.playBars, loop: wasLoop, countIn: false });
      }
    }
  }

  function setMix(mix) {
    state.mix = Object.assign({}, state.mix, mix || {});
    if (mix && mix.volumes) state.mix.volumes = Object.assign({}, state.mix.volumes, mix.volumes);
    applyMix();
  }

  return {
    /* 엔진 */
    play: play,
    stop: stop,
    isPlaying: function () { return state.playing; },
    position: position,
    positionInfo: positionInfo,
    setBpm: setBpm,
    setGroove: setGroove,
    setMix: setMix,
    setSeed: function (seed) { state.seed = seed == null ? "jazz" : String(seed); },
    setSongTempo: function (bpm) { state.songTempo = Math.max(30, Math.min(300, Number(bpm) || 120)); },
    setTranspose: function (semis) { state.transpose = Math.max(-6, Math.min(6, Math.round(Number(semis) || 0))); },
    getSeed: function () { return state.seed; },
    setSource: function (bars) { state.bars = bars || []; },
    getGroove: function () { return state.groove; },
    getGains: function () { return state.gains; },
    getMix: function () { return state.mix; },
    getBpm: function () { return state.bpm; },
    countBeats: function () { return state.countBeats; },
    /* 순수 함수 (테스트/외부 사용) */
    rootMidiFor: rootMidiFor,
    bassRootName: bassRootName,
    approachMidi: approachMidi,
    bassLine: bassLine,
    drumBar: drumBar,
    compBar: compBar,
    compPattern: compPattern,
    compMidis: compMidis,
    motionCost: motionCost,
    bassTimbre: bassTimbre,
    compTimbre: compTimbre,
    seeded: seeded,
    buildBarEvents: buildBarEvents,
    buildEvents: buildEvents,
    buildMelody: buildMelody,
    totalBeatsOf: totalBeatsOf,
    locate: locate
  };
});
