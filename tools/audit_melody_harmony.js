#!/usr/bin/env node
/**
 * 재즈 멜로디 · 반주 불협화음 전수 감사
 * 실행: node tools/audit_melody_harmony.js
 *
 * 65곡 × 스윙/보사노바 × 이조 8키(−6~+6)에서
 *   · 멜로디 ↔ 베이스/컴핑 동시발음의 단2도(반음)·b9 충돌
 *   · 멜로디 강박(1·3박)의 코드톤 이탈
 *   · 멜로디 음역(60~84) 이탈
 * 을 센다. 마지막 줄의 "위반 0" 이 기준.
 */
"use strict";
const fs = require("fs");
const path = require("path");
const M = require(path.join(__dirname, "..", "assets", "js", "melody.js"));
const B = require(path.join(__dirname, "..", "assets", "js", "backing.js"));
const JGA = require(path.join(__dirname, "..", "assets", "js", "theory.js"));

const data = JSON.parse(fs.readFileSync(path.join(__dirname, "..", "data", "standards.json"), "utf8"));
const mod12 = (n) => ((n % 12) + 12) % 12;
const pcDist = (a, b) => Math.min(Math.abs(mod12(a) - mod12(b)), 12 - Math.abs(mod12(a) - mod12(b)));

function barsOf(song, t) {
  return song.measures.map((m) => ({
    number: m.number,
    section: m.section,
    beats: 4,
    chords: (m.chords || []).map((c) => ({
      beat: c.beat || 0,
      symbol: t ? JGA.transposeChordSymbol(c.symbol, t, false) : c.symbol,
      orig: c.symbol
    }))
  }));
}

const keys = [0, 2, -3, 5, -6, 1, -1, 4];
let pairs = 0, semitone = 0, b9 = 0, strongOff = 0, strongNonChord = 0, rangeBad = 0, notes = 0;
const grooves = ["swing", "bossa"];
const perSong = [];

data.songs.forEach((s) => {
  let songPairs = 0, songBad = 0;
  grooves.forEach((groove) => {
    keys.forEach((t) => {
      const bars = barsOf(s, t);
      const evs = B.buildEvents(bars, groove, { seed: s.song.slug, tempo: s.song.tempo_bpm, transpose: t });
      const mel = evs.filter((e) => e.type === "melody");
      const son = evs.filter((e) => e.type === "bass" || e.type === "comp");
      notes += mel.length;
      mel.forEach((n) => {
        if (n.midi < 60 || n.midi > 84) rangeBad++;
        son.forEach((e) => {
          if (e.beat < n.beat + n.dur - 1e-6 && e.beat + (e.dur || 0) > n.beat + 1e-6) {
            const list = e.type === "bass" ? [e.midi] : e.midis;
            list.forEach((m) => {
              pairs++;
              songPairs++;
              const d = pcDist(n.midi, m);
              if (d === 1) { semitone++; songBad++; }
              /* b9: 멜로디가 베이스 근음의 단9도 위에서 길게 */
              if (e.type === "bass" && mod12(n.midi - m) === 1 && n.dur >= 0.5) { b9++; songBad++; }
            });
          }
        });
      });
      /* 강박 코드톤 */
      mel.forEach((n) => {
        const barIdx = Math.floor((n.beat + 1e-6) / 4);
        const onset = n.beat - barIdx * 4;
        const strong = Math.abs(onset) < 1e-6 || Math.abs(onset - 2) < 1e-6;
        if (!strong) return;
        const bar = bars[barIdx];
        if (!bar) return;
        const ch = M.chordAt(bar.chords, onset);
        const info = M.chordInfo(ch.orig || ch.symbol);
        const shift = (pc) => mod12(pc + (t || 0));
        const tones = info.tonePcs.map(shift);
        const scale = info.scalePcs.map(shift);
        /* 반주와 반음이 부딪혀 스케일음으로 옮겨진 경우는 정상 — 스케일 밖만 위반 */
        if (scale.indexOf(mod12(n.midi)) === -1) strongOff++;
        if (tones.indexOf(mod12(n.midi)) === -1) strongNonChord++;
      });
    });
  });
  perSong.push({ song: s.song.title, pairs: songPairs, bad: songBad });
});

const total = semitone + b9 + strongOff + rangeBad;
console.log("재즈 멜로디 불협화음 전수 감사");
console.log("  곡: " + data.songs.length + " · 그루브 2 · 이조 " + keys.length + "키 = " +
  (data.songs.length * 2 * keys.length) + "회 재생");
console.log("  멜로디 음: " + notes);
console.log("  동시발음 쌍: " + pairs);
console.log("  반음(단2도) 충돌: " + semitone);
console.log("  베이스 근음 대비 b9: " + b9);
console.log("  강박 스케일 밖(위반): " + strongOff);
console.log("  강박 비코드톤(텐션, 정상): " + strongNonChord);
console.log("  음역(60~84) 이탈: " + rangeBad);
const worst = perSong.filter((x) => x.bad).sort((a, b) => b.bad - a.bad).slice(0, 5);
if (worst.length) console.log("  위반 곡: " + worst.map((x) => x.song + "(" + x.bad + ")").join(", "));
console.log(total === 0 ? "\n위반 0 — 통과" : "\n위반 " + total + "건 — 실패");
process.exit(total === 0 ? 0 : 1);
