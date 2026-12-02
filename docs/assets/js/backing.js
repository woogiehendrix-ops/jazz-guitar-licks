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

  function clamp(v, lo, hi) { return Math.max(lo, Math.min(hi, v)); }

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

  /** 스윙 워킹 베이스 — 1박 루트 · 2박 5도 · 3박 3/7도 · 마지막 박 다음 근음 접근 */
  function walkLine(symbol, beats, opts) {
    var q = qualityFor(symbol).q;
    var root = placeRoot(bassRootName(symbol), opts.prevMidi);
    var out = [{ beat: 0, midi: root, dur: 0.95 }];
    if (beats <= 1.05) return out;

    if (beats <= 2.05) {
      /* 2박 코드: 1박 루트 → 2박 코드톤 (반음 충돌 어프로치 금지) */
      var second = opts.final
        ? placeRoot(bassRootName(symbol), root)
        : twoBeatTone(symbol, root, q, opts.nextRoot);
      out.push({ beat: beats - 1, midi: second, dur: 0.95, approach: !!opts.final });
      return out;
    }

    var rootPc = mod12(root);
    var fifth = fifthOf(root, q);
    out.push({ beat: 1, midi: fifth, dur: 0.95 });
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
      out.push({ beat: 2, midi: guide, dur: 0.95 });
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
        out.push({ beat: b, midi: fm, dur: 0.95 });
        prev = fm;
      }
    }

    /* 마지막 박 = 다음 마디 코드로의 접근음 (곡 끝이면 근음으로 착지) */
    var lastBeat = beats - 1;
    var approach;
    if (opts.final) approach = placeRoot(bassRootName(symbol), prev);
    else approach = approachNote(symbol, prev, opts.nextRoot);
    if (approach == null) approach = closeWithTone(symbol, prev, usedPcs, !!opts.final);
    out.push({ beat: lastBeat, midi: approach, dur: 0.95, approach: true });
    return out.sort(function (a, b) { return a.beat - b.beat; });
  }

  /** 보사노바 베이스 — 1박 루트(점4분) + 5도 8분음표의 투필 패턴 */
  function bossaLine(symbol, beats, opts) {
    var q = qualityFor(symbol).q;
    var root = placeRoot(bassRootName(symbol), opts.prevMidi);
    var fifth = fifthOf(root, q);
    var out = [];
    if (beats >= 4) {
      out.push({ beat: 0, midi: root, dur: Math.min(1.45, beats * 0.9) });
      out.push({ beat: 2.5, midi: fifth, dur: 0.45 });
      var tail = opts.final
        ? placeRoot(bassRootName(symbol), fifth)
        : approachNote(symbol, fifth, opts.nextRoot);
      if (tail == null) tail = closeWithTone(symbol, fifth, [mod12(root), mod12(fifth)], !!opts.final);
      out.push({ beat: 3.5, midi: tail, dur: 0.45, approach: true });
    } else if (beats >= 2.5) {
      out.push({ beat: 0, midi: root, dur: Math.min(1.4, beats * 0.9) });
      out.push({ beat: 1.5, midi: fifth, dur: 0.45 });
    } else if (beats >= 1.5) {
      out.push({ beat: 0, midi: root, dur: 0.95 });
      out.push({ beat: 1, midi: fifth, dur: 0.45 });
    } else {
      out.push({ beat: 0, midi: root, dur: Math.max(0.4, beats * 0.9) });
    }
    /* 곡(구간) 마지막 코드는 근음으로 착지 */
    if (opts.final && out.length > 1) {
      out[out.length - 1].midi = placeRoot(bassRootName(symbol), out[out.length - 2].midi);
    }
    return out;
  }

  /** 한 코드 구간(마디 안 일부일 수 있음)의 베이스 라인 */
  function bassLine(symbol, beats, opts) {
    opts = opts || {};
    beats = Number(beats) || 4;
    var line = (opts.groove === "bossa") ? bossaLine(symbol, beats, opts) : walkLine(symbol, beats, opts);
    /* 음역 보정 — 어떤 경우에도 A1(33)~G3(55) 밖으로 나가지 않는다 */
    line.forEach(function (e) {
      while (e.midi < BASS_LO) e.midi += 12;
      while (e.midi > BASS_HI) e.midi -= 12;
    });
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

  /** 드럼 한 마디 */
  function drumBar(groove, barIndex, beats) {
    var ev = [];
    var b;
    if (groove === "bossa") {
      for (b = 0; b < beats - 1e-9; b += 0.5) {
        ev.push({ beat: b, kind: "hat", accent: Math.abs(b % 1) < 1e-6, dur: 0.14 });
      }
      ev.push({ beat: 0, kind: "kick", accent: true });
      if (beats >= 4) ev.push({ beat: 2, kind: "kick", accent: false });
      var clave = (barIndex % 2 === 0) ? [0, 1.5, 3] : [1, 2, 3];
      clave.forEach(function (c) {
        if (c < beats) ev.push({ beat: c, kind: "rim", accent: c === 0, dur: 0.12 });
      });
      return ev.sort(function (x, y) { return x.beat - y.beat; });
    }
    /* 스윙 */
    for (b = 0; b < beats - 1e-9; b += 1) {
      ev.push({ beat: b, kind: "ride", accent: b % 4 === 0, dur: 0.5 });
      var off = b + 2 / 3;
      if (off < beats - 1e-9) ev.push({ beat: off, kind: "ride", accent: false, dur: 0.35 });
      if (b % 4 === 1 || b % 4 === 3) {
        ev.push({ beat: b, kind: "hat", accent: false, dur: 0.12 });
        ev.push({ beat: b, kind: "rim", accent: false, dur: 0.1 });
      }
      if (b % 4 === 0 || b % 4 === 2) ev.push({ beat: b, kind: "kick", accent: false, dur: 0.16 });
    }
    return ev.sort(function (x, y) { return x.beat - y.beat; });
  }

  /** 컴핑(피아노/기타 코드) 한 마디 */
  function compBar(groove, barIndex, beats) {
    var pat;
    if (groove === "bossa") pat = [[0, 2.2], [1.5, 0.9], [2.5, 1.2]];
    else pat = (barIndex % 2 === 0) ? [[0, 2.2], [1.5, 1.1]] : [[1, 1.1], [2.5, 1.3]];
    return pat.filter(function (x) { return x[0] < beats - 1e-9; }).map(function (x) {
      return { beat: x[0], dur: Math.min(x[1], beats - x[0]) };
    });
  }

  /** 코드 심볼 → 컴핑용 4성부 MIDI (C3~B4 근처) */
  function compMidis(symbol) {
    var p = JGA.parseChord(symbol);
    var q = JGA.QUALITIES[p.quality] || JGA.QUALITIES.maj7;
    var root = rootMidiFor(p.root, 48);
    var midis = q.intervals.map(function (iv) { return root + iv; });
    return midis.sort(function (a, b) { return a - b; });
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
      events.push({ beat: e.beat, type: "drum", kind: e.kind, accent: !!e.accent, dur: e.dur });
    });
    var prevBass = opts.prevMidi == null ? null : opts.prevMidi;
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
        events.push({ beat: start + e.beat, type: "bass", midi: e.midi, dur: Math.min(e.dur, span - e.beat) });
      });
      if (i === 0) {
        compBar(groove, barIndex, beats).forEach(function (e) {
          var at = e.beat;
          var chordAt = chords.filter(function (x) { return (Number(x.beat) || 0) <= at + 1e-9; }).pop() || chords[0];
          events.push({ beat: at, type: "comp", midis: compMidis(chordAt.symbol), dur: e.dur });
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
  function buildEvents(bars, groove) {
    var out = [];
    var offset = 0;
    var prevMidi = null;
    (bars || []).forEach(function (bar, i) {
      var evs = buildBarEvents(bar, i, groove, {
        nextChord: firstChordSymbol(bars[i + 1]),
        prevMidi: prevMidi,
        finalBar: i === (bars || []).length - 1
      });
      var bass = evs.filter(function (e) { return e.type === "bass"; });
      if (bass.length) prevMidi = bass[bass.length - 1].midi;
      evs.forEach(function (e) {
        out.push(Object.assign({}, e, { beat: e.beat + offset }));
      });
      offset += Number(bar.beats) || 4;
    });
    return out;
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
    mix: { drums: true, bass: true, comp: true, volumes: { drums: 0.85, bass: 0.9, comp: 0.7 } },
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
      comp: mk((state.mix.comp ? 1 : 0) * (v.comp == null ? 0.7 : v.comp))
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

  /* ---- 드럼 보이스 ---- */
  function vRide(when, accent, dur, dest) {
    var c = ctx();
    var src = c.createBufferSource();
    src.buffer = noiseBuffer(c);
    var hp = c.createBiquadFilter();
    hp.type = "highpass"; hp.frequency.value = 5200; hp.Q.value = 0.8;
    var bp = c.createBiquadFilter();
    bp.type = "bandpass"; bp.frequency.value = accent ? 7800 : 6600; bp.Q.value = 2.2;
    var g = envGain(c, when, accent ? 0.12 : 0.075, dur || 0.45);
    src.connect(hp); hp.connect(bp); bp.connect(g); g.connect(dest);
    src.start(when); src.stop(when + (dur || 0.45) + 0.05);
    track(src);
  }

  function vHat(when, accent, dur, dest) {
    var c = ctx();
    var src = c.createBufferSource();
    src.buffer = noiseBuffer(c);
    var hp = c.createBiquadFilter();
    hp.type = "highpass"; hp.frequency.value = 8200; hp.Q.value = 1.2;
    var g = envGain(c, when, accent ? 0.09 : 0.055, dur || 0.1);
    src.connect(hp); hp.connect(g); g.connect(dest);
    src.start(when); src.stop(when + (dur || 0.1) + 0.03);
    track(src);
  }

  function vKick(when, dest) {
    var c = ctx();
    var osc = c.createOscillator();
    osc.type = "sine";
    osc.frequency.setValueAtTime(120, when);
    osc.frequency.exponentialRampToValueAtTime(48, when + 0.11);
    var g = envGain(c, when, 0.42, 0.2);
    osc.connect(g); g.connect(dest);
    osc.start(when); osc.stop(when + 0.25);
    track(osc);
  }

  function vRim(when, accent, dest) {
    var c = ctx();
    var osc = c.createOscillator();
    osc.type = "triangle";
    osc.frequency.setValueAtTime(accent ? 1180 : 940, when);
    var g = envGain(c, when, accent ? 0.16 : 0.11, 0.09);
    osc.connect(g); g.connect(dest);
    osc.start(when); osc.stop(when + 0.12);
    track(osc);
    var src = c.createBufferSource();
    src.buffer = noiseBuffer(c);
    var hp = c.createBiquadFilter();
    hp.type = "highpass"; hp.frequency.value = 3000;
    var g2 = envGain(c, when, 0.05, 0.05);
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
  function vBass(midi, when, dur, dest) {
    var c = ctx();
    var freq = 440 * Math.pow(2, (midi - 69) / 12);
    var osc = c.createOscillator();
    osc.type = "triangle";
    osc.frequency.value = freq;
    var sub = c.createOscillator();
    sub.type = "sine";
    sub.frequency.value = freq;
    var sg = c.createGain(); sg.gain.value = 0.5;
    var lp = c.createBiquadFilter();
    lp.type = "lowpass"; lp.frequency.value = 900; lp.Q.value = 1.1;
    dur = Math.max(0.15, dur);
    var g = c.createGain();
    g.gain.setValueAtTime(0.0001, when);
    g.gain.linearRampToValueAtTime(0.34, when + 0.012);
    g.gain.exponentialRampToValueAtTime(0.2, when + 0.12);
    g.gain.setTargetAtTime(0.0001, when + dur * 0.7, 0.06);
    osc.connect(lp); sub.connect(sg); sg.connect(lp);
    lp.connect(g); g.connect(dest);
    var stop = when + dur + 0.2;
    osc.start(when); sub.start(when);
    osc.stop(stop); sub.stop(stop);
    track(osc); track(sub);
  }

  /* ---- 컴핑(기타/피아노) ---- */
  function vComp(midis, when, dur, dest) {
    var c = ctx();
    midis.forEach(function (midi, i) {
      var freq = 440 * Math.pow(2, (midi - 69) / 12);
      var t = when + i * 0.012;
      var osc = c.createOscillator();
      osc.type = "triangle";
      osc.frequency.value = freq;
      var osc2 = c.createOscillator();
      osc2.type = "sine";
      osc2.frequency.value = freq * 2.002;
      var g2 = c.createGain(); g2.gain.value = 0.18;
      var lp = c.createBiquadFilter();
      lp.type = "lowpass"; lp.frequency.setValueAtTime(2600, t);
      lp.frequency.exponentialRampToValueAtTime(900, t + Math.max(0.25, dur));
      var peak = 0.075;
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

  function playEvent(ev, when) {
    if (!state.gains) return;
    if (ev.type === "drum") {
      if (!state.mix.drums) return;
      var dest = state.gains.drums;
      if (ev.kind === "ride") vRide(when, ev.accent, ev.dur, dest);
      else if (ev.kind === "hat") vHat(when, ev.accent, ev.dur, dest);
      else if (ev.kind === "kick") vKick(when, dest);
      else if (ev.kind === "rim") vRim(when, ev.accent, dest);
    } else if (ev.type === "bass") {
      if (!state.mix.bass) return;
      vBass(ev.midi, when, ev.dur, state.gains.bass);
    } else if (ev.type === "comp") {
      if (!state.mix.comp) return;
      vComp(ev.midis, when, ev.dur, state.gains.comp);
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
          playEvent(ev, state.chunkTime + (ev.beat - state.chunk) * spb);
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
    state.events = buildEvents(state.playBars, state.groove);
    state.loop = !!opts.loop;
    state.countIn = !!opts.countIn;
    state.onEnd = opts.onEnd || null;
    state.onLoop = opts.onLoop || null;
    buildGains();
    applyMix();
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
      state.events = buildEvents(state.playBars, state.groove);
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
    setSource: function (bars) { state.bars = bars || []; },
    getGroove: function () { return state.groove; },
    getBpm: function () { return state.bpm; },
    countBeats: function () { return state.countBeats; },
    /* 순수 함수 (테스트/외부 사용) */
    rootMidiFor: rootMidiFor,
    bassRootName: bassRootName,
    approachMidi: approachMidi,
    bassLine: bassLine,
    drumBar: drumBar,
    compBar: compBar,
    compMidis: compMidis,
    buildBarEvents: buildBarEvents,
    buildEvents: buildEvents,
    totalBeatsOf: totalBeatsOf,
    locate: locate
  };
});
