/*!
 * 앱 본체 — 스탠다드 차트 / 마디 분석 패널 / 릭 상세 / 진행 분석기 / 곡·릭 관리
 * XAMPP(api) 모드와 GitHub Pages(정적, localStorage) 모드에서 같은 코드로 동작합니다.
 */
(function () {
  'use strict';

  var JGA = window.JGA;
  var A = window.JGA.Audio;

  /* ================================================================
   * 0. 유틸
   * ============================================================== */
  function $(sel, root) { return (root || document).querySelector(sel); }
  function $$(sel, root) { return Array.prototype.slice.call((root || document).querySelectorAll(sel)); }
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

  var CONFIG = window.JGA_CONFIG || { mode: 'api', apiBase: 'api/' };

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
      licks: m.licks || []
    };
    if (!out.chords.length && out.chords_text) {
      out.chords = out.chords_text.split(/\s+/).filter(Boolean).map(function (sym, i, arr) {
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
      is_seed: l.is_seed
    };
  }

  var Store = {
    mode: CONFIG.mode,
    isStatic: CONFIG.mode === 'static',

    _seed: null,
    seedData: function () {
      if (this._seed) return this._seed;
      var d = window.JGA_DATA || { song: null, sections: [], measures: [], licks: [], voicings: {} };
      var measures = (d.measures || []).map(normalizeMeasure);
      var byNo = {};
      measures.forEach(function (m) { byNo[m.number] = m; });
      (d.licks || []).forEach(function (l) {
        (l.measures || []).forEach(function (no) {
          if (byNo[no]) {
            byNo[no].licks.push({ id: l.id, title: l.title, pattern: l.pattern, difficulty: l.difficulty });
          }
        });
      });
      this._seed = {
        song: d.song,
        sections: d.sections || [],
        measures: measures,
        licks: (d.licks || []).map(normalizeLick),
        voicings: d.voicings || {}
      };
      return this._seed;
    },

    voicingLib: function () {
      return this.seedData().voicings;
    },

    /* ---------------- API 모드 ---------------- */
    api: function (path, opts) {
      opts = opts || {};
      var url = (CONFIG.apiBase || 'api/') + path;
      var init = { method: opts.method || 'GET', headers: { 'Accept': 'application/json' } };
      if (opts.body !== undefined) {
        init.headers['Content-Type'] = 'application/json';
        init.body = JSON.stringify(opts.body);
      }
      return fetch(url, init).then(function (res) {
        return res.json().catch(function () { return { ok: false, error: '서버 응답을 해석할 수 없습니다.' }; })
          .then(function (json) {
            if (!res.ok || json.ok === false) {
              var err = new Error(json.error || ('HTTP ' + res.status));
              err.payload = json;
              throw err;
            }
            return json;
          });
      });
    },

    listSongs: function () {
      if (!this.isStatic) return this.api('songs.php').then(function (r) { return r.songs || []; });
      var seed = this.seedData();
      var songs = [];
      if (seed.song) songs.push(Object.assign({}, seed.song, { measure_count: seed.measures.length, section_count: seed.sections.length }));
      LS.read('jga:user:songs', []).forEach(function (s) {
        songs.push(Object.assign({}, s, { measure_count: (s.measures || []).length, section_count: (s.sections || []).length }));
      });
      return Promise.resolve(songs);
    },

    getSong: function (id) {
      if (!this.isStatic) {
        return this.api('songs.php?id=' + encodeURIComponent(id)).then(function (r) {
          return {
            song: r.song,
            sections: r.sections || [],
            measures: (r.measures || []).map(normalizeMeasure)
          };
        });
      }
      var seed = this.seedData();
      if (seed.song && String(seed.song.id) === String(id)) {
        return Promise.resolve({ song: seed.song, sections: seed.sections, measures: seed.measures.map(function (m) { return m; }) });
      }
      var found = LS.read('jga:user:songs', []).filter(function (s) { return String(s.id) === String(id); })[0];
      if (!found) return Promise.reject(new Error('곡을 찾을 수 없습니다.'));
      return Promise.resolve({ song: found, sections: found.sections || [], measures: (found.measures || []).map(normalizeMeasure) });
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
      var song = Object.assign({}, existing || {}, data, {
        id: songId, is_seed: 0, slug: existing ? existing.slug : ('user-' + songId),
        sections: sections, measures: measures, updated_at: new Date().toISOString()
      });
      if (!data.chart_text && existing) { song.sections = existing.sections; song.measures = existing.measures; }
      songs = songs.filter(function (s) { return String(s.id) !== String(songId); });
      songs.push(song);
      LS.write('jga:user:songs', songs);
      return Promise.resolve(songId);
    },

    deleteSong: function (id) {
      if (!this.isStatic) return this.api('songs.php?id=' + id, { method: 'DELETE' });
      if (String(id) === String((this.seedData().song || {}).id)) {
        return Promise.reject(new Error('기본 제공 곡은 삭제할 수 없습니다.'));
      }
      var songs = LS.read('jga:user:songs', []).filter(function (s) { return String(s.id) !== String(id); });
      LS.write('jga:user:songs', songs);
      return Promise.resolve({ ok: true });
    },

    listLicks: function (filter) {
      filter = filter || {};
      if (!this.isStatic) {
        var qs = [];
        if (filter.q) qs.push('q=' + encodeURIComponent(filter.q));
        if (filter.difficulty) qs.push('difficulty=' + encodeURIComponent(filter.difficulty));
        return this.api('licks.php' + (qs.length ? '?' + qs.join('&') : '')).then(function (r) { return (r.licks || []).map(normalizeLick); });
      }
      var licks = this.seedData().licks.slice().concat(LS.read('jga:user:licks', []).map(normalizeLick));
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
      var all = this.seedData().licks.concat(LS.read('jga:user:licks', []).map(normalizeLick));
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
        var tonic = (result.key.center || '').replace(/ (Major|Minor)$/, '');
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
            tempo_bpm: x.lick.tempo_bpm, match_score: x.score, reason: x.lick.pattern
          };
        });
        return result;
      });
    }
  };

  /* ================================================================
   * 2. 보이싱 계산
   * ============================================================== */
  function voicingsFor(symbol) {
    var info = JGA.parseChord(symbol);
    var lib = Store.voicingLib();
    var quality = info.quality;
    if (!lib[quality]) {
      if (quality === '7#5' && lib['7alt']) quality = '7alt';
      else if (quality === 'maj7' && lib['maj7']) quality = 'maj7';
      else if (quality === 'm7' && lib['m7']) quality = 'm7';
      else quality = '7';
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
    song: null,
    sections: [],
    measures: [],
    licks: [],
    selectedMeasure: null,
    selectedChord: 0,
    selectedVoicing: 0,
    currentLick: null,
    playing: null,
    tempo: 120,
    metronomeOn: false,
    hiTimer: null,
    view: 'chart',
    manageSongId: null,
    editLickId: null
  };

  /* ================================================================
   * 4. 차트 렌더
   * ============================================================== */
  function renderSongHead() {
    var host = $('#song-head');
    var s = state.song || {};
    host.innerHTML = ''
      + '<div><div class="song-title">' + esc(s.title || '재즈 기타 스터디') + '</div>'
      + '<div class="song-sub">' + esc(s.composer || '') + (s.lyricist ? ' · 작사 ' + esc(s.lyricist) : '') + '</div></div>'
      + '<div class="chips">'
      + (s.original_key ? '<span class="chip amber">원곡 키 <b>' + esc(s.original_key) + '</b></span>' : '')
      + (s.song_form ? '<span class="chip">형식 <b>' + esc(s.song_form) + '</b></span>' : '')
      + '<span class="chip">템포 <b>' + esc(s.tempo_bpm || 120) + ' BPM</b></span>'
      + (s.meter ? '<span class="chip">박자 <b>' + esc(s.meter) + '</b></span>' : '')
      + (s.difficulty ? '<span class="chip blue">난이도 <b>' + esc(s.difficulty) + '</b></span>' : '')
      + '<span class="chip teal">마디 <b>' + state.measures.length + '</b></span>'
      + '</div>';
    if (s.description) {
      var d = el('div', 'song-desc');
      d.style.cssText = 'grid-column:1/-1;font-size:12.5px;color:var(--muted);margin-top:6px;';
      d.textContent = s.description;
      host.appendChild(d);
    }
  }

  function sectionRange(section) {
    var nums = state.measures.filter(function (m) { return m.section === section.code; }).map(function (m) { return m.number; });
    if (!nums.length) return '';
    return Math.min.apply(null, nums) + '–' + Math.max.apply(null, nums) + '마디';
  }

  function renderChart() {
    var host = $('#chart');
    host.innerHTML = '';
    var sections = state.sections && state.sections.length ? state.sections : deriveSections();
    sections.forEach(function (sec) {
      var block = el('div', 'section-block');
      var head = el('div', 'section-head');
      head.innerHTML = '<span class="section-code">' + esc(sec.code) + '</span>'
        + '<span class="section-key">' + esc(sec.key_center || '') + '</span>'
        + '<span class="section-note">' + esc(sectionRange(sec)) + (sec.note ? ' · ' + esc(sec.note) : '') + '</span>';
      block.appendChild(head);
      var grid = el('div', 'measures');
      state.measures.filter(function (m) { return m.section === sec.code; }).forEach(function (m) {
        var cell = el('div', 'measure');
        cell.dataset.measure = m.number;
        cell.setAttribute('role', 'button');
        cell.setAttribute('tabindex', '0');
        var chordsHtml = m.chords.map(function (c) {
          return '<div class="m-chord">' + esc(c.symbol) + '</div>' + (c.roman ? '<div class="m-roman">' + esc(c.roman) + '</div>' : '');
        }).join('');
        cell.innerHTML = '<div class="m-no">' + m.number + '</div>'
          + '<div class="m-chords">' + chordsHtml + '</div>'
          + (m.licks && m.licks.length ? '<div class="m-licks">' + m.licks.length + '릭</div>' : '')
          + (m.alternatives && m.alternatives.length ? '<div class="m-flag">alt</div>' : '');
        cell.addEventListener('click', function () { selectMeasure(m.number); });
        cell.addEventListener('keydown', function (e) { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); selectMeasure(m.number); } });
        grid.appendChild(cell);
      });
      block.appendChild(grid);
      host.appendChild(block);
    });
  }

  function deriveSections() {
    var codes = [];
    state.measures.forEach(function (m) {
      if (codes.indexOf(m.section) === -1) codes.push(m.section);
    });
    return codes.map(function (code) {
      var first = state.measures.filter(function (m) { return m.section === code; })[0];
      return { code: code, label: code, key_center: first ? first.key_center : '', note: '' };
    });
  }

  /* ================================================================
   * 5. 마디 패널
   * ============================================================== */
  function selectMeasure(number) {
    state.selectedMeasure = number;
    state.selectedChord = 0;
    var first = currentMeasure();
    var firstChord = first && first.chords[0];
    state.selectedVoicing = firstChord ? preferredVoicing(voicingsFor(firstChord.symbol), first.voicing_hint, firstChord.symbol) : 0;
    $$('.measure').forEach(function (c) { c.classList.toggle('selected', Number(c.dataset.measure) === Number(number)); });
    renderPanel();
    if (window.innerWidth <= 1180) {
      var panel = $('#measure-panel');
      if (panel && typeof panel.scrollIntoView === 'function') {
        try { panel.scrollIntoView({ behavior: 'smooth', block: 'start' }); } catch (e) {}
      }
    }
  }

  function currentMeasure() {
    return state.measures.filter(function (m) { return Number(m.number) === Number(state.selectedMeasure); })[0];
  }

  function renderPanel() {
    var panel = $('#measure-panel');
    var m = currentMeasure();
    if (!m) {
      panel.innerHTML = '<div class="panel-empty"><span class="big">🎸</span>마디를 선택하면<br>화성 분석 · 보이싱 · 릭이 여기에 표시됩니다.</div>';
      return;
    }
    var chords = m.chords.length ? m.chords : [];
    var chord = chords[state.selectedChord] || chords[0];

    var html = '';
    html += '<div class="panel-head">'
      + '<h3>마디 ' + m.number + '</h3>'
      + '<span class="chip">' + esc(m.section) + '</span>'
      + (m.key_center ? '<span class="chip amber">' + esc(m.key_center) + '</span>' : '')
      + (m.id ? '<span class="chip" style="margin-left:auto;font-size:10px">#' + m.id + '</span>' : '')
      + '</div><div class="panel-body">';

    if (m.analysis) {
      html += '<div class="desc-box" style="margin-top:0;margin-bottom:12px">' + esc(m.analysis) + '</div>';
    }

    // 코드 카드
    chords.forEach(function (c, i) {
      var tones = (c.chord_tones && c.chord_tones.length) ? c.chord_tones
        : JGA.chordTones(c.symbol).map(function (t) { return t.name + '(' + t.interval + ')'; });
      html += '<div class="chord-card' + (i === state.selectedChord ? ' active' : '') + '" data-chord-index="' + i + '">'
        + '<div class="chord-top"><span class="chord-symbol">' + esc(c.symbol) + '</span>'
        + (c.roman ? '<span class="chord-roman">' + esc(c.roman) + '</span>' : '')
        + (c.function_label ? '<span class="chord-fn">' + esc(c.function_label) + '</span>' : '')
        + '<span class="chip" style="margin-left:auto">' + esc(c.beats) + '박</span></div>'
        + '<div class="chord-row"><span class="label">스케일</span><b>' + esc(c.scale || '') + '</b>'
        + (c.scale_alt ? '<span class="label">· 대안</span>' + esc(c.scale_alt) : '') + '</div>'
        + '<div class="scale-notes">' + (c.scale_notes || []).map(function (n) { return '<span class="scale-note">' + esc(n) + '</span>'; }).join('') + '</div>'
        + '<div class="chord-row"><span class="label">가이드톤</span>'
        + (c.guide_tones || []).map(function (n) { return '<span class="guide-note">' + esc(n) + '</span>'; }).join('')
        + '<span class="label" style="margin-left:6px">코드톤</span><span>' + esc(tones.join(' · ')) + '</span></div>'
        + (m.alternatives && m.alternatives.length && i === 0
          ? '<div class="alt-chord">' + m.alternatives.map(function (a) { return '<b>' + esc(a.symbol) + '</b> ' + esc(a.note); }).join('<br>') + '</div>'
          : '')
        + '</div>';
    });

    // 보이싱
    if (chord) {
      var vs = voicingsFor(chord.symbol);
      if (state.selectedVoicing >= vs.length) state.selectedVoicing = 0;
      var v = vs[state.selectedVoicing];
      html += '<div class="block-title">코드 보이싱 <span class="sub">' + esc(chord.symbol) + (m.voicing_hint ? ' · ' + esc(m.voicing_hint) : '') + '</span><span class="line"></span></div>';
      if (vs.length) {
        html += '<div class="voicing-tabs">' + vs.map(function (x, i) {
          return '<button data-voicing="' + i + '" class="' + (i === state.selectedVoicing ? 'active' : '') + '">' + esc(x.label) + '</button>';
        }).join('') + '</div>';
        html += '<div class="voicing-stage" id="voicing-stage"></div>';
        html += '<div class="voicing-notes">' + (v ? v.notes.map(function (n, i) {
          var cls = i === 0 ? 'style="color:var(--amber)"' : '';
          return '<span ' + cls + '>' + esc(n) + '</span>';
        }).join('') : '') + '</div>';
        html += '<div class="voicing-actions">'
          + '<button class="btn small primary" data-act="strum">▶ 스트럼</button>'
          + '<button class="btn small" data-act="arpeggio">아르페지오</button>'
          + '<button class="btn small ghost" data-act="loopChord">반복</button>'
          + '</div>';
      } else {
        html += '<div class="desc-box">이 코드 성질의 기본 보이싱이 없습니다. (지판에서 직접 찾아보세요)</div>';
      }

      // 지판 전체 코드톤
      html += '<div class="block-title">지판 위 코드톤 <span class="sub">R · 3 · 5 · 7</span><span class="line"></span></div>';
      html += '<div class="neck-wrap" id="chord-neck"></div>';
    }

    // 릭
    html += '<div class="block-title">이 마디에 어울리는 릭 <span class="sub">' + (chord ? esc(chord.symbol) : '') + '</span><span class="line"></span></div>';
    html += '<div id="measure-licks" class="lick-list"><div class="desc-box">불러오는 중…</div></div>';
    html += '<div id="lick-host" class="lick-detail"></div>';
    html += '</div>';

    panel.innerHTML = html;

    // 이벤트
    $$('[data-chord-index]', panel).forEach(function (card) {
      card.addEventListener('click', function () {
        state.selectedChord = Number(card.dataset.chordIndex);
        var mc = m.chords[state.selectedChord];
        state.selectedVoicing = mc ? preferredVoicing(voicingsFor(mc.symbol), m.voicing_hint, mc.symbol) : 0;
        renderPanel();
      });
    });
    $$('[data-voicing]', panel).forEach(function (btn) {
      btn.addEventListener('click', function () {
        state.selectedVoicing = Number(btn.dataset.voicing);
        renderPanel();
      });
    });
    if (chord) {
      renderChordNeck(chord);
      var stage = $('#voicing-stage');
      if (stage && v) {
        JGA.renderChordDiagram(stage, { voicing: v, chord: chord.symbol });
      }
      $$('[data-act]', panel).forEach(function (btn) {
        btn.addEventListener('click', function () {
          var act = btn.dataset.act;
          var vv = vs[state.selectedVoicing];
          if (!vv) return;
          if (act === 'strum') {
            A.strum(voicingFreqs(vv), null, { direction: 'down', dur: 1.4 });
            btn.classList.add('is-playing');
            setTimeout(function () { btn.classList.remove('is-playing'); }, 700);
          } else if (act === 'arpeggio') {
            A.arpeggio(voicingFreqs(vv));
          } else if (act === 'loopChord') {
            A.stop();
            var loop = function () {
              A.strum(voicingFreqs(vv), null, { direction: 'down', dur: 1.2, velocity: 0.2 });
              state.chordLoop = setTimeout(loop, (60 / state.tempo) * 4000);
            };
            loop();
            toast('코드를 반복 재생합니다. (정지는 릭 정지 버튼)', 'ok');
          }
        });
      });
    }
    loadMeasureLicks(m, chord);
  }

  function renderChordNeck(chord) {
    var host = $('#chord-neck');
    if (!host) return;
    var tones = JGA.chordTones(chord.symbol);
    var dots = [];
    var scalePcs = {};
    (chord.scale_notes || []).forEach(function (n) { scalePcs[JGA.pc(n)] = true; });
    var from = 0, to = 12;
    for (var s = 1; s <= 6; s++) {
      for (var f = 0; f <= 15; f++) {
        var pc = (JGA.OPEN_STRINGS[s] + f) % 12;
        var tone = null;
        for (var i = 0; i < tones.length; i++) if (tones[i].pc === pc) tone = tones[i];
        if (!tone) continue;
        dots.push({
          string: s,
          fret: f,
          label: tone.interval === 'R' ? 'R' : tone.interval,
          cls: tone.interval === 'R' ? 'root' : (tone.interval === '3' || tone.interval === 'b7' || tone.interval === '7' ? 'guide' : (tone.interval === '5' || tone.interval === 'b5' || tone.interval === '#5' ? 'tone' : 'tension'))
        });
      }
    }
    JGA.renderNeck(host, { from: from, to: to, dots: dots });
  }

  function loadMeasureLicks(m, chord) {
    var host = $('#measure-licks');
    if (!host) return;
    var existing = (m.licks || []).slice();
    if (existing.length) {
      renderLickList(host, existing, m);
      return;
    }
    // 연결된 릭이 없으면 진행 분석으로 추천
    var chords = m.chords.map(function (c) { return c.symbol; });
    Store.analyze(chords, m.key_center).then(function (res) {
      var list = (res.licks || []).map(function (l) {
        return { id: l.id, title: l.title, pattern: l.pattern, difficulty: l.difficulty, tempo_bpm: l.tempo_bpm, position: l.position };
      });
      if (!list.length) {
        host.innerHTML = '<div class="desc-box">이 마디에 연결된 릭이 없습니다. [릭 라이브러리]에서 골라 들어보세요.</div>';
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
        + '<div class="li-meta">' + esc(l.pattern || '') + (l.position ? ' · ' + esc(l.position) : '') + '</div></div>'
        + '<div class="li-play">▶</div></div>';
    }).join('');
    $$('[data-lick]', host).forEach(function (item) {
      item.addEventListener('click', function () {
        $$('[data-lick]', host).forEach(function (x) { x.classList.remove('active'); });
        item.classList.add('active');
        openLick(item.dataset.lick, $('#lick-host'), { measure: measure });
      });
      var play = item.querySelector('.li-play');
      if (play) {
        play.addEventListener('click', function (e) {
          e.stopPropagation();
          quickPlay(item.dataset.lick);
        });
      }
    });
  }

  function quickPlay(lickId) {
    Store.getLick(lickId).then(function (lick) {
      A.playLick(lick, {
        bpm: lick.tempo_bpm,
        chordVoicings: buildChordVoicings(lick),
        backing: false,
        metronome: state.metronomeOn
      });
      toast('▶ ' + lick.title + ' (' + lick.tempo_bpm + ' BPM)', 'ok');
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
   * 6. 릭 상세
   * ============================================================== */
  function openLick(lickId, host, opts) {
    if (!host) return;
    host.innerHTML = '<div class="desc-box">릭을 불러오는 중…</div>';
    Store.getLick(lickId).then(function (lick) {
      state.currentLick = lick;
      renderLickDetail(host, lick, opts || {});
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
    html += '<div class="lick-hero">'
      + '<h4>' + esc(lick.title) + ' <span class="diff ' + esc(lick.difficulty) + '">' + esc(lick.difficulty) + '</span></h4>'
      + '<div class="meta">'
      + (lick.pattern ? '<span class="chip amber">' + esc(lick.pattern) + '</span>' : '')
      + (lick.key_center ? '<span class="chip">' + esc(lick.key_center) + '</span>' : '')
      + (lick.position ? '<span class="chip">' + esc(lick.position) + '</span>' : '')
      + '<span class="chip">' + esc(lick.beats) + '박 · ' + esc(lick.notes.length) + '음</span>'
      + '</div>'
      + (lick.progression ? '<div class="lc-prog" style="font-family:var(--mono);font-size:11.5px;color:var(--muted);margin-top:8px">' + esc(lick.progression) + '</div>' : '')
      + '</div>';

    html += '<div class="transport">'
      + '<button class="btn primary" data-lick-act="play">▶ 재생</button>'
      + '<button class="btn" data-lick-act="stop">■ 정지</button>'
      + '<label class="check"><input type="checkbox" data-lick-act="loop"> 반복</label>'
      + '<label class="check"><input type="checkbox" data-lick-act="backing"> 백킹 코드</label>'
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
    var dots = JGA.dotsFromNotes(lick.notes, {});
    JGA.renderNeck(neckHost, { from: range[0], to: range[1], dots: dots, positionRange: [lick.notes.length ? Math.min.apply(null, lick.notes.map(function (n) { return n.fret; })) : 0, lick.notes.length ? Math.max.apply(null, lick.notes.map(function (n) { return n.fret; })) : 0] });

    var table = host.querySelector('[data-note-table]');
    table.innerHTML = lick.notes.map(function (n) {
      return '<div class="note-row" data-note="' + n.index + '">'
        + '<span class="idx">' + n.index + '</span>'
        + '<span class="nn">' + esc(n.note_name) + '</span>'
        + '<span class="sf">' + n.string + '줄 ' + n.fret + '프렛</span>'
        + '<span class="iv"><span class="iv-badge ' + esc(n.role) + '">' + esc(n.interval) + '</span>'
        + '<span style="color:var(--muted-2);font-size:11px">' + esc(n.chord) + '</span></span>'
        + '<span class="cm">' + esc(n.comment) + '</span>'
        + '</div>';
    }).join('');

    var tempoInput = host.querySelector('[data-lick-act="tempo"]');
    var tempoLabel = host.querySelector('[data-tempo-label]');

    function highlight(index) {
      $$('.note-row', host).forEach(function (r) { r.classList.toggle('active', Number(r.dataset.note) === Number(index)); });
      $$('.neck-dot-g', host).forEach(function (g) {
        var on = String(g.dataset.key) === String(index);
        g.classList.toggle('flash', on);
      });
    }

    function play() {
      var bpm = Number(tempoInput.value);
      var loop = host.querySelector('[data-lick-act="loop"]').checked;
      var backing = host.querySelector('[data-lick-act="backing"]').checked;
      var metro = host.querySelector('[data-lick-act="metro"]').checked;
      var playBtn = host.querySelector('[data-lick-act="play"]');
      playBtn.classList.add('is-playing');
      playBtn.textContent = '▮ 재생 중';
      A.playLick(lick, {
        bpm: bpm, loop: loop, backing: backing, metronome: metro,
        chordVoicings: buildChordVoicings(lick),
        onNote: function (n) { highlight(n.index); },
        onEnd: function () {
          playBtn.classList.remove('is-playing');
          playBtn.textContent = '▶ 재생';
          highlight(-1);
        }
      });
    }

    host.querySelector('[data-lick-act="play"]').addEventListener('click', play);
    host.querySelector('[data-lick-act="stop"]').addEventListener('click', function () {
      A.stop();
      var playBtn = host.querySelector('[data-lick-act="play"]');
      playBtn.classList.remove('is-playing');
      playBtn.textContent = '▶ 재생';
      highlight(-1);
    });
    tempoInput.addEventListener('input', function () {
      tempoLabel.textContent = tempoInput.value;
    });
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
   * 7. 진행 분석기
   * ============================================================== */
  function renderAnalyzer() {
    var host = $('#analyzer-body');
    if (host.dataset.ready) return;
    host.dataset.ready = '1';
    host.innerHTML = ''
      + '<div class="analyzer-grid">'
      + '<div class="card">'
      + '<h3>코드 진행 입력</h3>'
      + '<div class="field"><label for="prog-input">코드를 공백 또는 | 로 구분해 입력하세요</label>'
      + '<textarea id="prog-input" placeholder="Dm7 G7 Cmaj7 A7alt">Bbm7 Eb7 Abmaj7 | Dbmaj7 Dbm7 Cm7 Bdim7</textarea>'
      + '<div class="hint">예: Dm7 G7 Cmaj7 A7alt · Gm7b5 C7alt Fm7 · A7 Abmaj7</div></div>'
      + '<div class="examples">'
      + '<button data-ex="Dm7 G7 Cmaj7 A7alt">Dm7 G7 Cmaj7 A7alt</button>'
      + '<button data-ex="Bbm7 Eb7 Abmaj7">Ab ii-V-I</button>'
      + '<button data-ex="Gm7b5 C7alt Fm7">단조 ii-V-i</button>'
      + '<button data-ex="Dbmaj7 Dbm7 Cm7 Bdim7">크로매틱 라인</button>'
      + '<button data-ex="F#m7 B7 Emaj7 C7alt Fm7">전조 + 얼터드</button>'
      + '</div>'
      + '<div class="field"><label for="key-hint">키 지정 (선택)</label>'
      + '<input id="key-hint" type="text" placeholder="예: Ab Major, F Minor">'
      + '<div class="hint">비워두면 자동으로 조성을 추정합니다.</div></div>'
      + '<button class="btn primary" id="btn-analyze" style="width:100%">진행 분석하기</button>'
      + '</div>'
      + '<div id="analyzer-result" class="card"><div class="panel-empty"><span class="big">🎼</span>코드를 입력하고 분석하면<br>조성 · 기능 · 어울리는 릭을 보여줍니다.</div></div>'
      + '</div>';

    $$('[data-ex]').forEach(function (b) {
      b.addEventListener('click', function () {
        $('#prog-input').value = b.dataset.ex;
        runAnalyze();
      });
    });
    $('#btn-analyze').addEventListener('click', runAnalyze);
    $('#prog-input').addEventListener('keydown', function (e) {
      if (e.key === 'Enter' && (e.metaKey || e.ctrlKey)) runAnalyze();
    });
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
      + '<div><div style="font-size:11px;color:var(--muted-2);letter-spacing:.08em">추정 조성</div>'
      + '<div class="key-big">' + esc(key.center || '-') + '</div></div>'
      + '<div class="conf-bar"><i style="width:' + conf + '%"></i></div>'
      + '<div style="font-family:var(--mono);font-size:12px;color:var(--muted)">' + conf + '% 확신</div>'
      + '</div>';
    html += '<div class="chord-line">' + (res.chords || []).map(function (c) {
      return '<div class="chord-pill" data-chord-play="' + esc(c.symbol) + '" title="클릭하면 소리 미리듣기">'
        + '<div class="sym">' + esc(c.symbol) + '</div>'
        + '<div class="rom">' + esc(c.roman || '') + '</div>'
        + '<div class="sc">' + esc(c.scale || '') + '</div>'
        + '</div>';
    }).join('') + '</div>';
    if (res.patterns && res.patterns.length) {
      html += '<div class="block-title">발견한 진행<span class="line"></span></div>';
      html += res.patterns.map(function (p) {
        return '<div class="pattern-item"><div class="pt"><span class="type-tag">' + esc(p.type) + '</span> ' + esc(p.label) + '</div>'
          + '<div class="pd">' + esc(p.detail) + '</div></div>';
      }).join('');
    }
    if (res.suggestions && res.suggestions.length) {
      html += '<div class="block-title">연주 제안<span class="line"></span></div>';
      html += res.suggestions.map(function (s) { return '<div class="desc-box" style="margin-top:6px">· ' + esc(s) + '</div>'; }).join('');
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

  /* ================================================================
   * 8. 릭 라이브러리
   * ============================================================== */
  function renderLibrary() {
    renderLickCards();
  }

  function renderLickCards() {
    var host = $('#library-list');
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
          + '<h4>' + esc(l.title) + '</h4>'
          + '<div class="lc-meta"><span class="diff ' + esc(l.difficulty) + '">' + esc(l.difficulty) + '</span>'
          + (l.key_center ? '<span class="chip">' + esc(l.key_center) + '</span>' : '')
          + (l.position ? '<span class="chip">' + esc(l.position) + '</span>' : '')
          + '<span class="chip">' + esc(l.tempo_bpm) + ' BPM</span></div>'
          + '<div class="lc-prog">' + esc(l.progression || l.pattern) + '</div>'
          + '<div class="lc-desc">' + esc(l.description || '') + '</div>'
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
   * 9. 곡·릭 관리
   * ============================================================== */
  function renderManage() {
    var host = $('#manage-body');
    if (host.dataset.ready) return;
    host.dataset.ready = '1';
    host.innerHTML = ''
      + '<div class="manage-grid">'
      + '<div class="card"><h3>곡 목록</h3><div id="manage-song-list"></div>'
      + '<button class="btn primary" id="btn-new-song" style="width:100%;margin-top:8px">+ 새 곡 추가</button></div>'
      + '<div class="card"><h3 id="song-form-title">곡 정보</h3><div id="song-form"></div></div>'
      + '</div>'
      + '<div class="manage-grid" style="margin-top:20px">'
      + '<div class="card"><h3>릭 목록</h3><div id="manage-lick-list" style="max-height:420px;overflow:auto"></div>'
      + '<button class="btn primary" id="btn-new-lick" style="width:100%;margin-top:8px">+ 새 릭 추가</button></div>'
      + '<div class="card"><h3 id="lick-form-title">릭 정보</h3><div id="lick-form"></div></div>'
      + '</div>';

    $('#btn-new-song').addEventListener('click', function () {
      state.manageSongId = null;
      renderSongForm(null);
    });
    $('#btn-new-lick').addEventListener('click', function () {
      state.editLickId = null;
      renderLickForm(null);
    });
    refreshManageLists();
    renderSongForm(null);
    renderLickForm(null);
  }

  function refreshManageLists() {
    Store.listSongs().then(function (songs) {
      state.songs = songs;
      var host = $('#manage-song-list');
      if (!host) return;
      host.innerHTML = songs.map(function (s) {
        return '<div class="list-item' + (String(s.id) === String(state.manageSongId) ? ' active' : '') + '" data-song="' + esc(s.id) + '">'
          + '<div class="li-main"><div>' + esc(s.title) + '</div><div class="li-sub">' + esc(s.original_key || '') + ' · ' + (s.measure_count || 0) + '마디' + (s.is_seed ? ' · 기본' : '') + '</div></div>'
          + '</div>';
      }).join('');
      $$('[data-song]', host).forEach(function (item) {
        item.addEventListener('click', function () {
          state.manageSongId = item.dataset.song;
          refreshManageLists();
          Store.getSong(item.dataset.song).then(function (data) { renderSongForm(data.song, data); });
        });
      });
    });
    Store.listLicks({}).then(function (licks) {
      var host = $('#manage-lick-list');
      if (!host) return;
      host.innerHTML = licks.map(function (l) {
        return '<div class="list-item" data-lick-row="' + esc(l.id) + '">'
          + '<div class="li-main"><div>' + esc(l.title) + '</div><div class="li-sub">' + esc(l.pattern || '') + ' · ' + esc(l.difficulty) + '</div></div>'
          + '</div>';
      }).join('');
      $$('[data-lick-row]', host).forEach(function (item) {
        item.addEventListener('click', function () {
          $$('[data-lick-row]', host).forEach(function (x) { x.classList.remove('active'); });
          item.classList.add('active');
          state.editLickId = item.dataset.lickRow;
          Store.getLick(item.dataset.lickRow).then(renderLickForm);
        });
      });
    });
  }

  function renderSongForm(song, full) {
    var host = $('#song-form');
    if (!host) return;
    song = song || {};
    var isNew = !song.id;
    $('#song-form-title').textContent = isNew ? '새 곡 추가' : '곡 정보 수정 — ' + (song.title || '');
    var chartText = '';
    if (full && full.sections && full.sections.length) {
      chartText = full.sections.map(function (sec) {
        var measures = full.measures.filter(function (m) { return m.section === sec.code; });
        return '[' + sec.code + ']\n' + measures.map(function (m) { return m.chords_text || m.chords.map(function (c) { return c.symbol; }).join(' '); }).join(' | ');
      }).join('\n');
    }
    host.innerHTML = ''
      + '<div class="form-grid">'
      + '<div class="field"><label>제목 *</label><input type="text" id="f-title" value="' + esc(song.title || '') + '" placeholder="예: Autumn Leaves"></div>'
      + '<div class="field"><label>작곡가</label><input type="text" id="f-composer" value="' + esc(song.composer || '') + '" placeholder="예: Joseph Kosma"></div>'
      + '<div class="field"><label>원곡 키</label><input type="text" id="f-key" value="' + esc(song.original_key || '') + '" placeholder="예: G Minor"></div>'
      + '<div class="field"><label>템포 (BPM)</label><input type="number" id="f-tempo" value="' + esc(song.tempo_bpm || 120) + '" min="40" max="300"></div>'
      + '<div class="field"><label>박자</label><input type="text" id="f-meter" value="' + esc(song.meter || '4/4') + '"></div>'
      + '<div class="field"><label>형식</label><input type="text" id="f-form" value="' + esc(song.song_form || '') + '" placeholder="예: 32마디 AABA"></div>'
      + '<div class="field"><label>난이도</label><select id="f-diff">'
      + ['초급', '초중급', '중급', '고급'].map(function (d) { return '<option value="' + d + '"' + (song.difficulty === d ? ' selected' : '') + '>' + d + '</option>'; }).join('')
      + '</select></div>'
      + '<div class="field"><label>태그</label><input type="text" id="f-tags" value="' + esc(song.tags || '') + '" placeholder="jazz standard, bebop"></div>'
      + '<div class="field full"><label>설명</label><textarea id="f-desc" style="min-height:60px">' + esc(song.description || '') + '</textarea></div>'
      + '<div class="field full"><label>리드시트 (코드 차트) *</label>'
      + '<textarea id="f-chart" style="min-height:150px" placeholder="[A]\nDm7 | G7 | Cmaj7 | Cmaj7 | Fm7 | Bb7 | Ebmaj7 | Ebmaj7">' + esc(chartText) + '</textarea>'
      + '<div class="hint">[섹션] 이름으로 구역을 나누고, | 로 마디를 구분합니다. 한 마디에 코드가 2개면 "Dm7 G7"처럼 띄어 쓰면 자동으로 2·4박에 배치하고 화성을 분석합니다.</div></div>'
      + '</div>'
      + '<div class="row-actions">'
      + '<button class="btn primary" id="btn-save-song">' + (isNew ? '곡 추가' : '저장') + '</button>'
      + (isNew ? '' : '<button class="btn danger" id="btn-del-song">삭제</button>')
      + '</div>';

    $('#btn-save-song').addEventListener('click', function () {
      var data = {
        title: $('#f-title').value.trim(),
        composer: $('#f-composer').value.trim(),
        original_key: $('#f-key').value.trim(),
        tempo_bpm: Number($('#f-tempo').value) || 120,
        meter: $('#f-meter').value.trim() || '4/4',
        song_form: $('#f-form').value.trim(),
        difficulty: $('#f-diff').value,
        tags: $('#f-tags').value.trim(),
        description: $('#f-desc').value.trim(),
        chart_text: $('#f-chart').value
      };
      if (!data.title) { toast('곡 제목을 입력하세요.', 'err'); return; }
      if (!data.chart_text.trim()) { toast('리드시트(코드 차트)를 입력하세요.', 'err'); return; }
      Store.saveSong(data, song.id).then(function (id) {
        toast('저장했습니다: ' + data.title, 'ok');
        state.manageSongId = id;
        refreshManageLists();
        if (state.isStatic) { toast('정적 버전이라 이 브라우저에만 저장됩니다.', 'ok'); }
      }).catch(function (e) { toast('저장 실패: ' + e.message, 'err'); });
    });
    if (!isNew) {
      $('#btn-del-song').addEventListener('click', function () {
        if (!confirm('"' + (song.title || '') + '" 곡을 삭제할까요?')) return;
        Store.deleteSong(song.id).then(function () {
          toast('삭제했습니다.', 'ok');
          state.manageSongId = null;
          refreshManageLists();
          renderSongForm(null);
        }).catch(function (e) { toast('삭제 실패: ' + e.message, 'err'); });
      });
    }
  }

  function renderLickForm(lick) {
    var host = $('#lick-form');
    if (!host) return;
    lick = lick || {};
    var isNew = !lick.id;
    $('#lick-form-title').textContent = isNew ? '새 릭 추가' : '릭 수정 — ' + (lick.title || '');
    host.innerHTML = ''
      + '<div class="form-grid">'
      + '<div class="field"><label>제목 *</label><input type="text" id="l-title" value="' + esc(lick.title || '') + '"></div>'
      + '<div class="field"><label>패턴 (진행 유형)</label><input type="text" id="l-pattern" value="' + esc(lick.pattern || '') + '" placeholder="예: ii-V-I Major in Ab"></div>'
      + '<div class="field"><label>코드 진행</label><input type="text" id="l-prog" value="' + esc(lick.progression || '') + '" placeholder="예: Bbm7 | Eb7 | Abmaj7"></div>'
      + '<div class="field"><label>키</label><input type="text" id="l-key" value="' + esc(lick.key_center || '') + '" placeholder="예: Ab Major"></div>'
      + '<div class="field"><label>난이도</label><select id="l-diff">'
      + ['초급', '초중급', '중급', '고급'].map(function (d) { return '<option value="' + d + '"' + (lick.difficulty === d ? ' selected' : '') + '>' + d + '</option>'; }).join('')
      + '</select></div>'
      + '<div class="field"><label>템포 (BPM)</label><input type="number" id="l-tempo" value="' + esc(lick.tempo_bpm || 120) + '" min="40" max="300"></div>'
      + '<div class="field"><label>포지션</label><input type="text" id="l-pos" value="' + esc(lick.position || '') + '" placeholder="예: 5–9프렛"></div>'
      + '<div class="field"><label>박 길이</label><input type="number" id="l-beats" step="0.5" value="' + esc(lick.beats || 8) + '"></div>'
      + '<div class="field full"><label>탭 (6줄 ASCII) *</label>'
      + '<textarea id="l-tab" style="min-height:140px" placeholder="e|---------------------------|\nB|------9--11-9--------------|\nG|---10----------10----------|\nD|11----------------11-10----|\nA|---------------------------|\nE|---------------------------|">' + esc(lick.tab || '') + '</textarea>'
      + '<div class="hint">탭을 붙여넣으면 각 음의 줄/프렛/음이름을 자동 계산합니다. 코드 진행을 함께 적으면 음별 인터벌 해석도 자동으로 붙습니다.</div></div>'
      + '<div class="field full"><label>설명</label><textarea id="l-desc" style="min-height:60px">' + esc(lick.description || '') + '</textarea></div>'
      + '<div class="field full"><label>연주 팁</label><textarea id="l-tips" style="min-height:60px">' + esc(lick.tips || '') + '</textarea></div>'
      + '</div>'
      + '<div class="row-actions"><button class="btn primary" id="btn-save-lick">' + (isNew ? '릭 추가' : '저장') + '</button>'
      + (isNew ? '' : '<button class="btn danger" id="btn-del-lick">삭제</button>') + '</div>';

    $('#btn-save-lick').addEventListener('click', function () {
      var tabText = $('#l-tab').value;
      var prog = $('#l-prog').value;
      var notes = notesFromTab(tabText, prog);
      if (!notes.length) { toast('탭에서 음을 찾지 못했습니다. 6줄 탭을 붙여넣어 주세요.', 'err'); return; }
      var beats = Number($('#l-beats').value) || 8;
      var data = {
        title: $('#l-title').value.trim(),
        pattern: $('#l-pattern').value.trim(),
        progression: prog.trim(),
        key_center: $('#l-key').value.trim(),
        difficulty: $('#l-diff').value,
        tempo_bpm: Number($('#l-tempo').value) || 120,
        position_desc: $('#l-pos').value.trim(),
        beats: beats,
        tab_text: tabText,
        description: $('#l-desc').value.trim(),
        tips: $('#l-tips').value.trim(),
        notes: notes
      };
      if (!data.title) { toast('릭 제목을 입력하세요.', 'err'); return; }
      Store.saveLick(data, lick.id).then(function (id) {
        toast('저장했습니다: ' + data.title, 'ok');
        state.editLickId = id;
        refreshManageLists();
      }).catch(function (e) { toast('저장 실패: ' + e.message, 'err'); });
    });
    if (!isNew) {
      $('#btn-del-lick').addEventListener('click', function () {
        if (!confirm('"' + (lick.title || '') + '" 릭을 삭제할까요?')) return;
        Store.deleteLick(lick.id).then(function () {
          toast('삭제했습니다.', 'ok');
          state.editLickId = null;
          refreshManageLists();
          renderLickForm(null);
        }).catch(function (e) { toast('삭제 실패: ' + e.message, 'err'); });
      });
    }
  }

  /** 탭 + 코드 진행 텍스트 -> 음표 배열(음이름/인터벌/해설 포함) */
  function notesFromTab(tabText, progressionText) {
    var notes = JGA.parseTab(tabText);
    if (!notes.length) return [];
    var chords = String(progressionText || '').replace(/[|,]/g, ' ').split(/\s+/).filter(Boolean);
    var totalBeats = notes.reduce(function (max, n) { return Math.max(max, n.beat + 0.5); }, 0);
    var chunk = chords.length ? totalBeats / chords.length : totalBeats;
    return notes.map(function (n) {
      var ci = chordishIndex(n.beat, chunk, chords.length);
      var chord = chords[ci] || '';
      var interval = chord ? JGA.intervalOf(JGA.midiToName(n.midi), chord) : '';
      var role = !chord ? 'tone'
        : (interval === 'R' ? 'root'
          : (['3', 'b7', '7'].indexOf(interval) !== -1 ? 'guide'
            : (['9', '11', '13'].indexOf(interval) !== -1 ? 'tension'
              : (['b9', '#9', '#11', 'b13', '#5', 'b5'].indexOf(interval) !== -1 ? 'altered' : 'passing'))));
      var name = JGA.midiToName(n.midi);
      return {
        index: n.index, string: n.string, fret: n.fret, note: name,
        note_name: name.replace(/-?\d+$/, ''), midi: n.midi, freq: JGA.freqOf(n.midi),
        beat: n.beat, dur: 0.5, chord: chord, interval: interval || '-', interval_kr: '',
        role: role, comment: chord ? chord + '의 ' + interval : '', finger: 0
      };
    });
  }

  function chordishIndex(beat, chunk, count) {
    if (!count) return 0;
    var i = Math.floor(beat / chunk);
    return Math.max(0, Math.min(count - 1, i));
  }

  /* ================================================================
   * 10. 뷰 전환 / 초기화
   * ============================================================== */
  function setView(view) {
    state.view = view;
    $$('.tabs button').forEach(function (b) { b.classList.toggle('active', b.dataset.view === view); });
    $$('.view').forEach(function (v) { v.classList.toggle('active', v.id === 'view-' + view); });
    if (view === 'analyzer') renderAnalyzer();
    if (view === 'licks' || view === 'library') renderLibrary();
    if (view === 'manage') renderManage();
    try { if (typeof window.scrollTo === 'function') window.scrollTo({ top: 0, behavior: 'smooth' }); } catch (e) {}
  }

  function loadSong(id) {
    Store.getSong(id).then(function (data) {
      state.song = data.song;
      state.sections = data.sections || [];
      state.measures = (data.measures || []).map(function (m) {
        var normalized = normalizeMeasure(m);
        normalized.licks = m.licks || normalized.licks || [];
        return normalized;
      });
      state.tempo = state.song.tempo_bpm || 120;
      $('#global-tempo').value = state.tempo;
      $('#tempo-label').textContent = state.tempo;
      renderSongHead();
      renderChart();
      state.selectedMeasure = null;
      renderPanel();
      if (state.measures.length) selectMeasure(state.measures[0].number);
    }).catch(function (e) {
      toast('곡을 불러오지 못했습니다: ' + e.message, 'err');
      showBanner({ ok: false, error: e.message, hints: ['sql/schema.sql 과 sql/seed_attya.sql 을 phpMyAdmin에서 가져오기 했는지 확인하세요.'] });
    });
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
    if (Store.isStatic) {
      var banner = $('#db-banner');
      if (banner) {
        banner.classList.remove('hidden');
        banner.classList.add('note');
        banner.innerHTML = '<h4>GitHub Pages 미리보기 모드</h4>'
          + '<div style="color:var(--muted);font-size:12.5px">내장된 All The Things You Are 데이터로 바로 연습할 수 있습니다. 추가한 곡·릭은 이 브라우저(localStorage)에만 저장됩니다. 실제 DB 저장은 XAMPP 버전에서 동작합니다.</div>';
      }
      return;
    }
    Store.api('songs.php').then(function () {
      $('#db-banner').classList.add('hidden');
    }).catch(function (e) {
      if (e.payload && e.payload.db) showBanner(e.payload.db);
      else showBanner({ error: e.message, hints: ['XAMPP의 Apache/MySQL 실행 상태와 config/db.php 를 확인하세요.'] });
    });
  }

  function init() {
    // 탭
    $$('.tabs button').forEach(function (b) {
      b.addEventListener('click', function () { setView(b.dataset.view); });
    });
    // 템포
    var tempoInput = $('#global-tempo');
    if (tempoInput) {
      tempoInput.addEventListener('input', function () {
        state.tempo = Number(tempoInput.value);
        $('#tempo-label').textContent = state.tempo;
      });
    }
    // 메트로놈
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
    // 라이브러리 필터
    var search = $('#lib-search');
    if (search) {
      var timer = null;
      search.addEventListener('input', function () {
        clearTimeout(timer);
        timer = setTimeout(renderLickCards, 220);
      });
      $('#lib-diff').addEventListener('change', renderLickCards);
    }

    checkDb();
    Store.listSongs().then(function (songs) {
      state.songs = songs;
      var song = songs.filter(function (s) { return s.slug === 'all-the-things-you-are'; })[0] || songs[0];
      if (song) loadSong(song.id);
      else {
        toast('곡이 없습니다. [곡·릭 관리]에서 추가하세요.', 'err');
        renderSongHead();
      }
    }).catch(function () {
      // DB 없이도 정적 데이터로 화면을 채운다 (XAMPP 미설정 상태 안내)
      if (!Store.isStatic && window.JGA_DATA) {
        var seed = Store.seedData();
        state.song = seed.song;
        state.sections = seed.sections;
        state.measures = seed.measures;
        renderSongHead();
        renderChart();
        if (state.measures.length) selectMeasure(1);
      }
    });
  }

  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', init);
  else init();

  window.JGAApp = { state: state, Store: Store, setView: setView, loadSong: loadSong };
})();
