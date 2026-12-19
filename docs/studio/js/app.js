/*!
 * GUITAR STUDIO — app.js
 * 연습 목록 · 곡 상세 · 코드 루프 플레이어 · 따라 치기 가이드 · 타이머/기록/메모 · .mid 가져오기
 */
(function () {
  'use strict';
  var T = window.GSTheory, E = window.GSEngine;
  var INDEX = window.GS_INDEX || { songs: [], count: 0, jazz: 0, rock: 0 };
  var $ = function (id) { return document.getElementById(id); };
  function esc(s) {
    return String(s == null ? '' : s).replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;').replace(/'/g, '&#39;');
  }
  function pad2(n) { return (n < 10 ? '0' : '') + n; }
  function clamp(n, a, b) { return Math.max(a, Math.min(b, n)); }
  function mod(n, m) { return ((n % m) + m) % m; }

  /* ---------------------------------------------------- storage helpers */
  function lsGet(key, dflt) {
    try { var raw = localStorage.getItem(key); return raw == null ? dflt : JSON.parse(raw); } catch (e) { return dflt; }
  }
  function lsSet(key, val) {
    try { localStorage.setItem(key, JSON.stringify(val)); return true; } catch (e) { return false; }
  }
  function lsDel(key) { try { localStorage.removeItem(key); } catch (e) { } }

  /* ---------------------------------------------------- state */
  var state = {
    view: 'list', tab: 'jazz', query: '',
    song: null, sectionIdx: 0, transpose: 0, bpm: 120,
    mastery: {}, records: [], notes: '', recordSel: 25,
    toggles: { backing: true, metronome: false, guideSound: true, countIn: true, loop: true, origTuning: true },
    guide: { notes: [], nowIdx: -1, nextIdx: -1, noteEls: [], tlStart: 0, pxPerBeat: 76, _lastScroll: 0 },
    guideNotes: [],
    timer: { total: 25 * 60, remain: 25 * 60, running: false, handle: null, _last: 0 },
    imported: {}, importedIds: [],
    _ui: {}
  };

  /* ---------------------------------------------------- tiny DOM */
  function setText(id, val) {
    var el = $(id); if (!el) return;
    if (el.textContent !== String(val)) el.textContent = val;
  }
  function toast(msg) {
    var el = $('toast'); if (!el) return;
    el.textContent = msg; el.classList.add('show');
    clearTimeout(toast._t);
    toast._t = setTimeout(function () { el.classList.remove('show'); }, 2200);
  }

  /* ---------------------------------------------------- helpers */
  function flatNow() { return T.isFlatKey(T.transposeKeyName(state.song.key || 'C', state.transpose)); }
  function tuningShift() { return (state.song && state.song.tuning === 'Eb' && !state.toggles.origTuning) ? 1 : 0; }
  function displayOpen() {
    var s = state.song;
    if (!s) return T.TUNING.standard.open;
    if (s.tuning === 'Eb' && !state.toggles.origTuning) return T.TUNING.standard.open;
    return (T.TUNING[s.tuning] || T.TUNING.standard).open;
  }
  function bpmBounds() {
    var orig = (state.song && state.song.tempo) || 120;
    return { min: Math.max(30, Math.round(orig * 0.4)), max: Math.max(Math.round(orig * 1.2), orig + 10) };
  }
  function keyChipText() {
    var s = state.song; if (!s) return '';
    if (s.genre === 'jazz') return T.transposeKeyName(s.keyLabel || s.key, state.transpose).replace(/ Major$/, ' Major').replace(/ Minor$/, ' Minor');
    var parts = String(s.scaleName || s.key || '').split(' ');
    var root = parts.shift() || '';
    var suffix = parts.join(' ');
    var tr = T.transposeKeyName(root, state.transpose);
    return tr + (suffix ? ' ' + suffix : '');
  }
  function tuningChipText() {
    var s = state.song;
    if (s.tuning === 'Eb') return '튜닝 반음 다운 (Eb)';
    return '튜닝 스탠다드';
  }
  function todayStr() {
    var d = new Date();
    return d.getFullYear() + '-' + pad2(d.getMonth() + 1) + '-' + pad2(d.getDate());
  }
  function nowHM() { var d = new Date(); return pad2(d.getHours()) + ':' + pad2(d.getMinutes()); }
  function masteryPctOf(nSec, m) {
    if (!nSec) return 0;
    var sum = 0;
    for (var i = 0; i < nSec; i++) sum += (m['s' + i] || 0);
    return Math.round(sum / (nSec * 3) * 100);
  }
  function songMasteryPct(song) { return masteryPctOf((song.sections || []).length, state.mastery); }
  function summaryMasteryPct(s) { return masteryPctOf(s.nSec || 0, lsGet('gs:song:' + s.id + ':mastery', {}) || {}); }

  function slugify(text) {
    return String(text || 'midi').toLowerCase().replace(/['’"]/g, '').replace(/[^a-z0-9가-힣]+/g, '-').replace(/^-+|-+$/g, '').slice(0, 40) || 'midi';
  }

  /* ==================================================== boot & data */
  function loadImported() {
    state.imported = {}; state.importedIds = [];
    var ids = lsGet('gs:imported:index', []) || [];
    ids.forEach(function (id) {
      var song = lsGet('gs:imported:' + id, null);
      if (song && song.id) { state.imported[id] = song; state.importedIds.push(id); window.GS_DATA = window.GS_DATA || {}; window.GS_DATA[id] = song; }
    });
  }
  function summaryOfImported(song) {
    return {
      id: song.id, genre: 'imported', title: song.title, artist: song.subtitle || '내가 가져온 MIDI',
      key: song.key, scaleName: song.scaleName || song.key, tempo: song.tempo, tuning: song.tuning || 'standard',
      difficulty: song.difficulty || '가져온 곡', hasMidi: true, hasGuide: song.hasGuide, nSec: (song.sections || []).length,
      search: (song.title + ' ' + (song.subtitle || '') + ' 가져온').toLowerCase()
    };
  }

  function prepareSong(song) {
    var guide = (song.guide && song.guide.notes) ? song.guide.notes : [];
    (song.sections || []).forEach(function (sec, i) {
      var ps = sec.startBeat;
      if (guide.length && i === 0) {
        for (var k = 0; k < guide.length; k++) {
          var nb = guide[k][0];
          if (nb >= sec.startBeat - 1.6 && nb < sec.startBeat - 1e-6) { ps = Math.min(ps, nb); break; }
          if (nb > sec.startBeat) break;
        }
      }
      sec.playStart = ps;
    });
    return song;
  }

  function loadSongData(id) {
    if (window.GS_DATA && window.GS_DATA[id]) return Promise.resolve(window.GS_DATA[id]);
    if (state.imported[id]) return Promise.resolve(state.imported[id]);
    return new Promise(function (resolve, reject) {
      var chunk = (window.GS_CHUNK_MAP && window.GS_CHUNK_MAP[id] !== undefined) ? window.GS_CHUNK_MAP[id] : null;
      var sc = document.createElement('script');
      sc.src = (chunk !== null) ? ('data/chunks/' + chunk + '.js') : ('data/s/' + id + '.js');
      sc.onload = function () {
        if (window.GS_DATA && window.GS_DATA[id]) resolve(window.GS_DATA[id]);
        else reject(new Error('곡 데이터를 찾지 못했어요'));
      };
      sc.onerror = function () { reject(new Error('곡 데이터를 불러오지 못했어요. 인터넷 연결 대신 앱 안의 파일을 확인해 주세요.')); };
      document.head.appendChild(sc);
    });
  }

  /* ==================================================== list view */
  function getMeta(id) {
    for (var i = 0; i < INDEX.songs.length; i++) if (INDEX.songs[i].id === id) return INDEX.songs[i];
    if (state.imported[id]) return summaryOfImported(state.imported[id]);
    return null;
  }

  function renderList() {
    $('tabJazz').classList.toggle('active', state.tab === 'jazz');
    $('tabRock').classList.toggle('active', state.tab === 'rock');
    $('cntJazz').textContent = INDEX.jazz;
    $('cntRock').textContent = INDEX.rock;
    $('brandSub').textContent = '원곡 MIDI ' + INDEX.count + '곡 · 재즈 ' + INDEX.jazz + ' · 락 ' + INDEX.rock + ' · 오프라인 재생';

    // recent chips
    var recent = (lsGet('gs:recent', []) || []).map(getMeta).filter(Boolean);
    var rr = $('recentRow');
    if (recent.length) {
      rr.classList.remove('hidden');
      rr.innerHTML = '<span class="recent-label">최근 고른 곡</span>' + recent.map(function (s) {
        return '<button type="button" class="recent-chip" data-act="open-song" data-id="' + esc(s.id) + '"><b>' + (s.genre === 'jazz' ? '🎷' : s.genre === 'rock' ? '🤘' : '📥') + '</b>' + esc(s.title) + '</button>';
      }).join('');
    } else { rr.classList.add('hidden'); rr.innerHTML = ''; }

    // imported block (both tabs)
    var imp = state.importedIds.map(function (id) { return state.imported[id]; });
    var ib = $('importedBlock');
    if (imp.length) {
      ib.classList.remove('hidden');
      $('importedCount').textContent = imp.length + '곡';
      $('importedList').innerHTML = imp.map(function (song) {
        var s = summaryOfImported(song);
        var pct = summaryMasteryPct(s);
        return '<div class="song-card has-del" data-act="open-song" data-id="' + esc(s.id) + '">' +
          '<div class="sc-top"><div class="sc-title"><strong>' + esc(s.title) + '</strong><span>' + esc(s.artist) + '</span></div>' +
          '<div class="sc-pct">' + pct + '%<small>숙련도</small></div></div>' +
          '<div class="sc-chips"><span class="chip gold">' + esc(s.scaleName || s.key) + '</span><span class="chip">약 ' + s.tempo + ' BPM</span>' +
          '<span class="chip">' + esc(s.difficulty) + '</span><span class="chip dim">가져온 MIDI</span></div>' +
          '<div class="sc-bar"><i style="width:' + pct + '%"></i></div>' +
          '<button type="button" class="sc-del" data-act="import-del" data-id="' + esc(s.id) + '">지우기</button>' +
          '</div>';
      }).join('');
    } else { ib.classList.add('hidden'); }

    // main list
    var q = state.query.trim().toLowerCase();
    var list = INDEX.songs.filter(function (s) { return s.genre === state.tab; });
    if (q) list = list.filter(function (s) { return (s.search || '').indexOf(q) >= 0 || (s.title || '').toLowerCase().indexOf(q) >= 0; });
    $('songList').innerHTML = list.map(function (s) {
      var pct = summaryMasteryPct(s);
      return '<button type="button" class="song-card" data-act="open-song" data-id="' + esc(s.id) + '">' +
        '<div class="sc-top"><div class="sc-title"><strong>' + esc(s.title) + '</strong><span>' + esc(s.artist) + '</span></div>' +
        '<div class="sc-pct">' + pct + '%<small>숙련도</small></div></div>' +
        '<div class="sc-chips"><span class="chip gold">' + (s.genre === 'jazz' ? '키 ' : '키 ') + esc(s.scaleName || s.key) + '</span>' +
        '<span class="chip">약 ' + s.tempo + ' BPM</span>' +
        '<span class="chip">' + esc(s.difficulty) + '</span>' +
        (s.tuning === 'Eb' ? '<span class="chip">Eb 튜닝</span>' : '') +
        (!s.hasMidi ? '<span class="chip dim">차트 반주</span>' : (!s.hasGuide ? '<span class="chip dim">차트 반주</span>' : '')) +
        '</div>' +
        '<div class="sc-bar"><i style="width:' + pct + '%"></i></div>' +
        '</button>';
    }).join('');
    $('emptyList').classList.toggle('hidden', list.length > 0);
    $('listCount').textContent = (q ? '검색 ' : '') + list.length + '곡';
    var totalPct = 0, done = 0;
    list.forEach(function (s) { var p = summaryMasteryPct(s); totalPct += p; if (p >= 100) done++; });
    $('listProgress').textContent = list.length ? ('평균 숙련도 ' + Math.round(totalPct / list.length) + '% · 완성 ' + done + '곡') : '';
  }

  function updateRecent(id) {
    var recent = lsGet('gs:recent', []) || [];
    recent = recent.filter(function (x) { return x !== id; });
    recent.unshift(id);
    lsSet('gs:recent', recent.slice(0, 3));
  }

  /* ==================================================== open / close song */
  function openSong(id) {
    if (E.P.playing) E.stop(false);
    loadSongData(id).then(function (raw) {
      var song = prepareSong(raw);
      state.song = song;
      state.sectionIdx = 0;
      state.transpose = clamp(Number(lsGet('gs:song:' + id + ':transpose', 0)) || 0, -6, 6);
      state.mastery = lsGet('gs:song:' + id + ':mastery', {}) || {};
      state.records = lsGet('gs:song:' + id + ':records', []) || [];
      state.toggles.origTuning = true;
      state.notes = lsGet('gs:song:' + id + ':notes', '') || '';
      state.recordSel = 25;
      var orig = song.tempo || 120;
      var b = Number(lsGet('gs:song:' + id + ':bpm', orig)) || orig;
      var bb = { min: Math.max(30, Math.round(orig * 0.4)), max: Math.max(Math.round(orig * 1.2), orig + 10) };
      state.bpm = clamp(Math.round(b), bb.min, bb.max);
      state.guideNotes = transposedGuideNotes(song, state.transpose);
      stopTimer(true); state.timer.total = 25 * 60; state.timer.remain = 25 * 60; state.timer.running = false;
      updateRecent(id);
      state.view = 'detail';
      showView('detail');
      renderDetail();
      window.scrollTo(0, 0);
    }).catch(function (err) { toast(err && err.message ? err.message : '곡을 열지 못했어요'); });
  }

  function closeSong() {
    if (E.P.playing) E.stop(false);
    stopTimer(true);
    state.song = null;
    state.view = 'list';
    showView('list');
    renderList();
    window.scrollTo(0, 0);
  }

  function showView(v) {
    $('view-list').classList.toggle('hidden', v !== 'list');
    $('view-detail').classList.toggle('hidden', v !== 'detail');
    $('barBack').classList.toggle('hidden', v !== 'detail');
    $('mini').classList.toggle('show', v === 'detail');
  }

  /* ==================================================== transposition helpers */
  function transposedGuideNotes(song, t) {
    if (!song.guide || !song.guide.notes) return [];
    if (!t) return song.guide.notes;
    var open = (T.TUNING[song.tuning] || T.TUNING.standard).open;
    var prevFret = 7;
    return song.guide.notes.map(function (r) {
      var b = r[0], d = r[1], n = r[2] + t, v = r[3], s = r[4], f = r[5];
      var f2 = n - open[s];
      if (f2 < 0 || f2 > 22) {
        var best = null;
        for (var si = 0; si < 6; si++) {
          var ff = n - open[si];
          if (ff >= 0 && ff <= 22) { var cost = Math.abs(ff - prevFret); if (!best || cost < best.cost) best = { s: si, f: ff, cost: cost }; }
        }
        if (best) { s = best.s; f = best.f; }
        else {
          while (n - open[5] > 22) n -= 12;
          while (n - open[0] < 0) n += 12;
          for (var sj = 0; sj < 6; sj++) { var f4 = n - open[sj]; if (f4 >= 0 && f4 <= 22) { s = sj; f = f4; break; } }
        }
      } else f = f2;
      prevFret = f;
      return [b, d, n, v, s, f];
    });
  }

  /* ==================================================== detail skeleton */
  function renderDetail() {
    var song = state.song;
    var v = $('view-detail');
    v.innerHTML =
      '<div class="back-pill" data-act="back">← 연습 목록</div>' +
      '<h1 class="hero-title" id="heroTitle">' + esc(song.title) + '</h1>' +
      '<p class="hero-sub" id="heroSub"></p>' +
      '<div class="hero-chips" id="heroChips"></div>' +
      '<div class="detail-cols">' +
        '<div class="col">' +
          '<div class="card tone-card" id="toneCard">' +
            '<div class="tone-row"><span class="tone-key">기타</span><span class="tone-val" id="toneGuitar"></span></div>' +
            '<div class="tone-row"><span class="tone-key">톤</span><span class="tone-val" id="toneTone"></span></div>' +
            '<div class="tone-row"><span class="tone-key">스케일</span><span class="tone-val" id="toneScale"></span></div>' +
          '</div>' +

          '<div class="card player-card" id="playerCard">' +
            '<div class="card-head"><h2>코드 루프 플레이어</h2><span class="live-dot"></span></div>' +
            '<div class="sec-chips" id="secChips"></div>' +
            '<div class="chord-flow" id="chordFlow"></div>' +
            '<div class="bpm-row"><div id="bpmBig" class="mono">120</div><div class="bpm-meta"><div class="l1" id="bpmMeta"></div>' +
              '<div class="bpm-dots" id="bpmDots"><i></i><i></i><i></i><i></i></div></div></div>' +
            '<div class="player-main">' +
              '<button type="button" class="play-big" id="playBig" data-act="play-toggle" aria-label="재생 / 정지">▶</button>' +
              '<div class="player-controls">' +
                '<input class="bpm-slider" id="bpmSlider" type="range" min="40" max="240" step="1" aria-label="BPM">' +
                '<div class="quick-row">' +
                  '<button type="button" class="q-btn small" data-act="bpm-minus">-5</button>' +
                  '<button type="button" class="q-btn small" data-act="bpm-plus">+5</button>' +
                  '<button type="button" class="q-btn" data-act="bpm-pct" data-pct="70">원곡 70%</button>' +
                  '<button type="button" class="q-btn" data-act="bpm-pct" data-pct="85">원곡 85%</button>' +
                  '<button type="button" class="q-btn" data-act="bpm-orig" data-pct="100">원곡 템포</button>' +
                '</div>' +
              '</div>' +
            '</div>' +
            '<div class="toggles" id="playerToggles"></div>' +
            '<p class="player-tip" id="playerTip"></p>' +
            '<p class="player-note hidden" id="playerNote"></p>' +
          '</div>' +

          '<div class="card" style="padding:14px 12px 10px">' +
            '<div class="card-head" style="padding:0 4px"><h2 style="font-size:14px;color:var(--text-2)">코드 다이어그램</h2><span class="diagram-hint">눌러서 소리 듣기</span></div>' +
            '<div class="diagram-strip" id="diagramStrip"></div>' +
          '</div>' +

          '<h2 class="sec-title">섹션별 연습</h2>' +
          '<div id="secCards"></div>' +
        '</div>' +
        '<div class="col">' +
          '<div class="sec-title-sub"><h2>따라 치기 가이드</h2><span id="guideMeta"></span></div>' +
          '<div id="guideHost"></div>' +

          '<div class="card timer-card" id="timerCard">' +
            '<div class="tc-top"><div><h2>25분 세션 타이머</h2><p class="tc-sub">한 번에 오래보다, 짧게 자주가 이겨요.</p></div>' +
            '<div class="timer-clock mono" id="timerClock">25:00</div></div>' +
            '<div class="timer-bar"><i id="timerBar"></i></div>' +
            '<div class="tc-btns"><button type="button" class="tc-btn primary" id="timerStart" data-act="timer-start">시작</button>' +
            '<button type="button" class="tc-btn" id="timerReset" data-act="timer-reset">리셋</button></div>' +
          '</div>' +

          '<div class="card" id="recordCard">' +
            '<h2 class="rec-title">오늘 연습 기록</h2>' +
            '<div class="rec-chips" id="recChips"></div>' +
            '<div class="rec-label">한 줄 메모 <small>(선택)</small></div>' +
            '<input class="text-input" id="recMemo" type="text" maxlength="80" placeholder="예: Bm→Bb 전환이 드디어 붙음">' +
            '<button type="button" class="rec-save" id="recSave" data-act="rec-save">25분 기록하기</button>' +
            '<div class="rec-list" id="recList"></div>' +
          '</div>' +

          '<h2 class="sec-title" style="font-size:20px">연습 메모</h2>' +
          '<textarea class="notes-area" id="notesArea" placeholder="세팅, 막히는 부분, 다음에 할 것... 예) 벌스 D→C→G 전환에서 왼손이 늦음"></textarea>' +
          '<div class="notes-state" id="notesState"></div>' +
          '<div style="height:10px"></div>' +
        '</div>' +
      '</div>';

    renderHero();
    var tg = song.toneGuide || {};
    setText('toneGuitar', tg.guitar || '깁슨 레스폴 — 넥 픽업, 톤 7.');
    setText('toneTone', tg.tone || '비브로챔프 클린 + TS808은 게인 최소.');
    setText('toneScale', tg.scale || '');

    // engine load
    E.load(song, {
      sectionIndex: 0, bpm: state.bpm, userTranspose: state.transpose, tuningShift: tuningShift(),
      loop: state.toggles.loop, countIn: state.toggles.countIn, guideSound: state.toggles.guideSound,
      backing: state.toggles.backing, metronome: state.toggles.metronome
    });
    syncEngineToggles();

    renderPlayerSection();
    renderToggles();
    updateBpmUI();
    renderSectionCards();
    buildGuide();
    renderTimer();
    renderRecords();
    var ta = $('notesArea'); if (ta) ta.value = state.notes || '';
    setText('notesState', '');
    updateTransportUI();
    updateMini();
  }

  function renderHero() {
    var song = state.song;
    setText('heroTitle', song.title);
    var sub = song.subtitle || song.artist || '';
    if (song.genre === 'rock') sub = song.subtitle || song.artist;
    if (song.genre === 'jazz') sub = (song.artist || '') + (song.form ? ' · ' + song.form : '');
    if (song.genre === 'imported') sub = song.subtitle || '내가 가져온 MIDI';
    setText('heroSub', sub);
    var chips = $('heroChips'); if (!chips) return;
    var pct = songMasteryPct(song);
    var html = '';
    html += '<span class="chip gold">키 ' + esc(keyChipText()) + '</span>';
    html += '<span class="chip">약 ' + song.tempo + ' BPM</span>';
    html += '<span class="chip">' + esc(tuningChipText()) + '</span>';
    html += '<span class="chip">난이도 ' + esc(song.difficulty || '중급') + '</span>';
    html += '<span class="chip" id="heroPct">숙련도 ' + pct + '%</span>';
    html += '<span class="trans-box">반음 <button type="button" data-act="trans-down" aria-label="반음 내리기"' + (state.transpose <= -6 ? ' disabled' : '') + '>−</button>' +
      '<b id="transVal">' + (state.transpose > 0 ? '+' : '') + state.transpose + '</b>' +
      '<button type="button" data-act="trans-up" aria-label="반음 올리기"' + (state.transpose >= 6 ? ' disabled' : '') + '>＋</button></span>';
    chips.innerHTML = html;
  }

  /* ==================================================== player section UI */
  function renderPlayerSection() {
    var song = state.song;
    var secs = song.sections || [];
    var sec = secs[state.sectionIdx] || secs[0];
    // section chips
    var sc = $('secChips'); if (sc) {
      sc.innerHTML = secs.map(function (s, i) {
        return '<button type="button" class="sec-chip' + (i === state.sectionIdx ? ' active' : '') + '" data-act="sec-chip" data-sec="' + i + '">' + esc(s.chip || s.label || s.code || ('섹션 ' + (i + 1))) + '</button>';
      }).join('');
    }
    // chord flow
    var cf = $('chordFlow');
    if (cf) {
      var flat = flatNow();
      if (!sec || !sec.chords || !sec.chords.length) {
        cf.innerHTML = '<div class="chord-flow-empty">이 섹션에는 코드 차트가 없어요' + (song.hasMidi ? ' — 원곡 MIDI 트랙을 그대로 들으며 연습해요.' : '.') + '</div>';
      } else {
        var parts = [];
        sec.chords.forEach(function (c, i) {
          var nm = T.transposeChordName(c.name, state.transpose, flat);
          var cls = 'c-tile' + (c.roman && /^V|^vii|^II/.test(c.roman) ? ' accent' : '');
          parts.push('<span class="c-pair"><button type="button" class="' + cls + '" data-act="chord-tap" data-chord="' + esc(nm) + '" title="눌러서 코드 소리 듣기">' + esc(nm) + '</button>' +
            (i < sec.chords.length - 1 ? '<span class="c-arrow">→</span>' : '') + '</span>');
        });
        cf.innerHTML = parts.join('');
      }
    }
    // tip
    var tip = sec ? (sec.tip || '') : '';
    setText('playerTip', tip);
    var pn = $('playerNote');
    if (pn) {
      if (!song.hasMidi || !(song.tracks && song.tracks.length)) {
        pn.classList.remove('hidden');
        pn.textContent = '원곡 MIDI가 없는 곡이라서, 실제 코드 차트(화성)로 만든 반주가 나와요. (가짜 멜로디는 넣지 않았어요)';
      } else if (song.guideSource) {
        pn.classList.remove('hidden');
        pn.textContent = '가이드 출처: ' + song.guideSource + (song.tuneNote ? ' · ' + song.tuneNote : '');
      } else { pn.classList.add('hidden'); }
    }
    renderDiagramStrip(sec);
    // mini label
    updateMini();
  }

  function renderDiagramStrip(sec) {
    var host = $('diagramStrip'); if (!host) return;
    var song = state.song;
    if (!sec || !sec.chords || !sec.chords.length) { host.innerHTML = '<div class="chord-flow-empty">표시할 코드가 없어요</div>'; return; }
    var flat = flatNow();
    var seen = {}, names = [];
    sec.chords.forEach(function (c) {
      var nm = T.transposeChordName(c.name, state.transpose, flat);
      if (!seen[nm]) { seen[nm] = 1; names.push(nm); }
    });
    names = names.slice(0, 16);
    host.innerHTML = names.map(function (nm) {
      var shape = T.chordShape(nm, { jazz: song.genre === 'jazz' || (song.toneGuide && /드롭|셸/.test(song.toneGuide.guitar || '')), flat: flat });
      return '<button type="button" class="diagram-card" data-act="chord-tap" data-chord="' + esc(nm) + '">' +
        '<div class="dc-name">' + esc(nm) + '</div><div class="dc-sub">' + esc(shape.label || '') + '</div>' + chordSVG(shape) + '</button>';
    }).join('');
  }

  function chordSVG(shape) {
    var W = 108, H = 128;
    var left = 16, right = 96, top = 26, bottom = 106; // 6 strings x 5 frets? 4 fret spaces (80px)
    var frets = shape.frets || []; var base = shape.baseFret || 1;
    var played = frets.filter(function (f) { return f > 0; });
    // 4 fret display window starting at base
    var stringGap = (right - left) / 5, fretGap = (bottom - top) / 4;
    var s = [];
    s.push('<svg viewBox="0 0 ' + W + ' ' + H + '" aria-hidden="true">');
    // nut / top line
    s.push('<line x1="' + left + '" y1="' + top + '" x2="' + right + '" y2="' + top + '" stroke="' + (base <= 1 ? '#E9DFC8' : '#7d7464') + '" stroke-width="' + (base <= 1 ? 3 : 1.4) + '"/>');
    for (var f = 1; f <= 4; f++) {
      var y = top + f * fretGap;
      s.push('<line x1="' + left + '" y1="' + y + '" x2="' + right + '" y2="' + y + '" stroke="#5a5346" stroke-width="1"/>');
    }
    for (var i = 0; i < 6; i++) {
      var x = left + i * stringGap;
      s.push('<line x1="' + x + '" y1="' + top + '" x2="' + x + '" y2="' + bottom + '" stroke="#6b6355" stroke-width="1.1"/>');
      var fr = frets[i];
      var cx = x;
      if (fr === -1) s.push('<text x="' + cx + '" y="' + (top - 8) + '" text-anchor="middle" fill="#857c6c" font-size="11" font-family="JetBrains Mono, monospace">×</text>');
      else if (fr === 0) s.push('<circle cx="' + cx + '" cy="' + (top - 12) + '" r="4" fill="none" stroke="#cfc5b0" stroke-width="1.4"/>');
      else if (fr > 0) {
        var fi = fr - base;
        if (fi < 0) fi = 0; if (fi > 3) fi = 3;
        var cy = top + fi * fretGap + fretGap / 2;
        s.push('<circle cx="' + cx + '" cy="' + cy + '" r="6.2" fill="#F5B335"/>');
      }
    }
    if (base > 1) s.push('<text x="4" y="' + (top + 12) + '" fill="#968D7D" font-size="9.5" font-family="JetBrains Mono, monospace">' + base + 'fr</text>');
    s.push('</svg>');
    return s.join('');
  }

  /* ==================================================== toggles / bpm */
  function renderToggles() {
    var host = $('playerToggles'); if (!host) return;
    var song = state.song;
    var html = '';
    html += '<button type="button" class="tog' + (state.toggles.backing ? ' on' : '') + '" data-act="toggle" data-toggle="backing"><i class="dot"></i>반주</button>';
    html += '<button type="button" class="tog' + (state.toggles.metronome ? ' on' : '') + '" data-act="toggle" data-toggle="metronome"><i class="dot"></i>메트로놈</button>';
    if (song.tuning === 'Eb') {
      html += '<button type="button" class="tog' + (state.toggles.origTuning ? ' on' : '') + '" data-act="toggle" data-toggle="origTuning"><i class="dot"></i>원곡 Eb 튜닝으로 재생</button>';
    }
    host.innerHTML = html;
  }
  function syncTogglesUI() {
    document.querySelectorAll('[data-act="toggle"]').forEach(function (el) {
      var name = el.getAttribute('data-toggle');
      el.classList.toggle('on', !!state.toggles[name]);
    });
    var mb = $('miniBack'); if (mb) mb.classList.toggle('on', !!state.toggles.backing);
  }
  function syncEngineToggles() {
    ['backing', 'metronome', 'guideSound', 'countIn', 'loop'].forEach(function (k) {
      E.setToggle(k, state.toggles[k]);
    });
  }
  function updateBpmUI() {
    var song = state.song; if (!song) return;
    var bb = bpmBounds();
    var b = state.bpm;
    setText('bpmBig', b);
    var pct = Math.round(b / (song.tempo || 120) * 100);
    var meta = $('bpmMeta');
    if (meta) meta.innerHTML = 'BPM · 원곡 <b>' + (song.tempo || 120) + '</b> · ' + pct + '%';
    var dots = $('bpmDots');
    if (dots) {
      var lit = clamp(Math.round(pct / 25), 1, 4);
      Array.prototype.forEach.call(dots.children, function (d, i) { d.classList.toggle('on', i < lit); });
    }
    var sl = $('bpmSlider');
    if (sl) {
      sl.min = bb.min; sl.max = bb.max; sl.value = b;
      var p = (b - bb.min) / Math.max(1, bb.max - bb.min) * 100;
      sl.style.setProperty('--pct', p + '%');
    }
    updateMini();
  }
  function setBpm(v, opts) {
    var bb = bpmBounds();
    var b = clamp(Math.round(v), bb.min, bb.max);
    if (b === state.bpm) { updateBpmUI(); return; }
    state.bpm = b;
    if (state.song) lsSet('gs:song:' + state.song.id + ':bpm', b);
    E.setBpm(b);
    updateBpmUI();
  }
  function updateMini() {
    var song = state.song; if (!song) return;
    var secs = song.sections || [];
    var sec = secs[state.sectionIdx] || secs[0] || {};
    setText('miniSec', sec.chip || sec.name || '연습');
    setText('miniBpm', state.bpm + ' BPM');
    var mp = $('miniPlay'), pb = $('playBig');
    var playing = E.P.playing;
    if (mp) mp.textContent = playing ? '■' : '▶';
    if (pb) { pb.textContent = playing ? '■' : '▶'; pb.classList.toggle('playing', playing); }
    var gp = $('guidePlay'); if (gp) { gp.textContent = playing ? '■ 정지' : '▶ 재생'; gp.classList.toggle('stop', playing); }
    var pc = $('playerCard'); if (pc) pc.classList.toggle('playing', playing);
  }
  function updateTransportUI() { updateMini(); }

  /* ==================================================== section cards */
  function renderSectionCards() {
    var host = $('secCards'); if (!host || !state.song) return;
    var song = state.song;
    var lv = ['아직', '연습 중', '익숙함', '완성'];
    host.innerHTML = (song.sections || []).map(function (sec, i) {
      var cur = (state.mastery[sec.id] || 0);
      var barsN = Math.max(1, Math.round((sec.endBeat - (sec.playStart != null ? sec.playStart : sec.startBeat)) / (song.barLen || 4)));
      var guideBtn;
      if ((song.guide && song.guide.notes && song.guide.notes.length) || (sec.guideFallback && sec.guideFallback.length)) {
        guideBtn = '<button type="button" class="guide-link" data-act="sec-guide" data-sec="' + i + '">가이드로 따라 치기</button>';
      } else {
        guideBtn = '<span class="guide-link disabled">가이드 없음 · 차트 반주로 연습</span>';
      }
      var mhtml = lv.map(function (name, l) {
        return '<button type="button" class="' + (cur === l ? 'on' : '') + '" data-act="mastery" data-sec="' + i + '" data-level="' + l + '">' + name + '</button>';
      }).join('');
      return '<div class="sec-card' + (i === state.sectionIdx ? ' current' : '') + '" id="secCard' + i + '">' +
        '<div class="sc-head"><div style="flex:1;min-width:0"><h3>' + esc(sec.name || sec.chip || ('섹션 ' + (i + 1))) + '</h3>' +
        '<p class="sc-role">' + esc(sec.roleDesc || '') + (sec.keyCenter ? ' · ' + esc(sec.keyCenter) : '') + '</p></div>' +
        '<button type="button" class="practice-btn" data-act="sec-practice" data-sec="' + i + '">▶ 연습</button></div>' +
        '<p class="sec-tip">' + esc(sec.tip || '') + '</p>' +
        guideBtn +
        '<div class="mast">' + mhtml + '</div>' +
        '</div>';
    }).join('');
  }
  function updateSectionCardsSelection() {
    var song = state.song; if (!song) return;
    (song.sections || []).forEach(function (sec, i) {
      var el = $('secCard' + i); if (!el) return;
      el.classList.toggle('current', i === state.sectionIdx);
      Array.prototype.forEach.call(el.querySelectorAll('.mast button'), function (b) {
        b.classList.toggle('on', Number(b.getAttribute('data-level')) === (state.mastery[sec.id] || 0));
      });
    });
  }

  /* ==================================================== select section */
  function selectSection(idx, opts) {
    opts = opts || {};
    var song = state.song; if (!song) return;
    idx = clamp(idx, 0, (song.sections || []).length - 1);
    state.sectionIdx = idx;
    E.setRegion(idx, { keepPlaying: false });
    state.guideNotes = transposedGuideNotes(song, state.transpose);
    renderPlayerSection();
    renderSectionCards();
    buildGuide();
    updateTransportUI();
  }

  /* ==================================================== follow-along guide */
  function getSectionGuideNotes(song, idx, gnotes) {
    var sec = song.sections[idx];
    var start = (sec.playStart != null ? sec.playStart : sec.startBeat) - 0.001;
    if (idx > 0) start = sec.startBeat - 0.001;
    var end = sec.endBeat - 0.001;
    return gnotes.filter(function (n) { return n[0] >= start && n[0] < end; });
  }
  /** 섹션 가이드: 리드/멜로디 → 없으면 그 섹션의 폴백 탑노트(원곡 MIDI) */
  function currentSectionGuide(song, idx) {
    var lead = getSectionGuideNotes(song, idx, state.guideNotes);
    if (lead.length) return { notes: lead, source: song.guideSource || '원곡 MIDI' };
    var sec = song.sections[idx];
    if (sec && sec.guideFallback && sec.guideFallback.length) {
      var fb = transposedGuideNotes({ guide: { notes: sec.guideFallback }, tuning: song.tuning || 'standard' }, state.transpose);
      return { notes: fb, source: sec.guideSource || '원곡 MIDI 탑노트' };
    }
    return { notes: [], source: '' };
  }

  function buildGuide() {
    var song = state.song; if (!song) return;
    var sec = song.sections[state.sectionIdx];
    var host = $('guideHost'); var meta = $('guideMeta');
    var cg = currentSectionGuide(song, state.sectionIdx);
    var gn = cg.notes;
    state.guide.source = cg.source;
    E.setGuideRows(gn);
    state.guide.notes = gn; state.guide.nowIdx = -1; state.guide.nextIdx = -1; state.guide.noteEls = [];
    if (!gn.length) {
      if (meta) meta.textContent = (sec.chip || '') + ' · 가이드 없음';
      host.innerHTML = '<div class="card guide-empty-card" style="margin-top:12px"><p style="margin:0;font-size:13.5px;line-height:1.65;color:var(--text-2)">' +
        (song.hasMidi ? '이 섹션에는 가이드 음이 없어요. 다른 섹션을 골라 보세요.' : '이 곡은 원곡 MIDI 멜로디가 없어서 따라 치기 가이드를 만들 수 없어요. 위 <b style="color:var(--gold)">코드 루프 플레이어</b>의 코드 차트 반주에 맞춰 연주해요. (가짜 멜로디는 넣지 않았어요)') +
        '</p></div>';
      return;
    }
    // bar range
    var bars = song.bars || [4];
    var tlStart = (sec.playStart != null ? sec.playStart : sec.startBeat);
    var tlEnd = sec.endBeat;
    var firstBar = T.locateBar(bars, Math.max(0, tlStart + 0.001));
    var lastBar = T.locateBar(bars, Math.max(0, tlEnd - 0.001));
    var nBars = Math.max(1, lastBar - firstBar + 1);
    if (meta) meta.textContent = (sec.chip || '') + ' · ' + nBars + '마디 · ' + cg.source;

    host.innerHTML =
      '<div class="guide-card" id="guideCard">' +
        '<div class="guide-src"><span><b>' + esc(sec.name || sec.chip || '') + '</b></span><span>' + esc(cg.source) + '</span></div>' +
        '<div class="now-next">' +
          '<div class="nn-col now"><div class="nn-label">지금 이 음</div><div class="nn-val" id="nowVal">—</div><div class="nn-sub" id="nowSub"></div></div>' +
          '<div class="nn-col next"><div class="nn-label">다음 음</div><div class="nn-val" id="nextVal">—</div><div class="nn-sub" id="nextSub"></div></div>' +
        '</div>' +
        '<div class="guide-fret" id="gFret"></div>' +
        '<div class="gt-scroll" id="gtScroll"><div class="gt-track" id="gtTrack"></div></div>' +
        '<div class="countin-badge" id="countBadge">4</div>' +
        '<div class="guide-controls">' +
          '<div class="gc-row">' +
            '<button type="button" class="gbtn" id="guidePlay" data-act="play-toggle">' + (E.P.playing ? '■ 정지' : '▶ 재생') + '</button>' +
            '<button type="button" class="gbtn dark" id="guideStep" data-act="guide-step">한 음씩</button>' +
          '</div>' +
          '<div class="gc-row">' +
            '<button type="button" class="gt-tog' + (state.toggles.guideSound ? ' on' : '') + '" data-act="toggle" data-toggle="guideSound"><i class="dot"></i>가이드 음</button>' +
            '<button type="button" class="gt-tog' + (state.toggles.countIn ? ' on' : '') + '" data-act="toggle" data-toggle="countIn"><i class="dot"></i>카운트인</button>' +
            '<button type="button" class="gt-tog' + (state.toggles.loop ? ' on' : '') + '" data-act="toggle" data-toggle="loop"><i class="dot"></i>구간 반복</button>' +
          '</div>' +
        '</div>' +
      '</div>';
    state.guide.tlStart = tlStart;
    state.guide.tlEnd = tlEnd;
    state.guide.pxPerBeat = state.guide.pxPerBeat || 76;
    buildTimeline(song, bars, tlStart, tlEnd, gn);
    // 초기 표시
    var beat = E.P.playing ? E.currentBeat() : E.P.pausedBeat;
    if (beat < tlStart || beat >= tlEnd) beat = tlStart;
    updateGuideAtBeat(beat, true);
    var sc = $('gtScroll'); if (sc) sc.scrollLeft = 0;
  }

  function buildTimeline(song, bars, tlStart, tlEnd, gn) {
    var track = $('gtTrack'); if (!track) return;
    var starts = T.barStarts(bars);
    var px = 76;
    var padL = 26, gap = 10;
    var firstBar = T.locateBar(bars, Math.max(0, tlStart + 0.001));
    var lastBar = T.locateBar(bars, Math.max(0, tlEnd - 0.001));
    var barPos = {}; var x = padL;
    for (var bi = firstBar; bi <= lastBar; bi++) { var bts = bars[bi] || 4; var w = bts * px; barPos[bi] = { x0: x, w: w }; x += w + gap; }
    var totalW = x + padL;
    var H = 188;
    function stringY(row) { return 38 + row * 26; }
    var html = [];
    for (var r = 0; r < 6; r++) html.push('<div class="gt-string-line" style="top:' + stringY(r) + 'px;left:' + (padL - 6) + 'px;width:' + (totalW - padL * 2 + 12) + 'px"></div>');
    for (var b2 = firstBar; b2 <= lastBar; b2++) {
      var p = barPos[b2], bts2 = bars[b2] || 4;
      html.push('<div class="gt-bar" style="left:' + p.x0 + 'px;width:' + p.w + 'px;background-image:repeating-linear-gradient(90deg, rgba(255,255,255,0.055) 0 1px, transparent 1px ' + px + 'px);"></div>');
      html.push('<div class="gt-bar-num" style="left:' + (p.x0 + 12) + 'px">' + (b2 + 1) + '</div>');
      for (var bb = 1; bb < bts2; bb++) html.push('<div class="gt-beat-num" style="left:' + (p.x0 + bb * px - 3) + 'px">' + (bb + 1) + '</div>');
    }
    var noteMeta = [];
    gn.forEach(function (n, i) {
      var bi2 = T.locateBar(bars, n[0]);
      if (!barPos[bi2]) return;
      var nx = barPos[bi2].x0 + (n[0] - starts[bi2]) * px;
      var row = 5 - n[4]; if (row < 0 || row > 5) row = 0;
      noteMeta.push({ i: i, x: nx });
      html.push('<div class="gt-note" data-i="' + i + '" style="left:' + nx + 'px;top:' + stringY(row) + 'px">' + n[5] + '</div>');
    });
    html.push('<div class="gt-nowbox" id="gtNowBox"></div><div class="gt-nextbox" id="gtNextBox"></div>');
    track.style.width = totalW + 'px';
    track.style.height = H + 'px';
    track.innerHTML = html.join('');
    state.guide.noteEls = [];
    Array.prototype.forEach.call(track.querySelectorAll('.gt-note'), function (el) {
      state.guide.noteEls[Number(el.getAttribute('data-i'))] = el;
    });
    state.guide.bars = bars;
    state.guide.barPos = barPos;
    state.guide.starts = starts;
    state.guide.px = px; state.guide.padL = padL; state.guide.firstBar = firstBar; state.guide.lastBar = lastBar;
    state.guide._noteX = {};
    noteMeta.forEach(function (m) { state.guide._noteX[m.i] = m.x; });
  }

  function xOfBeat(beat) {
    var g = state.guide;
    if (!g.bars) return 0;
    var bars = g.bars, starts = g.starts;
    var b = clamp(beat, g.tlStart, g.tlEnd);
    var bi = T.locateBar(bars, Math.max(0, b - 1e-6));
    if (bi < g.firstBar) bi = g.firstBar;
    if (bi > g.lastBar) bi = g.lastBar;
    var p = g.barPos[bi];
    if (!p) return g.padL;
    var x = p.x0 + (b - starts[bi]) * g.px;
    if (x < p.x0) x = p.x0;
    if (x > p.x0 + p.w) x = p.x0 + p.w;
    return x;
  }

  function notePosText(n) {
    var s = n[4], f = n[5];
    var stringNo = 6 - s;
    var open = displayOpen();
    var midi = open[s] + f;
    var nm = T.noteName(midi, flatNow());
    if (f === 0) return stringNo + '번줄 개방현 ' + nm;
    return stringNo + '번줄 ' + f + '프렛 ' + nm;
  }
  function barBeatText(beat) {
    var song = state.song; var bars = (song && song.bars) || [4];
    var starts = T.barStarts(bars);
    var bi = T.locateBar(bars, Math.max(0, beat - 1e-6));
    var within = beat - starts[bi];
    var b = Math.floor(within + 1e-4) + 1;
    return (bi + 1) + '마디 ' + b + '박';
  }

  function updateGuideAtBeat(beat, force) {
    var g = state.guide, gn = g.notes;
    updateCountInUI();
    if (!gn || !gn.length) return;
    var idx = -1;
    for (var i = 0; i < gn.length; i++) { if (gn[i][0] <= beat + 0.06) idx = i; else break; }
    var nowIdx, nextIdx;
    if (idx < 0) { nowIdx = 0; nextIdx = gn.length > 1 ? 1 : -1; }
    else { nowIdx = idx; nextIdx = (idx + 1 < gn.length) ? idx + 1 : -1; }
    if (force || nowIdx !== g.nowIdx || nextIdx !== g.nextIdx) updateNowNext(nowIdx, nextIdx);
    // boxes
    var nb = $('gtNowBox'); if (nb) { var nx = g._noteX[g.nowIdx]; nb.style.left = (nx != null ? nx : xOfBeat(beat)) + 'px'; }
    var xb = $('gtNextBox');
    if (xb) {
      if (g.nextIdx >= 0 && g._noteX[g.nextIdx] != null) { xb.classList.add('show'); xb.style.left = g._noteX[g.nextIdx] + 'px'; }
      else xb.classList.remove('show');
    }
    // auto scroll (follow the live beat)
    var sc = $('gtScroll');
    if (sc) {
      var x = xOfBeat(beat);
      var target = x - sc.clientWidth * 0.30;
      var maxS = Math.max(0, sc.scrollWidth - sc.clientWidth);
      target = clamp(target, 0, maxS);
      if (Math.abs(sc.scrollLeft - target) > 80 && Date.now() - (g._lastScroll || 0) > 140) {
        g._lastScroll = Date.now();
        try { sc.scrollTo({ left: target, behavior: 'smooth' }); } catch (e) { sc.scrollLeft = target; }
      }
    }
  }

  function updateNowNext(nowIdx, nextIdx) {
    var g = state.guide, gn = g.notes;
    if (g.noteEls) {
      if (g.nowIdx >= 0 && g.noteEls[g.nowIdx]) g.noteEls[g.nowIdx].classList.remove('on');
      if (g.nextIdx >= 0 && g.noteEls[g.nextIdx]) g.noteEls[g.nextIdx].classList.remove('next');
    }
    g.nowIdx = nowIdx; g.nextIdx = nextIdx;
    var now = gn[nowIdx], next = nextIdx >= 0 ? gn[nextIdx] : null;
    setText('nowVal', now ? notePosText(now) : '—');
    setText('nowSub', now ? barBeatText(now[0]) : '');
    setText('nextVal', next ? notePosText(next) : '—');
    setText('nextSub', next ? barBeatText(next[0]) : '');
    if (g.noteEls) {
      if (now && g.noteEls[nowIdx]) g.noteEls[nowIdx].classList.add('on');
      if (next && g.noteEls[nextIdx]) g.noteEls[nextIdx].classList.add('next');
    }
    drawFretboard(now, next);
  }

  function drawFretboard(now, next) {
    var host = $('gFret'); if (!host) return;
    if (!now) { host.innerHTML = ''; return; }
    var W = 362, H = 152;
    var left = 40, right = W - 10, top = 24, bottom = H - 18;
    var nf = now[5], fr = next ? next[5] : nf;
    var minF = Math.min(nf, fr), maxF = Math.max(nf, fr);
    var lo = Math.max(1, Math.min(nf, fr) - 2);
    if (minF <= 1) lo = 1;
    if (maxF > lo + 5) lo = maxF - 5;
    if (lo < 1) lo = 1;
    var nFrets = 6;
    var colW = (right - left) / nFrets;
    var rowGap = (bottom - top) / 5;
    var names = ['1번줄', '2번줄', '3번줄', '4번줄', '5번줄', '6번줄'];
    var svg = ['<svg viewBox="0 0 ' + W + ' ' + H + '" role="img" aria-label="지판">'];
    // board background
    svg.push('<rect x="' + (left - 4) + '" y="' + (top - 6) + '" width="' + (right - left + 8) + '" height="' + (bottom - top + 12) + '" rx="8" fill="#0f0e0b"/>');
    // frets
    for (var j = 0; j <= nFrets; j++) {
      var x = left + j * colW;
      var nut = j === 0 && lo === 1;
      svg.push('<line x1="' + x + '" y1="' + (top - 4) + '" x2="' + x + '" y2="' + (bottom + 4) + '" stroke="' + (nut ? '#E8DCC3' : 'rgba(255,255,255,0.16)') + '" stroke-width="' + (nut ? 3.5 : 1.2) + '"/>');
    }
    // fret numbers + markers
    for (var jj = 0; jj < nFrets; jj++) {
      var fnum = lo + jj;
      var cx = left + (jj + 0.5) * colW;
      svg.push('<text x="' + cx + '" y="' + (top - 11) + '" text-anchor="middle" font-family="JetBrains Mono, monospace" font-size="11" fill="#9b9284">' + fnum + '</text>');
      if ([3, 5, 7, 9, 12, 15, 17, 19, 21].indexOf(fnum) >= 0) {
        var my = (top + bottom) / 2;
        if (fnum === 12) {
          svg.push('<circle cx="' + cx + '" cy="' + (my - 10) + '" r="3" fill="rgba(255,255,255,0.22)"/>');
          svg.push('<circle cx="' + cx + '" cy="' + (my + 10) + '" r="3" fill="rgba(255,255,255,0.22)"/>');
        } else {
          svg.push('<circle cx="' + cx + '" cy="' + my + '" r="3" fill="rgba(255,255,255,0.22)"/>');
        }
      }
    }
    // strings 1..6 top→bottom
    for (var r = 0; r < 6; r++) {
      var y = top + r * rowGap;
      svg.push('<line x1="' + left + '" y1="' + y + '" x2="' + right + '" y2="' + y + '" stroke="rgba(255,255,255,' + (r < 2 ? 0.28 : 0.18) + ')" stroke-width="' + (r === 0 ? 1.6 : 1.2) + '"/>');
      svg.push('<text x="' + (left - 10) + '" y="' + (y + 3) + '" text-anchor="end" font-size="8.5" fill="#9b9284">' + names[r] + '</text>');
    }
    function posOf(n) {
      var s = n[4], f = n[5];
      var row = 5 - s; // s=5(1번줄)→row0
      var y2 = top + row * rowGap;
      var x2;
      if (f === 0) x2 = left - 16;
      else x2 = left + (f - lo + 0.5) * colW;
      return { x: x2, y: y2, f: f };
    }
    var pn = posOf(now);
    if (next) {
      var px2 = posOf(next);
      svg.push('<circle cx="' + px2.x + '" cy="' + px2.y + '" r="11.5" fill="rgba(159,211,168,0.10)" stroke="#9FD3A8" stroke-width="2"/>');
      svg.push('<text x="' + px2.x + '" y="' + (px2.y + 4) + '" text-anchor="middle" font-family="JetBrains Mono, monospace" font-weight="700" font-size="11" fill="#9FD3A8">' + next[5] + '</text>');
    }
    svg.push('<circle cx="' + pn.x + '" cy="' + pn.y + '" r="12.5" fill="#F5B335"/>');
    svg.push('<text x="' + pn.x + '" y="' + (pn.y + 4) + '" text-anchor="middle" font-family="JetBrains Mono, monospace" font-weight="700" font-size="11" fill="#1B1509">' + now[5] + '</text>');
    svg.push('</svg>');
    host.innerHTML = svg.join('');
  }

  function updateCountInUI() {
    var badge = $('countBadge'); var card = $('guideCard');
    if (!badge) return;
    if (E.isCountIn()) {
      var left = E.countInLeft();
      if (badge.textContent !== String(left)) badge.textContent = left;
      if (card) card.classList.add('countin');
    } else if (card && card.classList.contains('countin')) {
      card.classList.remove('countin');
    }
  }

  /* ==================================================== engine callbacks */
  E.P.onTick = function (beat) {
    if (state.view !== 'detail') return;
    if (state.song) updateGuideAtBeat(beat, false);
    var st = state._ui;
    var playing = E.P.playing;
    if (st.playing !== playing) { st.playing = playing; updateTransportUI(); }
  };
  E.P.onState = function () {
    if (state.view === 'detail') updateTransportUI();
  };
  E.P.onLoop = function () { /* loop-wrap */ };

  /* ==================================================== playback actions */
  function playToggle() {
    if (!state.song) return;
    if (!E.supported()) { toast('이 화면에서는 소리를 낼 수 없어요 (AudioContext 없음)'); return; }
    var ctx = E.ensure();
    if (!ctx) { toast('오디오를 시작하지 못했어요'); return; }
    if (E.P.playing) { E.pause(); if (state.song) updateGuideAtBeat(E.currentBeat(), true); updateTransportUI(); return; }
    // 엔진 상태 최신화
    E.setBpm(state.bpm);
    E.setToggle('backing', state.toggles.backing);
    E.setToggle('metronome', state.toggles.metronome);
    E.setToggle('guideSound', state.toggles.guideSound);
    E.setToggle('countIn', state.toggles.countIn);
    E.setToggle('loop', state.toggles.loop);
    E.start();
    updateTransportUI();
    updateCountInUI();
  }
  function startSectionFromTop(idx) {
    selectSection(idx);
    if (!E.supported()) { toast('이 화면에서는 소리를 낼 수 없어요 (AudioContext 없음)'); return; }
    var ctx = E.ensure(); if (!ctx) return;
    E.seek(E.P.regionStart);
    E.start({ from: E.P.regionStart });
    updateTransportUI();
  }
  function guideStep() {
    var g = state.guide, gn = g.notes;
    if (!gn || !gn.length) return;
    if (E.P.playing) E.pause();
    var ctx = E.ensure(); if (!ctx) { toast('이 화면에서는 소리를 낼 수 없어요'); return; }
    // 현재 위치에서 다음 음으로 한 칸
    var beat = E.currentBeat();
    var idx = -1;
    for (var i = 0; i < gn.length; i++) { if (gn[i][0] <= beat + 0.06) idx = i; else break; }
    var target = idx + 1;
    if (target >= gn.length) target = 0;
    var note = gn[target];
    E.seek(note[0]);
    // 한 음 소리
    var open = displayOpen();
    var midi = open[note[4]] + note[5] + tuningShift();
    // tuningShift: displayOpen already reflects tuning toggle; only add if Eb original tuning is ON? use actual sounding pitch from note n
    var soundMidi = note[2] + tuningShift();
    E.previewNote(soundMidi, Math.max(0.4, Math.min(1.6, note[1] || 0.5)), 108);
    updateGuideAtBeat(note[0], true);
    updateTransportUI();
  }

  function applyTranspose(delta) {
    var song = state.song; if (!song) return;
    var t = clamp(state.transpose + delta, -6, 6);
    if (t === state.transpose) return;
    state.transpose = t;
    lsSet('gs:song:' + song.id + ':transpose', t);
    E.setTranspose(t, tuningShift());
    state.guideNotes = transposedGuideNotes(song, t);
    renderHero();
    renderPlayerSection();
    renderSectionCards();
    buildGuide();
    updateTransportUI();
    toast(t === 0 ? '원래 키로 돌아왔어요' : ('반음 ' + (t > 0 ? '+' : '') + t + ' 조바꿈 · 코드·지판·반주 모두 이동'));
  }

  function onToggle(name) {
    if (!(name in state.toggles)) return;
    state.toggles[name] = !state.toggles[name];
    if (name === 'origTuning') {
      E.setTranspose(state.transpose, tuningShift());
      state.guideNotes = transposedGuideNotes(state.song, state.transpose);
      renderSectionCards();
      buildGuide();
      toast(state.toggles.origTuning ? '원곡 튜닝으로 재생해요' : '스탠다드 튜닝 기준으로 반주·가이드 음을 반음 올려요');
    } else {
      E.setToggle(name, state.toggles[name]);
      if (name === 'guideSound') { /* engine handles */ }
    }
    syncTogglesUI();
    updateTransportUI();
  }

  function tapChord(name) {
    var song = state.song;
    E.playChord(name, { jazz: song && (song.genre === 'jazz' || /드롭|셸/.test((song.toneGuide || {}).guitar || '')), flat: flatNow(), tuning: song.tuning || 'standard', tuningShift: tuningShift() });
  }

  function setMastery(secIdx, level) {
    var song = state.song; if (!song) return;
    var sec = song.sections[secIdx]; if (!sec) return;
    if (state.mastery[sec.id] === level) return;
    state.mastery[sec.id] = level;
    lsSet('gs:song:' + song.id + ':mastery', state.mastery);
    updateSectionCardsSelection();
    var pct = songMasteryPct(song);
    var hp = $('heroPct'); if (hp) hp.textContent = '숙련도 ' + pct + '%';
    toast((sec.chip || sec.name || '섹션') + ' 숙련도: ' + ['아직', '연습 중', '익숙함', '완성'][level]);
  }

  /* ==================================================== timer */
  function stopTimer(silent) {
    if (state.timer.handle) { clearInterval(state.timer.handle); state.timer.handle = null; }
    state.timer.running = false;
    if (!silent) updateTimerUI();
  }
  function timerTick() {
    var tm = state.timer;
    var now = Date.now();
    var dt = (now - (tm._last || now)) / 1000; tm._last = now;
    if (dt <= 0 || dt > 5) dt = 0.25;
    tm.remain = Math.max(0, tm.remain - dt);
    if (tm.remain <= 0) {
      stopTimer(true);
      tm.remain = 0;
      updateTimerUI();
      var ctx = E.ensure();
      if (ctx) { E.previewNote(76, 0.5, 100); setTimeout(function () { E.previewNote(79, 0.5, 100); }, 260); setTimeout(function () { E.previewNote(83, 0.9, 100); }, 520); }
      toast('25분 세션 끝! 오늘 연습을 기록해 둘까요?');
      return;
    }
    updateTimerUI();
  }
  function updateTimerUI() {
    var tm = state.timer;
    var rem = Math.ceil(tm.remain);
    setText('timerClock', pad2(Math.floor(rem / 60)) + ':' + pad2(rem % 60));
    var bar = $('timerBar'); if (bar) bar.style.width = ((tm.total - tm.remain) / tm.total * 100).toFixed(1) + '%';
    setText('timerStart', tm.running ? '일시정지' : (tm.remain < tm.total - 0.5 && tm.remain > 0 ? '계속' : '시작'));
    var ts = $('timerStart'); if (ts) ts.classList.toggle('primary', !tm.running);
  }
  function timerStart() {
    var tm = state.timer;
    if (tm.running) { stopTimer(); return; }
    if (tm.remain <= 0) tm.remain = tm.total;
    tm.running = true; tm._last = Date.now();
    tm.handle = setInterval(timerTick, 250);
    updateTimerUI();
  }
  function timerReset() {
    stopTimer(true);
    state.timer.remain = state.timer.total;
    updateTimerUI();
  }
  function renderTimer() { updateTimerUI(); }

  /* ==================================================== records */
  function renderRecords() {
    var host = $('recChips'); if (!host) return;
    var opts = [10, 15, 25, 30, 45, 60];
    host.innerHTML = opts.map(function (m) {
      return '<button type="button" class="rec-chip' + (m === state.recordSel ? ' on' : '') + '" data-act="rec-min" data-min="' + m + '">' + m + '분</button>';
    }).join('');
    setText('recSave', state.recordSel + '분 기록하기');
    var list = $('recList'); if (!list) return;
    var today = todayStr();
    var items = (state.records || []).filter(function (r) { return r && r.d === today; }).slice().reverse();
    if (!items.length) { list.innerHTML = '<div class="rec-empty">오늘 기록이 아직 없어요. 짧게라도 남겨 두면 내일의 내가 좋아해요.</div>'; return; }
    list.innerHTML = items.map(function (r) {
      return '<div class="rec-item"><b>' + r.min + '분</b><span class="t">' + esc(r.t || '') + '</span><span class="m">' + (r.memo ? esc(r.memo) : '<span style="color:var(--muted)">메모 없음</span>') + '</span></div>';
    }).join('');
  }
  function saveRecord() {
    if (!state.song) return;
    var memoEl = $('recMemo');
    var memo = memoEl ? memoEl.value.trim() : '';
    state.records = state.records || [];
    state.records.push({ d: todayStr(), t: nowHM(), min: state.recordSel, memo: memo });
    lsSet('gs:song:' + state.song.id + ':records', state.records);
    if (memoEl) memoEl.value = '';
    renderRecords();
    toast(state.recordSel + '분 연습을 기록했어요');
  }

  /* ==================================================== notes */
  var notesTimer = null;
  function onNotesInput(e) {
    if (!state.song) return;
    state.notes = e.target.value;
    setText('notesState', '저장 중…');
    clearTimeout(notesTimer);
    notesTimer = setTimeout(function () {
      lsSet('gs:song:' + state.song.id + ':notes', state.notes);
      setText('notesState', '저장됨 · ' + nowHM());
    }, 350);
  }

  /* ==================================================== tuner sheet */
  function openTuner() {
    var tune = lsGet('gs:tuner', 'standard'); if (tune !== 'Eb') tune = 'standard';
    var open = T.TUNING[tune].open;
    var flat = tune === 'Eb';
    var cells = '';
    for (var i = 0; i < 6; i++) {
      var midi = open[i];
      var nm = T.noteName(midi, flat) + (Math.floor(midi / 12) - 1);
      cells += '<button type="button" class="tuner-str" data-act="tuner-str" data-midi="' + midi + '"><b>' + nm + '</b><span>' + (6 - i) + '번줄</span></button>';
    }
    $('sheetHost').innerHTML =
      '<div class="sheet-back" data-act="tuner-close"></div>' +
      '<div class="sheet">' +
        '<div class="sheet-head"><h2>♪ 기준음 튜너</h2><button type="button" class="icon-btn ghost" data-act="tuner-close" aria-label="닫기">✕</button></div>' +
        '<p class="sheet-sub">줄을 누르면 기준음이 울려요. 귀로 맞춰요. (마이크 입력은 지원하지 않아요 · A4=440Hz)</p>' +
        '<div class="tuner-tune">' +
          '<button type="button" data-act="tuner-tune" data-tune="standard" class="' + (tune === 'standard' ? 'on' : '') + '">스탠다드 (E A D G B e)</button>' +
          '<button type="button" data-act="tuner-tune" data-tune="Eb" class="' + (tune === 'Eb' ? 'on' : '') + '">반음 다운 (Eb)</button>' +
        '</div>' +
        '<div class="tuner-grid">' + cells + '</div>' +
        '<p class="sheet-sub" style="margin:12px 0 0">기준음은 기타 클린 음색으로 4번 울려요.</p>' +
      '</div>';
  }
  function closeTuner() { $('sheetHost').innerHTML = ''; }

  /* ==================================================== .mid import */
  function familyOf(program, isDrum) {
    if (isDrum) return 'drums';
    var p = Number(program) || 0;
    if (p <= 7) return 'piano';
    if (p <= 15) return 'chromatic';
    if (p <= 23) return 'organ';
    if (p <= 31) return 'guitar';
    if (p <= 39) return 'bass';
    if (p <= 47) return 'strings';
    if (p <= 55) return 'ensemble';
    if (p <= 63) return 'brass';
    if (p <= 79) return 'reed';
    if (p <= 95) return 'synth';
    if (p <= 103) return 'fx';
    return 'percussive';
  }
  function prettyTitle(name) {
    return String(name || '').replace(/\.(mid|midi)$/i, '').replace(/[_\-]+/g, ' ').replace(/\s+/g, ' ').trim()
      .replace(/\b([a-z])/g, function (m, c) { return c.toUpperCase(); });
  }
  function buildImportedSong(parsed, fileName) {
    var title = (parsed.title || '').trim() || prettyTitle(fileName) || '가져온 MIDI';
    var tunes = parsed.tracks.slice();
    if (!tunes.length) throw new Error('MIDI 안에 연주할 노트가 없어요');
    var maxBeat = 0;
    tunes.forEach(function (t) { t.notes.forEach(function (n) { maxBeat = Math.max(maxBeat, n.b + n.d); }); });
    // bars from time signature (simple)
    var sig = parsed.sigMap && parsed.sigMap.length ? parsed.sigMap[0] : { num: 4, den: 4 };
    var barLen = Math.max(1, Math.round(sig.num * 4 / sig.den)) || 4;
    var totalBars = Math.max(1, Math.ceil(maxBeat / barLen - 1e-6));
    var bars = []; for (var bi = 0; bi < totalBars; bi++) bars.push(barLen);
    var songEnd = totalBars * barLen;
    // tracks
    var tracks = [];
    tunes.forEach(function (t, i) {
      var fam = familyOf(t.program, t.isDrum);
      var notes = t.notes.map(function (n) { return [round3(n.b), round3(n.d), n.n, n.v]; });
      tracks.push({
        id: 't' + i, name: (reClean(t.name) || (t.isDrum ? 'Drums' : 'Track ' + (i + 1))),
        role: t.isDrum ? 'drums' : (fam === 'bass' ? 'bass' : fam),
        program: t.program || 0, family: fam, isDrum: !!t.isDrum,
        volume: t.isDrum ? 0.72 : 0.72, notes: notes
      });
    });
    function round3(x) { return Math.round(x * 1000) / 1000; }
    function reClean(x) { return String(x || '').replace(/\s+/g, ' ').trim(); }
    // guide track selection
    var cands = tracks.filter(function (t) { return !t.isDrum && t.family !== 'bass' && t.notes.length; });
    var guide = null, guideSrcName = '';
    var prefer = cands.slice().sort(function (a, b) {
      function score(t) {
        var s = 0, nm = (t.name || '').toLowerCase();
        if (/lead|melody|riff|voice|solo|trumpet|sax|flute|violin/.test(nm)) s += 50;
        if (/guitar|기타/.test(nm) || (t.program >= 24 && t.program <= 31)) s += 30;
        if (/piano|피아노/.test(nm) || t.family === 'piano') s += 10;
        s += Math.min(20, t.notes.length / 40);
        return s;
      }
      return score(b) - score(a);
    });
    if (prefer.length) {
      guide = prefer[0]; guideSrcName = guide.name;
      if (guide.family === 'piano') guideSrcName = guide.name + ' (탑노트)';
    }
    // guide notes: top note per onset, single line, autoFret
    var guideNotes = [];
    if (guide) {
      var grouped = {};
      guide.notes.forEach(function (r) {
        var k = Math.round(r[0] * 8) / 8;
        if (!grouped[k] || r[2] > grouped[k].n) grouped[k] = { b: r[0], d: r[1], n: r[2], v: r[3] };
      });
      var arr = Object.keys(grouped).sort(function (a, b) { return Number(a) - Number(b); }).map(function (k) { return grouped[k]; });
      var placed = T.autoFretNotes(arr, 'standard', 0);
      guideNotes = placed.map(function (n) { return [round3(n.b), round3(n.d), n.n, n.v, n.s, n.f]; });
    }
    // chord detection + sections (by markers or 8-bar chunks)
    var harmonic = [];
    tracks.forEach(function (t) { if (!t.isDrum && t.family !== 'bass') t.notes.forEach(function (r) { harmonic.push({ b: r[0], d: r[1], n: r[2] }); }); });
    if (!harmonic.length) tracks.forEach(function (t) { if (!t.isDrum) t.notes.forEach(function (r) { harmonic.push({ b: r[0], d: r[1], n: r[2] }); }); });
    var allNotes = [];
    tracks.forEach(function (t) { if (!t.isDrum && t.family !== 'bass') t.notes.forEach(function (r) { allNotes.push({ b: r[0], d: r[1], n: r[2] }); }); });
    if (!allNotes.length) tracks.forEach(function (t) { if (!t.isDrum) t.notes.forEach(function (r) { allNotes.push({ b: r[0], d: r[1], n: r[2] }); }); });
    var barChords = [];
    for (var b2 = 0; b2 < totalBars; b2++) {
      var st = b2 * barLen, en = st + barLen, half = barLen / 2;
      var a = T.detectChord(harmonic, st, st + half), c2 = T.detectChord(harmonic, st + half, en);
      if (a && c2 && a.name !== c2.name) { barChords.push({ b: st, d: half, name: a.name }); barChords.push({ b: st + half, d: half, name: c2.name }); }
      else { var w = T.detectChord(harmonic, st, en) || a || c2; if (w) barChords.push({ b: st, d: barLen, name: w.name }); }
    }
    // sections
    var marks = (parsed.markers || []).filter(function (m) { return m.text && m.beat < songEnd - 1; }).sort(function (a, b) { return a.beat - b.beat; });
    var secRanges = [];
    if (marks.length >= 1 && marks[0].beat < barLen) {
      var bStarts = marks.map(function (m) { return Math.floor(m.beat / barLen + 1e-6) * barLen; });
      bStarts.push(songEnd);
      for (var mi = 0; mi < marks.length; mi++) {
        var sb = bStarts[mi], eb = bStarts[mi + 1];
        if (eb - sb >= barLen) secRanges.push({ name: marks[mi].text, start: sb, end: eb });
      }
    }
    if (!secRanges.length) {
      var chunk = totalBars <= 12 ? totalBars : (totalBars <= 32 ? 8 : 16);
      for (var s0 = 0; s0 < totalBars; s0 += chunk) secRanges.push({ name: null, start: s0 * barLen, end: Math.min(songEnd, (s0 + chunk) * barLen) });
      if (secRanges.length > 26) secRanges = secRanges.slice(0, 26);
    }
    var letters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    var sections = secRanges.map(function (r, i) {
      var cs = barChords.filter(function (c) { return c.b >= r.start - 1e-6 && c.b < r.end - 1e-6; })
        .map(function (c) { return { b: round3(c.b - r.start), d: round3(c.d), name: c.name }; });
      var chip = r.name || (i < 26 ? letters[i] : 'S' + (i + 1));
      var flow = cs.map(function (c) { return c.name; }).filter(function (v, idx, arr2) { return idx === 0 || arr2[idx - 1] !== v; }).slice(0, 5).join(' → ');
      return {
        id: 's' + i, code: chip, label: chip, chip: String(chip).slice(0, 8),
        name: (r.name || chip) + ' — 가져온 구간',
        roleDesc: '가져온 MIDI 구간',
        startBar: Math.floor(r.start / barLen), endBar: Math.floor(r.end / barLen),
        startBeat: r.start, endBeat: r.end, keyCenter: '',
        chords: cs, note: '',
        tip: (flow ? '코드 진행은 ' + flow + '. ' : '') + '가져온 MIDI 원음 트랙을 그대로 재생해요. 코드 라벨은 자동 분석이라 실제와 조금 다를 수 있어요.'
      };
    });
    if (!sections.length) sections.push({ id: 's0', code: 'A', label: 'A', chip: 'A', name: 'A — 가져온 구간', roleDesc: '가져온 MIDI 구간', startBar: 0, endBar: totalBars, startBeat: 0, endBeat: songEnd, keyCenter: '', chords: barChords.map(function (c) { return { b: c.b, d: c.d, name: c.name }; }), note: '', tip: '가져온 MIDI 원음 트랙을 그대로 재생해요.' });
    // key guess from final chord
    var lastCh = barChords.length ? barChords[barChords.length - 1].name : 'C';
    var km = /^([A-G][#b]?)(.*)$/.exec(lastCh) || [null, 'C', ''];
    var key = km[1] + (/^m(?!aj)/.test(km[2]) ? 'm' : '');
    var id = 'import-' + slugify(title) + '-' + Date.now().toString(36);
    return {
      id: id, genre: 'imported', slug: slugify(title),
      title: title, artist: '가져온 MIDI', subtitle: '가져온 MIDI · ' + reClean(fileName || ''),
      key: key, scaleName: key + ' (자동 추정)', keyLabel: key + ' (자동 추정)',
      tempo: Math.max(30, Math.min(260, Math.round(parsed.tempo || 120))),
      tuning: 'standard', tuningLabel: '스탠다드 (E A D G B e)',
      meter: barLen + '/4', barLen: barLen,
      difficulty: '가져온 곡', form: '',
      tags: ['가져온 MIDI'], description: '내가 가져온 .mid 파일 — 원음 트랙 그대로 재생해요.',
      hasMidi: true, hasGuide: guideNotes.length > 0,
      guideSource: '가져온 MIDI · ' + (guideSrcName || '—'),
      guideLabel: guideSrcName || '',
      bars: bars, sections: sections, tracks: tracks,
      guide: guideNotes.length ? { trackId: guide ? guide.id : null, notes: guideNotes } : null,
      toneGuide: {
        guitar: '깁슨 레스폴 — 가져온 곡이라 취향에 맞게 픽업을 골라요.',
        tone: '비브로챔프 클린 + TS808 게인 최소에서 시작해 원곡 톤에 맞춰 조절해요.',
        scale: '코드 라벨은 MIDI 노트에서 자동으로 분석한 것이라 실제 곡과 조금 다를 수 있어요. 코드가 바뀌면 으뜸음 기준으로 3·7도를 먼저 짚어요.'
      },
      _imported: true, _fileName: fileName
    };
  }
  function importFile(file) {
    if (!file) return;
    if (!/\.(mid|midi)$/i.test(file.name) && !/midi/.test(file.type || '')) { toast('.mid / .midi 파일만 가져올 수 있어요'); return; }
    var fr = new FileReader();
    fr.onload = function () {
      try {
        var parsed = T.decodeMidi(new Uint8Array(fr.result));
        var song = buildImportedSong(parsed, file.name);
        saveImported(song);
        toast('‘' + song.title + '’ 가져왔어요');
        state.tab = 'jazz';
        openSong(song.id);
      } catch (e) { toast(e && e.message ? e.message : 'MIDI를 읽지 못했어요'); }
    };
    fr.onerror = function () { toast('파일을 읽지 못했어요'); };
    fr.readAsArrayBuffer(file);
  }
  function saveImported(song) {
    var ok = lsSet('gs:imported:' + song.id, song);
    if (!ok) { toast('저장 공간이 부족해 이번 세션에서만 쓸 수 있어요'); }
    state.imported[song.id] = song; state.importedIds.push(song.id);
    lsSet('gs:imported:index', state.importedIds);
    window.GS_DATA = window.GS_DATA || {}; window.GS_DATA[song.id] = song;
  }
  function deleteImported(id) {
    delete state.imported[id];
    state.importedIds = state.importedIds.filter(function (x) { return x !== id; });
    lsSet('gs:imported:index', state.importedIds);
    lsDel('gs:imported:' + id);
    if (state.song && state.song.id === id) closeSong();
    renderList();
    toast('가져온 곡을 지웠어요');
  }

  /* ==================================================== events */
  document.addEventListener('click', function (ev) {
    var t = ev.target.closest('[data-act]');
    if (!t) return;
    var act = t.getAttribute('data-act');
    switch (act) {
      case 'tab':
        state.tab = t.getAttribute('data-tab'); renderList(); break;
      case 'open-song':
        if (ev.target.closest('[data-act="import-del"]')) break;
        openSong(t.getAttribute('data-id')); break;
      case 'import-del':
        ev.stopPropagation(); deleteImported(t.getAttribute('data-id')); break;
      case 'back': closeSong(); break;
      case 'trans-down': applyTranspose(-1); break;
      case 'trans-up': applyTranspose(1); break;
      case 'sec-chip': selectSection(Number(t.getAttribute('data-sec'))); break;
      case 'sec-practice':
        var si = Number(t.getAttribute('data-sec'));
        startSectionFromTop(si);
        var pcEl = $('playerCard'); if (pcEl) { var topP = pcEl.getBoundingClientRect().top + window.scrollY - 60; window.scrollTo({ top: topP, behavior: 'smooth' }); }
        break;
      case 'sec-guide':
        var gi = Number(t.getAttribute('data-sec'));
        selectSection(gi);
        var gh = $('guideHost');
        if (gh) { var topG = gh.getBoundingClientRect().top + window.scrollY - 60; window.scrollTo({ top: topG, behavior: 'smooth' }); }
        if (!E.supported()) { toast('이 화면에서는 소리를 낼 수 없어요 (AudioContext 없음)'); break; }
        if (E.ensure()) { E.seek(E.P.regionStart); E.start({ from: E.P.regionStart }); updateTransportUI(); updateCountInUI(); }
        break;
      case 'play-toggle': playToggle(); break;
      case 'guide-step': guideStep(); break;
      case 'bpm-minus': setBpm(state.bpm - 5); break;
      case 'bpm-plus': setBpm(state.bpm + 5); break;
      case 'bpm-pct': setBpm(Math.round((state.song.tempo || 120) * Number(t.getAttribute('data-pct')) / 100)); break;
      case 'bpm-orig': setBpm(state.song.tempo || 120); break;
      case 'toggle': onToggle(t.getAttribute('data-toggle')); break;
      case 'chord-tap': tapChord(t.getAttribute('data-chord')); break;
      case 'mastery': setMastery(Number(t.getAttribute('data-sec')), Number(t.getAttribute('data-level'))); break;
      case 'timer-start': timerStart(); break;
      case 'timer-reset': timerReset(); break;
      case 'rec-min':
        state.recordSel = Number(t.getAttribute('data-min')); renderRecords(); break;
      case 'rec-save': saveRecord(); break;
      case 'import': $('fileMidi').click(); break;
      case 'tuner-open': openTuner(); break;
      case 'tuner-close': closeTuner(); break;
      case 'tuner-tune':
        lsSet('gs:tuner', t.getAttribute('data-tune')); openTuner();
        E.ensure(); break;
      case 'tuner-str':
        E.ensure();
        if (!E.playTuner(Number(t.getAttribute('data-midi')), { count: 4, gap: 0.6 })) toast('이 화면에서는 소리를 낼 수 없어요 (AudioContext 없음)');
        break;
    }
  });

  document.addEventListener('input', function (ev) {
    var id = ev.target && ev.target.id;
    if (id === 'searchInput') { state.query = ev.target.value || ''; renderList(); }
    else if (id === 'bpmSlider') { setBpm(Number(ev.target.value)); }
    else if (id === 'notesArea') { onNotesInput(ev); }
  });

  $('barTuner').setAttribute('data-act', 'tuner-open');
  $('barBack').setAttribute('data-act', 'back');
  $('fileMidi').addEventListener('change', function (ev) {
    var f = ev.target.files && ev.target.files[0];
    ev.target.value = '';
    if (f) importFile(f);
  });

  /* ==================================================== init */
  function init() {
    loadImported();
    showView('list');
    renderList();
    // 오디오가 없는 화면에서도 UI 는 그대로 동작
    window.addEventListener('pagehide', function () { try { E.stop(false); } catch (e) { } });
  }
  init();
})();
