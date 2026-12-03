#!/usr/bin/env node
/**
 * 곡별 멜로디 데이터 생성 — data/melodies.json + assets/js/melody-data.js
 *
 * 표준 데이터(data/standards.json)의 코드 차트 65곡에 대해
 *   · 마디 수·박자(4/4, 3/4)·코드 진행과 1:1로 맞는
 *   · 그루브 격자(스윙 1/3박 · 보사노바 1/2박) 위의 테마 선율
 * 을 두 그루브로 만들어 저장한다.
 *
 * 앱은 저장된 선율을 그대로 쓰고(같은 곡은 언제나 같은 선율),
 * 서명(sig)이 코드 차트와 다르거나 사용자가 만든 곡이면 엔진이 즉석에서 만든다.
 *
 * 실행: node tools/build_melodies.js
 */
const fs = require("fs");
const path = require("path");
const M = require(path.join(__dirname, "..", "assets", "js", "melody.js"));

const BASE = path.join(__dirname, "..");
const TPQ = M.TPQ;

const data = JSON.parse(fs.readFileSync(path.join(BASE, "data", "standards.json"), "utf8"));

function meterBeats(song) {
  const m = /^(\d+)\s*\/\s*(\d+)$/.exec(String((song && song.meter) || "").trim());
  if (!m) return 4;
  const num = Number(m[1]);
  return num >= 2 && num <= 12 ? num : 4;
}

function barsOf(entry) {
  const want = meterBeats(entry.song);
  const rows = entry.measures.map((m) => ({
    number: m.number,
    section: m.section,
    beats: want,
    chords: (m.chords || []).map((c) => ({ beat: Number(c.beat) || 0, symbol: c.symbol }))
  }));
  /* 마디 길이 안에 들어가지 않는 코드가 있으면 그 곡은 4박으로 둔다 */
  const fits = rows.every((b) => b.chords.every((c) => c.beat < b.beats - 1e-9));
  if (!fits) rows.forEach((b) => { b.beats = 4; });
  return rows;
}

function pack(notes) {
  return notes.map((n) => [
    Math.round(n.b * TPQ),
    Math.max(1, Math.round(n.d * TPQ)),
    n.n,
    Math.round(n.v * 100)
  ]);
}

const out = { version: M.VERSION, songs: {} };
let totals = { 65: 0, swing: 0, bossa: 0 };

data.songs.forEach((entry) => {
  const bars = barsOf(entry);
  const slug = entry.song.slug;
  const spec = {
    id: entry.song.id,
    title: entry.song.title,
    bars: bars.length,
    beats: bars.map((b) => b.beats),
    sig: M.signature(bars),
    swing: pack(M.build(bars, { groove: "swing", seed: slug, tempo: entry.song.tempo_bpm })),
    bossa: pack(M.build(bars, { groove: "bossa", seed: slug, tempo: entry.song.tempo_bpm }))
  };
  out.songs[slug] = spec;
  totals.swing += spec.swing.length;
  totals.bossa += spec.bossa.length;
  totals[65]++;
});

fs.writeFileSync(path.join(BASE, "data", "melodies.json"), JSON.stringify(out) + "\n", "utf8");

const js = "/* 자동 생성: node tools/build_melodies.js — data/standards.json에서 만든 곡별 테마 선율 */\n"
  + "window.JGAMELODIES = " + JSON.stringify(out) + ";\n";
fs.writeFileSync(path.join(BASE, "assets", "js", "melody-data.js"), js, "utf8");

const kb = (p) => (fs.statSync(p).size / 1024).toFixed(0) + "KB";
console.log("곡 " + Object.keys(out.songs).length + "개 · 스윙 음 " + totals.swing
  + " · 보사노바 음 " + totals.bossa);
console.log("data/melodies.json " + kb(path.join(BASE, "data", "melodies.json"))
  + " · assets/js/melody-data.js " + kb(path.join(BASE, "assets", "js", "melody-data.js")));
