/*!
 * JGA MIDI — 재즈 앱의 .mid 가져오기 · 멀티트랙 재생 패널 (v20)
 * ============================================================================
 *  · .mid 파일을 올리면 마디별 코드를 분석해 코드 차트(Dm7 | G7 | Cmaj7 …)를
 *    자동으로 만들고, 원곡 MIDI 트랙을 그대로 재생한다.
 *  · 재생 패널은 락 앱과 같은 Studio(트랜스포트·믹서·타임라인)를 쓴다.
 *  · 가져온 곡은 브라우저(localStorage: jga:midi:songs)에 저장되어
 *    정적 배포본·PHP 배포본 어디서든 다시 열 수 있다.
 * ============================================================================
 */
(function (root, factory) {
  var api = factory(root);
  if (typeof module === "object" && module.exports) module.exports = api;
  else {
    root.JGA = root.JGA || {};
    root.JGA.Midi = api;
  }
})(typeof self !== "undefined" ? self : this, function (root) {
  "use strict";

  var LS_KEY = "jga:midi:songs";

  function LS() {
    return {
      read: function (key, dflt) {
        try {
          var raw = localStorage.getItem(key);
          return raw ? JSON.parse(raw) : dflt;
        } catch (e) { return dflt; }
      },
      write: function (key, val) {
        try {
          localStorage.setItem(key, JSON.stringify(val));
          return true;
        } catch (e) { return false; }
      }
    };
  }

  function slugify(text) {
    return String(text || "midi").toLowerCase()
      .replace(/['’"]/g, "")
      .replace(/[^a-z0-9가-힣]+/g, "-")
      .replace(/^-+|-+$/g, "").slice(0, 48) || "midi";
  }

  function round3(n) { return Math.round(n * 1000) / 1000; }

  function pcName(pc, flat) {
    var S = ["C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B"];
    var F = ["C", "Db", "D", "Eb", "E", "F", "Gb", "G", "Ab", "A", "Bb", "B"];
    return (flat ? F : S)[((pc % 12) + 12) % 12];
  }

  /** 키 추정: 마지막 마디 코드의 근음 + 성질 */
  function guessKey(chords) {
    var last = null;
    for (var i = chords.length - 1; i >= 0; i--) {
      if (chords[i] && chords[i].name) { last = chords[i]; break; }
    }
    if (!last) return { name: "", minor: false };
    return { name: pcName(last.root, [1, 3, 6, 8, 10].indexOf(last.root) >= 0), minor: /m(?!aj)/.test(last.quality || "") };
  }

  /**
   * SMF 파싱 결과 → 재즈 앱 곡 데이터 {song, sections, measures}
   */
  function buildSong(parsed, opts) {
    opts = opts || {};
    var CD = root.RGM && root.RGM.ChordDetect;
    var flatChords = CD ? CD.analyze(parsed, parsed.bars) : [];
    var bars = parsed.bars || [4];
    var measures = [];
    var acc = 0;
    var prevSymbol = "";
    bars.forEach(function (beats, i) {
      var start = acc;
      var end = acc + beats;
      acc = end;
      var cs = flatChords.filter(function (c) { return c.b >= start - 1e-6 && c.b < end - 1e-6; })
        .map(function (c) {
          return {
            symbol: c.name,
            beat: round3(c.b - start),
            beats: round3(Math.min(c.d, end - c.b)),
            root: pcName(c.root, false),
            quality: c.quality
          };
        });
      if (!cs.length) {
        cs = [{ symbol: prevSymbol || "C", beat: 0, beats: beats, root: "C", quality: "" }];
      }
      prevSymbol = cs[cs.length - 1].symbol;
      measures.push({
        number: i + 1,
        section: "",
        key_center: "",
        analysis: "",
        voicing_hint: "",
        beats: beats,
        chords: cs,
        chords_text: cs.map(function (c) { return c.symbol; }).join(" ")
      });
    });

    /* 8마디 단위 섹션 (A, B, C …) */
    var sections = [];
    var letters = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
    var chunk = 8;
    for (var i = 0; i < measures.length; i += chunk) {
      var code = letters[Math.floor(i / chunk) % 26] + (Math.floor(i / chunk) >= 26 ? Math.floor(i / chunk) : "");
      var end = Math.min(measures.length, i + chunk);
      for (var k = i; k < end; k++) measures[k].section = code;
      sections.push({
        code: code,
        label: code,
        start: i + 1,
        end: end,
        key_center: guessKey(flatChords).name ? guessKey(flatChords).name + (guessKey(flatChords).minor ? " Minor" : " Major") : "",
        note: ""
      });
    }

    var key = guessKey(flatChords);
    var tracks = parsed.tracks.map(function (t, i) {
      return {
        id: "t" + i,
        name: String(t.name || "").replace(/[\x00-\x1f]+/g, " ").replace(/\s+/g, " ").trim() || (t.isDrum ? "Drums" : (root.RGMMIDI ? root.RGMMIDI.gmKo(t.program) : "Track " + (i + 1))),
        role: t.isDrum ? "drums" : (t.program >= 32 && t.program <= 39 ? "bass" : (t.program >= 24 && t.program <= 31 ? "guitar" : "keys")),
        family: t.family,
        channel: t.channel,
        program: t.program,
        isDrum: t.isDrum,
        instrumentName: t.instrumentName,
        instrumentKo: t.instrumentKo,
        volume: t.isDrum ? 0.8 : 0.82,
        notes: t.notes.map(function (n) {
          return { b: round3(n.b), d: Math.max(0.02, round3(n.d)), n: n.n, v: n.v || 96 };
        })
      };
    }).filter(function (t) { return t.notes.length; });

    var title = opts.title || parsed.title || "가져온 MIDI";
    var song = {
      id: "midi-" + slugify(title) + "-" + Date.now().toString(36),
      slug: "midi-" + slugify(title),
      title: title,
      composer: opts.artist || "",
      original_key: key.name ? key.name + (key.minor ? " Minor" : " Major") : "",
      tempo_bpm: Math.round(parsed.tempo || 120),
      meter: (parsed.meter || [4, 4]).join("/"),
      song_form: measures.length + "마디 · MIDI " + tracks.length + "트랙",
      difficulty: "",
      tags: "midi, 가져온 곡",
      description: "업로드한 .mid 파일을 그대로 재생하며, 마디별 코드를 자동 분석해 코드 차트로 보여줍니다. 원곡 트랙(드럼·베이스·컴핑·멜로디)이 그대로 들립니다.",
      is_seed: 0,
      from_midi: true,
      bars: bars,
      tracks: tracks,
      tempoMap: parsed.tempoMap,
      timeSigMap: parsed.timeSigMap,
      created_at: new Date().toISOString()
    };
    return { song: song, sections: sections, measures: measures };
  }

  /* ------------------------------------------------------------- 저장소 */

  function all() {
    var list = LS().read(LS_KEY, []);
    return Array.isArray(list) ? list : [];
  }

  function save(entry) {
    var list = all().filter(function (e) { return e.song.id !== entry.song.id; });
    list.push(entry);
    return LS().write(LS_KEY, list);
  }

  function remove(id) {
    LS().write(LS_KEY, all().filter(function (e) { return String(e.song.id) !== String(id); }));
  }

  function find(id) {
    return all().filter(function (e) { return String(e.song.id) === String(id); })[0] || null;
  }

  return {
    LS_KEY: LS_KEY,
    buildSong: buildSong,
    all: all,
    save: save,
    remove: remove,
    find: find,
    slugify: slugify
  };
});
