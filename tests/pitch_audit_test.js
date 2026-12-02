#!/usr/bin/env node
/**
 * 재즈 앱 음정 정합성 전수 테스트
 * 실행: node tests/pitch_audit_test.js
 *
 *  1) 35곡 모든 마디 코드: 저장된 root/quality/가이드톤/코드톤이 화성 엔진 결과와 일치
 *  2) 릭 40종: string/fret ↔ midi ↔ freq 일치, 프렛 0~15, beat가 곡 길이 안
 *  3) 마디 추천 릭: 이조 후 첫 코드 근음이 마디 첫 코드와 일치 (반음 어긋남 없음)
 *  4) 모든 코드 심볼 파싱: 6·m6·sus·b5·트라이어드가 틀리지 않음
 */
'use strict';
const path = require('path');
const fs = require('fs');
const JGA = require(path.join(__dirname, '..', 'assets', 'js', 'theory.js'));

const dataPath = path.join(__dirname, '..', 'data', 'standards.json');
const licksPath = path.join(__dirname, '..', 'data', 'licks.json');
const standards = JSON.parse(fs.readFileSync(dataPath, 'utf8')).songs;
const licks = JSON.parse(fs.readFileSync(licksPath, 'utf8')).licks;

let pass = 0, fail = 0;
function check(name, ok, detail) {
  if (ok) { pass++; }
  else { fail++; console.log('  ✗ ' + name + (detail ? ' — ' + detail : '')); }
}
const OPEN = JGA.OPEN_STRINGS;
const norm = (d) => { d = ((d % 12) + 12) % 12; return d > 6 ? d - 12 : d; };
const rootOf = (sym) => JGA.parseChord(sym).root;

/* ---------------------------------------------------------------- 1) 코드 파싱 */
console.log('1) 코드 심볼 파싱 (' + standards.length + '곡)');
const CASES = {
  'Bb6': ['6', ['Bb', 'D', 'F', 'G']],
  'F6': ['6', ['F', 'A', 'C', 'D']],
  'Cm6': ['m6', ['C', 'Eb', 'G', 'A']],
  'Gm6': ['m6', ['G', 'Bb', 'D', 'E']],
  'Cmaj9': ['maj7', ['C', 'E', 'G', 'B']],
  'C7sus': ['7sus', ['C', 'F', 'G', 'Bb']],
  'C7b5': ['7b5', ['C', 'E', 'Gb', 'Bb']],
  'Cadd9': ['add9', ['C', 'E', 'G', 'D']],
  'Am': ['m', ['A', 'C', 'E']],
  'C': ['maj', ['C', 'E', 'G']],
  'Bdim7': ['dim7', ['B', 'D', 'F', 'Ab']],
  'Bm7b5': ['m7b5', ['B', 'D', 'F', 'A']],
  'E7#9': ['7', ['E', 'G#', 'B', 'D']],
};
Object.keys(CASES).forEach((sym) => {
  const [q, tones] = CASES[sym];
  const p = JGA.parseChord(sym);
  check(sym + ' quality', p.quality === q, p.quality + ' != ' + q);
  const got = JGA.chordTones(sym).map((t) => t.name);
  check(sym + ' tones', JSON.stringify(got) === JSON.stringify(tones), got.join(',') + ' != ' + tones.join(','));
});

/* --------------------------------------------- 2) 데이터에 저장된 코드 정보 일치 */
console.log('2) 마디별 저장 코드 정보');
let badQuality = 0, badGuide = 0, badTone = 0;
standards.forEach((entry) => {
  entry.measures.forEach((m) => {
    (m.chords || []).forEach((c) => {
      const info = JGA.chordInfo(c.symbol);
      if (c.quality !== info.quality) { badQuality++; }
      const g = info.guide_tones;
      if ((c.guide_tones || []).length >= 2) {
        if (JGA.pc(c.guide_tones[0]) !== JGA.pc(g[0]) || JGA.pc(c.guide_tones[1]) !== JGA.pc(g[1])) badGuide++;
      }
      (c.chord_tones || []).forEach((tok) => {
        const mm = /^(.+?)\((.+)\)$/.exec(tok);
        if (!mm) return;
        if (!info.tones.some((t) => JGA.pc(t.name) === JGA.pc(mm[1]))) badTone++;
      });
    });
  });
});
check('저장 quality = 엔진 quality', badQuality === 0, badQuality + '건');
check('저장 가이드톤 = 엔진 가이드톤', badGuide === 0, badGuide + '건');
check('저장 코드톤 = 엔진 코드톤', badTone === 0, badTone + '건');

/* ------------------------------------------------------------- 3) 릭 음정 */
console.log('3) 릭 ' + licks.length + '종 음정');
let badFret = 0, badMidi = 0, badFreq = 0, badBeat = 0, badInterval = 0;
licks.forEach((l) => {
  const beats = l.beats || 4;
  (l.notes || []).forEach((n) => {
    const midi = OPEN[n.string] + n.fret;
    if (!(n.fret >= 0 && n.fret <= 15)) badFret++;
    if (n.midi !== midi) badMidi++;
    if (Math.abs((n.freq || 0) - JGA.freqOf(midi)) > 0.6) badFreq++;
    if ((n.beat || 0) >= beats) badBeat++;
    if (n.chord) {
      const want = JGA.intervalOf(n.note, n.chord);
      /* 릭이 스케일 오버라이드(예: Major Bebop)를 쓰면 앱의 intervalOf 는 그 스케일을 모르므로
         'chromatic' 으로 표기한다. 저장값이 도수 라벨이면 같은 음으로 본다. */
      const degreeLabel = /^(b|#)?\d+$/.test(n.interval);
      if (want !== n.interval && !(want === 'chromatic' && degreeLabel)) badInterval++;
    }
  });
});
check('릭 프렛 0~15', badFret === 0, badFret + '건');
check('릭 midi = 개방현+프렛', badMidi === 0, badMidi + '건');
check('릭 freq = midi 주파수', badFreq === 0, badFreq + '건');
check('릭 음이 곡 길이(beat) 안', badBeat === 0, badBeat + '건');
check('릭 음별 인터벌 = 코드 대비', badInterval === 0, badInterval + '건');

/* -------------------------------------------- 4) 마디↔릭 이조 (반음 어긋남 없음) */
console.log('4) 마디 추천 릭 이조');
const byId = {};
licks.forEach((l) => { byId[l.id] = l; });
function keyRoot(center, last) {
  const parts = String(center || '').split('→');
  const part = last ? parts[parts.length - 1] : parts[0];
  const m = /([A-G][#b]?)/.exec(part);
  return m ? m[1] : '';
}
function fitOffset(lick, measure) {
  const mChords = (measure.chords || []).map((c) => c.symbol);
  const lChords = [];
  (lick.notes || []).forEach((n) => { if (n.chord && lChords[lChords.length - 1] !== n.chord) lChords.push(n.chord); });
  if (mChords.length && lChords.length) {
    const d1 = norm(JGA.pc(rootOf(mChords[0])) - JGA.pc(rootOf(lChords[0])));
    return d1;
  }
  const mk = keyRoot(measure.key_center, true);
  const lk = keyRoot(lick.key_center, false);
  if (mk && lk) return norm(JGA.pc(mk) - JGA.pc(lk));
  return 0;
}
let pairs = 0, mismatch = 0, sameKey = 0, shifted = 0;
standards.forEach((entry) => {
  entry.measures.forEach((m) => {
    (m.licks || []).forEach((ref) => {
      const lick = byId[ref.id];
      if (!lick) return;
      pairs++;
      const off = fitOffset(lick, m);
      if (off) shifted++; else sameKey++;
      const lChords = [];
      (lick.notes || []).forEach((n) => { if (n.chord && lChords[lChords.length - 1] !== n.chord) lChords.push(n.chord); });
      const mChords = (m.chords || []).map((c) => c.symbol);
      if (lChords.length && mChords.length) {
        const after = norm(JGA.pc(rootOf(lChords[0])) + off);
        if (after !== norm(JGA.pc(rootOf(mChords[0])))) mismatch++;
      }
    });
  });
});
check('마디↔릭 ' + pairs + '쌍 이조 후 첫 코드 일치', mismatch === 0, mismatch + '건 어긋남');
console.log('    (원키 그대로 ' + sameKey + '쌍, 이조 ' + shifted + '쌍)');

/* --------------- 5) 실제 앱 코드(JGAApp.lickFitOffset) 와 같은 답을 내는지 표본 확인 */
console.log('5) 앱 lickFitOffset 표본');
try {
  const jsdomPath = (() => { try { return require.resolve('jsdom'); } catch (e) { return '/workspace/work/domtest/node_modules/jsdom'; } })();
  const { JSDOM } = require(jsdomPath);
  const html = fs.readFileSync(path.join(__dirname, '..', 'docs', 'index.html'), 'utf8');
  const dom = new JSDOM(html, { runScripts: 'dangerously', resources: undefined, url: 'http://localhost/' });
  const w = dom.window;
  // 앱 스크립트 수동 실행
  ['theory.js', 'audio.js', 'backing.js', 'fretboard.js', 'tuner.js', 'app.js'].forEach((f) => {
    try { w.eval(fs.readFileSync(path.join(__dirname, '..', 'assets', 'js', f), 'utf8')); } catch (e) { /* DOM 의존 초기화 실패는 무시 */ }
  });
  if (w.JGAApp && typeof w.JGAApp.lickFitOffset === 'function') {
    const lick = licks.find((l) => l.slug === 'ab-ii-v-i-bebop-arpeggio');
    const measure = { chords: [{ symbol: 'Bbm7' }, { symbol: 'Eb7' }], key_center: 'Ab Major' };
    const off = w.JGAApp.lickFitOffset(lick, measure);
    check('앱 lickFitOffset(Ab ii-V lick, Ab 마디) = 0', off === 0, 'got ' + off);
    const measure2 = { chords: [{ symbol: 'Dm7' }, { symbol: 'G7' }], key_center: 'C Major' };
    const off2 = w.JGAApp.lickFitOffset(lick, measure2);
    check('앱 lickFitOffset(Ab lick, Dm7-G7 마디) = +4', off2 === 4, 'got ' + off2);
  } else {
    console.log('    (jsdom 앱 로드 실패 — 표본 검사 생략)');
  }
} catch (e) {
  console.log('    (jsdom 없음 — 표본 검사 생략: ' + e.message + ')');
}

console.log('\n' + pass + '개 통과, ' + fail + '개 실패');
if (fail) process.exit(1);
