/*!
 * RGMTAB — 튜닝/프렛/6줄 TAB 계산 유틸
 * ---------------------------------------------------------------
 * 1) MIDI 음 → 기타 줄/프렛 자동 배치 (손 위치를 따라가는 탐색)
 * 2) 곡 데이터 → 마디별 TAB 격자 (16분음표 칸)
 * 3) 6줄 ASCII TAB 텍스트 → 노트로 파싱 (직접 붙여넣기용)
 */
(function (root, factory) {
  var api = factory();
  if (typeof module === "object" && module.exports) module.exports = api;
  else root.RGMTAB = api;
})(typeof self !== "undefined" ? self : this, function () {
  "use strict";

  var NOTE_NAMES = ["C", "C#", "D", "Eb", "E", "F", "F#", "G", "Ab", "A", "Bb", "B"];
  var TUNINGS = {
    standard: { label: "Standard (E A D G B e)", strings: [40, 45, 50, 55, 59, 64] },
    Eb: { label: "Eb Standard (반음 낮춤)", strings: [39, 44, 49, 54, 58, 63] },
    DropD: { label: "Drop D (D A D G B e)", strings: [38, 45, 50, 55, 59, 64] },
  };
  var STRING_LABELS = ["E", "A", "D", "G", "B", "e"];

  function tuningStrings(name) {
    return (TUNINGS[name] || TUNINGS.standard).strings;
  }

  function midiToName(midi) {
    return NOTE_NAMES[((midi % 12) + 12) % 12] + (Math.floor(midi / 12) - 1);
  }

  function midiToPitchClass(midi) {
    return NOTE_NAMES[((midi % 12) + 12) % 12];
  }

  function nameToMidi(name) {
    var m = /^([A-Ga-g])([#b]?)(-?\d)$/.exec(String(name).trim());
    if (!m) return null;
    var pc = { C: 0, D: 2, E: 4, F: 5, G: 7, A: 9, B: 11 }[m[1].toUpperCase()];
    if (m[2] === "#") pc += 1;
    if (m[2] === "b") pc -= 1;
    return pc + 12 * (parseInt(m[3], 10) + 1);
  }

  /* ------------------------------------------------------------- 이조 */
  var KEY_MAJOR = ["C", "Db", "D", "Eb", "E", "F", "Gb", "G", "Ab", "A", "Bb", "B"];
  var KEY_MINOR = ["C", "C#", "D", "Eb", "E", "F", "F#", "G", "Ab", "A", "Bb", "B"];
  var FLAT_MAJOR_PC = { 1: 1, 3: 1, 6: 1, 8: 1, 10: 1 };
  var FLAT_MINOR_PC = { 0: 1, 2: 1, 3: 1, 5: 1, 7: 1, 8: 1, 10: 1 };

  function nameToPc(name) {
    var m = /^([A-Ga-g])([#b]{0,2})/.exec(String(name || "").trim());
    if (!m) return 0;
    var base = { C: 0, D: 2, E: 4, F: 5, G: 7, A: 9, B: 11 }[m[1].toUpperCase()];
    var acc = m[2] || "";
    return ((base + (acc.split("#").length - 1) - (acc.split("b").length - 1)) % 12 + 12) % 12;
  }

  function isMinorKey(key) {
    var m = /^([A-G][#b]?)(.*)$/.exec(String(key || "").trim());
    if (!m) return false;
    return /^m(?!aj)/.test(m[2]) || /minor|마이너/i.test(m[2]);
  }

  /** 조표가 플랫인가 (이조 후 코드 표기 방향) */
  function isFlatKey(key) {
    var m = /^([A-G][#b]?)/.exec(String(key || "").trim());
    if (!m) return true;
    if (m[1].indexOf("b") !== -1) return true;
    if (m[1].indexOf("#") !== -1) return false;
    var minor = isMinorKey(key);
    return !!(minor ? FLAT_MINOR_PC : FLAT_MAJOR_PC)[nameToPc(m[1])];
  }

  /** "Em" / "F#m" / "D" / "Bb" 같은 키 이름을 반음 수만큼 이조 */
  function transposeKeyName(key, semis) {
    var s = Number(semis) || 0;
    if (!s) return key;
    var m = /^([A-G][#b]?)(.*)$/.exec(String(key || "").trim());
    if (!m) return key;
    var list = isMinorKey(key) ? KEY_MINOR : KEY_MAJOR;
    return list[((nameToPc(m[1]) + s) % 12 + 12) % 12] + m[2];
  }

  /** "Em" / "D/F#" / "Bbmaj7" 같은 코드명을 반음 수만큼 이조 */
  function transposeChordName(name, semis, flat) {
    var s = Number(semis) || 0;
    if (!s) return name;
    var str = String(name == null ? "" : name).trim();
    if (!str) return name;
    var bass = null;
    if (str.indexOf("/") !== -1) {
      var parts = str.split("/");
      str = parts[0].trim();
      bass = parts.slice(1).join("/").trim();
    }
    var m = /^([A-G][#b]?)(.*)$/.exec(str);
    if (!m) return name;
    var list = flat ? ["C", "Db", "D", "Eb", "E", "F", "Gb", "G", "Ab", "A", "Bb", "B"]
                   : ["C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B"];
    var out = list[((nameToPc(m[1]) + s) % 12 + 12) % 12] + m[2];
    if (bass) {
      var bm = /^([A-G][#b]?)(.*)$/.exec(bass);
      out += "/" + (bm ? list[((nameToPc(bm[1]) + s) % 12 + 12) % 12] + bm[2] : bass);
    }
    return out;
  }

  function barStarts(bars) {
    var out = [];
    var b = 0;
    (bars || [4]).forEach(function (beats) {
      out.push(b);
      b += beats;
    });
    return out;
  }

  function totalBeats(bars) {
    return (bars || [4]).reduce(function (a, b) {
      return a + b;
    }, 0);
  }

  function locateBar(bars, beat) {
    var starts = barStarts(bars);
    for (var i = starts.length - 1; i >= 0; i--) {
      if (beat >= starts[i] - 1e-6) return i;
    }
    return 0;
  }

  function fmtBeat(bars, beat) {
    var i = locateBar(bars, beat);
    var starts = barStarts(bars);
    var within = beat - starts[i];
    var b = Math.floor(within) + 1;
    var sub = Math.round((within - Math.floor(within)) * 4) + 1;
    return { bar: i + 1, beat: b, sub: sub, text: (i + 1) + "마디 " + b + "박" };
  }

  /* --------------------------------------------------- 자동 줄/프렛 배치 */

  function candidatesFor(midi, strings) {
    var out = [];
    for (var s = 0; s < strings.length; s++) {
      var fret = midi - strings[s];
      if (fret >= 0 && fret <= 19) out.push({ s: s, f: fret });
    }
    return out;
  }

  function assignGroup(pitches, strings, prevFret) {
    // pitches: 오름차순. 줄 번호도 오름차순이어야 함(낮은 음=낮은 줄)
    var best = null;
    var cands = pitches.map(function (p) {
      return candidatesFor(p, strings);
    });
    if (cands.some(function (c) { return !c.length; })) {
      // 너무 높거나 낮은 음: 옥타브를 접어 배치
      pitches = pitches.map(function (p) {
        while (p - strings[0] < 0) p += 12;
        while (p - strings[5] > 19) p -= 12;
        return p;
      });
      cands = pitches.map(function (p) {
        return candidatesFor(p, strings);
      });
    }
    function walk(i, lastString, acc) {
      if (i === pitches.length) {
        var frets = acc.map(function (a) { return a.f; });
        var span = Math.max.apply(null, frets) - Math.min.apply(null, frets);
        var avg = frets.reduce(function (a, b) { return a + b; }, 0) / frets.length;
        var cost = span * 1.35 + Math.abs(avg - prevFret) * 0.45 + avg * 0.03;
        if (frets.some(function (f) { return f > 15; })) cost += 2.5;
        if (!best || cost < best.cost) best = { cost: cost, notes: acc.slice() };
        return;
      }
      var list = cands[i].slice().sort(function (a, b) { return a.f - b.f; });
      for (var k = 0; k < list.length; k++) {
        var c = list[k];
        if (c.s <= lastString) continue;
        acc.push(c);
        walk(i + 1, c.s, acc);
        acc.pop();
      }
      // 같은 줄을 두 음이 나눠 쓸 수 없으므로, 후보가 없으면 이 경로는 실패
    }
    walk(0, -1, []);
    if (!best) {
      // 단일 음 폴백
      return pitches.map(function (p) {
        var c = candidatesFor(p, strings)[0] || { s: 0, f: Math.max(0, p - strings[0]) };
        return { s: c.s, f: c.f };
      });
    }
    return best.notes;
  }

  /**
   * s/f 가 없는 노트에 줄/프렛을 붙인다. (같은 박에 울리는 음은 화음으로 묶음)
   */
  function autoFret(notes, tuningName) {
    var strings = tuningStrings(tuningName);
    var groups = {};
    var order = [];
    notes.forEach(function (note) {
      var key = Math.round(note.b * 8) / 8;
      if (!groups[key]) {
        groups[key] = [];
        order.push(key);
      }
      groups[key].push(note);
    });
    order.sort(function (a, b) { return a - b; });
    var prevFret = 7;
    var out = [];
    order.forEach(function (key) {
      var group = groups[key];
      var sorted = group.slice().sort(function (a, b) { return a.n - b.n; });
      var placed = assignGroup(sorted.map(function (n) { return n.n; }), strings, prevFret);
      sorted.forEach(function (note, i) {
        var copy = Object.assign({}, note);
        copy.s = placed[i].s;
        copy.f = placed[i].f;
        out.push(copy);
      });
      if (placed.length) {
        prevFret = placed.reduce(function (a, p) { return a + p.f; }, 0) / placed.length;
      }
    });
    out.sort(function (a, b) { return a.b - b.b || a.n - b.n; });
    return out;
  }

  /* --------------------------------------------------------- TAB 격자 */

  function buildTabGrid(song, trackIds, options) {
    options = options || {};
    var semis = Number(options.transpose) || 0;
    var tuningName = song.tuning || "standard";
    var strings = tuningStrings(tuningName);
    var bars = song.bars || [4];
    var starts = barStarts(bars);
    var tracks = (song.tracks || []).filter(function (t) {
      return trackIds.indexOf(t.id) >= 0 && t.notes && t.notes.length;
    });
    var notes = [];
    tracks.forEach(function (track) {
      track.notes.forEach(function (note) {
        var copy = Object.assign({}, note, { track: track.id, role: track.role });
        if (semis && track.role !== "drums" && track.instrument !== "drums") {
          /* 이조: 음정을 반음 옮기고, 같은 줄에서 0~22프렛을 벗어나면 다시 배치한다 */
          copy.n = note.n + semis;
          if (copy.s !== undefined && copy.f !== undefined) {
            var moved = copy.n - strings[copy.s];
            if (moved < 0 || moved > 22) {
              delete copy.s;
              delete copy.f;
            } else {
              copy.f = moved;
            }
          }
        }
        notes.push(copy);
      });
    });
    // s/f 힌트가 없는 노트는 자동 배치
    var missing = notes.filter(function (n) { return n.s === undefined || n.f === undefined; });
    if (missing.length) {
      var placed = autoFret(missing, tuningName);
      var idx = 0;
      notes.forEach(function (note) {
        if (note.s === undefined || note.f === undefined) {
          var p = placed[idx++];
          note.s = p.s;
          note.f = p.f;
        }
      });
    }

    var grid = bars.map(function (beats, i) {
      var cols = Math.round(beats * 4);
      var rows = [];
      for (var r = 0; r < 6; r++) rows.push(new Array(cols).fill(null));
      return {
        index: i,
        startBeat: starts[i],
        beats: beats,
        cols: cols,
        rows: rows,
        chords: (song.chords || []).filter(function (c) {
          return c.b >= starts[i] - 1e-6 && c.b < starts[i] + beats - 1e-6;
        }).map(function (c) {
          return { name: semis ? transposeChordName(c.name, semis, isFlatKey(transposeKeyName(song.key || "", semis))) : c.name, col: Math.round((c.b - starts[i]) * 4) };
        }),
      };
    });

    // 같은 마디에 리프(Lead)가 충분히 있으면 그 마디는 Lead만 표시한다.
    var leadCountByBar = {};
    notes.forEach(function (note) {
      if (note.role !== "lead") return;
      var bi = locateBar(bars, note.b);
      leadCountByBar[bi] = (leadCountByBar[bi] || 0) + 1;
    });

    notes.forEach(function (note) {
      var barIndex = locateBar(bars, note.b);
      var bar = grid[barIndex];
      if (!bar) return;
      if (note.role !== "lead" && (leadCountByBar[barIndex] || 0) >= 4) return;
      var col = Math.round((note.b - bar.startBeat) * 4);
      if (col < 0) col = 0;
      if (col >= bar.cols) col = bar.cols - 1;
      var row = 5 - note.s;
      if (row < 0 || row > 5) return;
      var existing = bar.rows[row][col];
      var value = { text: String(note.f), role: note.role, track: note.track };
      if (existing) {
        // 같은 줄·같은 칸에 두 파트가 겹치면 Lead(리프)를 우선한다
        if (existing.role === value.role) {
          if (existing.text !== value.text) existing.text = existing.text + "·" + value.text;
        } else if (existing.role === "lead") {
          return;
        } else if (value.role === "lead") {
          bar.rows[row][col] = value;
        } else {
          existing.role = "both";
        }
      } else {
        bar.rows[row][col] = value;
      }
    });

    return { tuning: tuningName, strings: strings, bars: grid, startBeatOf: starts };
  }

  /* ------------------------------------------------------- ASCII TAB 파싱 */

  var LABEL_TO_STRING = { E: 0, A: 1, D: 2, G: 3, B: 4, e: 5 };

  function looksLikeTab(line) {
    return /-{3,}/.test(line) && /[0-9]/.test(line);
  }

  function stripPrefix(line) {
    var m = /^\s*([A-Ga-g])\s*[|:]\s?/.exec(line);
    if (m) return { label: m[1], body: line.slice(m[0].length) };
    return { label: null, body: line.replace(/^\s*\|?\s?/, "") };
  }

  /**
   * 6줄 ASCII TAB 텍스트를 노트로 변환.
   * - '|' 로 마디를 나누고, 각 마디 길이를 4박(16분음표 격자)으로 환산
   * - 5h7, 7/9, 12b14 같은 표기는 두 음으로 나눠서 처리
   */
  function parseAsciiTab(text, tuningName) {
    var lines = String(text || "").split(/\r?\n/).filter(function (l) {
      return looksLikeTab(l) || /^\s*[A-Ga-g]\s*[|:]/.test(l);
    });
    var blocks = [];
    for (var i = 0; i + 5 < lines.length; i += 6) {
      blocks.push(lines.slice(i, i + 6));
    }
    if (!blocks.length && lines.length >= 6) blocks.push(lines.slice(0, 6));
    if (!blocks.length) return { notes: [], bars: [], tuning: tuningName, error: "6줄 탭 형식을 찾지 못했습니다" };

    var strings = tuningStrings(tuningName);
    var notes = [];
    var bars = [];
    var barOffset = 0;

    function splitBars(body) {
      return String(body || "")
        .replace(/^\s*\|/, "")
        .replace(/\|\s*$/, "")
        .split("|");
    }

    blocks.forEach(function (block) {
      var parsed = block.map(stripPrefix);
      var rowsByString = {};
      parsed.forEach(function (p, idx) {
        var s = p.label ? LABEL_TO_STRING[p.label] : 5 - idx;
        if (s === undefined) s = 5 - idx;
        rowsByString[s] = p.body;
      });

      // 1) 마디별 토큰(줄·프렛·글자 위치) 수집
      var barsTokens = {};
      var blockBars = 1;
      for (var s = 0; s < 6; s++) {
        if (!rowsByString[s]) continue;
        var segs = splitBars(rowsByString[s]);
        blockBars = Math.max(blockBars, segs.length);
        segs.forEach(function (seg, barIdx) {
          if (!seg) return;
          var re = /\d{1,2}/g;
          var m;
          while ((m = re.exec(seg))) {
            var bucket = barsTokens[barIdx] = barsTokens[barIdx] || [];
            bucket.push({ s: s, f: parseInt(m[0], 10), col: m.index });
            // 5h7 / 7/9 / 5b7 : 뒤 숫자는 반 박 뒤에
            var tail = seg.slice(m.index + m[0].length, m.index + m[0].length + 2);
            var tm = /^[hpb\/\\](\d{1,2})/.exec(tail);
            if (tm) {
              bucket.push({ s: s, f: parseInt(tm[1], 10), col: m.index + 1, link: true });
              re.lastIndex = m.index + m[0].length + tm[0].length;
            }
          }
        });
      }

      // 2) 마디별로 글자 간격을 보고 8분/16분 격자를 추정해 박자 배정
      Object.keys(barsTokens).forEach(function (key) {
        var barIdx = Number(key);
        var tokens = barsTokens[key];
        var cols = tokens.map(function (t) { return t.col; }).sort(function (a, b) { return a - b; });
        var minCol = cols[0] || 0;
        var uniq = [];
        cols.forEach(function (c) {
          if (!uniq.length || c !== uniq[uniq.length - 1]) uniq.push(c);
        });
        var diffs = [];
        for (var k = 1; k < uniq.length; k++) diffs.push(uniq[k] - uniq[k - 1]);
        diffs.sort(function (a, b) { return a - b; });
        var spacing = diffs.length ? diffs[Math.floor(diffs.length / 2)] : 3;
        if (!spacing || spacing < 1) spacing = 3;
        var unit = spacing <= 2 ? 0.25 : spacing >= 5 ? 1 : 0.5;
        tokens.forEach(function (t) {
          var slot = Math.round((t.col - minCol) / spacing);
          var beatInBar = slot * unit;
          if (t.link) beatInBar += Math.min(0.25, unit / 2);
          if (beatInBar >= 4) beatInBar = 3.75;
          var b = (barOffset + barIdx) * 4 + beatInBar;
          var midi = strings[t.s] + t.f;
          var clash = notes.some(function (n) {
            return n.s === t.s && Math.abs(n.b - b) < 0.01;
          });
          if (clash) b += 0.25;
          notes.push({ b: b, d: 0.5, n: midi, v: t.link ? 90 : 96, s: t.s, f: t.f });
        });
      });

      for (var k2 = 0; k2 < Math.max(blockBars, Object.keys(barsTokens).length, 1); k2++) bars.push(4);
      barOffset += Math.max(blockBars, 1);
    });

    notes.sort(function (a, b) { return a.b - b.b || a.s - b.s; });
    // 같은 줄 다음 음까지의 길이를 음 길이로
    for (var i2 = 0; i2 < notes.length; i2++) {
      var next = notes[i2 + 1];
      if (next && next.s === notes[i2].s) {
        notes[i2].d = Math.max(0.2, Math.min(1, next.b - notes[i2].b));
      }
    }
    return { notes: notes, bars: bars, tuning: tuningName };
  }

  /* --------------------------------------------------- 실시간 지판용 위치 */

  /**
   * 트랙 노트를 실시간 지판 표시용 줄/프렛으로 바꾼다.
   *  · 이조(semis): 음정을 옮기고 같은 줄에서 0~22프렛을 벗어나면 다시 배치
   *  · s/f 힌트가 없는 노트는 autoFret 로 화음 단위 배치
   * 반환: [{n, b, d, v, s(0=낮은E), f}] — 원본은 건드리지 않는다
   */
  function livePositions(track, tuningName, semis) {
    semis = Number(semis) || 0;
    var strings = tuningStrings(tuningName);
    var notes = ((track && track.notes) || []).map(function (note) {
      var copy = Object.assign({}, note);
      if (semis) {
        copy.n = note.n + semis;
        if (note.s !== undefined && note.f !== undefined) {
          var moved = copy.n - strings[note.s];
          if (moved < 0 || moved > 22) {
            delete copy.s;
            delete copy.f;
          } else {
            copy.f = moved;
          }
        }
      }
      return copy;
    });
    var missing = notes.filter(function (n) { return n.s === undefined || n.f === undefined; });
    if (missing.length) {
      var placed = autoFret(missing, tuningName);
      var idx = 0;
      notes.forEach(function (note) {
        if (note.s === undefined || note.f === undefined) {
          var p = placed[idx++];
          note.s = p.s;
          note.f = p.f;
        }
      });
    }
    return notes.filter(function (n) { return n.s !== undefined && n.f !== undefined; });
  }

  /**
   * 현재 재생 위치(beat)에서 울리는 노트들.
   *   start - win <= beat <= start + max(dur, minDur) + win
   */
  function activeNotesAt(notes, beat, opts) {
    opts = opts || {};
    var win = opts.window == null ? 0.075 : opts.window;
    var minDur = opts.minDur == null ? 0.2 : opts.minDur;
    var out = [];
    (notes || []).forEach(function (n) {
      var dur = n.d == null ? 0.25 : n.d;
      if (beat >= n.b - win && beat <= n.b + Math.max(dur, minDur) + win) out.push(n);
    });
    return out;
  }

  return {
    NOTE_NAMES: NOTE_NAMES,
    TUNINGS: TUNINGS,
    STRING_LABELS: STRING_LABELS,
    tuningStrings: tuningStrings,
    midiToName: midiToName,
    midiToPitchClass: midiToPitchClass,
    nameToMidi: nameToMidi,
    nameToPc: nameToPc,
    isFlatKey: isFlatKey,
    transposeKeyName: transposeKeyName,
    transposeChordName: transposeChordName,
    barStarts: barStarts,
    totalBeats: totalBeats,
    locateBar: locateBar,
    fmtBeat: fmtBeat,
    autoFret: autoFret,
    buildTabGrid: buildTabGrid,
    parseAsciiTab: parseAsciiTab,
    livePositions: livePositions,
    activeNotesAt: activeNotesAt,
  };
});
