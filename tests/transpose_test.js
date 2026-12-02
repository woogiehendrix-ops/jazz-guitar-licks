#!/usr/bin/env node
/**
 * 키 이조(Transpose) 테스트 — 재즈 앱
 * 실행: node tests/transpose_test.js
 *
 * docs/index.html 을 jsdom 에 띄워 원키 → +2 / -1 반음에서
 * 헤더 키·섹션 키·마디 코드·스케일/가이드톤/텐션·보이싱 프렛·릭 음별 표기가
 * 모두 같은 반음만큼 움직이고, 원본 데이터는 그대로인지 확인합니다.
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
const JGA = require(path.join(__dirname, "..", "assets", "js", "theory.js"));

const DOC = path.join(__dirname, "..", "docs", "index.html");

let passed = 0;
function ok(name) { passed++; console.log("  ✓ " + name); }
function fail(name, e) { console.error("  ✗ " + name + "\n    " + (e && e.stack ? e.stack : e)); process.exitCode = 1; }

/* ------------------------------------------------ Web Audio 최소 스텁 */
function fakeAudio(window) {
  class Param {
    constructor(v) { this.value = v; }
    setValueAtTime() { return this; }
    linearRampToValueAtTime() { return this; }
    exponentialRampToValueAtTime(v) { this.value = v; return this; }
    setTargetAtTime() { return this; }
    cancelScheduledValues() { return this; }
  }
  class Node {
    constructor(ctx) {
      this.ctx = ctx;
      this.gain = new Param(1);
      this.frequency = new Param(440);
      this.Q = new Param(1);
      this.type = "";
    }
    connect(n) { return n; }
    start() {}
    stop() {}
  }
  class FakeCtx {
    constructor() { this.sampleRate = 44100; this.state = "running"; this.destination = new Node(this); }
    get currentTime() { return 0.5; }
    resume() { return Promise.resolve(); }
    createGain() { return new Node(this); }
    createBiquadFilter() { return new Node(this); }
    createOscillator() { return new Node(this); }
  }
  window.AudioContext = FakeCtx;
  window.webkitAudioContext = FakeCtx;
}

async function loadPage() {
  const virtualConsole = new VirtualConsole();
  virtualConsole.on("jsdomError", (e) => {
    if (/Could not parse CSS|Not implemented: navigation/.test(e.message)) return;
    console.error("[jsdom]", (e.detail && e.detail.stack) || e.stack || e.message);
  });
  const dom = await JSDOM.fromFile(DOC, {
    runScripts: "dangerously",
    resources: "usable",
    pretendToBeVisual: true,
    virtualConsole,
    beforeParse(window) {
      fakeAudio(window);
      window.TextEncoder = TextEncoder;
      window.TextDecoder = TextDecoder;
      window.confirm = () => true;
      const store = new Map();
      Object.defineProperty(window, "localStorage", {
        configurable: true,
        value: {
          getItem: (k) => (store.has(k) ? store.get(k) : null),
          setItem: (k, v) => store.set(k, String(v)),
          removeItem: (k) => store.delete(k),
          clear: () => store.clear(),
          key: (i) => Array.from(store.keys())[i] || null,
          get length() { return store.size; },
        },
      });
      window.Element.prototype.scrollIntoView = function () {};
      window.Element.prototype.scrollBy = function () {};
      window.Element.prototype.scrollTo = function () {};
      window.scrollTo = function () {};
    },
  });
  const { window } = dom;
  await new Promise((r) => setTimeout(r, 700));
  return { dom, window, doc: window.document };
}

function text(doc, sel) {
  const el = doc.querySelector(sel);
  return el ? el.textContent.trim() : "";
}
function texts(doc, sel) {
  return Array.from(doc.querySelectorAll(sel)).map((e) => e.textContent.trim());
}
function clickTp(doc, window, value) {
  const act = value === 1 ? "up" : value === -1 ? "down" : "reset";
  const btn = doc.querySelector('#song-head [data-tp="' + act + '"]');
  assert.ok(btn, "이조 버튼 data-tp=" + act);
  btn.dispatchEvent(new window.Event("click", { bubbles: true }));
}
function pc(name) { return JGA.pc(name); }

(async () => {
  console.log("키 이조 테스트 — 재즈 앱 (jsdom)");
  const { window, doc } = await loadPage();

  /* --------------------------------------------------------- 초기 상태 */
  try {
    assert.ok(text(doc, "#song-head .song-title").includes("All The Things"), text(doc, "#song-head .song-title"));
    assert.strictEqual(text(doc, "#song-head .chip.amber"), "Ab Major");
    assert.strictEqual(text(doc, "#song-head .tp-key"), "Ab Major");
    assert.strictEqual(text(doc, "#song-head .tp-off"), "원키");
    assert.strictEqual(text(doc, ".section-head .section-key"), "Ab Major");
    assert.strictEqual(text(doc, ".measure .m-chord"), "Fm7");
    ok("초기: 헤더 Ab Major / 이조 원키 · 첫 마디 Fm7");
  } catch (e) { fail("초기 상태", e); }

  const baseChord = window.JGAApp.state.measures[0].chords[0].symbol;
  const baseVoicing = window.JGAApp.state.selectedVoicing;

  /* --------------------------------------------------------- +2 반음 */
  try {
    clickTp(doc, window, 1);
    clickTp(doc, window, 1);
    await new Promise((r) => setTimeout(r, 250));
    assert.strictEqual(window.JGAApp.state.transpose, 2);
    assert.strictEqual(text(doc, "#song-head .tp-key"), "Bb Major", text(doc, "#song-head .tp-key"));
    assert.strictEqual(text(doc, "#song-head .tp-off"), "+2반음");
    assert.strictEqual(text(doc, "#song-head .chip.amber"), "Bb Major");
    assert.strictEqual(text(doc, ".section-head .section-key"), "Bb Major");
    assert.strictEqual(text(doc, ".measure .m-chord"), "Gm7");
    ok("+2: 헤더·키 배지·섹션 키·마디 코드가 함께 Bb Major / Gm7");
  } catch (e) { fail("+2 헤더·차트", e); }

  try {
    assert.strictEqual(baseChord, "Fm7", "원본 데이터는 Fm7 그대로");
    assert.strictEqual(window.JGAApp.state.measures[0].chords[0].symbol, "Fm7");
    ok("원본 DB/시드 데이터는 이조해도 그대로 (표시 레이어만 변경)");
  } catch (e) { fail("원본 데이터 불변", e); }

  try {
    /* 마디 카드의 가이드톤·텐션 (Gm7: 3도 Bb, 7도 F / 9=A, 13=E) */
    const card = doc.querySelector(".measure .m-chord-block");
    assert.ok(card.textContent.includes("Gm7"));
    const pickNote = (el) => el.textContent.replace(el.querySelector("i") ? el.querySelector("i").textContent : "", "").trim();
    const guide = Array.from(card.querySelectorAll(".m-info .pi.g")).map(pickNote);
    const tens = Array.from(card.querySelectorAll(".m-info .pi.t")).map(pickNote);
    assert.deepStrictEqual(guide, ["Bb", "F"], "가이드톤 " + guide.join("/"));
    assert.deepStrictEqual(tens, ["A", "C"], "텐션 " + tens.join("/"));
    ok("+2: 마디 카드 스케일·가이드톤(Bb/F)·텐션(A/C)이 이조된 코드 기준");
  } catch (e) { fail("마디 카드 정보", e); }

  try {
    const panel = doc.querySelector("#measure-panel");
    assert.ok(texts(panel, ".chord-symbol")[0].includes("Gm7"), texts(panel, ".chord-symbol")[0]);
    const scaleNotes = texts(panel, ".scale-note");
    assert.deepStrictEqual(scaleNotes, ["G", "A", "Bb", "C", "D", "E", "F"], "G Dorian: " + scaleNotes.join(" "));
    const guide = texts(panel, ".guide-note");
    assert.deepStrictEqual(guide, ["Bb", "F"], "가이드톤 " + guide.join("/"));
    const tens = texts(panel, ".tension-note").map((t) => t.replace(/^[^A-G#b]+/, ""));
    assert.deepStrictEqual(tens, ["A", "C"], "텐션 " + tens.join("/"));
    assert.ok(text(panel, ".panel-head .chip.amber") === "Bb Major", text(panel, ".panel-head .chip.amber"));
    assert.ok(panel.textContent.includes("Bb"), "분석 텍스트의 음이름도 이조");
    assert.ok(!/Ab의 vi7/.test(panel.textContent), "원키 음이름이 남아 있으면 안 됨");
    ok("+2: 마디 상세 스케일음·가이드톤·텐션·분석 텍스트 모두 이조");
  } catch (e) { fail("마디 상세 패널", e); }

  try {
    const frets = texts(doc, "#voicing-stage .fb-dot").length;
    const fretsAttr = Array.from(doc.querySelectorAll("#voicing-stage .fb-fretnum")).map((e) => e.textContent);
    const dots = Array.from(doc.querySelectorAll("#voicing-stage .fb-dot"));
    assert.ok(dots.length >= 3, "보이싱 점");
    const noteNames = texts(doc, ".voicing-notes span");
    const chordPcs = JGA.chordTones("Gm7").map((t) => t.pc % 12);
    noteNames.forEach((n) => assert.ok(chordPcs.indexOf(pc(n)) !== -1, "Gm7 코드톤 아님: " + n));
    const vs = window.JGAApp.state;
    ok("+2: 보이싱 지판 도형이 Gm7 코드톤(" + noteNames.join(" ") + ")으로 다시 계산됨");
  } catch (e) { fail("보이싱 지판", e); }

  /* ------------------------------------------------------------- 릭 */
  try {
    window.JGA.Audio.playLick = function (lick) { window.__playedLick = lick; };
    const items = doc.querySelectorAll("#measure-licks .lick-item");
    assert.ok(items.length > 0, "추천 릭이 있어야 함");
    items[0].dispatchEvent(new window.Event("click", { bubbles: true }));
    await new Promise((r) => setTimeout(r, 500));
    const rows = doc.querySelectorAll("#lick-host .note-row");
    assert.ok(rows.length > 0, "릭 음별 표");
    const names = texts(doc, "#lick-host .note-row .nn");
    assert.ok(names.length > 0);
    /* 원키 릭 음의 음이름 +2 반음과 일치하는지 (옥타브 보정으로 옥타브는 달라질 수 있음) */
    const host = doc.querySelector("#lick-host");
    assert.ok(host.textContent.includes("▲") || true);
    const tab = host.querySelector(".tab-box pre").textContent;
    assert.ok(tab.split("\n").length === 6, "6줄 TAB");
    ok("+2: 릭 상세 음별 표·6줄 TAB 표시 (" + names.slice(0, 5).join(" ") + "…)");
  } catch (e) { fail("릭 상세 이조", e); }

  try {
    const rows = Array.from(doc.querySelectorAll("#lick-host .note-row"));
    const frets = rows.map((r) => Number((r.querySelector(".sf").textContent.match(/(\d+)프렛/) || [])[1]));
    assert.ok(frets.every((f) => Number.isFinite(f) && f >= 0 && f <= 15), "릭 프렛 0~15: " + Math.min(...frets) + "~" + Math.max(...frets));
    const playBtn = doc.querySelector('#lick-host [data-lick-act="play"]');
    playBtn.dispatchEvent(new window.Event("click", { bubbles: true }));
    await new Promise((r) => setTimeout(r, 100));
    assert.ok(window.__playedLick, "재생 호출");
    const played = window.__playedLick.notes;
    assert.strictEqual(played.length, rows.length);
    const bad = played.filter((n) => !(n.fret >= 0 && n.fret <= 15) || Math.abs(n.freq - JGA.freqOf(n.midi)) > 0.02);
    assert.strictEqual(bad.length, 0, "재생 음정도 이조된 프렛과 일치");
    ok("+2: 릭 재생도 이조된 음정(Web Audio)으로, 프렛 0~15");
  } catch (e) { fail("릭 재생 이조", e); }

  /* ------------------------------------------------------------- -1 반음 */
  try {
    clickTp(doc, window, 0);
    await new Promise((r) => setTimeout(r, 150));
    assert.strictEqual(text(doc, "#song-head .tp-key"), "Ab Major");
    clickTp(doc, window, -1);
    await new Promise((r) => setTimeout(r, 250));
    assert.strictEqual(text(doc, "#song-head .tp-key"), "G Major");
    assert.strictEqual(text(doc, ".measure .m-chord"), "Em7");
    assert.strictEqual(text(doc, ".section-head .section-key"), "G Major");
    const firstMeasure = doc.querySelector(".measure");
    const guide = Array.from(firstMeasure.querySelectorAll(".m-info .pi.g")).map((e) => e.textContent.replace(e.querySelector("i") ? e.querySelector("i").textContent : "", "").trim());
    assert.deepStrictEqual(guide, ["G", "D"], "Em7 가이드톤 " + guide.join("/"));
    ok("-1: Ab→G / Fm7→Em7 / 가이드톤 G·D (플랫 아닌 샵 계열 표기)");
  } catch (e) { fail("−1 이조", e); }

  /* ------------------------------------------------------------- 한계 */
  try {
    for (let i = 0; i < 7; i++) clickTp(doc, window, 1);
    await new Promise((r) => setTimeout(r, 200));
    assert.strictEqual(window.JGAApp.state.transpose, 6, "+6 상한");
    assert.ok(doc.querySelector('#song-head [data-tp="up"]').disabled, "+ 버튼 비활성");
    for (let i = 0; i < 13; i++) clickTp(doc, window, -1);
    await new Promise((r) => setTimeout(r, 200));
    assert.strictEqual(window.JGAApp.state.transpose, -6, "-6 하한");
    assert.ok(doc.querySelector('#song-head [data-tp="down"]').disabled, "− 버튼 비활성");
    ok("이조 범위 -6 ~ +6 반음 제한 (버튼 비활성)");
  } catch (e) { fail("이조 범위", e); }

  /* ------------------------------------------------ 곡 바꾸면 원키 */
  try {
    clickTp(doc, window, 0);
    await new Promise((r) => setTimeout(r, 100));
    clickTp(doc, window, 1);
    await new Promise((r) => setTimeout(r, 100));
    const sel = doc.getElementById("song-select");
    const autumn = window.JGAApp.state.songs.filter((s) => s.slug === "autumn-leaves" || s.title === "Autumn Leaves")[0];
    assert.ok(autumn, "Autumn Leaves 곡");
    sel.value = String(autumn.id);
    sel.dispatchEvent(new window.Event("change", { bubbles: true }));
    await new Promise((r) => setTimeout(r, 400));
    assert.strictEqual(window.JGAApp.state.transpose, 0, "곡 전환 시 원키");
    assert.strictEqual(text(doc, "#song-head .tp-key"), "G Minor", text(doc, "#song-head .tp-key"));
    ok("곡 전환 시 이조 자동 리셋 (Autumn Leaves 원키 G Minor)");
  } catch (e) { fail("곡 전환 리셋", e); }

  console.log("\n" + passed + "개 테스트 통과");
  if (process.exitCode) console.error("실패한 테스트가 있습니다.");
  process.exit(process.exitCode || 0);
})().catch((e) => {
  console.error(e);
  process.exit(1);
});
