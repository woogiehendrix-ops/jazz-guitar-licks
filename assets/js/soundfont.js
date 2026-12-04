/*!
 * RGM SOUNDFONT — General MIDI 리얼 음원 로더 (v20)
 * ============================================================================
 *  · 공개 CDN(gleitz.github.io/midi-js-soundfonts, FluidR3_GM)에서 필요한
 *    GM 악기 샘플만 비동기로 받아 디코딩·캐싱한다. (CORS: access-control-allow-origin: *)
 *  · 드럼은 이 사운드폰트에 키트가 없어 내장 신스 드럼을 쓴다.
 *  · 한 번 받은 악기는 IndexedDB 에 저장해 다음 방문에는 즉시 쓴다.
 *  · 네트워크/디코딩 실패 시 조용히 내장 신스로 폴백한다.
 *
 *  사용:  Soundfont.preload(ctx, [30, 33])  →  Soundfont.get(30)
 * ============================================================================
 */
(function (root, factory) {
  var api = factory();
  if (typeof module === "object" && module.exports) module.exports = api;
  else {
    root.RGM = root.RGM || {};
    root.RGM.Soundfont = api;
  }
})(typeof self !== "undefined" ? self : this, function () {
  "use strict";

  var BASE = "https://gleitz.github.io/midi-js-soundfonts/FluidR3_GM/";
  var TIMEOUT_MS = 15000;
  var DB_NAME = "rgm-soundfont-v1";
  var STORE = "instruments";

  var cache = {};          /* stem → {samples:[{midi,buffer}], loadedAt} */
  var pending = {};        /* stem → Promise */
  var failed = {};         /* stem → true */
  var listeners = [];
  var config = { enabled: true, base: BASE };
  var stats = { fetched: 0, cached: 0, failed: 0, decoded: 0, bytes: 0 };

  /* GM 프로그램 → 사운드폰트 파일명 (기본은 이름 규칙, 예외만 표에) */
  var STEM_ALIAS = { 3: "honkytonk_piano", 109: "bagpipe" };

  function stemFor(program, names) {
    if (STEM_ALIAS[program]) return STEM_ALIAS[program];
    if (names && names[program]) return names[program];
    return null;
  }

  function slug(name) {
    return String(name || "")
      .toLowerCase()
      .replace(/[()]/g, "")
      .replace(/[^a-z0-9]+/g, "_")
      .replace(/^_+|_+$/g, "");
  }

  function emit(event) {
    listeners.forEach(function (cb) {
      try { cb(event); } catch (e) { /* noop */ }
    });
  }

  function onStatus(cb) {
    listeners.push(cb);
    return function () {
      listeners = listeners.filter(function (f) { return f !== cb; });
    };
  }

  /* ------------------------------------------------------------- IndexedDB */

  function openDB() {
    return new Promise(function (resolve) {
      if (typeof indexedDB === "undefined") return resolve(null);
      var req;
      try {
        req = indexedDB.open(DB_NAME, 1);
      } catch (e) {
        return resolve(null);
      }
      req.onupgradeneeded = function () {
        try { req.result.createObjectStore(STORE); } catch (e) { /* noop */ }
      };
      req.onsuccess = function () { resolve(req.result); };
      req.onerror = function () { resolve(null); };
      req.onblocked = function () { resolve(null); };
      setTimeout(function () { resolve(req.result || null); }, 2500);
    });
  }

  var dbPromise = null;
  function db() {
    if (!dbPromise) dbPromise = openDB();
    return dbPromise;
  }

  function idbGet(key) {
    return db().then(function (d) {
      if (!d) return null;
      return new Promise(function (resolve) {
        try {
          var tx = d.transaction(STORE, "readonly");
          var rq = tx.objectStore(STORE).get(key);
          rq.onsuccess = function () { resolve(rq.result || null); };
          rq.onerror = function () { resolve(null); };
        } catch (e) { resolve(null); }
      });
    });
  }

  function idbPut(key, value) {
    return db().then(function (d) {
      if (!d) return false;
      return new Promise(function (resolve) {
        try {
          var tx = d.transaction(STORE, "readwrite");
          tx.objectStore(STORE).put(value, key);
          tx.oncomplete = function () { resolve(true); };
          tx.onerror = function () { resolve(false); };
        } catch (e) { resolve(false); }
      });
    });
  }

  /* ------------------------------------------------------------------ fetch */

  function fetchText(url) {
    var ctrl = typeof AbortController !== "undefined" ? new AbortController() : null;
    var timer = setTimeout(function () { if (ctrl) ctrl.abort(); }, TIMEOUT_MS);
    return fetch(url, ctrl ? { signal: ctrl.signal, mode: "cors" } : { mode: "cors" })
      .then(function (res) {
        clearTimeout(timer);
        if (!res.ok) throw new Error("HTTP " + res.status);
        return res.text();
      })
      .catch(function (e) {
        clearTimeout(timer);
        throw e;
      });
  }

  /* "MIDI.Soundfont.distortion_guitar = { ... };" → JSON 객체 */
  function parseSoundfont(text) {
    /* 파일 앞부분에도 'var MIDI = {};' 같은 중괄호가 있어 대입 지점부터 자른다 */
    var marker = text.lastIndexOf("= {");
    var i = marker >= 0 ? marker + 2 : text.indexOf("{");
    if (i < 0) throw new Error("사운드폰트 형식이 아닙니다");
    var j = text.lastIndexOf("}");
    if (j <= i) throw new Error("사운드폰트 형식이 아닙니다");
    var json = text.slice(i, j + 1);
    /* 파일 끝에 붙는 마지막 쉼표(비표준 JSON) 제거 */
    json = json.replace(/,\s*}/g, "}");
    return JSON.parse(json);
  }

  var NOTE_INDEX = { C: 0, D: 2, E: 4, F: 5, G: 7, A: 9, B: 11 };

  function noteToMidi(name) {
    var m = /^([A-Ga-g])([#b]?)(-?\d+)$/.exec(String(name).trim());
    if (!m) return null;
    var pc = NOTE_INDEX[m[1].toUpperCase()];
    if (m[2] === "#") pc += 1;
    if (m[2] === "b") pc -= 1;
    return pc + (Number(m[3]) + 1) * 12;
  }

  function b64ToArrayBuffer(b64) {
    var bin = atob(b64);
    var len = bin.length;
    var bytes = new Uint8Array(len);
    for (var i = 0; i < len; i++) bytes[i] = bin.charCodeAt(i);
    return bytes.buffer;
  }

  function decodeSamples(ctx, data) {
    var notes = Object.keys(data);
    var out = [];
    var chain = Promise.resolve();
    notes.forEach(function (note) {
      var midi = noteToMidi(note);
      var uri = data[note];
      if (midi === null || !uri) return;
      var b64 = String(uri).split(",")[1];
      if (!b64) return;
      chain = chain.then(function () {
        return new Promise(function (resolve) {
          var buf;
          try { buf = b64ToArrayBuffer(b64); } catch (e) { return resolve(); }
          /* decodeAudioData 는 ArrayBuffer 를 detach 하므로 복사본을 넘긴다 */
          ctx.decodeAudioData(
            buf.slice(0),
            function (audioBuf) {
              out.push({ midi: midi, buffer: audioBuf });
              stats.decoded++;
              resolve();
            },
            function () { resolve(); }
          );
        });
      });
    });
    return chain.then(function () {
      out.sort(function (a, b) { return a.midi - b.midi; });
      return out;
    });
  }

  /* --------------------------------------------------------------- public */

  function load(ctx, program, names) {
    var stem = stemFor(program, names) || (names && names[program]);
    if (!stem) return Promise.resolve(null);
    if (cache[stem]) return Promise.resolve(cache[stem]);
    if (failed[stem]) return Promise.resolve(null);
    if (pending[stem]) return pending[stem];
    if (!config.enabled) return Promise.resolve(null);

    emit({ type: "start", stem: stem, program: program });

    pending[stem] = idbGet("f:" + stem)
      .then(function (cachedText) {
        if (cachedText) {
          stats.cached++;
          return cachedText;
        }
        return fetchText(config.base + stem + "-mp3.js").then(function (text) {
          stats.fetched++;
          stats.bytes += text.length;
          idbPut("f:" + stem, text);
          return text;
        });
      })
      .then(function (text) {
        var data = parseSoundfont(text);
        return decodeSamples(ctx, data);
      })
      .then(function (samples) {
        if (!samples || !samples.length) throw new Error("샘플 없음");
        cache[stem] = { stem: stem, program: program, samples: samples, loadedAt: Date.now() };
        delete pending[stem];
        emit({ type: "loaded", stem: stem, program: program, count: samples.length, samples: samples });
        return cache[stem];
      })
      .catch(function (err) {
        failed[stem] = true;
        stats.failed++;
        delete pending[stem];
        emit({ type: "error", stem: stem, program: program, error: String(err && err.message || err) });
        return null;
      });
    return pending[stem];
  }

  /** 여러 GM 프로그램을 한꺼번에 (동시 2개씩) */
  function preload(ctx, programs, names) {
    var list = [];
    var seen = {};
    (programs || []).forEach(function (p) {
      if (p === undefined || p === null) return;
      var key = String(p);
      if (seen[key]) return;
      seen[key] = true;
      list.push(p);
    });
    if (!list.length) return Promise.resolve([]);
    var out = [];
    var chain = Promise.resolve();
    var running = [];
    list.forEach(function (p) {
      chain = chain.then(function () {
        var job = load(ctx, p, names).then(function (r) {
          if (r) out.push(r);
          running = running.filter(function (x) { return x !== job; });
          return r;
        });
        running.push(job);
        if (running.length >= 2) {
          return Promise.race(running).then(function () { return job; });
        }
        return job;
      });
    });
    return chain.then(function () { return out; });
  }

  function get(program, names) {
    var stem = stemFor(program, names) || (names && names[program]);
    return stem ? cache[stem] || null : null;
  }

  function has(program, names) {
    return !!get(program, names);
  }

  /** 프로그램 → 가장 가까운 샘플 (음높이 이동은 playbackRate 로) */
  function nearest(program, midi, names) {
    var inst = get(program, names);
    if (!inst) return null;
    var best = null;
    var bestDist = 999;
    for (var i = 0; i < inst.samples.length; i++) {
      var s = inst.samples[i];
      var d = Math.abs(s.midi - midi);
      if (d < bestDist) {
        bestDist = d;
        best = s;
      }
    }
    return best;
  }

  return {
    config: config,
    stats: stats,
    slug: slug,
    stemFor: stemFor,
    load: load,
    preload: preload,
    get: get,
    has: has,
    nearest: nearest,
    onStatus: onStatus,
    noteToMidi: noteToMidi,
    isFailed: function (p, names) {
      var stem = stemFor(p, names) || (names && names[p]);
      return !!(stem && failed[stem]);
    },
    isPending: function (p, names) {
      var stem = stemFor(p, names) || (names && names[p]);
      return !!(stem && pending[stem]);
    },
    clearCache: function () {
      cache = {};
      failed = {};
      pending = {};
    }
  };
});
