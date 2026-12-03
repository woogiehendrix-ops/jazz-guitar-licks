/*!
 * Web Audio 기타 사운드 엔진
 *  - pluck      : 클린 기타 한 음
 *  - strum      : 코드 스트럼
 *  - playLick   : 릭 재생 (템포/백킹/메트로놈/반복)
 *  - metronome  : 독립 메트로놈
 */
(function () {
  'use strict';

  var ctx = null;
  var master = null;
  var timers = [];
  var gen = 0;
  var metro = null;

  function ensure() {
    if (!ctx) {
      var AC = window.AudioContext || window.webkitAudioContext;
      if (!AC) return null;
      ctx = new AC();
      master = ctx.createGain();
      master.gain.value = 0.75;
      master.connect(ctx.destination);
    }
    if (ctx.state === 'suspended') ctx.resume();
    return ctx;
  }

  function pluck(freq, when, dur, vel) {
    var c = ensure();
    if (!c) return;
    var t = when || c.currentTime;
    dur = Math.max(0.08, dur || 0.5);
    vel = vel == null ? 0.32 : vel;
    var gain = c.createGain();
    var filter = c.createBiquadFilter();
    filter.type = 'lowpass';
    filter.frequency.setValueAtTime(Math.min(7000, freq * 8), t);
    filter.frequency.exponentialRampToValueAtTime(Math.max(300, freq * 2.2), t + dur * 0.9);
    filter.Q.value = 0.6;

    var osc1 = c.createOscillator();
    osc1.type = 'triangle';
    osc1.frequency.value = freq;
    var osc2 = c.createOscillator();
    osc2.type = 'sine';
    /* 2배음은 정확히 2.000 — 예전 2.005(약 8센트)는 배음이 어긋나
     * "맞춤이 안 된 두 대의 기타"처럼 느린 맥놀이를 만들어 불협하게 들렸다. */
    osc2.frequency.value = freq * 2;
    var g2 = c.createGain();
    g2.gain.value = 0.22;
    var osc3 = c.createOscillator();
    osc3.type = 'sawtooth';
    /* 기음도 정확히 1.000 — 예전 0.998 은 기음과 3센트 어긋나
     * 모든 배음이 함께 떨려 음정이 흔들리는 소리가 났다. */
    osc3.frequency.value = freq;
    var g3 = c.createGain();
    g3.gain.value = 0.055;

    gain.gain.setValueAtTime(0.0001, t);
    gain.gain.linearRampToValueAtTime(vel, t + 0.006);
    gain.gain.exponentialRampToValueAtTime(Math.max(0.0001, vel * 0.35), t + 0.12);
    gain.gain.exponentialRampToValueAtTime(0.0001, t + dur * 1.15);

    osc1.connect(gain);
    osc2.connect(g2); g2.connect(gain);
    osc3.connect(g3); g3.connect(gain);
    gain.connect(filter);
    filter.connect(master);

    var stopAt = t + dur * 1.25 + 0.2;
    [osc1, osc2, osc3].forEach(function (o) { o.start(t); o.stop(stopAt); });
  }

  /** freqs: 낮은 줄 -> 높은 줄 순서 */
  function strum(freqs, when, opts) {
    var c = ensure();
    if (!c) return;
    opts = opts || {};
    var t = when || c.currentTime + 0.02;
    var gap = opts.gap || 0.028;
    var dir = opts.direction === 'down' ? freqs.slice() : freqs.slice().reverse();
    dir.forEach(function (f, i) {
      pluck(f, t + i * gap, opts.dur || 1.2, opts.velocity || 0.26);
    });
  }

  function click(when, accent) {
    var c = ensure();
    if (!c) return;
    var t = when || c.currentTime;
    var osc = c.createOscillator();
    var g = c.createGain();
    osc.type = 'square';
    osc.frequency.value = accent ? 1600 : 1100;
    g.gain.setValueAtTime(0.0001, t);
    g.gain.linearRampToValueAtTime(accent ? 0.16 : 0.09, t + 0.002);
    g.gain.exponentialRampToValueAtTime(0.0001, t + 0.045);
    osc.connect(g); g.connect(master);
    osc.start(t); osc.stop(t + 0.06);
  }

  function clearTimers() {
    timers.forEach(function (id) { clearTimeout(id); });
    timers = [];
  }

  function stopAll() {
    gen++;
    clearTimers();
    if (metro) { clearInterval(metro); metro = null; }
    document.querySelectorAll('.is-playing').forEach(function (el) { el.classList.remove('is-playing'); });
  }

  /**
   * 릭 재생
   * opts: { bpm, loop, metronome, backing, chordVoicings:{symbol:{frets,strings}}, onNote(i), onEnd() }
   */
  function playLick(lick, opts) {
    var c = ensure();
    if (!c) return;
    stopAll();
    var myGen = ++gen;
    opts = opts || {};
    var bpm = opts.bpm || lick.tempo_bpm || 120;
    var spb = 60 / bpm;
    var beats = lick.beats || 8;
    var start = c.currentTime + 0.12;

    function scheduleOnce(offset) {
      var notes = lick.notes || [];
      notes.forEach(function (n) {
        var t = start + offset + (n.beat || 0) * spb;
        var dur = Math.max(0.12, (n.dur || 0.5) * spb);
        pluck(n.freq || 440, t, dur, 0.3 + (n.role === 'root' || n.role === 'guide' ? 0.06 : 0));
      });
      if (opts.backing) {
        var groups = [];
        notes.forEach(function (n) {
          var last = groups[groups.length - 1];
          if (!last || last.chord !== n.chord) groups.push({ chord: n.chord, beat: n.beat });
        });
        groups.forEach(function (g) {
          var v = opts.chordVoicings && opts.chordVoicings[g.chord];
          if (!v) return;
          var freqs = v.strings.map(function (s, i) {
            return 440 * Math.pow(2, ((window.JGA.OPEN_STRINGS[s] + v.frets[i]) - 69) / 12);
          });
          strum(freqs, start + offset + g.beat * spb, { dur: Math.min(1.6, spb * 3.2), velocity: 0.16, gap: 0.02 });
        });
      }
      if (opts.metronome) {
        for (var b = 0; b < Math.ceil(beats); b++) {
          click(start + offset + b * spb, b % 4 === 0);
        }
      }
      if (typeof opts.onNote === 'function') {
        notes.forEach(function (n) {
          var id = setTimeout(function () {
            if (myGen !== gen) return;
            opts.onNote(n);
          }, (start + offset + (n.beat || 0) * spb - c.currentTime) * 1000);
          timers.push(id);
        });
      }
    }

    scheduleOnce(0);
    if (opts.loop) {
      var loopMs = beats * spb * 1000;
      var loopId = setInterval(function () {
        if (myGen !== gen) { clearInterval(loopId); return; }
        start = ctx.currentTime + 0.06;
        scheduleOnce(0);
      }, loopMs);
      var stopId = setTimeout(function () { clearInterval(loopId); }, 1000 * 60 * 30);
      timers.push(stopId);
      metro = null;
      // loop interval 은 timers로 관리되지 않으므로 종료 시 정리
      timers.push(setTimeout(function () {}, 0));
      window.addEventListener('beforeunload', function () { clearInterval(loopId); }, { once: true });
      timers.push(loopId);
    }
    if (typeof opts.onEnd === 'function' && !opts.loop) {
      var endId = setTimeout(function () {
        if (myGen !== gen) return;
        opts.onEnd();
      }, (beats * spb + 0.4) * 1000);
      timers.push(endId);
    }
    return { stop: stopAll, gen: myGen };
  }

  function startMetronome(bpm, onBeat) {
    ensure();
    stopAll();
    var beats = 0;
    var interval = 60000 / bpm;
    var tick = function () {
      click(null, beats % 4 === 0);
      if (typeof onBeat === 'function') onBeat(beats % 4);
      beats++;
    };
    tick();
    metro = setInterval(tick, interval);
  }

  /** 코드 아르페지오 */
  function arpeggio(freqs, opts) {
    var c = ensure();
    if (!c) return;
    var t = c.currentTime + 0.05;
    var gap = opts && opts.gap ? opts.gap : 0.11;
    freqs.forEach(function (f, i) { pluck(f, t + i * gap, 0.9, 0.24); });
  }

  window.JGA = window.JGA || {};
  window.JGA.Audio = {
    ensure: ensure,
    bus: function () { ensure(); return master; },
    pluck: pluck,
    strum: strum,
    arpeggio: arpeggio,
    playLick: playLick,
    startMetronome: startMetronome,
    stop: stopAll,
    click: click
  };
})();
