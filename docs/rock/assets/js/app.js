/*!
 * RGM Player — 앱 UI
 * 곡 선택 · 트랙 믹서 · 재생/템포/구간반복 · 6줄 TAB · .mid 내보내기/가져오기 · 곡 추가
 */
(function () {
  "use strict";

  var TAB = window.RGMTAB;
  var SONGS = window.RGMSONGS;
  var MIDI = window.RGMMIDI;
  var AUDIO = window.RGMAUDIO;
  var MELODY = window.RGMMELODY;
  var CONFIG = window.RGM_CONFIG || { mode: "static", apiBase: "api/" };

  var LS_SONGS = "rgm.songs.v1";
  var LS_PREFS = "rgm.prefs.v1";
  var LS_RECENT = "rgm_recent_songs_v1";
  var RECENT_MAX = 3;

  var state = {
    songs: [],
    recents: [],
    song: null,
    player: null,
    grid: null,
    barEls: [],
    currentBar: -1,
    scrubbing: false,
    pendingMidi: null,
    transpose: 0,
    prefs: {
      master: 0.8,
      tempo: 100,
      showLead: true,
      showRhythm: true,
      autoscroll: true,
      volumes: {},
      lastSong: null,
      countIn: false,
      speedTrainer: false,
      stTarget: 100,
      liveTrack: "lead",
      melodyOn: true,
    },
    st: { count: 0, start: 100 },
    live: { notes: [], activeKey: "", els: [], dots: {} },
    countInTimer: null,
  };

  function $(id) {
    return document.getElementById(id);
  }

  function esc(text) {
    return String(text === undefined || text === null ? "" : text)
      .replace(/&/g, "&amp;")
      .replace(/</g, "&lt;")
      .replace(/>/g, "&gt;")
      .replace(/"/g, "&quot;");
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
    toast._t = setTimeout(function () {
      el.hidden = true;
    }, 2600);
  }

  /* ------------------------------------------------------------ prefs/저장 */

  function loadPrefs() {
    try {
      var raw = localStorage.getItem(LS_PREFS);
      if (raw) Object.assign(state.prefs, JSON.parse(raw));
    } catch (e) {
      /* noop */
    }
  }

  function savePrefs() {
    try {
      localStorage.setItem(LS_PREFS, JSON.stringify(state.prefs));
    } catch (e) {
      /* noop */
    }
  }

  function localSongs() {
    try {
      var raw = localStorage.getItem(LS_SONGS);
      return raw ? JSON.parse(raw) : [];
    } catch (e) {
      return [];
    }
  }

  function writeLocalSongs(list) {
    try {
      localStorage.setItem(LS_SONGS, JSON.stringify(list));
    } catch (e) {
      toast("저장 공간이 부족합니다. 오래된 곡을 지워 주세요.");
    }
  }

  /* ---------------------------------------------------- 최근 선택한 곡(3개) */

  function loadRecents() {
    try {
      var raw = localStorage.getItem(LS_RECENT);
      var list = raw ? JSON.parse(raw) : [];
      if (Array.isArray(list)) {
        state.recents = list.filter(function (id) {
          return typeof id === "string";
        });
      }
    } catch (e) {
      state.recents = [];
    }
  }

  function saveRecents() {
    try {
      localStorage.setItem(LS_RECENT, JSON.stringify(state.recents));
    } catch (e) {
      /* noop */
    }
  }

  function songById(id) {
    return state.songs.filter(function (s) {
      return s.id === id;
    })[0] || null;
  }

  function songIndex(id) {
    for (var i = 0; i < state.songs.length; i++) {
      if (state.songs[i].id === id) return i;
    }
    return -1;
  }

  /* 저장된 id 중 지금 목록에 없는 곡은 빼고, 3개가 안 되면 목록 앞에서 채운다 */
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
      if (!seen[id]) {
        seen[id] = true;
        ids.push(id);
      }
    }
    state.recents = ids.slice(0, RECENT_MAX);
  }

  /* 고른 곡을 최근 목록 맨 앞으로 올린다 (드롭다운·칩·새 곡 추가 모두 공통) */
  function pushRecent(id) {
    var ids = state.recents.filter(function (x) {
      return x !== id;
    });
    ids.unshift(id);
    state.recents = ids.slice(0, RECENT_MAX);
    normalizeRecents();
    saveRecents();
  }

  function forgetRecent(id) {
    state.recents = state.recents.filter(function (x) {
      return x !== id;
    });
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

  async function loadSongs() {
    var base = embeddedSongs();
    if (CONFIG.mode === "php") {
      try {
        var res = await fetch(apiUrl("songs.php"), { headers: { Accept: "application/json" } });
        var json = await res.json();
        if (json && json.ok && Array.isArray(json.songs) && json.songs.length) {
          return json.songs;
        }
      } catch (e) {
        console.warn("API를 읽지 못해 내장 데이터로 시작합니다.", e);
      }
      return base;
    }
    return base.concat(localSongs());
  }

  /* --------------------------------------------------------------- 곡 선택 */

  /* 전체 곡 드롭다운을 state.songs 로 채우고 현재 곡을 선택 상태로 맞춘다 */
  function fillSongSelect() {
    var sel = $("song-select");
    if (!sel) return;
    sel.innerHTML = state.songs.map(function (song, i) {
      var label = String(i + 1).padStart(2, "0") + ". " + esc(song.title) +
        (song.artist ? " — " + esc(song.artist) : "");
      return '<option value="' + esc(song.id) + '">' + label + "</option>";
    }).join("");
    if (state.song) sel.value = state.song.id;
    var count = $("song-count");
    if (count) count.textContent = state.songs.length ? "전체 " + state.songs.length + "곡" : "";
  }

  /* 아래 칩 줄에는 최근 선택한 곡 최대 3개만 (전체 곡은 드롭다운에서) */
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
        if (ev.key === "Enter" || ev.key === " ") {
          ev.preventDefault();
          selectSong(song.id);
        }
      });
      btn.title = song.title + (song.artist ? " — " + song.artist : "");
      btn.innerHTML =
        '<span class="num">' + String(i + 1).padStart(2, "0") + "</span>" +
        '<span class="t">' + esc(song.title) + "</span>" +
        '<span class="s">' + esc(song.artist || "") + " · " + esc(song.key || "—") + " · " + esc(song.tempo) + " BPM</span>" +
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

  function selectSong(id, opts) {
    var song = songById(id);
    if (!song) return;
    if (MELODY) MELODY.attach(song);      /* 내장곡·코드 차트 곡에 리드 멜로디 생성 */
    state.song = song;
    state.currentBar = -1;
    /* 곡을 바꾸면 항상 원키(0)로 시작 */
    state.transpose = 0;
    state.prefs.lastSong = id;
    savePrefs();
    /* 앱을 열 때의 자동 선택은 최근 목록을 바꾸지 않는다 (직접 고를 때만 올린다) */
    if (!opts || opts.remember !== false) pushRecent(id);
    state.player.setSong(song);
    state.player.setTempo(state.prefs.tempo / 100);
    state.player.setMasterVolume(state.prefs.master);
    state.player.countIn = !!state.prefs.countIn;
    applyVolumes(song);
    renderSongList();
    renderHeader(song);
    renderTracks(song);
    renderTab(song);
    renderLiveFret(song);
    renderSide(song);
    resetTransportUi(song);
    stReset();
    document.title = song.title + " — RGM Player";
    if (window.location.hash !== "#" + song.id) {
      try {
        history.replaceState(null, "", "#" + song.id);
      } catch (e) {
        /* file:// 에서는 무시 */
      }
    }
  }

  function applyVolumes(song) {
    (song.tracks || []).forEach(function (track) {
      var v = state.prefs.volumes[track.id];
      state.player.setTrackVolume(track.id, v === undefined ? (track.volume === undefined ? 0.85 : track.volume) : v);
    });
    /* 멜로디 콤보상자 상태를 믹서에 반영 */
    state.player.setMute("melody", !state.prefs.melodyOn);
  }

  function renderHeader(song) {
    var keyNow = TAB.transposeKeyName(song.key || "", state.transpose);
    $("song-title").innerHTML = esc(song.title) + ' <span class="key">' + esc(keyNow) + "</span>";
    $("song-sub").textContent = [song.artist, song.album, song.year].filter(Boolean).join(" · ");
    var chips = [];
    chips.push('<span class="tag amber" title="원키 ' + esc(song.key || "—") + '"><b>' + esc(keyNow || "—") + "</b></span>");
    chips.push('<span class="tag"><b>' + esc(song.tempo) + "</b> BPM</span>");
    chips.push('<span class="tag">' + esc(song.tuningLabel || song.tuning || "Standard") + "</span>");
    if (song.difficulty) chips.push('<span class="tag">' + esc(song.difficulty) + "</span>");
    if (song.builtin === false) {
      chips.push('<span class="tag">내 곡</span>');
      chips.push(
        '<button class="tag del-song" type="button" data-del-song="' + esc(song.id) +
        '" title="내가 추가한 곡 삭제">삭제 ×</button>'
      );
    }
    $("song-meta").innerHTML = chips.join("");
    var delSong = $("song-meta").querySelector("[data-del-song]");
    if (delSong) {
      delSong.addEventListener("click", function () {
        removeSong(song.id);
      });
    }
    $("tab-tuning").textContent = (song.tuningLabel || song.tuning || "Standard");
    renderTranspose(song);
  }

  /* ------------------------------------------------ 키 이조 컨트롤 (-6~+6) */

  function transposeLabel(song) {
    var s = state.transpose;
    if (!s) return "원키 (0)";
    var text = (s > 0 ? "+" : "") + s + " 반음";
    if (song && song.tuning === "Eb" && s === 1) text += " (스탠다드 튜닝 맞춤)";
    else if (song && (song.tuning === "standard" || !song.tuning) && s === -1) text += " (Eb 튜닝 맞춤)";
    return text;
  }

  function renderTranspose(song) {
    var host = $("transpose-row");
    if (!host) return;
    var s = state.transpose;
    var keyNow = TAB.transposeKeyName(song.key || "", s) || song.key || "—";
    var hint = s === 0
      ? "반음 단위로 키·코드·TAB·MIDI를 함께 옮깁니다"
      : "이조 " + (s > 0 ? "+" : "") + s + "반음 · 코드·TAB·재생·내보내기에 반영";
    host.innerHTML =
      '<div class="transpose" role="group" aria-label="키 이조 (반음 단위)">' +
      '<span class="tp-label">키 조절</span>' +
      '<button class="tp-step" type="button" data-tp="down" aria-label="반음 내리기" title="반음 내리기"' + (s <= -6 ? " disabled" : "") + '>−</button>' +
      '<div class="tp-read">' +
      '<b class="tp-key" data-tp-key>' + esc(keyNow) + '</b>' +
      '<span class="tp-off">' + esc(transposeLabel(song)) + "</span>" +
      "</div>" +
      '<button class="tp-step" type="button" data-tp="up" aria-label="반음 올리기" title="반음 올리기"' + (s >= 6 ? " disabled" : "") + '>+</button>' +
      '<button class="tp-reset" type="button" data-tp="reset" title="원키로 되돌리기"' + (s === 0 ? " disabled" : "") + '>원키</button>' +
      '<span class="tp-hint">' + esc(hint) + (s && song.key ? " · 원키 " + esc(song.key) : "") + "</span>" +
      "</div>";
    host.querySelectorAll("[data-tp]").forEach(function (btn) {
      btn.addEventListener("click", function () {
        if (btn.disabled) return;
        var act = btn.dataset.tp;
        setTranspose(act === "reset" ? 0 : state.transpose + (act === "up" ? 1 : -1));
      });
    });
  }

  function setTranspose(value) {
    var next = Math.max(-6, Math.min(6, Math.round(Number(value) || 0)));
    if (next === state.transpose) return;
    state.transpose = next;
    if (state.player) state.player.setTranspose(next);
    if (state.song) {
      renderHeader(state.song);
      renderTab(state.song);
      renderLiveFret(state.song);
      renderSide(state.song);
    }
  }

  function renderTracks(song) {
    var wrap = $("tracks");
    wrap.innerHTML = "";
    var colors = { lead: "var(--lead)", rhythm: "var(--rhythm)", melody: "var(--amber, #ffd166)", bass: "var(--bass)", drums: "var(--drums)" };
    var icons = { lead: "🎸", rhythm: "🎸", melody: "🎶", bass: "🎵", drums: "🥁" };
    (song.tracks || []).forEach(function (track) {
      var el = document.createElement("div");
      el.className = "track";
      el.style.setProperty("--c", colors[track.role] || "var(--steel)");
      var vol = state.prefs.volumes[track.id];
      if (vol === undefined) vol = track.volume === undefined ? 0.85 : track.volume;
      var count = (track.notes || []).length;
      el.innerHTML =
        '<i class="bar"></i>' +
        '<div><div class="tname">' + icons[track.role] + " " + esc(track.name) +
        '</div><div class="tsub">' + esc(track.role) + " · " + count + " notes</div></div>" +
        '<div class="ms">' +
        '<button type="button" data-mute="' + esc(track.id) + '" title="음소거">M</button>' +
        '<button type="button" data-solo="' + esc(track.id) + '" title="솔로">S</button>' +
        "</div>" +
        '<div class="vol"><input type="range" min="0" max="100" value="' + Math.round(vol * 100) +
        '" data-vol="' + esc(track.id) + '" aria-label="' + esc(track.name) + ' 볼륨"><span>' + Math.round(vol * 100) + "</span></div>";
      wrap.appendChild(el);
    });
    wrap.querySelectorAll("[data-mute]").forEach(function (btn) {
      btn.addEventListener("click", function () {
        var id = btn.dataset.mute;
        var on = !btn.classList.contains("on-m");
        btn.classList.toggle("on-m", on);
        state.player.setMute(id, on);
        btn.closest(".track").classList.toggle("muted", on);
        if (id === "melody") {
          state.prefs.melodyOn = !on;
          if ($("melody-toggle")) $("melody-toggle").value = on ? "off" : "on";
          savePrefs();
        }
      });
    });
    wrap.querySelectorAll("[data-solo]").forEach(function (btn) {
      btn.addEventListener("click", function () {
        var id = btn.dataset.solo;
        var on = !btn.classList.contains("on-s");
        btn.classList.toggle("on-s", on);
        state.player.setSolo(id, on);
      });
    });
    wrap.querySelectorAll("[data-vol]").forEach(function (input) {
      input.addEventListener("input", function () {
        var id = input.dataset.vol;
        var v = Number(input.value) / 100;
        state.prefs.volumes[id] = v;
        state.player.setTrackVolume(id, v);
        input.nextElementSibling.textContent = input.value;
        savePrefs();
      });
    });
  }

  /* ----------------------------------------------------------------- TAB */

  function activeTabTracks(song) {
    var ids = [];
    if (state.prefs.showLead) ids.push("lead");
    if (state.prefs.showRhythm) ids.push("rhythm");
    if (!ids.length) ids = ["lead", "rhythm"];
    var hasNotes = ids.some(function (id) {
      var t = (song.tracks || []).filter(function (x) { return x.id === id; })[0];
      return t && t.notes && t.notes.length;
    });
    return hasNotes ? ids : ["lead", "rhythm"];
  }

  function prettyNote(name) {
    return String(name)
      .replace(/C#/g, "Db").replace(/D#/g, "Eb").replace(/F#/g, "Gb")
      .replace(/G#/g, "Ab").replace(/A#/g, "Bb");
  }

  function renderTab(song) {
    var container = $("tab");
    var ids = activeTabTracks(song);
    var grid;
    try {
      grid = TAB.buildTabGrid(song, ids, { transpose: state.transpose });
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
      container.innerHTML = '<div class="tab-empty">이 트랙에는 표시할 음이 없습니다.<br>Lead/Rhythm 선택을 바꾸거나 .mid 파일을 올려 보세요.</div>';
      return;
    }

    var wrap = document.createElement("div");
    wrap.className = "tab-bars";
    grid.bars.forEach(function (bar) {
      var el = document.createElement("div");
      el.className = "tab-bar";
      el.dataset.bar = bar.index;
      el.style.setProperty("--cols", bar.cols);
      var chords = bar.chords
        .map(function (c) {
          return '<span style="left:' + ((c.col / bar.cols) * 100).toFixed(2) + '%">' + esc(c.name) + "</span>";
        })
        .join("");
      var rows = bar.rows
        .map(function (row) {
          var cells = row
            .map(function (cell, i) {
              if (!cell) return "";
              return (
                '<span class="cell ' + esc(cell.role) + '" style="grid-column:' + (i + 1) + '">' +
                esc(cell.text) + "</span>"
              );
            })
            .join("");
          return '<div class="tab-row">' + cells + "</div>";
        })
        .join("");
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

    var tuning = TAB.TUNINGS[song.tuning] || TAB.TUNINGS.standard;
    $("tab-tuning").textContent = tuning.label + (song.tuning === "Eb" ? " · 실음 반음 아래" : "");
  }

  /* ---------------------------------------------------- 실시간 지판 (Live) */

  function liveTrack(song) {
    var id = state.prefs.liveTrack || "lead";
    var list = (song && song.tracks) || [];
    var track = list.filter(function (t) { return t.id === id; })[0];
    if (!track || !track.notes || !track.notes.length) {
      track = list.filter(function (t) { return t.role === "lead" && t.notes && t.notes.length; })[0]
        || list.filter(function (t) { return t.notes && t.notes.length; })[0];
    }
    return track || null;
  }

  function renderLiveFret(song) {
    var host = $("live-fret");
    if (!host || !song) return;
    var tuning = song.tuning || "standard";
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
        svg.push('<text x="' + (x - gap / 2) + '" y="' + (bottom + 24) + '" text-anchor="middle" class="lf-fretnum">' + f + '</text>');
      }
      if ([3, 5, 7, 9, 12, 15, 17, 19, 21].indexOf(f) !== -1) {
        svg.push('<circle cx="' + (x - gap / 2) + '" cy="' + (top + (bottom - top) / 2) + '" r="2" fill="#22262c"/>');
      }
    }
    var labels = TAB.STRING_LABELS;
    for (var s = 0; s < 6; s++) {
      var y = bottom - s * rowGap;
      svg.push('<line x1="' + left + '" y1="' + y + '" x2="' + right + '" y2="' + y + '" stroke="#2c3038" stroke-width="' + (s <= 1 ? 2 : 1.2) + '"/>');
      svg.push('<text x="' + (left - 20) + '" y="' + (y + 4) + '" text-anchor="middle" class="lf-stringname">' + labels[s] + '</text>');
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

  /** 현재 재생 위치의 음에 불을 켠다 (이조 반영 위치) */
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
        ln.textContent = ((TAB.TUNINGS[state.song.tuning] || TAB.TUNINGS.standard).label.split(" (")[0]) + " · " + (liveTrack(state.song) ? liveTrack(state.song).name : "—");
      }
    }
    if (state.live.els.length) scrollLiveIntoView(state.live.els[0]);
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

  /* --------------------------------------------------- Speed Trainer */

  function tempoPct() { return Math.max(50, Math.min(120, Number(state.prefs.tempo) || 100)); }
  function stTarget() { return Math.max(50, Math.min(120, Math.round(Number(state.prefs.stTarget) || 100))); }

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
    var target = stTarget();
    var next = Math.min(target, cur + 5);
    el.textContent = "루프 " + state.st.count + "회 · " + cur + "%" + (cur < target ? " → 다음 " + next + "%" : " · 목표 도달");
  }

  function stReset() {
    state.st.count = 0;
    state.st.start = tempoPct();
    stUpdateRead();
  }

  /** 루프 1회 끝날 때마다 +5% (목표까지만) */
  function stOnLoop() {
    if (!state.prefs.speedTrainer) return;
    var cur = tempoPct();
    var target = stTarget();
    state.st.count++;
    if (cur < target) {
      var next = Math.min(target, cur + 5);
      state.prefs.tempo = next;
      savePrefs();
      var slider = $("tempo");
      if (slider) slider.value = String(next);
      if ($("tempo-pct")) $("tempo-pct").textContent = next + "%";
      if ($("tempo-bpm") && state.song) $("tempo-bpm").textContent = Math.round((state.song.tempo || 100) * (next / 100)) + " BPM";
      state.player.setSpeedLive(next / 100);
      updateTimeText(state.player.currentBeat());
    }
    stUpdateRead();
  }

  /* --------------------------------------------------------------- side */

  function renderSide(song) {
    var el = $("side-info");
    var total = TAB.totalBeats(song.bars);
    var seconds = (total * 60) / (song.tempo || 100);
    var sections = (song.sections || []).map(function (sec) {
      return (
        '<button type="button" data-bar="' + sec.startBar + '"><span style="color:inherit">' + esc(sec.name) +
        "</span><span>" + (sec.startBar + 1) + "–" + sec.endBar + "마디</span></button>"
      );
    }).join("");
    var sources = (song.sources || []).map(function (s) {
      return '<a href="' + esc(s.url) + '" target="_blank" rel="noopener">' + esc(s.label) + "</a>";
    }).join("");
    var sounding = song.soundingKey && song.soundingKey !== song.key ? "실음 " + TAB.transposeKeyName(song.soundingKey, state.transpose) : "";
    var keyNow = TAB.transposeKeyName(song.key || "", state.transpose);
    el.innerHTML =
      "<div><h3>곡 정보</h3>" +
      '<div class="facts">' +
      '<div class="fact"><div class="k">Key</div><div class="v">' + esc(keyNow || "—") +
      (sounding ? "<small>" + esc(sounding) + "</small>" : "") + "</div></div>" +
      '<div class="fact"><div class="k">Tempo</div><div class="v">' + esc(song.tempo) + "<small>BPM · " + (song.meter ? song.meter.join("/") : "4/4") + "</small></div></div>" +
      '<div class="fact"><div class="k">Tuning</div><div class="v">' + esc(song.tuning || "Standard") +
      "<small>" + esc((TAB.TUNINGS[song.tuning] || TAB.TUNINGS.standard).strings.map(TAB.midiToName).map(prettyNote).join(" ")) + "</small></div></div>" +
      '<div class="fact"><div class="k">Length</div><div class="v">' + (song.bars || []).length + "마디<small>" + fmtTime(seconds) + " (100%)</small></div></div>" +
      "</div></div>" +
      (sections ? "<div><h3>구간</h3><div class=\"sections\">" + sections + "</div></div>" : "") +
      (song.description ? '<div><h3>설명</h3><p class="desc">' + esc(song.description) + "</p></div>" : "") +
      (sources ? '<div><h3>출처</h3><div class="srcs">' + sources + "</div></div>" : "") +
      '<p class="note">' +
      (song.builtin === false
        ? "내가 추가한 곡입니다. 정적 버전은 이 브라우저(localStorage)에, XAMPP 버전은 MySQL에 저장됩니다."
        : "수록곡의 키·BPM·코드 진행은 실제 자료를 확인해 반영했고, 기타 파트는 연습용으로 정리한 편곡입니다.") +
      "</p>";
    el.querySelectorAll("[data-bar]").forEach(function (btn) {
      btn.addEventListener("click", function () {
        var bar = Number(btn.dataset.bar);
        state.player.seek(TAB.barStarts(song.bars)[bar] || 0);
        syncPlayhead(true);
      });
    });
  }

  /* -------------------------------------------------------------- transport */

  function resetTransportUi(song) {
    var bars = (song.bars || []).length;
    $("loop-start").max = bars;
    $("loop-end").max = bars;
    $("loop-start").value = 1;
    $("loop-end").value = bars;
    $("loop-on").checked = false;
    state.player.setLoop(false, 0, TAB.totalBeats(song.bars));
    $("tempo").value = state.prefs.tempo;
    $("tempo-pct").textContent = state.prefs.tempo + "%";
    $("tempo-bpm").textContent = Math.round((song.tempo || 100) * (state.prefs.tempo / 100)) + " BPM";
    $("master").value = Math.round(state.prefs.master * 100);
    if ($("melody-toggle")) $("melody-toggle").value = state.prefs.melodyOn ? "on" : "off";
    $("show-lead").checked = state.prefs.showLead;
    $("show-rhythm").checked = state.prefs.showRhythm;
    $("autoscroll").checked = state.prefs.autoscroll;
    if ($("count-in")) $("count-in").checked = !!state.prefs.countIn;
    if ($("speed-trainer")) $("speed-trainer").checked = !!state.prefs.speedTrainer;
    if ($("st-target")) $("st-target").value = String(stTarget());
    stUpdateRead();
    setPlayIcon(false);
    $("scrub").value = 0;
    updateTimeText(0);
  }

  function setPlayIcon(playing) {
    var play = $("ico-play");
    var pause = $("ico-pause");
    if (playing) {
      play.setAttribute("hidden", "");
      pause.removeAttribute("hidden");
    } else {
      pause.setAttribute("hidden", "");
      play.removeAttribute("hidden");
    }
    $("btn-play").title = playing ? "일시정지 (Space)" : "재생 (Space)";
    $("btn-play").classList.toggle("active", playing);
  }

  function updateTimeText(beat) {
    if (!state.song) return;
    var song = state.song;
    var total = TAB.totalBeats(song.bars);
    var spb = 60 / ((song.tempo || 100) * (state.prefs.tempo / 100));
    var pos = TAB.fmtBeat(song.bars, Math.min(beat, total - 0.0001));
    $("pos-text").textContent = pos.bar + "마디 " + pos.beat + "박";
    $("time-text").textContent = fmtTime(beat * spb) + " / " + fmtTime(total * spb);
  }

  function syncPlayhead(force) {
    if (!state.song) return;
    var beat = state.player.currentBeat();
    var total = TAB.totalBeats(state.song.bars);
    var barIndex = TAB.locateBar(state.song.bars, Math.min(beat, total - 0.0001));
    if (barIndex !== state.currentBar) {
      if (state.barEls[state.currentBar]) state.barEls[state.currentBar].classList.remove("current");
      state.currentBar = barIndex;
      var barEl = state.barEls[barIndex];
      if (barEl) {
        barEl.classList.add("current");
        if (state.prefs.autoscroll) scrollBarIntoView(barEl);
      }
    }
    var start = TAB.barStarts(state.song.bars)[barIndex] || 0;
    var cols = (state.song.bars[barIndex] || 4) * 4;
    var col = Math.max(0, Math.min(cols, (beat - start) * 4));
    var playhead = state.barEls[barIndex] && state.barEls[barIndex].querySelector(".playhead");
    if (playhead) playhead.style.left = (col / cols) * 100 + "%";
    if (!state.scrubbing) {
      $("scrub").value = Math.round((beat / total) * 1000) || 0;
    }
    updateTimeText(beat);
    updateLiveFret(beat);
    if (force) {
      /* 강제 갱신용 */
    }
  }

  function scrollBarIntoView(barEl) {
    var cont = $("tab");
    var cr = cont.getBoundingClientRect();
    var br = barEl.getBoundingClientRect();
    if (br.top < cr.top + 4) {
      cont.scrollBy({ top: br.top - cr.top - 10, behavior: "smooth" });
    } else if (br.bottom > cr.bottom - 4) {
      cont.scrollBy({ top: br.bottom - cr.bottom + 10, behavior: "smooth" });
    }
  }

  function loopBeats() {
    var song = state.song;
    var starts = TAB.barStarts(song.bars);
    var s = Math.max(1, Math.min(song.bars.length, Number($("loop-start").value) || 1));
    var e = Math.max(s, Math.min(song.bars.length, Number($("loop-end").value) || song.bars.length));
    return { start: starts[s - 1], end: starts[e - 1] + song.bars[e - 1], s: s, e: e };
  }

  function applyLoop() {
    var r = loopBeats();
    state.player.setLoop($("loop-on").checked, r.start, r.end);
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

  function openModal(id) {
    $(id).hidden = false;
  }

  function closeModal(id) {
    $(id).hidden = true;
  }

  function switchPane(paneId) {
    document.querySelectorAll(".mtab").forEach(function (b) {
      b.classList.toggle("active", b.dataset.pane === paneId);
    });
    ["pane-midi", "pane-manual"].forEach(function (id) {
      $(id).hidden = id !== paneId;
    });
  }

  async function persistSong(song) {
    if (CONFIG.mode === "php") {
      var res = await fetch(apiUrl("songs.php"), {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ song: song }),
      });
      var json = await res.json().catch(function () { return {}; });
      if (!res.ok || !json.ok) throw new Error(json.error || "서버에 저장하지 못했습니다 (" + res.status + ")");
      state.songs.push(json.song || song);
    } else {
      var list = localSongs();
      list.push(song);
      writeLocalSongs(list);
      state.songs.push(song);
    }
    renderSongList();
    selectSong(song.id);
    toast("‘" + song.title + "’ 곡을 추가했습니다");
  }

  async function removeSong(id) {
    var song = state.songs.filter(function (s) { return s.id === id; })[0];
    if (!song) return;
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

  async function handleMidiFile(file) {
    if (!file) return;
    try {
      var buffer = await readFileAsArrayBuffer(file);
      var parsed = MIDI.decode(buffer);
      var song = SONGS.songFromMidi(parsed, {
        title: file.name.replace(/\.(mid|midi)$/i, ""),
        tuning: "standard",
      });
      state.pendingMidi = song;
      var trackLines = parsed.tracks
        .filter(function (t) { return t.notes.length; })
        .map(function (t) {
          return (t.isDrum ? "🥁 " : "") + (t.name || "트랙") + " — " + t.notes.length + " notes, ch " + (t.channel + 1);
        })
        .join("<br>");
      $("midi-preview").hidden = false;
      $("midi-preview").innerHTML =
        "<b>" + esc(song.title) + "</b><br>" +
        "템포 " + song.tempo + " BPM · " + (song.meter || [4, 4]).join("/") + " · " + song.bars.length + "마디 · " +
        song.tracks.filter(function (t) { return t.notes.length; }).length + "개 트랙 사용<br>" +
        trackLines;
      $("save-midi").disabled = false;
    } catch (e) {
      console.error(e);
      state.pendingMidi = null;
      $("save-midi").disabled = true;
      $("midi-preview").hidden = false;
      $("midi-preview").innerHTML = "❌ " + esc(e.message || "MIDI 파일을 읽지 못했습니다");
    }
  }

  function buildManualSong() {
    var title = $("f-title").value.trim();
    var chords = $("f-chords").value.trim();
    if (!title) {
      toast("곡 제목을 입력해 주세요");
      $("f-title").focus();
      return null;
    }
    if (!chords) {
      toast("코드 진행을 입력해 주세요 (예: Em | G | Am)");
      $("f-chords").focus();
      return null;
    }
    try {
      return SONGS.buildFromChords({
        title: title,
        artist: $("f-artist").value.trim(),
        key: $("f-key").value.trim(),
        tempo: Number($("f-tempo").value) || 100,
        tuning: $("f-tuning").value,
        chordText: chords,
        tabText: $("f-tab").value,
      });
    } catch (e) {
      toast(e.message);
      return null;
    }
  }

  /* ---------------------------------------------------------------- 바인딩 */

  function bind() {
    var songSelect = $("song-select");
    if (songSelect) {
      songSelect.addEventListener("change", function () {
        if (this.value && (!state.song || state.song.id !== this.value)) selectSong(this.value);
      });
    }
    $("btn-play").addEventListener("click", function () {
      if (state.player.playing) state.player.pause();
      else state.player.play();
    });
    $("btn-stop").addEventListener("click", function () {
      state.player.stop();
      syncPlayhead(true);
    });
    $("btn-metro").addEventListener("click", function () {
      state.player.metronome = !state.player.metronome;
      $("btn-metro").classList.toggle("active", state.player.metronome);
      toast(state.player.metronome ? "메트로놈 켜짐" : "메트로놈 꺼짐");
    });

    state.player.on("state", function (s) {
      setPlayIcon(s === "playing");
      if (s === "ended" || s === "stopped") {
        $("scrub").value = 0;
        updateLiveFret(0);
        var badge = $("count-in-badge");
        if (badge) badge.hidden = true;
      }
    });

    /* 카운트인 카운트다운 표시 */
    state.player.on("countin", function (payload) {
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
    });

    /* 루프 1회마다 Speed Trainer */
    state.player.on("loopwrap", stOnLoop);

    $("tempo").addEventListener("input", function () {
      var pct = Number(this.value);
      state.prefs.tempo = pct;
      savePrefs();
      $("tempo-pct").textContent = pct + "%";
      if (state.song) $("tempo-bpm").textContent = Math.round((state.song.tempo || 100) * (pct / 100)) + " BPM";
      state.player.setTempo(pct / 100);
      updateTimeText(state.player.currentBeat());
    });

    $("master").addEventListener("input", function () {
      state.prefs.master = Number(this.value) / 100;
      savePrefs();
      state.player.setMasterVolume(state.prefs.master);
    });

    /* 멜로디 켜기/끄기 콤보상자 — 재생 중에도 즉시 반영 */
    if ($("melody-toggle")) {
      $("melody-toggle").addEventListener("change", function () {
        state.prefs.melodyOn = this.value === "on";
        state.player.setMute("melody", !state.prefs.melodyOn);
        var melBtn = document.querySelector('[data-mute="melody"]');
        if (melBtn) {
          melBtn.classList.toggle("on-m", !state.prefs.melodyOn);
          var row = melBtn.closest(".track");
          if (row) row.classList.toggle("muted", !state.prefs.melodyOn);
        }
        savePrefs();
        toast(state.prefs.melodyOn ? "멜로디 켜짐" : "멜로디 꺼짐 — 반주만 재생");
      });
    }

    $("scrub").addEventListener("pointerdown", function () {
      state.scrubbing = true;
    });
    $("scrub").addEventListener("pointerup", function () {
      state.scrubbing = false;
    });
    $("scrub").addEventListener("input", function () {
      if (!state.song) return;
      var total = TAB.totalBeats(state.song.bars);
      var beat = (Number(this.value) / 1000) * total;
      state.player.seek(beat);
      syncPlayhead(true);
    });

    $("loop-on").addEventListener("change", applyLoop);
    $("loop-start").addEventListener("change", applyLoop);
    $("loop-end").addEventListener("change", applyLoop);
    $("btn-loop-all").addEventListener("click", function () {
      var bars = (state.song.bars || []).length;
      $("loop-start").value = 1;
      $("loop-end").value = bars;
      applyLoop();
    });

    /* 카운트인 (1마디) */
    $("count-in").addEventListener("change", function () {
      state.prefs.countIn = this.checked;
      if (state.player) state.player.countIn = this.checked;
      savePrefs();
      toast(this.checked ? "카운트인 켜짐 · 재생 전 4박 클릭" : "카운트인 꺼짐");
    });

    /* Speed Trainer */
    $("speed-trainer").addEventListener("change", function () {
      state.prefs.speedTrainer = this.checked;
      savePrefs();
      if (this.checked) {
        /* 현재 템포가 이미 목표 이상이면 목표를 +10%(최대 120%)로 올려 둔다 */
        if (tempoPct() >= stTarget()) {
          state.prefs.stTarget = Math.min(120, tempoPct() + 10);
          if ($("st-target")) $("st-target").value = String(state.prefs.stTarget);
          savePrefs();
        }
        if (!$("loop-on").checked) {
          $("loop-on").checked = true;
          /* 현재 위치부터 4마디를 기본 연습 구간으로 (전체 곡이면 한 바퀴가 너무 길다) */
          if (state.song) {
            var total = (state.song.bars || []).length;
            var at = TAB.locateBar(state.song.bars || [4], state.player ? state.player.currentBeat() : 0) + 1;
            var fromBar = Math.max(1, Math.min(total, at));
            $("loop-start").value = fromBar;
            $("loop-end").value = Math.min(total, fromBar + 3);
          }
          applyLoop();
        }
        stReset();
        toast("Speed Trainer · 루프마다 +5% (목표 " + stTarget() + "%)");
      }
      stUpdateRead();
    });
    $("st-target").addEventListener("change", function () {
      var v = Math.max(50, Math.min(120, Math.round(Number(this.value) || 100)));
      this.value = String(v);
      state.prefs.stTarget = v;
      savePrefs();
      stUpdateRead();
    });

    /* 실시간 지판 대상 트랙 */
    document.querySelectorAll('[name="live-track"]').forEach(function (radio) {
      radio.addEventListener("change", function () {
        if (!this.checked) return;
        state.prefs.liveTrack = this.value;
        savePrefs();
        renderLiveFret(state.song);
        if (state.player.playing) updateLiveFret(state.player.currentBeat());
      });
    });

    if ($("btn-tuner")) {
      $("btn-tuner").addEventListener("click", function () {
        if (window.JGATUNER) window.JGATUNER.open({ theme: "rock" });
        else toast("튜너를 불러오지 못했습니다");
      });
    }

    $("show-lead").addEventListener("change", function () {
      state.prefs.showLead = this.checked;
      savePrefs();
      renderTab(state.song);
    });
    $("show-rhythm").addEventListener("change", function () {
      state.prefs.showRhythm = this.checked;
      savePrefs();
      renderTab(state.song);
    });
    $("autoscroll").addEventListener("change", function () {
      state.prefs.autoscroll = this.checked;
      savePrefs();
    });

    $("btn-export").addEventListener("click", exportMidi);
    $("btn-add").addEventListener("click", function () {
      openModal("modal-add");
      switchPane("pane-midi");
    });
    $("btn-info").addEventListener("click", function () {
      openModal("modal-info");
    });
    $("link-about").addEventListener("click", function (ev) {
      ev.preventDefault();
      openModal("modal-info");
    });
    document.querySelectorAll("[data-close]").forEach(function (btn) {
      btn.addEventListener("click", function () {
        closeModal(btn.dataset.close);
      });
    });
    document.querySelectorAll(".modal").forEach(function (modal) {
      modal.addEventListener("click", function (ev) {
        if (ev.target === modal) modal.hidden = true;
      });
    });
    document.querySelectorAll(".mtab").forEach(function (btn) {
      btn.addEventListener("click", function () {
        switchPane(btn.dataset.pane);
      });
    });

    $("drop").addEventListener("click", function () {
      $("file-midi").click();
    });
    $("file-midi").addEventListener("change", function () {
      handleMidiFile(this.files[0]);
    });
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
      if (e.dataTransfer && e.dataTransfer.files && e.dataTransfer.files[0]) {
        handleMidiFile(e.dataTransfer.files[0]);
      }
    });

    $("save-midi").addEventListener("click", async function () {
      if (!state.pendingMidi) return;
      var song = state.pendingMidi;
      $("save-midi").disabled = true;
      try {
        await persistSong(song);
        state.pendingMidi = null;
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
      if (ev.code === "Space") {
        ev.preventDefault();
        if (state.player.playing) state.player.pause();
        else state.player.play();
      } else if (ev.key === "ArrowLeft") {
        state.player.seek(state.player.currentBeat() - (state.song.bars[0] || 4));
        syncPlayhead(true);
      } else if (ev.key === "ArrowRight") {
        state.player.seek(state.player.currentBeat() + (state.song.bars[0] || 4));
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
      "<h4>이 앱은</h4>" +
      "<p>락·블루스 기타 곡을 <b>MIDI 반주</b>로 틀어놓고 <b>6줄 TAB</b>을 보며 같이 연주하는 연습용 플레이어입니다. " +
      "재즈 스탠다드 앱과 별개의 앱이고, 여기에는 화성 분석 없이 <b>미디 음악 + 기타 탭</b>만 담았습니다.</p>" +
      "<h4>트랙 · 연습 방법</h4>" +
      "<ul>" +
      "<li><b>Lead</b>를 M(음소거)하면 리프만 빠지고 리듬·베이스·드럼 반주가 남습니다. 그 위에서 직접 리프를 연주해 보세요.</li>" +
      "<li><b>S</b>(솔로)는 그 트랙만 듣는 버튼입니다. 베이스만, 드럼만 따로 들으며 맞춰 볼 수 있습니다.</li>" +
      "<li>템포를 50~120%로 줄여 천천히 익힌 뒤 100%로 올리세요. 구간 반복으로 어려운 마디만 돌릴 수 있습니다.</li>" +
      "<li>TAB은 재생 위치를 따라 자동 스크롤되고, 마디를 누르면 그 마디로 이동합니다. 숫자는 프렛 번호입니다.</li>" +
      "</ul>" +
      "<h4>곡 추가</h4>" +
      "<ul>" +
      "<li><b>.mid 파일</b>을 올리면 트랙 이름·악기 번호를 보고 Lead/Rhythm/Bass/Drums로 나눠 바로 재생합니다.</li>" +
      "<li><b>코드·리프 입력</b>에서는 코드 진행만 넣어도 리듬·베이스·드럼이 자동으로 만들어지고, " +
      "6줄 탭을 붙여넣으면 Lead 트랙에 그대로 들어갑니다.</li>" +
      "</ul>" +
      "<h4>저장 위치</h4>" +
      "<p>정적 미리보기(GitHub Pages)는 이 브라우저의 <code>localStorage</code>에, " +
      "XAMPP 버전은 MySQL(<code>rock_guitar_db</code>)에 저장됩니다. 같은 곡을 다른 기기와 나누려면 <b>↓ .mid</b>로 내보내 옮기세요.</p>" +
      "<h4>수록곡 근거</h4>" +
      "<ul>" +
      "<li><b>Little Wing</b> — 4/4(8마디째 2/4), 70~72 BPM, Em–G–Am–Em–Bm/Bb–Am/C–G/F–C–D 10마디 (Wikipedia). 원곡은 Eb 튜닝.</li>" +
      "<li><b>Sweet Child O' Mine</b> — Eb 튜닝(실음 Db), 125 BPM, 인트로 리프 12·14·15프렛, 벌스 D–C–G, 코러스 A–C–D.</li>" +
      "<li><b>Hey Joe</b> — E, 82 BPM, C–G | D–A | E | E 4마디 순환.</li>" +
      "</ul>" +
      "<p class=note>기타 파트는 원곡을 그대로 전사한 악보가 아니라, 확인한 코드 진행과 대표 리프 운지를 바탕으로 <b>연습용으로 정리한 편곡</b>입니다. " +
      "곡의 저작권은 원저작자에게 있습니다.</p>";
  }

  /* ----------------------------------------------------------------- 부팅 */

  async function init() {
    loadPrefs();
    state.player = new AUDIO.Player();
    window.RGM = window.RGM || {};
    window.RGM.state = state;
    window.RGM.setTranspose = setTranspose;
    window.RGM.live = {
      render: renderLiveFret,
      update: updateLiveFret,
      notes: function () { return state.live.notes; },
      active: function () { return state.live.activeKey; }
    };
    window.RGM.st = {
      onLoop: stOnLoop,
      state: state.st,
      read: stUpdateRead,
      target: stTarget
    };
    state.player.setMasterVolume(state.prefs.master);
    bind();
    renderInfo();

    try {
      state.songs = await loadSongs();
    } catch (e) {
      console.error(e);
      state.songs = [];
    }
    if (!state.songs.length) {
      $("song-list").innerHTML = '<div class="tab-empty">곡을 불러오지 못했습니다. 새로고침하거나 곡을 추가해 주세요.</div>';
      return;
    }
    loadRecents();
    normalizeRecents();
    saveRecents();
    var target = location.hash.replace("#", "") || state.prefs.lastSong;
    var exists = state.songs.some(function (s) { return s.id === target; });
    selectSong(exists ? target : state.songs[0].id, { remember: false });

    var last = -1;
    function frame() {
      if (state.player.playing) {
        syncPlayhead();
      }
      requestAnimationFrame(frame);
    }
    requestAnimationFrame(frame);
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", init);
  } else {
    init();
  }
})();
