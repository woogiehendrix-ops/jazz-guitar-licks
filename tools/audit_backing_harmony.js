#!/usr/bin/env node
/**
 * 재즈 백킹 트랙 — 동시 발음 음정 전수 감사
 * 실행: node tools/audit_backing_harmony.js [--verbose]
 *
 * buildEvents()가 만드는 실제 이벤트(드럼 제외)에서 **같이 울리는** 베이스 음과
 * 컴핑 보이싱 음의 실제 반음 수를 계산해, 귀에 걸리는 충돌을 찾는다.
 *
 *  1) 같은 코드의 화성음끼리 단2도/b9(1·13반음)로 지속 → 진짜 불협 (위반)
 *     · 경과음·어프로치(화성음이 아닌 베이스 음)는 스쳐 가는 것이므로 정상
 *  2) 컴핑이 코드 변경 지점을 넘겨 울려 다음 코드와 부딪히는지 (위반)
 *  3) 컴핑 보이싱 내부에 단2도가 있는지 (근음 없는 3·7도 보이싱이면 없어야 함)
 *  4) 참고 통계: 저음역 장7도(11반음), 트라이톤(도미넌트에서 정상)
 */
'use strict';
const path = require('path');
const fs = require('fs');
const JGA = require(path.join(__dirname, '..', 'assets', 'js', 'theory.js'));
const BK = require(path.join(__dirname, '..', 'assets', 'js', 'backing.js'));

const data = JSON.parse(fs.readFileSync(path.join(__dirname, '..', 'data', 'standards.json'), 'utf8'));
const VERBOSE = process.argv.includes('--verbose');
const GROOVES = ['swing', 'bossa'];
const TRANSPOSES = [0, 2, -3, 5, -6, 7, -2, 4];
const NAMES = ['C', 'C#', 'D', 'Eb', 'E', 'F', 'F#', 'G', 'Ab', 'A', 'Bb', 'B'];
const nm = (m) => NAMES[((m % 12) + 12) % 12] + (Math.floor(m / 12) - 1);
const mod12 = (n) => ((n % 12) + 12) % 12;

function transposeSymbol(sym, semis) {
  return semis ? JGA.transposeChordSymbol(sym, semis) : sym;
}
function barsOf(song, semis) {
  return song.measures.map((m) => ({
    number: m.number, section: m.section, beats: Number(m.beats) || 4,
    chords: (m.chords || []).map((c) => ({ symbol: transposeSymbol(c.symbol, semis), beat: c.beat }))
  }));
}
function locate(bars, beat) {
  let acc = 0;
  for (let i = 0; i < bars.length; i++) {
    const beats = Number(bars[i].beats) || 4;
    if (beat < acc + beats - 1e-9) {
      const at = (bars[i].chords || []).filter((c) => (c.beat || 0) <= beat - acc + 1e-9).pop();
      return { index: i, beats, local: beat - acc, symbol: at && at.symbol };
    }
    acc += beats;
  }
  const last = bars[bars.length - 1];
  return { index: bars.length - 1, beats: Number(last.beats) || 4, local: 0, symbol: null };
}
function chordPcs(sym) {
  if (!sym) return null;
  const p = JGA.parseChord(sym);
  const q = JGA.QUALITIES[p.quality] || JGA.QUALITIES.maj7;
  const rootPc = mod12(JGA.pc(p.root));
  const set = new Set(q.intervals.map((iv) => mod12(rootPc + iv)));
  if (p.bass) set.add(mod12(JGA.pc(p.bass)));
  return set;
}

const hard = [];
const bleed = [];
const inner = [];
const stat = { pairs: 0, evals: 0, maj7low: 0, tritone: 0, passing: 0 };

for (const song of data.songs) {
  for (const groove of GROOVES) {
    for (const t of TRANSPOSES) {
      const bars = barsOf(song, t);
      const events = BK.buildEvents(bars, groove);
      const total = BK.totalBeatsOf(bars);

      /* 2) 컴핑이 코드 변경을 넘겨 울리는가 */
      for (const c of events) {
        if (c.type !== 'comp') continue;
        const loc = locate(bars, c.beat);
        const bar = bars[loc.index];
        const nextChange = (bar.chords || []).map((x) => x.beat).filter((b) => b > (loc.local + 1e-9))
          .sort((a, b) => a - b)[0];
        const limit = (loc.local + (c.dur || 1)) - (nextChange == null ? loc.beats : nextChange);
        if (limit > 0.03) {
          bleed.push({ song: song.song.title, groove, t, bar: loc.index + 1, sym: loc.symbol, over: +limit.toFixed(2) });
        }
      }

      for (let i = 0; i < events.length; i++) {
        const b = events[i];
        if (b.type !== 'bass') continue;
        let nextBass = total;
        for (let j = i + 1; j < events.length; j++) if (events[j].type === 'bass') { nextBass = events[j].beat; break; }
        const be = Math.min(b.beat + (b.dur || 0.95), nextBass);
        for (const c of events) {
          if (c.type !== 'comp') continue;
          const ov = Math.min(be, c.beat + (c.dur || 1)) - Math.max(b.beat, c.beat);
          if (ov <= 0.02) continue;
          stat.evals++;
          const loc = locate(bars, b.beat);
          const pcs = chordPcs(loc.symbol);
          for (const m of c.midis) {
            stat.pairs++;
            const d = m - b.midi;
            const ic = mod12(d);
            if (ic === 1) {
              const bPc = mod12(b.midi), cPc = mod12(m);
              const bothChord = pcs && pcs.has(bPc) && pcs.has(cPc);
              if (bothChord && ov > 0.30) {
                hard.push({ song: song.song.title, groove, t, bar: loc.index + 1,
                  beat: Math.floor(loc.local) + 1, sym: loc.symbol, bass: b.midi, comp: m, ov: +ov.toFixed(2) });
              } else stat.passing++;
            } else if (ic === 11 && d > 0 && d <= 11) stat.maj7low++;
            else if (ic === 6) stat.tritone++;
          }
        }
      }

      /* 3) 보이싱 내부 단2도 */
      for (const c of events) {
        if (c.type !== 'comp') continue;
        const s = c.midis.slice().sort((a, b) => a - b);
        for (let k = 1; k < s.length; k++) {
          if (s[k] - s[k - 1] === 1) {
            inner.push({ song: song.song.title, groove, t, bar: locate(bars, c.beat).index + 1,
              sym: chordPcs(locate(bars, c.beat).symbol) && locate(bars, c.beat).symbol, midis: s.join(',') });
          }
        }
      }
    }
  }
}

function group(list, keyFn, label) {
  const map = new Map();
  for (const v of list) {
    const k = keyFn(v);
    if (!map.has(k)) map.set(k, { ...v, n: 0 });
    map.get(k).n++;
  }
  const arr = [...map.values()].sort((a, b) => b.n - a.n);
  console.log('\n%s: 총 %d건 / 종류 %d', label, list.length, arr.length);
  for (const v of (VERBOSE ? arr : arr.slice(0, 15))) {
    if (v.bass != null) {
      console.log('  [%d] %s · %s · %s · 마디%d %d박 · 베이스%s ↔ 컴핑%s · %.2f박',
        v.n, v.song, v.groove, v.sym, v.bar, v.beat || 0, nm(v.bass), nm(v.comp), v.ov);
    } else if (v.midis != null) {
      console.log('  [%d] %s · %s · %s · 마디%d · %s', v.n, v.song, v.groove, v.sym, v.bar, v.midis);
    } else {
      console.log('  [%d] %s · %s · %s · 마디%d · 넘김 %.2f박', v.n, v.song, v.groove, v.sym, v.bar, v.over);
    }
  }
  return list.length;
}

console.log('== 재즈 백킹 동시 발음 감사 ==  곡 %d × 그루브 2 × 이조 %d', data.songs.length, TRANSPOSES.length);
console.log('베이스↔컴핑 동시 쌍 %d · 베이스음 %d', stat.pairs, stat.evals);
const h = group(hard, (v) => [v.song, v.groove, v.sym, v.bass, v.comp].join('|'), '① 화성음끼리 b9/단2도 지속(위반)');
const bl = group(bleed, (v) => [v.song, v.groove, v.sym].join('|'), '② 코드 변경 넘김(위반)');
const inn = group(inner, (v) => [v.song, v.groove, v.sym].join('|'), '③ 보이싱 내부 단2도(위반)');
console.log('\n참고) 경과음 반음 %d · 저음역 장7도 %d · 트라이톤 %d', stat.passing, stat.maj7low, stat.tritone);
const total = h + bl + inn;
console.log(total ? '\n결과: 위반 ' + total + '건' : '\n결과: 위반 0건 ✔');
process.exit(total ? 1 : 0);
