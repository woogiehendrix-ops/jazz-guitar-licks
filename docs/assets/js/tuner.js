/*!
 * JGATUNER / RGMTUNER — 내장 크로매틱 기타 튜너
 * ---------------------------------------------------------------
 *  · 마이크(Web Audio) + 자기상관(Autocorrelation) 피치 검출
 *  · 가장 가까운 음이름(E2·A2…) · 주파수(Hz) · 센트 오차(−50~+50)
 *  · ±5 cent 안이면 IN TUNE
 *  · 프리셋: Standard / Eb(반음 내림) / Drop D
 *  · 줄 버튼(6E·5A…)으로 기준음 재생 (마이크 없이 조용히 맞출 때)
 *  · 닫으면 마이크 스트림과 AudioContext를 즉시 해제
 *
 * 브라우저에서는 window.JGA.Tuner / window.RGM.Tuner 로,
 * Node 테스트에서는 detectPitch·freqToNote 등 순수 함수를 export 합니다.
 */
(function (root, factory) {
  var api = factory();
  if (typeof module === "object" && module.exports) module.exports = api;
  else {
    root.JGATUNER = api;
    if (root.JGA) root.JGA.Tuner = api;
    if (root.RGM) root.RGM.Tuner = api;
  }
})(typeof self !== "undefined" ? self : this, function () {
  "use strict";

  var NOTE_NAMES = ["C", "C#", "D", "Eb", "E", "F", "F#", "G", "Ab", "A", "Bb", "B"];

  var PRESETS = {
    standard: { label: "Standard (E A D G B E)", notes: ["E2", "A2", "D3", "G3", "B3", "E4"], labels: ["6 E", "5 A", "4 D", "3 G", "2 B", "1 e"] },
    eb: { label: "Eb 반음 내림 (Eb Ab Db Gb Bb Eb)", notes: ["Eb2", "Ab2", "Db3", "Gb3", "Bb3", "Eb4"], labels: ["6 Eb", "5 Ab", "4 Db", "3 Gb", "2 Bb", "1 Eb"] },
    dropd: { label: "Drop D (D A D G B e)", notes: ["D2", "A2", "D3", "G3", "B3", "E4"], labels: ["6 D", "5 A", "4 D", "3 G", "2 B", "1 e"] }
  };

  function noteToMidi(name) {
    var m = /^([A-Ga-g])([#b]?)(-?\d)$/.exec(String(name || "").trim());
    if (!m) return null;
    var pc = { C: 0, D: 2, E: 4, F: 5, G: 7, A: 9, B: 11 }[m[1].toUpperCase()];
    if (m[2] === "#") pc += 1;
    if (m[2] === "b") pc -= 1;
    return pc + 12 * (parseInt(m[3], 10) + 1);
  }

  function noteFreq(name, a4) {
    var midi = noteToMidi(name);
    if (midi == null) return 0;
    return (a4 || 440) * Math.pow(2, (midi - 69) / 12);
  }

  /** 주파수 → 가장 가까운 음이름/센트 */
  function freqToNote(freq, a4) {
    if (!freq || freq <= 0) return null;
    a4 = a4 || 440;
    var midi = 69 + 12 * Math.log2(freq / a4);
    var nearest = Math.round(midi);
    var cents = Math.round((midi - nearest) * 100);
    var idx = ((nearest % 12) + 12) % 12;
    var octave = Math.floor(nearest / 12) - 1;
    return {
      midi: nearest,
      note: NOTE_NAMES[idx],
      name: NOTE_NAMES[idx] + octave,
      octave: octave,
      cents: cents,
      freq: freq
    };
  }

  /**
   * 자기상관 피치 검출 (McLeod NSDF — 정규화 제곱차 함수)
   * buf: Float32Array 시간영역 샘플, sampleRate: Hz
   * 반환: { freq, clarity, rms }
   */
  function detectPitch(buf, sampleRate, opts) {
    opts = opts || {};
    var n = Math.min(buf.length, opts.window || 1024);
    if (!n || !sampleRate) return { freq: 0, clarity: 0, rms: 0 };
    var i;
    var energy = 0;
    for (i = 0; i < n; i++) energy += buf[i] * buf[i];
    var rms = Math.sqrt(energy / n);
    if (rms < (opts.threshold == null ? 0.008 : opts.threshold)) return { freq: 0, clarity: 0, rms: rms };
    var minLag = Math.max(2, Math.floor(sampleRate / 1300));
    var maxLag = Math.min(n - 2, Math.floor(sampleRate / 72));
    if (maxLag <= minLag) return { freq: 0, clarity: 0, rms: rms };

    /* NSDF[lag] = 2·Σ x[i]x[i+lag] / Σ (x[i]² + x[i+lag]²) */
    var nsdf = new Float32Array(maxLag + 2);
    for (var lag = minLag; lag <= maxLag + 1 && lag < n; lag++) {
      var sum = 0;
      var denom = 0;
      var limit = n - lag;
      for (i = 0; i < limit; i++) {
        var a = buf[i];
        var b = buf[i + lag];
        sum += a * b;
        denom += a * a + b * b;
      }
      nsdf[lag] = denom > 1e-12 ? (2 * sum) / denom : 0;
    }

    /* 0 지연 부근의 초기 봉우리를 지나 첫 골짜기 이후에서 고른다 */
    var start = minLag;
    while (start < maxLag && nsdf[start] > 0.01) start++;
    var maxVal = 0;
    for (i = start; i <= maxLag; i++) if (nsdf[i] > maxVal) maxVal = nsdf[i];
    if (maxVal < (opts.minClarity == null ? 0.45 : opts.minClarity)) {
      return { freq: 0, clarity: maxVal, rms: rms };
    }
    var peak = -1;
    for (i = Math.max(start + 1, minLag); i < maxLag; i++) {
      if (nsdf[i] >= nsdf[i - 1] && nsdf[i] >= nsdf[i + 1] && nsdf[i] >= maxVal * 0.9) { peak = i; break; }
    }
    if (peak < 0) return { freq: 0, clarity: maxVal, rms: rms };

    var y0 = nsdf[peak - 1];
    var y1 = nsdf[peak];
    var y2 = nsdf[peak + 1];
    var d = y0 - 2 * y1 + y2;
    var shift = Math.abs(d) > 1e-9 ? (0.5 * (y0 - y2)) / d : 0;
    if (shift > 0.5) shift = 0.5;
    if (shift < -0.5) shift = -0.5;
    var lagFine = peak + shift;
    var freq = sampleRate / lagFine;
    return { freq: freq, clarity: y1, rms: rms };
  }

  /* ================================================================
   * UI (브라우저 전용)
   * ============================================================== */

  var instance = null;

  function fmtCents(c) {
    if (c === 0) return "0 cent";
    return (c > 0 ? "+" : "−") + Math.abs(c) + " cent";
  }

  function open(opts) {
    if (typeof document === "undefined") return null;
    if (instance) instance.close();
    opts = opts || {};
    var theme = opts.theme || "jazz";
    var host = opts.mount || document.body;

    var wrap = document.createElement("div");
    wrap.className = "tuner-backdrop" + (theme === "rock" ? " tuner-rock" : " tuner-jazz");
    wrap.setAttribute("data-tuner", "");
    wrap.innerHTML =
      '<div class="tuner-card" role="dialog" aria-modal="true" aria-label="크로매틱 기타 튜너">' +
      '<div class="tuner-head"><h3>🎚️ 크로매틱 튜너</h3>' +
      '<button class="tuner-x" type="button" aria-label="튜너 닫기">×</button></div>' +
      '<div class="tuner-body">' +
      '<div class="tuner-read"><div class="tuner-note" data-note>–</div>' +
      '<div class="tuner-freq" data-freq>— Hz</div></div>' +
      '<div class="tuner-gauge"><div class="tuner-zone"></div><div class="tuner-needle" data-needle></div></div>' +
      '<div class="tuner-scale"><span>−50</span><span>0</span><span>+50</span></div>' +
      '<div class="tuner-cents" data-cents>— cent</div>' +
      '<div class="tuner-status" data-status>마이크를 켜는 중…</div>' +
      '<div class="tuner-row"><label class="tuner-preset">튜닝 <select data-preset></select></label>' +
      '</div>' +
      '<div class="tuner-row tuner-refs" data-refs></div>' +
      '<p class="tuner-help">줄 버튼을 누르면 그 줄의 기준음이 울립니다. 마이크 권한이 없거나 조용히 맞출 때 쓰세요.</p>' +
      "</div></div>";
    host.appendChild(wrap);

    var els = {
      wrap: wrap,
      note: wrap.querySelector("[data-note]"),
      freq: wrap.querySelector("[data-freq]"),
      needle: wrap.querySelector("[data-needle]"),
      cents: wrap.querySelector("[data-cents]"),
      status: wrap.querySelector("[data-status]"),
      preset: wrap.querySelector("[data-preset]"),
      refs: wrap.querySelector("[data-refs]")
    };

    var state = {
      preset: opts.preset || "standard",
      stream: null,
      ctx: null,
      analyser: null,
      buffer: null,
      timer: null,
      toneCtx: null,
      closed: false
    };

    var presetKeys = Object.keys(PRESETS);
    els.preset.innerHTML = presetKeys.map(function (k) {
      return '<option value="' + k + '">' + PRESETS[k].label + "</option>";
    }).join("");
    els.preset.value = state.preset;

    function renderRefs() {
      var p = PRESETS[state.preset];
      els.refs.innerHTML = p.labels.map(function (label, i) {
        return '<button type="button" class="tuner-ref" data-ref="' + i + '"><b>' + label + "</b><span>" + p.notes[i] + "</span></button>";
      }).join("");
      els.refs.querySelectorAll("[data-ref]").forEach(function (btn) {
        btn.addEventListener("click", function () {
          var i = Number(btn.dataset.ref);
          playTone(PRESETS[state.preset].notes[i]);
          els.refs.querySelectorAll(".tuner-ref").forEach(function (b) { b.classList.remove("on"); });
          btn.classList.add("on");
          setTimeout(function () { btn.classList.remove("on"); }, 1200);
        });
      });
    }

    function playTone(name) {
      try {
        if (!state.toneCtx) {
          var AC = window.AudioContext || window.webkitAudioContext;
          state.toneCtx = new AC();
        }
        var c = state.toneCtx;
        if (c.state === "suspended") c.resume();
        var f = noteFreq(name);
        var t = c.currentTime + 0.03;
        var g = c.createGain();
        g.gain.setValueAtTime(0.0001, t);
        g.gain.linearRampToValueAtTime(0.22, t + 0.02);
        g.gain.setTargetAtTime(0.0001, t + 1.6, 0.18);
        var osc = c.createOscillator();
        osc.type = "triangle";
        osc.frequency.value = f;
        var osc2 = c.createOscillator();
        osc2.type = "sine";
        osc2.frequency.value = f * 2;
        var g2 = c.createGain();
        g2.gain.value = 0.2;
        osc.connect(g); osc2.connect(g2); g2.connect(g);
        g.connect(c.destination);
        osc.start(t); osc2.start(t);
        osc.stop(t + 2.4); osc2.stop(t + 2.4);
      } catch (e) { /* 오디오 미지원 */ }
    }

    function paint(result) {
      if (!result || !result.freq) {
        els.note.textContent = "–";
        els.freq.textContent = "— Hz";
        els.cents.textContent = "— cent";
        els.needle.style.left = "50%";
        els.wrap.classList.remove("in-tune", "sharp", "flat");
        return;
      }
      var info = freqToNote(result.freq);
      els.note.textContent = info.name;
      els.freq.textContent = result.freq.toFixed(1) + " Hz";
      els.cents.textContent = fmtCents(info.cents);
      var pct = Math.max(0, Math.min(100, ((info.cents + 50) / 100) * 100));
      els.needle.style.left = pct + "%";
      els.wrap.classList.toggle("in-tune", Math.abs(info.cents) <= 5);
      els.wrap.classList.toggle("sharp", info.cents > 5);
      els.wrap.classList.toggle("flat", info.cents < -5);
      els.status.textContent = Math.abs(info.cents) <= 5 ? "IN TUNE ✓" : (info.cents > 0 ? "조금 높습니다 · 줄을 조금 풀어 주세요" : "조금 낮습니다 · 줄을 조금 조여 주세요");
      els.status.className = "tuner-status" + (Math.abs(info.cents) <= 5 ? " ok" : "");
    }

    function loop() {
      if (state.closed || !state.analyser) return;
      state.analyser.getFloatTimeDomainData(state.buffer);
      var res = detectPitch(state.buffer, state.ctx.sampleRate);
      lastClarity = lastClarity == null ? res.clarity : (lastClarity * 0.6 + res.clarity * 0.4);
      if (res.freq) paint(res);
      else if (els.note.textContent !== "–") {
        els.note.textContent = "–";
        els.freq.textContent = "— Hz";
        els.cents.textContent = "— cent";
        els.status.textContent = "소리를 기다리는 중…";
        els.status.className = "tuner-status";
        els.needle.style.left = "50%";
        els.wrap.classList.remove("in-tune", "sharp", "flat");
      }
    }
    var lastClarity = null;

    function startMic() {
      if (!navigator.mediaDevices || !navigator.mediaDevices.getUserMedia) {
        els.status.textContent = "이 브라우저에서는 마이크를 쓸 수 없습니다 · 줄 버튼으로 기준음을 들으세요";
        els.status.className = "tuner-status warn";
        return;
      }
      navigator.mediaDevices.getUserMedia({
        audio: { echoCancellation: false, autoGainControl: false, noiseSuppression: false }
      }).then(function (stream) {
        if (state.closed) {
          stream.getTracks().forEach(function (t) { t.stop(); });
          return;
        }
        state.stream = stream;
        var AC = window.AudioContext || window.webkitAudioContext;
        state.ctx = new AC();
        var src = state.ctx.createMediaStreamSource(stream);
        state.analyser = state.ctx.createAnalyser();
        state.analyser.fftSize = 2048;
        state.analyser.smoothingTimeConstant = 0.4;
        state.buffer = new Float32Array(state.analyser.fftSize);
        src.connect(state.analyser);
        els.status.textContent = "줄을 튕겨 주세요";
        els.status.className = "tuner-status";
        state.timer = setInterval(loop, 90);
      }).catch(function (err) {
        if (state.closed) return;
        els.status.textContent = "마이크를 켤 수 없습니다 (" + (err && err.name ? err.name : "권한 없음") + ") · 줄 버튼으로 기준음을 들으세요";
        els.status.className = "tuner-status warn";
      });
    }

    function closeCore() {
      if (state.closed) return;
      state.closed = true;
      document.removeEventListener("keydown", wrap._keydown);
      if (state.timer) { clearInterval(state.timer); state.timer = null; }
      if (state.stream) {
        try { state.stream.getTracks().forEach(function (t) { t.stop(); }); } catch (e) { /* noop */ }
        state.stream = null;
      }
      if (state.ctx) {
        try { state.ctx.close(); } catch (e) { /* noop */ }
        state.ctx = null;
      }
      if (state.toneCtx) {
        try { state.toneCtx.close(); } catch (e) { /* noop */ }
        state.toneCtx = null;
      }
      if (wrap.parentNode) wrap.parentNode.removeChild(wrap);
      if (instance === api) instance = null;
      if (typeof opts.onClose === "function") opts.onClose();
    }

    els.preset.addEventListener("change", function () {
      state.preset = els.preset.value;
      renderRefs();
    });
    els.wrap.querySelector(".tuner-x").addEventListener("click", function () { closeCore(); });
    els.wrap.addEventListener("click", function (e) {
      if (e.target === els.wrap) closeCore();
    });
    wrap._keydown = function (e) { if (e.key === "Escape") closeCore(); };
    document.addEventListener("keydown", wrap._keydown);

    renderRefs();
    startMic();
    var api = {
      close: closeCore,
      element: wrap,
      setPreset: function (k) {
        if (!PRESETS[k]) return;
        state.preset = k;
        els.preset.value = k;
        renderRefs();
      },
      isMicActive: function () { return !!state.stream; }
    };
    instance = api;
    return api;
  }

  return {
    PRESETS: PRESETS,
    NOTE_NAMES: NOTE_NAMES,
    noteToMidi: noteToMidi,
    noteFreq: noteFreq,
    freqToNote: freqToNote,
    detectPitch: detectPitch,
    open: open,
    close: function () { if (instance) instance.close(); },
    isOpen: function () { return !!instance; }
  };
});
