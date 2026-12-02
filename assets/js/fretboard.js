/*!
 * 지판(Fretboard) 렌더러
 *  - renderChordDiagram : 코드 보이싱(세로형 다이어그램) + 손가락 번호
 *  - renderNeck        : 가로형 넥 (릭/스케일 표시, 순서 번호)
 */
(function () {
  'use strict';

  var SVG_NS = 'http://www.w3.org/2000/svg';

  function esc(s) {
    return String(s == null ? '' : s).replace(/[&<>"]/g, function (c) {
      return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c];
    });
  }

  /** 세로형 코드 다이어그램 */
  function renderChordDiagram(host, opts) {
    var v = opts.voicing;
    var chord = opts.chord || (v && v.chord) || '';
    if (!v) {
      host.innerHTML = '<div class="fb-empty">이 코드의 보이싱 데이터가 없습니다.</div>';
      return;
    }
    var frets = v.frets.slice();
    var positive = frets.filter(function (f) { return f > 0; });
    var minFret = positive.length ? Math.min.apply(null, positive) : 1;
    var maxFret = positive.length ? Math.max.apply(null, positive) : 1;
    var showNut = maxFret <= 4;
    var windowStart = showNut ? 1 : Math.max(1, minFret);
    var windowSize = 5;
    if (maxFret - windowStart >= windowSize) windowSize = maxFret - windowStart + 1;

    var W = 220, H = 250;
    var left = 30, right = W - 22, top = 46;
    var stringGap = (right - left) / 5;
    var fretGap = (H - top - 26) / windowSize;

    var svg = [];
    svg.push('<svg viewBox="0 0 ' + W + ' ' + H + '" class="fb-svg" role="img" aria-label="' + esc(chord) + ' 보이싱">');
    // 넥 배경
    svg.push('<rect x="' + (left - 4) + '" y="' + top + '" width="' + (right - left + 8) + '" height="' + (fretGap * windowSize) + '" rx="4" fill="#20242e"/>');
    // 프렛 선
    for (var i = 0; i <= windowSize; i++) {
      var y = top + i * fretGap;
      var sw = (i === 0 && showNut) ? 5 : 1;
      svg.push('<line x1="' + left + '" y1="' + y + '" x2="' + right + '" y2="' + y + '" stroke="' + (i === 0 && showNut ? '#cbd5e1' : '#3b4252') + '" stroke-width="' + sw + '"/>');
    }
    // 줄 선
    for (var s = 0; s < 6; s++) {
      var x = left + s * stringGap;
      svg.push('<line x1="' + x + '" y1="' + top + '" x2="' + x + '" y2="' + (top + fretGap * windowSize) + '" stroke="#4a5468" stroke-width="' + (1 + s * 0.25) + '"/>');
    }
    // 프렛 번호
    for (var f = 0; f < windowSize; f++) {
      var num = windowStart + f;
      var cy = top + f * fretGap + fretGap / 2;
      svg.push('<text x="' + (left - 10) + '" y="' + (cy + 4) + '" text-anchor="end" class="fb-fretnum">' + num + '</text>');
    }
    if (!showNut) {
      svg.push('<text x="' + (right + 2) + '" y="' + (top + 10) + '" class="fb-fretnum">' + windowStart + 'fr</text>');
    }

    // 사용하지 않는 줄 (뮤트)
    [1, 2, 3, 4, 5, 6].forEach(function (stringNo) {
      if (v.strings.indexOf(stringNo) === -1) {
        var mx = left + (6 - stringNo) * stringGap;
        svg.push('<text x="' + mx + '" y="' + (top - 14) + '" text-anchor="middle" class="fb-open">×</text>');
      }
    });

    // 운지 점
    var usedFrets = {};
    v.strings.forEach(function (stringNo, idx) {
      var fret = frets[idx];
      if (idx >= v.strings.length) return;
      var x = left + (6 - stringNo) * stringGap;
      var finger = (v.fingers && v.fingers[idx]) || 0;
      if (fret <= 0) {
        svg.push('<text x="' + x + '" y="' + (top - 14) + '" text-anchor="middle" class="fb-open">' + (fret === 0 ? '○' : '×') + '</text>');
        return;
      }
      var row = fret - windowStart;
      if (row < 0) row = 0;
      var y = top + row * fretGap + fretGap / 2;
      var label = opts.showNoteName ? (v.notes && v.notes[idx]) : String(finger || '');
      svg.push('<circle cx="' + x + '" cy="' + y + '" r="' + Math.min(13, stringGap * 0.42) + '" class="fb-dot fb-dot-' + (idx === 0 ? 'root' : 'tone') + '"/>');
      svg.push('<text x="' + x + '" y="' + (y + 4.5) + '" text-anchor="middle" class="fb-dot-label">' + esc(label) + '</text>');
      usedFrets[fret] = (usedFrets[fret] || 0) + 1;
    });

    // 바레(같은 프렛 2줄 이상)
    Object.keys(usedFrets).forEach(function (fretKey) {
      if (usedFrets[fretKey] >= 2) {
        var fret = parseInt(fretKey, 10);
        var row = fret - windowStart;
        var y = top + row * fretGap + fretGap / 2;
        svg.push('<text x="' + (right + 6) + '" y="' + (y + 4) + '" class="fb-barre">barre</text>');
      }
    });

    // 줄 이름
    ['e', 'B', 'G', 'D', 'A', 'E'].forEach(function (name, i) {
      svg.push('<text x="' + (left + i * stringGap) + '" y="' + (H - 6) + '" text-anchor="middle" class="fb-stringname">' + name + '</text>');
    });
    svg.push('</svg>');
    host.innerHTML = svg.join('');

    if (opts.showLegend !== false) {
      var legend = document.createElement('div');
      legend.className = 'fb-legend';
      legend.innerHTML = '<span><b>1</b> 검지</span><span><b>2</b> 중지</span><span><b>3</b> 약지</span><span><b>4</b> 소지</span>'
        + '<span class="fb-legend-note">○ 개방현 · × 뮤트</span>';
      host.appendChild(legend);
    }
  }

  /** 가로형 넥 (릭/스케일) */
  function renderNeck(host, opts) {
    var from = opts.from == null ? 0 : opts.from;
    var to = opts.to == null ? 12 : opts.to;
    var dots = opts.dots || [];
    var W = 760, H = 190;
    var left = 52, right = W - 20, top = 34, bottom = H - 40;
    var span = Math.max(1, to - from);
    var fretGap = (right - left) / span;
    var stringGap = (bottom - top) / 5;

    var svg = [];
    svg.push('<svg viewBox="0 0 ' + W + ' ' + H + '" class="neck-svg" role="img">');
    svg.push('<rect x="' + left + '" y="' + (top - 8) + '" width="' + (right - left) + '" height="' + (bottom - top + 16) + '" rx="6" fill="#12151c"/>');
    // 프렛
    for (var f = 0; f <= span; f++) {
      var x = left + f * fretGap;
      svg.push('<line x1="' + x + '" y1="' + (top - 8) + '" x2="' + x + '" y2="' + (bottom + 8) + '" stroke="#2c3342" stroke-width="1"/>');
      var fretNo = from + f;
      if (fretNo === 0) continue;
      var isMarker = [3, 5, 7, 9, 12, 15, 17, 19, 21, 24].indexOf(fretNo) !== -1;
      svg.push('<text x="' + x + '" y="' + (bottom + 26) + '" text-anchor="middle" class="neck-fretnum' + (isMarker ? ' is-marker' : '') + '">' + fretNo + '</text>');
      if ([3, 5, 7, 9, 12, 15, 17].indexOf(fretNo) !== -1) {
        svg.push('<circle cx="' + x + '" cy="' + (top + (bottom - top) / 2) + '" r="2.4" fill="#2c3342"/>');
      }
    }
    // 줄 (1번줄 하이 e 가 위, 6번줄 로우 E 가 아래)
    var stringNames = { 1: 'e', 2: 'B', 3: 'G', 4: 'D', 5: 'A', 6: 'E' };
    [1, 2, 3, 4, 5, 6].forEach(function (stringNo) {
      var y = top + (stringNo - 1) * stringGap;
      var width = stringNo >= 5 ? 2.2 : (stringNo === 4 ? 1.7 : 1.2);
      svg.push('<line x1="' + left + '" y1="' + y + '" x2="' + right + '" y2="' + y + '" stroke="#3d4657" stroke-width="' + width + '"/>');
      svg.push('<text x="' + (left - 18) + '" y="' + (y + 4) + '" text-anchor="middle" class="neck-stringname">' + stringNames[stringNo] + '</text>');
    });
    // 포지션 영역 강조
    if (opts.positionRange && opts.positionRange.length === 2) {
      var p0 = Math.max(from, opts.positionRange[0]) - from;
      var p1 = Math.min(to, opts.positionRange[1]) - from;
      if (p1 >= p0) {
        svg.push('<rect x="' + (left + p0 * fretGap) + '" y="' + (top - 8) + '" width="' + ((p1 - p0 + 1) * fretGap) + '" height="' + (bottom - top + 16) + '" fill="rgba(245,180,68,0.07)" rx="6"/>');
      }
    }
    // 점
    dots.forEach(function (d) {
      var x = left + (d.fret - from) * fretGap + fretGap / 2;
      var y = top + (d.string - 1) * stringGap;
      var r = d.r || Math.min(13, stringGap * 0.36, fretGap * 0.42);
      var cls = d.cls || 'tone';
      svg.push('<g class="neck-dot-g" data-key="' + esc(d.key == null ? '' : d.key) + '">');
      svg.push('<circle cx="' + x + '" cy="' + y + '" r="' + r + '" class="neck-dot neck-dot-' + cls + '"/>');
      svg.push('<text x="' + x + '" y="' + (y + 4) + '" text-anchor="middle" class="neck-dot-label">' + esc(d.label || '') + '</text>');
      if (d.sub) {
        svg.push('<text x="' + x + '" y="' + (y + r + 11) + '" text-anchor="middle" class="neck-dot-sub">' + esc(d.sub) + '</text>');
      }
      svg.push('</g>');
    });
    svg.push('</svg>');
    host.innerHTML = svg.join('');
  }

  /**
   * 전체 지판 (0~15프렛, 6줄) — 스케일/CAGED 포지션 오버레이
   * opts: { from, to, notes:[{s(1=하이e), fret, label, cls, midi, sub}], width, height }
   * 렌더된 점은 data-s / data-fret / data-midi 를 가져 클릭 미리듣기에 쓸 수 있다.
   */
  function renderFullNeck(host, opts) {
    opts = opts || {};
    var from = opts.from == null ? 0 : opts.from;
    var to = opts.to == null ? 15 : opts.to;
    if (to <= from) to = from + 1;
    var notes = opts.notes || [];
    var W = opts.width || 1020;
    var H = opts.height || 210;
    var left = 58, right = W - 18, top = 34, bottom = H - 42;
    var span = to - from;
    var fretGap = (right - left) / span;
    var stringGap = (bottom - top) / 5;
    var labelMode = opts.labelMode || 'name';
    var svg = [];
    svg.push('<svg viewBox="0 0 ' + W + ' ' + H + '" class="full-neck-svg" role="img" aria-label="' + from + '–' + to + '프렛 스케일 지판">');
    svg.push('<rect x="' + (left - 6) + '" y="' + (top - 12) + '" width="' + (right - left + 12) + '" height="' + (bottom - top + 24) + '" rx="7" fill="#121620"/>');

    /* 프렛 선 */
    for (var k = 0; k <= span; k++) {
      var x = left + k * fretGap;
      var fretNo = from + k;
      var isNut = fretNo === 0;
      svg.push('<line x1="' + x + '" y1="' + (top - 12) + '" x2="' + x + '" y2="' + (bottom + 12) + '" stroke="' + (isNut ? '#cbd5e1' : '#2b3444') + '" stroke-width="' + (isNut ? 5 : 1) + '"/>');
      if (!isNut) {
        svg.push('<text x="' + x + '" y="' + (bottom + 27) + '" text-anchor="middle" class="full-neck-fretnum">' + fretNo + '</text>');
      }
      var marker = [3, 5, 7, 9, 12, 15].indexOf(fretNo) !== -1;
      if (marker) {
        var mx = x - fretGap / 2;
        svg.push('<circle cx="' + mx + '" cy="' + (top + (bottom - top) / 2) + '" r="3" fill="#2f3a4c"/>');
      }
    }

    /* 줄 */
    var names = { 1: 'e', 2: 'B', 3: 'G', 4: 'D', 5: 'A', 6: 'E' };
    for (var s = 1; s <= 6; s++) {
      var y = top + (s - 1) * stringGap;
      var sw = s >= 5 ? 2.1 : (s === 4 ? 1.6 : 1.1);
      svg.push('<line x1="' + left + '" y1="' + y + '" x2="' + right + '" y2="' + y + '" stroke="#3d4657" stroke-width="' + sw + '"/>');
      svg.push('<text x="' + (left - 22) + '" y="' + (y + 4) + '" text-anchor="middle" class="full-neck-stringname">' + names[s] + '</text>');
    }

    /* 음 점 */
    notes.forEach(function (n) {
      var fret = Number(n.fret);
      if (isNaN(fret) || fret < from || fret > to) return;
      var cx = fret === 0 ? left - 13 : left + (fret - from - 0.5) * fretGap;
      var cy = top + (Number(n.s) - 1) * stringGap;
      var r = Math.max(6, Math.min(13, Math.min(fretGap, stringGap) * 0.42));
      var label = labelMode === 'degree' ? (n.degree || n.label || '') : (n.label || '');
      var cls = n.cls || 'tone';
      svg.push('<g class="full-neck-dot-g ' + cls + '" data-s="' + n.s + '" data-fret="' + fret + '" data-midi="' + (n.midi == null ? '' : n.midi) + '" role="button" tabindex="0" aria-label="' + esc((n.label || '') + ' ' + n.s + '줄 ' + fret + '프렛') + '">');
      svg.push('<circle cx="' + cx + '" cy="' + cy + '" r="' + r + '" class="full-neck-dot ' + cls + '"/>');
      svg.push('<text x="' + cx + '" y="' + (cy + 3.6) + '" text-anchor="middle" class="full-neck-dot-label">' + esc(label) + '</text>');
      svg.push('</g>');
    });
    svg.push('</svg>');
    host.innerHTML = svg.join('');
  }

  /** 릭 음표를 넥 위 점으로 변환
   *  같은 줄·같은 프렛을 여러 번 밟으면 점을 겹쳐 그리지 않고
   *  순서 번호를 "3·7" 처럼 하나의 배지로 합쳐 표시한다. */
  function dotsFromNotes(notes, opts) {
    opts = opts || {};
    var groups = {};
    var order = [];
    notes.forEach(function (n) {
      var key = n.string + ':' + n.fret;
      if (!groups[key]) {
        groups[key] = {
          string: n.string, fret: n.fret, indices: [], note: n.note_name || String(n.note).replace(/-?\d+$/, ''),
          role: n.role, first: n.index
        };
        order.push(key);
      }
      groups[key].indices.push(n.index);
      var rank = { root: 5, guide: 4, altered: 3, tension: 2, passing: 1, chromatic: 1, tone: 0 };
      if ((rank[n.role] || 0) > (rank[groups[key].role] || 0)) groups[key].role = n.role;
    });
    return order.map(function (key) {
      var g = groups[key];
      var cls = 'tone';
      if (g.role === 'root') cls = 'root';
      else if (g.role === 'guide') cls = 'guide';
      else if (g.role === 'tension') cls = 'tension';
      else if (g.role === 'altered') cls = 'altered';
      else if (g.role === 'chromatic') cls = 'chromatic';
      else if (g.role === 'passing') cls = 'passing';
      var orders = g.indices.join('·');
      return {
        string: g.string,
        fret: g.fret,
        label: opts.showNote === false ? orders : g.note,
        sub: opts.showOrder === false ? '' : orders,
        cls: cls,
        key: g.first,
        keys: g.indices
      };
    });
  }

  window.JGA = window.JGA || {};
  window.JGA.renderChordDiagram = renderChordDiagram;
  window.JGA.renderNeck = renderNeck;
  window.JGA.renderFullNeck = renderFullNeck;
  window.JGA.dotsFromNotes = dotsFromNotes;
})();
