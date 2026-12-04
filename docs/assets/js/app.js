/*!
 * 재즈 기타 스탠다드 — 앱 본체
 *  ① 스탠다드 차트 (65곡)  ② 릭 악보 만들기  ③ 릭 라이브러리 · 진행 분석
 * XAMPP(api) 모드와 GitHub Pages(정적, localStorage) 모드에서 같은 코드로 동작합니다.
 */
(function () {
  'use strict';

  var JGA = window.JGA;
  var A = window.JGA.Audio;
  var STUDIO = window.RGM && window.RGM.Studio;
  var JMIDI = window.JGA.Midi;

  /* ================================================================
   * 0. 유틸
   * ============================================================== */
  function $(sel, root) { return (root || document).querySelector(sel); }
  function $$(sel, root) { return Array.prototype.slice.call((root || document).querySelectorAll(sel)); }
/* ================================================================
   * 0-2. .mid 원곡 재생 (v20)
   *   곡에 tracks 가 있으면(가져온 MIDI) Backing 대신 Engine 으로 재생하고,
   *   락 앱과 같은 Studio 트랜스포트·믹서·타임라인을 붙인다.
   * ============================================================== */
  function destroyMidiPlayer() {
    if (!state.midi) return;
    try { state.midi.player.stop(true); } catch (e) { /* noop */ }
    if (state.midi.mixer && state.midi.mixer.destroy) state.midi.mixer.destroy();
    if (state.midi.timeline && state.midi.timeline.destroy) state.midi.timeline.destroy();
    if (state.midi.raf) cancelAnimationFrame(state.midi.raf);
    state.midi = null;
  }

  /* midiSong: .mid 파일을 파싱해 만든 재생용 곡 객체 (bars·tracks·tempoMap 포함) */
  function ensureMidiPlayer(midiSong) {
    if (!midiSong) {
      destroyMidiPlayer();
      return null;
    }
    if (state.midi && state.midi.songId === midiSong.id) return state.midi;
    destroyMidiPlayer();
    var p = new window.RGM.Engine.Player();
    p.setSong(midiSong, { prepare: false });
    p.setMasterVolume(0.85);
    state.midi = { player: p, songId: midiSong.id, song: midiSong, transport: null, mixer: null, timeline: null, raf: null, lastBar: 0 };
    p.on("state", function (s) {
      if (s === "ended" || s === "stopped") clearPlayingMeasure();
    });
    try { p.prepare(); } catch (e) { /* 오프라인: 내장 신스 */ }
    startMidiFrame();
    return state.midi;
  }

  function clearPlayingMeasure() {
    var host = $('#chart');
    if (host) host.querySelectorAll('.measure.playing').forEach(function (m) { m.classList.remove('playing'); });
    if (state.midi) state.midi.lastBar = 0;
  }

  function midiMeasureAt(beat) {
    var song = (state.midi && state.midi.song) || null;
    if (!song || !song.bars) return 0;
    var acc = 0;
    for (var i = 0; i < song.bars.length; i++) {
      if (beat < acc + song.bars[i] - 1e-6) return i + 1;
      acc += song.bars[i];
    }
    return song.bars.length;
  }

  /* 원곡 MIDI 마디 → 코드 차트 마디 (원곡 길이와 차트 길이가 달라 비율로 위치를 보여준다) */
  function chartMeasureFor(midiBar) {
    var total = (state.midi && state.midi.song && state.midi.song.bars && state.midi.song.bars.length) || 0;
    var n = (state.measures || []).length;
    if (!total || !n) return midiBar;
    var idx = Math.floor((midiBar - 1) / total * n);
    return Math.max(1, Math.min(n, idx + 1));
  }

  function midiMeasureStart(barNumber) {
    var bars = ((state.midi && state.midi.song && state.midi.song.bars) || [4]);
    var idx = Math.max(0, Math.min(bars.length - 1, barNumber - 1));
    var acc = 0;
    for (var i = 0; i < idx; i++) acc += bars[i];
    return acc;
  }

  function startMidiFrame() {
    if (!state.midi) return;
    function frame() {
      if (!state.midi) return;
      var p = state.midi.player;
      if (p.playing) {
        var bar = chartMeasureFor(midiMeasureAt(p.currentBeat()));
        if (bar !== state.midi.lastBar) {
          var host = $('#chart');
          if (host) {
            var prev = host.querySelector('.measure.playing');
            if (prev) prev.classList.remove('playing');
            var cell = host.querySelector('.measure[data-measure="' + bar + '"]');
            if (cell) {
              cell.classList.add('playing');
              var r = cell.getBoundingClientRect();
              if (r.top < 80 || r.bottom > (window.innerHeight || 800) - 40) {
                try { cell.scrollIntoView({ block: 'center', behavior: 'smooth' }); }
                catch (e) { cell.scrollIntoView(); }
              }
            }
          }
          state.midi.lastBar = bar;
        }
      }
      state.midi.raf = requestAnimationFrame(frame);
    }
    state.midi.raf = requestAnimationFrame(frame);
  }

  function renderMidiPanel(midiSong) {
    var host = $('#backing-bar');
    if (!host) return;
    var song = state.song;
    var m = midiSong || (song && song.from_midi ? song : null);
    var mid = ensureMidiPlayer(m);
    if (!mid || !STUDIO) { host.innerHTML = ''; return; }
    var panelSong = m;
    host.innerHTML =
      modeRowHtml() +
      '<div class="jz-midi-head">' +
        '<b>🎼 원곡 MIDI 재생</b>' +
        '<span class="hint">.mid 파일의 모든 트랙을 그대로 재생합니다 · 믹서에서 멜로디·반주를 따로 끌 수 있습니다</span>' +
      '</div>' +
      '<div id="jz-transport"></div>' +
      '<div id="jz-timeline" class="tl"></div>' +
      '<div id="jz-mixer"></div>';
    var p = mid.player;
    mid.transport = STUDIO.transport($('#jz-transport'), p, {
      speed: 1,
      onSpeed: function (pct) {
        var bpm = Math.round((panelSong.tempo_bpm || 120) * pct / 100);
        var t = $('#global-tempo');
        if (t) t.value = String(bpm);
        var l = $('#tempo-label');
        if (l) l.textContent = String(bpm);
      },
      onTranspose: function (v) {
        state.transpose = v;
        renderChart();
        renderSongHead();
      }
    });
    mid.timeline = STUDIO.timeline($('#jz-timeline'), p, {
      onSeek: function () { clearPlayingMeasure(); }
    });
    mid.mixer = STUDIO.mixer($('#jz-mixer'), p, {
      showTab: false,
      onMix: function () { /* 재생 중 즉시 반영 */ }
    });
    p.on("soundfont", function (s) { if (mid.transport) mid.transport.setSoundfont(s); });
    if (mid.transport) mid.transport.setSoundfont({ state: "idle" });
    bindModeRow(host);
  }

  /* 원곡 MIDI 가 있는 곡은 [원곡 MIDI] ↔ [코드 반주] 를 고를 수 있다 */
  function modeRowHtml() {
    var s = state.song;
    if (!s || !s.midiSong) return '';
    var backing = state.midiMode === 'backing';
    return '<div class="bb-row bb-row-mode">'
      + '<span class="bb-label">재생</span>'
      + '<div class="bb-seg">'
      + '<button type="button" data-midi-mode="midi"' + (backing ? '' : ' class="active"') + '>🎼 원곡 MIDI</button>'
      + '<button type="button" data-midi-mode="backing"' + (backing ? ' class="active"' : '') + '>🎹 코드 반주</button>'
      + '</div>'
      + '<span class="bb-status">'
      + (backing
        ? 'iReal Pro식 자동 반주 — 코드만 있으면 드럼·베이스·컴핑이 나옵니다'
        : '원곡 .mid 를 그대로 재생합니다 — 아래 차트는 이 곡의 분석이고, 재생 위치를 따라갑니다')
      + '</span>'
      + '</div>';
  }

  function bindModeRow(host) {
    $$('[data-midi-mode]', host).forEach(function (btn) {
      btn.addEventListener('click', function () {
        var mode = btn.dataset.midiMode;
        if (state.midiMode === mode) return;
        state.midiMode = mode;
        if (mode === 'backing') destroyMidiPlayer();
        renderBackingBar();
      });
    });
  }

  function el(tag, cls, html) {
    var e = document.createElement(tag);
    if (cls) e.className = cls;
    if (html != null) e.innerHTML = html;
    return e;
  }
  function esc(s) {
    return String(s == null ? '' : s).replace(/[&<>"']/g, function (c) {
      return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c];
    });
  }
  function toast(msg, kind) {
    var t = $('#toast');
    if (!t) return;
    t.textContent = msg;
    t.className = 'toast show ' + (kind || '');
    clearTimeout(t._timer);
    t._timer = setTimeout(function () { t.className = 'toast ' + (kind || ''); }, 2600);
  }
  function freqOfMidi(m) { return 440 * Math.pow(2, (m - 69) / 12); }
  function romanKey(center) { return String(center || '').replace(/ (Major|Minor)$/, ''); }

  /* ================================================================
   * 0-1. 키 이조(Transpose) 헬퍼
   *   state.transpose(-6~+6) 만큼 코드·조성·스케일·지판·오디오를
   *   표시 레이어에서 함께 옮긴다. 원본 데이터는 건드리지 않는다.
   * ============================================================== */
  function semis() { return Number(state.transpose) || 0; }

  function transposeBaseKey() {
    var s = state.song || {};
    if (s.original_key) return s.original_key;
    var sec = (state.sections || [])[0];
    return (sec && sec.key_center) || '';
  }

  /** 이조 후 코드 표기에 쓸 플랫/샵 방향 (이조된 조성의 조표를 따른다) */
  function transposeFlat() {
    return JGA.isFlatKeyName(JGA.transposeKeyCenter(transposeBaseKey(), semis()));
  }

  /** 이조된 조성의 으뜸음 pitch class */
  function transposeTonic() {
    var m = /^([A-G][#b]?)/.exec(JGA.transposeKeyCenter(transposeBaseKey(), semis()));
    return m ? JGA.pc(m[1]) : 0;
  }

  function tKey(center) {
    return semis() ? JGA.transposeKeyCenter(center, semis()) : center;
  }

  function tText(text) {
    return semis() ? JGA.transposeText(text, semis(), transposeFlat(), transposeTonic()) : text;
  }

  function tSymbol(symbol) {
    var s = semis();
    if (!s) return symbol;
    var flat = transposeFlat();
    if (!flat) {
      var p = JGA.parseChord(symbol);
      flat = JGA.preferFlatForPitch((JGA.pc(p.root) + s) % 12, transposeTonic(), false);
    }
    return JGA.transposeChordSymbol(symbol, s, flat);
  }

  /** 마디 코드 하나를 화면용으로 이조 (코드톤·스케일음은 이조된 루트에서 다시 계산) */
  function tChord(c) {
    if (!c || !semis()) return c;
    var sym = tSymbol(c.symbol);
    var info = JGA.chordInfo(sym);
    return Object.assign({}, c, {
      symbol: sym,
      root: info.root,
      quality: info.quality,
      scale_notes: null,
      guide_tones: null,
      chord_tones: null
    });
  }

  /** 음이름을 조성에 맞는 플랫/샵 표기로 (midiToName 은 항상 샵 표기라서) */
  function noteNameWith(midi, flat) {
    return JGA.pcName(((midi % 12) + 12) % 12, !!flat) + (Math.floor(midi / 12) - 1);
  }

  /** 릭 하나를 이조 — 줄은 유지하고 프렛을 옮기되 지판 0~15프렛으로 옥타브 보정 */
  function transposeLick(lick, steps) {
    var s = Number(steps) || 0;
    if (!lick || !s) return lick;
    var copy = Object.assign({}, lick);
    var keyNow = JGA.transposeKeyCenter(transposeBaseKey(), s);
    var flat = JGA.isFlatKeyName(keyNow);
    var tonicMatch = /^([A-G][#b]?)/.exec(keyNow);
    var tonic = tonicMatch ? JGA.pc(tonicMatch[1]) : 0;
    var txt = function (value) { return JGA.transposeText(value || '', s, flat, tonic); };
    copy.title = txt(lick.title);
    copy.key_center = JGA.transposeKeyCenter(lick.key_center || '', s);
    copy.pattern = txt(lick.pattern);
    copy.progression = txt(lick.progression);
    copy.description = txt(lick.description);
    copy.tips = txt(lick.tips);
    copy.notes = (lick.notes || []).map(function (n) {
      var midi = n.midi != null ? n.midi : (JGA.OPEN_STRINGS[n.string] + n.fret);
      var string = n.string;
      var fret = (midi + s) - JGA.OPEN_STRINGS[string];
      var guard = 0;
      while (fret < 0 && guard++ < 2) fret += 12;
      guard = 0;
      while (fret > 15 && guard++ < 2) fret -= 12;
      if (fret < 0) fret = 0;
      var finalMidi = JGA.OPEN_STRINGS[string] + fret;
      var baseChord = JGA.parseChord(n.chord || '');
      var chordFlat = flat || JGA.preferFlatForPitch((JGA.pc(baseChord.root) + s) % 12, tonic, false);
      var name = noteNameWith(finalMidi, chordFlat);
      var chord = n.chord ? JGA.transposeChordSymbol(n.chord, s, chordFlat) : '';
      var interval = chord ? JGA.intervalOf(name, chord) : (n.interval || '');
      return Object.assign({}, n, {
        string: string,
        fret: fret,
        note: name,
        note_name: name.replace(/-?\d+$/, ''),
        midi: finalMidi,
        freq: JGA.freqOf(finalMidi),
        chord: chord,
        interval: interval,
        comment: chord ? chord + '의 ' + interval + '.' : n.comment
      });
    });
    copy.tab = tabTextFromNotes(copy.notes, copy.beats);
    if (copy.notes.length) {
      var lo = Math.min.apply(null, copy.notes.map(function (n) { return n.fret; }));
      var hi = Math.max.apply(null, copy.notes.map(function (n) { return n.fret; }));
      copy.position = lo + '–' + hi + '프렛';
    }
    return copy;
  }

  /** 음표 배열 → 6줄 ASCII TAB (이조된 릭 표시용) */
  function tabTextFromNotes(notes, beats) {
    var perBeat = 4;
    var last = 0;
    (notes || []).forEach(function (n) { last = Math.max(last, (n.beat || 0) + (n.dur || 0.5)); });
    var totalBeats = Math.max(1, Math.ceil(Math.max(Number(beats) || 4, last)));
    var totalCells = totalBeats * perBeat;
    var rows = { 1: [], 2: [], 3: [], 4: [], 5: [], 6: [] };
    for (var s = 1; s <= 6; s++) for (var c = 0; c < totalCells; c++) rows[s].push('---');
    var used = {};
    (notes || []).forEach(function (n) {
      var cell = Math.min(totalCells - 1, Math.round((n.beat || 0) * perBeat));
      var key = n.string + ':' + cell;
      var guard = 0;
      while (used[key] && guard++ < 4) { cell = Math.min(totalCells - 1, cell + 1); key = n.string + ':' + cell; }
      used[key] = true;
      var txt = String(n.fret);
      rows[n.string][cell] = '-' + (txt.length < 2 ? '-' + txt : txt);
    });
    var names = { 1: 'e', 2: 'B', 3: 'G', 4: 'D', 5: 'A', 6: 'E' };
    var lines = [];
    [1, 2, 3, 4, 5, 6].forEach(function (stringNo) {
      var line = names[stringNo] + '|';
      for (var c = 0; c < totalCells; c++) {
        line += rows[stringNo][c];
        if ((c + 1) % (perBeat * 4) === 0) line += '|';
      }
      lines.push(line);
    });
    return lines.join('\n');
  }

  var CONFIG = window.JGA_CONFIG || { mode: 'api', apiBase: 'api/' };

  /* 아래 칩 줄에 보이는 '최근 고른 곡' 개수와 저장 키 (락 앱 rgm_recent_songs_v1 과 같은 방식) */
  var LS_RECENT_KEY = 'jg_recent_songs_v1';
  var RECENT_MAX = 3;

  /* ================================================================
   * 1. 저장소 (API / 정적 localStorage)
   * ============================================================== */
  var LS = {
    read: function (key, fallback) {
      try { var v = JSON.parse(localStorage.getItem(key)); return v == null ? fallback : v; }
      catch (e) { return fallback; }
    },
    write: function (key, value) {
      try { localStorage.setItem(key, JSON.stringify(value)); return true; }
      catch (e) { return false; }
    }
  };

  function normalizeMeasure(m) {
    var out = {
      id: m.id,
      number: m.number || m.measure_no,
      section: m.section || m.section_code,
      key_center: m.key_center || '',
      analysis: m.analysis || '',
      voicing_hint: m.voicing_hint || '',
      chords_text: m.chords_text || '',
      chords: (m.chords || []).map(function (c) {
        return {
          symbol: c.symbol,
          beat: Number(c.beat || 0),
          beats: Number(c.beats || 4),
          root: c.root,
          quality: c.quality,
          roman: c.roman || '',
          function_label: c.function_label || '',
          scale: c.scale || c.scale_name || '',
          scale_alt: c.scale_alt || '',
          guide_tones: Array.isArray(c.guide_tones) ? c.guide_tones : String(c.guide_tones || '').split('/').map(function (x) { return x.trim(); }).filter(Boolean),
          scale_notes: Array.isArray(c.scale_notes) ? c.scale_notes : String(c.scale_notes || '').split(',').map(function (x) { return x.trim(); }).filter(Boolean),
          chord_tones: c.chord_tones || []
        };
      }),
      licks: (m.licks || []).map(function (l) {
        return { id: l.id, title: l.title, pattern: l.pattern || '', difficulty: l.difficulty || '' };
      })
    };
    if (!out.chords.length && out.chords_text) {
      out.chords = out.chords_text.split(/[\s/]+/).filter(Boolean).map(function (sym, i, arr) {
        var info = JGA.chordInfo(sym);
        return {
          symbol: sym, beat: i * (4 / arr.length), beats: 4 / arr.length, root: info.root, quality: info.quality,
          roman: '', function_label: '', scale: info.scale, scale_alt: '',
          guide_tones: info.guide_tones, scale_notes: info.scale_notes, chord_tones: []
        };
      });
    }
    return out;
  }

  function normalizeLick(l) {
    if (!l) return null;
    var notes = (l.notes || []).map(function (n, i) {
      var midi = n.midi != null ? n.midi : (JGA.OPEN_STRINGS[n.string] + n.fret);
      var name = n.note || JGA.midiToName(midi);
      return {
        index: n.index || i + 1,
        string: n.string,
        fret: n.fret,
        note: name,
        note_name: n.note_name || String(name).replace(/-?\d+$/, ''),
        midi: midi,
        freq: n.freq || JGA.freqOf(midi),
        beat: Number(n.beat || 0),
        dur: Number(n.dur || 0.5),
        chord: n.chord || '',
        interval: n.interval || '',
        interval_kr: n.interval_kr || '',
        role: n.role || 'tone',
        comment: n.comment || '',
        finger: n.finger || 0
      };
    });
    return {
      id: l.id,
      slug: l.slug || '',
      title: l.title,
      pattern: l.pattern || '',
      progression: l.progression || '',
      key_center: l.key_center || '',
      difficulty: l.difficulty || '중급',
      position: l.position_desc || l.position || '',
      tempo_bpm: Number(l.tempo_bpm || l.tempo || 120),
      beats: Number(l.beats || 8),
      measures: l.measures || [],
      description: l.description || '',
      tips: l.tips || '',
      tab: l.tab_text || l.tab || '',
      notes: notes,
      is_seed: (l.is_seed === undefined || l.is_seed === null) ? 1 : l.is_seed
    };
  }

  /* ================================================================
   * 0-3. 내장 원곡 MIDI (v21)
   *   data/midi/manifest.json + data/midi/*.mid 를 곡 목록에 붙이고,
   *   곡을 고를 때 .mid 를 받아 파싱해 재생용 트랙을 만든다.
   *   스탠다드 차트(분석·보이싱·지판)는 그대로 두고, 소리만 원곡으로 바꾼다.
   * ============================================================== */
  function midiBase() {
    return CONFIG.midiBase || 'data/midi/';
  }

  var MIDI_MANIFEST = null;
  function loadMidiManifest() {
    if (MIDI_MANIFEST) return Promise.resolve(MIDI_MANIFEST);
    if (typeof fetch !== 'function') {
      MIDI_MANIFEST = {};
      return Promise.resolve(MIDI_MANIFEST);
    }
    return Promise.resolve()
      .then(function () {
        return fetch(midiBase() + 'manifest.json', { cache: 'no-cache' });
      })
      .then(function (r) { return r && r.ok ? r.json() : { songs: [] }; })
      .then(function (j) {
        MIDI_MANIFEST = {};
        (j.songs || []).forEach(function (m) { MIDI_MANIFEST[m.slug] = m; });
        return MIDI_MANIFEST;
      })
      .catch(function () { MIDI_MANIFEST = {}; return MIDI_MANIFEST; });
  }

  /* 곡에 원곡 MIDI 를 붙인다 (한 번 파싱한 결과는 재사용) */
  function attachMidi(song) {
    if (!song || !song.slug) return Promise.resolve(song);
    return loadMidiManifest().then(function (man) {
      var m = man[song.slug];
      if (!m) return song;
      if (song.midiSong) return song;
      var url = midiBase() + m.file;
      if (typeof fetch !== 'function') { song.hasMidi = false; return song; }
      return Promise.resolve()
        .then(function () { return fetch(url); })
        .then(function (r) {
          if (!r.ok) throw new Error('MIDI 파일을 받지 못했습니다 (' + r.status + ')');
          return r.arrayBuffer();
        })
        .then(function (buf) {
          var dec = (window.JGA && window.JGA.MIDI && window.JGA.MIDI.decode) || (window.RGMMIDI && window.RGMMIDI.decode);
          if (!dec || !JMIDI) throw new Error('MIDI 디코더가 없습니다');
          var parsed = dec(buf, { trim: true });
          var built = JMIDI.buildSong(parsed, { title: song.title, artist: song.composer });
          var ms = built.song;
          ms.id = 'midi-' + song.slug;
          ms.slug = 'midi-' + song.slug;
          ms.title = song.title;
          ms.composer = song.composer || '';
          ms.tempo_bpm = Math.round(parsed.tempo || ms.tempo_bpm || 120);
          song.midiSong = ms;
          song.midiInfo = m;
          song.hasMidi = true;
          return song;
        })
        .catch(function (e) {
          song.hasMidi = false;
          song.midiError = e.message || String(e);
          return song;
        });
    });
  }

  var Store = {
    mode: CONFIG.mode,
    isStatic: CONFIG.mode === 'static',

    _pack: null,
    pack: function () {
      if (this._pack) return this._pack;
      var d = window.JGA_DATA || {};
      var rawPacks = (d.songs && d.songs.length) ? d.songs
        : (d.song ? [{ song: d.song, sections: d.sections || [], measures: d.measures || [] }] : []);
      var songs = rawPacks.map(function (p) {
        return {
          song: p.song,
          sections: p.sections || [],
          measures: (p.measures || []).map(normalizeMeasure)
        };
      });
      this._pack = {
        songs: songs,
        licks: (d.licks || []).map(normalizeLick),
        voicings: d.voicings || {}
      };
      return this._pack;
    },

    voicingLib: function () { return this.pack().voicings; },

    api: function (path, opts) {
      opts = opts || {};
      var method = String(opts.method || 'GET').toUpperCase();

      function send(verb, override) {
        var url = (CONFIG.apiBase || 'api/') + path;
        if (override) url += (url.indexOf('?') === -1 ? '?' : '&') + '_method=' + override;
        var init = { method: verb, headers: { 'Accept': 'application/json' } };
        if (opts.body !== undefined || override) {
          init.headers['Content-Type'] = 'application/json';
          var payload = {};
          if (opts.body && typeof opts.body === 'object') {
            for (var k in opts.body) {
              if (Object.prototype.hasOwnProperty.call(opts.body, k)) payload[k] = opts.body[k];
            }
          }
          if (override) payload._method = override;
          init.body = JSON.stringify(payload);
        }
        return fetch(url, init).then(function (res) {
          return res.json().catch(function () { return { ok: false, error: '서버 응답을 해석할 수 없습니다.' }; })
            .then(function (json) {
              if (!res.ok || json.ok === false) {
                var err = new Error(json.error || ('HTTP ' + res.status));
                err.payload = json;
                err.status = res.status;
                throw err;
              }
              return json;
            });
        }, function (netErr) {
          var e = new Error('서버에 연결하지 못했습니다.');
          e.network = true;
          e.cause = netErr;
          throw e;
        });
      }

      if (method === 'GET' || method === 'POST') return send(method);

      /*
       * XAMPP(Apache)는 PUT/DELETE 를 그대로 받지만, InfinityFree 같은 무료 호스팅은
       * 방화벽/mod_security 가 먼저 막아 403·405·501 을 돌려주기도 한다.
       * 그때는 같은 요청을 POST + `_method` 오버라이드로 한 번 더 보낸다.
       */
      return send(method).catch(function (err) {
        var blocked = err && (err.network || [0, 403, 405, 501, 502].indexOf(Number(err.status)) !== -1);
        if (!blocked) throw err;
        return send('POST', method);
      });
    },

    listSongs: function () {
      if (!this.isStatic) {
        return this.api('songs.php').then(function (r) {
          var rows = r.songs || [];
          if (JMIDI) {
            rows = JMIDI.all().map(function (e) {
              return Object.assign({}, e.song, { measure_count: (e.measures || []).length, section_count: (e.sections || []).length });
            }).concat(rows);
          }
          return rows;
        });
      }
      var pack = this.pack();
      var hidden = LS.read('jga:hidden:songs', []).map(String);
      var byId = {};
      var order = [];
      pack.songs.forEach(function (p) {
        var row = Object.assign({}, p.song, {
          measure_count: p.measures.length,
          section_count: p.sections.length
        });
        byId[String(row.id)] = row;
        order.push(String(row.id));
      });
      /* 사용자가 고친 곡은 같은 id로 덮어써서 목록에 한 번만 나오게 한다 */
      LS.read('jga:user:songs', []).forEach(function (s) {
        var row = Object.assign({}, s, {
          measure_count: (s.measures || []).length,
          section_count: (s.sections || []).length
        });
        var key = String(row.id);
        if (!byId[key]) order.push(key);
        byId[key] = row;
      });
      var rows = order.filter(function (id) {
        return hidden.indexOf(id) === -1;
      }).map(function (id) { return byId[id]; });
      /* 가져온 .mid 곡을 목록 앞에 붙인다 */
      if (JMIDI) {
        var mids = JMIDI.all().map(function (e) {
          return Object.assign({}, e.song, {
            measure_count: (e.measures || []).length,
            section_count: (e.sections || []).length
          });
        }).filter(function (m) { return String(m.id) !== null; });
        rows = mids.concat(rows);
      }
      return Promise.resolve(rows);
    },

    _getSongRaw: function (id) {
      if (JMIDI) {
        var midEntry = JMIDI.find(id);
        if (midEntry) {
          return Promise.resolve({
            song: midEntry.song,
            sections: midEntry.sections || [],
            measures: (midEntry.measures || []).map(normalizeMeasure)
          });
        }
      }
      if (!this.isStatic) {
        return this.api('songs.php?id=' + encodeURIComponent(id)).then(function (r) {
          return {
            song: r.song,
            sections: r.sections || [],
            measures: (r.measures || []).map(normalizeMeasure)
          };
        });
      }
      if (LS.read('jga:hidden:songs', []).map(String).indexOf(String(id)) !== -1) {
        return Promise.reject(new Error('삭제한 곡입니다.'));
      }
      /* 고친 곡(사용자 버전)이 기본 데이터보다 우선한다 */
      var mine = LS.read('jga:user:songs', []).filter(function (s) { return String(s.id) === String(id); })[0];
      if (mine) {
        return Promise.resolve({
          song: mine,
          sections: mine.sections || [],
          measures: (mine.measures || []).map(normalizeMeasure)
        });
      }
      var pack = this.pack();
      for (var i = 0; i < pack.songs.length; i++) {
        if (String(pack.songs[i].song.id) === String(id)) {
          return Promise.resolve(pack.songs[i]);
        }
      }
      return Promise.reject(new Error('곡을 찾을 수 없습니다.'));
    },

    /* 곡 데이터 + 내장 원곡 MIDI 부착 */
    getSong: function (id) {
      return this._getSongRaw(id).then(function (data) {
        return attachMidi(data.song).then(function () { return data; });
      });
    },

    saveSong: function (data, id) {
      if (!this.isStatic) {
        return this.api('songs.php' + (id ? '?id=' + id : ''), { method: id ? 'PUT' : 'POST', body: data })
          .then(function (r) { return r.id; });
      }
      var songs = LS.read('jga:user:songs', []);
      var sections = JGA.parseChart(data.chart_text || '');
      var measures = [];
      sections.forEach(function (s) { s.measures.forEach(function (m) { measures.push(m); }); });
      var songId = id || ('u' + Date.now());
      var existing = songs.filter(function (s) { return String(s.id) === String(songId); })[0];
      if (!existing) {
        existing = this.pack().songs.map(function (p) { return p.song; })
          .filter(function (s) { return String(s.id) === String(songId); })[0];
      }
      var song = Object.assign({}, existing || {}, data, {
        id: songId, is_seed: 0, slug: existing ? existing.slug : ('user-' + songId),
        sections: sections, measures: measures, updated_at: new Date().toISOString()
      });
      songs = songs.filter(function (s) { return String(s.id) !== String(songId); });
      songs.push(song);
      LS.write('jga:user:songs', songs);
      return Promise.resolve(songId);
    },

    deleteSong: function (id) {
      if (!this.isStatic) return this.api('songs.php?id=' + id, { method: 'DELETE' });
      var songs = LS.read('jga:user:songs', []).filter(function (s) { return String(s.id) !== String(id); });
      LS.write('jga:user:songs', songs);
      /* 기본 제공 곡도 목록에서 사라지게: 지운 id를 기억한다 */
      var hidden = LS.read('jga:hidden:songs', []).map(String);
      if (hidden.indexOf(String(id)) === -1) hidden.push(String(id));
      LS.write('jga:hidden:songs', hidden);
      return Promise.resolve({ ok: true });
    },

    listLicks: function (filter) {
      filter = filter || {};
      if (!this.isStatic) {
        var qs = [];
        if (filter.q) qs.push('q=' + encodeURIComponent(filter.q));
        if (filter.difficulty) qs.push('difficulty=' + encodeURIComponent(filter.difficulty));
        return this.api('licks.php' + (qs.length ? '?' + qs.join('&') : '')).then(function (r) {
          return (r.licks || []).map(normalizeLick);
        });
      }
      var licks = this.pack().licks.slice().concat(LS.read('jga:user:licks', []).map(normalizeLick));
      if (filter.q) {
        var q = filter.q.toLowerCase();
        licks = licks.filter(function (l) {
          return (l.title + ' ' + l.pattern + ' ' + l.progression + ' ' + l.key_center).toLowerCase().indexOf(q) !== -1;
        });
      }
      if (filter.difficulty) licks = licks.filter(function (l) { return l.difficulty === filter.difficulty; });
      return Promise.resolve(licks);
    },

    getLick: function (id) {
      if (!this.isStatic) {
        return this.api('licks.php?id=' + encodeURIComponent(id)).then(function (r) { return normalizeLick(r.lick); });
      }
      var all = this.pack().licks.concat(LS.read('jga:user:licks', []).map(normalizeLick));
      var found = all.filter(function (l) { return String(l.id) === String(id); })[0];
      return found ? Promise.resolve(found) : Promise.reject(new Error('릭을 찾을 수 없습니다.'));
    },

    saveLick: function (data, id) {
      if (!this.isStatic) {
        return this.api('licks.php' + (id ? '?id=' + id : ''), { method: id ? 'PUT' : 'POST', body: data })
          .then(function (r) { return r.id; });
      }
      var list = LS.read('jga:user:licks', []);
      var lickId = id || ('l' + Date.now());
      var row = Object.assign({}, data, { id: lickId, is_seed: 0, updated_at: new Date().toISOString() });
      list = list.filter(function (l) { return String(l.id) !== String(lickId); });
      list.push(row);
      LS.write('jga:user:licks', list);
      return Promise.resolve(lickId);
    },

    deleteLick: function (id) {
      if (!this.isStatic) return this.api('licks.php?id=' + id, { method: 'DELETE' });
      var list = LS.read('jga:user:licks', []).filter(function (l) { return String(l.id) !== String(id); });
      LS.write('jga:user:licks', list);
      return Promise.resolve({ ok: true });
    },

    analyze: function (chords, keyHint) {
      if (!this.isStatic) {
        return this.api('analyze.php', { method: 'POST', body: { chords: chords, key: keyHint || '' } })
          .then(function (r) { return r; });
      }
      var result = JGA.analyze(chords, keyHint || null);
      return this.listLicks({}).then(function (licks) {
        var types = (result.patterns || []).map(function (p) { return p.type; });
        var tonic = romanKey(result.key.center);
        var scored = licks.map(function (l) {
          var score = 0;
          types.forEach(function (t) {
            var map = {
              'ii-V-I': ['ii-V-I', 'ii-V'],
              'ii-V': ['ii-V'],
              'secondary-dominant': ['ii-v', 'altered', 'turnaround'],
              'tritone-sub': ['tritone'],
              'diminished-passing': ['diminished']
            }[t] || [];
            map.forEach(function (kw) { if (l.pattern.toLowerCase().indexOf(kw.toLowerCase()) !== -1) score += 3; });
          });
          if (tonic && l.key_center.indexOf(tonic) !== -1) score += 2;
          return { lick: l, score: score };
        }).filter(function (x) { return x.score > 0; });
        scored.sort(function (a, b) { return b.score - a.score; });
        result.licks = scored.slice(0, 6).map(function (x) {
          return {
            id: x.lick.id, title: x.lick.title, pattern: x.lick.pattern, progression: x.lick.progression,
            key_center: x.lick.key_center, difficulty: x.lick.difficulty, position: x.lick.position,
            tempo_bpm: x.lick.tempo_bpm, match_score: x.score
          };
        });
        return result;
      });
    }
  };

  /* ================================================================
   * 2. 보이싱
   * ============================================================== */
  function voicingsFor(symbol) {
    var info = JGA.parseChord(symbol);
    var lib = Store.voicingLib();
    var quality = info.quality;
    if (!lib[quality]) {
      if (quality === '7#5' && lib['7alt']) quality = '7alt';
      else if (lib['7']) quality = '7';
      else quality = Object.keys(lib)[0] || 'maj7';
    }
    var shapes = lib[quality] || [];
    var rootPc = JGA.pc(info.root);
    return shapes.map(function (sh) {
      var rootFret = ((rootPc - JGA.OPEN_STRINGS[sh.root_string]) % 12 + 12) % 12;
      var frets = sh.fret_offsets.map(function (off) { return rootFret + off; });
      var guard = 0;
      while (Math.min.apply(null, frets) < 0 && guard < 3) { frets = frets.map(function (f) { return f + 12; }); guard++; }
      guard = 0;
      while (Math.max.apply(null, frets) > 15 && guard < 3) { frets = frets.map(function (f) { return f - 12; }); guard++; }
      var notes = sh.strings.map(function (s, i) { return JGA.pcName((JGA.OPEN_STRINGS[s] + frets[i]) % 12); });
      return {
        chord: symbol, quality: quality, label: sh.label, family: sh.family,
        strings: sh.strings, frets: frets, fingers: sh.fingers, notes: notes, root_string: sh.root_string
      };
    });
  }

  function preferredVoicing(vs, hint, symbol) {
    if (!vs || !vs.length || !hint) return 0;
    var segment = hint;
    if (symbol && hint.indexOf(symbol) !== -1) {
      var parts = hint.split(/→|,/);
      for (var i = 0; i < parts.length; i++) {
        if (parts[i].indexOf(symbol) !== -1) { segment = parts[i]; break; }
      }
    }
    var fam = /Drop\s*3/i.test(segment) ? 'drop3' : (/Drop\s*2/i.test(segment) ? 'drop2' : (/Shell/i.test(segment) ? 'shell' : null));
    var rs = /5\s*번줄/.test(segment) ? 5 : (/6\s*번줄/.test(segment) ? 6 : (/4\s*번줄/.test(segment) ? 4 : null));
    for (var k = 0; k < vs.length; k++) {
      if ((!fam || vs[k].family === fam) && (!rs || vs[k].root_string === rs)) return k;
    }
    for (var j = 0; j < vs.length; j++) if (fam && vs[j].family === fam) return j;
    return 0;
  }

  function voicingFreqs(v) {
    return v.strings.map(function (s, i) { return freqOfMidi(JGA.OPEN_STRINGS[s] + v.frets[i]); });
  }

  /* ================================================================
   * 3. 상태
   * ============================================================== */
  var state = {
    songs: [],
    recents: [],
    song: null,
    sections: [],
    measures: [],
    currentSongId: null,
    selectedMeasure: null,
    selectedChord: 0,
    selectedVoicing: 0,
    tempo: 120,
    metronomeOn: false,
    transpose: 0,
    view: 'chart',
    midiMode: 'midi',
    backing: {
      groove: 'swing',
      countIn: true,
      loop: false,
      from: 1,
      to: 1,
      section: '',
      playing: false,
      lastBar: null,
      mix: { drums: true, bass: true, comp: true, melody: false, volumes: { drums: 85, bass: 90, comp: 70, melody: 78 } }
    },
    caged: { pos: 'all', label: 'name' },
    midi: null,
    editor: {
      events: [],
      dur: 0.5,
      mode: 'note',
      chords: [],
      tempo: 100,
      title: ''
    }
  };

  /* ================================================================
   * 4. 곡 선택 / 새 곡 추가
   * ============================================================== */
  function currentSongMeta() {
    var id = state.currentSongId;
    return state.songs.filter(function (s) { return String(s.id) === String(id); })[0] || state.song || {};
  }

  /* ------------------------------------------------ 최근 고른 곡(최대 3곡) */

  /* 전체 목록에서의 순서(0부터) — 칩 번호를 드롭다운 순서와 맞춘다 */
  function songOrderIndex(id) {
    for (var i = 0; i < state.songs.length; i++) {
      if (String(state.songs[i].id) === String(id)) return i;
    }
    return -1;
  }

  function songById(id) {
    var i = songOrderIndex(id);
    return i < 0 ? null : state.songs[i];
  }

  function loadRecents() {
    var raw = LS.read(LS_RECENT_KEY, []);
    state.recents = Array.isArray(raw)
      ? raw.map(String).filter(function (x) { return x !== ''; })
      : [];
  }

  function saveRecents() {
    LS.write(LS_RECENT_KEY, state.recents);
  }

  /* 저장된 id 중 지금 목록에 없는 곡(삭제 포함)은 빼고, 3개가 안 되면 목록 앞에서 채운다 */
  function normalizeRecents() {
    var seen = {};
    var ids = [];
    state.recents.forEach(function (id) {
      if (seen[id] || songOrderIndex(id) < 0) return;
      seen[id] = true;
      ids.push(id);
    });
    for (var i = 0; i < state.songs.length && ids.length < RECENT_MAX; i++) {
      var id = String(state.songs[i].id);
      if (!seen[id]) {
        seen[id] = true;
        ids.push(id);
      }
    }
    state.recents = ids.slice(0, RECENT_MAX);
  }

  /* 고른 곡을 최근 목록 맨 앞으로 (드롭다운·칩·새 곡 추가 공통) */
  function pushRecent(id) {
    var key = String(id);
    var ids = state.recents.filter(function (x) { return x !== key; });
    ids.unshift(key);
    state.recents = ids.slice(0, RECENT_MAX);
    normalizeRecents();
    saveRecents();
  }

  function forgetRecent(id) {
    var key = String(id);
    state.recents = state.recents.filter(function (x) { return x !== key; });
    normalizeRecents();
    saveRecents();
  }

  function recentSongs() {
    return state.recents.map(songById).filter(Boolean);
  }

  function renderSongPicker() {
    var host = $('#song-picker');
    if (!host) return;
    if (!state.songs.length) {
      state.recents = [];
      saveRecents();
      host.innerHTML = '<label class="picker-label">곡</label>'
        + '<span class="hint">아직 곡이 없습니다.</span>'
        + '<button class="btn primary add-song" id="btn-add-song">+ 새 곡 추가</button>';
      $('#btn-add-song').addEventListener('click', function () { openSongModal(); });
      return;
    }
    /* 전체 곡은 드롭다운, 아래 칩은 최근 고른 곡 최대 3개 */
    normalizeRecents();
    saveRecents();
    var select = '<select id="song-select" aria-label="곡 선택">' + state.songs.map(function (s) {
      return '<option value="' + esc(s.id) + '"' + (String(s.id) === String(state.currentSongId) ? ' selected' : '') + '>'
        + esc(s.title) + (s.original_key ? ' · ' + esc(s.original_key) : '') + '</option>';
    }).join('') + '</select>';
    var chips = '<div class="song-chips" id="song-chips">' + recentSongs().map(function (s) {
      return '<button class="song-chip' + (String(s.id) === String(state.currentSongId) ? ' active' : '') + '" data-song-id="' + esc(s.id) + '" title="' + esc(s.title) + '">'
        + '<b>' + (songOrderIndex(s.id) + 1) + '</b><span class="t">' + esc(shortTitle(s.title)) + '</span></button>';
    }).join('') + '</div>';
    host.innerHTML = '<label class="picker-label">곡</label>' + select
      + '<button class="btn primary add-song" id="btn-add-song">+ 새 곡 추가</button>'
      + '<button class="btn add-song" id="btn-add-midi" title=".mid 파일을 올리면 코드 차트를 자동으로 만들고 원곡 그대로 재생합니다">＋ .mid 가져오기</button>'
      + '<input type="file" id="jz-file-midi" accept=".mid,.midi,audio/midi" hidden>' + chips;
    $('#song-select').addEventListener('change', function () { loadSong(this.value); });
    $$('.song-chip', host).forEach(function (b) {
      b.addEventListener('click', function () { loadSong(b.dataset.songId); });
    });
    $('#btn-add-song').addEventListener('click', function () { openSongModal(); });
    var midiBtn = $('#btn-add-midi');
    if (midiBtn) midiBtn.addEventListener('click', function () { $('#jz-file-midi').click(); });
    var fileInput = $('#jz-file-midi');
    if (fileInput) fileInput.addEventListener('change', function () {
      if (this.files && this.files[0]) importMidiFile(this.files[0]);
      this.value = '';
    });
  }

  /* .mid 가져오기 — 파싱 → 코드 분석 → 저장 → 바로 열기 */
  function importMidiFile(file) {
    if (!JMIDI || !window.RGMMIDI) { toast('.mid 가져오기를 불러오지 못했습니다', 'err'); return; }
    var reader = new FileReader();
    reader.onload = function () {
      try {
        var parsed = window.RGMMIDI.decode(reader.result, { trim: true });
        var entry = JMIDI.buildSong(parsed, {
          title: file.name.replace(/\.(mid|midi)$/i, ''),
          artist: ''
        });
        if (!JMIDI.save(entry)) {
          toast('저장 공간이 부족합니다. 브라우저 저장소를 비운 뒤 다시 시도하세요.', 'err');
          return;
        }
        toast('‘' + entry.song.title + '’ · ' + entry.measures.length + '마디 · 코드 ' +
          entry.measures.reduce(function (a, m) { return a + m.chords.length; }, 0) + '개를 분석했습니다');
        refreshSongList().then(function () {
          loadSong(entry.song.id);
        });
      } catch (e) {
        console.error(e);
        toast('MIDI 를 읽지 못했습니다: ' + e.message, 'err');
      }
    };
    reader.onerror = function () { toast('파일을 읽지 못했습니다', 'err'); };
    reader.readAsArrayBuffer(file);
  }

  /** 곡 목록 다시 읽기 */
  function refreshSongList() {
    return Store.listSongs().then(function (rows) {
      state.songs = rows;
      renderSongPicker();
      return rows;
    });
  }

  function shortTitle(t) {
    var map = {
      'All The Things You Are': 'All The Things',
      'There Will Never Be Another You': 'Another You',
      'Stella by Starlight': 'Stella',
      'Fly Me to the Moon': 'Fly Me',
      'Autumn Leaves': 'Autumn Leaves',
      'Blue Bossa': 'Blue Bossa',
      'Misty': 'Misty',
      'Solar': 'Solar',
      'Satin Doll': 'Satin Doll',
      'Confirmation': 'Confirmation',
      'Oleo': 'Oleo',
      'Polka Dots and Moonbeams': 'Polka Dots',
      'Days of Wine and Roses': 'Wine & Roses',
      'I Will Wait For You': 'I Will Wait',
      'What Are You Doing the Rest of Your Life?': 'What Are You Doing',
      'Autumn in New York': 'Autumn in NY',
      'All of Me': 'All of Me',
      'Blue Monk': 'Blue Monk',
      "Billie's Bounce": "Billie's Bounce",
      "Now's the Time": "Now's the Time",
      'Take the "A" Train': 'A Train',
      'On Green Dolphin Street': 'Green Dolphin',
      'Summertime': 'Summertime',
      'So What': 'So What',
      'Impressions': 'Impressions',
      'Giant Steps': 'Giant Steps',
      'Nardis': 'Nardis',
      'Black Orpheus': 'Black Orpheus',
      'The Girl from Ipanema': 'Ipanema',
      'Wave': 'Wave',
      'Recorda Me': 'Recorda Me',
      'Alone Together': 'Alone Together',
      'Have You Met Miss Jones?': 'Miss Jones',
      'Just Friends': 'Just Friends',
      'My Funny Valentine': 'My Funny'
    };
    return map[t] || t;
  }

  function openSongModal(opts) {
    var host = $('#modal-host');
    if (!host) return;
    var editing = !!(opts && opts.mode === 'edit') && state.song && state.song.id != null;
    var chartText = editing ? chartTextFromState() : '';
    var s = editing ? (state.song || {}) : {};
    var heading = editing ? '곡 수정' : '새 곡 추가';
    var action = editing ? '수정 저장' : '곡 추가';
    host.innerHTML = ''
      + '<div class="modal-backdrop">'
      + '<div class="modal-card" role="dialog" aria-modal="true" aria-label="' + heading + '">'
      + '<div class="modal-head"><h3>' + heading + '</h3><button class="modal-x" data-close="1" aria-label="닫기">✕</button></div>'
      + '<div class="modal-body">'
      + '<div class="field"><label for="ns-title">제목 *</label><input id="ns-title" type="text" placeholder="예: Softly as in a Morning Sunrise" value="' + esc(s.title || '') + '"></div>'
      + '<div class="form-2col">'
      + '<div class="field"><label for="ns-key">키</label><input id="ns-key" type="text" placeholder="예: C Minor" value="' + esc(s.original_key || '') + '"></div>'
      + '<div class="field"><label for="ns-tempo">템포 (BPM)</label><input id="ns-tempo" type="number" value="' + esc(s.tempo_bpm || 120) + '" min="40" max="300"></div>'
      + '</div>'
      + '<div class="field"><label for="ns-chart">코드 차트 *</label>'
      + '<textarea id="ns-chart" spellcheck="false" placeholder="[A]\nDm7 | G7 | Cmaj7 | Cmaj7\n[ B ]\nAm7 | D7 | Gmaj7 | Gmaj7">' + esc(chartText) + '</textarea>'
      + '<div class="hint">[섹션]으로 구역을 나누고, <b>|</b> 로 마디를 구분합니다. 한 마디에 코드 2개는 <b>Dm7 G7</b> 처럼 띄어 쓰세요.</div></div>'
      + '<div id="ns-msg" class="form-msg"></div>'
      + (editing ? '<div class="hint">저장하면 차트·마디·코드가 다시 분석되어 바로 반영됩니다.</div>' : '')
      + '</div>'
      + '<div class="modal-actions"><button class="btn" data-close="1">취소</button><button class="btn primary" id="ns-save">' + action + '</button></div>'
      + '</div></div>';
    state.songModalMode = editing ? 'edit' : 'create';
    $$('[data-close]', host).forEach(function (b) { b.addEventListener('click', closeModal); });
    host.querySelector('.modal-backdrop').addEventListener('click', function (e) {
      if (e.target === e.currentTarget) closeModal();
    });
    document.addEventListener('keydown', modalEsc);
    $('#ns-save').addEventListener('click', saveSongForm);
    setTimeout(function () { var t = $('#ns-title'); if (t) t.focus(); }, 30);
  }

  /** 현재 화면의 섹션·마디·코드를 다시 리드시트 텍스트로 만든다 (수정 모달 채우기용) */
  function chartTextFromState() {
    if (!state.measures.length) return '';
    var codes = [];
    (state.sections || []).forEach(function (s) { if (s && s.code && codes.indexOf(s.code) === -1) codes.push(s.code); });
    state.measures.forEach(function (m) { if (m.section && codes.indexOf(m.section) === -1) codes.push(m.section); });
    var lines = [];
    codes.forEach(function (code) {
      var bars = state.measures.filter(function (m) { return m.section === code; });
      if (!bars.length) return;
      lines.push('[' + code + ']');
      var row = [];
      bars.forEach(function (m) {
        var symbols = (m.chords || []).map(function (c) { return c.symbol; });
        if (!symbols.length) {
          symbols = String(m.chords_text || '').split(/[\s,]+/).filter(Boolean);
        }
        if (!symbols.length) return;
        row.push(symbols.join(' '));
        if (row.length === 4) { lines.push(row.join(' | ')); row = []; }
      });
      if (row.length) lines.push(row.join(' | '));
    });
    return lines.join('\n');
  }

  function modalEsc(e) { if (e.key === 'Escape') closeModal(); }

  function closeModal() {
    var host = $('#modal-host');
    if (host) host.innerHTML = '';
    document.removeEventListener('keydown', modalEsc);
  }

  function saveSongForm() {
    var title = $('#ns-title').value.trim();
    var chart = $('#ns-chart').value;
    var msg = $('#ns-msg');
    if (!title) { msg.textContent = '곡 제목을 입력하세요.'; return; }
    if (!chart.trim()) { msg.textContent = '코드 차트를 입력하세요.'; return; }
    var editing = state.songModalMode === 'edit';
    var data = {
      title: title,
      original_key: $('#ns-key').value.trim(),
      tempo_bpm: Number($('#ns-tempo').value) || 120,
      meter: '4/4',
      difficulty: '중급',
      chart_text: chart
    };
    var btn = $('#ns-save');
    btn.disabled = true;
    msg.textContent = '저장 중…';
    Store.saveSong(data, editing ? state.currentSongId : null).then(function (id) {
      return Store.listSongs().then(function (songs) {
        state.songs = songs;
        closeModal();
        renderSongPicker();
        return loadSong(id, { remember: !editing }).then(function () {
          toast((editing ? '곡을 수정했습니다: ' : '곡을 추가했습니다: ') + title, 'ok');
        });
      });
    }).catch(function (e) {
      msg.textContent = '저장 실패: ' + e.message;
      btn.disabled = false;
    });
  }

  /** 현재 곡 삭제 → 목록에서 다음 곡(없으면 이전 곡)으로 전환 */
  function deleteCurrentSong() {
    var s = currentSongMeta();
    if (!s || s.id == null) { toast('삭제할 곡이 없습니다.', 'err'); return; }
    var id = s.id;
    var title = s.title || '이 곡';
    var idx = state.songs.map(function (x) { return String(x.id); }).indexOf(String(id));
    if (!confirm('「' + title + '」 곡을 삭제할까요?\n\n코드 차트·마디·릭 연결이 함께 삭제되며 되돌릴 수 없습니다.')) return;
    Store.deleteSong(id).then(function () {
      return Store.listSongs().then(function (songs) {
        state.songs = songs;
        forgetRecent(id);
        renderSongPicker();
        if (!songs.length) {
          emptySongView();
          toast('곡을 삭제했습니다: ' + title, 'ok');
          return;
        }
        var next = songs[Math.min(Math.max(idx, 0), songs.length - 1)];
        loadSong(next.id, { remember: false }).then(function () {
          toast('곡을 삭제했습니다: ' + title, 'ok');
        });
      });
    }).catch(function (e) {
      toast('삭제 실패: ' + e.message, 'err');
    });
  }

  function emptySongView() {
    state.currentSongId = null;
    state.song = null;
    state.sections = [];
    state.measures = [];
    state.selectedMeasure = null;
    renderSongPicker();
    renderSongHead();
    renderChart();
    renderPanel();
  }

  /* ================================================================
   * 5. 차트
   * ============================================================== */
  function loadSong(id, opts) {
    return Store.getSong(id).then(function (data) {
      state.currentSongId = id;
      state.song = data.song;
      state.sections = data.sections || [];
      state.measures = (data.measures || []).map(normalizeMeasure);
      state.tempo = state.song.tempo_bpm || 120;
      /* 곡을 바꾸면 항상 원키(0)로, 원곡 MIDI 가 있으면 원곡 재생으로 시작한다 */
      state.transpose = 0;
      state.midiMode = 'midi';
      /* 백킹 트랙: 곡을 바꾸면 전체 구간으로, 그루브는 곡에 맞는 기본값 */
      stopBacking();
      if (!state.song.from_midi) destroyMidiPlayer();
      state.backing.from = 1;
      state.backing.to = state.measures.length || 1;
      state.backing.section = '';
      state.backing.groove = recommendGroove();
      /* 직접 고른 곡만 최근 목록 맨 앞으로 (앱을 열 때의 자동 선택은 순서를 바꾸지 않는다) */
      if (!opts || opts.remember !== false) pushRecent(id);
      var tempoInput = $('#global-tempo');
      if (tempoInput) tempoInput.value = state.tempo;
      var tempoLabel = $('#tempo-label');
      if (tempoLabel) tempoLabel.textContent = state.tempo;
      state.selectedMeasure = null;
      renderSongPicker();
      renderSongHead();
      renderChart();
      renderBackingBar();
      renderPanel();
      /* 곡을 열거나 바꿀 때는 자동 스크롤하지 않는다 (모바일에서 화면이 아래로 튀던 문제) */
      if (state.measures.length) selectMeasure(state.measures[0].number, { scroll: false });
      return data;
    }).catch(function (e) {
      toast('곡을 불러오지 못했습니다: ' + e.message, 'err');
      showBanner({ error: e.message, hints: ['sql/schema.sql → sql/seed_attya.sql → sql/seed_standards.sql 순서로 가져왔는지 확인하세요.'] });
    });
  }

  function renderSongHead() {
    var host = $('#song-head');
    if (!host) return;
    var s = state.song;
    if (!s || s.id == null) {
      host.innerHTML = '<div class="song-title-wrap"><div class="song-title">곡을 추가해 주세요</div>'
        + '<div class="song-sub">아래 [+ 새 곡 추가]에서 코드 차트를 붙여넣으면 마디·화성이 자동으로 분석됩니다.</div></div>';
      return;
    }
    var title = s.title || '재즈 스탠다드';
    var baseKey = transposeBaseKey();
    var shownKey = tKey(baseKey);
    host.innerHTML = ''
      + '<div class="song-title-wrap"><div class="song-title">' + esc(title) + '</div>'
      + '<div class="song-sub">' + esc(s.composer || '')
      + (s.song_form ? ' · ' + esc(s.song_form) : '') + '</div></div>'
      + '<div class="chips">'
      + (shownKey ? '<span class="chip amber" title="원키: ' + esc(baseKey) + '">' + esc(shownKey) + '</span>' : '')
      + '<span class="chip">' + esc(s.tempo_bpm || 120) + ' BPM</span>'
      + '<span class="chip">' + state.measures.length + '마디</span>'
      + '</div>'
      + transposeControlHtml()
      + '<div class="song-actions">'
      + '<button class="btn small" id="btn-edit-song" title="이 곡의 제목·키·템포·코드 차트를 고칩니다">✏️ 곡 수정</button>'
      + '<button class="btn small danger" id="btn-delete-song" title="이 곡을 삭제합니다">🗑 삭제</button>'
      + '</div>';
    bindTransposeControl(host);
    var edit = $('#btn-edit-song');
    if (edit) edit.addEventListener('click', function () { openSongModal({ mode: 'edit' }); });
    var del = $('#btn-delete-song');
    if (del) del.addEventListener('click', deleteCurrentSong);
  }

  /* ---------------------------------------------------------------
   * 키 이조 컨트롤 (-6 ~ +6 반음)
   * ------------------------------------------------------------- */
  function transposeControlHtml() {
    var s = semis();
    var keyText = tKey(transposeBaseKey());
    var offText = s === 0 ? '원키' : (s > 0 ? '+' + s : String(s)) + '반음';
    return '<div class="transpose" role="group" aria-label="키 이조 (반음 단위)">'
      + '<button class="tp-step" type="button" data-tp="down" aria-label="반음 내리기" title="반음 내리기"'
      + (s <= -6 ? ' disabled' : '') + '>−</button>'
      + '<div class="tp-read">'
      + '<b class="tp-key" data-tp-key>' + esc(keyText || '원키') + '</b>'
      + '<span class="tp-off">' + esc(offText) + '</span>'
      + '</div>'
      + '<button class="tp-step" type="button" data-tp="up" aria-label="반음 올리기" title="반음 올리기"'
      + (s >= 6 ? ' disabled' : '') + '>+</button>'
      + '<button class="tp-reset" type="button" data-tp="reset" title="원키로 되돌리기"'
      + (s === 0 ? ' disabled' : '') + '>원키</button>'
      + '</div>';
  }

  function bindTransposeControl(host) {
    $$('[data-tp]', host).forEach(function (b) {
      b.addEventListener('click', function () {
        if (b.disabled) return;
        var act = b.dataset.tp;
        setTranspose(act === 'reset' ? 0 : semis() + (act === 'up' ? 1 : -1));
      });
    });
  }

  /** 반음 수를 바꾸고 화면 전체(헤더·차트·마디 패널)를 다시 그린다 */
  function setTranspose(value) {
    var next = Math.max(-6, Math.min(6, Math.round(Number(value) || 0)));
    if (next === semis()) return;
    var keepBar = null;
    if (state.backing.playing) {
      var info = BK ? BK.positionInfo() : null;
      if (info && info.barNumber) keepBar = info.barNumber;
    }
    state.transpose = next;
    renderSongHead();
    renderChart();
    renderPanel();
    if (keepBar) startBacking(keepBar);
    if (!state.measures.length) return;
    $$('.measure').forEach(function (cell) {
      cell.classList.toggle('selected', Number(cell.dataset.measure) === Number(state.selectedMeasure));
    });
  }

  function sectionRange(section) {
    var nums = state.measures.filter(function (m) { return m.section === section.code; }).map(function (m) { return m.number; });
    if (!nums.length) return '';
    return Math.min.apply(null, nums) + '–' + Math.max.apply(null, nums);
  }

  function renderChart() {
    var host = $('#chart');
    if (!host) return;
    host.innerHTML = '';
    var sections = state.sections && state.sections.length ? state.sections : deriveSections();
    sections.forEach(function (sec) {
      var block = el('div', 'section-block');
      var head = el('div', 'section-head');
      head.innerHTML = '<span class="section-code">' + esc(sec.code) + '</span>'
        + '<span class="section-key">' + esc(tKey(sec.key_center || '')) + '</span>'
        + '<span class="section-note">' + esc(sectionRange(sec)) + '마디</span>';
      block.appendChild(head);
      var grid = el('div', 'measures');
      state.measures.filter(function (m) { return m.section === sec.code; }).forEach(function (m) {
        var cell = el('div', 'measure');
        cell.dataset.measure = m.number;
        cell.setAttribute('role', 'button');
        cell.setAttribute('tabindex', '0');
        var chordsHtml = m.chords.map(function (c) { return measureChordHtml(tChord(c), m); }).join('');
        cell.innerHTML = '<div class="m-top"><span class="m-no">' + m.number + '</span>'
          + measureTagHtml(m, sec) + '</div>'
          + '<div class="m-chords">' + chordsHtml + '</div>';
        cell.addEventListener('click', function () { selectMeasure(m.number); });
        cell.addEventListener('keydown', function (e) {
          if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); selectMeasure(m.number); }
        });
        grid.appendChild(cell);
      });
      block.appendChild(grid);
      host.appendChild(block);
    });
  }

  /* ---------------------------------------------------------------
   * 마디 카드용 연주 정보 (스케일 · 가이드톤 · 텐션 · 역할 배지)
   * ------------------------------------------------------------- */
  var ROLE_WORDS = [
    ['턴어라운드', '턴어라운드'],
    ['세컨더리 ii', '세컨더리 ii'],
    ['세컨더리 도미넌트', '세컨더리 V'],
    ['패싱', '패싱'],
    ['토닉 대리', '대리'],
    ['토닉 마이너', '토닉'],
    ['새 토닉', '토닉'],
    ['토닉', '토닉'],
    ['서브도미넌트 마이너', '서브돔'],
    ['서브도미넌트', '서브돔'],
    ['도미넌트', '도미넌트'],
    ['컬러', '컬러']
  ];
  var ROLE_KIND = {
    '토닉': 'tonic', '대리': 'tonic',
    '도미넌트': 'dom', '세컨더리 V': 'dom', '세컨더리 ii': 'dom', '턴어라운드': 'dom',
    '서브돔': 'sub', '패싱': 'pass', '컬러': 'color'
  };

  function isDominantQuality(q) { return q === '7' || q === '7alt' || q === '7#5'; }

  /** 한 마디에 ii–V(–I)가 통째로 들어있는지 */
  function progressionTag(chords) {
    if (chords.length < 2 || chords.length > 3) return '';
    var r0 = String(chords[0].roman || '');
    var r1 = String(chords[1].roman || '');
    if (!/^ii/.test(r0) || !/^V/.test(r1)) return '';
    var q0 = JGA.parseChord(chords[0].symbol).quality;
    var q1 = JGA.parseChord(chords[1].symbol).quality;
    if (q0 !== 'm7' && q0 !== 'm7b5') return '';
    if (!isDominantQuality(q1)) return '';
    if (chords.length === 3 && /^I(maj7)?\b|^i/.test(String(chords[2].roman || ''))) return 'ii–V–I';
    return 'ii–V';
  }

  function roleWord(chord) {
    var fn = String(chord.function_label || '');
    for (var i = 0; i < ROLE_WORDS.length; i++) {
      if (fn.indexOf(ROLE_WORDS[i][0]) !== -1) return ROLE_WORDS[i][1];
    }
    return '';
  }

  /** 마디 상단 배지: 진행/역할 + 조바꿈 표시 */
  function measureTagHtml(m, section) {
    var chords = m.chords || [];
    if (!chords.length) return '';
    var tags = [];
    var prog = progressionTag(chords);
    if (prog) {
      tags.push({ text: prog, kind: 'prog' });
    } else {
      var role = roleWord(chords[0]) || '컬러';
      tags.push({ text: role, kind: ROLE_KIND[role] || 'color' });
    }
    /* 이 마디 안에서 키가 넘어가는 경우만 전조 배지 (조성 추정 오차로 생기는 소음 방지) */
    if (m.key_center && String(m.key_center).indexOf('→') !== -1) {
      tags.push({ text: '전조', kind: 'mod' });
    }
    return '<span class="m-tags">' + tags.slice(0, 2).map(function (t) {
      return '<span class="m-tag ' + t.kind + '">' + esc(t.text) + '</span>';
    }).join('') + '</span>';
  }

  function measureChordHtml(c, m) {
    var pi = null;
    try {
      pi = JGA.practiceInfo(c.symbol, {
        scale: c.scale, scale_alt: c.scale_alt, scale_notes: c.scale_notes,
        guide_tones: c.guide_tones, roman: c.roman
      });
    } catch (e) { pi = null; }
    if (!pi) {
      return '<div class="m-chord-block"><div class="m-chord">' + esc(c.symbol) + '</div>'
        + (c.roman ? '<div class="m-roman">' + esc(c.roman) + '</div>' : '') + '</div>';
    }
    var guide = pi.guide_tones.map(function (g) {
      return '<span class="pi g"><i>' + esc(g.label) + '</i>' + esc(g.note) + '</span>';
    }).join('');
    var tens = pi.tensions.map(function (t) {
      return '<span class="pi t"><i>' + esc(t.label) + '</i>' + esc(t.note) + '</span>';
    }).join('');
    return '<div class="m-chord-block">'
      + '<div class="m-chord">' + esc(c.symbol) + '</div>'
      + '<div class="m-meta">'
      + (c.roman ? '<span class="m-roman">' + esc(c.roman) + '</span>' : '')
      + '<span class="m-scale" title="' + esc(pi.scale_alt || pi.scale) + '">' + esc(pi.scale_short) + '</span>'
      + '</div>'
      + '<div class="m-info"><span class="lb">가이드</span>' + guide + '</div>'
      + '<div class="m-info"><span class="lb">텐션</span>' + tens + '</div>'
      + '</div>';
  }

  function deriveSections() {
    var codes = [];
    state.measures.forEach(function (m) { if (codes.indexOf(m.section) === -1) codes.push(m.section); });
    return codes.map(function (code) {
      var first = state.measures.filter(function (m) { return m.section === code; })[0];
      return { code: code, key_center: first ? first.key_center : '' };
    });
  }

  /* ================================================================
   * 6. 마디 패널
   * ============================================================== */
  function selectMeasure(number, options) {
    if (state.midi && state.midi.player && state.midi.player.playing && state.song && state.song.from_midi) {
      state.midi.player.seek(midiMeasureStart(Number(number) || 1));
    }
    var opts = options || {};
    state.selectedMeasure = number;
    state.selectedChord = 0;
    var m = currentMeasure();
    var firstChord = m && m.chords[0];
    state.selectedVoicing = firstChord ? preferredVoicing(voicingsFor(tSymbol(firstChord.symbol)), tText(m.voicing_hint), tSymbol(firstChord.symbol)) : 0;
    $$('.measure').forEach(function (c) { c.classList.toggle('selected', Number(c.dataset.measure) === Number(number)); });
    renderPanel();
    /* 사용자가 마디를 직접 눌렀을 때만 모바일에서 패널로 안내한다 */
    if (opts.scroll !== false && window.innerWidth <= 1180) {
      var panel = $('#measure-panel');
      if (panel && panel.scrollIntoView) {
        try { panel.scrollIntoView({ behavior: 'smooth', block: 'start' }); } catch (e) {}
      }
    }
  }

  function currentMeasure() {
    return state.measures.filter(function (m) { return Number(m.number) === Number(state.selectedMeasure); })[0];
  }

  function renderPanel() {
    var panel = $('#measure-panel');
    if (!panel) return;
    var m = currentMeasure();
    if (!m) {
      panel.innerHTML = '<div class="panel-empty"><span class="big">🎸</span>마디를 눌러주세요.</div>';
      return;
    }
    var chords = (m.chords || []).map(tChord);
    var chord = chords[state.selectedChord] || chords[0];
    var html = '';
    html += '<div class="panel-head"><h3>마디 ' + m.number + '</h3>'
      + '<span class="chip">' + esc(m.section) + '</span>'
      + (m.key_center ? '<span class="chip amber">' + esc(tKey(m.key_center)) + '</span>' : '')
      + '</div><div class="panel-body">';

    if (m.analysis) html += '<div class="desc-box panel-analysis">' + esc(tText(m.analysis)) + '</div>';

    if (chords.length > 1) {
      html += '<div class="chord-switch">' + chords.map(function (c, i) {
        return '<button class="' + (i === state.selectedChord ? 'active' : '') + '" data-chord-index="' + i + '">'
          + esc(c.symbol) + (c.roman ? ' <span>' + esc(c.roman) + '</span>' : '') + '</button>';
      }).join('') + '</div>';
    }

    if (chord) {
      var pInfo = null;
      try {
        pInfo = JGA.practiceInfo(chord.symbol, {
          scale: chord.scale, scale_alt: chord.scale_alt, scale_notes: chord.scale_notes,
          guide_tones: chord.guide_tones, roman: chord.roman
        });
      } catch (e) { pInfo = null; }
      html += '<div class="chord-card active">'
        + '<div class="chord-top"><span class="chord-symbol">' + esc(chord.symbol) + '</span>'
        + (chord.roman ? '<span class="chord-roman">' + esc(chord.roman) + '</span>' : '')
        + (chord.function_label ? '<span class="chord-fn">' + esc(chord.function_label) + '</span></div>' : '</div>')
        + '<div class="chord-row"><span class="label">스케일</span><b>' + esc(chord.scale || '') + '</b>'
        + (chord.scale_alt ? '<span class="chord-alt">' + esc(chord.scale_alt) + '</span>' : '') + '</div>'
        + '<div class="scale-notes">' + ((pInfo ? pInfo.scale_notes : chord.scale_notes) || []).map(function (n) { return '<span class="scale-note">' + esc(n) + '</span>'; }).join('') + '</div>'
        + '<div class="chord-row"><span class="label">가이드톤</span>'
        + (pInfo ? pInfo.guide_tones.map(function (g) { return g.note; }) : (chord.guide_tones || [])).map(function (n) { return '<span class="guide-note">' + esc(n) + '</span>'; }).join('')
        + '<span class="label" style="margin-left:6px">코드톤</span><span>' + esc(chordChordTones(chord).join(' · ')) + '</span></div>'
        + (pInfo ? '<div class="chord-row"><span class="label">추천 텐션</span>'
          + pInfo.tensions.map(function (t) { return '<span class="tension-note"><i>' + esc(t.label) + '</i>' + esc(t.note) + '</span>'; }).join('') + '</div>' : '')
        + '</div>';

      var vs = voicingsFor(chord.symbol);
      if (state.selectedVoicing >= vs.length) state.selectedVoicing = 0;
      var v = vs[state.selectedVoicing];      html += '<div class="block-title">보이싱 <span class="sub">' + esc(chord.symbol) + '</span><span class="line"></span></div>';
      if (vs.length) {
        html += '<div class="voicing-tabs">' + vs.map(function (x, i) {
          return '<button data-voicing="' + i + '" class="' + (i === state.selectedVoicing ? 'active' : '') + '">' + esc(x.label) + '</button>';
        }).join('') + '</div>'
          + '<div class="voicing-stage" id="voicing-stage"></div>'
          + '<div class="voicing-notes">' + (v ? v.notes.map(function (n) {
            return '<span>' + esc(n) + '</span>';
          }).join('') : '') + '</div>'
          + '<div class="voicing-actions">'
          + '<button class="btn small primary" data-act="strum">▶ 스트럼</button>'
          + '<button class="btn small" data-act="arpeggio">아르페지오</button>'
          + '</div>';
      } else {
        html += '<div class="desc-box">이 코드의 기본 보이싱이 없습니다.</div>';
      }
    }

    html += '<div class="block-title">스케일 지판 · CAGED <span class="sub">' + esc((chord && chord.scale) || '') + '</span><span class="line"></span></div>'
      + '<div id="caged-block" class="caged-block"></div>';

    html += '<div class="block-title">어울리는 릭 <span class="line"></span></div>'
      + '<div id="measure-licks" class="lick-list"></div>'
      + '<div id="lick-host" class="lick-detail"></div>';
    html += '</div>';
    panel.innerHTML = html;

    $$('[data-chord-index]', panel).forEach(function (btn) {
      btn.addEventListener('click', function () {
        state.selectedChord = Number(btn.dataset.chordIndex);
        var mc = chords[state.selectedChord];
        state.selectedVoicing = mc ? preferredVoicing(voicingsFor(mc.symbol), tText(m.voicing_hint), mc.symbol) : 0;
        renderPanel();
      });
    });
    $$('[data-voicing]', panel).forEach(function (btn) {
      btn.addEventListener('click', function () { state.selectedVoicing = Number(btn.dataset.voicing); renderPanel(); });
    });
    if (chord && v) {
      var stage = $('#voicing-stage');
      if (stage) JGA.renderChordDiagram(stage, { voicing: v, chord: chord.symbol });
      $$('[data-act]', panel).forEach(function (btn) {
        btn.addEventListener('click', function () {
          var vv = vs[state.selectedVoicing];
          if (!vv) return;
          if (btn.dataset.act === 'strum') {
            A.strum(voicingFreqs(vv), null, { direction: 'down', dur: 1.4 });
            btn.classList.add('is-playing');
            setTimeout(function () { btn.classList.remove('is-playing'); }, 700);
          } else {
            A.arpeggio(voicingFreqs(vv));
          }
        });
      });
    }
    loadMeasureLicks(m, chord);
    renderCagedBlock(chord);
  }

  /* ---------------------------------------------------------------
   * 스케일 지판 · CAGED 포지션 오버레이 (마디 패널)
   * ------------------------------------------------------------- */
  var CAGED_POSITIONS = [
    { key: 'all', label: '전체 0-15F', from: 0, to: 15 },
    { key: 'p1', label: '포지션 1 (0-4F)', from: 0, to: 4 },
    { key: 'p2', label: '포지션 2 (3-7F)', from: 3, to: 7 },
    { key: 'p3', label: '포지션 3 (5-9F)', from: 5, to: 9 },
    { key: 'p4', label: '포지션 4 (7-12F)', from: 7, to: 12 },
    { key: 'p5', label: '포지션 5 (10-15F)', from: 10, to: 15 }
  ];
  var DEGREE_LABELS = { 0: 'R', 1: 'b9', 2: '9', 3: 'b3', 4: '3', 5: '11', 6: '#11', 7: '5', 8: 'b13', 9: '13', 10: 'b7', 11: '7' };

  /** 현재 코드의 스케일·가이드톤·코드톤을 6줄 지판 위 점으로 */
  function scaleDots(chord, from, to) {
    if (!chord) return [];
    var pInfo = null;
    try {
      pInfo = JGA.practiceInfo(chord.symbol, {
        scale: chord.scale, scale_alt: chord.scale_alt, scale_notes: chord.scale_notes,
        guide_tones: chord.guide_tones, roman: chord.roman
      });
    } catch (e) { pInfo = null; }
    if (!pInfo) return [];
    var rootPc = JGA.pc(pInfo.symbol ? JGA.parseChord(pInfo.symbol).root : 'C');
    var scalePcs = {};
    (pInfo.scale_notes || []).forEach(function (n) { scalePcs[JGA.pc(n)] = n; });
    var guidePcs = {};
    (pInfo.guide_tones || []).forEach(function (g) { guidePcs[JGA.pc(g.note)] = g.label; });
    var dots = [];
    for (var s = 1; s <= 6; s++) {
      for (var fret = from; fret <= to; fret++) {
        var midi = JGA.OPEN_STRINGS[s] + fret;
        var p = ((midi % 12) + 12) % 12;
        if (scalePcs[p] == null) continue;
        var rel = ((p - rootPc) % 12 + 12) % 12;
        var cls = rel === 0 ? 'root' : (guidePcs[p] ? 'guide' : 'scale');
        dots.push({ s: s, fret: fret, midi: midi, label: scalePcs[p], degree: DEGREE_LABELS[rel] || '', cls: cls });
      }
    }
    return dots;
  }

  function renderCagedBlock(chord) {
    var host = $('#caged-block');
    if (!host) return;
    if (!chord) { host.innerHTML = ''; return; }
    var c = state.caged;
    host.innerHTML = '<div class="caged-bar">' + CAGED_POSITIONS.map(function (p) {
      return '<button type="button" class="caged-btn' + (c.pos === p.key ? ' active' : '') + '" data-caged="' + p.key + '">' + p.label + '</button>';
    }).join('') + '</div>'
      + '<div class="caged-sub"><span class="caged-legend">'
      + '<span class="lg root">R</span>루트 <span class="lg guide">3·7</span>가이드톤 <span class="lg scale">S</span>스케일음</span>'
      + '<span class="caged-label">표기</span>'
      + '<button type="button" class="caged-lbl' + (c.label === 'name' ? ' active' : '') + '" data-caged-label="name">음이름</button>'
      + '<button type="button" class="caged-lbl' + (c.label === 'degree' ? ' active' : '') + '" data-caged-label="degree">도수</button>'
      + '</div>'
      + '<div class="scale-neck-scroll"><div class="scale-neck" id="scale-neck"></div></div>'
      + '<div class="hint scale-hint">지판의 음을 누르면 소리가 납니다 · 키 이조와 함께 움직입니다</div>';
    paintScaleNeck(chord);
    $$('[data-caged]', host).forEach(function (btn) {
      btn.addEventListener('click', function () { state.caged.pos = btn.dataset.caged; renderCagedBlock(chord); });
    });
    $$('[data-caged-label]', host).forEach(function (btn) {
      btn.addEventListener('click', function () { state.caged.label = btn.dataset.cagedLabel; renderCagedBlock(chord); });
    });
    var neck = $('#scale-neck', host);
    if (neck) {
      neck.addEventListener('click', function (e) {
        var g = e.target && e.target.closest ? e.target.closest('[data-midi]') : null;
        if (!g || !g.dataset.midi) return;
        var midi = Number(g.dataset.midi);
        A.pluck(freqOfMidi(midi), null, 0.9, 0.32);
        $$('.full-neck-dot-g.flash', neck).forEach(function (x) { x.classList.remove('flash'); });
        g.classList.add('flash');
        setTimeout(function () { g.classList.remove('flash'); }, 550);
      });
    }
  }

  function paintScaleNeck(chord) {
    var host = $('#scale-neck');
    if (!host) return;
    var pos = CAGED_POSITIONS.filter(function (p) { return p.key === state.caged.pos; })[0] || CAGED_POSITIONS[0];
    var dots = scaleDots(chord, pos.from, pos.to);
    host.classList.toggle('is-wide', pos.key === 'all');
    JGA.renderFullNeck(host, {
      from: pos.from, to: pos.to, notes: dots,
      labelMode: state.caged.label,
      width: pos.key === "all" ? 1020 : 440
    });
  }

  function chordChordTones(chord) {
    if (chord.chord_tones && chord.chord_tones.length) return chord.chord_tones;
    return JGA.chordTones(chord.symbol).map(function (t) { return t.name + '(' + t.interval + ')'; });
  }

  function loadMeasureLicks(m, chord) {
    var host = $('#measure-licks');
    if (!host) return;
    var existing = (m.licks || []).slice();
    if (existing.length) { renderLickList(host, existing, m); return; }
    var chords = m.chords.map(function (c) { return c.symbol; });
    Store.analyze(chords, m.key_center).then(function (res) {
      var list = (res.licks || []).map(function (l) {
        return { id: l.id, title: l.title, pattern: l.pattern, difficulty: l.difficulty };
      });
      if (!list.length) {
        host.innerHTML = '<div class="desc-box">이 마디에 맞는 릭이 아직 없습니다. [② 릭 악보 만들기]에서 직접 만들어 보세요.</div>';
        return;
      }
      renderLickList(host, list, m);
    }).catch(function () {
      host.innerHTML = '<div class="desc-box">릭을 불러오지 못했습니다.</div>';
    });
  }

  function renderLickList(host, licks, measure) {
    host.innerHTML = licks.map(function (l) {
      return '<div class="lick-item" data-lick="' + esc(l.id) + '">'
        + '<div><div class="li-title">' + esc(l.title) + ' <span class="diff ' + esc(l.difficulty || '') + '">' + esc(l.difficulty || '') + '</span></div>'
        + '<div class="li-meta">' + esc(l.pattern || '') + '</div></div>'
        + '<div class="li-play">▶</div></div>';
    }).join('');
    $$('[data-lick]', host).forEach(function (item) {
      item.addEventListener('click', function () {
        $$('[data-lick]', host).forEach(function (x) { x.classList.remove('active'); });
        item.classList.add('active');
        openLick(item.dataset.lick, $('#lick-host'), { measure: measure, semitones: semis() });
      });
      var play = item.querySelector('.li-play');
      if (play) {
        play.addEventListener('click', function (e) {
          e.stopPropagation();
          quickPlay(item.dataset.lick, semis(), measure);
        });
      }
    });
  }

  /**
   * 마디에 맞춘 릭 이조 계산.
   *   릭은 자기 조(예: C Major)로 만들어져 있어, 다른 조의 마디에서 그냥 틀면
   *   반음~트라이톤이 어긋난다. 마디의 첫 코드와 릭의 첫 코드(없으면 조)를 맞춰
   *   몇 반음 옮겨야 하는지 계산한다. (기본 데이터는 건드리지 않는 표시/재생용)
   */
  function keyRootOf(center, pickLast) {
    var text = String(center || '');
    if (!text) return '';
    var parts = text.split('→');
    var part = pickLast ? parts[parts.length - 1] : parts[0];
    var m = /([A-G][#b]?)/.exec(part);
    return m ? m[1] : '';
  }

  function lickFitOffset(lick, measure) {
    if (!lick || !measure) return 0;
    var mChords = (measure.chords || []).map(function (c) { return c.symbol; }).filter(Boolean);
    var lChords = [];
    (lick.notes || []).forEach(function (n) {
      if (n.chord && lChords[lChords.length - 1] !== n.chord) lChords.push(n.chord);
    });
    function norm(d) { d = ((d % 12) + 12) % 12; return d > 6 ? d - 12 : d; }
    if (mChords.length && lChords.length) {
      var d1 = norm(JGA.pc(mChords[0]) - JGA.pc(lChords[0]));
      if (mChords.length > 1 && lChords.length > 1) {
        var d2 = norm(JGA.pc(mChords[1]) - JGA.pc(lChords[1]));
        if (d1 === d2) return d1;                 // 두 코드가 같은 간격으로 맞으면 신뢰
      }
      if (d1 === 0) return 0;
      // 코드가 하나뿐이거나 두 번째가 어긋나면 조성 기준으로 다시 확인
      var mk = keyRootOf(measure.key_center || songKeyCenter(), true);
      var lk = keyRootOf(lick.key_center || '', false);
      if (mk && lk && norm(JGA.pc(mk) - JGA.pc(lk)) === d1) return d1;
      return d1;
    }
    var mk2 = keyRootOf(measure.key_center || songKeyCenter(), true);
    var lk2 = keyRootOf(lick.key_center || '', false);
    if (mk2 && lk2) return norm(JGA.pc(mk2) - JGA.pc(lk2));
    return 0;
  }

  function songKeyCenter() {
    var s = state.song || {};
    if (s.original_key) return s.original_key;
    var sec = (state.sections || [])[0];
    return (sec && sec.key_center) || '';
  }

  function offsetLabel(fit) {
    if (!fit) return '';
    return '마디 키에 맞춰 ' + (fit > 0 ? '+' : '') + fit + '반음';
  }

  function quickPlay(lickId, steps, measure) {
    Store.getLick(lickId).then(function (lick) {
      var fit = lickFitOffset(lick, measure);
      var total = (steps || 0) + fit;
      var played = transposeLick(lick, total);
      A.playLick(played, { bpm: played.tempo_bpm, chordVoicings: buildChordVoicings(played), metronome: state.metronomeOn });
      toast('▶ ' + played.title + ' (' + played.tempo_bpm + ' BPM)'
        + (total ? ' · ' + (total > 0 ? '+' : '') + total + '반음' : '')
        + (fit ? ' (' + offsetLabel(fit) + ')' : ''), 'ok');
    }).catch(function (e) { toast(e.message, 'err'); });
  }

  function buildChordVoicings(lick) {
    var map = {};
    var syms = {};
    (lick.notes || []).forEach(function (n) { if (n.chord) syms[n.chord] = true; });
    Object.keys(syms).forEach(function (sym) {
      var vs = voicingsFor(sym);
      if (vs.length) map[sym] = vs[0];
    });
    return map;
  }

  /* ================================================================
   * 7-2. 백킹 트랙 (iReal Pro 스타일 자동 반주)
   *   스윙/보사노바 · 드럼/워킹 베이스/컴핑 · 카운트인 · 구간 반복
   * ============================================================== */
  var BK = window.JGABACKING || (JGA && JGA.Backing) || null;
  var backingRaf = null;

  /** 곡 성격에 맞는 그루브 추천 */
  function recommendGroove() {
    var s = state.song || {};
    var text = [s.title, s.tags, s.description, s.song_form].join(' ');
    return /bossa|보사/i.test(text) ? 'bossa' : 'swing';
  }

  /** 곡의 박자표 → 한 마디 박 수 (3/4 → 3, 4/4 → 4). 모르면 0 */
  function meterBeatsOf(song) {
    var m = /^(\d+)\s*\/\s*(\d+)$/.exec(String((song && song.meter) || '').trim());
    if (!m) return 0;
    var num = Number(m[1]);
    return num >= 2 && num <= 12 ? num : 0;
  }

  /** 화면의 마디 → 백킹용 마디 데이터 (코드는 현재 이조 반영, 박자는 곡 박자표) */
  function backingBars() {
    var songBeats = meterBeatsOf(state.song);
    return state.measures.map(function (m) {
      var chordBeats = (m.chords || []).map(function (c) { return Number(c.beat) || 0; });
      var fits = !chordBeats.length || Math.max.apply(null, chordBeats) < (songBeats || 4) - 1e-9;
      var beats = Number(m.beats) || (songBeats && fits ? songBeats : 0) || 4;
      return {
        number: m.number,
        section: m.section,
        beats: beats,
        chords: (m.chords || []).map(function (c) {
          var t = tChord(c);
          return { beat: Number(c.beat) || 0, beats: Number(c.beats) || beats, symbol: t.symbol, orig: c.symbol };
        })
      };
    });
  }

  function barIndexInList(number) {
    for (var i = 0; i < state.measures.length; i++) {
      if (Number(state.measures[i].number) === Number(number)) return i;
    }
    return -1;
  }

  /** 재생 구간(0-based 인덱스) — 섹션 선택 시 그 섹션 마디만 */
  function backingRange() {
    var b = state.backing;
    var bars = state.measures;
    if (!bars.length) return { from: 0, to: 0 };
    var from = 0;
    var to = bars.length - 1;
    if (b.section) {
      var nums = bars.filter(function (m) { return m.section === b.section; }).map(function (m) { return m.number; });
      if (nums.length) {
        from = barIndexInList(Math.min.apply(null, nums));
        to = barIndexInList(Math.max.apply(null, nums));
      }
    } else {
      var fi = barIndexInList(b.from);
      var ti = barIndexInList(b.to);
      if (fi >= 0) from = fi;
      if (ti >= 0) to = ti;
    }
    if (to < from) to = from;
    return { from: from, to: to };
  }

  function renderBackingBar() {
    var host = $('#backing-bar');
    if (!host) return;
    /* 가져온 .mid 곡은 예전처럼 MIDI 패널만 */
    if (state.song && state.song.from_midi) {
      renderMidiPanel();
      return;
    }
    /* 내장 원곡 MIDI 가 있는 스탠다드: 기본은 원곡 MIDI 재생 */
    if (state.song && state.song.midiSong && state.midiMode !== 'backing') {
      renderMidiPanel(state.song.midiSong);
      return;
    }
    var b = state.backing;
    if (!state.measures.length) { host.innerHTML = ''; return; }
    var maxBar = state.measures.length;
    if (!b.to || b.to > maxBar) b.to = maxBar;
    if (!b.from || b.from < 1) b.from = 1;
    var secButtons = '<button type="button" class="bb-sec' + (!b.section ? ' active' : '') + '" data-bb-section="">전체</button>'
      + (state.sections || []).map(function (sec) {
        return '<button type="button" class="bb-sec' + (b.section === sec.code ? ' active' : '') + '" data-bb-section="' + esc(sec.code) + '" title="' + esc(sec.key_center || '') + '">' + esc(sec.code) + '</button>';
      }).join('');
    var mixToggle = function (key, label) {
      return '<label class="bb-mix' + (b.mix[key] ? ' on' : '') + '"><input type="checkbox" data-mix="' + key + '"' + (b.mix[key] ? ' checked' : '') + '><span>' + label + '</span></label>';
    };
    var mixSlider = function (key) {
      return '<input class="bb-vol" type="range" min="0" max="100" step="5" value="' + b.mix.volumes[key] + '" data-vol="' + key + '" aria-label="' + key + ' 볼륨">';
    };
    var range = backingRange();
    host.innerHTML =
      modeRowHtml() +
      '<div class="bb-row bb-row-main">'
      + '<button class="bb-play' + (b.playing ? ' playing' : '') + '" id="bb-play" type="button">' + (b.playing ? '■ 정지' : '▶ 백킹 재생') + '</button>'
      + '<span class="bb-beats" data-bb-beats aria-hidden="true"><i>1</i><i>2</i><i>3</i><i>4</i></span>'
      + '<span class="bb-status" data-bb-status>' + esc(b.playing ? '재생 중' : 'iReal Pro식 자동 반주 — 코드만 있으면 드럼·베이스·컴핑이 나옵니다') + '</span>'
      + '<label class="check bb-check"><input type="checkbox" data-bb="countin"' + (b.countIn ? ' checked' : '') + '> 4박 카운트인</label>'
      + '</div>'
      + '<div class="bb-row bb-row-groove">'
      + '<span class="bb-label">그루브</span>'
      + '<div class="bb-seg">'
      + '<button type="button" data-groove="swing" class="' + (b.groove === 'swing' ? 'active' : '') + '">스윙</button>'
      + '<button type="button" data-groove="bossa" class="' + (b.groove === 'bossa' ? 'active' : '') + '">보사노바</button>'
      + '</div>'
      + '<span class="bb-rec">추천: ' + (recommendGroove() === 'bossa' ? '보사노바' : '스윙') + '</span>'
      + '</div>'
      + '<div class="bb-row bb-row-mix">'
      + '<span class="bb-label">믹서</span>'
      + mixToggle('drums', '드럼') + mixSlider('drums')
      + mixToggle('bass', '워킹 베이스') + mixSlider('bass')
      + mixToggle('comp', '컴핑') + mixSlider('comp')
      + '</div>'
      + '<div class="bb-row bb-row-loop">'
      + '<label class="check bb-check"><input type="checkbox" data-bb="loop"' + (b.loop ? ' checked' : '') + '> 구간 반복</label>'
      + '<span class="bb-secs">' + secButtons + '</span>'
      + '<span class="bb-range"><input type="number" data-bb="from" min="1" max="' + maxBar + '" value="' + (range.from + 1) + '"><span>~</span><input type="number" data-bb="to" min="1" max="' + maxBar + '" value="' + (range.to + 1) + '"><span>마디</span></span>'
      + '</div>';

    var play = $('#bb-play', host);
    if (play) play.addEventListener('click', function () { if (state.backing.playing) stopBacking(); else startBacking(); });
    var countIn = host.querySelector('[data-bb="countin"]');
    if (countIn) countIn.addEventListener('change', function () { state.backing.countIn = countIn.checked; });
    $$('[data-groove]', host).forEach(function (btn) {
      btn.addEventListener('click', function () {
        state.backing.groove = btn.dataset.groove;
        if (BK && BK.isPlaying()) BK.setGroove(state.backing.groove);
        renderBackingBar();
      });
    });
    $$('[data-mix]', host).forEach(function (input) {
      input.addEventListener('change', function () {
        state.backing.mix[input.dataset.mix] = input.checked;
        input.parentNode.classList.toggle('on', input.checked);
        applyBackingMix();
      });
    });
    $$('[data-vol]', host).forEach(function (input) {
      input.addEventListener('input', function () {
        state.backing.mix.volumes[input.dataset.vol] = Number(input.value);
        applyBackingMix();
      });
    });
    var loop = host.querySelector('[data-bb="loop"]');
    if (loop) loop.addEventListener('change', function () {
      state.backing.loop = loop.checked;
      restartBackingAtCurrent();
    });
    $$('[data-bb-section]', host).forEach(function (btn) {
      btn.addEventListener('click', function () {
        state.backing.section = btn.dataset.bbSection;
        var r = backingRange();
        state.backing.from = r.from + 1;
        state.backing.to = r.to + 1;
        renderBackingBar();
        restartBackingAtCurrent();
      });
    });
    $$('[data-bb="from"], [data-bb="to"]', host).forEach(function (input) {
      input.addEventListener('change', function () {
        var v = Math.max(1, Math.min(maxBar, Math.round(Number(input.value) || 1)));
        input.value = v;
        state.backing[input.dataset.bb] = v;
        if (state.backing.from > state.backing.to) {
          if (input.dataset.bb === 'from') state.backing.to = v;
          else state.backing.from = v;
        }
        state.backing.section = '';
        renderBackingBar();
        restartBackingAtCurrent();
      });
    });
    updateBackingUi();
    bindModeRow(host);
  }

  function applyBackingMix() {
    if (!BK) return;
    var m = state.backing.mix;
    BK.setMix({
      drums: m.drums, bass: m.bass, comp: m.comp, melody: m.melody,
      volumes: {
        drums: m.volumes.drums / 100, bass: m.volumes.bass / 100,
        comp: m.volumes.comp / 100, melody: m.volumes.melody / 100
      }
    });
  }

  function updateBackingUi() {
    var btn = $('#bb-play');
    if (!btn) return;
    btn.textContent = state.backing.playing ? '■ 정지' : '▶ 백킹 재생';
    btn.classList.toggle('playing', state.backing.playing);
    if (!state.backing.playing) {
      $$('[data-bb-beats] i').forEach(function (d) { d.classList.remove('active'); });
      var st = document.querySelector('#backing-bar [data-bb-status]');
      if (st && (/^카운트인/.test(st.textContent) || /^마디 \d+ ·/.test(st.textContent))) {
        st.textContent = 'iReal Pro식 자동 반주 — 코드만 있으면 드럼·베이스·컴핑이 나옵니다';
      }
    }
  }

  function clearMeasureHighlight() {
    $$('.measure.playing').forEach(function (cell) { cell.classList.remove('playing'); });
  }

  /** fromBarNumber(마디 번호)부터 구간 끝까지 재생 */
  function startBacking(fromBarNumber) {
    if (!BK || !state.measures.length) { toast('백킹 엔진을 불러오지 못했습니다.', 'err'); return; }
    if (BK.isPlaying()) BK.stop();
    var b = state.backing;
    var bars = backingBars();
    var range = backingRange();
    var from = range.from;
    if (fromBarNumber != null) {
      var idx = barIndexInList(fromBarNumber);
      if (idx >= 0 && idx >= range.from && idx <= range.to) from = idx;
    }
    BK.setSource(bars);
    if (BK.setSeed) BK.setSeed(currentSongMeta().slug || state.currentSongId || 'jazz');
    if (BK.setSongTempo) BK.setSongTempo(currentSongMeta().tempo_bpm || state.tempo);
    if (BK.setTranspose) BK.setTranspose(state.transpose);
    BK.setBpm(state.tempo);
    BK.setGroove(b.groove);
    applyBackingMix();
    var ok = BK.play({
      bars: bars, fromBar: from, toBar: range.to, loop: b.loop, countIn: b.countIn,
      onEnd: function () {
        b.playing = false;
        b.lastBar = null;
        clearMeasureHighlight();
        updateBackingUi();
      }
    });
    if (!ok) { toast('오디오를 시작하지 못했습니다. 화면을 한 번 누른 뒤 다시 시도해 주세요.', 'err'); return; }
    b.playing = true;
    b.lastBar = null;
    updateBackingUi();
    if (!backingRaf) backingRaf = window.requestAnimationFrame(backingFrame);
  }

  function stopBacking() {
    if (BK) BK.stop();
    state.backing.playing = false;
    state.backing.lastBar = null;
    clearMeasureHighlight();
    updateBackingUi();
  }

  function restartBackingAtCurrent() {
    if (!state.backing.playing) return;
    var info = BK ? BK.positionInfo() : null;
    startBacking(info && info.barNumber ? info.barNumber : state.backing.from);
  }

  function backingFrame() {
    var b = state.backing;
    if (!b.playing || !BK) { backingRaf = null; return; }
    paintBackingPosition(BK.positionInfo());
    backingRaf = window.requestAnimationFrame(backingFrame);
  }

  function paintBackingPosition(info) {
    var b = state.backing;
    var host = $('#backing-bar');
    if (!host || !info) return;
    var dots = host.querySelectorAll('[data-bb-beats] i');
    var status = host.querySelector('[data-bb-status]');
    if (info.countIn > 0) {
      Array.prototype.forEach.call(dots, function (d) { d.classList.remove('active'); });
      if (status) status.textContent = '카운트인 ' + info.countIn + ' · ' + (b.groove === 'bossa' ? '보사노바' : '스윙') + ' ' + state.tempo + ' BPM';
      return;
    }
    Array.prototype.forEach.call(dots, function (d, i) { d.classList.toggle('active', i === info.beatIndex); });
    if (status) {
      status.textContent = '마디 ' + info.barNumber + (info.section ? ' · ' + info.section : '') + ' · ' + (info.beatIndex + 1) + '박 · ' + state.tempo + ' BPM';
    }
    if (b.lastBar !== info.barNumber) {
      $$('.measure').forEach(function (cell) {
        cell.classList.toggle('playing', Number(cell.dataset.measure) === Number(info.barNumber));
      });
      b.lastBar = info.barNumber;
    }
  }

  /* ================================================================
   * 7. 릭 상세
   * ============================================================== */
  function openLick(lickId, host, opts) {
    if (!host) return;
    opts = opts || {};
    host.innerHTML = '<div class="desc-box">릭을 불러오는 중…</div>';
    Store.getLick(lickId).then(function (lick) {
      var fit = lickFitOffset(lick, opts.measure);
      opts.fit = fit;
      var shown = transposeLick(lick, (opts.semitones || 0) + fit);
      renderLickDetail(host, shown, opts);
    }).catch(function (e) {
      host.innerHTML = '<div class="desc-box">' + esc(e.message) + '</div>';
    });
  }

  function lickRange(lick) {
    var frets = (lick.notes || []).map(function (n) { return n.fret; });
    if (!frets.length) return [0, 12];
    var lo = Math.min.apply(null, frets);
    var hi = Math.max.apply(null, frets);
    var from = Math.max(0, lo - 1);
    var to = Math.min(15, hi + 1);
    if (to - from < 5) { to = Math.min(15, from + 5); from = Math.max(0, to - 5); }
    return [from, to];
  }

  function renderLickDetail(host, lick, opts) {
    var range = lickRange(lick);
    var html = '';
    html += '<div class="lick-hero"><h4>' + esc(lick.title) + ' <span class="diff ' + esc(lick.difficulty) + '">' + esc(lick.difficulty) + '</span></h4>'
      + '<div class="meta">'
      + (lick.pattern ? '<span class="chip amber">' + esc(lick.pattern) + '</span>' : '')
      + (lick.key_center ? '<span class="chip">' + esc(lick.key_center) + '</span>' : '')
      + '<span class="chip">' + lick.notes.length + '음</span>'
      + (opts.fit ? '<span class="chip amber">' + esc(offsetLabel(opts.fit)) + '</span>' : '')
      + '</div>'
      + (lick.progression ? '<div class="lc-prog">' + esc(lick.progression) + '</div>' : '')
      + '</div>';

    html += '<div class="transport">'
      + '<button class="btn small primary" data-lick-act="play">▶ 재생</button>'
      + '<button class="btn small" data-lick-act="stop">■</button>'
      + '<label class="check"><input type="checkbox" data-lick-act="loop"> 반복</label>'
      + '<label class="check"><input type="checkbox" data-lick-act="backing"> 백킹</label>'
      + '<label class="check"><input type="checkbox" data-lick-act="metro"> 메트로놈</label>'
      + '<span class="tempo-control">템포 <input type="range" min="40" max="240" step="2" value="' + lick.tempo_bpm + '" data-lick-act="tempo"><span class="tempo-value" data-tempo-label>' + lick.tempo_bpm + '</span></span>'
      + '</div>';

    html += '<div class="neck-wrap" data-lick-neck></div>';
    html += '<div class="tab-box"><pre>' + esc(lick.tab) + '</pre></div>';
    html += '<div class="note-table" data-note-table></div>';
    if (lick.description) html += '<div class="desc-box">' + esc(lick.description) + '</div>';
    if (lick.tips) html += '<div class="tips-box"><b>연주 팁</b> ' + esc(lick.tips) + '</div>';
    host.innerHTML = html;

    var neckHost = host.querySelector('[data-lick-neck]');
    JGA.renderNeck(neckHost, {
      from: range[0], to: range[1],
      dots: JGA.dotsFromNotes(lick.notes, {}),
      positionRange: lick.notes.length
        ? [Math.min.apply(null, lick.notes.map(function (n) { return n.fret; })), Math.max.apply(null, lick.notes.map(function (n) { return n.fret; }))]
        : null
    });

    var table = host.querySelector('[data-note-table]');
    table.innerHTML = lick.notes.map(function (n) {
      return '<div class="note-row" data-note="' + n.index + '">'
        + '<span class="idx">' + n.index + '</span>'
        + '<span class="nn">' + esc(n.note_name) + '</span>'
        + '<span class="sf">' + n.string + '줄 ' + n.fret + '프렛</span>'
        + '<span class="iv"><span class="iv-badge ' + esc(n.role) + '">' + esc(n.interval) + '</span>'
        + '<span class="chord-mini">' + esc(n.chord) + '</span></span>'
        + '<span class="cm">' + esc(n.comment) + '</span>'
        + '</div>';
    }).join('');

    var tempoInput = host.querySelector('[data-lick-act="tempo"]');
    var tempoLabel = host.querySelector('[data-tempo-label]');

    function highlight(index) {
      $$('.note-row', host).forEach(function (r) { r.classList.toggle('active', Number(r.dataset.note) === Number(index)); });
      $$('.neck-dot-g', host).forEach(function (g) {
        g.classList.toggle('flash', String(g.dataset.key) === String(index));
      });
    }

    function stop() {
      A.stop();
      var playBtn = host.querySelector('[data-lick-act="play"]');
      playBtn.classList.remove('is-playing');
      playBtn.textContent = '▶ 재생';
      highlight(-1);
    }

    host.querySelector('[data-lick-act="play"]').addEventListener('click', function () {
      var playBtn = host.querySelector('[data-lick-act="play"]');
      playBtn.classList.add('is-playing');
      playBtn.textContent = '▮ 재생 중';
      A.playLick(lick, {
        bpm: Number(tempoInput.value),
        loop: host.querySelector('[data-lick-act="loop"]').checked,
        backing: host.querySelector('[data-lick-act="backing"]').checked,
        metronome: host.querySelector('[data-lick-act="metro"]').checked,
        chordVoicings: buildChordVoicings(lick),
        onNote: function (n) { highlight(n.index); },
        onEnd: function () { playBtn.classList.remove('is-playing'); playBtn.textContent = '▶ 재생'; highlight(-1); }
      });
    });
    host.querySelector('[data-lick-act="stop"]').addEventListener('click', stop);
    tempoInput.addEventListener('input', function () { tempoLabel.textContent = tempoInput.value; });
    $$('[data-note]', host).forEach(function (row) {
      row.addEventListener('click', function () {
        var idx = Number(row.dataset.note);
        highlight(idx);
        var n = lick.notes.filter(function (x) { return x.index === idx; })[0];
        if (n) A.pluck(n.freq, null, 0.8, 0.3);
      });
    });
  }

  /* ================================================================
   * 8. 릭 라이브러리 · 진행 분석
   * ============================================================== */
  var analyzerReady = false;

  function renderAnalyzerStrip() {
    var host = $('#analyzer-strip');
    if (!host || analyzerReady) return;
    analyzerReady = true;
    host.innerHTML = '<div class="analyzer-card card">'
      + '<div class="analyzer-head"><h3>코드 진행 분석</h3>'
      + '<span class="hint">코드를 입력하면 조성·기능·어울리는 릭을 찾아줍니다.</span></div>'
      + '<div class="analyzer-input">'
      + '<input id="prog-input" type="text" spellcheck="false" placeholder="Dm7 G7 Cmaj7 A7alt" value="Bbm7 Eb7 Abmaj7">'
      + '<input id="key-hint" type="text" placeholder="키 (선택)">'
      + '<button class="btn primary" id="btn-analyze">분석</button>'
      + '</div>'
      + '<div class="examples">'
      + '<button data-ex="Dm7 G7 Cmaj7 A7alt">Dm7 G7 Cmaj7 A7alt</button>'
      + '<button data-ex="Bbm7 Eb7 Abmaj7">Ab ii-V-I</button>'
      + '<button data-ex="Gm7b5 C7alt Fm7">단조 ii-V-i</button>'
      + '<button data-ex="F#m7 B7 Emaj7 C7alt">전조 + 얼터드</button>'
      + '</div>'
      + '<div id="analyzer-result"></div>'
      + '</div>';
    $$('[data-ex]', host).forEach(function (b) {
      b.addEventListener('click', function () { $('#prog-input').value = b.dataset.ex; runAnalyze(); });
    });
    $('#btn-analyze').addEventListener('click', runAnalyze);
    $('#prog-input').addEventListener('keydown', function (e) { if (e.key === 'Enter') runAnalyze(); });
  }

  function runAnalyze() {
    var raw = $('#prog-input').value;
    var symbols = raw.replace(/[|,;/]/g, ' ').split(/\s+/).filter(Boolean);
    var out = $('#analyzer-result');
    if (!symbols.length) { toast('코드를 입력하세요.', 'err'); return; }
    out.innerHTML = '<div class="desc-box">분석 중…</div>';
    Store.analyze(symbols, $('#key-hint').value).then(function (res) {
      out.innerHTML = analyzedHtml(res);
      $$('[data-analyze-lick]', out).forEach(function (btn) {
        btn.addEventListener('click', function () { quickPlay(btn.dataset.analyzeLick); });
      });
      $$('[data-chord-play]', out).forEach(function (btn) {
        btn.addEventListener('click', function () { playChordSymbol(btn.dataset.chordPlay); });
      });
    }).catch(function (e) {
      out.innerHTML = '<div class="desc-box">' + esc(e.message) + '</div>';
    });
  }

  function playChordSymbol(sym) {
    var vs = voicingsFor(sym);
    if (!vs.length) { toast('이 코드의 보이싱이 없습니다.', 'err'); return; }
    A.strum(voicingFreqs(vs[0]), null, { direction: 'down', dur: 1.3 });
  }

  function analyzedHtml(res) {
    var key = res.key || {};
    var conf = Math.round((key.confidence || 0) * 100);
    var html = '<div class="key-card">'
      + '<div><div class="key-label">추정 조성</div><div class="key-big">' + esc(key.center || '-') + '</div></div>'
      + '<div class="conf-bar"><i style="width:' + conf + '%"></i></div>'
      + '<div class="conf-num">' + conf + '%</div>'
      + '</div>';
    html += '<div class="chord-line">' + (res.chords || []).map(function (c) {
      return '<div class="chord-pill" data-chord-play="' + esc(c.symbol) + '" title="눌러서 듣기">'
        + '<div class="sym">' + esc(c.symbol) + '</div>'
        + '<div class="rom">' + esc(c.roman || '') + '</div>'
        + '<div class="sc">' + esc(c.scale || '') + '</div>'
        + '</div>';
    }).join('') + '</div>';
    if (res.patterns && res.patterns.length) {
      html += '<div class="block-title">발견한 진행<span class="line"></span></div>';
      html += res.patterns.slice(0, 4).map(function (p) {
        return '<div class="pattern-item"><div class="pt"><span class="type-tag">' + esc(p.type) + '</span> ' + esc(p.label) + '</div></div>';
      }).join('');
    }
    if (res.licks && res.licks.length) {
      html += '<div class="block-title">추천 릭<span class="line"></span></div><div class="lick-list">';
      html += res.licks.map(function (l) {
        return '<div class="lick-item"><div><div class="li-title">' + esc(l.title) + ' <span class="diff ' + esc(l.difficulty || '') + '">' + esc(l.difficulty || '') + '</span></div>'
          + '<div class="li-meta">' + esc(l.pattern || '') + ' · ' + esc(l.key_center || '') + '</div></div>'
          + '<button class="li-play" data-analyze-lick="' + esc(l.id) + '" title="재생">▶</button></div>';
      }).join('');
      html += '</div>';
    }
    return html;
  }

  function renderLibrary() {
    renderAnalyzerStrip();
    renderLickCards();
  }

  function renderLickCards() {
    var host = $('#library-list');
    if (!host) return;
    var q = ($('#lib-search') || {}).value || '';
    var diff = ($('#lib-diff') || {}).value || '';
    host.innerHTML = '<div class="desc-box">불러오는 중…</div>';
    Store.listLicks({ q: q, difficulty: diff }).then(function (licks) {
      if (!licks.length) {
        host.innerHTML = '<div class="desc-box">조건에 맞는 릭이 없습니다.</div>';
        return;
      }
      host.innerHTML = licks.map(function (l) {
        return '<div class="lick-card" data-lib-lick="' + esc(l.id) + '">'
          + '<h4>' + esc(l.title) + (l.is_seed ? '' : ' <span class="mine">내 릭</span>') + '</h4>'
          + '<div class="lc-meta"><span class="diff ' + esc(l.difficulty) + '">' + esc(l.difficulty) + '</span>'
          + (l.key_center ? '<span class="chip">' + esc(l.key_center) + '</span>' : '')
          + '<span class="chip">' + esc(l.tempo_bpm) + ' BPM</span></div>'
          + '<div class="lc-prog">' + esc(l.progression || l.pattern) + '</div>'
          + '</div>';
      }).join('');
      $$('[data-lib-lick]', host).forEach(function (card) {
        card.addEventListener('click', function () {
          $$('[data-lib-lick]', host).forEach(function (c) { c.classList.remove('active'); });
          card.classList.add('active');
          var detail = $('#library-detail');
          detail.classList.remove('hidden');
          openLick(card.dataset.libLick, detail);
          try { if (detail.scrollIntoView) detail.scrollIntoView({ behavior: 'smooth', block: 'start' }); } catch (e) {}
        });
      });
    });
  }

  /* ================================================================
   * 9. 릭 악보 에디터
   * ============================================================== */
  function editorCursor() {
    var ev = state.editor.events;
    if (!ev.length) return 0;
    var last = ev[ev.length - 1];
    return last.beat + last.dur;
  }

  function editorChords() {
    var raw = state.editor.chords;
    return raw && raw.length ? raw : [];
  }

  function editorChordAt(beat) {
    var chords = editorChords();
    if (!chords.length) return '';
    var bar = Math.floor(beat / 4);
    return chords[bar % chords.length];
  }

  function editorNoteRole(interval) {
    if (!interval || interval === '-') return 'tone';
    if (interval === 'R') return 'root';
    if (['3', 'b7', '7'].indexOf(interval) !== -1) return 'guide';
    if (['5', 'b3', 'b5', '#5'].indexOf(interval) !== -1) return 'tone';
    if (['9', '11', '13'].indexOf(interval) !== -1) return 'tension';
    if (['b9', '#9', '#11', 'b13', '#5', 'b5'].indexOf(interval) !== -1) return 'altered';
    if (interval === 'chromatic') return 'chromatic';
    return 'passing';
  }

  function editorNotes() {
    var out = [];
    state.editor.events.forEach(function (ev) {
      if (ev.type !== 'note') return;
      var midi = JGA.OPEN_STRINGS[ev.string] + ev.fret;
      var name = JGA.midiToName(midi);
      var chord = editorChordAt(ev.beat);
      var interval = chord ? JGA.intervalOf(name, chord) : '';
      var role = editorNoteRole(interval);
      out.push({
        index: out.length + 1,
        string: ev.string,
        fret: ev.fret,
        note: name,
        note_name: name.replace(/-?\d+$/, ''),
        midi: midi,
        freq: JGA.freqOf(midi),
        beat: ev.beat,
        dur: ev.dur,
        chord: chord,
        interval: interval || '-',
        interval_kr: '',
        role: role,
        comment: chord ? chord + '의 ' + (interval || '-') : '',
        finger: 0
      });
    });
    return out;
  }

  function renderEditor() {
    var host = $('#editor-body');
    if (!host) return;
    if (host.dataset.ready !== '1') {
      host.dataset.ready = '1';
      host.innerHTML = ''
        + '<div class="editor-card card">'
        + '<div class="editor-head">'
        + '<input id="ed-title" class="title-input" type="text" placeholder="릭 제목 (예: Ab ii-V-I 라인)">'
        + '<button class="btn primary" id="ed-save">내 릭으로 저장</button>'
        + '</div>'
        + '<div class="editor-ref">'
        + '<label for="ed-chords">기준 코드</label>'
        + '<input id="ed-chords" type="text" spellcheck="false" placeholder="예: Dm7 G7 Cmaj7" value="Dm7 G7 Cmaj7">'
        + '<span class="hint">한 마디에 코드 하나. 마디를 넘어가면 다음 코드로 자동 전환됩니다.</span>'
        + '</div>'
        + '<div class="editor-toolbar">'
        + '<div class="dur-group" id="ed-durs">'
        + '<button data-dur="1">♩ 4분</button>'
        + '<button data-dur="0.5" class="active">♪ 8분</button>'
        + '<button data-dur="0.334">♪³ 셋잇단</button>'
        + '<button data-dur="0.25">♬ 16분</button>'
        + '<button data-dur="rest" class="rest">𝄽 쉼표</button>'
        + '</div>'
        + '<button class="btn small" id="ed-undo">↶ 되돌리기</button>'
        + '<button class="btn small" id="ed-clear">지우기</button>'
        + '<span class="ed-pos" id="ed-pos">1마디 1박</span>'
        + '<span class="tempo-control">템포 <input id="ed-tempo" type="range" min="50" max="220" step="2" value="100"><span class="tempo-value" id="ed-tempo-label">100</span></span>'
        + '<button class="btn small primary" id="ed-play">▶ 미리듣기</button>'
        + '<button class="btn small" id="ed-stop">■</button>'
        + '</div>'
        + '<div class="ed-chord-line" id="ed-chord-line"></div>'
        + '<div class="neck-wrap editor-neck" id="ed-neck"></div>'
        + '<div class="tab-box ed-tab"><pre id="ed-tab"></pre></div>'
        + '<div class="editor-summary" id="ed-summary"></div>'
        + '<div class="note-table" id="ed-table"></div>'
        + '<div class="desc-box" id="ed-help">지판을 클릭하면 그 자리의 음이 순서대로 기록됩니다. '
        + '박자 버튼으로 음 길이를 바꾸고, [쉼표]는 소리 없이 박만 넘깁니다. 기준 코드를 넣으면 각 음의 화성 역할을 자동으로 분석합니다.</div>'
        + '</div>';
      bindEditor();
    }
    refreshEditor();
  }

  function bindEditor() {
    var host = $('#editor-body');
    $('#ed-title').addEventListener('input', function () { state.editor.title = this.value; });
    $('#ed-chords').addEventListener('input', function () {
      state.editor.chords = this.value.replace(/[|,;/]/g, ' ').split(/\s+/).filter(Boolean);
      refreshEditor();
    });
    $$('#ed-durs button').forEach(function (b) {
      b.addEventListener('click', function () {
        var v = b.dataset.dur;
        state.editor.mode = v === 'rest' ? 'rest' : 'note';
        if (v !== 'rest') state.editor.dur = Number(v);
        $$('#ed-durs button').forEach(function (x) { x.classList.toggle('active', x === b); });
        refreshEditor();
      });
    });
    $('#ed-undo').addEventListener('click', function () {
      state.editor.events.pop();
      refreshEditor();
    });
    $('#ed-clear').addEventListener('click', function () {
      if (!state.editor.events.length) return;
      if (!confirm('기록한 음을 모두 지울까요?')) return;
      state.editor.events = [];
      refreshEditor();
    });
    $('#ed-tempo').addEventListener('input', function () {
      state.editor.tempo = Number(this.value);
      $('#ed-tempo-label').textContent = this.value;
    });
    $('#ed-play').addEventListener('click', playEditor);
    $('#ed-stop').addEventListener('click', function () { A.stop(); });
    $('#ed-save').addEventListener('click', saveEditorLick);
    host.addEventListener('click', function (e) {
      var t = e.target.closest ? e.target.closest('[data-string]') : null;
      if (!t) return;
      var string = Number(t.dataset.string);
      var fret = Number(t.dataset.fret);
      editorAdd(string, fret);
    });
    state.editor.chords = ['Dm7', 'G7', 'Cmaj7'];
  }

  function editorAdd(string, fret) {
    var ed = state.editor;
    if (ed.mode === 'rest') {
      ed.events.push({ type: 'rest', beat: editorCursor(), dur: ed.dur });
      refreshEditor();
      return;
    }
    var beat = editorCursor();
    if (beat + ed.dur > 4 * 64) { toast('마디가 너무 많습니다. (64마디까지)', 'err'); return; }
    ed.events.push({ type: 'note', string: string, fret: fret, beat: beat, dur: ed.dur });
    A.pluck(JGA.freqOf(JGA.OPEN_STRINGS[string] + fret), null, 0.55, 0.22);
    refreshEditor();
  }

  function refreshEditor() {
    renderEditorNeck();
    renderEditorTab();
    renderEditorTable();
    renderEditorPos();
  }

  function renderEditorPos() {
    var cursor = editorCursor();
    var bar = Math.floor(cursor / 4) + 1;
    var beat = (cursor % 4) + 1;
    var el2 = $('#ed-pos');
    if (el2) el2.textContent = bar + '마디 ' + (Math.round(beat * 100) / 100) + '박';
    var line = $('#ed-chord-line');
    if (line) {
      var chords = editorChords();
      line.innerHTML = chords.map(function (c, i) {
        var isNow = (chords.length && (Math.floor(cursor / 4) % chords.length) === i);
        return '<span class="ed-chord' + (isNow ? ' active' : '') + '">' + esc(c) + '</span>';
      }).join('<span class="ed-arrow">→</span>') || '<span class="hint">기준 코드 없음</span>';
    }
  }

  function renderEditorNeck() {
    var host = $('#ed-neck');
    if (!host) return;
    var W = 900, H = 210;
    var left = 52, right = W - 16, top = 28, bottom = H - 42;
    var openW = 34;
    var nutX = left + openW;
    var fw = (right - nutX) / 15;
    var stringGap = (bottom - top) / 5;
    var cursor = editorCursor();
    var chord = editorChordAt(cursor);
    var toneMap = {};
    if (chord) {
      JGA.chordTones(chord).forEach(function (t) {
        toneMap[t.pc] = { interval: t.interval, name: t.name, root: t.interval === 'R' };
      });
    }
    var svg = [];
    svg.push('<svg viewBox="0 0 ' + W + ' ' + H + '" class="neck-svg ed-neck-svg" role="img" aria-label="릭 악보 지판">');
    svg.push('<rect x="' + left + '" y="' + (top - 10) + '" width="' + (right - left) + '" height="' + (bottom - top + 20) + '" rx="6" fill="#12151c"/>');
    for (var i = 0; i <= 15; i++) {
      var x = nutX + i * fw;
      var isNut = i === 0;
      svg.push('<line x1="' + x + '" y1="' + (top - 8) + '" x2="' + x + '" y2="' + (bottom + 8) + '" stroke="'
        + (isNut ? '#cbd5e1' : '#2c3342') + '" stroke-width="' + (isNut ? 4 : 1) + '"/>');
      if (i > 0) {
        var num = i;
        var isMarker = [3, 5, 7, 9, 12, 15].indexOf(num) !== -1;
        svg.push('<text x="' + (x - fw / 2) + '" y="' + (bottom + 28) + '" text-anchor="middle" class="neck-fretnum' + (isMarker ? ' is-marker' : '') + '">' + num + '</text>');
      }
    }
    var stringNames = { 1: 'e', 2: 'B', 3: 'G', 4: 'D', 5: 'A', 6: 'E' };
    [1, 2, 3, 4, 5, 6].forEach(function (stringNo) {
      var y = top + (stringNo - 1) * stringGap;
      var width = stringNo >= 5 ? 2.2 : (stringNo === 4 ? 1.7 : 1.2);
      svg.push('<line x1="' + left + '" y1="' + y + '" x2="' + right + '" y2="' + y + '" stroke="#3d4657" stroke-width="' + width + '"/>');
      svg.push('<text x="' + (left - 16) + '" y="' + (y + 4) + '" text-anchor="middle" class="neck-stringname">'
        + stringNames[stringNo] + '</text>');
    });
    // 오픈현 클릭 영역 표시
    svg.push('<text x="' + (left + openW / 2) + '" y="' + (top - 14) + '" text-anchor="middle" class="ed-open-label">open</text>');

    // 기준 코드의 코드톤 (옅게)
    if (chord) {
      for (var ss = 1; ss <= 6; ss++) {
        for (var ff = 0; ff <= 15; ff++) {
          var pc = (JGA.OPEN_STRINGS[ss] + ff) % 12;
          var tone = toneMap[pc];
          if (!tone) continue;
          var tx = ff === 0 ? left + openW / 2 : nutX + (ff - 1) * fw + fw / 2;
          var ty = top + (ss - 1) * stringGap;
          svg.push('<circle cx="' + tx + '" cy="' + ty + '" r="9" class="ed-tone' + (tone.root ? ' root' : '') + '"/>');
          svg.push('<text x="' + tx + '" y="' + (ty + 3.5) + '" text-anchor="middle" class="ed-tone-label">' + esc(tone.interval) + '</text>');
        }
      }
    }

    // 기록된 음 (같은 줄·같은 프렛은 번호를 합쳐 표시)
    var groups = {};
    editorNotes().forEach(function (n) {
      var key = n.string + ':' + n.fret;
      if (!groups[key]) groups[key] = { string: n.string, fret: n.fret, order: [], note: n.note_name, role: n.role };
      groups[key].order.push(n.index);
    });
    Object.keys(groups).forEach(function (key) {
      var g = groups[key];
      var dx = g.fret === 0 ? left + openW / 2 : nutX + (g.fret - 1) * fw + fw / 2;
      var dy = top + (g.string - 1) * stringGap;
      var label = g.order.join('·');
      svg.push('<circle cx="' + dx + '" cy="' + dy + '" r="12" class="neck-dot neck-dot-' + g.role + ' ed-note-dot"/>');
      svg.push('<text x="' + dx + '" y="' + (dy + 3.8) + '" text-anchor="middle" class="ed-note-label">' + esc(label) + '</text>');
    });
    // 클릭 영역은 가장 마지막에 그려 어떤 장식(코드톤/음표)보다 위에서 클릭을 받는다
    for (var cf = 0; cf <= 15; cf++) {
      var cx0 = cf === 0 ? left : nutX + (cf - 1) * fw;
      var cw = cf === 0 ? openW : fw;
      for (var cs = 1; cs <= 6; cs++) {
        svg.push('<rect x="' + cx0 + '" y="' + (top + (cs - 1) * stringGap - stringGap / 2) + '" width="' + cw + '" height="' + stringGap
          + '" fill="transparent" class="ed-cell" data-string="' + cs + '" data-fret="' + cf + '"/>');
      }
    }
    svg.push('</svg>');
    host.innerHTML = svg.join('');
  }

  function renderEditorTab() {
    var pre = $('#ed-tab');
    if (!pre) return;
    var notes = editorNotes();
    var cursor = editorCursor();
    var cpb = 12;
    var totalCells = Math.max(48, Math.ceil(cursor * cpb / 48) * 48);
    var rows = { 6: [], 5: [], 4: [], 3: [], 2: [], 1: [] };
    for (var s = 1; s <= 6; s++) for (var c = 0; c < totalCells; c++) rows[s].push('--');
    var used = {};
    notes.forEach(function (n) {
      var cell = Math.min(totalCells - 1, Math.round(n.beat * cpb));
      var slot = n.string + ':' + cell;
      var guard = 0;
      while (used[slot] && guard < 8) { cell = Math.min(totalCells - 1, cell + 1); slot = n.string + ':' + cell; guard++; }
      used[slot] = true;
      var txt = String(n.fret);
      rows[n.string][cell] = txt.length === 1 ? ' ' + txt : txt;
    });
    var names = { 1: 'e', 2: 'B', 3: 'G', 4: 'D', 5: 'A', 6: 'E' };
    var lines = [];
    [1, 2, 3, 4, 5, 6].forEach(function (stringNo) {
      var line = names[stringNo] + '|';
      for (var c = 0; c < totalCells; c++) {
        line += rows[stringNo][c];
        if ((c + 1) % (cpb * 4) === 0) line += '|';
      }
      lines.push(line);
    });
    pre.textContent = lines.join('\n');
  }

  function renderEditorTable() {
    var host = $('#ed-table');
    var sum = $('#ed-summary');
    if (!host) return;
    var notes = editorNotes();
    if (!notes.length) {
      host.innerHTML = '';
      if (sum) sum.innerHTML = '<span class="hint">아직 기록한 음이 없습니다. 지판을 눌러 시작하세요.</span>';
      return;
    }
    var counts = { root: 0, guide: 0, tension: 0, altered: 0, passing: 0, chromatic: 0, tone: 0 };
    notes.forEach(function (n) { counts[n.role] = (counts[n.role] || 0) + 1; });
    if (sum) {
      sum.innerHTML = '<b>' + notes.length + '음</b> · ' + (Math.ceil(editorCursor() / 4)) + '마디'
        + ' · 코드톤 ' + (counts.root + counts.guide + counts.tone)
        + ' · 텐션 ' + (counts.tension + counts.altered)
        + ' · 어프로치 ' + (counts.passing + counts.chromatic);
    }
    host.innerHTML = notes.map(function (n) {
      return '<div class="note-row">'
        + '<span class="idx">' + n.index + '</span>'
        + '<span class="nn">' + esc(n.note_name) + '</span>'
        + '<span class="sf">' + n.string + '줄 ' + n.fret + '프렛</span>'
        + '<span class="iv"><span class="iv-badge ' + esc(n.role) + '">' + esc(n.interval) + '</span>'
        + '<span class="chord-mini">' + esc(n.chord || '-') + '</span></span>'
        + '<span class="cm">' + esc(n.comment) + '</span>'
        + '</div>';
    }).join('');
  }

  function playEditor() {
    var notes = editorNotes();
    if (!notes.length) { toast('먼저 지판을 눌러 음을 기록하세요.', 'err'); return; }
    var totalBeats = Math.max(4, editorCursor());
    var lick = {
      title: state.editor.title || '내 릭',
      notes: notes,
      beats: totalBeats,
      tempo_bpm: state.editor.tempo,
      progression: editorChords().join(' ')
    };
    A.playLick(lick, {
      bpm: state.editor.tempo,
      chordVoicings: buildChordVoicings(lick),
      metronome: state.metronomeOn
    });
    toast('▶ 미리듣기 (' + state.editor.tempo + ' BPM)', 'ok');
  }

  function saveEditorLick() {
    var titleInput = $('#ed-title');
    var title = (titleInput.value || '').trim();
    var notes = editorNotes();
    if (!title) { toast('릭 제목을 입력하세요.', 'err'); titleInput.focus(); return; }
    if (!notes.length) { toast('지판을 눌러 음을 먼저 기록하세요.', 'err'); return; }
    var chords = editorChords();
    var keyCenter = '';
    if (chords.length) {
      try { keyCenter = JGA.analyze(chords).key.center; } catch (e) { keyCenter = ''; }
    }
    var data = {
      title: title,
      pattern: chords.length ? '나만의 릭 · ' + chords.join(' ') : '나만의 릭',
      progression: chords.join(' '),
      key_center: keyCenter,
      difficulty: '중급',
      tempo_bpm: state.editor.tempo,
      position_desc: '악보 에디터',
      beats: Math.max(1, Math.ceil(editorCursor())),
      tab_text: $('#ed-tab').textContent,
      description: '릭 악보 에디터에서 지판을 눌러 만든 릭.',
      notes: notes
    };
    var btn = $('#ed-save');
    btn.disabled = true;
    Store.saveLick(data).then(function (id) {
      btn.disabled = false;
      toast('내 릭으로 저장했습니다: ' + title, 'ok');
      if (!$('#library-detail').dataset.stale) $('#library-detail').dataset.stale = '1';
    }).catch(function (e) {
      btn.disabled = false;
      toast('저장 실패: ' + e.message, 'err');
    });
  }

  /* ================================================================
   * 10. 뷰 전환 / 초기화
   * ============================================================== */
  function setView(view) {
    state.view = view;
    $$('.tabs button').forEach(function (b) { b.classList.toggle('active', b.dataset.view === view); });
    $$('.view').forEach(function (v) { v.classList.toggle('active', v.id === 'view-' + view); });
    if (view === 'library') renderLibrary();
    if (view === 'editor') renderEditor();
    try { if (window.scrollTo) window.scrollTo({ top: 0, behavior: 'smooth' }); } catch (e) {}
  }

  function showBanner(info) {
    var banner = $('#db-banner');
    if (!banner) return;
    if (info.connected !== false && !info.error) { banner.classList.add('hidden'); return; }
    banner.classList.remove('hidden');
    banner.innerHTML = '<h4>데이터베이스에 연결할 수 없습니다</h4>'
      + '<div style="color:var(--muted);font-size:12.5px">' + esc(info.error || '') + '</div>'
      + '<ul>' + (info.hints || []).map(function (h) { return '<li>' + esc(h) + '</li>'; }).join('') + '</ul>';
  }

  function checkDb() {
    var banner = $('#db-banner');
    if (Store.isStatic) {
      // 정적 버전은 화면을 가리지 않도록 배너 대신 footer 한 줄로 안내한다
      if (banner) banner.classList.add('hidden');
      var footer = document.querySelector('footer');
      if (footer && !footer.dataset.note) {
        footer.dataset.note = '1';
        footer.insertAdjacentHTML('beforeend', '<div class="footer-note">추가한 곡·릭은 이 브라우저(localStorage)에 저장됩니다.</div>');
      }
      return;
    }
    Store.api('songs.php').then(function () {
      if (banner) banner.classList.add('hidden');
    }).catch(function (e) {
      if (e.payload && e.payload.db) showBanner(e.payload.db);
      else showBanner({ error: e.message, hints: ['XAMPP의 Apache/MySQL 실행 상태와 config/db.php 를 확인하세요.'] });
    });
  }

  function init() {
    $$('.tabs button').forEach(function (b) {
      b.addEventListener('click', function () { setView(b.dataset.view); });
    });
    var tempoInput = $('#global-tempo');
    if (tempoInput) {
      tempoInput.addEventListener('input', function () {
        state.tempo = Number(tempoInput.value);
        $('#tempo-label').textContent = state.tempo;
        if (BK) BK.setBpm(state.tempo);
      });
    }
    var metroBtn = $('#btn-metronome');
    if (metroBtn) {
      metroBtn.addEventListener('click', function () {
        if (state.metronomeOn) {
          A.stop();
          state.metronomeOn = false;
          metroBtn.classList.remove('is-playing');
        } else {
          A.startMetronome(state.tempo);
          state.metronomeOn = true;
          metroBtn.classList.add('is-playing');
        }
      });
    }
    var search = $('#lib-search');
    if (search) {
      var timer = null;
      search.addEventListener('input', function () {
        clearTimeout(timer);
        timer = setTimeout(renderLickCards, 220);
      });
      $('#lib-diff').addEventListener('change', renderLickCards);
    }

    var tunerBtn = $('#btn-tuner');
    if (tunerBtn) {
      tunerBtn.addEventListener('click', function () {
        if (window.JGATUNER) window.JGATUNER.open({ theme: 'jazz' });
        else toast('튜너를 불러오지 못했습니다.', 'err');
      });
    }

    checkDb();
    loadRecents();
    Store.listSongs().then(function (songs) {
      state.songs = songs;
      renderSongPicker();
      var song = songs.filter(function (s) { return s.slug === 'all-the-things-you-are'; })[0] || songs[0];
      if (song) {
        /* 앱을 처음 열 때는 최근 목록 순서를 바꾸지 않는다 */
        loadSong(song.id, { remember: false });
      } else {
        toast('곡이 없습니다. [+ 새 곡 추가]로 시작하세요.', 'err');
      }
    }).catch(function () {
      if (!Store.isStatic && window.JGA_DATA) {
        state.songs = Store.pack().songs.map(function (p) {
          return Object.assign({}, p.song, { measure_count: p.measures.length, section_count: p.sections.length });
        });
        renderSongPicker();
        if (state.songs.length) loadSong(state.songs[0].id, { remember: false });
      }
    });
  }

  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', init);
  else init();

  window.JGAApp = {
    state: state,
    Store: Store,
    setView: setView,
    setTranspose: setTranspose,
    semitones: semis,
    lickFitOffset: lickFitOffset,
    loadSong: loadSong,
    renderEditor: renderEditor,
    openSongModal: openSongModal,
    deleteCurrentSong: deleteCurrentSong,
    chartTextFromState: chartTextFromState,
    backing: {
      state: state.backing,
      bars: backingBars,
      range: backingRange,
      render: renderBackingBar,
      play: startBacking,
      stop: stopBacking,
      engine: function () { return BK; },
      recommend: recommendGroove
    },
    caged: {
      positions: CAGED_POSITIONS,
      dots: scaleDots,
      render: renderCagedBlock,
      state: state.caged
    },
    editor: {
      notes: editorNotes,
      add: editorAdd,
      cursor: editorCursor,
      tab: function () { var p = $('#ed-tab'); return p ? p.textContent : ''; },
      setChords: function (txt) { state.editor.chords = String(txt || '').split(/\s+/).filter(Boolean); refreshEditor(); },
      setDur: function (d) { state.editor.dur = Number(d); state.editor.mode = 'note'; }
    }
  };
})();
