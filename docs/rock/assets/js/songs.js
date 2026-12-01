/*!
 * RGMSONGS — 곡 만들기 (코드 입력 / MIDI 가져오기)
 * ---------------------------------------------------------------
 * · 코드 진행 텍스트 → 리듬·베이스·드럼 자동 반주 + (붙여넣은) 리드 TAB
 * · .mid 파싱 결과 → 4트랙(Lead / Rhythm / Bass / Drums) 곡으로 변환
 */
(function (root, factory) {
  var api = factory(root.RGMTAB || (typeof require === "function" ? require("./tab.js") : null));
  if (typeof module === "object" && module.exports) module.exports = api;
  else root.RGMSONGS = api;
})(typeof self !== "undefined" ? self : this, function (TAB) {
  "use strict";

  var CHORD_SHAPES = {
    E5: [[0, 0], [1, 2], [2, 2]],
    A5: [[1, 0], [2, 2], [3, 2]],
    D5: [[2, 0], [3, 2], [4, 3]],
    G5: [[0, 3], [1, 5], [2, 5]],
    C5: [[1, 3], [2, 5], [3, 5]],
    B5: [[1, 2], [2, 4], [3, 4]],
    F5: [[0, 1], [1, 3], [2, 3]],
    Bb5: [[1, 1], [2, 3], [3, 3]],
    Em: [[0, 0], [1, 2], [2, 2], [3, 0], [4, 0], [5, 0]],
    Em7: [[0, 0], [1, 2], [2, 0], [3, 0], [4, 0], [5, 0]],
    G: [[0, 3], [1, 2], [2, 0], [3, 0], [4, 0], [5, 3]],
    Gadd9: [[0, 3], [1, 2], [2, 0], [3, 2], [4, 0], [5, 3]],
    Am: [[1, 0], [2, 2], [3, 2], [4, 1], [5, 0]],
    Am7: [[1, 0], [2, 2], [3, 0], [4, 1], [5, 0]],
    A: [[1, 0], [2, 2], [3, 2], [4, 2], [5, 0]],
    C: [[1, 3], [2, 2], [3, 0], [4, 1], [5, 0]],
    Cadd9: [[1, 3], [2, 2], [3, 0], [4, 3], [5, 3]],
    D: [[2, 0], [3, 2], [4, 3], [5, 2]],
    Dadd9: [[2, 0], [3, 2], [4, 3], [5, 0]],
    E: [[0, 0], [1, 2], [2, 2], [3, 1], [4, 0], [5, 0]],
    F: [[0, 1], [1, 3], [2, 3], [3, 2], [4, 1], [5, 1]],
    Bm: [[1, 2], [2, 4], [3, 4], [4, 3], [5, 2]],
    Bb: [[1, 1], [2, 3], [3, 3], [4, 3], [5, 1]],
    B7: [[1, 2], [2, 1], [3, 2], [4, 0], [5, 2]],
  };

  function chordRoot(name) {
    var m = /^([A-G][#b]?)/.exec(String(name).trim());
    return m ? m[1] : "E";
  }

  function shapeFor(name) {
    var key = String(name).trim();
    if (CHORD_SHAPES[key]) return CHORD_SHAPES[key];
    var root = chordRoot(key);
    var minor = /m(?!aj)/.test(key.slice(root.length));
    var alt = root + (minor ? "m" : "");
    if (CHORD_SHAPES[alt]) return CHORD_SHAPES[alt];
    if (CHORD_SHAPES[root]) return CHORD_SHAPES[root];
    // 마지막 폴백: 근음 파워코드
    var low = TAB.nameToMidi(root + "2");
    var pc = ((low % 12) + 12) % 12;
    if (pc === 4) return CHORD_SHAPES.E5;
    if (pc === 9) return CHORD_SHAPES.A5;
    if (pc === 2) return CHORD_SHAPES.D5;
    if (pc === 7) return CHORD_SHAPES.G5;
    if (pc === 0) return CHORD_SHAPES.C5;
    if (pc === 11) return CHORD_SHAPES.B5;
    if (pc === 5) return CHORD_SHAPES.F5;
    if (pc === 10) return CHORD_SHAPES.Bb5;
    return CHORD_SHAPES.E5;
  }

  function tuningShift(tuning) {
    return tuning === "Eb" ? -1 : 0;
  }

  function rootMidi(name, octave, tuning) {
    var midi = TAB.nameToMidi(chordRoot(name) + octave);
    if (midi === null) midi = 40;
    if (midi > 55) midi -= 12;
    return midi + tuningShift(tuning);
  }

  function slugify(text) {
    return String(text || "song")
      .toLowerCase()
      .replace(/['’"]/g, "")
      .replace(/[^a-z0-9가-힣]+/g, "-")
      .replace(/^-+|-+$/g, "")
      .slice(0, 48) || "song";
  }

  /* ---------------------------------------------------------- 코드 텍스트 파싱 */

  function parseChordText(text) {
    var raw = String(text || "").replace(/\r/g, "").split("\n");
    var bars = [];
    var chords = [];
    var beatCursor = 0;
    raw.forEach(function (line) {
      line = line.replace(/\[[^\]]*\]/g, " ").trim();
      if (!line) return;
      var parts = line.split("|");
      parts.forEach(function (part, idx) {
        part = part.trim();
        if (!part) {
          if (idx < parts.length - 1) {
            bars.push(4);
            beatCursor += 4;
          }
          return;
        }
        var tokens = part.split(/[\s,]+/).filter(Boolean);
        if (!tokens.length) return;
        var per = 4 / tokens.length;
        tokens.forEach(function (token, i) {
          chords.push({ b: beatCursor + i * per, d: per, name: token });
        });
        bars.push(4);
        beatCursor += 4;
      });
    });
    return { bars: bars, chords: chords, length: beatCursor };
  }

  /* ------------------------------------------------------------- 곡 빌더 */

  function emptyTracks() {
    return [
      { id: "lead", name: "Lead / Riff Guitar", role: "lead", program: 30, volume: 0.9, instrument: "guitar", notes: [] },
      { id: "rhythm", name: "Rhythm Guitar", role: "rhythm", program: 29, volume: 0.76, instrument: "guitar", notes: [] },
      { id: "bass", name: "Bass", role: "bass", program: 33, volume: 0.84, instrument: "bass", notes: [] },
      { id: "drums", name: "Drums", role: "drums", program: 0, volume: 0.78, instrument: "drums", notes: [] },
    ];
  }

  function addShape(track, beat, shape, strings, velocity, duration) {
    shape.forEach(function (pair, i) {
      track.notes.push({
        b: Math.round((beat + i * 0.012) * 1000) / 1000,
        d: duration,
        n: strings[pair[0]] + pair[1],
        v: velocity,
        s: pair[0],
        f: pair[1],
      });
    });
  }

  function buildFromChords(opts) {
    var tuning = opts.tuning || "standard";
    var strings = TAB.tuningStrings(tuning);
    var parsed = parseChordText(opts.chordText || "");
    if (!parsed.bars.length) throw new Error("코드 진행을 한 마디 이상 입력해 주세요");
    var tempo = Math.max(30, Math.min(240, Number(opts.tempo) || 100));

    var tracks = emptyTracks();
    var lead = tracks[0], rhythm = tracks[1], bass = tracks[2], drums = tracks[3];

    // 리드: 붙여넣은 6줄 TAB (있으면)
    var tabParsed = null;
    if (opts.tabText && opts.tabText.trim()) {
      tabParsed = TAB.parseAsciiTab(opts.tabText, tuning);
      if (tabParsed.notes && tabParsed.notes.length) {
        lead.notes = tabParsed.notes;
      }
    }

    var bars = parsed.bars.slice();
    var total = parsed.length;

    // 리듬: 코드 모양 스트럼 (1·3박, 4/4 기준)
    parsed.chords.forEach(function (chord) {
      var shape = shapeFor(chord.name);
      addShape(rhythm, chord.b, shape, strings, 78, Math.min(1.6, chord.d));
      if (chord.d >= 4) addShape(rhythm, chord.b + 2, shape, strings, 68, 1.6);
    });

    // 베이스: 루트 + 5도
    parsed.chords.forEach(function (chord) {
      var root = rootMidi(chord.name, 2, tuning);
      bass.notes.push({ b: chord.b, d: Math.min(2, chord.d), n: root, v: 100 });
      if (chord.d >= 4) {
        bass.notes.push({ b: chord.b + 2, d: 1, n: root + 7, v: 84 });
        bass.notes.push({ b: chord.b + 3.5, d: 0.4, n: root + 7, v: 72 });
      } else {
        bass.notes.push({ b: chord.b + chord.d / 2, d: 0.4, n: root + 7, v: 76 });
      }
    });

    // 드럼: 기본 8비트 (4/4 기준)
    for (var b = 0; b < total; b += 4) {
      drums.notes.push({ b: b, d: 0.4, n: 36, v: 104 });
      drums.notes.push({ b: b + 2, d: 0.4, n: 36, v: 92 });
      drums.notes.push({ b: b + 2.5, d: 0.4, n: 36, v: 74 });
      drums.notes.push({ b: b + 1, d: 0.4, n: 38, v: 100 });
      drums.notes.push({ b: b + 3, d: 0.4, n: 38, v: 100 });
      for (var k = 0; k < 8; k++) {
        drums.notes.push({ b: b + k * 0.5, d: 0.2, n: 42, v: k % 2 ? 58 : 82 });
      }
    }

    // 붙여넣은 TAB이 곡 길이보다 길면 마디를 늘린다
    var tabBeats = TAB.totalBeats(tabParsed ? tabParsed.bars : []);
    while (total < tabBeats) {
      bars.push(4);
      total += 4;
    }

    tracks.forEach(function (t) {
      t.notes.sort(function (a, b) { return a.b - b.b || a.n - b.n; });
    });

    return {
      id: opts.id || slugify(opts.title) + "-" + Date.now().toString(36),
      title: opts.title || "새 곡",
      artist: opts.artist || "",
      album: "",
      year: null,
      key: opts.key || "",
      keyLabel: opts.key || "",
      tempo: tempo,
      tuning: tuning,
      tuningLabel: (TAB.TUNINGS[tuning] || TAB.TUNINGS.standard).label,
      meter: [4, 4],
      bars: bars,
      chords: parsed.chords,
      sections: [{ name: "전체", startBar: 0, endBar: bars.length }],
      difficulty: "",
      tags: ["내가 추가한 곡"],
      description: "직접 추가한 곡입니다. 코드 진행으로 리듬·베이스·드럼을 자동 생성했고, 6줄 TAB을 붙여넣었다면 Lead 트랙에 그대로 들어갑니다.",
      sources: [],
      format: "rgm-song-v1",
      builtin: false,
      createdAt: new Date().toISOString(),
      tracks: tracks,
      tabTracks: ["lead", "rhythm"],
    };
  }

  /* ------------------------------------------------------------ MIDI → 곡 */

  function roleFromTrack(track, index) {
    if (track.isDrum || track.channel === 9) return "drums";
    var name = (track.name || "").toLowerCase();
    if (/drum|perc|kit/.test(name)) return "drums";
    if (/bass/.test(name)) return "bass";
    if (track.program >= 32 && track.program <= 39) return "bass";
    if (/lead|solo|riff|gtr|guitar|기타/.test(name)) return index === 0 ? "lead" : "rhythm";
    if (track.program >= 24 && track.program <= 31) return "guitar";
    if (track.program >= 0 && track.program <= 7) return "keys";
    return "melody";
  }

  function songFromMidi(parsed, opts) {
    opts = opts || {};
    var meter = parsed.meter && parsed.meter[0] ? parsed.meter : [4, 4];
    var barLen = meter[0] || 4;
    var bars = [];
    var n = Math.max(1, Math.ceil((parsed.maxBeat - 1e-6) / barLen));
    for (var i = 0; i < n; i++) bars.push(barLen);

    var total = TAB.totalBeats(bars);
    var tracks = emptyTracks();
    var roleTrack = { lead: tracks[0], rhythm: tracks[1], bass: tracks[2], drums: tracks[3] };
    var usedLead = false;
    var usedRhythm = false;

    parsed.tracks.forEach(function (t, index) {
      if (!t.notes || !t.notes.length) return;
      var role = roleFromTrack(t, index);
      var target;
      if (role === "drums") target = roleTrack.drums;
      else if (role === "bass") target = roleTrack.bass;
      else if (role === "lead" && !usedLead) {
        target = roleTrack.lead;
        usedLead = true;
      } else if (!usedRhythm && !usedLead) {
        target = roleTrack.lead;
        usedLead = true;
      } else {
        target = roleTrack.rhythm;
        usedRhythm = true;
      }
      t.notes.forEach(function (note) {
        target.notes.push({
          b: Math.round(note.b * 1000) / 1000,
          d: Math.max(0.05, Math.round(note.d * 1000) / 1000),
          n: note.n,
          v: note.v || 96,
        });
      });
      if (role === "drums") target.name = t.name || "Drums";
    });

    // 화음을 코드 이름으로 표시 (근음 + 성질 추정)
    var chords = [];
    for (var bar = 0; bar < bars.length; bar++) {
      var b0 = bar * barLen;
      var counts = {};
      tracks.forEach(function (tr) {
        if (tr.id === "drums") return;
        tr.notes.forEach(function (note) {
          if (note.b >= b0 - 1e-6 && note.b < b0 + barLen) {
            var pc = ((note.n % 12) + 12) % 12;
            counts[pc] = (counts[pc] || 0) + 1;
          }
        });
      });
      var best = Object.keys(counts).sort(function (a, b) { return counts[b] - counts[a]; })[0];
      if (best !== undefined) {
        var name = TAB.NOTE_NAMES[Number(best)] || "";
        chords.push({ b: b0, d: barLen, name: name });
      }
    }

    tracks.forEach(function (t) {
      t.notes.sort(function (a, b) { return a.b - b.b || a.n - b.n; });
    });

    var sections = [{ name: "전체", startBar: 0, endBar: bars.length }];
    if (parsed.markers && parsed.markers.length) {
      var ms = parsed.markers
        .map(function (m) {
          return { name: m.text || "구간", startBar: Math.floor(m.tick / parsed.ppq / barLen) };
        })
        .filter(function (m) { return m.startBar < bars.length; })
        .sort(function (a, b) { return a.startBar - b.startBar; });
      if (ms.length) {
        sections = ms.map(function (m, i) {
          return { name: m.name, startBar: m.startBar, endBar: ms[i + 1] ? ms[i + 1].startBar : bars.length };
        });
      }
    }

    return {
      id: opts.id || slugify(opts.title || "midi") + "-" + Date.now().toString(36),
      title: opts.title || "가져온 MIDI",
      artist: opts.artist || "",
      album: "",
      year: null,
      key: opts.key || "",
      keyLabel: opts.key || "",
      tempo: parsed.tempo || 120,
      tuning: opts.tuning || "standard",
      tuningLabel: (TAB.TUNINGS[opts.tuning || "standard"] || TAB.TUNINGS.standard).label,
      meter: meter,
      bars: bars,
      chords: chords,
      sections: sections,
      difficulty: "",
      tags: ["MIDI 가져오기"],
      description: "업로드한 .mid 파일을 그대로 옮긴 곡입니다. 트랙 이름/악기 번호를 보고 Lead·Rhythm·Bass·Drums로 나눴습니다.",
      sources: [],
      format: "rgm-song-v1",
      builtin: false,
      createdAt: new Date().toISOString(),
      tracks: tracks,
      tabTracks: ["lead", "rhythm"],
      midiMeta: { format: parsed.format, ppq: parsed.ppq, tracks: parsed.tracks.length, maxBeat: parsed.maxBeat },
      lengthBeats: total,
    };
  }

  return {
    CHORD_SHAPES: CHORD_SHAPES,
    shapeFor: shapeFor,
    chordRoot: chordRoot,
    parseChordText: parseChordText,
    buildFromChords: buildFromChords,
    songFromMidi: songFromMidi,
    slugify: slugify,
    roleFromTrack: roleFromTrack,
  };
});
