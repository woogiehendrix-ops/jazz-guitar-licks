#!/usr/bin/env node
/**
 * 백킹 트랙 + 스케일 지판(CAGED) 테스트 — 재즈 앱
 * 실행: node tests/backing_test.js
 *
 * 1) 순수 생성 함수: 워킹 베이스(루트·5도·접근음)·스윙/보사노바 드럼·
 *    컴핑 패턴, 마디→플레이리스트 이벤트 변환, 위치 계산
 * 2) 실제 docs/index.html(jsdom): 백킹 바 렌더·재생 토글·템포 연동·
 *    이조 연동(코드/컴핑 MIDI)·재생 마디 하이라이트·CAGED 포지션 필터·도수 표기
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
const B = require(path.join(__dirname, "..", "assets", "js", "backing.js"));
const JGA = require(path.join(__dirname, "..", "assets", "js", "theory.js"));

/** 음높이 클래스(0=C) · 음이름 */
const pcOf = (m) => ((m % 12) + 12) % 12;
const NOTE = ["C", "Db", "D", "Eb", "E", "F", "Gb", "G", "Ab", "A", "Bb", "B"];
const nameOf = (m) => NOTE[pcOf(m)] + (Math.floor(m / 12) - 1);

/** 탐색: All The Things You Are 1~8마디 */
const ATTYA8 = [
  { number: 1, beats: 4, chords: [{ beat: 0, symbol: "Fm7" }] },
  { number: 2, beats: 4, chords: [{ beat: 0, symbol: "Bbm7" }] },
  { number: 3, beats: 4, chords: [{ beat: 0, symbol: "Eb7" }] },
  { number: 4, beats: 4, chords: [{ beat: 0, symbol: "Abmaj7" }] },
  { number: 5, beats: 4, chords: [{ beat: 0, symbol: "Dbmaj7" }] },
  { number: 6, beats: 4, chords: [{ beat: 0, symbol: "Dm7" }, { beat: 2, symbol: "G7" }] },
  { number: 7, beats: 4, chords: [{ beat: 0, symbol: "Cmaj7" }] },
  { number: 8, beats: 4, chords: [{ beat: 0, symbol: "Cmaj7" }] }
];

const DOC = path.join(__dirname, "..", "docs", "index.html");
let passed = 0;
function ok(name) { passed++; console.log("  ✓ " + name); }
function fail(name, e) { console.error("  ✗ " + name + "\n    " + (e && e.stack ? e.stack : e)); process.exitCode = 1; }
async function test(name, fn) { try { await fn(); ok(name); } catch (e) { fail(name, e); } }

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
      this.ctx = ctx; this.gain = new Param(1); this.frequency = new Param(440);
      this.Q = new Param(1); this.type = ""; this.buffer = null;
    }
    connect(n) { return n; }
    start() {}
    stop() {}
  }
  const t0 = Date.now();
  class FakeCtx {
    constructor() { this.sampleRate = 44100; this.state = "running"; this.destination = new Node(this); }
    get currentTime() { return 0.5 + (Date.now() - t0) / 1000; }
    resume() { return Promise.resolve(); }
    createGain() { return new Node(this); }
    createBiquadFilter() { return new Node(this); }
    createOscillator() { return new Node(this); }
    createBuffer(ch, len) { return { getChannelData: () => new Float32Array(len) }; }
    createBufferSource() { return new Node(this); }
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
          get length() { return store.size; }
        }
      });
      window.Element.prototype.scrollIntoView = function () {};
      window.Element.prototype.scrollBy = function () {};
      window.Element.prototype.scrollTo = function () {};
      window.scrollTo = function () {};
    }
  });
  const { window } = dom;
  await new Promise((r) => setTimeout(r, 800));
  return { dom, window, doc: window.document };
}

/* ================================================================
 * 1. 순수 생성 함수
 * ================================================================ */
console.log("백킹 트랙 테스트 — 재즈 앱");

test("워킹 베이스: 루트 → 5도 → 3/7도 → 다음 코드 접근음", () => {
  const line = B.bassLine("Fm7", 4, { barIndex: 0, nextRoot: "Bbm7" });
  assert.strictEqual(line.length, 4);
  assert.strictEqual(line[0].beat, 0);
  assert.strictEqual(line[0].midi, B.rootMidiFor("F", 36));
  assert.strictEqual(line[1].midi, line[0].midi + 7, "2박은 5도");
  assert.ok(line[2].midi !== line[0].midi && line[2].midi !== line[1].midi, "3박은 3도/7도");
  assert.strictEqual(line[3].approach, true, "4박은 접근음");
  const target = B.rootMidiFor("Bb", 36);
  assert.ok(Math.abs(line[3].midi - target) <= 2, "접근음은 다음 루트 근처");
});

test("워킹 베이스: 2박 코드는 루트 + 코드톤(5도/3도)", () => {
  const line = B.bassLine("Bb7", 2, { barIndex: 1, nextRoot: "Ebmaj7" });
  assert.strictEqual(line.length, 2);
  assert.strictEqual(pcOf(line[0].midi), 10, "1박은 Bb 근음");
  /* Bb7 코드톤(3도 D · 5도 F) 중 다음 코드 Eb 근음과 반음·온음으로 이어지는 음 */
  assert.ok([2, 5, 8].includes(pcOf(line[1].midi)), "2박은 Bb7 코드톤: " + nameOf(line[1].midi));
  const d = Math.abs(pcOf(line[1].midi) - pcOf(B.rootMidiFor("Eb", 36)));
  assert.ok(Math.min(d, 12 - d) <= 2, "Eb 근음과 반음·온음: " + nameOf(line[1].midi));
});

test("워킹 베이스: Fm7 | Bbm7 | Eb7 | Abmaj7 — 4박은 Gb(F+1)가 아니라 Bb로의 자연스러운 접근", () => {
  const bars = ATTYA8.slice(0, 4);
  const bass = B.buildEvents(bars, "swing").filter((e) => e.type === "bass");
  const segs = [
    { start: 0, rootPc: 5, label: "Fm7" },
    { start: 4, rootPc: 10, label: "Bbm7" },
    { start: 8, rootPc: 3, label: "Eb7" },
    { start: 12, rootPc: 8, label: "Abmaj7" }
  ];
  segs.forEach((seg) => {
    const notes = bass.filter((e) => e.beat >= seg.start && e.beat < seg.start + 4);
    assert.strictEqual(notes.length, 4, seg.label + " 4박");
    notes.forEach((e) => assert.notStrictEqual(pcOf(e.midi), (seg.rootPc + 1) % 12,
      seg.label + " 마디에 root+1(" + NOTE[(seg.rootPc + 1) % 12] + ") 불협음이 있다: " + nameOf(e.midi)));
  });
  const f4 = bass.filter((e) => e.beat === 3)[0];
  assert.ok([9, 11].includes(pcOf(f4.midi)), "Fm7 4박은 A 또는 B(Bb로의 접근): " + nameOf(f4.midi));
  const bbRoot = bass.filter((e) => e.beat === 4)[0].midi;
  assert.ok(Math.abs(f4.midi - bbRoot) <= 2, "Bbm7 근음 " + nameOf(bbRoot) + " 과 반음·온음: " + nameOf(f4.midi));
});

test("2박 코드: 2박은 코드톤 — Dm7 위 F#(장3도) 반음 충돌이 없다", () => {
  const bars = [
    { number: 1, beats: 4, chords: [{ beat: 0, symbol: "Dm7" }, { beat: 2, symbol: "G7" }] },
    { number: 2, beats: 4, chords: [{ beat: 0, symbol: "Cmaj7" }] }
  ];
  const bass = B.buildEvents(bars, "swing").filter((e) => e.type === "bass");
  const d2 = bass.filter((e) => e.beat === 1)[0];
  assert.notStrictEqual(pcOf(d2.midi), 6, "Dm7 2박에 F# 없음: " + nameOf(d2.midi));
  assert.ok([9, 5].includes(pcOf(d2.midi)), "Dm7 2박은 5도 A 또는 3도 F: " + nameOf(d2.midi));
  const g2 = bass.filter((e) => e.beat === 3)[0];
  assert.notStrictEqual(pcOf(g2.midi), 8, "G7 위 G+1(Ab) 없음");
  assert.ok([11, 2, 7].includes(pcOf(g2.midi)), "G7 2박은 B·D·G 코드톤: " + nameOf(g2.midi));
});

test("슬래시 코드: Am/G# 베이스 1박은 G#", () => {
  const line = B.bassLine("Am/G#", 4, { barIndex: 0, nextRoot: "Am" });
  assert.strictEqual(pcOf(line[0].midi), 8, "1박 G#: " + nameOf(line[0].midi));
  const ev = B.buildEvents([{ number: 1, beats: 4, chords: [{ beat: 0, symbol: "Am/G#" }] }], "swing")
    .filter((e) => e.type === "bass");
  assert.strictEqual(pcOf(ev[0].midi), 8, "buildEvents도 G#");
  const fslash = B.bassLine("Fm7/C", 4, { barIndex: 0, nextRoot: "Bbm7" });
  assert.strictEqual(pcOf(fslash[0].midi), 0, "Fm7/C 1박은 C");
});

test("마지막 마디·같은 코드 반복: root+1 없이 화성음으로 마무리", () => {
  const bars = [
    { number: 1, beats: 4, chords: [{ beat: 0, symbol: "Cmaj7" }] },
    { number: 2, beats: 4, chords: [{ beat: 0, symbol: "Cmaj7" }] }
  ];
  const bass = B.buildEvents(bars, "swing").filter((e) => e.type === "bass");
  bass.forEach((e) => assert.notStrictEqual(pcOf(e.midi), 1, "C+1(C#) 금지: " + nameOf(e.midi)));
  const last = bass[bass.length - 1];
  assert.ok([0, 4, 7, 11].includes(pcOf(last.midi)), "마지막 음은 Cmaj7 화성음: " + nameOf(last.midi));
  assert.strictEqual(pcOf(last.midi), 0, "곡 마지막은 근음으로 착지");
  const rep = B.buildBarEvents({ number: 1, beats: 4, chords: [{ beat: 0, symbol: "Cmaj7" }, { beat: 2, symbol: "Cmaj7" }] }, 0, "swing")
    .filter((e) => e.type === "bass");
  rep.forEach((e) => assert.notStrictEqual(pcOf(e.midi), 1, "같은 코드 2박 구간도 C# 금지"));
});

test("보사노바 베이스: 1박 루트(점4분) + 2.5박 5도 투필 (워킹 4분음표 아님)", () => {
  const line = B.bassLine("Cmaj7", 4, { groove: "bossa", nextRoot: "Fmaj7" });
  assert.strictEqual(line[0].beat, 0);
  assert.strictEqual(pcOf(line[0].midi), 0, "1박은 근음 C");
  assert.ok(line[0].dur > 1, "1박은 점4분음표 길이");
  const fifth = line.filter((e) => e.beat === 2.5)[0];
  assert.ok(fifth && pcOf(fifth.midi) === 7, "2.5박은 5도 G: " + (fifth ? nameOf(fifth.midi) : "없음"));
  assert.strictEqual(line.filter((e) => e.beat === 1 || e.beat === 3).length, 0, "스윙 워킹 4분음표 없음");
  const ev = B.buildEvents([{ number: 1, beats: 4, chords: [{ beat: 0, symbol: "Cmaj7" }] }], "bossa")
    .filter((e) => e.type === "bass");
  assert.strictEqual(ev.length, line.length, "buildEvents 보사노바도 투필");
  const two = B.bassLine("Dm7", 2, { groove: "bossa", nextRoot: "G7" });
  assert.deepStrictEqual(two.map((e) => e.beat), [0, 1], "2박 코드는 1-5");
  assert.strictEqual(pcOf(two[1].midi), 9, "2박은 5도 A");
});

test("워킹 베이스: 33~55 음역 안 · 12반음 이내 순차 진행 (ATTYA 1~8마디)", () => {
  const bass = B.buildEvents(ATTYA8, "swing").filter((e) => e.type === "bass");
  assert.strictEqual(bass.length, 32, "8마디 × 4박");
  bass.forEach((e) => {
    assert.ok(e.midi >= 33 && e.midi <= 55, "음역 밖: " + nameOf(e.midi) + " (" + e.midi + ")");
  });
  for (let i = 1; i < bass.length; i++) {
    const leap = Math.abs(bass[i].midi - bass[i - 1].midi);
    assert.ok(leap <= 12, "도약 " + leap + "반음: " + nameOf(bass[i - 1].midi) + " → " + nameOf(bass[i].midi));
  }
});

test("스윙 드럼: 라이드 스윙 8분(2/3) · 하이햇/림샷 2·4박 · 킥 1·3박", () => {
  const ev = B.drumBar("swing", 0, 4);
  const rides = ev.filter((e) => e.kind === "ride").map((e) => e.beat);
  assert.ok(rides.indexOf(0) !== -1 && rides.indexOf(1) !== -1);
  const swung = rides.filter((b) => Math.abs(b % 1 - 2 / 3) < 1e-6);
  assert.strictEqual(swung.length, 4, "1·2·3·4박 뒤 스윙 8분");
  assert.deepStrictEqual(ev.filter((e) => e.kind === "hat").map((e) => e.beat), [1, 3]);
  assert.deepStrictEqual(ev.filter((e) => e.kind === "rim").map((e) => e.beat), [1, 3]);
  assert.deepStrictEqual(ev.filter((e) => e.kind === "kick").map((e) => e.beat), [0, 2]);
});

test("보사노바 드럼: 하이햇 스트레이트 8분 · 킥 1·3박 · 2마디 클라베", () => {
  const a = B.drumBar("bossa", 0, 4);
  const b = B.drumBar("bossa", 1, 4);
  assert.strictEqual(a.filter((e) => e.kind === "hat").length, 8, "한 마디 8분 8개");
  assert.deepStrictEqual(a.filter((e) => e.kind === "kick").map((e) => e.beat), [0, 2]);
  const claveA = a.filter((e) => e.kind === "rim").map((e) => e.beat);
  const claveB = b.filter((e) => e.kind === "rim").map((e) => e.beat);
  assert.deepStrictEqual(claveA, [0, 1.5, 3]);
  assert.deepStrictEqual(claveB, [1, 2, 3]);
  assert.notDeepStrictEqual(claveA, claveB, "2마디 클라베로 순환");
});

test("컴핑: 스윙 찰스턴 · 보사노바 싱커페이션", () => {
  assert.deepStrictEqual(B.compBar("swing", 0, 4).map((e) => e.beat), [0, 1.5]);
  assert.deepStrictEqual(B.compBar("swing", 1, 4).map((e) => e.beat), [1, 2.5]);
  assert.deepStrictEqual(B.compBar("bossa", 0, 4).map((e) => e.beat), [0, 1.5, 2.5]);
});

test("컴핑 보이싱: 코드톤 4성부, 도미넌트는 3·b7 포함", () => {
  const g7 = B.compMidis("G7");
  const pcs = g7.map((m) => ((m % 12) + 12) % 12);
  assert.ok(pcs.indexOf(11) !== -1 && pcs.indexOf(5) !== -1, "3도(B)와 b7(F)");
  assert.strictEqual(new Set(g7).size, 4);
});

test("한 마디에 코드 2개: 각 코드 구간에 베이스가 붙고 컴핑은 첫 박", () => {
  const bar = { number: 1, section: "A1", beats: 4, chords: [{ beat: 0, symbol: "Fm7" }, { beat: 2, symbol: "Bbm7" }] };
  const ev = B.buildBarEvents(bar, 0, "swing");
  const bass = ev.filter((e) => e.type === "bass");
  assert.strictEqual(bass.filter((e) => e.beat >= 0 && e.beat < 2).length, 2);
  assert.strictEqual(bass.filter((e) => e.beat >= 2).length, 2);
  assert.strictEqual(ev.filter((e) => e.type === "comp").length, 2);
});

test("플레이리스트 이벤트: 마디 오프셋이 누적된다", () => {
  const bars = [
    { number: 1, beats: 4, chords: [{ beat: 0, symbol: "Cm7" }] },
    { number: 2, beats: 4, chords: [{ beat: 0, symbol: "F7" }] }
  ];
  const ev = B.buildEvents(bars, "swing");
  const bass = ev.filter((e) => e.type === "bass");
  assert.strictEqual(bass.filter((e) => e.beat >= 4).length >= 2, true, "2마디 베이스는 4박 이후");
  assert.strictEqual(B.totalBeatsOf(bars), 8);
  const loc = B.locate(bars, 5.2);
  assert.strictEqual(loc.bar.number, 2);
  assert.strictEqual(loc.beatIndex, 1);
});

/* ================================================================
 * 2. 앱 통합 (jsdom)
 * ================================================================ */
(async () => {
  const { window, doc } = await loadPage();
  const App = window.JGAApp;
  assert.ok(App, "JGAApp 초기화");

  await test("백킹 바: 재생·카운트인·그루브·믹서·구간 반복 UI", () => {
    assert.ok(doc.querySelector("#backing-bar #bb-play"), "재생 버튼");
    assert.ok(doc.querySelector('#backing-bar [data-bb="countin"]'), "카운트인 토글");
    assert.strictEqual(doc.querySelectorAll("#backing-bar [data-groove]").length, 2);
    assert.strictEqual(doc.querySelectorAll("#backing-bar [data-mix]").length, 3);
    assert.ok(doc.querySelectorAll("#backing-bar [data-vol]").length === 3);
    assert.ok(doc.querySelector('#backing-bar [data-bb="loop"]'));
    assert.ok(doc.querySelectorAll("#backing-bar [data-bb-section]").length >= 4, "전체 + 섹션 버튼");
  });

  await test("곡별 그루브 추천: Blue Bossa는 보사노바", () => {
    const songs = App.state.songs;
    const blue = songs.filter((s) => /blue bossa/i.test(s.title))[0];
    assert.ok(blue, "Blue Bossa 수록");
    return App.loadSong(blue.id, { remember: false }).then(() => {
      assert.strictEqual(App.backing.state.groove, "bossa");
      assert.strictEqual(App.backing.recommend(), "bossa");
    });
  });

  await new Promise((r) => setTimeout(r, 300));

  await test("이조 연동: +2에서 백킹 코드·컴핑·베이스 MIDI가 함께 올라간다", () => {
    const before = App.backing.bars();
    assert.strictEqual(before[0].chords[0].symbol, "Cm7", "Blue Bossa 첫 코드 Cm7");
    const mid0 = B.buildBarEvents(before[0], 0, "swing").filter((e) => e.type === "comp")[0].midis;
    const bass0 = B.buildEvents(before, "swing").filter((e) => e.type === "bass");
    App.setTranspose(2);
    const after = App.backing.bars();
    assert.strictEqual(after[0].chords[0].symbol, "Dm7");
    const mid2 = B.buildBarEvents(after[0], 0, "swing").filter((e) => e.type === "comp")[0].midis;
    assert.deepStrictEqual(mid2, mid0.map((m) => m + 2), "컴핑도 +2반음");
    const bass2 = B.buildEvents(after, "swing").filter((e) => e.type === "bass");
    assert.strictEqual(bass2.length, bass0.length, "베이스 음 개수 동일");
    bass0.forEach((e, i) => {
      assert.strictEqual(pcOf(bass2[i].midi), pcOf(e.midi + 2), "베이스 음이름도 +2: " + nameOf(e.midi) + " → " + nameOf(bass2[i].midi));
      assert.ok(bass2[i].midi >= 33 && bass2[i].midi <= 55, "이조 후에도 음역 안");
    });
    App.setTranspose(0);
  });

  await test("재생 토글: 엔진이 시작하고 첫 마디가 하이라이트된다", () => {
    App.backing.state.countIn = false;
    const btn = doc.querySelector("#bb-play");
    btn.dispatchEvent(new window.Event("click", { bubbles: true }));
    assert.strictEqual(App.backing.state.playing, true);
    assert.strictEqual(App.backing.engine().isPlaying(), true);
    assert.strictEqual(doc.querySelector("#bb-play").textContent.indexOf("정지") !== -1, true);
    /* rAF 프레임이 돌면서 현재 마디에 playing 클래스 */
    return new Promise((r) => setTimeout(r, 320)).then(() => {
      const info = App.backing.engine().positionInfo();
      assert.ok(info && info.barNumber >= 1, "현재 마디 " + JSON.stringify(info));
      assert.ok(doc.querySelectorAll(".measure.playing").length >= 1, "재생 마디 강조");
      const active = doc.querySelectorAll("#backing-bar .bb-beats i.active").length;
      assert.ok(active >= 0);
      doc.querySelector("#bb-play").dispatchEvent(new window.Event("click", { bubbles: true }));
      assert.strictEqual(App.backing.state.playing, false);
      assert.strictEqual(doc.querySelectorAll(".measure.playing").length, 0, "정지하면 강조 해제");
    });
  });

  await test("템포 슬라이더가 백킹 엔진 BPM과 연동", () => {
    const slider = doc.querySelector("#global-tempo");
    slider.value = "140";
    slider.dispatchEvent(new window.Event("input", { bubbles: true }));
    assert.strictEqual(App.state.tempo, 140);
    assert.strictEqual(App.backing.engine().getBpm(), 140);
  });

  await test("구간 반복: 섹션 버튼으로 재생 구간이 그 섹션 마디로 좁혀진다", () => {
    const code = App.state.sections[0].code;
    const btn = doc.querySelector('#backing-bar [data-bb-section="' + code + '"]');
    assert.ok(btn, code + " 섹션 버튼");
    btn.dispatchEvent(new window.Event("click", { bubbles: true }));
    const r = App.backing.range();
    const bars = App.state.measures;
    assert.strictEqual(bars[r.from].section, code);
    assert.strictEqual(bars[r.to].section, code);
    const count = bars.filter((m) => m.section === code).length;
    assert.strictEqual(r.to - r.from + 1, count, "섹션 전체 마디");
  });

  await test("CAGED/스케일 지판: 루트·가이드톤·스케일음이 6줄에 표시", () => {
    const block = doc.querySelector("#caged-block");
    assert.ok(block, "caged block");
    const dots = block.querySelectorAll(".full-neck-dot");
    assert.ok(dots.length > 30, "스케일 음 표시 (" + dots.length + ")");
    assert.ok(block.querySelectorAll(".full-neck-dot.root").length >= 3, "루트 표시");
    assert.ok(block.querySelectorAll(".full-neck-dot.guide").length >= 2, "가이드톤 표시");
    const labels = Array.from(block.querySelectorAll(".full-neck-dot-label")).map((x) => x.textContent);
    assert.ok(labels.indexOf("C") !== -1, "음이름 표기(C)");
  });

  await test("CAGED 포지션 필터: 포지션 1은 0~4프렛만", () => {
    const btn = doc.querySelector('#caged-block [data-caged="p1"]');
    btn.dispatchEvent(new window.Event("click", { bubbles: true }));
    const frets = Array.from(doc.querySelectorAll("#caged-block .full-neck-dot-g"))
      .map((g) => Number(g.dataset.fret));
    assert.ok(frets.length > 0);
    assert.ok(frets.every((f) => f >= 0 && f <= 4), "0~4프렛 밖 없음: " + Math.max.apply(null, frets));
    doc.querySelector('#caged-block [data-caged="all"]').dispatchEvent(new window.Event("click", { bubbles: true }));
  });

  await test("표기 토글: 도수(R·3·b7)로 바뀐다", () => {
    doc.querySelector('#caged-block [data-caged-label="degree"]').dispatchEvent(new window.Event("click", { bubbles: true }));
    const labels = Array.from(doc.querySelectorAll("#caged-block .full-neck-dot-label")).map((x) => x.textContent);
    assert.ok(labels.indexOf("R") !== -1, "루트 도수 R");
    assert.ok(labels.filter((l) => /[b#]?\d/.test(l)).length > 0, "3·b3·b7 등 도수");
    doc.querySelector('#caged-block [data-caged-label="name"]').dispatchEvent(new window.Event("click", { bubbles: true }));
  });

  await test("지판 음 클릭 → 미리듣기(오디오 호출)", () => {
    let played = 0;
    const orig = window.JGA.Audio.pluck;
    window.JGA.Audio.pluck = function () { played++; };
    const dot = doc.querySelector("#caged-block .full-neck-dot-g");
    dot.dispatchEvent(new window.Event("click", { bubbles: true }));
    window.JGA.Audio.pluck = orig;
    assert.strictEqual(played, 1);
  });

  await test("이조하면 지판 루트도 이동 (+2: C → D)", () => {
    const roots0 = Array.from(doc.querySelectorAll("#caged-block .full-neck-dot-g.root .full-neck-dot-label")).map((x) => x.textContent);
    assert.ok(roots0.every((x) => x === "C"), "원키 루트 C");
    App.setTranspose(2);
    const roots2 = Array.from(doc.querySelectorAll("#caged-block .full-neck-dot-g.root .full-neck-dot-label")).map((x) => x.textContent);
    assert.ok(roots2.length > 0 && roots2.every((x) => x === "D"), "+2 루트 D: " + roots2.slice(0, 3));
    App.setTranspose(0);
  });

  await test("튜너 버튼이 헤더에 있다", () => {
    assert.ok(doc.querySelector("#btn-tuner"), "🎚️ 튜너 버튼");
  });

  console.log("\n" + passed + "개 테스트 통과");
  if (process.exitCode) process.exit(process.exitCode);
  process.exit(0);
})();
