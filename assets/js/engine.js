/*!
 * RGM ENGINE — 멀티트랙 MIDI 트랜스포트 (v20)
 * ============================================================================
 *  · 트랙 수 제한 없이(최대 16) 모든 트랙을 동시에 재생한다.
 *  · 트랙별 볼륨·뮤트·솔로·악기(GM Program) 변경, 키 이조(±6), 템포 배속.
 *  · 멀티 템포 맵(BPM 변화)·박자표 변화가 있는 .mid 도 실제 시간대로 재생.
 *  · 카운트인 · 메트로놈 · A-B 구간 반복 · 시작/정지/일시정지/탐색.
 *  · 리얼 음원(Soundfont) 준비 상태를 이벤트로 알린다 → UI 로딩 표시.
 * ============================================================================
 */
(function (root, factory) {
  var api = factory(root);
  if (typeof module === "object" && module.exports) module.exports = api;
  else {
    root.RGM = root.RGM || {};
    root.RGM.Engine = api;
  }
})(typeof self !== "undefined" ? self : this, function (root) {
  "use strict";

  var LOOKAHEAD = 0.28;
  var TICK_MS = 25;

  function Instr() {
    return root.RGM && root.RGM.Instruments;
  }
  function Midi() {
    return root.RGMMIDI;
  }

  function midiToFreq(n) {
    return 440 * Math.pow(2, (n - 69) / 12);
  }

  /* --------------------------------------------------------------- Timeline */

  function buildTimeline(song) {
    var total = 0;
    (song.bars || [4]).forEach(function (b) { total += b; });
    var md = Midi();
    if (song.tempoMap && song.tempoMap.length && md && md.buildTimeline) {
      return md.buildTimeline(song.tempoMap, total);
    }
    var bpm = Math.max(20, Number(song.tempo) || 120);
    return {
      segments: [{ start: 0, end: total, bpm: bpm, startTime: 0 }],
      totalSeconds: total * 60 / bpm,
      timeAt: function (beat) { return beat * 60 / bpm; },
      beatAt: function (t) { return t * bpm / 60; },
      bpmAt: function () { return bpm; }
    };
  }

  /* ----------------------------------------------------------------- Player */

  function Player() {
    this.ctx = null;
    this.song = null;
    this.playing = false;
    this.paused = false;
    this.positionBeat = 0;
    this.speed = 1;
    this.transpose = 0;
    this.metronome = false;
    this.countIn = false;
    this.masterVolume = 0.85;
    this.mutes = {};
    this.solos = {};
    this.volumes = {};
    this.programs = {};       /* 트랙별 악기 변경 */
    this.loop = { enabled: false, start: 0, end: 0 };
    this.trackGains = {};
    this.timeline = null;
    this._anchorBeat = 0;
    this._anchorTime = 0;
    this._timer = null;
    this._srcs = [];
    this._listeners = {};
    this._loopCount = 0;
    this._activeVoices = [];
    this._countInStart = 0;
    this._soundfontState = { state: "idle", loaded: 0, total: 0, failed: 0 };
  }

  Player.prototype.on = function (event, cb) {
    (this._listeners[event] = this._listeners[event] || []).push(cb);
    return this;
  };

  Player.prototype._emit = function (event, payload) {
    (this._listeners[event] || []).forEach(function (cb) {
      try { cb(payload); } catch (e) { /* noop */ }
    });
  };

  /* ------------------------------------------------------------------ graph */

  Player.prototype.ensure = function () {
    var I = Instr();
    if (!I) throw new Error("오디오 엔진을 불러오지 못했습니다");
    var ctx = I.ensure();
    if (!ctx) throw new Error("이 브라우저는 Web Audio를 지원하지 않습니다");
    this.ctx = ctx;
    I.setMaster(this.masterVolume);
    return ctx;
  };

  Player.prototype._rebuildGains = function () {
    if (!this.ctx) return;
    var ctx = this.ctx;
    var I = Instr();
    var buses = I.audio.master;
    var self = this;
    /* 트랙이 바뀌면 게인 노드를 다시 만든다 */
    Object.keys(this.trackGains).forEach(function (id) {
      try { self.trackGains[id].disconnect(); } catch (e) { /* noop */ }
    });
    this.trackGains = {};
    ((this.song && this.song.tracks) || []).forEach(function (t) {
      var g = ctx.createGain();
      g.gain.value = 0;
      g.connect(buses);
      self.trackGains[t.id] = g;
    });
    this._applyGains(true);
  };

  Player.prototype.setSong = function (song, opts) {
    this.stop(true);
    this.song = song;
    this.positionBeat = 0;
    this.transpose = 0;
    this.loop = { enabled: false, start: 0, end: this.length() };
    this.mutes = {};
    this.solos = {};
    this.volumes = {};
    this.programs = {};
    (song.tracks || []).forEach(function (t) {
      this.volumes[t.id] = t.volume === undefined ? 0.85 : t.volume;
      this.programs[t.id] = t.program || 0;
      this._indexTrack(t);
    }, this);
    this.timeline = buildTimeline(song);
    if (this.ctx) this._rebuildGains();
    this._emit("song", song);
    this._emit("time", 0);
    if (!opts || opts.prepare !== false) this.prepare();
    return this;
  };

  /* 노트 시작 위치 인덱스 (LED/발음 표시용 빠른 조회) */
  Player.prototype._indexTrack = function (track) {
    if (!track.notes || track._idx) return;
    var starts = new Float64Array(track.notes.length);
    for (var i = 0; i < track.notes.length; i++) starts[i] = track.notes[i].b;
    track._idx = starts;
  };

  Player.prototype.prepare = function () {
    var self = this;
    var I = Instr();
    var sf = root.RGM && root.RGM.Soundfont;
    if (!I || !sf) return Promise.resolve(null);
    if (!sf.config.enabled) return Promise.resolve(null);
    this.ensure();
    this._soundfontState = { state: "loading", loaded: 0, total: 0, failed: 0 };
    this._emit("soundfont", this._soundfontState);
    return I.prepareTracks((this.song && this.song.tracks) || [])
      .then(function (res) {
        self._soundfontState = {
          state: res && res.loaded ? "ready" : "synth",
          loaded: res ? res.loaded : 0,
          total: res && res.programs ? res.programs.length : 0,
          failed: res ? res.failed : 0
        };
        self._emit("soundfont", self._soundfontState);
        return self._soundfontState;
      })
      .catch(function () {
        self._soundfontState = { state: "synth", loaded: 0, total: 0, failed: 0 };
        self._emit("soundfont", self._soundfontState);
        return self._soundfontState;
      });
  };

  Player.prototype.length = function () {
    if (!this.song) return 0;
    return (this.song.bars || [4]).reduce(function (a, b) { return a + b; }, 0);
  };

  Player.prototype.totalSeconds = function () {
    if (!this.timeline) return 0;
    return this.timeline.timeAt(this.length()) / (this.speed || 1);
  };

  Player.prototype.timeAt = function (beat) {
    if (!this.timeline) return 0;
    return this.timeline.timeAt(beat) / (this.speed || 1);
  };

  Player.prototype.bpmAt = function (beat) {
    if (!this.timeline) return 120;
    return this.timeline.bpmAt ? this.timeline.bpmAt(beat) : (this.song ? this.song.tempo : 120);
  };

  Player.prototype.setMasterVolume = function (v) {
    this.masterVolume = Math.max(0, Math.min(1, Number(v) || 0));
    var I = Instr();
    if (I && this.ctx) I.setMaster(this.masterVolume);
  };

  Player.prototype.setTrackVolume = function (id, v) {
    this.volumes[id] = Math.max(0, Math.min(1, Number(v)));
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

  /** 트랙 악기(GM Program) 변경 — 재생 중이면 다음 노트부터 */
  Player.prototype.setProgram = function (id, program) {
    this.programs[id] = Math.max(0, Math.min(127, Math.round(Number(program) || 0)));
    var track = ((this.song && this.song.tracks) || []).filter(function (t) { return t.id === id; })[0];
    if (track) {
      track.program = this.programs[id];
      var md = Midi();
      if (md) {
        track.family = md.familyOf(track.program, track.isDrum);
        track.instrumentName = md.gmName(track.program);
        track.instrumentKo = track.isDrum ? "드럼" : md.gmKo(track.program);
      }
      var I = Instr();
      var sf = root.RGM && root.RGM.Soundfont;
      if (I && sf && this.ctx && !track.isDrum) {
        var names = {};
        if (md && md.GM_NAMES) md.GM_NAMES.forEach(function (n, i) { names[i] = sf.slug(n); });
        sf.load(this.ctx, track.program, names);
      }
    }
    this._emit("program", { id: id, program: this.programs[id] });
  };

  Player.prototype._applyGains = function (instant) {
    if (!this.trackGains || !this.song || !this.ctx) return;
    var self = this;
    var now = this.ctx.currentTime;
    (this.song.tracks || []).forEach(function (track) {
      var g = self.trackGains[track.id];
      if (!g) return;
      var vol = self.volumes[track.id];
      if (vol === undefined) vol = track.volume === undefined ? 0.85 : track.volume;
      var target = self.isAudible(track.id) ? vol : 0;
      if (instant) g.gain.value = target;
      else g.gain.setTargetAtTime(target, now, 0.015);
    });
  };

  /* ------------------------------------------------------------- transport */

  Player.prototype._wallTime = function (beat) {
    if (!this.timeline) return 0;
    return this._anchorTime + (this.timeline.timeAt(beat) - this.timeline.timeAt(this._anchorBeat)) / (this.speed || 1);
  };

  Player.prototype._beatAtWall = function (time) {
    if (!this.timeline) return 0;
    var target = this.timeline.timeAt(this._anchorBeat) + (time - this._anchorTime) * (this.speed || 1);
    return this.timeline.beatAt(target);
  };

  Player.prototype.play = function () {
    var ctx = this.ensure();
    if (ctx.state === "suspended") ctx.resume();
    if (this.playing) return;
    /* 실제 재생을 누른 뒤에야 리얼 음원을 받는다 (모바일 데이터 절약) */
    if (!this._prepared && this._soundfontState.state === "idle") {
      this._prepared = true;
      this.prepare();
    }
    var len = this.length();
    if (!len) return;
    this._rebuildGains();
    if (this.positionBeat >= len - 1e-6) this.positionBeat = this.loop.enabled ? this.loop.start : 0;
    var start = this.positionBeat;
    this._chunkBeat = start;
    var now = ctx.currentTime;
    var delay = 0;
    if (this.countIn) {
      var barBeats = this._countInBeats();
      var spb = 60 / this.bpmAt(start);
      for (var i = 0; i < barBeats; i++) this._click(now + 0.12 + i * spb, i === 0);
      delay = barBeats * spb;
      this._emit("countin", { beats: barBeats, seconds: delay, startAt: now + 0.12 + delay });
    }
    this._anchorBeat = start;
    this._anchorTime = now + 0.09 + delay;
    this._chunkTime = this._anchorTime;
    this.playing = true;
    this.paused = false;
    this._applyGains();
    this._emit("position", start);
    this._emit("state", "playing");
    var self = this;
    this._timer = setInterval(function () { self._tick(); }, TICK_MS);
    this._tick();
  };

  Player.prototype._countInBeats = function () {
    var song = this.song || {};
    var bars = song.bars || [4];
    return Math.max(2, Math.round(bars[0] || 4));
  };

  Player.prototype.pause = function () {
    if (!this.playing) return;
    this.positionBeat = this.currentBeat();
    this._halt();
    this.paused = true;
    this._emit("state", "paused");
    this._emit("time", this.positionBeat);
  };

  Player.prototype.stop = function (silent) {
    var wasPlaying = this.playing;
    this._halt();
    this.positionBeat = this.loop.enabled ? this.loop.start : 0;
    this.paused = false;
    if (!silent) this._emit("state", "stopped");
    this._emit("time", this.positionBeat);
    if (wasPlaying) this._emit("position", this.positionBeat);
  };

  Player.prototype._halt = function () {
    this.playing = false;
    if (this._timer) {
      clearInterval(this._timer);
      this._timer = null;
    }
    var now = this.ctx ? this.ctx.currentTime : 0;
    this._srcs.forEach(function (node) {
      try {
        if (node.stop) node.stop(now);
        if (node.gain) node.gain.cancelScheduledValues(now);
      } catch (e) { /* 이미 끝난 노드 */ }
    });
    this._srcs = [];
    if (this.trackGains) this._applyGains(true);
  };

  Player.prototype.seek = function (beat) {
    var len = this.length();
    beat = Math.max(0, Math.min(len - 0.001, Number(beat) || 0));
    var was = this.playing;
    if (was) this._halt();
    this.positionBeat = beat;
    this._emit("time", beat);
    this._emit("position", beat);
    if (was) this.play();
  };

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
    this._emit("transpose", next);
  };

  Player.prototype.setTempo = function (ratio) {
    this.setSpeedLive(ratio);
  };

  Player.prototype.setSpeedLive = function (ratio) {
    var next = Math.max(0.25, Math.min(2, Number(ratio) || 1));
    if (!this.playing || !this.ctx) {
      this.speed = next;
      return;
    }
    var beat = this.currentBeat();
    this.speed = next;
    this._anchorBeat = beat;
    this._anchorTime = this.ctx.currentTime;
    this._chunkBeat = Math.max(this._chunkBeat, beat);
    this._chunkTime = this._wallTime(this._chunkBeat);
  };

  Player.prototype.setTempoBpm = function (bpm) {
    var base = (this.song && this.song.tempo) || 120;
    this.setSpeedLive(Math.max(20, Number(bpm) || base) / base);
  };

  Player.prototype.setLoop = function (enabled, startBeat, endBeat) {
    var len = this.length();
    var start = Math.max(0, Math.min(len - 0.5, startBeat === undefined ? this.loop.start : startBeat));
    var end = Math.max(start + 0.25, Math.min(len, endBeat === undefined ? this.loop.end : endBeat));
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
    var beat = this._beatAtWall(this.ctx.currentTime);
    if (this.loop.enabled) {
      var loopLen = this.loop.end - this.loop.start;
      if (loopLen > 0 && beat >= this.loop.start) {
        beat = this.loop.start + ((beat - this.loop.start) % loopLen);
      }
    }
    var len = this.length();
    return Math.max(0, Math.min(len, beat));
  };

  Player.prototype.currentSeconds = function () {
    return this.timeAt(this.currentBeat());
  };

  /* ------------------------------------------------------------- scheduler */

  Player.prototype._tick = function () {
    if (!this.playing || !this.ctx) return;
    var ctx = this.ctx;
    var now = ctx.currentTime;
    var len = this.length();
    var guard = 0;
    while (this._chunkTime < now + LOOKAHEAD && guard++ < 200) {
      var boundary = this.loop.enabled ? this.loop.end : len;
      if (this._chunkBeat >= boundary - 1e-9) {
        if (this.loop.enabled) {
          /* 루프 지점에서 시간 기준을 다시 잡는다 */
          var wrapTime = this._wallTime(boundary);
          this._loopCount++;
          var selfLoop = this;
          var count = this._loopCount;
          setTimeout(function () { if (selfLoop.playing) selfLoop._emit("loopwrap", count); },
            Math.max(0, wrapTime - ctx.currentTime) * 1000);
          this._anchorBeat = this.loop.start;
          this._anchorTime = Math.max(ctx.currentTime, wrapTime);
          this._chunkBeat = this.loop.start;
          this._chunkTime = this._anchorTime;
          continue;
        }
        this._finish();
        return;
      }
      var chunkEnd = Math.min(boundary, this._chunkBeat + 1);
      this._scheduleRange(this._chunkBeat, chunkEnd, this._chunkTime);
      this._chunkBeat = chunkEnd;
      this._chunkTime = this._wallTime(chunkEnd);
      if (chunkEnd >= len - 1e-9 && !this.loop.enabled) {
        /* 마지막 박까지 예약했으면 끝날 때까지 기다린다 */
        this._pendingEnd = this._chunkTime;
      }
    }
    if (this._pendingEnd && now >= this._pendingEnd - 0.02) {
      this._pendingEnd = null;
      this._finish();
    }
  };

  Player.prototype._finish = function () {
    this._halt();
    this.positionBeat = this.loop.enabled ? this.loop.start : 0;
    this.paused = false;
    this._emit("state", "ended");
  };

  /** 트랙·노트 → 실제로 울릴 MIDI 음 (드럼은 이조하지 않는다) */
  Player.prototype._pitchFor = function (track, note) {
    var isDrum = track.isDrum || track.role === "drums" || track.family === "drums";
    return isDrum ? note.n : note.n + (this.transpose || 0);
  };

  Player.prototype._scheduleRange = function (from, to, timeHint) {
    var ctx = this.ctx;
    var song = this.song;
    if (!song) return;
    var self = this;
    var PLAY_EARLY = 0.02;
    (song.tracks || []).forEach(function (track) {
      if (!self.isAudible(track.id)) return;
      var dest = self.trackGains[track.id];
      if (!dest) return;
      var notes = track.notes || [];
      var isDrum = track.isDrum || track.role === "drums" || track.family === "drums";
      var program = self.programs[track.id] == null ? track.program || 0 : self.programs[track.id];
      for (var i = 0; i < notes.length; i++) {
        var note = notes[i];
        if (note.b < from - 1e-6) continue;
        if (note.b >= to - 1e-6) break;
        var when = self._wallTime(note.b);
        if (when < ctx.currentTime - PLAY_EARLY) continue;
        var dur = note.d
          ? (self.timeline.timeAt(note.b + note.d) - self.timeline.timeAt(note.b)) / (self.speed || 1)
          : 0.25;
        var midi = self._pitchFor(track, note);
        if (midi < 0 || midi > 127) continue;
        var I = Instr();
        if (!I) return;
        I.play({
          program: program,
          isDrum: isDrum,
          family: track.family,
          midi: midi,
          when: when,
          dur: Math.max(0.03, dur),
          vel: note.v,
          dest: dest
        });
      }
    });
    if (this.metronome) {
      var beats = song.bars || [4];
      var b = Math.ceil(from - 1e-6);
      for (; b < to - 1e-6; b++) {
        var isDown = Math.abs(b - this._barStartOf(b, beats)) < 1e-6;
        this._click(this._wallTime(b), isDown);
      }
    }
  };

  Player.prototype._barStartOf = function (beat, bars) {
    var acc = 0;
    for (var i = 0; i < bars.length; i++) {
      if (beat < acc + bars[i] - 1e-6) return acc;
      acc += bars[i];
    }
    return acc - bars[bars.length - 1];
  };

  Player.prototype._click = function (when, accent) {
    if (!this.ctx) return;
    var ctx = this.ctx;
    var o = ctx.createOscillator();
    var g = ctx.createGain();
    o.type = "square";
    o.frequency.value = accent ? 1760 : 1180;
    g.gain.setValueAtTime(accent ? 0.12 : 0.06, Math.max(when, ctx.currentTime));
    g.gain.exponentialRampToValueAtTime(0.0001, Math.max(when, ctx.currentTime) + 0.045);
    o.connect(g);
    var I = Instr();
    g.connect(I ? I.audio.master : ctx.destination);
    try {
      o.start(Math.max(when, ctx.currentTime));
      o.stop(Math.max(when, ctx.currentTime) + 0.06);
    } catch (e) { /* noop */ }
  };

  /* --------------------------------------------------------------- 조회 */

  /** beat 시점에 울리는 트랙 id 목록 (믹서 발음 LED) */
  Player.prototype.activeTracks = function (beat) {
    if (!this.song || !this.playing) return [];
    var out = [];
    (this.song.tracks || []).forEach(function (track) {
      var notes = track.notes || [];
      if (!notes.length) return;
      var idx = track._idx;
      if (!idx) return;
      /* 이진 탐색: beat 이하 마지막 시작 노트부터 최근 8개 확인 */
      var lo = 0, hi = idx.length - 1, pos = -1;
      while (lo <= hi) {
        var mid = (lo + hi) >> 1;
        if (idx[mid] <= beat + 1e-6) { pos = mid; lo = mid + 1; }
        else hi = mid - 1;
      }
      for (var i = pos; i >= 0 && i > pos - 8; i--) {
        var n = notes[i];
        if (n.b + Math.max(0.08, n.d) >= beat) { out.push(track.id); break; }
      }
    });
    return out;
  };

  /** beat 에서의 마디/박 (1부터) */
  Player.prototype.positionInfo = function (beat) {
    if (!this.song) return { bar: 1, beat: 1, totalBars: 0 };
    var bars = this.song.bars || [4];
    var acc = 0;
    for (var i = 0; i < bars.length; i++) {
      if (beat < acc + bars[i] - 1e-6) {
        return {
          bar: i + 1,
          beat: Math.floor(beat - acc) + 1,
          beatInBar: beat - acc,
          beats: bars[i],
          totalBars: bars.length,
          sub: Math.round(((beat - acc) % 1) * 4) + 1
        };
      }
      acc += bars[i];
    }
    var last = bars.length - 1;
    return { bar: bars.length, beat: Math.round(bars[last]) || 1, beatInBar: 0, beats: bars[last], totalBars: bars.length, sub: 1 };
  };

  return { Player: Player, buildTimeline: buildTimeline, midiToFreq: midiToFreq };
});
