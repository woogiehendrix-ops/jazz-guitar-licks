/*!
 * RGM INSTRUMENTS — 실제 악기 소리 + 고품질 내장 신스 (v20)
 * ============================================================================
 *  · 리얼 음원(GM Soundfont)이 준비돼 있으면 샘플을 재생하고,
 *    준비 전/오프라인/실패 시에는 아래 내장 신스로 즉시 소리를 낸다.
 *      기타  : Karplus-Strong 발현 물리모델 + 앰프(웨이브쉐이퍼)·캐비닛 EQ·리버브
 *      베이스: KS + 서브하모닉 + 어택 클릭 + 앰프 로우패스
 *      피아노: 배음 합성 + 해머 노이즈, 로즈 EP: FM
 *      오르간: 드로바 배음, 스트링: 디튠 소우 앙상블, 브라스/색소폰: 필터 스윕
 *      드럼  : 킥 펀치·스네어 바디+멀티밴드 노이즈·심벌 메탈릭 FM
 *  · 어떤 GM Program(0~127)이 들어와도 그 계열의 음색으로 울린다.
 * ============================================================================
 */
(function (root, factory) {
  var api = factory(root);
  if (typeof module === "object" && module.exports) module.exports = api;
  else {
    root.RGM = root.RGM || {};
    root.RGM.Instruments = api;
  }
})(typeof self !== "undefined" ? self : this, function (root) {
  "use strict";

  var audio = {
    ctx: null,
    master: null,
    comp: null,
    reverb: null,
    reverbGain: null,
    noise: null,
    soundfont: true,
    drumsFromSamples: false,
    masterVolume: 0.85
  };

  function SF() {
    return (root.RGM && root.RGM.Soundfont) || null;
  }
  function MIDIAPI() {
    return (root.RGMMIDI) || null;
  }

  function ensure() {
    if (audio.ctx) {
      if (audio.ctx.state === "suspended") audio.ctx.resume();
      return audio.ctx;
    }
    var AC = (typeof window !== "undefined" && (window.AudioContext || window.webkitAudioContext)) ||
      (typeof AudioContext !== "undefined" ? AudioContext : null);
    if (!AC) return null;
    /* 재즈 앱처럼 이미 앱 전용 오디오 버스가 있으면 그 컨텍스트를 함께 쓴다
       (서로 다른 AudioContext 의 노드는 연결할 수 없기 때문) */
    var ext = null;
    try {
      if (root.JGA && root.JGA.Audio && typeof root.JGA.Audio.ensure === "function") ext = root.JGA.Audio.ensure();
    } catch (e) { ext = null; }
    var ctx = ext || new AC();
    audio.ctx = ctx;

    var master = ctx.createGain();
    master.gain.value = audio.masterVolume;

    var outNode = master;
    if (typeof ctx.createDynamicsCompressor === "function") {
      var comp = ctx.createDynamicsCompressor();
      try {
        comp.threshold.value = -18;
        comp.knee.value = 12;
        comp.ratio.value = 6;
        comp.attack.value = 0.003;
        comp.release.value = 0.16;
      } catch (e) { /* 최소 구현체 */ }
      master.connect(comp);
      audio.comp = comp;
      outNode = comp;
    }
    if (ext && root.JGA.Audio.bus) {
      var appBus = root.JGA.Audio.bus();
      outNode.connect(appBus || ctx.destination);
    } else {
      outNode.connect(ctx.destination);
    }
    audio.master = master;

    /* 악기 방 리버브 */
    if (typeof ctx.createConvolver === "function" && typeof ctx.createBuffer === "function") {
      try {
        var conv = ctx.createConvolver();
        conv.buffer = impulse(1.9, 2.4);
        var wet = ctx.createGain();
        wet.gain.value = 1;
        conv.connect(wet);
        wet.connect(master);
        audio.reverb = conv;
        audio.reverbGain = wet;
      } catch (e) { audio.reverb = null; }
    }

    if (typeof ctx.createBuffer === "function") {
      try {
        var noiseBuf = ctx.createBuffer(1, Math.floor(ctx.sampleRate * 1.5), ctx.sampleRate);
        var nd = noiseBuf.getChannelData(0);
        for (var i = 0; i < nd.length; i++) nd[i] = Math.random() * 2 - 1;
        audio.noise = noiseBuf;
      } catch (e) { audio.noise = null; }
    }
    return ctx;
  }

  function impulse(seconds, decay) {
    var ctx = audio.ctx;
    var len = Math.floor(ctx.sampleRate * seconds);
    var buf = ctx.createBuffer(2, len, ctx.sampleRate);
    for (var c = 0; c < 2; c++) {
      var ch = buf.getChannelData(c);
      for (var i = 0; i < len; i++) {
        var x = i / len;
        ch[i] = (Math.random() * 2 - 1) * Math.pow(1 - x, decay) * (1 - x * 0.15);
      }
    }
    return buf;
  }

  function setMaster(v) {
    audio.masterVolume = Math.max(0, Math.min(1, Number(v) || 0));
    if (audio.master) {
      try { audio.master.gain.setTargetAtTime(audio.masterVolume, audio.ctx.currentTime, 0.02); }
      catch (e) { audio.master.gain.value = audio.masterVolume; }
    }
  }

  function useSoundfont(on) {
    audio.soundfont = !!on;
  }

  function midiFreq(m) {
    return 440 * Math.pow(2, (m - 69) / 12);
  }

  function vel01(v) {
    return Math.max(0.05, Math.min(1, (Number(v) || 90) / 127));
  }

  /* -------------------------------------------------------- 샘플 재생 */

  function playSample(sample, midi, when, dur, vel, dest, opts) {
    var ctx = audio.ctx;
    var src = ctx.createBufferSource();
    src.buffer = sample.buffer;
    var rate = Math.pow(2, (midi - sample.midi) / 12);
    src.playbackRate.value = rate;

    var g = ctx.createGain();
    var v = vel01(vel);
    var peak = (opts && opts.gain ? opts.gain : 0.85) * v;
    var start = Math.max(when, ctx.currentTime + 0.001);

    if (opts && opts.oneShot) {
      g.gain.setValueAtTime(peak, start);
      try { src.start(start); } catch (e) {}
      return;
    }
    var t = Math.max(0.08, dur || 0.4);
    g.gain.setValueAtTime(0.0001, start);
    g.gain.linearRampToValueAtTime(peak, start + 0.006);
    g.gain.setTargetAtTime(peak * 0.62, start + 0.18, 0.35);
    g.gain.setTargetAtTime(0.0001, start + Math.max(0.1, t), 0.075);
    src.connect(g);
    g.connect(dest);
    if (opts && opts.send && audio.reverb) {
      var s = ctx.createGain();
      s.gain.value = opts.send;
      g.connect(s);
      s.connect(audio.reverb);
    }
    try { src.start(start); src.stop(start + Math.max(0.12, t) + 0.45); } catch (e) {}
  }

  /* --------------------------------------------------- Karplus-Strong 기타 */

  var ksCache = {};
  var ksOrder = [];

  function ksBuffer(midi, opts) {
    var ctx = audio.ctx;
    var sr = ctx.sampleRate;
    var freq = midiFreq(midi);
    var key = midi + ":" + (opts && opts.bright ? "b" : "n");
    if (ksCache[key]) return ksCache[key];
    var seconds = Math.min(2.2, Math.max(0.6, 6 / Math.max(60, freq)));
    var len = Math.floor(sr * seconds);
    var buf = ctx.createBuffer(1, len, sr);
    var out = buf.getChannelData(0);
    var N = Math.max(2, Math.round(sr / freq));
    var ring = new Float32Array(N);
    /* 발현 노이즈 + 픽 위치 콤 필터 (밝고 탄력 있는 어택) */
    for (var i = 0; i < N; i++) ring[i] = Math.random() * 2 - 1;
    var pick = Math.max(1, Math.round(N * 0.16));
    for (var j = N - 1; j >= pick; j--) ring[j] -= ring[j - pick] * 0.62;
    var decay = Math.pow(0.0002, 1 / Math.max(8, freq * 2.4));
    decay = Math.max(0.9, Math.min(0.9998, decay));
    var damp = opts && opts.bright ? 0.5 : 0.46;
    for (var n = 0; n < len; n++) {
      var idx = n % N;
      var cur = ring[idx];
      var prev = ring[(idx + 1) % N];
      out[n] = cur;
      ring[idx] = (cur * (1 - damp) + prev * damp) * decay;
    }
    /* 첫 3ms 페이드인(딱딱한 클릭 제거) */
    var fade = Math.min(len, Math.floor(sr * 0.003));
    for (var f = 0; f < fade; f++) out[f] *= f / fade;
    ksCache[key] = buf;
    ksOrder.push(key);
    if (ksOrder.length > 40) {
      var old = ksOrder.shift();
      delete ksCache[old];
    }
    return buf;
  }

  function cabinet(ctx, dest, bright, gain) {
    var hp = ctx.createBiquadFilter();
    hp.type = "highpass";
    hp.frequency.value = 85;
    var dip = ctx.createBiquadFilter();
    dip.type = "peaking";
    dip.frequency.value = 780;
    dip.Q.value = 1.1;
    dip.gain.value = -4.5;
    var body = ctx.createBiquadFilter();
    body.type = "peaking";
    body.frequency.value = 180;
    body.Q.value = 0.7;
    body.gain.value = 3;
    var pres = ctx.createBiquadFilter();
    pres.type = "peaking";
    pres.frequency.value = 2600;
    pres.Q.value = 0.9;
    pres.gain.value = bright ? 5 : 2.5;
    var lp = ctx.createBiquadFilter();
    lp.type = "lowpass";
    lp.frequency.value = bright ? 5200 : 4200;
    lp.Q.value = 0.6;
    var g = ctx.createGain();
    g.gain.value = gain == null ? 1 : gain;
    hp.connect(dip).connect(body).connect(pres).connect(lp).connect(g).connect(dest);
    return hp;
  }

  function voiceGuitar(midi, when, dur, vel, dest, opts) {
    var ctx = audio.ctx;
    var v = vel01(vel);
    var drive = opts && opts.drive ? opts.drive : 1;
    var src = ctx.createBufferSource();
    src.buffer = ksBuffer(midi, { bright: drive >= 2 });
    var peak = (opts && opts.gain ? opts.gain : 0.55) * v;
    var g = ctx.createGain();
    var t = Math.max(0.12, dur || 0.4);
    g.gain.setValueAtTime(0.0001, when);
    g.gain.linearRampToValueAtTime(peak, when + 0.005);
    g.gain.setTargetAtTime(peak * 0.55, when + 0.15, 0.6);
    g.gain.setTargetAtTime(0.0001, when + Math.max(0.1, t), 0.08);
    var node = src;
    if (drive >= 1.6) {
      var shaper = ctx.createWaveShaper();
      shaper.curve = clipCurve(drive >= 2 ? 4.2 : 2.4);
      shaper.oversample = "2x";
      src.connect(shaper);
      node = shaper;
    }
    var cab = cabinet(ctx, dest, drive >= 1.6);
    node.connect(g);
    g.connect(cab);
    if (audio.reverb) {
      var send = ctx.createGain();
      send.gain.value = drive >= 1.6 ? 0.1 : 0.14;
      g.connect(send);
      send.connect(audio.reverb);
    }
    try { src.start(when); src.stop(when + Math.max(0.2, t) + 0.5); } catch (e) {}
  }

  function clipCurve(amount) {
    var n = 1024;
    var curve = new Float32Array(n);
    for (var i = 0; i < n; i++) {
      var x = (i * 2) / n - 1;
      curve[i] = Math.tanh(x * amount) / Math.tanh(amount);
    }
    return curve;
  }

  /* -------------------------------------------------------------- 베이스 */

  function voiceBass(midi, when, dur, vel, dest, opts) {
    var ctx = audio.ctx;
    var v = vel01(vel);
    var freq = midiFreq(midi);
    var t = Math.max(0.12, dur || 0.4);
    var src = ctx.createBufferSource();
    src.buffer = ksBuffer(midi, {});
    var g = ctx.createGain();
    var peak = (opts && opts.gain ? opts.gain : 0.8) * v;
    g.gain.setValueAtTime(0.0001, when);
    g.gain.linearRampToValueAtTime(peak, when + 0.008);
    g.gain.setTargetAtTime(peak * 0.6, when + 0.12, 0.5);
    g.gain.setTargetAtTime(0.0001, when + Math.max(0.1, t), 0.07);
    var lp = ctx.createBiquadFilter();
    lp.type = "lowpass";
    lp.frequency.setValueAtTime(900 + 700 * v, when);
    lp.frequency.exponentialRampToValueAtTime(420, when + 0.18);
    lp.Q.value = 1.1;
    /* 서브하모닉 */
    var sub = ctx.createOscillator();
    sub.type = "sine";
    sub.frequency.value = freq / 2;
    var sg = ctx.createGain();
    sg.gain.setValueAtTime(0.18 * v, when);
    sg.gain.exponentialRampToValueAtTime(0.001, when + Math.max(0.15, t * 0.9));
    src.connect(lp);
    lp.connect(g);
    sub.connect(sg);
    sg.connect(g);
    g.connect(dest);
    try {
      src.start(when); src.stop(when + Math.max(0.2, t) + 0.3);
      sub.start(when); sub.stop(when + Math.max(0.2, t) + 0.3);
    } catch (e) {}
  }

  /* -------------------------------------------------------- 피아노 / EP */

  function voicePiano(midi, when, dur, vel, dest, opts) {
    var ctx = audio.ctx;
    var v = vel01(vel);
    var f = midiFreq(midi);
    var t = Math.max(0.25, Math.min(dur || 0.6, 4));
    var out = ctx.createGain();
    var peak = (opts && opts.gain ? opts.gain : 0.5) * v;
    out.gain.setValueAtTime(0.0001, when);
    out.gain.linearRampToValueAtTime(peak, when + 0.004);
    out.gain.exponentialRampToValueAtTime(peak * 0.42, when + 0.25);
    out.gain.exponentialRampToValueAtTime(peak * 0.1, when + Math.max(0.4, t * 0.9));
    out.gain.exponentialRampToValueAtTime(0.0001, when + t + 0.35);
    var lp = ctx.createBiquadFilter();
    lp.type = "lowpass";
    lp.frequency.setValueAtTime(2600 + 3600 * v, when);
    lp.frequency.exponentialRampToValueAtTime(1200, when + 0.5);
    lp.connect(out);
    out.connect(dest);
    var partials = [
      { r: 1, a: 0.6, d: 1.6 },
      { r: 2.002, a: 0.21, d: 1.0 },
      { r: 3.01, a: 0.11, d: 0.7 },
      { r: 4.02, a: 0.06, d: 0.5 },
      { r: 5.04, a: 0.03, d: 0.35 }
    ];
    var stops = [];
    partials.forEach(function (p) {
      var o = ctx.createOscillator();
      o.type = "sine";
      o.frequency.value = f * p.r;
      var g = ctx.createGain();
      g.gain.setValueAtTime(0.0001, when);
      g.gain.linearRampToValueAtTime(p.a * v, when + 0.006);
      g.gain.exponentialRampToValueAtTime(0.0001, when + Math.max(0.2, Math.min(t * p.d, t + 0.2)));
      o.connect(g);
      g.connect(lp);
      try { o.start(when); o.stop(when + t + 0.4); } catch (e) {}
      stops.push(o);
    });
    /* 해머 노이즈 */
    var nz = ctx.createBufferSource();
    nz.buffer = audio.noise;
    var nf = ctx.createBiquadFilter();
    nf.type = "bandpass";
    nf.frequency.value = 3200;
    nf.Q.value = 0.8;
    var ng = ctx.createGain();
    ng.gain.setValueAtTime(0.05 * v, when);
    ng.gain.exponentialRampToValueAtTime(0.0001, when + 0.05);
    nz.connect(nf).connect(ng).connect(dest);
    try { nz.start(when); nz.stop(when + 0.06); } catch (e) {}
    if (audio.reverb) {
      var send = ctx.createGain();
      send.gain.value = 0.1;
      out.connect(send);
      send.connect(audio.reverb);
    }
  }

  function voiceEP(midi, when, dur, vel, dest, opts) {
    var ctx = audio.ctx;
    var v = vel01(vel);
    var f = midiFreq(midi);
    var t = Math.max(0.2, Math.min(dur || 0.6, 3));
    var car = ctx.createOscillator();
    car.type = "sine";
    car.frequency.value = f;
    var mod = ctx.createOscillator();
    mod.type = "sine";
    mod.frequency.value = f * 2;
    var mg = ctx.createGain();
    mg.gain.setValueAtTime(f * 1.6 * v, when);
    mg.gain.exponentialRampToValueAtTime(f * 0.12, when + 0.4);
    mod.connect(mg);
    mg.connect(car.frequency);
    var g = ctx.createGain();
    var peak = (opts && opts.gain ? opts.gain : 0.45) * v;
    g.gain.setValueAtTime(0.0001, when);
    g.gain.linearRampToValueAtTime(peak, when + 0.006);
    g.gain.exponentialRampToValueAtTime(peak * 0.5, when + 0.18);
    g.gain.exponentialRampToValueAtTime(0.0001, when + t + 0.25);
    car.connect(g);
    g.connect(dest);
    try {
      car.start(when); car.stop(when + t + 0.3);
      mod.start(when); mod.stop(when + t + 0.3);
    } catch (e) {}
  }

  /* -------------------------------------------------------------- 오르간 */

  function voiceOrgan(midi, when, dur, vel, dest, opts) {
    var ctx = audio.ctx;
    var v = vel01(vel);
    var f = midiFreq(midi);
    var t = Math.max(0.15, Math.min(dur || 0.6, 8));
    var g = ctx.createGain();
    var peak = (opts && opts.gain ? opts.gain : 0.32) * v;
    g.gain.setValueAtTime(0.0001, when);
    g.gain.linearRampToValueAtTime(peak, when + 0.012);
    g.gain.setValueAtTime(peak, when + Math.max(0.05, t * 0.9));
    g.gain.exponentialRampToValueAtTime(0.0001, when + t + 0.12);
    g.connect(dest);
    var bars = [1, 2, 3, 4, 6];
    bars.forEach(function (r, i) {
      var o = ctx.createOscillator();
      o.type = "sine";
      o.frequency.value = f * r;
      var p = ctx.createGain();
      p.gain.value = [0.5, 0.28, 0.15, 0.09, 0.05][i];
      o.connect(p);
      p.connect(g);
      try { o.start(when); o.stop(when + t + 0.2); } catch (e) {}
    });
    /* 스캐너 비브라토 */
    var lfo = ctx.createOscillator();
    lfo.type = "sine";
    lfo.frequency.value = 6.2;
    var lg = ctx.createGain();
    lg.gain.value = peak * 0.06;
    lfo.connect(lg);
    lg.connect(g.gain);
    try { lfo.start(when); lfo.stop(when + t + 0.2); } catch (e) {}
  }

  /* ------------------------------------------------------------- 스트링 */

  function voiceStrings(midi, when, dur, vel, dest, opts) {
    var ctx = audio.ctx;
    var v = vel01(vel);
    var f = midiFreq(midi);
    var t = Math.max(0.3, Math.min(dur || 1, 8));
    var lp = ctx.createBiquadFilter();
    lp.type = "lowpass";
    lp.frequency.value = 2400 + 1200 * v;
    var g = ctx.createGain();
    var peak = (opts && opts.gain ? opts.gain : 0.22) * v;
    g.gain.setValueAtTime(0.0001, when);
    g.gain.linearRampToValueAtTime(peak, when + 0.16);
    g.gain.setValueAtTime(peak, when + Math.max(0.2, t * 0.85));
    g.gain.exponentialRampToValueAtTime(0.0001, when + t + 0.3);
    lp.connect(g);
    g.connect(dest);
    [-0.006, 0, 0.007].forEach(function (det) {
      var o = ctx.createOscillator();
      o.type = "sawtooth";
      o.frequency.value = f * (1 + det);
      var p = ctx.createGain();
      p.gain.value = 0.33;
      o.connect(p);
      p.connect(lp);
      try { o.start(when); o.stop(when + t + 0.4); } catch (e) {}
    });
    if (audio.reverb) {
      var send = ctx.createGain();
      send.gain.value = 0.2;
      g.connect(send);
      send.connect(audio.reverb);
    }
  }

  /* ------------------------------------------------------- 브라스 / 색소폰 */

  function voiceBrass(midi, when, dur, vel, dest, opts) {
    var ctx = audio.ctx;
    var v = vel01(vel);
    var f = midiFreq(midi);
    var t = Math.max(0.15, Math.min(dur || 0.5, 3));
    var lp = ctx.createBiquadFilter();
    lp.type = "lowpass";
    lp.Q.value = 2.2;
    lp.frequency.setValueAtTime(500, when);
    lp.frequency.exponentialRampToValueAtTime(1800 + 2200 * v, when + 0.06);
    lp.frequency.exponentialRampToValueAtTime(1100 + 900 * v, when + Math.min(t, 0.6));
    var shaper = ctx.createWaveShaper();
    shaper.curve = clipCurve(1.5);
    var g = ctx.createGain();
    var peak = (opts && opts.gain ? opts.gain : 0.26) * v;
    g.gain.setValueAtTime(0.0001, when);
    g.gain.linearRampToValueAtTime(peak, when + 0.035);
    g.gain.setValueAtTime(peak * 0.85, when + Math.max(0.1, t * 0.9));
    g.gain.exponentialRampToValueAtTime(0.0001, when + t + 0.15);
    [0, 0.004].forEach(function (det) {
      var o = ctx.createOscillator();
      o.type = "sawtooth";
      o.frequency.value = f * (1 + det);
      var p = ctx.createGain();
      p.gain.value = 0.5;
      o.connect(p);
      p.connect(lp);
      try { o.start(when); o.stop(when + t + 0.25); } catch (e) {}
    });
    var vib = ctx.createOscillator();
    vib.frequency.value = 5.2;
    var vg = ctx.createGain();
    vg.gain.setValueAtTime(0, when);
    vg.gain.linearRampToValueAtTime(f * 0.004, when + Math.min(0.4, t));
    vib.connect(vg);
    vg.connect(lp.frequency);
    try { vib.start(when); vib.stop(when + t + 0.25); } catch (e) {}
    lp.connect(shaper).connect(g).connect(dest);
    if (audio.reverb) {
      var send = ctx.createGain();
      send.gain.value = 0.14;
      g.connect(send);
      send.connect(audio.reverb);
    }
  }

  /* --------------------------------------------------------------- 신스 */

  function voiceSynth(midi, when, dur, vel, dest, opts) {
    var ctx = audio.ctx;
    var v = vel01(vel);
    var f = midiFreq(midi);
    var t = Math.max(0.12, Math.min(dur || 0.4, 4));
    var o = ctx.createOscillator();
    o.type = (opts && opts.square) ? "square" : "sawtooth";
    o.frequency.value = f;
    var lp = ctx.createBiquadFilter();
    lp.type = "lowpass";
    lp.frequency.setValueAtTime(4200 * v, when);
    lp.frequency.exponentialRampToValueAtTime(900, when + Math.min(t, 0.5));
    lp.Q.value = 4;
    var g = ctx.createGain();
    var peak = (opts && opts.gain ? opts.gain : 0.22) * v;
    g.gain.setValueAtTime(0.0001, when);
    g.gain.linearRampToValueAtTime(peak, when + 0.01);
    g.gain.exponentialRampToValueAtTime(0.0001, when + t + 0.1);
    o.connect(lp).connect(g).connect(dest);
    try { o.start(when); o.stop(when + t + 0.2); } catch (e) {}
  }

  function voiceBell(midi, when, dur, vel, dest, opts) {
    var ctx = audio.ctx;
    var v = vel01(vel);
    var f = midiFreq(midi);
    var t = Math.max(0.3, Math.min(dur || 0.8, 3));
    var g = ctx.createGain();
    var peak = (opts && opts.gain ? opts.gain : 0.24) * v;
    g.gain.setValueAtTime(0.0001, when);
    g.gain.linearRampToValueAtTime(peak, when + 0.004);
    g.gain.exponentialRampToValueAtTime(0.0001, when + t);
    g.connect(dest);
    [1, 2.76, 5.4, 8.93].forEach(function (r, i) {
      var o = ctx.createOscillator();
      o.type = "sine";
      o.frequency.value = f * r;
      var p = ctx.createGain();
      p.gain.value = [0.6, 0.25, 0.12, 0.06][i];
      o.connect(p);
      p.connect(g);
      try { o.start(when); o.stop(when + t + 0.1); } catch (e) {}
    });
  }

  /* -------------------------------------------------------------- 드럼 */

  var DRUM_SAMPLES = {
    35: "kick", 36: "kick",
    38: "snare", 40: "snare",
    37: "rim", 39: "clap",
    42: "hihat", 44: "hihat",
    41: "tom3", 43: "tom3", 45: "tom2", 47: "tom2", 48: "tom1", 50: "tom1"
  };

  function noiseSource(when, dur) {
    var ctx = audio.ctx;
    var src = ctx.createBufferSource();
    src.buffer = audio.noise;
    src.loop = true;
    try { src.start(when); src.stop(when + dur + 0.02); } catch (e) {}
    return src;
  }

  function env(ctx, when, peak, attack, decay) {
    var g = ctx.createGain();
    g.gain.setValueAtTime(0.0001, when);
    g.gain.linearRampToValueAtTime(peak, when + attack);
    g.gain.exponentialRampToValueAtTime(0.0001, when + attack + decay);
    return g;
  }

  function drumKick(when, v, dest) {
    var ctx = audio.ctx;
    var o = ctx.createOscillator();
    o.type = "sine";
    o.frequency.setValueAtTime(160 + 40 * v, when);
    o.frequency.exponentialRampToValueAtTime(46, when + 0.09);
    var g = env(ctx, when, 0.95 * v, 0.002, 0.34);
    if (typeof ctx.createWaveShaper === "function") {
      var sat = ctx.createWaveShaper();
      sat.curve = clipCurve(1.8);
      o.connect(g).connect(sat).connect(dest);
    } else {
      o.connect(g).connect(dest);
    }
    try { o.start(when); o.stop(when + 0.4); } catch (e) {}
    /* 비터 클릭 */
    var nz = noiseSource(when, 0.02);
    var hp = ctx.createBiquadFilter();
    hp.type = "bandpass";
    hp.frequency.value = 2200;
    var ng = env(ctx, when, 0.28 * v, 0.001, 0.018);
    nz.connect(hp).connect(ng).connect(dest);
  }

  function drumSnare(when, v, dest) {
    var ctx = audio.ctx;
    var o = ctx.createOscillator();
    o.type = "triangle";
    o.frequency.setValueAtTime(196, when);
    o.frequency.exponentialRampToValueAtTime(160, when + 0.06);
    var g = env(ctx, when, 0.42 * v, 0.001, 0.14);
    o.connect(g).connect(dest);
    try { o.start(when); o.stop(when + 0.2); } catch (e) {}
    var nz = noiseSource(when, 0.3);
    var bp = ctx.createBiquadFilter();
    bp.type = "bandpass";
    bp.frequency.value = 1750;
    bp.Q.value = 0.6;
    var hp = ctx.createBiquadFilter();
    hp.type = "highpass";
    hp.frequency.value = 5200;
    var g1 = env(ctx, when, 0.5 * v, 0.001, 0.15);
    var g2 = env(ctx, when, 0.22 * v, 0.001, 0.09);
    nz.connect(bp).connect(g1).connect(dest);
    nz.connect(hp).connect(g2).connect(dest);
  }

  function drumHat(when, v, dest, open) {
    var ctx = audio.ctx;
    var dur = open ? 0.34 : 0.055;
    /* 메탈릭 FM: 비정수 배율 사각파 합 → 하이패스 */
    var g = env(ctx, when, 0.16 * v, 0.001, dur);
    var hp = ctx.createBiquadFilter();
    hp.type = "highpass";
    hp.frequency.value = open ? 6800 : 8200;
    hp.Q.value = 0.9;
    [205.3, 304.4, 369.6, 522.7, 540.2, 800.1].forEach(function (r) {
      var o = ctx.createOscillator();
      o.type = "square";
      o.frequency.value = r * 6.4;
      o.connect(g);
      try { o.start(when); o.stop(when + dur + 0.05); } catch (e) {}
    });
    g.connect(hp).connect(dest);
    var nz = noiseSource(when, dur + 0.02);
    var bp = ctx.createBiquadFilter();
    bp.type = "bandpass";
    bp.frequency.value = 10000;
    bp.Q.value = 0.8;
    var ng = env(ctx, when, 0.1 * v, 0.001, dur * 0.9);
    nz.connect(bp).connect(ng).connect(dest);
  }

  function drumCymbal(when, v, dest, kind) {
    var ctx = audio.ctx;
    var dur = kind === "crash" ? 1.5 : kind === "ride" ? 0.7 : 0.9;
    var hp = ctx.createBiquadFilter();
    hp.type = "highpass";
    hp.frequency.value = kind === "ride" ? 5200 : 4200;
    var g = env(ctx, when, (kind === "ride" ? 0.2 : 0.24) * v, 0.002, dur);
    [1, 1.47, 2.09, 2.56, 3.13, 4.27].forEach(function (r) {
      var o = ctx.createOscillator();
      o.type = "square";
      o.frequency.value = 340 * r * (kind === "ride" ? 1.6 : 1.2);
      o.connect(g);
      try { o.start(when); o.stop(when + dur + 0.1); } catch (e) {}
    });
    g.connect(hp).connect(dest);
    var nz = noiseSource(when, dur + 0.1);
    var bp = ctx.createBiquadFilter();
    bp.type = "bandpass";
    bp.frequency.value = kind === "ride" ? 7200 : 5600;
    bp.Q.value = 0.5;
    var ng = env(ctx, when, 0.16 * v, 0.002, dur * 0.8);
    nz.connect(bp).connect(ng).connect(dest);
    if (audio.reverb) {
      var send = ctx.createGain();
      send.gain.value = 0.18;
      hp.connect(send);
      send.connect(audio.reverb);
    }
  }

  function drumTom(when, v, dest, midi) {
    var ctx = audio.ctx;
    var base = midi <= 43 ? 150 : midi <= 47 ? 200 : 260;
    var o = ctx.createOscillator();
    o.type = "sine";
    o.frequency.setValueAtTime(base * 1.6, when);
    o.frequency.exponentialRampToValueAtTime(base, when + 0.12);
    var g = env(ctx, when, 0.55 * v, 0.002, 0.28);
    o.connect(g).connect(dest);
    try { o.start(when); o.stop(when + 0.35); } catch (e) {}
    var nz = noiseSource(when, 0.08);
    var bp = ctx.createBiquadFilter();
    bp.type = "bandpass";
    bp.frequency.value = base * 4;
    var ng = env(ctx, when, 0.12 * v, 0.001, 0.05);
    nz.connect(bp).connect(ng).connect(dest);
  }

  function drumClap(when, v, dest) {
    var ctx = audio.ctx;
    for (var i = 0; i < 3; i++) {
      var nz = noiseSource(when + i * 0.012, 0.06);
      var bp = ctx.createBiquadFilter();
      bp.type = "bandpass";
      bp.frequency.value = 1400;
      bp.Q.value = 1.4;
      var g = env(ctx, when + i * 0.012, 0.3 * v, 0.001, 0.05);
      nz.connect(bp).connect(g).connect(dest);
    }
  }

  function playDrum(midi, when, dur, vel, dest, primed) {
    var ctx = audio.ctx;
    var v = vel01(vel);
    var m = Number(midi) || 36;
    /* 샘플 키트가 준비돼 있으면 그걸 먼저 */
    var sf = SF();
    if (audio.drumsFromSamples && primed && primed.samples && primed.samples.length) {
      var part = DRUM_SAMPLES[m];
      if (part) {
        var found = null;
        for (var i = 0; i < primed.samples.length; i++) {
          if (primed.samples[i].part === part) { found = primed.samples[i]; break; }
        }
        if (found) {
          playSample(found, found.midi, when, dur, vel, dest, { oneShot: true, gain: 1.0 });
          return;
        }
      }
    }
    if (m === 35 || m === 36) return drumKick(when, v, dest);
    if (m === 37) {
      var ctx2 = audio.ctx;
      var o = ctx2.createOscillator();
      o.type = "triangle";
      o.frequency.value = 820;
      var g = env(ctx2, when, 0.25 * v, 0.001, 0.06);
      o.connect(g).connect(dest);
      try { o.start(when); o.stop(when + 0.1); } catch (e) {}
      return;
    }
    if (m === 38 || m === 40) return drumSnare(when, v, dest);
    if (m === 39) return drumClap(when, v, dest);
    if (m === 42 || m === 44) return drumHat(when, v, dest, false);
    if (m === 46) return drumHat(when, v, dest, true);
    if (m === 49 || m === 57 || m === 52 || m === 55) return drumCymbal(when, v, dest, "crash");
    if (m === 51 || m === 53 || m === 59) return drumCymbal(when, v, dest, "ride");
    if (m >= 41 && m <= 50) return drumTom(when, v, dest, m);
    /* 그 외 퍼커션 */
    var o2 = ctx.createOscillator();
    o2.type = "sine";
    o2.frequency.value = midiFreq(m);
    var g2 = env(ctx, when, 0.2 * v, 0.001, 0.18);
    o2.connect(g2).connect(dest);
    try { o2.start(when); o2.stop(when + 0.25); } catch (e) {}
  }

  /* ------------------------------------------------------------- 디스패치 */

  var DRIVE_PROGRAMS = { 29: 1.7, 30: 2.4, 31: 1.4 };

  function play(p) {
    var ctx = audio.ctx || ensure();
    if (!ctx) return;
    var when = Math.max(p.when || 0, ctx.currentTime + 0.001);
    var dest = p.dest || audio.master;
    if (!dest) return;
    var program = p.program == null ? 0 : p.program;
    var isDrum = !!p.isDrum || program === undefined && p.channel === 9;

    if (isDrum || p.family === "drums") {
      playDrum(p.midi, when, p.dur, p.vel, dest, p.drumKit);
      return;
    }

    /* 1) 리얼 음원 */
    var sf = SF();
    if (audio.soundfont && sf) {
      var sample = sf.nearest(program, p.midi);
      if (sample) {
        var gain = p.family === "bass" ? 0.9 : p.family === "guitar" ? 0.8 : 0.82;
        playSample(sample, p.midi, when, p.dur, p.vel, dest, {
          gain: gain,
          send: p.family === "guitar" ? 0.09 : 0.12
        });
        return;
      }
    }

    /* 2) 내장 신스 (계열별) */
    var family = p.family || (MIDIAPI() ? MIDIAPI().familyOf(program, false) : "piano");
    if (family === "guitar") {
      voiceGuitar(p.midi, when, p.dur, p.vel, dest, { drive: DRIVE_PROGRAMS[program] || 1 });
    } else if (family === "bass") {
      voiceBass(p.midi, when, p.dur, p.vel, dest, {});
    } else if (family === "piano") {
      if (program >= 4 && program <= 5) voiceEP(p.midi, when, p.dur, p.vel, dest, {});
      else voicePiano(p.midi, when, p.dur, p.vel, dest, {});
    } else if (family === "organ") {
      voiceOrgan(p.midi, when, p.dur, p.vel, dest, {});
    } else if (family === "strings" || family === "ensemble") {
      voiceStrings(p.midi, when, p.dur, p.vel, dest, {});
    } else if (family === "brass" || family === "reed") {
      voiceBrass(p.midi, when, p.dur, p.vel, dest, {});
    } else if (family === "chromatic" || family === "percussive") {
      voiceBell(p.midi, when, p.dur, p.vel, dest, {});
    } else {
      voiceSynth(p.midi, when, p.dur, p.vel, dest, { square: program >= 80 && program <= 83 });
    }
  }

  /** 프로그램 번호 목록을 직접 미리 받는다 (재즈 백킹: 피아노·베이스·기타 + 드럼) */
  function preparePrograms(programs) {
    var ctx = audio.ctx || ensure();
    if (!ctx) return Promise.resolve(0);
    var sf = SF();
    if (!sf || !audio.soundfont) return Promise.resolve(0);
    var names = {};
    var md = MIDIAPI();
    if (md && md.GM_NAMES) md.GM_NAMES.forEach(function (n, i) { names[i] = sf.slug(n); });
    var list = (programs || []).slice(0, 4);
    return Promise.all([
      sf.preload(ctx, list, names),
      loadDrumKit(["kick", "snare", "hihat", "tom1", "tom2", "tom3"]).then(function (kit) {
        if (kit) audio.drumsFromSamples = true;
        return kit;
      })
    ]).then(function (res) { return (res[0] || []).length; });
  }

  /**
   * 트랙 목록에 필요한 악기를 미리 받아 둔다.
   * @returns Promise<{loaded:number, failed:number}>
   */
  function prepareTracks(tracks, opts) {
    var ctx = audio.ctx || ensure();
    if (!ctx) return Promise.resolve({ loaded: 0, failed: 0 });
    var sf = SF();
    if (!sf || !audio.soundfont) return Promise.resolve({ loaded: 0, failed: 0 });
    var names = {};
    var md = MIDIAPI();
    if (md && md.GM_NAMES) {
      md.GM_NAMES.forEach(function (n, i) { names[i] = sf.slug(n); });
    }
    var programs = [];
    var ranked = (tracks || []).filter(function (t) {
      return t && !t.isDrum && t.role !== "drums" && t.family !== "drums" && t.notes && t.notes.length;
    }).sort(function (a, b) { return (b.notes.length || 0) - (a.notes.length || 0); });
    ranked.forEach(function (t) {
      var prog = t.program == null ? 0 : t.program;
      if (programs.indexOf(prog) < 0) programs.push(t.program == null ? 0 : t.program);
    });
    /* 모바일 데이터를 아끼기 위해 한 곡에 최대 4개 악기만 받는다 (나머지는 내장 신스) */
    programs = programs.slice(0, 4);
    var drumParts = ["kick", "snare", "hihat", "tom1", "tom2", "tom3"];
    var jobs = [sf.preload(ctx, programs, names)];
    jobs.push(loadDrumKit(drumParts).then(function (kit) {
      if (kit) audio.drumsFromSamples = true;
      return kit;
    }));
    return Promise.all(jobs).then(function (res) {
      var loaded = (res[0] || []).length;
      var failedCount = programs.filter(function (p) { return !sf.has(p, names) && sf.isFailed(p, names); }).length;
      return { loaded: loaded, failed: failedCount, programs: programs };
    });
  }

  /* 드럼 원샷 샘플: Tone.js 공개 샘플(acoustic-kit) — CORS 허용 */
  var DRUM_BASE = ""; /* 오프라인 미니앱: 외부 샘플을 받지 않습니다 */
  var drumKit = null;
  var drumPending = null;

  function loadDrumKit(parts) {
    return Promise.resolve(null);
    /* 오프라인 미니앱에서는 외부 드럼 샘플을 받지 않고 내장 신스 드럼만 씁니다 */
    if (drumKit) return Promise.resolve(drumKit);
    if (drumPending) return drumPending;
    if (typeof fetch !== "function") return Promise.resolve(null);
    var ctx = audio.ctx;
    drumKit = { samples: [] };
    drumPending = Promise.all(
      (parts || ["kick", "snare", "hihat", "tom1", "tom2", "tom3"]).map(function (part) {
        return fetch(DRUM_BASE + part + ".mp3", { mode: "cors" })
          .then(function (r) {
            if (!r.ok) throw new Error("HTTP " + r.status);
            return r.arrayBuffer();
          })
          .then(function (ab) {
            return new Promise(function (resolve) {
              ctx.decodeAudioData(ab, function (buf) {
                drumKit.samples.push({ part: part, midi: 36, buffer: buf });
                resolve(true);
              }, function () { resolve(false); });
            });
          })
          .catch(function () { return false; });
      })
    ).then(function () {
      drumPending = null;
      return drumKit.samples.length ? drumKit : null;
    });
    return drumPending;
  }

  return {
    ensure: ensure,
    audio: audio,
    setMaster: setMaster,
    useSoundfont: useSoundfont,
    isSoundfontOn: function () { return audio.soundfont; },
    play: play,
    playDrum: playDrum,
    prepareTracks: prepareTracks,
    preparePrograms: preparePrograms,
    loadDrumKit: loadDrumKit,
    midiFreq: midiFreq,
    ksBuffer: ksBuffer,
    clipCurve: clipCurve,
    voices: {
      guitar: voiceGuitar,
      bass: voiceBass,
      piano: voicePiano,
      ep: voiceEP,
      organ: voiceOrgan,
      strings: voiceStrings,
      brass: voiceBrass,
      synth: voiceSynth,
      bell: voiceBell
    }
  };
});
