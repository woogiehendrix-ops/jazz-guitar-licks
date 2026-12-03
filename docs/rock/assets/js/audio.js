/*!
 * RGMAUDIO — Web Audio 멀티트랙 플레이어
 * ---------------------------------------------------------------
 * 트랙(Lead / Rhythm / Bass / Drums)별 게인·뮤트·솔로, 템포(50~120%),
 * 구간 반복, 메트로놈을 지원하는 스케줄러.
 * 외부 라이브러리 없이 오실레이터/노이즈로 기타·베이스·드럼 소리를 만듭니다.
 */
(function (root, factory) {
  var api = factory();
  if (typeof module === "object" && module.exports) module.exports = api;
  else root.RGMAUDIO = api;
})(typeof self !== "undefined" ? self : this, function () {
  "use strict";

  var LOOKAHEAD = 0.22;
  var TICK_MS = 25;

  function midiToFreq(n) {
    return 440 * Math.pow(2, (n - 69) / 12);
  }

  function Player() {
    this.ctx = null;
    this.song = null;
    this.bpm = 100;
    this.speed = 1;
    this.playing = false;
    this.positionBeat = 0;
    this.loop = { enabled: false, start: 0, end: 0 };
    this.metronome = false;
    this.countIn = false;
    this.masterVolume = 0.8;
    this.transpose = 0;
    this.mutes = {};
    this.solos = {};
    this.volumes = {};
    this._chunkBeat = 0;
    this._chunkTime = 0;
    this._anchor = { beat: 0, time: 0 };
    this._timer = null;
    this._srcs = [];
    this._noise = null;
    this._listeners = {};
    this._lastVoiceStop = 0;
  }

  Player.prototype.on = function (event, cb) {
    (this._listeners[event] = this._listeners[event] || []).push(cb);
    return this;
  };

  Player.prototype._emit = function (event, payload) {
    (this._listeners[event] || []).forEach(function (cb) {
      try {
        cb(payload);
      } catch (e) {
        /* noop */
      }
    });
  };

  /* ------------------------------------------------------------- 그래프 */

  Player.prototype.ensure = function () {
    if (this.ctx) return this.ctx;
    var AC = window.AudioContext || window.webkitAudioContext;
    if (!AC) throw new Error("이 브라우저는 Web Audio를 지원하지 않습니다");
    var ctx = new AC();
    this.ctx = ctx;

    var master = ctx.createGain();
    master.gain.value = this.masterVolume;
    var comp = ctx.createDynamicsCompressor();
    comp.threshold.value = -14;
    comp.knee.value = 24;
    comp.ratio.value = 3.5;
    comp.attack.value = 0.004;
    comp.release.value = 0.16;
    master.connect(comp);
    comp.connect(ctx.destination);
    this.master = master;

    // 짧은 룸 리버브 (기타가 앰프 방에서 울리는 느낌)
    var convolver = ctx.createConvolver();
    convolver.buffer = this._impulse(1.6, 2.6);
    var wet = ctx.createGain();
    wet.gain.value = 0.13;
    convolver.connect(wet);
    wet.connect(master);
    this.reverb = convolver;

    var noiseBuf = ctx.createBuffer(1, ctx.sampleRate * 1.5, ctx.sampleRate);
    var data = noiseBuf.getChannelData(0);
    for (var i = 0; i < data.length; i++) data[i] = Math.random() * 2 - 1;
    this._noise = noiseBuf;

    this.trackGains = {};
    var self = this;
    ["lead", "rhythm", "melody", "bass", "drums"].forEach(function (id) {
      var g = ctx.createGain();
      g.gain.value = 0;
      g.connect(master);
      self.trackGains[id] = g;
    });

    this._applyGains(true);
    return ctx;
  };

  Player.prototype._impulse = function (seconds, decay) {
    var ctx = this.ctx;
    var len = Math.floor(ctx.sampleRate * seconds);
    var buf = ctx.createBuffer(2, len, ctx.sampleRate);
    for (var c = 0; c < 2; c++) {
      var ch = buf.getChannelData(c);
      for (var i = 0; i < len; i++) {
        ch[i] = (Math.random() * 2 - 1) * Math.pow(1 - i / len, decay);
      }
    }
    return buf;
  };

  /* --------------------------------------------------------------- 곡 */

  Player.prototype.setSong = function (song) {
    this.stop(true);
    this.song = song;
    this.bpm = song.tempo || 100;
    this.positionBeat = 0;
    this.transpose = 0;
    this.loop = { enabled: false, start: 0, end: this.length() };
    this.mutes = {};
    this.solos = {};
    this.volumes = {};
    (song.tracks || []).forEach(function (t) {
      this.volumes[t.id] = t.volume === undefined ? 0.85 : t.volume;
    }, this);
    this._applyGains();
    this._emit("song", song);
    return this;
  };

  Player.prototype.length = function () {
    if (!this.song) return 0;
    return (this.song.bars || [4]).reduce(function (a, b) { return a + b; }, 0);
  };

  Player.prototype.setMasterVolume = function (v) {
    this.masterVolume = Math.max(0, Math.min(1, v));
    if (this.master) this.master.gain.setTargetAtTime(this.masterVolume, this.ctx.currentTime, 0.02);
  };

  Player.prototype.setTrackVolume = function (id, v) {
    this.volumes[id] = Math.max(0, Math.min(1, v));
    this._applyGains();
  };

  Player.prototype.setMute = function (id, on) {
    this.mutes[id] = !!on;
    this._applyGains();
  };

  Player.prototype.setSolo = function (id, on) {
    this.solos[id] = !!on;
    this._applyGains();
  };

  Player.prototype.isAudible = function (id) {
    var anySolo = Object.keys(this.solos).some(function (k) { return this.solos[k]; }, this);
    if (this.mutes[id]) return false;
    if (anySolo) return !!this.solos[id];
    return true;
  };

  Player.prototype._applyGains = function (instant) {
    if (!this.trackGains || !this.song) return;
    var self = this;
    var now = this.ctx ? this.ctx.currentTime : 0;
    (this.song.tracks || []).forEach(function (track) {
      var g = self.trackGains[track.id];
      if (!g) return;
      var target = self.isAudible(track.id) ? (self.volumes[track.id] === undefined ? 0.85 : self.volumes[track.id]) : 0;
      if (instant) g.gain.value = target;
      else g.gain.setTargetAtTime(target, now, 0.015);
    });
  };

  /* --------------------------------------------------------- 재생 제어 */

  Player.prototype.play = function () {
    var ctx = this.ensure();
    if (ctx.state === "suspended") ctx.resume();
    if (this.playing) return;
    var len = this.length();
    if (!len) return;
    if (this.positionBeat >= len - 1e-6) this.positionBeat = this.loop.enabled ? this.loop.start : 0;
    this.playing = true;
    var start = this.positionBeat;
    /* 카운트인: 1마디(4박) 메트로놈 클릭 후 시작 */
    var delay = 0;
    if (this.countIn) {
      var spb0 = 60 / (this.bpm * this.speed);
      for (var i = 0; i < 4; i++) this._click(ctx.currentTime + 0.1 + i * spb0, i === 0);
      delay = 4 * spb0;
      this._emit("countin", { beats: 4, seconds: delay, startAt: ctx.currentTime + 0.1 + delay });
    }
    this._chunkBeat = start;
    this._chunkTime = ctx.currentTime + 0.07 + delay;
    this._anchor = { beat: start, time: this._chunkTime };
    this._applyGains();
    this._emit("position", start);
    this._emit("state", "playing");
    var self = this;
    this._timer = setInterval(function () {
      self._tick();
    }, TICK_MS);
    this._tick();
  };

  Player.prototype.pause = function () {
    if (!this.playing) return;
    this.positionBeat = this.currentBeat();
    this._halt();
    this._emit("state", "paused");
  };

  Player.prototype.stop = function (silent) {
    var wasPlaying = this.playing;
    this._halt();
    this.positionBeat = this.loop.enabled ? this.loop.start : 0;
    if (!silent && wasPlaying) this._emit("state", "stopped");
    else this._emit("time", this.positionBeat);
  };

  Player.prototype._halt = function () {
    this.playing = false;
    if (this._timer) {
      clearInterval(this._timer);
      this._timer = null;
    }
    var now = this.ctx ? this.ctx.currentTime : 0;
    this._srcs.forEach(function (src) {
      try {
        if (src.osc) src.osc.stop(now);
        if (src.gain) src.gain.cancelScheduledValues(now);
      } catch (e) {
        /* 이미 끝난 노드 */
      }
    });
    this._srcs = [];
    if (this.trackGains) this._applyGains(true);
  };

  Player.prototype.seek = function (beat) {
    var len = this.length();
    beat = Math.max(0, Math.min(len - 0.01, beat));
    var wasPlaying = this.playing;
    if (wasPlaying) {
      this._halt();
    }
    this.positionBeat = beat;
    this._emit("time", beat);
    if (wasPlaying) this.play();
  };

  /** 반음 단위 키 이조 (드럼 트랙은 그대로) */
  Player.prototype.setTranspose = function (semis) {
    var next = Math.max(-6, Math.min(6, Math.round(Number(semis) || 0)));
    if (next === this.transpose) return;
    if (this.playing) {
      var beat = this.currentBeat();
      this.transpose = next;
      this._halt();
      this.positionBeat = beat;
      this.play();
    } else {
      this.transpose = next;
    }
  };

  Player.prototype.setTempo = function (speed) {
    this.setSpeedLive(speed);
  };

  /** 재생을 끊지 않고 재생 속도만 바꾼다 (Speed Trainer·템포 슬라이더) */
  Player.prototype.setSpeedLive = function (speed) {
    speed = Math.max(0.5, Math.min(1.2, Number(speed) || 1));
    if (!this.playing || !this.ctx) {
      this.speed = speed;
      return;
    }
    var beat = this.currentBeat();
    this.speed = speed;
    var spb = 60 / (this.bpm * this.speed);
    this._anchor = { beat: beat, time: this.ctx.currentTime };
    if (this._chunkBeat > beat + 1e-6) {
      this._chunkTime = this.ctx.currentTime + (this._chunkBeat - beat) * spb;
    }
  };

  Player.prototype.setLoop = function (enabled, startBeat, endBeat) {
    var len = this.length();
    var start = Math.max(0, Math.min(len - 0.5, startBeat === undefined ? this.loop.start : startBeat));
    var end = Math.max(start + 0.5, Math.min(len, endBeat === undefined ? this.loop.end : endBeat));
    this.loop = { enabled: !!enabled, start: start, end: end };
    if (this.playing && !this._inLoop(this.currentBeat())) {
      this.seek(start);
    }
    this._emit("loop", this.loop);
  };

  Player.prototype._inLoop = function (beat) {
    return beat >= this.loop.start - 1e-6 && beat < this.loop.end - 1e-6;
  };

  Player.prototype.currentBeat = function () {
    if (!this.playing || !this.ctx) return this.positionBeat;
    var elapsed = this.ctx.currentTime - this._anchor.time;
    var beat = this._anchor.beat + elapsed * ((this.bpm * this.speed) / 60);
    var len = this.length();
    if (this.loop.enabled) {
      var loopLen = this.loop.end - this.loop.start;
      if (loopLen > 0 && beat >= this.loop.start) {
        beat = this.loop.start + ((beat - this.loop.start) % loopLen);
      }
    }
    return Math.max(0, Math.min(len, beat));
  };

  /* ------------------------------------------------------------ 스케줄러 */

  Player.prototype._tick = function () {
    if (!this.playing || !this.ctx) return;
    var ctx = this.ctx;
    var now = ctx.currentTime;
    var spb = 60 / (this.bpm * this.speed);
    var len = this.length();
    var guard = 0;
    while (this._chunkTime < now + LOOKAHEAD && guard++ < 96) {
      var boundary = this.loop.enabled ? this.loop.end : len;
      if (this._chunkBeat >= boundary - 1e-9) {
        if (this.loop.enabled) {
          this._chunkBeat = this.loop.start;
          /* 루프가 한 바퀴 돌 때마다 알린다 (Speed Trainer가 템포를 올리는 지점) */
          this._loopCount = (this._loopCount || 0) + 1;
          var fireAt = Math.max(0, this._chunkTime - now);
          var selfLoop = this;
          var count = this._loopCount;
          setTimeout(function () {
            if (selfLoop.playing) selfLoop._emit("loopwrap", count);
          }, fireAt * 1000);
        } else {
          this._finish();
          return;
        }
      }
      var chunkEnd = Math.min(boundary, this._chunkBeat + 1);
      this._scheduleRange(this._chunkBeat, chunkEnd, this._chunkTime);
      var span = chunkEnd - this._chunkBeat;
      this._chunkTime += span * spb;
      this._chunkBeat = chunkEnd;
    }
  };

  Player.prototype._finish = function () {
    this._halt();
    this.positionBeat = this.loop.enabled ? this.loop.start : 0;
    this._emit("state", "ended");
  };

  Player.prototype._scheduleRange = function (from, to, time) {
    var spb = 60 / (this.bpm * this.speed);
    var song = this.song;
    if (!song) return;
    var self = this;

    (song.tracks || []).forEach(function (track) {
      if (!self.isAudible(track.id)) return;
      var notes = track.notes || [];
      for (var i = 0; i < notes.length; i++) {
        var note = notes[i];
        if (note.b >= from - 1e-6 && note.b < to - 1e-6) {
          var when = time + (note.b - from) * spb;
          if (when < self.ctx.currentTime - 0.02) continue;
          self._voice(track, note, when, Math.max(0.05, note.d * spb));
        }
      }
    });

    if (this.metronome) {
      var b = Math.ceil(from - 1e-6);
      for (; b < to - 1e-6; b++) {
        var bar = this._barOf(b);
        var isDown = Math.abs(b - bar.start) < 1e-6;
        this._click(time + (b - from) * spb, isDown);
      }
    }
  };

  Player.prototype._barOf = function (beat) {
    var bars = this.song.bars || [4];
    var acc = 0;
    for (var i = 0; i < bars.length; i++) {
      if (beat < acc + bars[i] - 1e-6) return { index: i, start: acc, beats: bars[i] };
      acc += bars[i];
    }
    return { index: bars.length - 1, start: acc - bars[bars.length - 1], beats: bars[bars.length - 1] };
  };

  /* ------------------------------------------------------------- 악기 */

  Player.prototype._track = function (node) {
    this._srcs.push(node);
    if (this._srcs.length > 400) this._srcs.splice(0, this._srcs.length - 400);
  };

  Player.prototype._voice = function (track, note, when, dur) {
    var dest = this.trackGains[track.id];
    if (!dest) return;
    var isDrum = track.role === "drums" || track.instrument === "drums";
    /* 드럼(채널 10)은 이조하지 않는다 */
    var pitch = isDrum ? note.n : note.n + (this.transpose || 0);
    if (isDrum) this._drum(note.n, when, note.v, dur, dest);
    else if (track.role === "bass") this._bass(pitch, when, dur, note.v, dest);
    else if (track.role === "rhythm") this._guitar(pitch, when, dur, note.v, dest, true);
    else if (track.role === "lead") this._guitar(pitch, when, dur, note.v, dest, false);
    else if (track.role === "melody") this._melody(pitch, when, dur, note.v, dest);
    else this._keys(pitch, when, dur, note.v, dest);
  };

  Player.prototype._guitar = function (midi, when, dur, velocity, dest, soft) {
    var ctx = this.ctx;
    var freq = midiToFreq(midi);
    var vel = (velocity || 90) / 127;
    var amp = ctx.createGain();
    var filter = ctx.createBiquadFilter();
    filter.type = "lowpass";
    filter.frequency.value = soft ? 2400 : 3200;
    filter.Q.value = 0.9;

    var osc1 = ctx.createOscillator();
    osc1.type = "sawtooth";
    osc1.frequency.value = freq;
    var osc2 = ctx.createOscillator();
    osc2.type = "triangle";
    osc2.frequency.value = freq * 1.002;

    var shaper = ctx.createWaveShaper();
    shaper.curve = this._clipCurve(soft ? 1.6 : 3.2);
    shaper.oversample = "2x";

    var g1 = ctx.createGain();
    g1.gain.value = soft ? 0.35 : 0.42;
    var g2 = ctx.createGain();
    g2.gain.value = 0.22;

    osc1.connect(g1).connect(filter);
    osc2.connect(g2).connect(filter);
    filter.connect(shaper).connect(amp).connect(dest);
    if (this.reverb) {
      var send = ctx.createGain();
      send.gain.value = soft ? 0.06 : 0.1;
      shaper.connect(send).connect(this.reverb);
    }

    var peak = (soft ? 0.16 : 0.2) * (0.4 + vel * 0.8);
    var sustain = peak * 0.5;
    var t = Math.max(0.06, Math.min(dur, 3.2));
    amp.gain.setValueAtTime(0.0001, when);
    amp.gain.linearRampToValueAtTime(peak, when + 0.006);
    amp.gain.exponentialRampToValueAtTime(Math.max(0.0002, sustain), when + 0.12);
    amp.gain.exponentialRampToValueAtTime(0.0001, when + Math.max(0.18, t));
    osc1.start(when);
    osc2.start(when);
    var stopAt = when + Math.max(0.2, t) + 0.05;
    osc1.stop(stopAt);
    osc2.stop(stopAt);
    this._track({ osc: osc1, gain: amp });
    this._track({ osc: osc2, gain: amp });
  };

  /* 리드 멜로디 — 서스테인과 비브라토가 있는 노래하는 기타 톤.
   * 리프(_guitar)보다 부드러운 톤으로 한 옥타브 위에서 또렷하게 들리게 한다. */
  Player.prototype._melody = function (midi, when, dur, velocity, dest) {
    var ctx = this.ctx;
    var freq = midiToFreq(midi);
    var vel = (velocity || 96) / 127;
    var amp = ctx.createGain();
    var filter = ctx.createBiquadFilter();
    filter.type = "lowpass";
    filter.frequency.setValueAtTime(2600 + 2200 * vel, when);
    filter.frequency.exponentialRampToValueAtTime(1800 + 800 * vel, when + Math.max(0.3, dur));
    filter.Q.value = 0.85;

    var osc1 = ctx.createOscillator();
    osc1.type = "sawtooth";
    osc1.frequency.value = freq;
    var osc2 = ctx.createOscillator();
    osc2.type = "triangle";
    osc2.frequency.value = freq;          /* 정확히 같은 음 — 맥놀이 없음 */
    var g1 = ctx.createGain(); g1.gain.value = 0.32;
    var g2 = ctx.createGain(); g2.gain.value = 0.30;

    /* 비브라토: 0.16초 뒤부터 5.4Hz, 약 12센트 (사람이 짚은 듯) */
    var lfo = ctx.createOscillator();
    lfo.type = "sine";
    lfo.frequency.value = 5.4;
    var lg = ctx.createGain();
    lg.gain.setValueAtTime(0, when);
    lg.gain.linearRampToValueAtTime(freq * 0.007, when + 0.16);
    lfo.connect(lg);
    lg.connect(osc1.frequency);
    lg.connect(osc2.frequency);

    var shaper = ctx.createWaveShaper();
    shaper.curve = this._clipCurve(1.4);
    shaper.oversample = "2x";

    osc1.connect(g1).connect(filter);
    osc2.connect(g2).connect(filter);
    filter.connect(shaper).connect(amp).connect(dest);
    if (this.reverb) {
      var send = ctx.createGain();
      send.gain.value = 0.12;
      shaper.connect(send).connect(this.reverb);
    }

    var peak = (0.17 + 0.09 * vel);
    var t = Math.max(0.18, Math.min(dur, 4));
    amp.gain.setValueAtTime(0.0001, when);
    amp.gain.linearRampToValueAtTime(peak, when + 0.02);
    amp.gain.exponentialRampToValueAtTime(peak * 0.82, when + 0.18);
    amp.gain.setValueAtTime(peak * 0.82, when + Math.max(0.18, t * 0.82));
    amp.gain.exponentialRampToValueAtTime(0.0001, when + t + 0.14);
    osc1.start(when); osc2.start(when); lfo.start(when);
    var stopAt = when + t + 0.22;
    osc1.stop(stopAt); osc2.stop(stopAt); lfo.stop(stopAt);
    this._track({ osc: osc1, gain: amp });
    this._track({ osc: osc2, gain: amp });
    this._track({ osc: lfo, gain: amp });
  };

  Player.prototype._bass = function (midi, when, dur, velocity, dest) {
    var ctx = this.ctx;
    var freq = midiToFreq(midi);
    var amp = ctx.createGain();
    var filter = ctx.createBiquadFilter();
    filter.type = "lowpass";
    filter.frequency.value = 420;
    filter.Q.value = 1.2;
    var osc = ctx.createOscillator();
    osc.type = "triangle";
    osc.frequency.value = freq;
    var sub = ctx.createOscillator();
    sub.type = "sine";
    sub.frequency.value = freq;
    var sg = ctx.createGain();
    sg.gain.value = 0.5;
    osc.connect(filter);
    sub.connect(sg).connect(filter);
    filter.connect(amp).connect(dest);
    var vel = (velocity || 100) / 127;
    var t = Math.max(0.08, Math.min(dur, 3));
    amp.gain.setValueAtTime(0.0001, when);
    amp.gain.linearRampToValueAtTime(0.3 * vel, when + 0.012);
    amp.gain.exponentialRampToValueAtTime(0.12 * vel, when + 0.1);
    amp.gain.exponentialRampToValueAtTime(0.0001, when + t);
    osc.start(when);
    sub.start(when);
    osc.stop(when + t + 0.05);
    sub.stop(when + t + 0.05);
    this._track({ osc: osc, gain: amp });
  };

  Player.prototype._keys = function (midi, when, dur, velocity, dest) {
    var ctx = this.ctx;
    var osc = ctx.createOscillator();
    osc.type = "triangle";
    osc.frequency.value = midiToFreq(midi);
    var amp = ctx.createGain();
    amp.gain.setValueAtTime(0.0001, when);
    amp.gain.linearRampToValueAtTime(0.12 * ((velocity || 90) / 127), when + 0.01);
    amp.gain.exponentialRampToValueAtTime(0.0001, when + Math.max(0.2, Math.min(dur, 2.5)));
    osc.connect(amp).connect(dest);
    osc.start(when);
    osc.stop(when + Math.max(0.25, Math.min(dur, 2.5)) + 0.05);
    this._track({ osc: osc, gain: amp });
  };

  Player.prototype._noiseSource = function (when, dur) {
    var src = this.ctx.createBufferSource();
    src.buffer = this._noise;
    src.loop = true;
    src.start(when);
    src.stop(when + dur + 0.02);
    return src;
  };

  Player.prototype._drum = function (midi, when, velocity, dur, dest) {
    var ctx = this.ctx;
    var vel = (velocity || 100) / 127;
    var level = 0.55 * vel;
    if (midi === 36 || midi === 35) {
      var osc = ctx.createOscillator();
      osc.type = "sine";
      osc.frequency.setValueAtTime(140, when);
      osc.frequency.exponentialRampToValueAtTime(44, when + 0.13);
      var amp = ctx.createGain();
      amp.gain.setValueAtTime(level, when);
      amp.gain.exponentialRampToValueAtTime(0.0001, when + 0.34);
      osc.connect(amp).connect(dest);
      osc.start(when);
      osc.stop(when + 0.36);
      this._track({ osc: osc, gain: amp });
      return;
    }
    if (midi === 38 || midi === 40) {
      var noise = this._noiseSource(when, 0.2);
      var bp = ctx.createBiquadFilter();
      bp.type = "bandpass";
      bp.frequency.value = 1900;
      bp.Q.value = 0.7;
      var nAmp = ctx.createGain();
      nAmp.gain.setValueAtTime(level * 0.7, when);
      nAmp.gain.exponentialRampToValueAtTime(0.0001, when + 0.16);
      noise.connect(bp).connect(nAmp).connect(dest);
      var tone = ctx.createOscillator();
      tone.type = "triangle";
      tone.frequency.value = 185;
      var tAmp = ctx.createGain();
      tAmp.gain.setValueAtTime(level * 0.35, when);
      tAmp.gain.exponentialRampToValueAtTime(0.0001, when + 0.1);
      tone.connect(tAmp).connect(dest);
      tone.start(when);
      tone.stop(when + 0.12);
      this._track({ osc: noise, gain: nAmp });
      return;
    }
    if (midi === 42 || midi === 44) {
      var hat = this._noiseSource(when, 0.06);
      var hp = ctx.createBiquadFilter();
      hp.type = "highpass";
      hp.frequency.value = 7200;
      var hAmp = ctx.createGain();
      hAmp.gain.setValueAtTime(level * 0.3, when);
      hAmp.gain.exponentialRampToValueAtTime(0.0001, when + 0.05);
      hat.connect(hp).connect(hAmp).connect(dest);
      this._track({ osc: hat, gain: hAmp });
      return;
    }
    if (midi === 46) {
      var oh = this._noiseSource(when, 0.3);
      var hp2 = ctx.createBiquadFilter();
      hp2.type = "highpass";
      hp2.frequency.value = 6500;
      var oAmp = ctx.createGain();
      oAmp.gain.setValueAtTime(level * 0.26, when);
      oAmp.gain.exponentialRampToValueAtTime(0.0001, when + 0.28);
      oh.connect(hp2).connect(oAmp).connect(dest);
      this._track({ osc: oh, gain: oAmp });
      return;
    }
    if (midi === 49 || midi === 57) {
      var crash = this._noiseSource(when, 1.2);
      var hp3 = ctx.createBiquadFilter();
      hp3.type = "highpass";
      hp3.frequency.value = 4800;
      var cAmp = ctx.createGain();
      cAmp.gain.setValueAtTime(level * 0.28, when);
      cAmp.gain.exponentialRampToValueAtTime(0.0001, when + 1.15);
      crash.connect(hp3).connect(cAmp).connect(dest);
      this._track({ osc: crash, gain: cAmp });
      return;
    }
    if (midi === 51 || midi === 53) {
      var ride = this._noiseSource(when, 0.4);
      var bp2 = ctx.createBiquadFilter();
      bp2.type = "bandpass";
      bp2.frequency.value = 6200;
      bp2.Q.value = 2;
      var rAmp = ctx.createGain();
      rAmp.gain.setValueAtTime(level * 0.16, when);
      rAmp.gain.exponentialRampToValueAtTime(0.0001, when + 0.35);
      ride.connect(bp2).connect(rAmp).connect(dest);
      this._track({ osc: ride, gain: rAmp });
      return;
    }
    // 탐
    var tom = ctx.createOscillator();
    tom.type = "sine";
    var base = midi === 50 ? 210 : midi === 45 ? 160 : 110;
    tom.frequency.setValueAtTime(base, when);
    tom.frequency.exponentialRampToValueAtTime(base * 0.55, when + 0.2);
    var tomAmp = ctx.createGain();
    tomAmp.gain.setValueAtTime(level * 0.6, when);
    tomAmp.gain.exponentialRampToValueAtTime(0.0001, when + 0.28);
    tom.connect(tomAmp).connect(dest);
    tom.start(when);
    tom.stop(when + 0.3);
    this._track({ osc: tom, gain: tomAmp });
  };

  Player.prototype._click = function (when, accent) {
    var ctx = this.ctx;
    var osc = ctx.createOscillator();
    osc.type = "square";
    osc.frequency.value = accent ? 1760 : 1180;
    var amp = ctx.createGain();
    amp.gain.setValueAtTime(accent ? 0.13 : 0.07, when);
    amp.gain.exponentialRampToValueAtTime(0.0001, when + 0.045);
    osc.connect(amp).connect(this.master);
    osc.start(when);
    osc.stop(when + 0.06);
  };

  Player.prototype._clipCurve = function (amount) {
    var n = 1024;
    var curve = new Float32Array(n);
    for (var i = 0; i < n; i++) {
      var x = (i * 2) / n - 1;
      curve[i] = Math.tanh(x * amount) / Math.tanh(amount);
    }
    return curve;
  };

  return { Player: Player, midiToFreq: midiToFreq };
});
