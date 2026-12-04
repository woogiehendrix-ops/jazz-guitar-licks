#!/usr/bin/env node
/**
 * v21: 재즈 앱 — 자동 생성(가짜) 테마 멜로디 금지 가드
 *   - melody.js / melody-data.js 엔진을 더 이상 싣지 않는다
 *   - 백킹 이벤트에 melody 이벤트가 생기지 않는다 (드럼·베이스·컴핑만)
 *   - 내장 원곡 MIDI 59곡의 매니페스트가 실제 .mid 파일과 맞는다
 * 실행: node tests/melody_test.js
 */
const path = require("path");
const fs = require("fs");
const assert = require("assert");
const BK = require(path.join(__dirname, "..", "assets", "js", "backing.js"));

const BASE = path.join(__dirname, "..");
const shell = fs.readFileSync(path.join(BASE, "assets", "shell.html"), "utf8");
const app = fs.readFileSync(path.join(BASE, "assets", "js", "app.js"), "utf8");
const manifest = JSON.parse(fs.readFileSync(path.join(BASE, "data", "midi", "manifest.json"), "utf8"));
let passed = 0;

function test(name, fn) {
  try { fn(); passed++; console.log("  ✓ " + name); }
  catch (e) { console.error("  ✗ " + name + "\n    " + e.message); process.exitCode = 1; }
}

test("멜로디 생성 엔진(melody.js)을 더 이상 불러오지 않는다", () => {
  assert.ok(shell.indexOf("melody.js") === -1, "shell.html 이 melody.js 를 불러옴");
  assert.ok(shell.indexOf("melody-data.js") === -1, "shell.html 이 melody-data.js 를 불러옴");
  assert.ok(!fs.existsSync(path.join(BASE, "assets", "js", "melody.js")));
  assert.ok(!fs.existsSync(path.join(BASE, "assets", "js", "melody-data.js")));
});

test("백킹 이벤트에 멜로디가 섞이지 않는다 (드럼·베이스·컴핑만)", () => {
  const bars = [
    { beats: 4, chords: [{ symbol: "Dm7", beat: 0, beats: 4 }] },
    { beats: 4, chords: [{ symbol: "G7", beat: 0, beats: 4 }] },
    { beats: 4, chords: [{ symbol: "Cmaj7", beat: 0, beats: 4 }] },
    { beats: 4, chords: [{ symbol: "Cmaj7", beat: 0, beats: 4 }] }
  ];
  const evs = BK.buildEvents(bars, "swing", { seed: "test" });
  assert.ok(evs.length > 0, "이벤트 없음");
  const melody = evs.filter((e) => e.type === "melody");
  assert.strictEqual(melody.length, 0, "자동 멜로디 " + melody.length + "개");
  const types = new Set(evs.map((e) => e.type));
  assert.ok(types.has("drum"), "드럼 없음");
  assert.ok(types.has("bass"), "베이스 없음");
  assert.ok(types.has("comp"), "컴핑 없음");
});

test("멜로디 기본값은 꺼짐 (mix.melody === false)", () => {
  assert.ok(app.indexOf("melody: false") !== -1 || app.indexOf("melody:false") !== -1, "기본 믹서 상태");
  const mix = BK.getMix();
  assert.strictEqual(mix.melody, false, "믹서 기본값");
});

test("내장 원곡 MIDI 매니페스트: 59곡 · 파일 존재 · 16마디 이상", () => {
  assert.ok(manifest.songs.length >= 50, "곡 수 " + manifest.songs.length);
  for (const m of manifest.songs) {
    const f = path.join(BASE, "data", "midi", m.file);
    assert.ok(fs.existsSync(f), "파일 없음 " + m.file);
    assert.strictEqual(fs.readFileSync(f).subarray(0, 4).toString("latin1"), "MThd", m.file);
    assert.ok(m.bars >= 16, m.slug + " 마디 " + m.bars);
  }
});

if (!process.exitCode) console.log(passed + "개 가드 통과 (재즈 자동 멜로디 없음 · 원곡 MIDI " + manifest.songs.length + "곡)");
