/*!
 * RGM CHORD DETECT — MIDI 노트에서 마디별 코드 이름 뽑기 (v20)
 * ============================================================================
 *  · .mid 파일을 올리면 마디마다 울린 음(피치클래스·길이 가중)을 보고
 *    근음 + 성질(메이저/마이너/7/m7/maj7/m7b5/dim/sus…)을 추정한다.
 *  · 베이스(가장 낮은 음)가 근음이면 가점 → 전위 코드도 비교적 잘 잡힌다.
 *  · 재즈 앱의 코드 차트 자동 생성, 락 앱의 마디 코드 라벨에 쓴다.
 * ============================================================================
 */
(function (root, factory) {
  var api = factory();
  if (typeof module === "object" && module.exports) module.exports = api;
  else {
    root.RGM = root.RGM || {};
    root.RGM.ChordDetect = api;
  }
})(typeof self !== "undefined" ? self : this, function () {
  "use strict";

  var SHARP = ["C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B"];
  var FLAT = ["C", "Db", "D", "Eb", "E", "F", "Gb", "G", "Ab", "A", "Bb", "B"];
  var PREFER_FLAT = { 1: true, 3: true, 6: true, 8: true, 10: true };

  var QUALITIES = [
    { name: "", iv: [0, 4, 7], pri: 5 },
    { name: "m", iv: [0, 3, 7], pri: 5 },
    { name: "7", iv: [0, 4, 7, 10], pri: 7 },
    { name: "m7", iv: [0, 3, 7, 10], pri: 7 },
    { name: "maj7", iv: [0, 4, 7, 11], pri: 7 },
    { name: "m7b5", iv: [0, 3, 6, 10], pri: 6 },
    { name: "dim", iv: [0, 3, 6], pri: 4 },
    { name: "sus4", iv: [0, 5, 7], pri: 3 },
    { name: "6", iv: [0, 4, 7, 9], pri: 3 },
    { name: "m6", iv: [0, 3, 7, 9], pri: 3 },
    { name: "m9", iv: [0, 3, 7, 10, 2], pri: 4 },
    { name: "9", iv: [0, 4, 7, 10, 2], pri: 4 }
  ];

  function pcName(pc, flat) {
    var i = ((pc % 12) + 12) % 12;
    return (flat ? FLAT : SHARP)[i];
  }

  /** 한 구간(마디/반마디)의 피치클래스 가중치 */
  function chroma(notes, from, to) {
    var weights = new Array(12).fill(0);
    var bassPc = -1;
    var bassNote = 999;
    notes.forEach(function (n) {
      if (n.b >= to - 1e-6) return;
      var end = n.b + Math.max(0.05, n.d || 0.25);
      if (end <= from + 1e-6) return;
      var overlap = Math.min(end, to) - Math.max(n.b, from);
      if (overlap <= 0) return;
      weights[((n.n % 12) + 12) % 12] += overlap;
      /* 가장 낮은 음 = 베이스 */
      if (n.b <= from + 1e-6) {
        if (n.n < bassNote) {
          bassNote = n.n;
          bassPc = ((n.n % 12) + 12) % 12;
        }
      }
    });
    return { weights: weights, bassPc: bassPc };
  }

  function score(weights, root, ivs, bassPc) {
    var total = weights.reduce(function (a, b) { return a + b; }, 0) || 1;
    var inChord = 0;
    var outChord = 0;
    for (var pc = 0; pc < 12; pc++) {
      var iv = ((pc - root) % 12 + 12) % 12;
      var isChordTone = ivs.indexOf(iv) >= 0;
      if (isChordTone) inChord += weights[pc];
      else outChord += weights[pc];
    }
    var rootW = weights[root] / total;
    var s = (inChord / total) * 10 - (outChord / total) * 4 + rootW * 3;
    /* 화음 구성음이 많을수록 근거가 약하면 감점 — 7th·9th 는 실제로 들릴 때만 */
    s -= Math.max(0, ivs.length - 3) * 0.45;
    if (bassPc === root) s += 1.6;
    else if (bassPc >= 0 && ivs.indexOf(((bassPc - root) % 12 + 12) % 12) >= 0) s += 0.3;
    else if (bassPc >= 0) s -= 0.9;
    return s;
  }

  /** 노트 묶음 → 코드 이름 */
  function detect(notes, from, to, opts) {
    opts = opts || {};
    var ch = chroma(notes, from, to);
    var total = ch.weights.reduce(function (a, b) { return a + b; }, 0);
    if (total <= 0) return null;
    var best = null;
    for (var root = 0; root < 12; root++) {
      if (ch.weights[root] <= 0 && ch.bassPc !== root) continue;
      for (var q = 0; q < QUALITIES.length; q++) {
        var qual = QUALITIES[q];
        var s = score(ch.weights, root, qual.iv, ch.bassPc) + qual.pri * 0.01;
        if (!best || s > best.score) {
          best = { score: s, root: root, quality: qual.name, bass: ch.bassPc };
        }
      }
    }
    if (!best) return null;
    var flat = PREFER_FLAT[best.root] === true;
    var name = pcName(best.root, flat) + best.quality;
    if (best.bass >= 0 && best.bass !== best.root) {
      /* 전위 표기 (C/E) */
      var iv = ((best.bass - best.root) % 12 + 12) % 12;
      if ([3, 4, 5, 7, 9, 10, 11].indexOf(iv) >= 0) {
        name += "/" + pcName(best.bass, flat);
      }
    }
    return { name: name, root: best.root, quality: best.quality, score: best.score };
  }

  /**
   * SMF 파싱 결과 → 마디별 코드 배열 [{b, d, name}]
   * @param parsed RGMMIDI.decode 결과
   * @param bars   마디별 박 수 배열
   */
  function analyze(parsed, bars) {
    var notes = [];
    (parsed.tracks || []).forEach(function (t) {
      if (t.isDrum) return;
      /* 베이스·저음역만 쓰면 화성이 빈약해지므로 전체 화성 악기 사용 */
      t.notes.forEach(function (n) { notes.push(n); });
    });
    if (!notes.length) return [];
    var out = [];
    var acc = 0;
    (bars || []).forEach(function (beats) {
      var start = acc;
      var end = acc + beats;
      acc = end;
      /* 반마디씩 두 번 보고, 다르면 코드 두 개로 나눈다 */
      var half = beats / 2;
      var a = detect(notes, start, start + half);
      var b = detect(notes, start + half, end);
      if (a && b && a.name !== b.name && Math.abs(a.root - b.root) !== 0) {
        out.push({ b: start, d: half, name: a.name });
        out.push({ b: start + half, d: half, name: b.name });
      } else {
        var whole = detect(notes, start, end) || a || b;
        if (whole) out.push({ b: start, d: beats, name: whole.name });
      }
    });
    return out;
  }

  return {
    detect: detect,
    analyze: analyze,
    chroma: chroma,
    pcName: pcName,
    QUALITIES: QUALITIES
  };
});
