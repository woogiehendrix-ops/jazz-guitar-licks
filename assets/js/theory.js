/*!
 * 재즈 화성 이론 엔진 (JavaScript) — lib/theory.php 와 같은 규칙
 * 코드 파싱 / 스케일 / 조성 추정 / 진행 패턴 분석 / 탭 파싱
 * 브라우저에서는 window.JGA 로, Node 테스트에서는 module.exports 로 노출됩니다.
 */
(function (root, factory) {
  if (typeof module === 'object' && module.exports) {
    module.exports = factory();
  } else {
    root.JGA = root.JGA || {};
    Object.assign(root.JGA, factory());
  }
})(typeof self !== 'undefined' ? self : this, function () {
  'use strict';

  var LETTERS = ['C', 'D', 'E', 'F', 'G', 'A', 'B'];
  var LETTER_PC = { C: 0, D: 2, E: 4, F: 5, G: 7, A: 9, B: 11 };
  var PC_FLAT = ['C', 'Db', 'D', 'Eb', 'E', 'F', 'Gb', 'G', 'Ab', 'A', 'Bb', 'B'];
  var PC_SHARP = ['C', 'C#', 'D', 'D#', 'E', 'F', 'F#', 'G', 'G#', 'A', 'A#', 'B'];

  var QUALITIES = {
    m7: { intervals: [0, 3, 7, 10], labels: ['R', 'b3', '5', 'b7'], guide: [1, 3], scale: 'Dorian', family: 'minor', name: '마이너 7th' },
    '7': { intervals: [0, 4, 7, 10], labels: ['R', '3', '5', 'b7'], guide: [1, 3], scale: 'Mixolydian', family: 'dominant', name: '도미넌트 7th' },
    maj7: { intervals: [0, 4, 7, 11], labels: ['R', '3', '5', '7'], guide: [1, 3], scale: 'Ionian', family: 'major', name: '메이저 7th' },
    dim7: { intervals: [0, 3, 6, 9], labels: ['R', 'b3', 'b5', 'bb7'], guide: [1, 3], scale: 'Whole-Half Diminished', family: 'diminished', name: '디미니시드 7th' },
    m7b5: { intervals: [0, 3, 6, 10], labels: ['R', 'b3', 'b5', 'b7'], guide: [1, 3], scale: 'Locrian', family: 'half-diminished', name: '하프 디미니시드' },
    '7alt': { intervals: [0, 4, 7, 10], labels: ['R', '3', '5', 'b7'], guide: [1, 3], scale: 'Altered', family: 'dominant', name: '얼터드 도미넌트' },
    '7#5': { intervals: [0, 4, 8, 10], labels: ['R', '3', '#5', 'b7'], guide: [1, 3], scale: 'Altered', family: 'dominant', name: '어그먼트 도미넌트' },
    // ▼ 6도 화음 · 트라이어드 · sus · b5 — 예전에는 maj7/m7/7 로 잘못 해석되던 것들
    '6': { intervals: [0, 4, 7, 9], labels: ['R', '3', '5', '6'], guide: [1, 3], scale: 'Ionian', family: 'major', name: '식스th (6)' },
    m6: { intervals: [0, 3, 7, 9], labels: ['R', 'b3', '5', '6'], guide: [1, 3], scale: 'Dorian', family: 'minor', name: '마이너 6th' },
    m: { intervals: [0, 3, 7], labels: ['R', 'b3', '5'], guide: [1, 2], scale: 'Aeolian', family: 'minor', name: '마이너 트라이어드' },
    maj: { intervals: [0, 4, 7], labels: ['R', '3', '5'], guide: [1, 2], scale: 'Ionian', family: 'major', name: '메이저 트라이어드' },
    dim: { intervals: [0, 3, 6], labels: ['R', 'b3', 'b5'], guide: [1, 2], scale: 'Whole-Half Diminished', family: 'diminished', name: '디미니시드 트라이어드' },
    '7sus': { intervals: [0, 5, 7, 10], labels: ['R', '4', '5', 'b7'], guide: [1, 3], scale: 'Mixolydian', family: 'dominant', name: '서스 도미넌트' },
    '7b5': { intervals: [0, 4, 6, 10], labels: ['R', '3', 'b5', 'b7'], guide: [1, 3], scale: 'Whole Tone', family: 'dominant', name: 'b5 도미넌트' },
    add9: { intervals: [0, 4, 7, 2], labels: ['R', '3', '5', '9'], guide: [1, 2], scale: 'Ionian', family: 'major', name: '애드9' }
  };

  var SCALES = {
    Dorian: [0, 2, 3, 5, 7, 9, 10],
    Mixolydian: [0, 2, 4, 5, 7, 9, 10],
    Ionian: [0, 2, 4, 5, 7, 9, 11],
    Lydian: [0, 2, 4, 6, 7, 9, 11],
    Aeolian: [0, 2, 3, 5, 7, 8, 10],
    Altered: [0, 1, 3, 4, 6, 8, 10],
    'Whole-Half Diminished': [0, 2, 3, 5, 6, 8, 9, 11],
    'Half-Whole Diminished': [0, 1, 3, 4, 6, 8, 9, 11],
    Locrian: [0, 1, 3, 5, 6, 8, 10],
    'Locrian #2': [0, 2, 3, 5, 6, 8, 10],
    'Whole Tone': [0, 2, 4, 6, 8, 10],
    'Major Bebop': [0, 2, 4, 5, 7, 9, 10, 11]
  };

  var FAMILY_TENSIONS = {
    dominant: { 1: 'b9', 2: '9', 3: '#9', 5: '11', 6: '#11', 8: 'b13', 9: '13' },
    major: { 2: '9', 5: '11', 6: '#11', 9: '13' },
    minor: { 2: '9', 5: '11', 9: '13' },
    diminished: { 2: '9', 5: '11', 9: '13' },
    'half-diminished': { 1: 'b9', 2: '9', 5: '11', 8: 'b13', 9: '13' }
  };

  var ROMAN = ['I', 'bII', 'II', 'bIII', 'III', 'IV', 'bV', 'V', 'bVI', 'VI', 'bVII', 'VII'];

  var OPEN_STRINGS = { 6: 40, 5: 45, 4: 50, 3: 55, 2: 59, 1: 64 };
  var STRING_NAMES = { 6: 'E', 5: 'A', 4: 'D', 3: 'G', 2: 'B', 1: 'e' };

  function pc(note) {
    if (typeof note === 'number') return ((note % 12) + 12) % 12;
    var m = /^([A-Ga-g])([#b]{0,2})/.exec(String(note).trim());
    if (!m) return 0;
    var v = LETTER_PC[m[1].toUpperCase()] + (m[2].split('#').length - 1) - (m[2].split('b').length - 1);
    return ((v % 12) + 12) % 12;
  }

  function pcName(value, flat) {
    var p = ((value % 12) + 12) % 12;
    return flat === false ? PC_SHARP[p] : PC_FLAT[p];
  }

  function spell(rootName, semis, degree) {
    var m = /^([A-Ga-g])([#b]{0,2})/.exec(String(rootName).trim());
    if (!m) return pcName(pc(rootName) + semis);
    var letter = m[1].toUpperCase();
    var acc = m[2] || '';
    var idx = LETTERS.indexOf(letter);
    var targetIdx = (idx + degree - 1) % 7;
    var basePc = LETTER_PC[LETTERS[targetIdx]];
    var rootPc = pc(letter + acc);
    var targetPc = ((rootPc + semis) % 12 + 12) % 12;
    var diff = ((targetPc - basePc) % 12 + 12) % 12;
    if (diff > 6) diff -= 12;
    var name = LETTERS[targetIdx];
    if (diff > 0) name += new Array(diff + 1).join('#');
    else if (diff < 0) name += new Array(-diff + 1).join('b');
    return name;
  }

  function parseChord(symbol) {
    var s = String(symbol == null ? '' : symbol).trim();
    var bass = null;
    if (s.indexOf('/') !== -1) {
      var parts = s.split('/');
      s = parts[0].trim();
      bass = parts.slice(1).join('/').trim();
    }
    var m = /^([A-G][#b]?)(.*)$/.exec(s);
    var out = { symbol: symbol, root: 'C', quality: 'maj7', bass: bass, rest: '', alt: [], ok: false };
    if (!m) return out;
    var rest = (m[2] || '').trim();
    var low = rest.toLowerCase();
    var rules = [
      ['m7b5', 'm7b5'], ['ø', 'm7b5'], ['half-dim', 'm7b5'],
      ['dim7', 'dim7'], ['o7', 'dim7'], ['°7', 'dim7'],
      ['7alt', '7alt'], ['alt', '7alt'],
      ['7#5', '7#5'], ['7+5', '7#5'], ['aug7', '7#5'],
      ['maj9', 'maj7'], ['maj7', 'maj7'], ['ma7', 'maj7'], ['Δ7', 'maj7'], ['Δ', 'maj7'], ['M7', 'maj7'], ['maj', 'maj'],
      ['min7', 'm7'], ['m7', 'm7'], ['-7', 'm7'], ['m9', 'm7'],
      ['min6', 'm6'], ['m6', 'm6'],
      ['add9', 'add9'],
      ['7sus4', '7sus'], ['7sus', '7sus'], ['sus4', '7sus'], ['sus2', '7sus'], ['sus', '7sus'],
      ['7b5', '7b5'],
      ['dim', 'dim'], ['°', 'dim'],
      ['min', 'm'], ['m', 'm'], ['-', 'm'],
      ['13', '7'], ['11', '7'], ['9', '7'], ['7', '7'],
      ['6', '6'],
      ['', 'maj']
    ];
    var quality = 'maj7';
    for (var i = 0; i < rules.length; i++) {
      var needle = rules[i][0];
      if (needle === '' ? low === '' : (low === needle || low.indexOf(needle) === 0)) {
        quality = rules[i][1];
        break;
      }
    }
    var alt = [];
    ['alt', 'b9', '#9', '#11', 'b13', '#5', 'b5', '13', '9', '6'].forEach(function (t) {
      if (low.indexOf(t) !== -1) alt.push(t);
    });
    if (alt.indexOf('alt') !== -1 || (alt.indexOf('b9') !== -1 && alt.indexOf('#9') !== -1)) quality = '7alt';
    out.root = m[1];
    out.quality = quality;
    out.rest = rest;
    out.alt = alt;
    out.ok = true;
    return out;
  }

  /** 도수 라벨('b3','5','6','b7','9','11','13')에서 음이름 계산용 도수(1~13)를 얻는다 */
  function degreeOf(label) {
    var m = /(\d+)/.exec(String(label || '1'));
    return m ? parseInt(m[1], 10) : 1;
  }

  function chordTones(symbol) {
    var p = parseChord(symbol);
    var q = QUALITIES[p.quality] || QUALITIES.maj7;
    return q.intervals.map(function (semis, i) {
      return {
        name: spell(p.root, semis, degreeOf(q.labels[i])),
        interval: q.labels[i],
        semis: semis,
        pc: (pc(p.root) + semis) % 12
      };
    });
  }

  /* 8음 스케일은 도수 배치가 따로다 (그냥 1..8 로 두면 Bbb·Cb 같은 엉뚱한 표기가 나온다) */
  var SCALE_DEGREES = {
    'Whole-Half Diminished': [1, 2, 3, 4, 5, 6, 6, 7],
    'Half-Whole Diminished': [1, 2, 3, 3, 4, 5, 6, 7],
    'Major Bebop': [1, 2, 3, 4, 5, 6, 7, 7]
  };

  function scaleNotes(rootName, scaleName) {
    var ivs = SCALES[scaleName] || SCALES.Ionian;
    var degs = SCALE_DEGREES[scaleName] || [1, 2, 3, 4, 5, 6, 7, 8];
    return ivs.map(function (semis, i) {
      return spell(rootName, semis, degs[i] || (i + 1));
    });
  }

  function guideTones(symbol) {
    var p = parseChord(symbol);
    var q = QUALITIES[p.quality] || QUALITIES.maj7;
    var g = q.guide || [1, 3];
    return [
      spell(p.root, q.intervals[g[0]], degreeOf(q.labels[g[0]])),
      spell(p.root, q.intervals[g[1]], degreeOf(q.labels[g[1]]))
    ];
  }

  function chordInfo(symbol) {
    var p = parseChord(symbol);
    var q = QUALITIES[p.quality] || QUALITIES.maj7;
    return {
      symbol: symbol,
      root: p.root,
      quality: p.quality,
      quality_name: q.name,
      bass: p.bass,
      tones: chordTones(symbol),
      guide_tones: guideTones(symbol),
      scale: q.scale,
      scale_notes: scaleNotes(p.root, q.scale)
    };
  }

  /* ---------------------------------------------------------------
   * 연주 핵심 정보 (차트 마디 카드용)
   *   추천 스케일 · 가이드톤(3도/7도) · 어울리는 텐션 — 데이터에 없는
   *   필드(텐션, 도수 라벨)를 화성 엔진에서 채웁니다.
   *   화면 파생값이라 lib/theory.php 미러는 두지 않습니다(렌더는 JS 단일).
   * ------------------------------------------------------------- */
  var SCALE_SHORT = {
    'Dorian': 'Dorian',
    'Mixolydian': 'Mixolyd.',
    'Ionian': 'Ionian',
    'Lydian': 'Lydian',
    'Aeolian': 'Aeolian',
    'Altered': 'Altered',
    'Locrian': 'Locrian',
    'Locrian #2': 'Locrian 2',
    'Whole-Half Diminished': 'Dim(WH)',
    'Half-Whole Diminished': 'Dim(HW)',
    'Whole Tone': 'Whole Tone',
    'Major Bebop': 'Bebop'
  };

  var TENSION_DEGREES = {
    '9': [2, 2], 'b9': [1, 2], '#9': [3, 3],
    '11': [5, 4], '#11': [6, 4],
    '13': [9, 6], 'b13': [8, 6]
  };

  var TENSIONS_BY_QUALITY = {
    m7: ['9', '11'],
    '7': ['9', '13'],
    maj7: ['9', '13'],
    m7b5: ['b9', '11'],
    dim7: ['9', '11'],
    '7alt': ['b9', '#9', 'b13'],
    '7#5': ['b9', '#9', '#11']
  };

  /** 코드에 어울리는 텐션(도수 + 실제 음이름). roman이 IVmaj7이면 리디안 색(#11)을 씁니다. */
  function tensions(symbol, roman) {
    var p = parseChord(symbol);
    var set = TENSIONS_BY_QUALITY[p.quality] || TENSIONS_BY_QUALITY.maj7;
    if (p.quality === 'maj7' && /^(IV|bVII)/.test(String(roman || ''))) set = ['9', '#11'];
    return set.map(function (d) {
      var def = TENSION_DEGREES[d];
      return { label: d, note: spell(p.root, def[0], def[1]) };
    });
  }

  /**
   * 마디 카드에 바로 쓰는 연주 정보.
   * opts: { scale, scale_alt, scale_notes, guide_tones, roman } — 데이터에 있으면 그대로 사용.
   */
  function practiceInfo(symbol, opts) {
    opts = opts || {};
    var p = parseChord(symbol);
    var q = QUALITIES[p.quality] || QUALITIES.maj7;
    var scale = opts.scale || q.scale;
    var gts = (opts.guide_tones && opts.guide_tones.length === 2) ? opts.guide_tones : guideTones(symbol);
    return {
      symbol: symbol,
      quality: p.quality,
      scale: scale,
      scale_short: SCALE_SHORT[scale] || scale,
      scale_alt: opts.scale_alt || '',
      scale_notes: (opts.scale_notes && opts.scale_notes.length) ? opts.scale_notes : scaleNotes(p.root, scale),
      guide_tones: [
        { label: q.labels[1], note: gts[0] },
        { label: p.quality === 'dim7' ? 'b7' : q.labels[3], note: gts[1] }
      ],
      tensions: tensions(symbol, opts.roman || '')
    };
  }

  function roman(rootPc, quality, tonicPc) {
    var deg = ((rootPc - tonicPc) % 12 + 12) % 12;
    var r = ROMAN[deg];
    switch (quality) {
      case 'm7': r = r.toLowerCase() + '7'; break;
      case 'm7b5': r = r.toLowerCase() + '7b5'; break;
      case 'm': r = r.toLowerCase(); break;
      case 'm6': r = r.toLowerCase() + '6'; break;
      case '6': r += '6'; break;
      case 'dim7': r = r.toLowerCase() + '°7'; break;
      case 'dim': r = r.toLowerCase() + '°'; break;
      case '7': r += '7'; break;
      case '7alt': r += '7alt'; break;
      case '7#5': r += '7#5'; break;
      case '7b5': r += '7b5'; break;
      case '7sus': r += '7sus'; break;
      case 'maj7': r += 'maj7'; break;
      case 'maj': break;
      case 'add9': r += 'add9'; break;
    }
    return r;
  }

  function keyScalePcs(tonicPc, mode) {
    var ivs = mode === 'minor' ? [0, 2, 3, 5, 7, 8, 10] : [0, 2, 4, 5, 7, 9, 11];
    return ivs.map(function (x) { return (tonicPc + x) % 12; });
  }

  function scoreKey(chords, tonicPc, mode) {
    var scale = keyScalePcs(tonicPc, mode);
    var n = chords.length;
    var score = 0;
    if (!n) return 0;
    var tonicQuality = mode === 'major' ? ['maj7'] : ['m7', 'm6', 'dim7'];
    for (var idx = 0; idx < n; idx++) {
      var sym = chords[idx];
      var p = parseChord(sym);
      var q = QUALITIES[p.quality] || QUALITIES.maj7;
      var rootPc = pc(p.root);
      var rel = ((rootPc - tonicPc) % 12 + 12) % 12;
      var tones = chordTones(sym);
      var inCount = 0;
      tones.forEach(function (t) { if (scale.indexOf(t.pc) !== -1) inCount++; });
      score += 2.0 * (inCount / Math.max(1, tones.length));
      if (rel === 0 && p.quality === 'maj7') score += mode === 'major' ? 1.6 : 0.2;
      if (rel === 0 && (p.quality === 'm7' || p.quality === 'm6')) score += mode === 'minor' ? 1.8 : 0.4;
      if (rel === 2 && p.quality === 'm7') score += 0.9;
      if (rel === 7 && (p.quality === '7' || p.quality === '7alt' || p.quality === '7#5')) score += 1.2;
      if (rel === 9 && p.quality === 'm7') score += 0.6;
      if ((p.quality === '7' || p.quality === '7#5') && inCount < 3 && rel !== 7) score -= 0.8;
      if (idx === n - 1 && rel === 0 && tonicQuality.indexOf(p.quality) !== -1) score += 1.8;
      if (idx === 0 && rel === 0 && tonicQuality.indexOf(p.quality) !== -1) score += 0.6;
      if (idx + 1 < n) {
        var next = parseChord(chords[idx + 1]);
        var nextRel = ((pc(next.root) - tonicPc) % 12 + 12) % 12;
        if (rel === 7 && (p.quality === '7' || p.quality === '7alt' || p.quality === '7#5') && nextRel === 0 && tonicQuality.indexOf(next.quality) !== -1) score += 1.2;
        if (rel === 2 && p.quality === 'm7' && nextRel === 7) score += 0.5;
      }
    }
    return score;
  }

  function parseKeyHint(hint) {
    var m = /^([A-G][#b]?)\s*(major|minor|메이저|마이너|m)?/i.exec(String(hint || '').trim());
    if (!m) return null;
    var modeRaw = (m[2] || 'major').toLowerCase();
    var mode = ((modeRaw.charAt(0) === 'm' && modeRaw.indexOf('major') !== 0) || modeRaw === '마이너') ? 'minor' : 'major';
    return { tonic_pc: pc(m[1]), mode: mode, center: m[1] + ' ' + (mode === 'minor' ? 'Minor' : 'Major') };
  }

  function detectKey(chords, keyHint) {
    var candidates = [];
    ['major', 'minor'].forEach(function (mode) {
      for (var p = 0; p < 12; p++) {
        var s = scoreKey(chords, p, mode);
        candidates.push({
          tonic_pc: p,
          mode: mode,
          center: pcName(p) + ' ' + (mode === 'major' ? 'Major' : 'Minor'),
          score: Math.round(s * 1000) / 1000
        });
      }
    });
    candidates.sort(function (a, b) { return b.score - a.score; });
    var top = candidates[0];
    var second = candidates[1] || { score: 0 };
    var margin = top.score > 0 ? (top.score - second.score) / top.score : 0;
    var conf = Math.min(0.97, Math.max(0.42, 0.5 + 0.5 * Math.min(1, margin * 2.5)));
    var center = top.center;
    if (keyHint) {
      var hint = parseKeyHint(keyHint);
      if (hint) {
        center = hint.center;
        top = { tonic_pc: hint.tonic_pc, mode: hint.mode, center: hint.center, score: top.score };
        conf = Math.max(conf, 0.9);
      }
    }
    return {
      center: center,
      tonic_pc: top.tonic_pc,
      mode: top.mode,
      confidence: Math.round(conf * 100) / 100,
      candidates: candidates.slice(0, 3)
    };
  }

  function functionOf(quality, relPc) {
    if (relPc === 0) return '토닉';
    if (relPc === 7) return '도미넌트';
    if (relPc === 2 || relPc === 5) return '서브도미넌트';
    if (relPc === 9 || relPc === 4) return '토닉 대리';
    return '컬러 코드';
  }

  function analyze(symbols, keyHint) {
    symbols = (symbols || []).map(function (s) { return String(s).trim(); }).filter(Boolean);
    if (!symbols.length) return { ok: false, error: '코드가 없습니다.' };
    var key = detectKey(symbols, keyHint);
    var tonicPc = key.tonic_pc;

    var chords = symbols.map(function (sym, i) {
      var p = parseChord(sym);
      var info = chordInfo(sym);
      return {
        index: i,
        symbol: sym,
        root: p.root,
        quality: p.quality,
        quality_name: info.quality_name,
        bass: p.bass,
        roman: roman(pc(p.root), p.quality, tonicPc),
        scale: info.scale,
        scale_notes: info.scale_notes,
        guide_tones: info.guide_tones,
        tones: info.tones,
        function: functionOf(p.quality, ((pc(p.root) - tonicPc) % 12 + 12) % 12),
        tags: []
      };
    });

    var patterns = [];
    var n = chords.length;

    for (var i = 0; i + 1 < n; i++) {
      var a = parseChord(chords[i].symbol);
      var b = parseChord(chords[i + 1].symbol);
      var iv = ((pc(b.root) - pc(a.root)) % 12 + 12) % 12;
      var isDom = ['7', '7alt', '7#5'].indexOf(b.quality) !== -1;
      if (a.quality === 'm7' && isDom && iv === 5) {
        var target = i + 2 < n ? parseChord(chords[i + 2].symbol) : null;
        if (target && ((pc(target.root) - pc(b.root) + 12) % 12) === 5 && ['maj7', 'm7'].indexOf(target.quality) !== -1) {
          patterns.push({
            type: 'ii-V-I',
            start: i,
            end: i + 2,
            label: chords[i].symbol + '–' + chords[i + 1].symbol + '–' + chords[i + 2].symbol + ' : ' + pcName(pc(target.root)) + (target.quality === 'm7' ? ' 단조' : ' 장조') + '의 ii–V–I',
            detail: '가장 기본이 되는 해결 진행입니다. ii의 b7과 V의 3도가 반음 관계, V의 3도가 다음 코드의 7도(또는 3도)로 이어집니다.'
          });
          chords[i].tags.push('ii');
          chords[i + 1].tags.push('V');
          chords[i + 2].tags.push('I');
          i += 1;
          continue;
        }
        patterns.push({
          type: 'ii-V',
          start: i,
          end: i + 1,
          label: chords[i].symbol + '–' + chords[i + 1].symbol + ' : ii–V',
          detail: 'ii7에서 도미넌트로 가는 2-5 진행. 다음 코드(해결음)를 미리 상상하며 연주하세요.'
        });
        chords[i].tags.push('ii');
        chords[i + 1].tags.push('V');
      }
    }

    var keyVpc = (tonicPc + 7) % 12;
    chords.forEach(function (c, idx) {
      var p = parseChord(c.symbol);
      var rootPc = pc(p.root);
      var isDom = ['7', '7alt', '7#5'].indexOf(p.quality) !== -1;
      if (isDom) {
        var targetPc = (rootPc + 5) % 12;
        if (rootPc === keyVpc) {
          c.tags.push('V');
        } else if ((((rootPc - keyVpc) % 12) + 12) % 12 === 6) {
          patterns.push({
            type: 'tritone-sub',
            start: idx,
            end: idx,
            label: c.symbol + ' : ' + pcName(keyVpc) + '의 V7 대신 쓰는 트라이톤 대리 (subV7 → ' + pcName(tonicPc) + ')',
            detail: 'V7 대신 반음 위(트라이톤)의 도미넌트를 쓰는 기법. 3도와 7도가 뒤집혀 베이스가 반음 하행할 때 특히 잘 어울립니다.'
          });
          c.tags.push('tritone-sub');
        } else {
          var nextPc = idx + 1 < n ? pc(parseChord(chords[idx + 1].symbol).root) : null;
          if (nextPc !== null && nextPc === targetPc) {
            patterns.push({
              type: 'secondary-dominant',
              start: idx,
              end: idx,
              label: c.symbol + ' : ' + pcName(targetPc) + '의 V7 (세컨더리 도미넌트)',
              detail: '조성 안의 다른 코드를 임시 토닉으로 삼는 도미넌트입니다. 다음 코드의 3도·7도를 목표로 잡으세요.'
            });
            c.tags.push('secondary-dominant');
          }
        }
      }
      if (p.quality === 'dim7') {
        var npc = idx + 1 < n ? pc(parseChord(chords[idx + 1].symbol).root) : null;
        if (npc !== null) {
          var diff = ((npc - rootPc) % 12 + 12) % 12;
          if (diff === 1 || diff === 2) {
            patterns.push({
              type: 'diminished-passing',
              start: idx,
              end: idx + 1,
              label: c.symbol + ' → ' + chords[idx + 1].symbol + ' : 패싱 디미니시드',
              detail: '근음 없는 도미넌트 7(b9)처럼 동작하는 감7화음. 반음 또는 온음 위 코드로 해결됩니다.'
            });
            c.tags.push('diminished');
          }
        }
      }
      if (c.tags.indexOf('ii') !== -1) c.function = '서브도미넌트';
    });

    var suggestions = [];
    if (patterns.length) {
      patterns.slice(0, 4).forEach(function (pt) { suggestions.push(pt.label + ' — ' + pt.detail); });
    } else {
      suggestions.push('뚜렷한 ii-V-I 진행은 없습니다. 각 코드의 3도/7도를 연결하는 가이드톤 라인으로 접근해 보세요.');
    }

    return {
      ok: true,
      input: symbols.join(' '),
      key: key,
      chords: chords,
      patterns: patterns,
      suggestions: suggestions
    };
  }

  /* ---------------------------------------------------------------
   * 리드시트 텍스트 -> 섹션/마디
   * ------------------------------------------------------------- */
  function parseChart(text) {
    var sections = [];
    var current = null;
    String(text || '').split(/\r\n|\r|\n/).forEach(function (raw) {
      var line = raw.trim();
      if (!line) return;
      var m = /^\[(.+?)\]$/.exec(line) || /^#+\s*(.+)$/.exec(line);
      if (m) {
        if (current) sections.push(current);
        current = { code: m[1].trim(), label: m[1].trim(), measures: [] };
        return;
      }
      if (!current) current = { code: 'A', label: 'A', measures: [] };
      line.split('|').forEach(function (bar) {
        bar = bar.trim();
        if (!bar) return;
        var tokens = bar.split(/[\s,]+/).filter(function (t) { return t && t !== '%'; });
        if (tokens.length) current.measures.push({ chords: tokens });
      });
    });
    if (current) sections.push(current);

    var out = [];
    var measureNo = 1;
    sections.forEach(function (sec) {
      var raw = sec.measures;
      var count = raw.length;
      var votes = {};
      var measures = [];
      for (var i = 0; i < count; i++) {
        var windowChords = raw[i].chords.slice();
        for (var j = i + 1; j < Math.min(count, i + 2); j++) {
          windowChords = windowChords.concat(raw[j].chords);
        }
        var win = analyze(windowChords);
        var keyCenter = win.ok ? win.key.center : '';
        votes[keyCenter] = (votes[keyCenter] || 0) + 1;
        var tokens = raw[i].chords;
        var beats = tokens.length ? 4 / tokens.length : 4;
        var chords = tokens.map(function (sym, k) {
          var info = chordInfo(sym);
          var c = win.ok ? win.chords[k] : null;
          return {
            symbol: sym,
            beat: k * beats,
            beats: beats,
            root: info.root,
            quality: info.quality,
            roman: c ? c.roman : '',
            function_label: c ? c.function : '',
            scale: info.scale,
            scale_alt: '',
            guide_tones: info.guide_tones,
            scale_notes: info.scale_notes,
            chord_tones: info.tones.map(function (t) { return t.name + '(' + t.interval + ')'; })
          };
        });
        measures.push({
          number: measureNo,
          section: sec.code,
          key_center: keyCenter,
          chords: chords,
          chords_text: tokens.join(' '),
          analysis: '',
          voicing_hint: '',
          licks: []
        });
        measureNo++;
      }
      var best = '';
      var bestCount = -1;
      Object.keys(votes).forEach(function (k) { if (votes[k] > bestCount) { best = k; bestCount = votes[k]; } });
      out.push({
        code: sec.code,
        label: sec.label,
        key_center: best,
        start: measureNo - measures.length,
        end: measureNo - 1,
        measures: measures
      });
    });
    return out;
  }

  /* ---------------------------------------------------------------
   * ASCII 탭 -> 음표 배열 (릭 추가 화면에서 사용)
   * ------------------------------------------------------------- */
  var TAB_LINES = { e: 1, B: 2, G: 3, D: 4, A: 5, E: 6 };

  function parseTab(text) {
    var lines = String(text || '').split(/\r\n|\r|\n/);
    var rows = {};
    lines.forEach(function (line) {
      var m = /^\s*([eBGDAE])\s*\|([^|]*)\|?\s*$/.exec(line);
      if (m) rows[TAB_LINES[m[1]]] = m[2];
    });
    if (!Object.keys(rows).length) return [];
    var width = 0;
    Object.keys(rows).forEach(function (k) { width = Math.max(width, rows[k].length); });
    var events = [];
    Object.keys(rows).forEach(function (stringNo) {
      var line = rows[stringNo];
      var re = /(\d+)/g;
      var m;
      while ((m = re.exec(line)) !== null) {
        events.push({
          string: parseInt(stringNo, 10),
          fret: parseInt(m[1], 10),
          col: m.index,
          raw: m[0],
          localIndex: (stringNo + '-' + m.index)
        });
      }
    });
    events.sort(function (a, b) { return a.col - b.col || b.string - a.string; });
    var cellWidth = 3;
    var prevCol = null;
    return events.map(function (ev, i) {
      var beat = ev.col / cellWidth / 2;
      return {
        index: i + 1,
        string: ev.string,
        fret: ev.fret,
        beat: Math.round(beat * 100) / 100,
        dur: 0.5,
        midi: OPEN_STRINGS[ev.string] + ev.fret,
        note: midiToName(OPEN_STRINGS[ev.string] + ev.fret)
      };
    });
  }

  function midiToName(midi) {
    var names = ['C', 'C#', 'D', 'D#', 'E', 'F', 'F#', 'G', 'G#', 'A', 'A#', 'B'];
    return names[((midi % 12) + 12) % 12] + (Math.floor(midi / 12) - 1);
  }

  function freqOf(midi) {
    return Math.round(440 * Math.pow(2, (midi - 69) / 12) * 100) / 100;
  }

  /* ---------------------------------------------------------------
   * 키 이조(Transpose) — 표시/분석/지판/오디오 레이어 전용
   *   원본 데이터는 그대로 두고, 반음 수만큼 옮긴 이름을 돌려줍니다.
   *   플랫/샵 표기는 이조된 조성의 조표를 따라갑니다.
   * ------------------------------------------------------------- */
  var KEY_MAJOR = ['C', 'Db', 'D', 'Eb', 'E', 'F', 'Gb', 'G', 'Ab', 'A', 'Bb', 'B'];
  var KEY_MINOR = ['C', 'C#', 'D', 'Eb', 'E', 'F', 'F#', 'G', 'Ab', 'A', 'Bb', 'B'];
  /* 조표가 플랫인 조성 (F, Bb, Eb, Ab, Db, Gb / Dm, Gm, Cm, Fm, Bbm, Ebm, Abm) */
  var FLAT_MAJOR_PC = { 1: 1, 3: 1, 6: 1, 8: 1, 10: 1 };
  var FLAT_MINOR_PC = { 0: 1, 2: 1, 3: 1, 5: 1, 7: 1, 8: 1, 10: 1 };

  var CHORD_SUFFIX = /^(maj7|maj9|maj|ma7|M7|m7b5|m7|m9|m6|min7|min|m|dim7|dim|°7|°|ø|7alt|7#5|aug7|aug|7sus4|sus4|sus|7b5|7|6|9|11|13|add9)/;

  /* 샵 계열 조성에서도 플랫으로 적는 편이 자연스러운 반음 관계 (bII, bIII, bVI, bVII) */
  var FLAT_CHROMATIC_REL = { 1: 1, 3: 1, 8: 1, 10: 1 };

  function preferFlatForPitch(value, tonicPc, keyIsFlat) {
    if (keyIsFlat) return true;
    var rel = (((value - tonicPc) % 12) + 12) % 12;
    return !!FLAT_CHROMATIC_REL[rel];
  }

  /** 이조된 조성의 이름 (예: Ab Major + 1 → A Major, C Minor - 2 → Bb Minor) */
  function keyName(value, mode) {
    var list = mode === 'minor' ? KEY_MINOR : KEY_MAJOR;
    return list[((value % 12) + 12) % 12];
  }

  /** 이 조성이 플랫 표기를 쓰는가 (조표 기준) */
  function isFlatKeyName(name) {
    var m = /^([A-G][#b]?)/.exec(String(name || '').trim());
    if (!m) return true;
    if (m[1].indexOf('b') !== -1) return true;
    if (m[1].indexOf('#') !== -1) return false;
    var minor = /minor|마이너/i.test(String(name));
    return !!(minor ? FLAT_MINOR_PC : FLAT_MAJOR_PC)[pc(m[1])];
  }

  function transposePcName(name, semis, flat) {
    return pcName(pc(name) + semis, !!flat);
  }

  /** 단일 음이름 이조 (예: Ab + 2 → Bb, F - 1 → E) */
  function transposeNoteName(name, semis, flat) {
    return transposePcName(name, Number(semis) || 0, flat);
  }

  /** "Ab Major" / "G Minor" / "G Major → E Major" 같은 조성 표기를 이조 */
  function transposeKeyCenter(center, semis) {
    var s = Number(semis) || 0;
    var text = String(center == null ? '' : center);
    if (!s || !text) return text;
    var flat = isFlatKeyName(text);
    return text.split('→').map(function (part) {
      var m = /^(\s*)([A-G][#b]?)(\s*)(major|minor|Major|Minor|메이저|마이너)?(\s*)$/.exec(part);
      if (!m) return transposeText(part, s, flat);
      var minor = /minor|마이너/i.test(m[4] || '');
      var name = keyName(pc(m[2]) + s, minor ? 'minor' : 'major');
      return m[1] + name + (m[4] ? m[3] + m[4] : '') + m[5];
    }).join('→');
  }

  /** 코드 심볼 이조 — 슬래시 코드 베이스음까지 (예: Fm7/C - 1 → Em7/B) */
  function transposeChordSymbol(symbol, semis, flat) {
    var s = Number(semis) || 0;
    if (!s) return symbol;
    var str = String(symbol == null ? '' : symbol).trim();
    if (!str) return symbol;
    var bass = null;
    if (str.indexOf('/') !== -1) {
      var parts = str.split('/');
      str = parts[0].trim();
      bass = parts.slice(1).join('/').trim();
    }
    var m = /^([A-G][#b]?)(.*)$/.exec(str);
    if (!m) return symbol;
    var out = transposePcName(m[1], s, flat) + m[2];
    if (bass) {
      var bm = /^([A-G][#b]?)(.*)$/.exec(bass);
      out += '/' + (bm ? transposePcName(bm[1], s, flat) + bm[2] : bass);
    }
    return out;
  }

  /** 분석 문장 속 코드명·음이름만 이조 (영어 단어는 건드리지 않는다) */
  function transposeText(text, semis, flat, tonicPc) {
    var s = Number(semis) || 0;
    var str = String(text == null ? '' : text);
    if (!s || !str) return str;
    return str.replace(/(^|[^A-Za-z])([A-G])([#b]?)/g, function (all, pre, letter, acc, offset, whole) {
      var rest = whole.slice(offset + all.length);
      if (/^[a-z]/.test(rest) && !CHORD_SUFFIX.test(rest)) return all;
      var value = (pc(letter + acc) + s) % 12;
      var useFlat = (tonicPc === undefined || tonicPc === null)
        ? flat
        : preferFlatForPitch(value, tonicPc, flat !== false ? true : false);
      return pre + pcName(value, !!useFlat);
    });
  }

  /** 코드 대비 음의 인터벌 라벨 (릭 음별 해설용) */
  function intervalOf(noteName, chordSymbol) {
    var p = parseChord(chordSymbol);
    var q = QUALITIES[p.quality] || QUALITIES.maj7;
    var semis = ((pc(noteName) - pc(p.root)) % 12 + 12) % 12;
    var idx = q.intervals.indexOf(semis);
    if (idx !== -1) return q.labels[idx];
    var tensions = FAMILY_TENSIONS[q.family] || {};
    if (tensions[semis]) return tensions[semis];
    /* 코드 성질이 인정하는 텐션이 아니면 'chromatic' — 데이터 생성기(tools/generate_data.py)와
       같은 규칙으로 맞춘다. (예전엔 b9/#11 등을 코드 계열과 무관하게 붙여 저장값과 어긋났다) */
    return 'chromatic';
  }

  return {
    LETTERS: LETTERS,
    QUALITIES: QUALITIES,
    SCALES: SCALES,
    FAMILY_TENSIONS: FAMILY_TENSIONS,
    OPEN_STRINGS: OPEN_STRINGS,
    STRING_NAMES: STRING_NAMES,
    pc: pc,
    pcName: pcName,
    spell: spell,
    parseChord: parseChord,
    chordTones: chordTones,
    scaleNotes: scaleNotes,
    guideTones: guideTones,
    chordInfo: chordInfo,
    tensions: tensions,
    practiceInfo: practiceInfo,
    SCALE_SHORT: SCALE_SHORT,
    roman: roman,
    detectKey: detectKey,
    analyze: analyze,
    parseChart: parseChart,
    parseTab: parseTab,
    keyName: keyName,
    isFlatKeyName: isFlatKeyName,
    preferFlatForPitch: preferFlatForPitch,
    transposeNoteName: transposeNoteName,
    transposeKeyCenter: transposeKeyCenter,
    transposeChordSymbol: transposeChordSymbol,
    transposeText: transposeText,
    midiToName: midiToName,
    freqOf: freqOf,
    intervalOf: intervalOf
  };
});
