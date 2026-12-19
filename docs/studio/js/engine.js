/*!
 * GUITAR STUDIO — engine.js
 * Web Audio 사운드 엔진 + 멀티트랙 스케줄러(템포·구간 반복·카운트인·가이드 음·메트로놈)
 *  · AudioContext 가 없는 화면에서는 조용히 아무것도 하지 않습니다.
 *  · 기타/피아노/베이스/드럼/스트링 등은 instruments.js 의 내장 신스를 사용합니다.
 */
(function (root) {
  'use strict';
  var T = root.GSTheory;
  function Ins() { return root.RGM && root.RGM.Instruments; }
  function acClass() { return (typeof window !== 'undefined') && (window.AudioContext || window.webkitAudioContext); }

  function supported() { return !!acClass(); }
  function ensure() {
    if (!supported()) return null;
    var I = Ins();
    if (!I) return null;
    try { return I.ensure(); } catch (e) { return null; }
  }
  function playNote(p) {
    var I = Ins();
    if (!I) return;
    try { I.play(p); } catch (e) { /* noop */ }
  }
  function familyFor(track) {
    if (track.isDrum || track.family === 'drums' || track.role === 'drums') return 'drums';
    var f = track.family || track.instrument || 'piano';
    if (f === 'guitar') return 'guitar';
    if (f === 'bass') return 'bass';
    if (f === 'piano' || f === 'ep') return 'piano';
    if (f === 'organ') return 'organ';
    if (f === 'strings' || f === 'ensemble') return 'strings';
    if (f === 'brass' || f === 'reed') return 'brass';
    if (f === 'chromatic' || f === 'percussive') return 'chromatic';
    if (f === 'synth' || f === 'fx' || f === 'ethnic') return 'synth';
    return 'piano';
  }

  /* ============================================================== Player */
  var LOOKAHEAD = 0.16;
  var TICK = 28;

  var P = {
    ctx: null, song: null, sectionIndex: 0, section: null,
    regionStart: 0, regionEnd: 0, songEnd: 0,
    bpm: 120, bpmOrig: 120,
    playing: false,
    anchorBeat: 0, anchorTime: 0,
    cycleEndTime: 0,
    loop: true, countIn: false, guideSound: true, backing: true, metronome: false,
    userTranspose: 0, tuningShift: 0,
    tracks: [], guide: [], guideRaw: null, clickNext: null, clickPtr: 0,
    timer: null, pausedBeat: 0,
    onState: null, onTick: null,
    _countInFrom: 0
  };

  function lowerBound(arr, beat) {
    var lo = 0, hi = arr.length;
    while (lo < hi) { var mid = (lo + hi) >> 1; if (arr[mid].b < beat - 1e-6) lo = mid + 1; else hi = mid; }
    return lo;
  }

  function TrackGain(track) {
    var ctx = P.ctx, I = Ins();
    if (!ctx || !I || !I.audio.master) return null;
    var g = ctx.createGain();
    g.gain.value = (P.backing && !track.isGuideOnly) ? (track.volume || 0.8) : 0;
    g.connect(I.audio.master);
    return g;
  }
  function GuideGain() {
    if (P._gg && P._gg.context === P.ctx) return P._gg;
    var ctx = P.ctx, I = Ins();
    if (!ctx || !I || !I.audio.master) return null;
    var g = ctx.createGain();
    g.gain.value = P.guideSound ? 0.95 : 0;
    g.connect(I.audio.master);
    P._gg = g;
    return g;
  }

  /** 곡 · 섹션 · 조바꿈 정보로 재생 세션을 준비한다 */
  function load(song, opts) {
    opts = opts || {};
    P.ctx = ensure() || P.ctx;
    P.song = song;
    P.sectionIndex = opts.sectionIndex || 0;
    P.section = song.sections[P.sectionIndex] || song.sections[0];
    P.bpmOrig = song.tempo || 120;
    P.bpm = opts.bpm || P.bpmOrig;
    P.guideRaw = null;
    P.userTranspose = opts.userTranspose || 0;
    P.tuningShift = opts.tuningShift || 0;
    P.loop = opts.loop !== false;
    P.countIn = !!opts.countIn;
    P.guideSound = opts.guideSound !== false;
    P.backing = opts.backing !== false;
    P.metronome = !!opts.metronome;
    var bars = song.bars || [4];
    P.songEnd = T.totalBeats(bars);
    setRegion(P.sectionIndex, { keepPlaying: false });
    rebuildTracks();
  }

  function setRegion(sectionIndex, opts) {
    if (!P.song) return;
    P.sectionIndex = sectionIndex;
    P.section = P.song.sections[sectionIndex] || P.song.sections[0];
    var s = P.section;
    var ps = (s.playStart != null) ? s.playStart : s.startBeat;
    P.regionStart = Math.max(0, Math.min(ps, P.songEnd - 0.5));
    P.regionEnd = Math.max(P.regionStart + 0.5, Math.min(s.endBeat, P.songEnd));
    P.pausedBeat = P.regionStart;
    if (P.playing && !(opts && opts.keepPlaying)) {
      seek(P.regionStart);
    } else if (!P.playing) {
      resetPointers(P.regionStart);
    }
  }

  function rebuildTracks() {
    var song = P.song; if (!song) return;
    P.tracks = [];
    var tracks = song.tracks || [];
    var guideId = song.guide && song.guide.trackId;
    var useChart = !song.hasMidi || !tracks.length;
    if (!useChart) {
      tracks.forEach(function (t) {
        var isGuide = (t.id === guideId);
        if (t.isDrum && false) return;
        var arr = [];
        var lv = t.isDrum ? 0.78 : (t.role === 'bass' ? 0.82 : 0.66);
        (t.notes || []).forEach(function (row) {
          var b = row[0], d = row[1], n = row[2], v = row[3];
          arr.push({ b: b, d: d, n: t.isDrum ? n : n + P.userTranspose + P.tuningShift, v: v });
        });
        arr.sort(function (a, b) { return a.b - b.b; });
        var ft = { id: t.id, name: t.name, family: familyFor(t), program: t.program || 0, isDrum: !!t.isDrum, volume: (t.volume || 0.8) * lv, notes: arr, ptr: 0, isGuideOnly: isGuide };
        ft.gain = TrackGain(ft);
        P.tracks.push(ft);
      });
    } else {
      var chart = buildChartTracks(song);
      chart.forEach(function (t) {
        var ft = { id: t.id, name: t.name, family: t.family, program: t.program, isDrum: t.isDrum, volume: t.volume, notes: t.notes, ptr: 0 };
        ft.gain = TrackGain(ft);
        P.tracks.push(ft);
      });
    }
    rebuildGuide();
    resetPointers(P.playing ? currentBeatRaw() : P.pausedBeat);
  }

  function rebuildGuide() {
    var song = P.song;
    var g = P.guideRaw || (song && song.guide && song.guide.notes ? song.guide.notes : []);
    var add = P.guideRaw ? P.tuningShift : (P.userTranspose + P.tuningShift);
    P.guide = g.map(function (row) {
      return { b: row[0], d: row[1], n: row[2] + add, v: row[3], s: row[4], f: row[5] };
    }).sort(function (a, b) { return a.b - b.b; });
  }
  /** 현재 섹션의 가이드 노트(이미 조바꿈된 절대 박 배열)를 재생용으로 지정 */
  function setGuideRows(rows) {
    P.guideRaw = rows && rows.length ? rows : null;
    rebuildGuide();
    resetPointers(P.playing ? currentBeatRaw() : P.pausedBeat);
  }

  /** 코드 차트 기반 반주(원곡 MIDI가 없는 곡용) */
  function buildChartTracks(song) {
    var guitar = [], bass = [], drums = [];
    var bars = song.bars || [4];
    var flat = T.isFlatKey(song.key || 'C');
    var sections = song.sections || [];
    sections.forEach(function (sec) {
      var len = Math.max(1, Math.round(sec.endBeat - sec.startBeat));
      (sec.chords || []).forEach(function (c) {
        var absB = sec.startBeat + c.b, d = c.d || 1;
        var sym = T.transposeChordName(c.name, P.userTranspose, flat);
        var shape = T.chordShape(sym, { jazz: true });
        var notes = T.shapeNotes(shape, 'standard');
        var hits = [{ b: absB, v: 82 }];
        if (d >= 2) hits.push({ b: absB + d / 2, v: 68 });
        if (d >= 4) hits.push({ b: absB + 1.5, v: 60 });
        hits.forEach(function (h) {
          notes.forEach(function (n, i) {
            guitar.push({ b: h.b + i * 0.018, d: Math.min(1.6, d * 0.45), n: n.midi, v: h.v - i * 3 });
          });
        });
        // 베이스: 루트 + 5도
        var q = T.chordQuality(c.name);
        var rootPc = T.pcOf(q.root), root = 28 + T.mod(rootPc - 4, 12);
        bass.push({ b: absB, d: Math.min(d, 1.8), n: root, v: 98 });
        if (d >= 2) bass.push({ b: absB + d / 2, d: Math.min(d / 2, 1.2), n: root + 7, v: 82 });
        if (d >= 4) bass.push({ b: absB + d - 0.5, d: 0.5, n: root + (d >= 4 && Math.round(d) % 8 === 0 ? 12 : 7), v: 74 });
      });
      // 드럼: 재즈 라이드 + 스네어/킥
      var beat = sec.startBeat;
      var idx = 0;
      while (beat < sec.endBeat - 1e-6) {
        drums.push({ b: beat, d: 0.3, n: 51, v: 72 });
        drums.push({ b: beat + 0.667, d: 0.25, n: 51, v: 50 });
        if (idx % 4 === 1 || idx % 4 === 3) drums.push({ b: beat, d: 0.25, n: 38, v: 58 });
        if (idx % 4 === 0) drums.push({ b: beat, d: 0.25, n: 36, v: 68 });
        if (idx % 4 === 2) drums.push({ b: beat, d: 0.25, n: 42, v: 46 });
        beat += 1; idx++;
      }
    });
    function sortN(a) { return a.sort(function (x, y) { return x.b - y.b; }); }
    return [
      { id: 'chart-guitar', name: '코드 반주 (기타)', family: 'guitar', program: 26, isDrum: false, volume: 0.62, notes: sortN(guitar) },
      { id: 'chart-bass', name: '베이스', family: 'bass', program: 32, isDrum: false, volume: 0.8, notes: sortN(bass) },
      { id: 'chart-drums', name: '드럼', family: 'drums', program: 0, isDrum: true, volume: 0.62, notes: sortN(drums) }
    ];
  }

  function resetPointers(fromBeat) {
    var start = Math.max(P.regionStart, fromBeat - 0.02);
    P.tracks.forEach(function (t) { t.ptr = lowerBound(t.notes, start); });
    P.guidePtr = lowerBound(P.guide, start);
    P.clickPtr = Math.ceil((P.regionStart - 1e-6));
    P._clickArc = null;
  }

  function currentBeatRaw() {
    if (!P.playing || !P.ctx) return P.pausedBeat;
    return P.anchorBeat + (P.ctx.currentTime - P.anchorTime) * P.bpm / 60;
  }
  /** 현재 재생 박(루프·카운트인 반영). 재생 중이 아니면 멈춘 위치 */
  function currentBeat() {
    if (!P.playing) return P.pausedBeat;
    var b = currentBeatRaw();
    if (P.loop && P.regionEnd > P.regionStart && b >= P.regionEnd) {
      var len = P.regionEnd - P.regionStart;
      b = P.regionStart + T.mod(b - P.regionStart, len);
    }
    return b;
  }
  function isCountIn() {
    return P.playing && P._countInFrom > 0 && currentBeatRaw() < P.regionStart - 1e-6;
  }
  function countInLeft() {
    return Math.max(0, Math.ceil(P.regionStart - currentBeatRaw() - 1e-6));
  }

  function startBeatOf(opts) {
    opts = opts || {};
    var from = opts.from != null ? opts.from : null;
    if (from == null) {
      // 멈춰 있던 위치가 구간 안이면 거기서, 아니면 구간 처음
      from = P.pausedBeat;
      if (from < P.regionStart - 1e-3 || from >= P.regionEnd - 0.05) from = P.regionStart;
    }
    return from;
  }
  function start(opts) {
    opts = opts || {};
    var ctx = ensure();
    if (!ctx || !P.song) return false;
    P.ctx = ctx;
    var from = startBeatOf(opts);
    var now = ctx.currentTime + 0.08;
    P.playing = true;
    var ci = (P.countIn && !opts.noCountIn) ? barLenAt(from) : 0;
    P._countInFrom = ci;
    P.anchorBeat = from - ci;
    P.anchorTime = now;
    resetPointers(from);
    // regionEnd 시각(카운트인 포함)
    P.cycleEndTime = P.anchorTime + (P.regionEnd - P.anchorBeat) * 60 / P.bpm;
    // 카운트인 클릭은 별도로 예약
    if (ci > 0) {
      for (var i = 0; i < ci; i++) {
        var b = from - ci + i;
        clickAt(P.anchorTime + (b - P.anchorBeat) * 60 / P.bpm, i === 0 ? 1 : 0);
      }
    }
    P.clickPtr = Math.ceil(from - 1e-6);
    P._clickArc = null;
    if (P.timer) clearInterval(P.timer);
    P.timer = setInterval(tick, TICK);
    tick();
    fireState();
    return true;
  }
  function barLenAt(beat) {
    var bars = P.song.bars || [4];
    var i = T.locateBar(bars, Math.max(0, Math.min(beat, P.songEnd - 0.001)));
    return Math.round(bars[i] || 4);
  }
  function pause() {
    if (!P.playing) return;
    P.pausedBeat = currentBeat();
    stop(true);
  }
  function stop(keepPos) {
    if (P.timer) { clearInterval(P.timer); P.timer = null; }
    if (!keepPos) P.pausedBeat = P.regionStart;
    P.playing = false;
    P._countInFrom = 0;
    fireState();
  }
  function seek(beat) {
    beat = Math.max(P.regionStart, Math.min(P.regionEnd - 0.01, beat));
    P.pausedBeat = beat;
    if (!P.playing) { resetPointers(beat); return; }
    var ctx = P.ctx; if (!ctx) return;
    P.anchorBeat = beat;
    P.anchorTime = ctx.currentTime + 0.03;
    P.cycleEndTime = P.anchorTime + (P.regionEnd - beat) * 60 / P.bpm;
    resetPointers(beat);
  }
  function setBpm(bpm) {
    bpm = Math.max(30, Math.min(300, Math.round(Number(bpm) || 100)));
    if (P.playing && P.ctx) {
      var now = P.ctx.currentTime;
      var raw = currentBeatRaw();
      P.anchorBeat = raw; P.anchorTime = now + 0.02;
      P.bpm = bpm;
      P.cycleEndTime = P.anchorTime + (P.regionEnd - P.anchorBeat) * 60 / bpm;
    } else {
      P.bpm = bpm;
    }
    fireState();
  }
  function setTranspose(userT, tuningShift) {
    P.userTranspose = userT || 0;
    if (tuningShift != null) P.tuningShift = tuningShift;
    rebuildTracks();
  }
  function setToggle(name, val) {
    P[name] = !!val;
    if (name === 'backing') {
      P.tracks.forEach(function (t) {
        if (t.gain) {
          try { t.gain.gain.setTargetAtTime(P.backing ? (t.volume || 0.8) : 0, P.ctx.currentTime, 0.02); } catch (e) { t.gain.gain.value = P.backing ? (t.volume || 0.8) : 0; }
        }
      });
    }
    if (name === 'guideSound') {
      var g = GuideGain();
      if (g) { try { g.gain.setTargetAtTime(P.guideSound ? 0.95 : 0, P.ctx.currentTime, 0.02); } catch (e) { g.gain.value = P.guideSound ? 0.95 : 0; } }
    }
    fireState();
  }

  function clickAt(time, accent) {
    var ctx = P.ctx; if (!ctx) return;
    var I = Ins();
    var dest = I && I.audio.master ? I.audio.master : ctx.destination;
    try {
      var o = ctx.createOscillator(), g = ctx.createGain();
      o.type = 'square';
      o.frequency.value = accent ? 1560 : 1040;
      g.gain.setValueAtTime(0.0001, time);
      g.gain.linearRampToValueAtTime(accent ? 0.22 : 0.14, time + 0.002);
      g.gain.exponentialRampToValueAtTime(0.0001, time + 0.06);
      o.connect(g); g.connect(dest);
      o.start(time); o.stop(time + 0.08);
    } catch (e) { /* noop */ }
  }

  function scheduleSound(event, t, gainNode, family, program) {
    if (!P.ctx) return;
    var I = Ins(); if (!I) return;
    var vel = event.v == null ? 88 : event.v;
    var dur = Math.max(0.06, event.d || 0.25);
    if (family === 'drums') {
      playNote({ midi: event.n, when: t, dur: 0.25, vel: vel, dest: gainNode || I.audio.master, family: 'drums', isDrum: true, program: 0 });
    } else {
      playNote({ midi: event.n, when: t, dur: dur, vel: vel, dest: gainNode || I.audio.master, family: family, program: program || 0 });
    }
  }

  function tick() {
    if (!P.playing || !P.ctx) return;
    var ctx = P.ctx, now = ctx.currentTime, lookEnd = now + LOOKAHEAD;
    var guard = 0;
    while (P.playing && guard++ < 6) {
      var bNow = currentBeatRaw();
      var bEnd = Math.min(P.regionEnd, P.anchorBeat + (lookEnd - P.anchorTime) * P.bpm / 60);
      // 1) 구간 끝 도달 처리
      if (now >= P.cycleEndTime - 0.004) {
        if (P.loop) {
          var over = now - P.cycleEndTime;
          P.anchorTime = P.cycleEndTime;
          P.anchorBeat = P.regionStart;
          P.cycleEndTime = P.anchorTime + (P.regionEnd - P.regionStart) * 60 / P.bpm;
          resetPointers(P.regionStart);
          if (over > 0.5) { P.anchorTime = now; }
          if (P.onLoop) { try { P.onLoop(); } catch (e) { } }
          continue;
        } else {
          stop(false);
          return;
        }
      }
      // 2) 노트·가이드 스케줄
      if (bEnd > bNow) {
        var tOf = function (beat) { return P.anchorTime + (beat - P.anchorBeat) * 60 / P.bpm; };
        var from = Math.max(bNow, P.regionStart);
        // 백킹 트랙
        if (P.backing) {
          P.tracks.forEach(function (tr) {
            if (tr.isGuideOnly) return;
            var arr = tr.notes, ptr = tr.ptr;
            var fam = tr.family, prog = tr.program;
            while (ptr < arr.length && arr[ptr].b < from - 0.03) ptr++;
            while (ptr < arr.length && arr[ptr].b < bEnd - 1e-5) {
              var ev = arr[ptr];
              if (ev.b >= P.regionStart - 1e-4) {
                if (ev.b >= from - 0.03) scheduleSound(ev, tOf(ev.b), tr.gain, fam, prog);
              }
              ptr++;
              if (arr[ptr - 1].b >= bEnd - 1e-5) break;
            }
            tr.ptr = ptr;
          });
        }
        // 가이드 음
        if (P.guideSound && P.guide.length) {
          var gg = GuideGain();
          var gptr = P.guidePtr;
          while (gptr < P.guide.length && P.guide[gptr].b < from - 0.03) gptr++;
          while (gptr < P.guide.length && P.guide[gptr].b < bEnd - 1e-5) {
            var ge = P.guide[gptr];
            if (ge.b >= P.regionStart - 1e-4 && ge.b >= from - 0.03) playNote({ midi: ge.n, when: tOf(ge.b), dur: Math.max(0.18, Math.min(2.2, ge.d || 0.4)), vel: Math.min(118, (ge.v || 88) + 8), dest: gg, family: 'guitar', program: 26 });
            gptr++;
            if (P.guide[gptr - 1].b >= bEnd - 1e-5) break;
          }
          P.guidePtr = gptr;
        }
        // 메트로놈
        if (P.metronome) {
          while (P.clickPtr < bEnd - 1e-5 && P.clickPtr < P.regionEnd - 1e-5) {
            if (P.clickPtr >= from - 0.02) clickAt(tOf(P.clickPtr), P.clickPtr % barLenAt(P.clickPtr) === 0 ? 1 : 0);
            P.clickPtr++;
          }
        } else {
          if (P.clickPtr < from) P.clickPtr = Math.ceil(from);
        }
      }
      break;
    }
    if (P.onTick) { try { P.onTick(currentBeat()); } catch (e) { } }
  }

  function fireState() {
    if (P.onState) { try { P.onState(); } catch (e) { } }
  }

  /* ============================================================== tuner / chord */
  function playChord(symbol, opts) {
    opts = opts || {};
    var ctx = ensure(); if (!ctx) return false;
    var shape = T.chordShape(symbol, opts);
    var notes = T.shapeNotes(shape, opts.tuning || 'standard');
    var shift = opts.tuningShift || 0;
    var I = Ins();
    if (!I || !I.audio.master) return false;
    var t0 = ctx.currentTime + 0.04;
    notes.forEach(function (n, i) {
      playNote({ midi: n.midi + shift, when: t0 + i * 0.035, dur: 2.2, vel: 88 - i * 3, family: 'guitar', program: 26 });
    });
    return true;
  }
  /** 단일 노트 미리듣기 (한 음씩 / 가이드) */
  function previewNote(midi, dur, vel) {
    var ctx = ensure(); if (!ctx) return false;
    var I = Ins(); if (!I || !I.audio.master) return false;
    var t0 = ctx.currentTime + 0.03;
    playNote({ midi: midi, when: t0, dur: dur || 0.9, vel: vel || 100, dest: I.audio.master, family: 'guitar', program: 26 });
    return true;
  }
  function playTuner(midi, opts) {
    opts = opts || {};
    var ctx = ensure(); if (!ctx) return false;
    var I = Ins(); if (!I || !I.audio.master) return false;
    var t0 = ctx.currentTime + 0.04;
    var count = opts.count || 4, gap = opts.gap || 0.62;
    for (var i = 0; i < count; i++) {
      playNote({ midi: midi, when: t0 + i * gap, dur: 1.4, vel: 95, family: 'guitar', program: 25 });
    }
    return true;
  }

  root.GSEngine = {
    supported: supported, ensure: ensure, P: P,
    load: load, setRegion: setRegion, rebuildTracks: rebuildTracks, buildChartTracks: buildChartTracks, setGuideRows: setGuideRows,
    start: start, pause: pause, stop: stop, seek: seek, setBpm: setBpm, setTranspose: setTranspose, setToggle: setToggle,
    currentBeat: currentBeat, currentBeatRaw: currentBeatRaw, isCountIn: isCountIn, countInLeft: countInLeft,
    playChord: playChord, previewNote: previewNote, playTuner: playTuner,
    familyFor: familyFor
  };
})(typeof window !== 'undefined' ? window : this);
