/*!
 * RGM Player — 앱 UI (v20)
 * 멀티트랙 MIDI 플레이어 · GM 리얼 음원 · 6줄 TAB · .mid 가져오기/등록
 */
(function () {
  "use strict";

  var TAB = window.RGMTAB;
  var SONGS = window.RGMSONGS;
  var MIDI = window.RGMMIDI;
  var STUDIO = window.RGM.Studio;
  var Engine = window.RGM.Engine;
  var Instr = window.RGM.Instruments;
  var SF = window.RGM.Soundfont;
  var CONFIG = window.RGM_CONFIG || { mode: "static", apiBase: "api/" };

  var LS_SONGS = "rgm.songs.v1";
  var LS_PREFS = "rgm.prefs.v1";
  var LS_RECENT = "rgm_recent_songs_v1";
  var RECENT_MAX = 3;
  var VERSION = 20;

  var ROLES = [
    ["lead", "Lead Guitar"],
    ["rhythm", "Rhythm Guitar"],
    ["melody", "Melody"],
    ["bass", "Bass"],
    ["drums", "Drums"],
    ["keys", "Keys / Other"],
    ["other", "기타 반주"]
  ];

  var state = {
    songs: [],
    recents: [],
    song: null,
    player: null,
    grid: null,
    barEls: [],
    currentBar: -1,
    pendingSong: null,
    pendingParsed: null,
    transpose: 0,
    midiCache: {},
    transport: null,
    mixer: null,
    timeline: null,
    prefs: {
      master: 0.85,
      tempo: 100,
      autoscroll: true,
      volumes: {},
      lastSong: null,
      countIn: false,
      speedTrainer: false,
      stTarget: 100,
      liveTrack: "",
      tabTrack: "",
      soundfont: true,
      melodyOn: true
    },
    st: { count: 0, start: 100 },
    live: { notes: [], activeKey: "", els: [], dots: {} },
    countInTimer: null,
    lastMix: {}
  };

  function $(id) { return document.getElementById(id); }
  function esc(text) {
    return String(text === undefined || text === null ? "" : text)
      .replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;");
  }
  function fmtTime(seconds) {
    seconds = Math.max(0, Math.round(seconds));
    var m = Math.floor(seconds / 60);
    var s = seconds % 60;
    return m + ":" + (s < 10 ? "0" : "") + s;
  }
  function toast(message) {
    var el = $("toast");
    el.textContent = message;
    el.hidden = false;
    clearTimeout(toast._t);
    toast._t = setTimeout(function () { el.hidden = true; }, 2800);
  }

  /* ------------------------------------------------------------ prefs/저장 */

  function loadPrefs() {
    try {
      var raw = localStorage.getItem(LS_PREFS);
      if (raw) Object.assign(state.prefs, JSON.parse(raw));
    } catch (e) { /* noop */ }
  }
  function savePrefs() {
    try { localStorage.setItem(LS_PREFS, JSON.stringify(state.prefs)); } catch (e) { /* noop */ }
  }
  function localSongs() {
    try {
      var raw = localStorage.getItem(LS_SONGS);
      return raw ? JSON.parse(raw) : [];
    } catch (e) { return []; }
  }
  function writeLocalSongs(list) {
    var text;
    try { text = JSON.stringify(list); } catch (e) { toast("곡 데이터를 저장할 수 없습니다"); return false; }
    try {
      localStorage.setItem(LS_SONGS, text);
      return true;
    } catch (e) {
      toast("저장 공간 부족 (" + Math.round(text.length / 1024) + "KB) — 오래된 내 곡을 지운 뒤 다시 시도해 주세요");
      return false;
    }
  }

  function loadRecents() {
    try {
      var raw = localStorage.getItem(LS_RECENT);
      var list = raw ? JSON.parse(raw) : [];
      if (Array.isArray(list)) state.recents = list.filter(function (id) { return typeof id === "string"; });
    } catch (e) { state.recents = []; }
  }
  function saveRecents() {
    try { localStorage.setItem(LS_RECENT, JSON.stringify(state.recents)); } catch (e) { /* noop */ }
  }
  function songById(id) {
    return state.songs.filter(function (s) { return s.id === id; })[0] || null;
  }
  function songIndex(id) {
    for (var i = 0; i < state.songs.length; i++) if (state.songs[i].id === id) return i;
    return -1;
  }
  function normalizeRecents() {
    var seen = {};
    var ids = [];
    (state.recents || []).forEach(function (id) {
      if (seen[id] || songIndex(id) < 0) return;
      seen[id] = true;
      ids.push(id);
    });
    for (var i = 0; i < state.songs.length && ids.length < RECENT_MAX; i++) {
      var id = state.songs[i].id;
      if (!seen[id]) { seen[id] = true; ids.push(id); }
    }
    state.recents = ids.slice(0, RECENT_MAX);
  }
  function pushRecent(id) {
    var ids = state.recents.filter(function (x) { return x !== id; });
    ids.unshift(id);
    state.recents = ids.slice(0, RECENT_MAX);
    normalizeRecents();
    saveRecents();
  }
  function forgetRecent(id) {
    state.recents = state.recents.filter(function (x) { return x !== id; });
    normalizeRecents();
    saveRecents();
  }
  function recentSongs() {
    var out = [];
    state.recents.forEach(function (id) {
      var song = songById(id);
      if (song) out.push(song);
    });
    return out;
  }
  function apiUrl(path, query) {
    var base = CONFIG.apiBase || "api/";
    if (base.charAt(base.length - 1) !== "/") base += "/";
    return base + path + (query ? "?" + query : "");
  }

  /* --------------------------------------------------------------- 로딩 */

  function embeddedSongs() {
    var data = CONFIG.data || window.RGM_DATA;
    if (!data) return [];
    if (Array.isArray(data)) return data;
    if (Array.isArray(data.songs)) return data.songs;
    return [];
  }

  function midiBase() {
    return CONFIG.midiBase || "data/midi/";
  }

  /* 정적 배포본: data/midi/manifest.json → 내장 .mid 곡 목록 */
  async function loadMidiManifest() {
    if (window.RGM_MIDI_MANIFEST) return window.RGM_MIDI_MANIFEST;
    try {
      var res = await fetch(midiBase() + "manifest.json", { cache: "no-cache" });
      if (!res.ok) return [];
      var json = await res.json();
      window.RGM_MIDI_MANIFEST = json.songs || [];
      return window.RGM_MIDI_MANIFEST;
    } catch (e) {
      return [];
    }
  }

  function titleKey(t) {
    return String(t || "").toLowerCase().replace(/[^a-z0-9가-힣]/g, "");
  }

  async function loadSongs() {
    var mids = await loadMidiManifest();
    /* 원곡 MIDI 가 있는 곡은 내장 편곡 대신 원곡 MIDI 를 쓴다 (중복 방지) */
    var midiTitles = {};
    mids.forEach(function (m) { midiTitles[titleKey(m.title)] = true; });
    var base = embeddedSongs().filter(function (s) {
      return !midiTitles[titleKey(s.title)];
    }).slice();
    var midiSongs = [];
    mids.forEach(function (m) {
      midiSongs.push({
        id: "midi-" + m.slug,
        title: m.title,
        artist: m.artist || "",
        album: m.album || "",
        year: m.year || null,
        key: m.key || "",
        tempo: m.tempo || 0,
        tuning: m.tuning || "standard",
        meter: m.meter || [4, 4],
        difficulty: m.difficulty || "",
        builtin: true,
        midiFile: m.file,
        midiTrack: m.tabTrack || "",
        bars: [],
        tracks: [],
        description: m.note || "원곡 MIDI(.mid)를 그대로 재생합니다.",
        sources: [{ label: "원곡 MIDI", url: m.source || "" }].filter(function (s) { return s.url; }),
        _lazy: true
      });
    });
    base = midiSongs.concat(base);
    if (CONFIG.mode === "php") {
      try {
        var res = await fetch(apiUrl("songs.php"), { headers: { Accept: "application/json" } });
        var json = await res.json();
        if (json && json.ok && Array.isArray(json.songs) && json.songs.length) {
          /* v21: 내장(시드) 편곡은 가짜 리프라 목록에서 뺀다. 사용자가 올린 곡만 남긴다.
             (원곡 MIDI 가 있는 제목은 MIDI 판으로 대체) */
          var kept = json.songs.filter(function (s) {
            if (s.builtin === true || s.is_seed === 1 || s.is_seed === true || s.is_seed === '1') return false;
            return !midiTitles[titleKey(s.title)];
          });
          return midiSongs.concat(kept);
        }
      } catch (e) {
        console.warn("API를 읽지 못해 내장 데이터로 시작합니다.", e);
      }
      return base;
    }
    return base.concat(localSongs().map(function (s) { return stripRuntime(s); }));
  }

  function toLazy(m) {
    return {
      id: "midi-" + m.slug, title: m.title, artist: m.artist || "", key: m.key || "",
      tempo: m.tempo || 0, tuning: m.tuning || "standard", builtin: true,
      midiFile: m.file, midiTrack: m.tabTrack || "", bars: [], tracks: [], _lazy: true
    };
  }

  function stripRuntime(song) {
    var copy = Object.assign({}, song);
    copy.tracks = (song.tracks || []).map(function (t) {
      var c = Object.assign({}, t);
      delete c._idx;
      return c;
    });
    return copy;
  }

  /* .mid 내장곡을 실제로 불러와 곡 객체로 만든다 */
  async function ensureMidiSong(entry) {
    if (!entry._lazy) return entry;
    if (state.midiCache[entry.id]) return state.midiCache[entry.id];
    var url = /^https?:/.test(entry.midiFile) ? entry.midiFile : midiBase() + entry.midiFile;
    var res = await fetch(url);
    if (!res.ok) throw new Error("MIDI 파일을 받지 못했습니다 (" + res.status + ")");
    var buf = await res.arrayBuffer();
    var parsed = MIDI.decode(buf, { trim: true });
    var song = songFromParsed(parsed, {
      id: entry.id,
      title: entry.title,
      artist: entry.artist,
      key: entry.key,
      tuning: entry.tuning || "standard",
      builtin: true,
      tabTrack: entry.midiTrack,
      description: entry.description,
      autoMap: true
    });
    /* 원곡 MIDI 가 있는 곡은 생성 멜로디를 붙이지 않는다 (파일의 트랙 그대로) */
    song.midiFile = entry.midiFile;
    song._lazy = false;
    song.midiUrl = url;
    state.midiCache[entry.id] = song;
    return song;
  }

  /* --------------------------------------------------------- 곡 변환 */

  function guessRole(track, index) {
    var name = (track.name || "").toLowerCase();
    var isGtrProg = track.program >= 24 && track.program <= 31;
    if (track.isDrum || track.channel === 9) return "drums";
    if (/drum|perc|kit|킥|스네어/.test(name)) return "drums";
    if (/bass|베이스/.test(name)) return "bass";
    if (track.program >= 32 && track.program <= 39) return "bass";
    /* 이름·악기 번호를 먼저 본다 (저음역 기타를 베이스로 오인하지 않게) */
    if (/vocal|vox|voice|보컬|melody|mel|lead vocal|harmonica/.test(name)) return "melody";
    if (/gtr|guitar|기타|lead|solo|riff|rhythm/.test(name)) return isGtrProg || /gtr|guitar|기타|riff|rhythm/.test(name) ? "lead" : "rhythm";
    if (isGtrProg) return "rhythm";
    if (track.lowNote < 48 && track.highNote < 70) return "bass";
    if (track.program >= 0 && track.program <= 7) return "keys";
    if (track.program >= 40 && track.program <= 55) return "other";
    return index === 0 ? "melody" : "other";
  }

  function songFromParsed(parsed, opts) {
    opts = opts || {};
    var tracks = parsed.tracks.map(function (t, i) {
      var role = opts.autoMap ? guessRole(t, i) : "other";
      var rawName = String(t.name || "").replace(/[\x00-\x1f]+/g, " ").replace(/\s+/g, " ").trim();
      /* 파일에 이름이 없거나 따옴표·공백뿐이면 악기명으로 대신 표시 */
      if (!rawName || !/[0-9A-Za-z가-힣]/.test(rawName)) {
        rawName = (t.isDrum ? "Drums" : MIDI.gmKo(t.program)) + " " + (i + 1);
      }
      return {
        id: "t" + i + "-" + (t.channel + 1),
        name: rawName,
        role: role,
        family: t.family,
        channel: t.channel,
        program: t.program,
        isDrum: t.isDrum,
        instrumentName: t.instrumentName,
        instrumentKo: t.instrumentKo,
        volume: t.isDrum ? 0.8 : (role === "bass" ? 0.85 : 0.8),
        notes: t.notes.map(function (n) {
          return { b: round3(n.b), d: Math.max(0.02, round3(n.d)), n: n.n, v: n.v || 96 };
        }),
        noteCount: t.noteCount,
        midiTrack: t.midiTrack
      };
    }).filter(function (t) { return t.notes.length; });

    /* 역할이 겹치면(기타 여러 개) 첫 번째만 lead, 나머지는 rhythm */
    var seenGuitar = 0;
    tracks.forEach(function (t) {
      if (t.role === "lead" || t.role === "rhythm" || t.role === "guitar") {
        seenGuitar++;
        if (seenGuitar > 1 && t.role === "lead") t.role = "rhythm";
      }
    });

    var bars = parsed.bars && parsed.bars.length ? parsed.bars.slice() : [4];
    var total = parsed.totalBeats || bars.reduce(function (a, b) { return a + b; }, 0);

    var sections = [{ name: "전체", startBar: 0, endBar: bars.length }];
    if (parsed.markers && parsed.markers.length) {
      var starts = [];
      var acc = 0;
      var barsStart = [];
      bars.forEach(function (b, i) { barsStart.push(acc); acc += b; });
      parsed.markers.forEach(function (m) {
        var bi = 0;
        for (var i = 0; i < barsStart.length; i++) {
          if (m.beat >= barsStart[i] - 1e-6) bi = i;
          else break;
        }
        if (bi < bars.length) starts.push({ name: m.text || "구간", startBar: bi });
      });
      var uniq = {};
      starts = starts.filter(function (s) {
        if (uniq[s.startBar]) return false;
        uniq[s.startBar] = true;
        return true;
      }).sort(function (a, b) { return a.startBar - b.startBar; });
      if (starts.length) {
        sections = starts.map(function (s, i) {
          return { name: s.name, startBar: s.startBar, endBar: starts[i + 1] ? starts[i + 1].startBar : bars.length };
        });
      }
    }

    var chords = opts.chords || chordNames(parsed, bars) || [];

    return {
      id: opts.id || SONGS.slugify(opts.title || "midi") + "-" + Date.now().toString(36),
      title: opts.title || parsed.title || "가져온 MIDI",
      artist: opts.artist || "",
      album: "",
      year: null,
      key: opts.key || "",
      tempo: Math.round(parsed.tempo || 120),
      tuning: opts.tuning || "standard",
      tuningLabel: (TAB.TUNINGS[opts.tuning || "standard"] || TAB.TUNINGS.standard).label,
      meter: parsed.meter || [4, 4],
      bars: bars,
      chords: chords,
      sections: sections,
      difficulty: "",
      tags: opts.builtin ? ["원곡 MIDI"] : ["MIDI 가져오기"],
      description: opts.description || "업로드한 .mid 파일을 그대로 재생합니다. 모든 트랙을 보존하고, 고른 트랙을 6줄 TAB·지판에 표시합니다.",
      sources: [],
      format: "rgm-song-v2",
      fromMidi: true,
      builtin: !!opts.builtin,
      createdAt: new Date().toISOString(),
      tracks: tracks,
      tabTracks: opts.tabTrack ? [opts.tabTrack] : [],
      lengthBeats: total,
      tempoMap: parsed.tempoMap,
      timeSigMap: parsed.timeSigMap,
      midiMeta: { format: parsed.format, ppq: parsed.ppq, tracks: parsed.tracks.length, trimmed: parsed.trimmedBeats }
    };
  }

  function round3(n) { return Math.round(n * 1000) / 1000; }

  /* 마디별 코드 이름 추정 (근음+성질) — 간단 화성 분석 */
  function chordNames(parsed, bars) {
    var md = window.RGM.ChordDetect;
    if (!md) return null;
    try {
      return md.analyze(parsed, bars);
    } catch (e) {
      return null;
    }
  }

  /* --------------------------------------------------------------- 곡 선택 */

  function fillSongSelect() {
    var sel = $("song-select");
    if (!sel) return;
    var options = state.songs.map(function (song, i) {
      var label = String(i + 1).padStart(2, "0") + ". " + song.title + (song.artist ? " — " + song.artist : "");
      return '<option value="' + esc(song.id) + '">' + esc(label) + "</option>";
    });
    sel.innerHTML = options.join("");
    if (state.song) sel.value = state.song.id;
    var count = $("song-count");
    if (count) count.textContent = state.songs.length ? "전체 " + state.songs.length + "곡" : "";
  }

  function renderSongList() {
    var wrap = $("song-list");
    if (!wrap) return;
    wrap.innerHTML = "";
    fillSongSelect();
    recentSongs().forEach(function (song) {
      var i = songIndex(song.id);
      var active = state.song && state.song.id === song.id;
      var btn = document.createElement("div");
      btn.className = "song-chip" + (active ? " active" : "");
      btn.dataset.id = song.id;
      btn.setAttribute("role", "tab");
      btn.setAttribute("aria-selected", active ? "true" : "false");
      btn.tabIndex = 0;
      btn.addEventListener("keydown", function (ev) {
        if (ev.key === "Enter" || ev.key === " ") { ev.preventDefault(); selectSong(song.id); }
      });
      btn.title = song.title + (song.artist ? " — " + song.artist : "");
      btn.innerHTML =
        '<span class="num">' + String(i + 1).padStart(2, "0") + "</span>" +
        '<span class="t">' + esc(song.title) + "</span>" +
        '<span class="s">' + esc(song.artist || "") + " · " + esc(song.key || "—") + " · " + esc(song.tempo || "—") + " BPM</span>" +
        (song.builtin ? "" : '<button class="del" type="button" title="곡 삭제" data-del="' + esc(song.id) + '">×</button>');
      btn.addEventListener("click", function (ev) {
        if (ev.target.closest("[data-del]")) return;
        selectSong(song.id);
      });
      var del = btn.querySelector("[data-del]");
      if (del) {
        del.addEventListener("click", function (ev) {
          ev.stopPropagation();
          removeSong(song.id);
        });
      }
      wrap.appendChild(btn);
    });
  }

  async function selectSong(id, opts) {
    var entry = songById(id);
    if (!entry) return;
    var song = entry;
    if (entry._lazy) {
      try {
        song = await ensureMidiSong(entry);
      } catch (e) {
        toast("곡을 불러오지 못했습니다: " + e.message);
        return;
      }
      /* 목록 항목을 실제 곡으로 교체 */
      var idx = songIndex(id);
      if (idx >= 0) state.songs[idx] = song;
    }
    /* v21: 자동 생성 멜로디(가짜 리드)는 붙이지 않는다. 파일에 있는 트랙만 재생한다. */
    state.song = song;
    state.currentBar = -1;
    state.transpose = 0;
    state.prefs.lastSong = song.id;
    savePrefs();
    if (!opts || opts.remember !== false) pushRecent(song.id);

    /* 곡을 바꿀 때마다 플레이어를 새로 만든다 (이벤트 리스너가 쌓이지 않도록) */
    var p = new Engine.Player();
    state.player = p;
    window.RGM.player = p;
    p.setSong(song, { prepare: false });
    p.setSpeedLive(state.prefs.tempo / 100);
    p.setMasterVolume(state.prefs.master);
    p.countIn = !!state.prefs.countIn;
    Instr.setMaster(state.prefs.master);
    Instr.useSoundfont(state.prefs.soundfont !== false);

    applyVolumes(song);
    state.player.setMute("melody", state.prefs.melodyOn === false);
    pickTracks(song);
    renderSongList();
    renderHeader(song);
    renderMixer(song);
    renderTransport(song);
    renderTimeline(song);
    renderTab(song);
    renderLiveFret(song);
    renderSide(song);
    document.title = song.title + " — RGM Player";
    if (window.location.hash !== "#" + song.id) {
      try { history.replaceState(null, "", "#" + song.id); } catch (e) { /* file:// */ }
    }
    /* 리얼 음원은 [재생]을 누를 때 받기 시작한다 (모바일 데이터 절약) */
    if (state.transport) state.transport.setSoundfont({ state: "idle" });
    setPlayIcon(false);
  }

  function applyVolumes(song) {
    (song.tracks || []).forEach(function (track) {
      var v = state.prefs.volumes[track.id];
      if (v !== undefined) state.player.setTrackVolume(track.id, v);
    });
  }

  /* TAB·지판에 표시할 트랙 고르기 (없으면 자동) */
  function pickTracks(song) {
    var list = (song.tracks || []).filter(function (t) { return t.notes && t.notes.length; });
    if (!list.length) {
      state.prefs.tabTrack = "";
      state.prefs.liveTrack = "";
      return;
    }
    /* 곡이 지정한 TAB 트랙(.mid 내장곡 매니페스트 / 가져오기 매핑)을 우선 */
    var wanted = (song.tabTracks || [])[0];
    if (wanted && list.some(function (t) { return t.id === wanted || t.name === wanted; })) {
      var hit = list.filter(function (t) { return t.id === wanted || t.name === wanted; })[0];
      state.prefs.tabTrack = hit.id;
      state.prefs.liveTrack = hit.id;
      return;
    }
    function bestGuitar() {
      var g = list.filter(function (t) {
        return !t.isDrum && (t.role === "lead" || t.role === "guitar" || (t.program >= 24 && t.program <= 31));
      });
      g.sort(function (a, b) {
        var la = a.role === "lead" ? 1 : 0;
        var lb = b.role === "lead" ? 1 : 0;
        return lb - la || b.notes.length - a.notes.length;
      });
      return g[0] || null;
    }
    var has = function (id) { return list.some(function (t) { return t.id === id; }); };
    if (!has(state.prefs.tabTrack)) {
      var pick = bestGuitar() || list.filter(function (t) { return !t.isDrum; })[0] || list[0];
      state.prefs.tabTrack = pick.id;
    }
    if (!has(state.prefs.liveTrack)) {
      var pick2 = bestGuitar() || list.filter(function (t) { return !t.isDrum; })[0] || list[0];
      state.prefs.liveTrack = pick2.id;
    }
  }

  function tuningOf(song) {
    return song.tuning || "standard";
  }

  /* ---------------------------------------------------------------- 헤더 */

  function renderHeader(song) {
    var keyNow = song.key ? TAB.transposeKeyName(song.key, state.transpose) : "";
    $("song-title").innerHTML = esc(song.title) + (keyNow ? ' <span class="key">' + esc(keyNow) + "</span>" : "");
    $("song-sub").textContent = [song.artist, song.album, song.year].filter(Boolean).join(" · ");
    var chips = [];
    if (keyNow) chips.push('<span class="tag amber" title="원키 ' + esc(song.key) + '"><b>' + esc(keyNow) + "</b></span>");
    if (song.tempo) chips.push('<span class="tag"><b>' + esc(song.tempo) + "</b> BPM</span>");
    chips.push('<span class="tag">' + esc(song.tuningLabel || song.tuning || "Standard") + "</span>");
    if (song.meter) chips.push('<span class="tag">' + esc(song.meter.join("/")) + "</span>");
    chips.push('<span class="tag">' + ((song.tracks || []).filter(function (t) { return t.notes && t.notes.length; }).length) + " 트랙</span>");
    if (song.builtin === false) {
      chips.push('<span class="tag">내 곡</span>');
      chips.push('<button class="tag del-song" type="button" data-del-song="' + esc(song.id) + '" title="내가 추가한 곡 삭제">삭제 ×</button>');
    }
    $("song-meta").innerHTML = chips.join("");
    var delSong = $("song-meta").querySelector("[data-del-song]");
    if (delSong) delSong.addEventListener("click", function () { removeSong(song.id); });
    $("tab-tuning").textContent = (TAB.TUNINGS[tuningOf(song)] || TAB.TUNINGS.standard).label;
  }

  /* ------------------------------------------------------------- 트랜스포트 */

  function renderTransport(song) {
    var host = $("transport");
    var hasMelody = (song.tracks || []).some(function (t) { return t.id === "melody"; });
    state.transport = STUDIO.transport(host, state.player, {
      speed: state.prefs.tempo / 100,
      transpose: state.transpose,
      melody: hasMelody ? {
        value: state.prefs.melodyOn !== false,
        onChange: function (on) {
          state.prefs.melodyOn = on;
          savePrefs();
          state.player.setMute("melody", !on);
          var melBtn = document.querySelector('[data-mute="melody"]');
          if (melBtn) {
            melBtn.classList.toggle("on-m", !on);
            var strip = melBtn.closest(".strip");
            if (strip) strip.classList.toggle("muted", !on);
          }
          toast(on ? "멜로디 켜짐" : "멜로디 꺼짐 — 반주만 재생");
        }
      } : null,
      speedTrainer: function (check, target, read) {
        check.checked = !!state.prefs.speedTrainer;
        target.value = String(stTarget());
        check.addEventListener("change", function () {
          state.prefs.speedTrainer = check.checked;
          savePrefs();
          if (check.checked) {
            if (tempoPct() >= stTarget()) {
              state.prefs.stTarget = Math.min(150, tempoPct() + 10);
              target.value = String(state.prefs.stTarget);
              savePrefs();
            }
            stReset();
            toast("Speed Trainer · 루프마다 +5% (목표 " + stTarget() + "%)");
          }
          stUpdateRead();
        });
        target.addEventListener("change", function () {
          var v = Math.max(30, Math.min(150, Math.round(Number(target.value) || 100)));
          target.value = String(v);
          state.prefs.stTarget = v;
          savePrefs();
          stUpdateRead();
        });
        stUpdateRead();
      },
      onSpeed: function (pct) {
        state.prefs.tempo = pct;
        savePrefs();
      },
      transposeLabel: function (v) {
        return transposeLabel(state.song, v);
      },
      onTranspose: function (v) {
        state.transpose = v;
        if (state.song) {
          renderHeader(state.song);
          renderTab(state.song);
          renderLiveFret(state.song);
          renderSide(state.song);
        }
      },
      onMaster: function (v) {
        state.prefs.master = v;
        savePrefs();
      }
    });
    state.player.on("loopwrap", stOnLoop);
    state.player.on("countin", showCountIn);
    state.player.on("state", function (s) {
      setPlayIcon(s === "playing");
      if (s === "ended" || s === "stopped") {
        var badge = $("count-in-badge");
        if (badge) badge.hidden = true;
        updateLiveFret(state.player.currentBeat());
      }
    });
    state.player.on("soundfont", function (s) {
      if (state.transport) state.transport.setSoundfont(s);
    });
    if (state.transport) {
      state.transport.setSoundfont({ state: "loading" });
      state.transport.setHint("Space 재생 · Home 처음으로 · ←/→ 마디 이동");
    }
  }

  function transposeLabel(song, value) {
    var s = Number(value) || 0;
    if (!s) return "원키 (0)";
    var text = (s > 0 ? "+" : "") + s + " 반음";
    if (song && song.tuning === "Eb" && s === 1) text += " · 스탠다드 튜닝 맞춤";
    else if (song && (song.tuning === "standard" || !song.tuning) && s === -1) text += " · Eb 튜닝 맞춤";
    if (song && song.key) text += " (원키 " + song.key + ")";
    return text;
  }

  function setPlayIcon(playing) {
    var play = $("ico-play");
    var pause = $("ico-pause");
    if (!play || !pause) return;
    if (playing) { play.setAttribute("hidden", ""); pause.removeAttribute("hidden"); }
    else { pause.setAttribute("hidden", ""); play.removeAttribute("hidden"); }
  }

  function showCountIn(payload) {
    var badge = $("count-in-badge");
    if (!badge) return;
    var beats = (payload && payload.beats) || 4;
    var step = ((payload && payload.seconds ? payload.seconds * 1000 : 2000) / beats);
    var left = beats;
    badge.hidden = false;
    badge.textContent = String(left);
    clearInterval(state.countInTimer);
    state.countInTimer = setInterval(function () {
      left--;
      if (left <= 0) {
        clearInterval(state.countInTimer);
        state.countInTimer = null;
        badge.hidden = true;
      } else {
        badge.textContent = String(left);
      }
    }, step);
  }

  /* --------------------------------------------------- Speed Trainer */

  function tempoPct() { return Math.max(30, Math.min(150, Number(state.prefs.tempo) || 100)); }
  function stTarget() { return Math.max(30, Math.min(150, Math.round(Number(state.prefs.stTarget) || 100))); }

  function stUpdateRead() {
    var el = $("st-read");
    if (!el) return;
    if (!state.prefs.speedTrainer) {
      el.textContent = "꺼짐 · 시작 " + tempoPct() + "%";
      el.classList.remove("on");
      return;
    }
    el.classList.add("on");
    var cur = tempoPct();
    var next = Math.min(stTarget(), cur + 5);
    el.textContent = "루프 " + state.st.count + "회 · " + cur + "%" + (cur < stTarget() ? " → 다음 " + next + "%" : " · 목표 도달");
  }

  function stReset() {
    state.st.count = 0;
    state.st.start = tempoPct();
    stUpdateRead();
  }

  function stOnLoop() {
    if (!state.prefs.speedTrainer) return;
    var cur = tempoPct();
    state.st.count++;
    if (cur < stTarget()) {
      var next = Math.min(stTarget(), cur + 5);
      state.prefs.tempo = next;
      savePrefs();
      if (state.transport) state.transport.setTempoPct(next);
      state.player.setSpeedLive(next / 100);
    }
    stUpdateRead();
  }

  /* ---------------------------------------------------------------- 믹서 */

  function renderMixer(song) {
    var host = $("mixer");
    if (state.mixer && state.mixer.destroy) state.mixer.destroy();
    state.mixer = STUDIO.mixer(host, state.player, {
      tabTracks: function () { return [state.prefs.tabTrack].filter(Boolean); },
      onTab: function (id) {
        state.prefs.tabTrack = id;
        state.prefs.liveTrack = id;
        savePrefs();
        renderTab(state.song);
        renderLiveFret(state.song);
        fillTrackSelects(state.song);
        if (state.mixer) state.mixer.markTab([id]);
        toast("TAB·지판: " + (trackName(id) || id));
      },
      onMix: function () {
        var vols = {};
        Object.keys(state.player.volumes).forEach(function (k) {
          vols[k] = state.player.volumes[k];
        });
        state.prefs.volumes = Object.assign(state.prefs.volumes, vols);
        savePrefs();
      }
    });
    var count = $("mix-count");
    if (count) {
      var n = (song.tracks || []).filter(function (t) { return t.notes && t.notes.length; }).length;
      count.textContent = n + "개 트랙 · M 음소거 / S 솔로 / TAB 표시";
    }
    if (state.mixer) state.mixer.markTab([state.prefs.tabTrack]);
    Instr.useSoundfont(state.prefs.soundfont !== false);
  }

  function trackName(id) {
    var song = state.song;
    if (!song) return "";
    var t = (song.tracks || []).filter(function (x) { return x.id === id; })[0];
    return t ? t.name : "";
  }

  function fillTrackSelects(song) {
    var list = (song.tracks || []).filter(function (t) { return t.notes && t.notes.length; });
    var html = list.map(function (t) {
      var label = t.name + (t.isDrum ? " (드럼)" : " · " + (t.instrumentKo || MIDI.gmKo(t.program)));
      return "<option value=\"" + esc(t.id) + "\">" + esc(label) + "</option>";
    }).join("");
    ["tab-track", "live-track"].forEach(function (id) {
      var sel = $(id);
      if (!sel) return;
      sel.innerHTML = html;
      sel.value = id === "tab-track" ? state.prefs.tabTrack : state.prefs.liveTrack;
    });
  }

  /* -------------------------------------------------------------- 타임라인 */

  function renderTimeline(song) {
    if (state.timeline && state.timeline.destroy) state.timeline.destroy();
    state.timeline = STUDIO.timeline($("timeline"), state.player, {
      onSeek: function () {
        updateLiveFret(state.player.currentBeat());
      }
    });
  }

  /* ----------------------------------------------------------------- TAB */

  function renderTab(song) {
    var container = $("tab");
    fillTrackSelects(song);
    var id = state.prefs.tabTrack;
    var track = (song.tracks || []).filter(function (t) { return t.id === id; })[0];
    if (!track || !track.notes || !track.notes.length) {
      container.innerHTML = '<div class="tab-empty">표시할 트랙을 고르세요.<br>아래 믹서에서 <b>TAB</b> 버튼을 누르면 그 트랙이 악보에 나옵니다.</div>';
      return;
    }
    var grid;
    try {
      grid = TAB.buildTabGrid(song, [id], { transpose: state.transpose });
    } catch (e) {
      console.error(e);
      container.innerHTML = '<div class="tab-empty">TAB을 만들지 못했습니다: ' + esc(e.message) + "</div>";
      return;
    }
    state.grid = grid;
    state.barEls = [];
    var hasNotes = grid.bars.some(function (bar) {
      return bar.rows.some(function (row) { return row.some(Boolean); });
    });
    if (!hasNotes) {
      container.innerHTML = '<div class="tab-empty">이 트랙에는 표시할 음이 없습니다.<br>다른 트랙을 골라 보세요.</div>';
      return;
    }
    var wrap = document.createElement("div");
    wrap.className = "tab-bars";
    grid.bars.forEach(function (bar) {
      var el = document.createElement("div");
      el.className = "tab-bar";
      el.dataset.bar = bar.index;
      el.style.setProperty("--cols", bar.cols);
      var chords = bar.chords.map(function (c) {
        return '<span style="left:' + ((c.col / bar.cols) * 100).toFixed(2) + '%">' + esc(c.name) + "</span>";
      }).join("");
      var rows = bar.rows.map(function (row) {
        var cells = row.map(function (cell, i) {
          if (!cell) return "";
          return '<span class="cell ' + esc(cell.role) + '" style="grid-column:' + (i + 1) + '">' + esc(cell.text) + "</span>";
        }).join("");
        return '<div class="tab-row">' + cells + "</div>";
      }).join("");
      el.innerHTML =
        '<div class="tab-chords">' + chords + "</div>" +
        '<div class="tab-body">' +
        '<div class="tab-gutter"><span>e</span><span>B</span><span>G</span><span>D</span><span>A</span><span>E</span></div>' +
        '<div class="tab-grid">' + rows + '<i class="playhead"></i></div>' +
        "</div>" +
        '<div class="tab-num">' + (bar.index + 1) + "</div>";
      el.addEventListener("click", function () {
        state.player.seek(bar.startBeat);
        syncPlayhead(true);
      });
      wrap.appendChild(el);
      state.barEls[bar.index] = el;
    });
    container.innerHTML = "";
    container.appendChild(wrap);
    state.currentBar = -1;
    $("tab-tuning").textContent = (TAB.TUNINGS[tuningOf(song)] || TAB.TUNINGS.standard).label;
  }

  /* ---------------------------------------------------- 실시간 지판 */

  function liveTrack(song) {
    var id = state.prefs.liveTrack;
    var list = (song && song.tracks) || [];
    var track = list.filter(function (t) { return t.id === id; })[0];
    if (!track || !track.notes || !track.notes.length) {
      track = list.filter(function (t) { return t.notes && t.notes.length && !t.isDrum; })[0] || null;
    }
    return track;
  }

  function renderLiveFret(song) {
    var host = $("live-fret");
    if (!host || !song) return;
    var tuning = tuningOf(song);
    var track = liveTrack(song);
    state.live.notes = track ? TAB.livePositions(track, tuning, state.transpose) : [];
    state.live.activeKey = "";
    state.live.els = [];
    state.live.dots = {};
    var FRETS = 22;
    var W = 1000, H = 178, left = 48, right = W - 16, top = 26, bottom = H - 30;
    var gap = (right - left) / FRETS;
    var rowGap = (bottom - top) / 5;
    var svg = ['<svg viewBox="0 0 ' + W + " " + H + '" class="live-svg" role="img" aria-label="실시간 지판">'];
    svg.push('<rect x="' + (left - 6) + '" y="' + (top - 10) + '" width="' + (right - left + 12) + '" height="' + (bottom - top + 20) + '" rx="7" fill="#0d0f12"/>');
    for (var f = 0; f <= FRETS; f++) {
      var x = left + f * gap;
      svg.push('<line x1="' + x + '" y1="' + (top - 10) + '" x2="' + x + '" y2="' + (bottom + 10) + '" stroke="' + (f === 0 ? "#d8d2c8" : "#23262c") + '" stroke-width="' + (f === 0 ? 4 : 1) + '"/>');
      if (f > 0 && [3, 5, 7, 9, 12, 15, 17, 19, 21].indexOf(f) !== -1) {
        svg.push('<text x="' + (x - gap / 2) + '" y="' + (bottom + 24) + '" text-anchor="middle" class="lf-fretnum">' + f + "</text>");
        svg.push('<circle cx="' + (x - gap / 2) + '" cy="' + (top + (bottom - top) / 2) + '" r="2" fill="#22262c"/>');
      }
    }
    var labels = TAB.STRING_LABELS;
    for (var s = 0; s < 6; s++) {
      var y = bottom - s * rowGap;
      svg.push('<line x1="' + left + '" y1="' + y + '" x2="' + right + '" y2="' + y + '" stroke="#2c3038" stroke-width="' + (s <= 1 ? 2 : 1.2) + '"/>');
      svg.push('<text x="' + (left - 20) + '" y="' + (y + 4) + '" text-anchor="middle" class="lf-stringname">' + labels[s] + "</text>");
    }
    for (var si = 0; si < 6; si++) {
      for (var fr = 0; fr <= FRETS; fr++) {
        var cx = fr === 0 ? left - 12 : left + (fr - 0.5) * gap;
        var cy = bottom - si * rowGap;
        svg.push('<circle cx="' + cx + '" cy="' + cy + '" r="7" class="lf-dot" data-s="' + si + '" data-f="' + fr + '"/>');
      }
    }
    svg.push("</svg>");
    host.innerHTML = svg.join("");
    host.querySelectorAll(".lf-dot").forEach(function (dot) {
      state.live.dots[dot.dataset.s + ":" + dot.dataset.f] = dot;
    });
    var ln = $("live-note");
    if (ln) ln.textContent = (TAB.TUNINGS[tuning] || TAB.TUNINGS.standard).label.split(" (")[0] + " · " + (track ? track.name : "표시할 음 없음");
  }

  function updateLiveFret(beat) {
    if (!state.live || !state.live.dots) return;
    var active = TAB.activeNotesAt(state.live.notes, beat);
    var key = active.map(function (n) { return n.s + ":" + n.f; }).join(",");
    if (key === state.live.activeKey) return;
    state.live.activeKey = key;
    state.live.els.forEach(function (el) { el.classList.remove("on", "multi"); });
    state.live.els = [];
    active.forEach(function (n) {
      var dot = state.live.dots[n.s + ":" + n.f];
      if (!dot) return;
      dot.classList.add("on");
      if (active.length > 1) dot.classList.add("multi");
      state.live.els.push(dot);
    });
    var ln = $("live-note");
    if (ln) {
      if (active.length) {
        var seen = {};
        var uniq = [];
        active.forEach(function (n) {
          var k = n.s + ":" + n.f;
          if (seen[k]) return;
          seen[k] = true;
          uniq.push(n);
        });
        ln.textContent = uniq.slice(0, 4).map(function (n) {
          return prettyNote(TAB.midiToName(n.n)) + " · " + (6 - n.s) + "줄 " + n.f + "프렛";
        }).join("  ") + (uniq.length > 4 ? "  외 " + (uniq.length - 4) : "");
      } else if (state.song) {
        var t = liveTrack(state.song);
        ln.textContent = ((TAB.TUNINGS[tuningOf(state.song)] || TAB.TUNINGS.standard).label.split(" (")[0]) + " · " + (t ? t.name : "—");
      }
    }
    if (state.live.els.length) scrollLiveIntoView(state.live.els[0]);
  }

  function prettyNote(name) {
    return String(name).replace(/C#/g, "Db").replace(/D#/g, "Eb").replace(/F#/g, "Gb").replace(/G#/g, "Ab").replace(/A#/g, "Bb");
  }

  function scrollLiveIntoView(dot) {
    var cont = $("live-scroll");
    if (!cont || cont.scrollWidth <= cont.clientWidth + 4) return;
    var cr = cont.getBoundingClientRect();
    var dr = dot.getBoundingClientRect();
    if (dr.left < cr.left + 30 || dr.right > cr.right - 30) {
      cont.scrollBy({ left: dr.left - cr.left - cr.width / 2, behavior: "smooth" });
    }
  }

  /* ------------------------------------------------------------ 재생 동기 */

  function syncPlayhead(force) {
    if (!state.song || !state.player) return;
    var beat = state.player.currentBeat();
    var bars = state.song.bars || [4];
    var barIndex = TAB.locateBar(bars, Math.min(beat, TAB.totalBeats(bars) - 0.0001));
    if (barIndex !== state.currentBar) {
      if (state.barEls[state.currentBar]) state.barEls[state.currentBar].classList.remove("current");
      state.currentBar = barIndex;
      var barEl = state.barEls[barIndex];
      if (barEl) {
        barEl.classList.add("current");
        if (state.prefs.autoscroll) scrollBarIntoView(barEl);
      }
    }
    var start = TAB.barStarts(bars)[barIndex] || 0;
    var cols = (bars[barIndex] || 4) * 4;
    var col = Math.max(0, Math.min(cols, (beat - start) * 4));
    var playhead = state.barEls[barIndex] && state.barEls[barIndex].querySelector(".playhead");
    if (playhead) playhead.style.left = (col / cols) * 100 + "%";
    updateLiveFret(beat);
    if (force) { /* noop */ }
  }

  function scrollBarIntoView(barEl) {
    var cont = $("tab");
    if (!cont) return;
    var cr = cont.getBoundingClientRect();
    var br = barEl.getBoundingClientRect();
    if (br.top < cr.top + 4) {
      cont.scrollBy({ top: br.top - cr.top - 10, behavior: "auto" });
    } else if (br.bottom > cr.bottom - 4) {
      cont.scrollBy({ top: br.bottom - cr.bottom + 10, behavior: "auto" });
    }
  }

  /* --------------------------------------------------------------- 미디 내보내기 */

  function exportMidi() {
    var song = state.song;
    if (!song) return;
    try {
      var bytes = MIDI.encode(song, { transpose: state.transpose });
      var blob = new Blob([bytes], { type: "audio/midi" });
      var url = URL.createObjectURL(blob);
      var a = document.createElement("a");
      a.href = url;
      a.download = (SONGS.slugify(song.title) || "song") + ".mid";
      document.body.appendChild(a);
      a.click();
      setTimeout(function () {
        URL.revokeObjectURL(url);
        a.remove();
      }, 800);
      toast("MIDI 파일을 내보냈습니다 · " + a.download + (state.transpose ? " (" + (state.transpose > 0 ? "+" : "") + state.transpose + "반음)" : ""));
    } catch (e) {
      console.error(e);
      toast("MIDI 내보내기에 실패했습니다: " + e.message);
    }
  }

  /* --------------------------------------------------------------- 곡 추가 */

  function openModal(id) { $(id).hidden = false; }
  function closeModal(id) { $(id).hidden = true; }

  function switchPane(paneId) {
    document.querySelectorAll(".mtab").forEach(function (b) {
      b.classList.toggle("active", b.dataset.pane === paneId);
    });
    ["pane-midi", "pane-manual"].forEach(function (id) {
      $(id).hidden = id !== paneId;
    });
  }

  async function persistSong(song) {
    var plain = stripRuntime(song);
    if (CONFIG.mode === "php") {
      var res = await fetch(apiUrl("songs.php"), {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ song: plain })
      });
      var json = await res.json().catch(function () { return {}; });
      if (!res.ok || !json.ok) throw new Error(json.error || "서버에 저장하지 못했습니다 (" + res.status + ")");
      state.songs.push(stripRuntime(json.song || song));
    } else {
      var list = localSongs();
      list.push(plain);
      if (!writeLocalSongs(list)) return;
      state.songs.push(plain);
    }
    state.midiCache[song.id] = song;
    renderSongList();
    selectSong(song.id);
    toast("‘" + song.title + "’ 곡을 추가했습니다");
  }

  async function removeSong(id) {
    var song = state.songs.filter(function (s) { return s.id === id; })[0];
    if (!song) return;
    if (song.builtin) return;
    if (!window.confirm("‘" + song.title + "’ 곡을 삭제할까요? (내가 추가한 곡만 삭제됩니다)")) return;
    try {
      if (CONFIG.mode === "php") {
        var res = await fetch(apiUrl("songs.php", "id=" + encodeURIComponent(id)), { method: "DELETE" });
        var json = await res.json().catch(function () { return {}; });
        if (!res.ok || !json.ok) throw new Error(json.error || "삭제하지 못했습니다");
      } else {
        writeLocalSongs(localSongs().filter(function (s) { return s.id !== id; }));
      }
      state.songs = state.songs.filter(function (s) { return s.id !== id; });
      forgetRecent(id);
      toast("곡을 삭제했습니다");
      if (state.songs.length) selectSong(state.songs[0].id);
      else renderSongList();
    } catch (e) {
      toast("삭제 실패: " + e.message);
    }
  }

  function readFileAsArrayBuffer(file) {
    return new Promise(function (resolve, reject) {
      var reader = new FileReader();
      reader.onload = function () { resolve(reader.result); };
      reader.onerror = function () { reject(reader.error); };
      reader.readAsArrayBuffer(file);
    });
  }

  /* .mid 가져오기 — 트랙 미리보기 & 매핑 */
  async function handleMidiFile(file) {
    if (!file) return;
    var preview = $("midi-preview");
    var map = $("midi-map");
    try {
      var buffer = await readFileAsArrayBuffer(file);
      var parsed = MIDI.decode(buffer, { trim: true });
      state.pendingParsed = parsed;
      var song = songFromParsed(parsed, {
        title: file.name.replace(/\.(mid|midi)$/i, ""),
        tuning: "standard",
        autoMap: true
      });
      state.pendingSong = song;
      var used = song.tracks.length;
      preview.hidden = false;
      preview.innerHTML =
        "<b>" + esc(song.title) + "</b><br>" +
        "포맷 " + parsed.format + " · 템포 " + song.tempo + " BPM" +
        (parsed.tempoMap.length > 1 ? " (템포 변화 " + parsed.tempoMap.length + "곳)" : "") +
        " · " + song.meter.join("/") +
        (parsed.timeSigMap.length > 1 ? " (박자 변화 " + parsed.timeSigMap.length + "곳)" : "") +
        " · " + song.bars.length + "마디 · " + fmtTime(parsed.lengthSeconds) + "<br>" +
        "<span class='hint'>트랙 " + parsed.tracks.length + "개 중 " + used + "개에 연주가 있습니다 · 앞부분 무음 " + Math.round(parsed.trimmedBeats || 0) + "박 트림</span>";
      renderMapping(song);
      $("save-midi").disabled = false;
    } catch (e) {
      console.error(e);
      state.pendingSong = null;
      state.pendingParsed = null;
      $("save-midi").disabled = true;
      preview.hidden = false;
      preview.innerHTML = "❌ " + esc(e.message || "MIDI 파일을 읽지 못했습니다");
      map.hidden = true;
    }
  }

  function renderMapping(song) {
    var map = $("midi-map");
    map.hidden = false;
    var md = MIDI;
    var rows = song.tracks.map(function (t, i) {
      var prog = t.isDrum ? "" :
        '<select data-map-prog="' + i + '" class="map-prog">' + progOptions(t.program) + "</select>";
      var roles = ROLES.map(function (r) {
        return '<option value="' + r[0] + '"' + (r[0] === t.role ? " selected" : "") + ">" + r[1] + "</option>";
      }).join("");
      return "<tr>" +
        '<td><input type="checkbox" data-map-on="' + i + '" checked></td>' +
        "<td class='mname' title='" + esc(t.name) + "'>" + esc(t.name) + "</td>" +
        "<td>" + esc(t.isDrum ? "드럼" : md.gmKo(t.program)) + "</td>" +
        "<td>" + (t.notes.length) + "음<br><span class='hint'>" + midiToName(t.notes[0].n) + "~" + midiToName(maxNote(t)) + "</span></td>" +
        "<td><select data-map-role='" + i + "'>" + roles + "</select></td>" +
        "<td>" + prog + "</td>" +
        "<td><input type='radio' name='maptab' data-map-tab='" + i + "'" + (t.id === song.tracks[0].id ? " checked" : "") + "></td>" +
        "</tr>";
    }).join("");
    map.innerHTML =
      "<div class='map-head'><b>트랙 매핑</b><span class='hint'>체크 해제하면 그 트랙은 제외됩니다 · TAB/지판에 표시할 트랙을 하나 고르세요</span></div>" +
      "<div class='map-scroll'><table class='map-table'><thead><tr>" +
      "<th>포함</th><th>트랙 이름</th><th>악기</th><th>노트</th><th>역할</th><th>음색</th><th>TAB</th>" +
      "</tr></thead><tbody>" + rows + "</tbody></table></div>";
    map.querySelectorAll("[data-map-tab]").forEach(function (r) {
      r.addEventListener("change", function () {
        var t = song.tracks[Number(r.dataset.mapTab)];
        if (t) song.tabTracks = [t.id];
      });
    });
    map.querySelectorAll("[data-map-role]").forEach(function (sel) {
      sel.addEventListener("change", function () {
        var t = song.tracks[Number(sel.dataset.mapRole)];
        if (t) t.role = sel.value;
      });
    });
    map.querySelectorAll("[data-map-prog]").forEach(function (sel) {
      sel.addEventListener("change", function () {
        var t = song.tracks[Number(sel.dataset.mapProg)];
        if (!t) return;
        t.program = Number(sel.value);
        t.family = md.familyOf(t.program, false);
        t.instrumentName = md.gmName(t.program);
        t.instrumentKo = md.gmKo(t.program);
      });
    });
    map.querySelectorAll("[data-map-on]").forEach(function (box) {
      box.addEventListener("change", function () {
        var t = song.tracks[Number(box.dataset.mapOn)];
        if (t) t._off = !box.checked;
      });
    });
    /* 기본 TAB 트랙: 기타 트랙 중 음이 가장 많은 것 */
    var best = null;
    song.tracks.forEach(function (t) {
      if (t.isDrum) return;
      if (!best || t.notes.length > best.notes.length) best = t;
    });
    if (best) song.tabTracks = [best.id];
  }

  function maxNote(t) {
    var m = 0;
    t.notes.forEach(function (n) { if (n.n > m) m = n.n; });
    return m;
  }

  function midiToName(n) { return TAB.midiToName(n); }

  function progOptions(selected) {
    var out = [];
    var groups = [[0, "피아노"], [24, "기타"], [32, "베이스"], [40, "스트링"], [56, "브라스"], [64, "색소폰·목관"], [16, "오르간"], [48, "앙상블"], [80, "신스"]];
    [30, 29, 27, 25, 24, 33, 34, 32, 0, 4, 16, 48, 61, 65, 73].forEach(function (p) {
      out.push('<option value="' + p + '"' + (p === selected ? " selected" : "") + ">" + p + " · " + esc(MIDI.gmKo(p)) + "</option>");
    });
    groups.forEach(function (g) {
      out.push('<optgroup label="' + g[1] + '">');
      for (var p = g[0]; p < g[0] + 8; p++) {
        out.push('<option value="' + p + '"' + (p === selected ? " selected" : "") + ">" + p + " · " + esc(MIDI.gmKo(p)) + "</option>");
      }
      out.push("</optgroup>");
    });
    return out.join("");
  }

  function buildManualSong() {
    var title = $("f-title").value.trim();
    var chords = $("f-chords").value.trim();
    if (!title) { toast("곡 제목을 입력해 주세요"); $("f-title").focus(); return null; }
    if (!chords) { toast("코드 진행을 입력해 주세요 (예: Em | G | Am)"); $("f-chords").focus(); return null; }
    try {
      return SONGS.buildFromChords({
        title: title,
        artist: $("f-artist").value.trim(),
        key: $("f-key").value.trim(),
        tempo: Number($("f-tempo").value) || 100,
        tuning: $("f-tuning").value,
        chordText: chords,
        tabText: $("f-tab").value
      });
    } catch (e) {
      toast(e.message);
      return null;
    }
  }

  /* --------------------------------------------------------------- side */

  function renderSide(song) {
    var el = $("side-info");
    var total = TAB.totalBeats(song.bars);
    var seconds = state.player ? state.player.timeAt(total) : (total * 60) / (song.tempo || 100);
    var sections = (song.sections || []).map(function (sec) {
      return '<button type="button" data-bar="' + sec.startBar + '"><span style="color:inherit">' + esc(sec.name) +
        "</span><span>" + (sec.startBar + 1) + "–" + sec.endBar + "마디</span></button>";
    }).join("");
    var sources = (song.sources || []).map(function (s) {
      return '<a href="' + esc(s.url) + '" target="_blank" rel="noopener">' + esc(s.label) + "</a>";
    }).join("");
    var keyNow = song.key ? TAB.transposeKeyName(song.key, state.transpose) : "";
    var tempoInfo = song.tempoMap && song.tempoMap.length > 1
      ? esc(Math.round(song.tempoMap[0].bpm)) + "→" + esc(Math.round(song.tempoMap[song.tempoMap.length - 1].bpm)) + " BPM"
      : esc(song.tempo || "—");
    el.innerHTML =
      "<div><h3>곡 정보</h3>" +
      '<div class="facts">' +
      '<div class="fact"><div class="k">Key</div><div class="v">' + esc(keyNow || "—") + "</div></div>" +
      '<div class="fact"><div class="k">Tempo</div><div class="v">' + tempoInfo + "<small>" + (song.meter ? song.meter.join("/") : "4/4") + "</small></div></div>" +
      '<div class="fact"><div class="k">Tuning</div><div class="v">' + esc(song.tuning || "Standard") +
      "<small>" + esc((TAB.TUNINGS[song.tuning] || TAB.TUNINGS.standard).strings.map(TAB.midiToName).map(prettyNote).join(" ")) + "</small></div></div>" +
      '<div class="fact"><div class="k">Length</div><div class="v">' + (song.bars || []).length + "마디<small>" + fmtTime(seconds) + "</small></div></div>" +
      "</div></div>" +
      (sections ? '<div><h3>구간</h3><div class="sections">' + sections + "</div></div>" : "") +
      (song.description ? '<div><h3>설명</h3><p class="desc">' + esc(song.description) + "</p></div>" : "") +
      (sources ? '<div><h3>출처</h3><div class="srcs">' + sources + "</div></div>" : "") +
      '<p class="note">' +
      (song.midiFile
        ? "원곡 MIDI(.mid)를 그대로 재생합니다. 트랙·악기·템포·박자 변화가 파일 그대로입니다."
        : (song.builtin === false
          ? "내가 추가한 곡입니다. 정적 버전은 이 브라우저(localStorage)에, XAMPP 버전은 MySQL에 저장됩니다."
          : "수록곡의 키·BPM·코드 진행은 실제 자료를 확인해 반영했고, 기타 파트는 연습용으로 정리한 편곡입니다.")) +
      "</p>";
    el.querySelectorAll("[data-bar]").forEach(function (btn) {
      btn.addEventListener("click", function () {
        var bar = Number(btn.dataset.bar);
        state.player.seek(TAB.barStarts(song.bars)[bar] || 0);
        syncPlayhead(true);
      });
    });
  }

  /* ---------------------------------------------------------------- 바인딩 */

  function bind() {
    var songSelect = $("song-select");
    if (songSelect) {
      songSelect.addEventListener("change", function () {
        if (this.value && (!state.song || state.song.id !== this.value)) selectSong(this.value);
      });
    }
    ["tab-track", "live-track"].forEach(function (id) {
      var sel = $(id);
      if (!sel) return;
      sel.addEventListener("change", function () {
        if (id === "tab-track") {
          state.prefs.tabTrack = sel.value;
          savePrefs();
          renderTab(state.song);
          if (state.mixer) state.mixer.markTab([sel.value]);
        } else {
          state.prefs.liveTrack = sel.value;
          savePrefs();
          renderLiveFret(state.song);
          if (state.player.playing) updateLiveFret(state.player.currentBeat());
        }
      });
    });

    if ($("autoscroll")) {
      $("autoscroll").addEventListener("change", function () {
        state.prefs.autoscroll = this.checked;
        savePrefs();
      });
      $("autoscroll").checked = state.prefs.autoscroll !== false;
    }

    if ($("sf-toggle")) {
      $("sf-toggle").checked = state.prefs.soundfont !== false;
      $("sf-toggle").addEventListener("change", function () {
        state.prefs.soundfont = this.checked;
        savePrefs();
        Instr.useSoundfont(this.checked);
        if (this.checked) state.player.prepare();
        else if (state.transport) state.transport.setSoundfont({ state: "synth" });
        toast(this.checked ? "리얼 음원(GM)으로 재생합니다" : "내장 신스로 재생합니다");
      });
    }

    if ($("btn-tuner")) {
      $("btn-tuner").addEventListener("click", function () {
        if (window.JGATUNER) window.JGATUNER.open({ theme: "rock" });
        else toast("튜너를 불러오지 못했습니다");
      });
    }

    $("btn-export").addEventListener("click", exportMidi);
    $("btn-add").addEventListener("click", function () {
      openModal("modal-add");
      switchPane("pane-midi");
    });
    $("btn-info").addEventListener("click", function () { openModal("modal-info"); });
    $("link-about").addEventListener("click", function (ev) { ev.preventDefault(); openModal("modal-info"); });
    document.querySelectorAll("[data-close]").forEach(function (btn) {
      btn.addEventListener("click", function () { closeModal(btn.dataset.close); });
    });
    document.querySelectorAll(".modal").forEach(function (modal) {
      modal.addEventListener("click", function (ev) { if (ev.target === modal) modal.hidden = true; });
    });
    document.querySelectorAll(".mtab").forEach(function (btn) {
      btn.addEventListener("click", function () { switchPane(btn.dataset.pane); });
    });

    $("drop").addEventListener("click", function () { $("file-midi").click(); });
    $("drop").addEventListener("keydown", function (ev) {
      if (ev.key === "Enter" || ev.key === " ") { ev.preventDefault(); $("file-midi").click(); }
    });
    $("file-midi").addEventListener("change", function () { handleMidiFile(this.files[0]); });
    ["dragenter", "dragover"].forEach(function (ev) {
      $("drop").addEventListener(ev, function (e) {
        e.preventDefault();
        $("drop").classList.add("over");
      });
    });
    ["dragleave", "drop"].forEach(function (ev) {
      $("drop").addEventListener(ev, function (e) {
        e.preventDefault();
        $("drop").classList.remove("over");
      });
    });
    $("drop").addEventListener("drop", function (e) {
      if (e.dataTransfer && e.dataTransfer.files && e.dataTransfer.files[0]) handleMidiFile(e.dataTransfer.files[0]);
    });

    $("save-midi").addEventListener("click", async function () {
      if (!state.pendingSong) return;
      var song = state.pendingSong;
      /* 제외 표시된 트랙 제거 */
      song.tracks = song.tracks.filter(function (t) { return !t._off; });
      song.tracks.forEach(function (t) { delete t._off; });
      if (!song.tracks.length) { toast("최소 한 트랙은 포함해야 합니다"); return; }
      if (song.tabTracks && song.tabTracks.length) song.tabTracks = song.tabTracks.filter(function (id) {
        return song.tracks.some(function (t) { return t.id === id; });
      });
      $("save-midi").disabled = true;
      try {
        await persistSong(song);
        state.pendingSong = null;
        closeModal("modal-add");
      } catch (e) {
        toast(e.message);
        $("save-midi").disabled = false;
      }
    });

    $("save-manual").addEventListener("click", async function () {
      var song = buildManualSong();
      if (!song) return;
      try {
        await persistSong(song);
        closeModal("modal-add");
      } catch (e) {
        toast(e.message);
      }
    });

    document.addEventListener("keydown", function (ev) {
      var tag = (ev.target.tagName || "").toLowerCase();
      if (tag === "input" || tag === "textarea" || tag === "select") return;
      var bars = (state.song && state.song.bars) || [4];
      if (ev.code === "Space") {
        ev.preventDefault();
        if (state.player.playing) state.player.pause();
        else state.player.play();
      } else if (ev.key === "Home") {
        state.player.seek(state.player.loop.enabled ? state.player.loop.start : 0);
        syncPlayhead(true);
      } else if (ev.key === "ArrowLeft") {
        state.player.seek(state.player.currentBeat() - bars[0]);
        syncPlayhead(true);
      } else if (ev.key === "ArrowRight") {
        state.player.seek(state.player.currentBeat() + bars[0]);
        syncPlayhead(true);
      }
    });

    window.addEventListener("hashchange", function () {
      var id = location.hash.replace("#", "");
      if (id && (!state.song || state.song.id !== id)) selectSong(id);
    });
  }

  /* ---------------------------------------------------------------- info */

  function renderInfo() {
    var body = $("info-body");
    body.innerHTML =
      "<h4>v20 — 무엇이 달라졌나</h4>" +
      "<ul>" +
      "<li><b>리얼 음원</b>: 공개 GM 사운드폰트에서 기타·베이스·피아노·오르간·스트링·브라스 샘플을 받아 재생합니다(한 번 받으면 브라우저에 저장). 오프라인이거나 받기 전에는 내장 신스가 대신 울립니다.</li>" +
      "<li><b>18곡 원곡 MIDI 내장</b>: 예전에 모아 둔 실제 원곡 .mid 파일을 그대로 재생합니다. 템포·박자 변화, 드럼·베이스·기타 트랙이 파일 그대로입니다.</li>" +
      "<li><b>멀티트랙 믹서</b>: 트랙마다 악기 변경·M(음소거)·S(솔로)·볼륨·발음 LED, TAB에 표시할 트랙 선택.</li>" +
      "<li><b>프로 트랜스포트</b>: 처음으로 / 재생·일시정지(Space) / 정지, 마디·시간 표시, 배속 칩(0.5~1.25x), 키 이조 −6~+6, 메트로놈, 카운트인, A-B 구간 반복.</li>" +
      "<li><b>타임라인</b>: 곡 전체 노트 밀도와 마디 흐름을 한눈에 보고 클릭·드래그로 이동.</li>" +
      "<li><b>.mid 가져오기</b>: Format 0, 한 트랙에 여러 채널이 섞인 파일, 곡 중간 템포·박자 변화까지 지원. 트랙을 미리 보고 역할·악기를 골라 등록.</li>" +
      "</ul>" +
      "<h4>연습 방법</h4>" +
      "<ul>" +
      "<li>믹서에서 <b>TAB</b> 버튼을 누르면 그 트랙이 6줄 TAB·실시간 지판에 나옵니다. 원하는 기타 트랙을 고르세요.</li>" +
      "<li><b>M</b>으로 리드를 끄면 반주만 남습니다. 그 위에서 직접 연주하세요. <b>S</b>는 그 트랙만 듣기.</li>" +
      "<li>배속 칩으로 천천히 익힌 뒤 1.0x로. A-B 루프로 어려운 마디만 반복하세요(Speed Trainer는 루프마다 +5%).</li>" +
      "</ul>" +
      "<h4>저장 위치</h4>" +
      "<p>정적 버전(GitHub Pages·InfinityFree)은 이 브라우저 localStorage, XAMPP 버전은 MySQL에 저장됩니다. 곡은 <b>↓ .mid</b>로 내보내 다른 기기로 옮길 수 있습니다.</p>" +
      "<p class=note>내장 원곡 .mid 는 연습용 필사본이며 곡의 저작권은 원저작자에게 있습니다.</p>";
  }

  /* ----------------------------------------------------------------- 부팅 */

  async function init() {
    loadPrefs();
    state.player = new Engine.Player();
    window.RGM.state = state;
    window.RGM.player = state.player;
    window.RGM.version = VERSION;
    window.RGM.setTranspose = function (v) {
      var next = Math.max(-6, Math.min(6, Math.round(Number(v) || 0)));
      state.player.setTranspose(next);
      state.transpose = next;
      if (state.transport && state.transport.refreshTranspose) state.transport.refreshTranspose();
      if (state.song) {
        renderHeader(state.song);
        renderTab(state.song);
        renderLiveFret(state.song);
        renderSide(state.song);
      }
      return next;
    };
    window.RGM.live = {
      render: function () { renderLiveFret(state.song); },
      update: function (beat) { updateLiveFret(beat); },
      notes: function () { return state.live.notes; },
      active: function () { return state.live.activeKey; }
    };
    window.RGM.st = { onLoop: stOnLoop, read: stUpdateRead, target: stTarget, reset: stReset, state: state.st };

    state.player.setMasterVolume(state.prefs.master);
    Instr.useSoundfont(state.prefs.soundfont !== false);
    bind();
    renderInfo();

    try {
      state.songs = await loadSongs();
    } catch (e) {
      console.error(e);
      state.songs = [];
    }
    /* MIDI 내장곡의 제목/아티스트로 정렬 유지, lazy 항목은 그대로 */
    if (!state.songs.length) {
      $("song-list").innerHTML = '<div class="tab-empty">곡을 불러오지 못했습니다. 새로고침하거나 곡을 추가해 주세요.</div>';
      return;
    }
    loadRecents();
    normalizeRecents();
    saveRecents();
    var target = location.hash.replace("#", "") || state.prefs.lastSong;
    var exists = state.songs.some(function (s) { return s.id === target; });
    await selectSong(exists ? target : state.songs[0].id, { remember: false });
    stReset();

    var last = -1;
    function frame() {
      if (state.player.playing) syncPlayhead();
      requestAnimationFrame(frame);
    }
    requestAnimationFrame(frame);
  }

  if (document.readyState === "loading") document.addEventListener("DOMContentLoaded", init);
  else init();
})();
