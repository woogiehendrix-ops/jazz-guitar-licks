/*!
 * GUITAR STUDIO — theory.js
 * 음이름 · 이조 · 코드 보이싱/다이어그램 · 자동 운지 · .mid 디코더/코드 감지
 * 외부 라이브러리 없이 오프라인으로 동작합니다.
 */
(function (root) {
  'use strict';
  var SHARP = ['C', 'C#', 'D', 'D#', 'E', 'F', 'F#', 'G', 'G#', 'A', 'A#', 'B'];
  var FLAT = ['C', 'Db', 'D', 'Eb', 'E', 'F', 'Gb', 'G', 'Ab', 'A', 'Bb', 'B'];
  var TUNING = {
    standard: { label: '스탠다드 (E A D G B e)', open: [40, 45, 50, 55, 59, 64], names: ['E', 'A', 'D', 'G', 'B', 'e'] },
    Eb: { label: '반음 다운 (Eb)', open: [39, 44, 49, 54, 58, 63], names: ['Eb', 'Ab', 'Db', 'Gb', 'Bb', 'eb'] }
  };
  var FLAT_MAJOR = { 5: 1, 10: 1, 3: 1, 8: 1, 1: 1, 6: 1 };
  var FLAT_MINOR = { 2: 1, 7: 1, 0: 1, 5: 1, 10: 1, 3: 1, 8: 1 };

  function mod(n, m) { return ((n % m) + m) % m; }
  function pcOf(name) {
    var m = /^([A-Ga-g])([#b]{0,2})/.exec(String(name || '').trim());
    if (!m) return 0;
    var base = { C: 0, D: 2, E: 4, F: 5, G: 7, A: 9, B: 11 }[m[1].toUpperCase()];
    var acc = m[2] || '';
    return mod(base + acc.split('#').length - 1 - (acc.split('b').length - 1), 12);
  }
  function parseKey(key) {
    var str = String(key || 'C').trim();
    var m = /^([A-Ga-g][#b]?)(.*)$/.exec(str);
    var root = m ? m[1] : 'C';
    var rest = (m ? m[2] : '') || '';
    var minor = /^m(?!aj)/.test(rest) || /minor|마이너/i.test(rest);
    return { root: root, pc: pcOf(root), minor: minor, rest: rest };
  }
  function isFlatKey(key) {
    var k = parseKey(key);
    if (k.root.indexOf('b') >= 0) return true;
    if (k.root.indexOf('#') >= 0) return false;
    return !!(k.minor ? FLAT_MINOR : FLAT_MAJOR)[k.pc];
  }
  function noteName(midi, flat) { return (flat ? FLAT : SHARP)[mod(midi, 12)]; }
  function nameToMidi(name) {
    var m = /^([A-Ga-g])([#b]?)(-?\d)$/.exec(String(name || '').trim());
    if (!m) return null;
    var pc = { C: 0, D: 2, E: 4, F: 5, G: 7, A: 9, B: 11 }[m[1].toUpperCase()];
    if (m[2] === '#') pc += 1; if (m[2] === 'b') pc -= 1;
    return pc + 12 * (parseInt(m[3], 10) + 1);
  }
  var KEY_MAJOR = ['C', 'Db', 'D', 'Eb', 'E', 'F', 'Gb', 'G', 'Ab', 'A', 'Bb', 'B'];
  var KEY_MINOR = ['C', 'C#', 'D', 'Eb', 'E', 'F', 'F#', 'G', 'Ab', 'A', 'Bb', 'B'];
  function transposeKeyName(key, semis) {
    var s = Number(semis) || 0;
    var k = parseKey(key);
    var list = k.minor ? KEY_MINOR : KEY_MAJOR;
    var root = list[mod(k.pc + s, 12)];
    if (/minor/i.test(k.rest)) return root + ' Minor';
    if (/major/i.test(k.rest)) return root + ' Major';
    if (/마이너/.test(k.rest)) return root + ' 마이너';
    if (/메이저/.test(k.rest)) return root + ' 메이저';
    return root + (k.minor ? 'm' : '');
  }
  function transposeChordName(name, semis, flat) {
    var s = Number(semis) || 0;
    var str = String(name == null ? '' : name).trim();
    if (!s || !str) return str;
    var list = flat ? FLAT : SHARP;
    var parts = str.split('/');
    var main = /^([A-G][#b]?)(.*)$/.exec(parts[0].trim());
    if (!main) return str;
    var out = list[mod(pcOf(main[1]) + s, 12)] + main[2];
    if (parts[1]) {
      var b = /^([A-G][#b]?)(.*)$/.exec(parts.slice(1).join('/').trim());
      out += '/' + (b ? list[mod(pcOf(b[1]) + s, 12)] + b[2] : parts.slice(1).join('/'));
    }
    return out;
  }

  /* ------------------------------------------------------------ 마디 유틸 */
  function barStarts(bars) { var out = [], b = 0; (bars || [4]).forEach(function (x) { out.push(b); b += x; }); out.push(b); return out; }
  function totalBeats(bars) { return (bars || [4]).reduce(function (a, b) { return a + b; }, 0); }
  function locateBar(bars, beat) {
    var s = barStarts(bars);
    for (var i = bars.length - 1; i >= 0; i--) if (beat >= s[i] - 1e-6) return i;
    return 0;
  }

  /* ------------------------------------------------- 자동 줄/프렛 배치 (탭) */
  function candidatesFor(midi, open, maxFret) {
    var out = [];
    for (var s = 0; s < 6; s++) { var f = midi - open[s]; if (f >= 0 && f <= maxFret) out.push({ s: s, f: f }); }
    return out;
  }
  function autoFretNotes(notes, tuningName, semis) {
    var open = (TUNING[tuningName] || TUNING.standard).open;
    var maxFret = 22;
    var groups = {}, order = [];
    (notes || []).forEach(function (n) {
      var k = Math.round(n.b * 8) / 8;
      if (!groups[k]) { groups[k] = []; order.push(k); }
      groups[k].push(n);
    });
    order.sort(function (a, b) { return a - b; });
    var prevFret = 7, out = [];
    order.forEach(function (k) {
      var group = groups[k].slice().sort(function (a, b) { return a.n - b.n; });
      var pitches = group.map(function (n) {
        var p = n.n + (semis || 0);
        while (p - open[0] < 0) p += 12;
        while (p - open[5] > maxFret) p -= 12;
        return p;
      });
      var cands = pitches.map(function (p) { return candidatesFor(p, open, maxFret); });
      if (cands.some(function (c) { return !c.length; })) cands = cands.map(function (c, i) { return c.length ? c : [{ s: 0, f: Math.max(0, pitches[i] - open[0]) }]; });
      var best = null;
      (function walk(i, lastS, acc) {
        if (i === pitches.length) {
          var frets = acc.map(function (a) { return a.f; });
          var span = Math.max.apply(null, frets) - Math.min.apply(null, frets);
          var avg = frets.reduce(function (a, b) { return a + b; }, 0) / frets.length;
          var cost = span * 1.35 + Math.abs(avg - prevFret) * 0.45 + avg * 0.03 + (frets.some(function (f) { return f > 17; }) ? 2.5 : 0);
          if (!best || cost < best.cost) best = { cost: cost, notes: acc.slice() };
          return;
        }
        var list = cands[i].slice().sort(function (a, b) { return a.f - b.f; });
        for (var j = 0; j < list.length; j++) {
          if (list[j].s <= lastS) continue;
          acc.push(list[j]); walk(i + 1, list[j].s, acc); acc.pop();
        }
      })(0, -1, []);
      if (!best) best = { notes: cands.map(function (c) { return c[0]; }) };
      group.forEach(function (note, i) {
        out.push({ b: note.b, d: note.d, n: pitches[i], v: note.v, s: best.notes[i].s, f: best.notes[i].f });
      });
      prevFret = best.notes.reduce(function (a, p) { return a + p.f; }, 0) / best.notes.length;
    });
    out.sort(function (a, b) { return a.b - b.b || a.n - b.n; });
    return out;
  }

  /* ------------------------------------------------------- 코드 보이싱 */
  var OPEN_SHAPES = {
    'C': [-1, 3, 2, 0, 1, 0], 'Cmaj7': [-1, 3, 2, 0, 0, 0], 'C7': [-1, 3, 2, 3, 1, 0],
    'Cadd9': [-1, 3, 2, 0, 3, 3], 'C5': [-1, 3, 5, 5, -1, -1], 'Cm': [-1, 3, 5, 5, 4, 3],
    'D': [-1, -1, 0, 2, 3, 2], 'Dm': [-1, -1, 0, 2, 3, 1], 'D7': [-1, -1, 0, 2, 1, 2],
    'Dm7': [-1, -1, 0, 2, 1, 1], 'D5': [-1, -1, 0, 2, 3, -1], 'D/F#': [2, -1, 0, 2, 3, 2],
    'Dmaj7': [-1, -1, 0, 2, 2, 2], 'Dadd9': [-1, -1, 0, 2, 3, 0],
    'E': [0, 2, 2, 1, 0, 0], 'Em': [0, 2, 2, 0, 0, 0], 'E7': [0, 2, 0, 1, 0, 0],
    'Em7': [0, 2, 0, 0, 0, 0], 'E5': [0, 2, 2, -1, -1, -1], 'E7#9': [0, 7, 6, 7, 8, -1],
    'Emaj7': [0, 2, 1, 1, 0, 0], 'Esus4': [0, 2, 2, 2, 0, 0],
    'F': [1, 3, 3, 2, 1, 1], 'Fmaj7': [-1, -1, 3, 2, 1, 0], 'F5': [1, 3, 3, -1, -1, -1],
    'Fm': [1, 3, 3, 1, 1, 1], 'F7': [1, 3, 1, 2, 1, 1], 'F#m': [2, 4, 4, 2, 2, 2],
    'F#': [2, 4, 4, 3, 2, 2], 'F#5': [2, 4, 4, -1, -1, -1], 'F#m7': [2, 4, 2, 2, 2, 2],
    'G': [3, 2, 0, 0, 0, 3], 'G5': [3, 5, 5, -1, -1, -1], 'G7': [3, 2, 0, 0, 0, 1],
    'Gm': [3, 5, 5, 3, 3, 3], 'Gmaj7': [3, 2, 0, 0, 0, 2], 'G/B': [-1, 2, 0, 0, 0, 3],
    'G/Bb': [-1, 1, 0, 0, 0, 3], 'G#5': [4, 6, 6, -1, -1, -1], 'G#aug': [4, 3, 2, 1, 1, -1],
    'Ab': [4, 6, 6, 5, 4, 4], 'Ab5': [4, 6, 6, -1, -1, -1], 'Am': [-1, 0, 2, 2, 1, 0],
    'Am7': [-1, 0, 2, 0, 1, 0], 'A': [-1, 0, 2, 2, 2, 0], 'A7': [-1, 0, 2, 0, 2, 0],
    'A5': [-1, 0, 2, 2, -1, -1], 'Amaj7': [-1, 0, 2, 1, 2, 0], 'Am7b5': [-1, 0, 1, 0, 1, -1],
    'Bb': [-1, 1, 3, 3, 3, 1], 'Bb5': [-1, 1, 3, 3, -1, -1], 'B': [-1, 2, 4, 4, 4, 2],
    'Bm': [-1, 2, 4, 4, 3, 2], 'B7': [-1, 2, 1, 2, 0, 2], 'B5': [-1, 2, 4, 4, -1, -1],
    'Bm7': [-1, 2, 4, 2, 3, 2], 'Bm7b5': [-1, 2, 3, 2, 3, -1], 'Bb7': [-1, 1, 3, 1, 3, 1],
    'Cm7': [-1, 3, 5, 3, 4, 3], 'C#m': [-1, 4, 6, 6, 5, 4], 'C#5': [-1, 4, 6, 6, -1, -1],
    'Db5': [-1, 4, 6, 6, -1, -1], 'Eb5': [-1, 6, 8, 8, -1, -1], 'Eb': [-1, 6, 8, 8, 8, 6],
    'Dm6': [-1, -1, 0, 2, 0, 1], 'A7sus': [-1, 0, 2, 0, 3, 0], 'Asus4': [-1, 0, 2, 2, 3, 0],
    'Dsus4': [-1, -1, 0, 2, 3, 3], 'Gsus4': [3, 3, 0, 0, 1, 3], 'E7sus4': [0, 2, 0, 2, 0, 0]
  };
  var VOICING = {
    maj7: { strings: [4, 3, 2, 1], base: [3, 5, 4, 5], tones: [0, 7, 11, 4] },
    m7: { strings: [4, 3, 2, 1], base: [3, 5, 3, 4], tones: [0, 7, 10, 3] },
    '7': { strings: [4, 3, 2, 1], base: [3, 5, 3, 5], tones: [0, 7, 10, 4] },
    '7alt': { strings: [4, 3, 2, 1], base: [3, 6, 3, 5], tones: [0, 8, 10, 4] },
    m7b5: { strings: [4, 3, 2, 1], base: [3, 4, 3, 4], tones: [0, 6, 10, 3] },
    dim7: { strings: [4, 3, 2, 1], base: [3, 4, 2, 4], tones: [0, 6, 9, 3] }
  };
  function chordQuality(sym) {
    var m = /^([A-G][#b]?)(.*)$/.exec(String(sym || '').trim());
    return { root: m ? m[1] : 'C', rest: (m ? m[2] : '').replace(/\(.*?\)/g, '').split('/')[0] };
  }
  function jazzFamily(sym) {
    var r = chordQuality(sym).rest;
    if (/^(m7b5|m9b5|dim|o7|m7b9)/.test(r)) return /^dim|^o/.test(r) ? 'dim7' : 'm7b5';
    if (/^(7|9|11|13)/.test(r)) return /alt|#9|b9|#5|b13|b5/.test(r) ? '7alt' : '7';
    if (/^(m(?!aj)|m6|m9|m11|m13|min)/.test(r)) return 'm7';
    return 'maj7';
  }
  function barreShape(sym) {
    var q = chordQuality(sym);
    var rootPc = pcOf(q.root);
    var r = q.rest;
    var minor = /^(m(?!aj)|min)/.test(r);
    var sev = /7/.test(r), maj7 = /maj7|M7/.test(r), pow = /^5$/.test(r);
    var eBase = mod(rootPc - 4, 12); if (eBase === 0) eBase = 12;
    if (eBase + 3 > 12) eBase -= 12;            // 12프렛 위로 가지 않게
    var f;
    if (pow) f = [eBase, eBase + 2, eBase + 2, -1, -1, -1];
    else if (minor) f = [eBase, eBase + 2, eBase + 2, eBase, eBase, eBase];
    else if (maj7) f = [eBase, eBase + 2, eBase + 1, eBase + 1, eBase, eBase];
    else if (sev) f = [eBase, eBase + 2, eBase, eBase + 1, eBase, eBase];
    else f = [eBase, eBase + 2, eBase + 2, eBase + 1, eBase, eBase];
    return f;
  }
  /** 코드 심볼 → 지판 운지 { frets:[6..1], baseFret } */
  function chordShape(sym, opts) {
    opts = opts || {};
    var name = String(sym || '').trim();
    var flat = opts.flat;
    var jazz = !!opts.jazz;
    if (jazz) {
      var fam = jazzFamily(name);
      var v = VOICING[fam] || VOICING.maj7;
      var rootPc = pcOf(chordQuality(name).root);
      var frets = [-1, -1, -1, -1, -1, -1];
      var shift = rootPc;
      var maxF = Math.max.apply(null, v.base) + shift;
      if (maxF > 15) shift -= 12;
      v.strings.forEach(function (strNum, i) {
        var fret = v.base[i] + shift;
        if (fret < 0) fret += 12;
        frets[6 - strNum] = fret;      // strings: 5=5번줄 → index 1
      });
      // v.strings 는 5번줄부터 2번줄까지만 채움 (index 1..4)
      return { frets: frets, baseFret: Math.max(1, Math.min.apply(null, frets.filter(function (x) { return x > 0; }))), label: 'Drop 2' };
    }
    var key = name;
    if (OPEN_SHAPES[key]) return { frets: OPEN_SHAPES[key].slice(), baseFret: 1, label: 'Open' };
    // 6#5 같은 변형: 베이스 이름으로 대체
    var baseSym = chordQuality(name).root + (chordQuality(name).rest.match(/^(m(?!aj)|maj7|m7|7|5|sus4|6|dim|aug)/) || [''])[0];
    if (OPEN_SHAPES[baseSym]) return { frets: OPEN_SHAPES[baseSym].slice(), baseFret: 1, label: 'Open' };
    var f = barreShape(name);
    var played = f.filter(function (x) { return x > 0; });
    return { frets: f, baseFret: played.length ? Math.min.apply(null, played) : 1, label: 'Barre' };
  }
  /** 운지 → 실제 울리는 미디 음 배열 (물리 프렛; 튜닝 반영) */
  function shapeNotes(shape, tuningName) {
    var open = (TUNING[tuningName] || TUNING.standard).open;
    var out = [];
    shape.frets.forEach(function (fr, i) {
      if (fr >= 0) out.push({ midi: open[i] + fr, s: i, f: fr });
    });
    return out;
  }

  /* ----------------------------------------------------------- .mid 디코더 */
  function decodeMidi(input) {
    var bytes = input instanceof Uint8Array ? input : new Uint8Array(input);
    if (bytes.length < 14 || String.fromCharCode(bytes[0], bytes[1], bytes[2], bytes[3]) !== 'MThd') {
      var head = ''; for (var hi = 0; hi < Math.min(4, bytes.length); hi++) head += String.fromCharCode(bytes[hi]);
      if (head.indexOf('RIFF') === 0) throw new Error('이 파일은 .mid 가 아니라 오디오(WAV)예요');
      throw new Error('.mid 파일이 아니에요 (MThd 헤더 없음)');
    }
    function r16(p) { return (bytes[p] << 8) | bytes[p + 1]; }
    function r32(p) { return ((bytes[p] << 24) >>> 0) + (bytes[p + 1] << 16) + (bytes[p + 2] << 8) + bytes[p + 3]; }
    function vlq(p) { var v = 0, b, g = 0; do { b = bytes[p++]; v = (v << 7) | (b & 0x7f); if (++g > 4) throw new Error('MIDI VLQ 오류'); } while (b & 0x80); return [v, p]; }
    function txt(data) {
      var o = '';
      for (var i = 0; i < data.length; i++) o += String.fromCharCode(data[i]);
      var out = '';
      try { out = new TextDecoder('utf-8').decode(new Uint8Array(data)); } catch (e) { out = o; }
      return out.replace(/[\u0000-\u001f]+/g, ' ').trim();
    }
    var hl = r32(4), fmt = r16(8), ntr = r16(10), div = r16(12);
    var ppq = div || 480;
    if (div & 0x8000) ppq = 480;
    var pos = 8 + hl, rawTracks = [], guard = 0;
    while (pos + 8 <= bytes.length && guard++ < 512) {
      var id = String.fromCharCode(bytes[pos], bytes[pos + 1], bytes[pos + 2], bytes[pos + 3]);
      var len = r32(pos + 4); var start = pos + 8, end = Math.min(bytes.length, start + len);
      if (id === 'MTrk') rawTracks.push({ start: start, end: end, index: rawTracks.length });
      pos = start + len;
    }
    if (!rawTracks.length) throw new Error('MIDI 안에 트랙(MTrk)이 없어요');
    var tempoMap = [{ beat: 0, bpm: 120 }], sigMap = [{ beat: 0, num: 4, den: 4 }], title = '', tracks = [], markers = [];
    rawTracks.forEach(function (tr) {
      var p = tr.start, tick = 0, running = 0, name = '', programs = {}, active = {}, notes = [], endTick = 0;
      while (p < tr.end) {
        var pr = vlq(p); tick += pr[0]; p = pr[1];
        if (p >= tr.end) break;
        var st = bytes[p];
        if (st & 0x80) { p++; if (st < 0xf0) running = st; } else { st = running; if (!st) throw new Error('MIDI 러닝 스테이터스 오류'); }
        if (st === 0xff) {
          var ty = bytes[p++]; var lp = vlq(p); var l = lp[0]; p = lp[1];
          var data = bytes.slice(p, p + l); p += l;
          if (ty === 0x03) { if (!name) name = txt(data); }
          else if (ty === 0x51 && l >= 3) { var us = (data[0] << 16) | (data[1] << 8) | data[2]; if (us > 0) tempoMap.push({ beat: tick / ppq, bpm: 60000000 / us }); }
          else if (ty === 0x58 && l >= 2) sigMap.push({ beat: tick / ppq, num: data[0] || 4, den: Math.pow(2, data[1] || 2) });
          else if ((ty === 0x01) && !title) title = txt(data);
          else if (ty === 0x06 || ty === 0x07) { var mk = txt(data); if (mk) markers.push({ beat: tick / ppq, text: mk }); }
          else if (ty === 0x2f) { endTick = Math.max(endTick, tick); break; }
        } else if (st === 0xf0 || st === 0xf7) { var sp = vlq(p); p = sp[1] + sp[0]; }
        else {
          var cmd = st & 0xf0, ch = st & 0x0f;
          if (cmd === 0xc0) { programs[ch] = bytes[p++]; }
          else if (cmd === 0xd0) { p++; }
          else {
            var d1 = bytes[p++], d2 = bytes[p++];
            if (d1 === undefined) break; if (d2 === undefined) d2 = 0;
            if (cmd === 0x90 && d2 > 0) { var k = ch + ':' + d1; (active[k] = active[k] || []).push({ tick: tick, vel: d2 }); }
            else if (cmd === 0x80 || (cmd === 0x90 && d2 === 0)) {
              var key = ch + ':' + d1, q = active[key];
              if (q && q.length) { var s0 = q.shift(); notes.push({ b: s0.tick / ppq, d: Math.max(1 / 64, (tick - s0.tick) / ppq), n: d1, v: s0.vel, ch: ch }); }
            }
          }
        }
        endTick = Math.max(endTick, tick);
      }
      Object.keys(active).forEach(function (key) {
        var pp = key.split(':'), chn = +pp[0], pitch = +pp[1];
        (active[key] || []).forEach(function (s0) { notes.push({ b: s0.tick / ppq, d: Math.max(1 / 8, (endTick - s0.tick) / ppq), n: pitch, v: s0.vel, ch: chn }); });
      });
      if (!notes.length) return;
      var byCh = {}, order = [];
      notes.forEach(function (n) { if (!byCh[n.ch]) { byCh[n.ch] = []; order.push(n.ch); } byCh[n.ch].push(n); });
      order.forEach(function (ch) {
        var ns = byCh[ch].sort(function (a, b) { return a.b - b.b || a.n - b.n; });
        var isDrum = ch === 9;
        var prog = programs[ch] !== undefined ? programs[ch] : 0;
        tracks.push({ name: (name || (isDrum ? 'Drums' : 'Track ' + (ch + 1))), ch: ch, program: prog, isDrum: isDrum, notes: ns });
      });
    });
    tempoMap.sort(function (a, b) { return a.beat - b.beat; });
    sigMap.sort(function (a, b) { return a.beat - b.beat; });
    var maxBeat = 0;
    tracks.forEach(function (t) { t.notes.forEach(function (n) { maxBeat = Math.max(maxBeat, n.b + n.d); }); });
    return { ppq: ppq, tempo: Math.round(tempoMap.length ? tempoMap[tempoMap.length - 1].bpm : 120),
      tempoMap: tempoMap, sigMap: sigMap, tracks: tracks, markers: markers, title: title, maxBeat: maxBeat };
  }

  /* --------------------------------------------------- 간단 코드 감지 (.mid) */
  var DETECT_Q = [
    { name: '', iv: [0, 4, 7], pri: 5 }, { name: 'm', iv: [0, 3, 7], pri: 5 }, { name: '7', iv: [0, 4, 7, 10], pri: 7 },
    { name: 'm7', iv: [0, 3, 7, 10], pri: 7 }, { name: 'maj7', iv: [0, 4, 7, 11], pri: 7 },
    { name: 'm7b5', iv: [0, 3, 6, 10], pri: 6 }, { name: 'dim', iv: [0, 3, 6], pri: 4 }, { name: 'sus4', iv: [0, 5, 7], pri: 3 },
    { name: '6', iv: [0, 4, 7, 9], pri: 3 }, { name: 'm9', iv: [0, 3, 7, 10, 2], pri: 4 }, { name: '9', iv: [0, 4, 7, 10, 2], pri: 4 }
  ];
  function detectChord(notes, from, to) {
    var w = new Array(12).fill(0), bassPc = -1, bassNote = 999, total = 0;
    notes.forEach(function (n) {
      if (n.b >= to - 1e-6) return;
      var end = n.b + Math.max(0.05, n.d || 0.25);
      if (end <= from + 1e-6) return;
      var ov = Math.min(end, to) - Math.max(n.b, from);
      if (ov <= 0) return;
      w[mod(n.n, 12)] += ov; total += ov;
      if (n.b <= from + 1e-6 && n.n < bassNote) { bassNote = n.n; bassPc = mod(n.n, 12); }
    });
    if (total <= 0) return null;
    var best = null;
    for (var root = 0; root < 12; root++) {
      if (!w[root] && bassPc !== root) continue;
      for (var qi = 0; qi < DETECT_Q.length; qi++) {
        var q = DETECT_Q[qi], inC = 0, outC = 0;
        for (var pc = 0; pc < 12; pc++) { if (q.iv.indexOf(mod(pc - root, 12)) >= 0) inC += w[pc]; else outC += w[pc]; }
        var s = (inC / total) * 10 - (outC / total) * 4 + (w[root] / total) * 3 - Math.max(0, q.iv.length - 3) * 0.45;
        if (bassPc === root) s += 1.6; else if (bassPc >= 0 && q.iv.indexOf(mod(bassPc - root, 12)) >= 0) s += 0.3; else if (bassPc >= 0) s -= 0.9;
        s += q.pri * 0.01;
        if (!best || s > best.s) best = { s: s, root: root, q: q.name };
      }
    }
    if (!best) return null;
    return { root: best.root, quality: best.q, name: (FLAT[best.root] || SHARP[best.root]) + best.q };
  }

  root.GSTheory = {
    SHARP: SHARP, FLAT: FLAT, TUNING: TUNING,
    mod: mod, pcOf: pcOf, parseKey: parseKey, isFlatKey: isFlatKey, noteName: noteName, nameToMidi: nameToMidi,
    transposeKeyName: transposeKeyName, transposeChordName: transposeChordName,
    barStarts: barStarts, totalBeats: totalBeats, locateBar: locateBar,
    autoFretNotes: autoFretNotes, chordShape: chordShape, shapeNotes: shapeNotes,
    chordQuality: chordQuality, jazzFamily: jazzFamily,
    decodeMidi: decodeMidi, detectChord: detectChord
  };
})(typeof window !== 'undefined' ? window : this);
