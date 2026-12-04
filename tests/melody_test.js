#!/usr/bin/env node
/**
 * 멜로디 엔진 테스트 — 재즈 앱
 * 실행: node tests/melody_test.js
 *
 * 1) 65곡 전곡 멜로디 생성 · 음역 · 모노포닉
 * 2) 섹션 반복(AABA)은 같은 선율, 결정론적 시드
 * 3) 키 이조(+2) 시 멜로디가 정확히 반음 단위로 함께 이동
 * 4) 강박은 코드톤
 * 5) 반주(베이스·컴핑)와 단2도/b9 충돌 0 — 65곡 × 스윙/보사노바
 * 6) 콤보상자 on/off · 믹서 게인 연동 (jsdom)
 */
const path = require("path");
const fs = require("fs");
const assert = require("assert");
let jsdom;
try { jsdom = require("jsdom"); } catch (e) { jsdom = require("/workspace/work/domtest/node_modules/jsdom"); }
const { JSDOM, VirtualConsole } = jsdom;

const M = require(path.join(__dirname, "..", "assets", "js", "melody.js"));
const B = require(path.join(__dirname, "..", "assets", "js", "backing.js"));
const JGA = require(path.join(__dirname, "..", "assets", "js", "theory.js"));
const data = JSON.parse(fs.readFileSync(path.join(__dirname, "..", "data", "standards.json"), "utf8"));

const mod12 = (n) => ((n % 12) + 12) % 12;
const pcDist = (a, b) => Math.min(Math.abs(mod12(a) - mod12(b)), 12 - Math.abs(mod12(a) - mod12(b)));

function barsOf(song) {
  const mm = /^(\d+)\s*\/\s*(\d+)$/.exec(String((song.song && song.song.meter) || "").trim());
  let want = mm ? Number(mm[1]) : 4;
  if (!(want >= 2 && want <= 12)) want = 4;
  const bars = song.measures.map((m) => ({
    number: m.number,
    section: m.section,
    beats: want,
    chords: (m.chords || []).map((c) => ({ beat: c.beat || 0, symbol: c.symbol }))
  }));
  /* 곡 박자에 들어가지 않는 코드가 있으면 4박 (앱 backingBars와 같은 규칙) */
  if (!bars.every((b) => b.chords.every((c) => c.beat < b.beats - 1e-9))) {
    bars.forEach((b) => { b.beats = 4; });
  }
  return bars;
}

function fakeAudio(window) {
  class Param {
    constructor(v) { this.value = v; }
    setValueAtTime() { return this; }
    linearRampToValueAtTime() { return this; }
    exponentialRampToValueAtTime(v) { this.value = v; return this; }
    setTargetAtTime(v) { this.value = v; return this; }
    cancelScheduledValues() { return this; }
  }
  class Node {
    constructor(ctx) { this.ctx = ctx; this.gain = new Param(1); this.frequency = new Param(440); this.Q = new Param(1); this.type = ""; this.buffer = null; }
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
    createWaveShaper() { return new Node(this); }
    createConvolver() { return new Node(this); }
    createDynamicsCompressor() { return new Node(this); }
    createAnalyser() { return new Node(this); }
    decodeAudioData(buf, ok) { if (ok) ok({ duration: 1 }); }
  }
  window.AudioContext = FakeCtx;
  window.webkitAudioContext = FakeCtx;
}

let passed = 0, failed = 0;
function test(name, fn) {
  try {
    const r = fn();
    if (r && typeof r.then === "function") return r.then(() => { passed++; console.log("  ✓ " + name); }, (e) => { failed++; console.log("  ✗ " + name + "\n    " + e.message); });
    passed++; console.log("  ✓ " + name);
  } catch (e) { failed++; console.log("  ✗ " + name + "\n    " + (e.stack || e.message)); }
  return Promise.resolve();
}

(async function () {
  console.log("재즈 멜로디 엔진 테스트");

  await test("65곡 전곡: 멜로디가 생성되고 음역 60~84 · 한 성부", () => {
    assert.strictEqual(data.songs.length, 65);
    data.songs.forEach((s) => {
      const bars = barsOf(s);
      const mel = M.build(bars, { groove: "swing", seed: s.song.slug, tempo: s.song.tempo_bpm });
      assert.ok(mel.length >= bars.length, s.song.slug + " 멜로디 음 부족: " + mel.length);
      mel.forEach((n, i) => {
        assert.ok(n.n >= 60 && n.n <= 84, s.song.slug + " 음역: " + n.n);
        assert.ok(n.d > 0 && n.d <= 4.2, s.song.slug + " 길이: " + n.d);
        assert.ok(n.b >= 0 && n.b < bars.length * 4, s.song.slug + " 위치: " + n.b);
        if (i) assert.ok(n.b >= mel[i - 1].b + mel[i - 1].d - 1e-6, s.song.slug + " 성부 겹침");
      });
    });
  });

  await test("AABA: 같은 코드 진행이 돌아오면 같은 선율 (Autumn Leaves A1=A2)", () => {
    const s = data.songs.find((x) => x.song.slug === "autumn-leaves");
    const bars = barsOf(s);
    const mel = M.build(bars, { groove: "swing", seed: "autumn-leaves", tempo: s.song.tempo_bpm });
    const a1 = mel.filter((n) => n.b < 32);
    const a2 = mel.filter((n) => n.b >= 32 && n.b < 64).map((n) => ({ ...n, b: Math.round((n.b - 32) * 1e6) / 1e6 }));
    assert.ok(a1.length >= 4);
    assert.strictEqual(a2.length, a1.length, "A1/A2 음 수");
    a1.forEach((n, i) => {
      assert.strictEqual(Math.round(a2[i].b * 1e6), Math.round(n.b * 1e6), "위치");
      assert.strictEqual(a2[i].n, n.n, "음높이");
      assert.ok(Math.abs(a2[i].d - n.d) < 1e-6, "길이");
    });
  });

  await test("결정론: 같은 시드는 같은 멜로디, 다른 시드는 다른 멜로디", () => {
    const bars = barsOf(data.songs[0]);
    const a = M.build(bars, { groove: "swing", seed: "x", tempo: 120 });
    const b = M.build(bars, { groove: "swing", seed: "x", tempo: 120 });
    const c = M.build(bars, { groove: "swing", seed: "y", tempo: 120 });
    assert.deepStrictEqual(a, b);
    assert.notDeepStrictEqual(a.map((n) => n.n), c.map((n) => n.n));
  });

  await test("이조 +2: 멜로디가 정확히 +2반음, 리듬·길이 그대로", () => {
    const s = data.songs.find((x) => x.song.slug === "blue-bossa");
    const base = barsOf(s);
    const up = base.map((bar) => ({
      ...bar,
      chords: bar.chords.map((c) => ({ ...c, orig: c.symbol, symbol: JGA.transposeChordSymbol(c.symbol, 2, false) }))
    }));
    const a = M.build(base, { groove: "bossa", seed: "bb", tempo: s.song.tempo_bpm });
    const b = M.build(up, { groove: "bossa", seed: "bb", tempo: s.song.tempo_bpm, transpose: 2 });
    assert.strictEqual(a.length, b.length);
    a.forEach((n, i) => {
      assert.strictEqual(b[i].b, n.b, "위치 동일");
      assert.strictEqual(b[i].d, n.d, "길이 동일");
      assert.strictEqual(mod12(b[i].n - n.n), mod12(2), "음이 +2반음: " + n.n + "→" + b[i].n);
      assert.ok(b[i].n >= 60 && b[i].n <= 84);
    });
  });

  await test("강박(1·3박)은 코드톤 — 65곡", () => {
    let checked = 0;
    data.songs.forEach((s) => {
      const bars = barsOf(s);
      const starts = [];
      let acc = 0;
      bars.forEach((b) => { starts.push(acc); acc += b.beats; });
      const mel = M.build(bars, { groove: "swing", seed: s.song.slug, tempo: s.song.tempo_bpm });
      mel.forEach((n) => {
        let barIdx = bars.length - 1;
        for (let k = 0; k < bars.length; k++) if (n.b < starts[k] + bars[k].beats - 1e-6) { barIdx = k; break; }
        const onset = n.b - starts[barIdx];
        const strong = Math.abs(onset) < 1e-6 || Math.abs(onset - 2) < 1e-6;
        if (!strong) return; /* 2·4박·엇박은 경과음 허용 */
        const bar = bars[barIdx];
        if (!bar) return;
        const ch = M.chordAt(bar.chords, onset);
        const info = M.chordInfo(ch.symbol);
        if (!info.tonePcs.includes(mod12(n.n))) {
          /* 프레이즈 마지막 착지음은 코드톤이어야 한다 */
          throw new Error(s.song.slug + " 강박 " + onset + "박 " + n.n + " (" + ch.symbol + ")");
        }
        checked++;
      });
    });
    assert.ok(checked > 2500, "검사 음 수 " + checked);
  });

  await test("반주와 단2도·b9 충돌 0 — 65곡 × 스윙/보사노바 × 이조 8키", () => {
    let pairs = 0;
    data.songs.forEach((s) => {
      ["swing", "bossa"].forEach((groove) => {
        [0, 2, -3, 5, -6, 1, -1, 4].forEach((t) => {
          const bars = barsOf(s).map((bar) => ({
            ...bar,
            chords: bar.chords.map((c) => ({ ...c, symbol: t ? JGA.transposeChordSymbol(c.symbol, t, false) : c.symbol }))
          }));
          const evs = B.buildEvents(bars, groove, { seed: s.song.slug, tempo: s.song.tempo_bpm });
          const mel = evs.filter((e) => e.type === "melody");
          const son = evs.filter((e) => e.type === "bass" || e.type === "comp");
          mel.forEach((n) => {
            son.forEach((e) => {
              if (e.beat < n.beat + n.dur - 1e-6 && e.beat + (e.dur || 0) > n.beat + 1e-6) {
                const notes = e.type === "bass" ? [e.midi] : e.midis;
                notes.forEach((m) => {
                  pairs++;
                  if (pcDist(n.midi, m) === 1) {
                    throw new Error(`${s.song.slug} ${groove} ${t >= 0 ? "+" : ""}${t}: 멜로디 ${n.midi} ↔ ${e.type} ${m} 반음 충돌`);
                  }
                });
              }
            });
          });
        });
      });
    });
    assert.ok(pairs > 100000, "동시발음 쌍 " + pairs);
  });

  await test("그루브 격자: 스윙 1/3박 · 보사노바 1/2박 밖의 음 0 — 65곡 × 2그루브", () => {
    let n = 0;
    data.songs.forEach((s) => {
      const bars = barsOf(s);
      ["swing", "bossa"].forEach((groove) => {
        const subs = groove === "bossa" ? 2 : 3;
        const mel = M.build(bars, { groove: groove, seed: s.song.slug, tempo: s.song.tempo_bpm });
        assert.ok(mel.length > 20, s.song.slug + " " + groove + " 음 수");
        mel.forEach((x) => {
          const k = x.b * subs;
          assert.ok(Math.abs(k - Math.round(k)) < 1e-6,
            s.song.slug + " " + groove + " 격자 이탈: " + x.b);
          n++;
        });
      });
    });
    assert.ok(n > 12000, "검사 음 수 " + n);
  });

  await test("모든 음이 해당 마디 박 안에 있고 길이가 마디를 넘지 않음 — 65곡", () => {
    data.songs.forEach((s) => {
      const bars = barsOf(s);
      const mel = M.build(bars, { groove: "swing", seed: s.song.slug, tempo: s.song.tempo_bpm });
      let acc = 0;
      const starts = bars.map((b) => { const at = acc; acc += b.beats; return at; });
      const total = acc;
      mel.forEach((x) => {
        assert.ok(x.b >= -1e-6 && x.b < total - 1e-6, s.song.slug + " 마디 밖 " + x.b);
        let bi = bars.length - 1;
        for (let i = 0; i < bars.length; i++) if (x.b < starts[i] + bars[i].beats - 1e-6) { bi = i; break; }
        const onset = x.b - starts[bi];
        assert.ok(onset >= -1e-6 && onset < bars[bi].beats - 1e-6, s.song.slug + " 박 범위 " + onset);
        assert.ok(onset + x.d <= bars[bi].beats + 1e-6, s.song.slug + " 마디 넘침 " + x.b + "+" + x.d);
      });
    });
  });

  await test("곡별 멜로디 데이터: 65곡 마디·박자·코드 서명 1:1, 격자 위, 저장값 그대로 재생", () => {
    const mel = JSON.parse(fs.readFileSync(path.join(__dirname, "..", "data", "melodies.json"), "utf8"));
    assert.strictEqual(Object.keys(mel.songs).length, 65);
    M.setData(null);        /* 먼저 엔진으로 다시 만들어 저장값과 대조 */
    let used = 0;
    data.songs.forEach((s) => {
      const bars = barsOf(s);
      const entry = mel.songs[s.song.slug];
      assert.ok(entry, s.song.slug + " 데이터");
      assert.strictEqual(entry.bars, bars.length, s.song.slug + " 마디 수");
      assert.strictEqual(entry.sig, M.signature(bars), s.song.slug + " 코드 서명");
      ["swing", "bossa"].forEach((groove) => {
        const out = M.build(bars, { groove: groove, seed: s.song.slug, tempo: s.song.tempo_bpm });
        assert.strictEqual(out.length, entry[groove].length, s.song.slug + " " + groove + " 음 수");
        out.forEach((n, i) => {
          const a = entry[groove][i];
          assert.ok(Math.abs(n.b * 12 - a[0]) < 1e-6, s.song.slug + " 위치");
          assert.strictEqual(n.n, a[2], s.song.slug + " 음높이");
          used++;
        });
      });
    });
    assert.ok(used > 14000, "저장 선율 사용 " + used);
    /* 저장값을 켜면 같은 선율이 그대로 나온다 */
    M.setData(mel);
    const s1 = data.songs[0];
    const stored = M.build(barsOf(s1), { groove: "swing", seed: s1.song.slug, tempo: s1.song.tempo_bpm });
    const gen = mel.songs[s1.song.slug].swing;
    assert.strictEqual(stored.length, gen.length);
    stored.forEach((n, i) => assert.ok(Math.abs(n.b * 12 - gen[i][0]) < 1e-6 && n.n === gen[i][2]));
    M.setData(null);
    /* 데이터가 없으면 같은 엔진이 같은 선율을 만든다 (사용자 곡 폴백과 동일 경로) */
    const s0 = data.songs[1];
    const a = M.build(barsOf(s0), { groove: "swing", seed: s0.song.slug, tempo: s0.song.tempo_bpm });
    assert.strictEqual(a.length, mel.songs[s0.song.slug].swing.length);
  });

  await test("사용자 코드 차트(멜로디 데이터 없음)도 생성 · 빈 마디 안전", () => {
    const bars = [
      { beats: 4, chords: [{ beat: 0, symbol: "Cmaj7" }] },
      { beats: 4, chords: [{ beat: 0, symbol: "Am7" }, { beat: 2, symbol: "D7" }] },
      { beats: 4, chords: [] },
      { beats: 4, chords: [{ beat: 0, symbol: "G7alt" }] }
    ];
    const mel = M.build(bars, { groove: "swing", seed: "user-chart", tempo: 120 });
    assert.ok(mel.length > 0);
    mel.forEach((n) => assert.ok(isFinite(n.n)));
    assert.deepStrictEqual(M.build([], {}), []);
    assert.deepStrictEqual(M.build([{ beats: 4, chords: [] }], {}), []);
  });

  /* ---------------- jsdom: 콤보상자 · 믹서 연동 ---------------- */
  const DOC = path.join(__dirname, "..", "docs", "index.html");
  const vc = new VirtualConsole();
  const errs = [];
  vc.on("jsdomError", (e) => {
    if (/Could not parse CSS|Not implemented: navigation/.test(e.message)) return;
    errs.push(e.message);
  });
  const dom = await JSDOM.fromFile(DOC, {
    runScripts: "dangerously",
    resources: "usable",
    pretendToBeVisual: true,
    virtualConsole: vc,
    beforeParse(window) { fakeAudio(window); }
  });
  await new Promise((r) => setTimeout(r, 900));
  const win = dom.window;
  const doc = win.document;
  const App = win.JGAApp;

  await test("콤보상자: 기본 켜기 · 끄기 전환 시 믹서 상태와 게인 0", () => {
    assert.ok(App, "JGAApp 노출");
    const sel = doc.querySelector("#backing-bar [data-melody]");
    assert.ok(sel, "멜로디 콤보상자");
    assert.strictEqual(sel.value, "on");
    const WB = win.JGABACKING;
    WB.play({ bars: [{ number: 1, beats: 4, chords: [{ beat: 0, symbol: "Cmaj7" }] }], countIn: false });
    const gains = WB.getGains();
    assert.ok(gains && gains.melody, "멜로디 게인 채널");
    sel.value = "off";
    sel.dispatchEvent(new win.Event("change", { bubbles: true }));
    assert.strictEqual(App.backing.state.mix.melody, false);
    assert.strictEqual(gains.melody.gain.value, 0);
    sel.value = "on";
    sel.dispatchEvent(new win.Event("change", { bubbles: true }));
    assert.strictEqual(App.backing.state.mix.melody, true);
    assert.ok(gains.melody.gain.value > 0);
    WB.stop();
  });

  await test("이조 +2에서 백킹 이벤트의 멜로디가 +2반음 (앱 경로)", () => {
    assert.ok(App);
    const bars = [
      { number: 1, section: "A", beats: 4, chords: [{ beat: 0, symbol: "Dm7", orig: "Cm7" }] },
      { number: 2, section: "A", beats: 4, chords: [{ beat: 0, symbol: "G7", orig: "F7" }] }
    ];
    const ev = B.buildEvents(bars, "swing", { seed: "x", transpose: 2 }).filter((e) => e.type === "melody");
    const ev0 = B.buildEvents(bars.map((b) => ({ ...b, chords: b.chords.map((c) => ({ ...c, symbol: c.orig })) })), "swing", { seed: "x" }).filter((e) => e.type === "melody");
    assert.strictEqual(ev.length, ev0.length);
    ev.forEach((n, i) => assert.strictEqual(mod12(n.midi - ev0[i].midi), 2));
  });

  console.log("\n" + passed + "개 테스트 통과, " + failed + "개 실패" + (errs.length ? " (jsdom 오류 " + errs.length + ")" : ""));
  dom.window.close();
  process.exit(failed ? 1 : 0);
})();
