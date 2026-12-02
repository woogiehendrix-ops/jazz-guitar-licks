#!/usr/bin/env node
/**
 * 내장 크로매틱 튜너 테스트 — 재즈 앱
 * 실행: node tests/tuner_test.js
 *
 * 1) 순수 함수: 음이름↔주파수, 센트 계산, 프리셋, 자기상관 피치 검출
 * 2) jsdom: 튜너 모달 열기·프리셋 전환·줄 기준음·닫을 때 마이크 해제
 */
const path = require("path");
const fs = require("fs");
const assert = require("assert");
let jsdom;
try {
  jsdom = require("jsdom");
} catch (e) {
  jsdom = require("/workspace/work/domtest/node_modules/jsdom");
}
const { JSDOM, VirtualConsole } = jsdom;
const T = require(path.join(__dirname, "..", "assets", "js", "tuner.js"));

const DOC = path.join(__dirname, "..", "docs", "index.html");
let passed = 0;
function ok(name) { passed++; console.log("  ✓ " + name); }
function fail(name, e) { console.error("  ✗ " + name + "\n    " + (e && e.stack ? e.stack : e)); process.exitCode = 1; }
async function test(name, fn) { try { await fn(); ok(name); } catch (e) { fail(name, e); } }

function sine(freq, sampleRate, n, harmonics) {
  const b = new Float32Array(n);
  harmonics = harmonics || [1];
  for (let i = 0; i < n; i++) {
    let v = 0;
    for (let h = 0; h < harmonics.length; h++) {
      v += harmonics[h] * Math.sin((2 * Math.PI * freq * (h + 1) * i) / sampleRate);
    }
    b[i] = v * 0.3;
  }
  return b;
}

console.log("튜너 테스트 — 재즈 앱");

(async () => {
  /* ------------------------------------------------ 순수 함수 */
  await test("음이름 → 주파수 (E2 82.41 · A4 440)", () => {
    assert.ok(Math.abs(T.noteFreq("E2") - 82.41) < 0.02);
    assert.ok(Math.abs(T.noteFreq("A4") - 440) < 0.01);
    assert.ok(Math.abs(T.noteFreq("Eb2") - 77.78) < 0.02);
    assert.strictEqual(T.noteToMidi("E2"), 40);
    assert.strictEqual(T.noteToMidi("E4"), 64);
  });

  await test("주파수 → 음이름·센트 (440=A4 0¢ · 452=+47¢ · 430=−40¢)", () => {
    const a = T.freqToNote(440);
    assert.strictEqual(a.name, "A4");
    assert.strictEqual(a.cents, 0);
    assert.strictEqual(T.freqToNote(452).cents, 47);
    assert.strictEqual(T.freqToNote(430).cents, -40);
    assert.strictEqual(T.freqToNote(82.2).name, "E2");
  });

  await test("프리셋 3종: Standard / Eb / Drop D (6줄)", () => {
    assert.strictEqual(T.PRESETS.standard.notes.join(" "), "E2 A2 D3 G3 B3 E4");
    assert.strictEqual(T.PRESETS.eb.notes.join(" "), "Eb2 Ab2 Db3 Gb3 Bb3 Eb4");
    assert.strictEqual(T.PRESETS.dropd.notes.join(" "), "D2 A2 D3 G3 B3 E4");
    Object.keys(T.PRESETS).forEach((k) => assert.strictEqual(T.PRESETS[k].notes.length, 6));
  });

  await test("피치 검출: 6줄 개방현 주파수를 ±1% 안에서 찾는다", () => {
    const sr = 44100;
    [["E2", 82.41], ["A2", 110], ["D3", 146.83], ["G3", 196], ["B3", 246.94], ["E4", 329.63], ["Eb2", 77.78]].forEach(([name, f]) => {
      const buf = sine(f, sr, 1024, [1, 0.6, 0.35, 0.15]);
      const res = T.detectPitch(buf, sr);
      assert.ok(res.freq > 0, name + " 검출 실패");
      assert.ok(Math.abs(res.freq - f) / f < 0.01, name + " " + res.freq.toFixed(2) + " vs " + f);
      assert.strictEqual(T.freqToNote(res.freq).name, name);
    });
  });

  await test("피치 검출: 무음·노이즈는 0", () => {
    assert.strictEqual(T.detectPitch(new Float32Array(1024), 44100).freq, 0);
    const noise = Float32Array.from({ length: 1024 }, () => Math.random() * 0.5 - 0.25);
    assert.strictEqual(T.detectPitch(noise, 44100).freq, 0);
  });

  /* ------------------------------------------------ 모달 (jsdom) */
  const virtualConsole = new VirtualConsole();
  virtualConsole.on("jsdomError", (e) => {
    if (/Could not parse CSS|Not implemented/.test(e.message)) return;
    console.error("[jsdom]", e.message);
  });
  const dom = await JSDOM.fromFile(DOC, {
    runScripts: "dangerously",
    resources: "usable",
    pretendToBeVisual: true,
    virtualConsole,
    beforeParse(window) {
      let stopped = 0;
      const track = { stop() { stopped++; } };
      window.__stopped = () => stopped;
      const stream = { getTracks: () => [track] };
      Object.defineProperty(window.navigator, "mediaDevices", {
        configurable: true,
        value: { getUserMedia: () => Promise.resolve(stream) }
      });
      class Param {
        constructor(v) { this.value = v; }
        setValueAtTime() { return this; }
        linearRampToValueAtTime() { return this; }
        exponentialRampToValueAtTime(v) { this.value = v; return this; }
        setTargetAtTime() { return this; }
        cancelScheduledValues() { return this; }
      }
      class Node {
        constructor() { this.gain = new Param(1); this.frequency = new Param(440); this.Q = new Param(1); this.type = ""; }
        connect(n) { return n; }
        start() {}
        stop() {}
      }
      class FakeCtx {
        constructor() { this.sampleRate = 44100; this.state = "running"; this.destination = new Node(); }
        get currentTime() { return 0.5; }
        resume() { return Promise.resolve(); }
        close() { this.closed = true; return Promise.resolve(); }
        createGain() { return new Node(); }
        createOscillator() { return new Node(); }
        createBiquadFilter() { return new Node(); }
        createMediaStreamSource() { return new Node(); }
        createAnalyser() {
          return {
            fftSize: 2048, smoothingTimeConstant: 0,
            getFloatTimeDomainData(buf) { for (let i = 0; i < buf.length; i++) buf[i] = 0; }
          };
        }
      }
      window.AudioContext = FakeCtx;
      window.webkitAudioContext = FakeCtx;
      window.confirm = () => true;
      const store = new Map();
      Object.defineProperty(window, "localStorage", {
        configurable: true,
        value: {
          getItem: (k) => (store.has(k) ? store.get(k) : null),
          setItem: (k, v) => store.set(k, String(v)),
          removeItem: (k) => store.delete(k), clear: () => store.clear(),
          key: (i) => Array.from(store.keys())[i] || null,
          get length() { return store.size; }
        }
      });
      window.Element.prototype.scrollIntoView = function () {};
      window.Element.prototype.scrollBy = function () {};
      window.scrollTo = function () {};
    }
  });
  const window = dom.window;
  const doc = window.document;
  await new Promise((r) => setTimeout(r, 700));

  await test("헤더 🎚️ 튜너 버튼 → 모달 열림", () => {
    const btn = doc.querySelector("#btn-tuner");
    assert.ok(btn, "튜너 버튼");
    btn.dispatchEvent(new window.Event("click", { bubbles: true }));
    assert.ok(doc.querySelector("[data-tuner]"), "튜너 모달");
    assert.ok(doc.querySelector(".tuner-note"), "음이름 표시");
    assert.ok(doc.querySelector(".tuner-gauge .tuner-needle"), "센트 바늘");
    assert.strictEqual(doc.querySelectorAll(".tuner-preset option").length, 3);
    assert.strictEqual(doc.querySelectorAll(".tuner-ref").length, 6);
  });

  await test("프리셋 전환: Eb → 줄 버튼이 6Eb/5Ab… 로 바뀐다", () => {
    const sel = doc.querySelector(".tuner-preset select");
    sel.value = "eb";
    sel.dispatchEvent(new window.Event("change", { bubbles: true }));
    const labels = Array.from(doc.querySelectorAll(".tuner-ref b")).map((b) => b.textContent);
    assert.deepStrictEqual(labels, ["6 Eb", "5 Ab", "4 Db", "3 Gb", "2 Bb", "1 Eb"]);
  });

  await test("줄 버튼 = 기준음 재생 (오류 없이 동작)", () => {
    const ref = doc.querySelector(".tuner-ref");
    ref.dispatchEvent(new window.Event("click", { bubbles: true }));
    assert.ok(ref.classList.contains("on"), "누른 줄 표시");
  });

  await test("닫기 → 모달 제거 + 마이크 트랙 stop()", async () => {
    await new Promise((r) => setTimeout(r, 60));
    doc.querySelector(".tuner-x").dispatchEvent(new window.Event("click", { bubbles: true }));
    assert.strictEqual(doc.querySelector("[data-tuner]"), null, "모달 제거");
    assert.ok(window.__stopped() >= 1, "마이크 스트림 해제");
  });

  console.log("\n" + passed + "개 테스트 통과");
  if (process.exitCode) process.exit(process.exitCode);
  process.exit(0);
})();
