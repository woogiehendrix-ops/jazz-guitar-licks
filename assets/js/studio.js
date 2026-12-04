/*!
 * RGM STUDIO — 프로 트랜스포트 · 멀티트랙 믹서 · 타임라인/피아노롤 (v20)
 * ============================================================================
 *  일반 MIDI 플레이어/DAW 처럼 조작할 수 있는 공용 UI.
 *  두 앱(재즈 · 락)이 같은 코드를 쓴다.
 *
 *   Studio.transport(host, player, opts)  → 재생/정지/처음으로/템포 칩/이조/루프/메트로놈
 *   Studio.mixer(host, player, opts)      → 트랙별 악기·M·S·볼륨·발음 LED·TAB 선택
 *   Studio.timeline(host, player, opts)   → 마디 흐름·노트 밀도·재생선·A-B 구간
 * ============================================================================
 */
(function (root, factory) {
  var api = factory(root);
  if (typeof module === "object" && module.exports) module.exports = api;
  else {
    root.RGM = root.RGM || {};
    root.RGM.Studio = api;
  }
})(typeof self !== "undefined" ? self : this, function (root) {
  "use strict";

  function $(sel, host) { return (host || document).querySelector(sel); }
  function esc(s) {
    return String(s == null ? "" : s).replace(/[&<>"']/g, function (c) {
      return { "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c];
    });
  }
  function fmtTime(sec) {
    sec = Math.max(0, Math.floor(Number(sec) || 0));
    var m = Math.floor(sec / 60);
    var s = sec % 60;
    return m + ":" + (s < 10 ? "0" : "") + s;
  }
  function midi() { return root.RGMMIDI; }

  var ICON = {
    start: '<svg viewBox="0 0 24 24" width="18" height="18" aria-hidden="true"><path d="M6 5h2.4v14H6zM19 5v14l-9-7z" fill="currentColor"/></svg>',
    play: '<svg viewBox="0 0 24 24" width="20" height="20" aria-hidden="true"><path d="M7 4.5v15l13-7.5z" fill="currentColor"/></svg>',
    pause: '<svg viewBox="0 0 24 24" width="20" height="20" aria-hidden="true"><path d="M6.5 4.5h4v15h-4zM13.5 4.5h4v15h-4z" fill="currentColor"/></svg>',
    stop: '<svg viewBox="0 0 24 24" width="16" height="16" aria-hidden="true"><path d="M5.5 5.5h13v13h-13z" fill="currentColor"/></svg>'
  };

  /* =============================================================== TRANSPORT */

  function transport(host, player, opts) {
    opts = opts || {};
    var state = {
      speed: opts.speed == null ? 1 : opts.speed,
      transpose: opts.transpose || 0,
      metronome: false,
      countIn: false,
      loopOn: false,
      loopStart: 1,
      loopEnd: 0,
      soundfont: null
    };

    host.innerHTML =
      '<div class="tp">' +
        '<div class="tp-row tp-main">' +
          '<div class="tp-btns">' +
            '<button class="tp-btn" id="btn-start" type="button" title="처음으로 (Home)" aria-label="처음으로">' + ICON.start + '</button>' +
            '<button class="tp-btn tp-play" id="btn-play" type="button" title="재생/일시정지 (Space)" aria-label="재생">' +
              '<span id="ico-play">' + ICON.play + '</span><span id="ico-pause" hidden>' + ICON.pause + '</span></button>' +
            '<button class="tp-btn" id="btn-stop" type="button" title="정지" aria-label="정지">' + ICON.stop + '</button>' +
          '</div>' +
          '<div class="tp-clock">' +
            '<b id="pos-text">1마디 1박</b>' +
            '<span id="time-text">0:00 / 0:00</span>' +
          '</div>' +
          '<div class="tp-quick">' +
            '<button class="tp-chip" id="btn-metro" type="button" title="메트로놈">🥁</button>' +
            '<button class="tp-chip" id="count-in-btn" type="button" title="재생 전 1마디 카운트인">카운트인</button>' +
            '<button class="tp-chip" id="btn-loop-toggle" type="button" title="A-B 구간 반복">🔁 A-B</button>' +
            '<span class="sf-pill" id="sf-status" title="리얼 음원 상태">🎹 …</span>' +
          (opts.melody ? '<label class="tp-melody" title="리드 멜로디 켜기/끄기"><span class="tp-label">멜로디</span>' +
            '<select id="melody-toggle" aria-label="멜로디 켜기/끄기">' +
            '<option value="on"' + (opts.melody.value !== false ? " selected" : "") + '>켜기</option>' +
            '<option value="off"' + (opts.melody.value === false ? " selected" : "") + '>끄기</option>' +
            '</select></label>' : '') +
          '</div>' +
        '</div>' +
        '<div class="tp-seek">' +
          '<input type="range" id="scrub" min="0" max="1000" value="0" step="1" aria-label="재생 위치">' +
        '</div>' +
        '<div class="tp-row tp-tempo">' +
          '<span class="tp-label">템포</span>' +
          '<div class="tp-chips" id="speed-chips">' +
            [50, 75, 90, 100, 125].map(function (p) {
              return '<button type="button" class="tp-chip" data-speed="' + p + '">' + (p === 100 ? "1.0x" : (p / 100).toFixed(2).replace(/0$/, "") + "x") + "</button>";
            }).join("") +
          '</div>' +
          '<input type="range" id="tempo" min="30" max="150" step="1" value="' + Math.round(state.speed * 100) + '">' +
          '<span class="tp-val" id="tempo-pct">' + Math.round(state.speed * 100) + '%</span>' +
          '<span class="tp-val dim" id="tempo-bpm"></span>' +
        '</div>' +
        '<div class="tp-row tp-tempo">' +
          '<span class="tp-label">키</span>' +
          '<button class="tp-btn sm" id="tp-down" type="button" aria-label="반음 내리기">−</button>' +
          '<b class="tp-val" id="tp-key">0</b>' +
          '<button class="tp-btn sm" id="tp-up" type="button" aria-label="반음 올리기">+</button>' +
          '<button class="tp-btn sm" id="tp-reset" type="button" title="원키로 되돌리기">원키</button>' +
          '<span class="tp-off" id="tp-off">원키 (0)</span>' +
          '<span class="tp-label">볼륨</span>' +
          '<input type="range" id="master" min="0" max="100" step="1" value="85" aria-label="전체 볼륨">' +
          '<span class="tp-label">A-B</span>' +
          '<input type="number" id="loop-start" min="1" value="1" class="tp-num" aria-label="루프 시작 마디">' +
          '<span class="dim">~</span>' +
          '<input type="number" id="loop-end" min="1" value="1" class="tp-num" aria-label="루프 끝 마디">' +
          '<label class="tp-check"><input type="checkbox" id="loop-on"> 루프</label>' +
        '</div>' +
        '<div class="tp-row tp-meta">' +
          '<span id="sf-detail" class="dim"></span>' +
          '<span id="tp-hint" class="dim"></span>' +
        '</div>' +
      '</div>';

    var el = {
      play: $("#btn-play", host),
      stop: $("#btn-stop", host),
      start: $("#btn-start", host),
      icoPlay: $("#ico-play", host),
      icoPause: $("#ico-pause", host),
      metro: $("#btn-metro", host),
      countIn: $("#count-in-btn", host),
      loopToggle: $("#btn-loop-toggle", host),
      loopOn: $("#loop-on", host),
      loopStart: $("#loop-start", host),
      loopEnd: $("#loop-end", host),
      scrub: $("#scrub", host),
      tempo: $("#tempo", host),
      tempoPct: $("#tempo-pct", host),
      tempoBpm: $("#tempo-bpm", host),
      master: $("#master", host),
      tpKey: $("#tp-key", host),
      sf: $("#sf-status", host),
      sfDetail: $("#sf-detail", host),
      hint: $("#tp-hint", host),
      chips: Array.prototype.slice.call(host.querySelectorAll("[data-speed]"))
    };

    function totalBars() {
      return (player.song && player.song.bars ? player.song.bars.length : 0);
    }

    function syncLoopInputs() {
      var total = totalBars() || 1;
      el.loopStart.max = total;
      el.loopEnd.max = total;
      if (Number(el.loopEnd.value) > total || !Number(el.loopEnd.value)) el.loopEnd.value = total;
      if (Number(el.loopStart.value) > total) el.loopStart.value = 1;
    }

    function barToBeat(bar) {
      var bars = (player.song && player.song.bars) || [4];
      var b = Math.max(0, Math.min(bars.length - 1, bar - 1));
      var acc = 0;
      for (var i = 0; i < b; i++) acc += bars[i];
      return acc;
    }

    function refreshTranspose() { setTransposeUi(player.transpose || 0); }

    function applyLoop() {
      var total = totalBars() || 1;
      var s = Math.max(1, Math.min(total, Number(el.loopStart.value) || 1));
      var e = Math.max(s, Math.min(total, Number(el.loopEnd.value) || total));
      player.setLoop(!!el.loopOn.checked, barToBeat(s), barToBeat(e) + (((player.song || {}).bars || [4])[e - 1] || 4));
      if (opts.onLoop) opts.onLoop({ start: s, end: e, on: !!el.loopOn.checked });
    }

    function setPlayingUi(playing) {
      if (playing) {
        el.icoPlay.setAttribute("hidden", "");
        el.icoPause.removeAttribute("hidden");
        el.play.classList.add("active");
      } else {
        el.icoPause.setAttribute("hidden", "");
        el.icoPlay.removeAttribute("hidden");
        el.play.classList.remove("active");
      }
    }

    function setSpeedPct(pct) {
      state.speed = pct / 100;
      el.tempo.value = String(pct);
      el.tempoPct.textContent = pct + "%";
      var base = (player.song && player.song.tempo) || 120;
      el.tempoBpm.textContent = Math.round(base * state.speed) + " BPM";
      el.chips.forEach(function (c) {
        c.classList.toggle("on", Math.abs(Number(c.dataset.speed) - pct) < 0.6);
      });
    }

    function setTransposeUi(v) {
      state.transpose = v;
      el.tpKey.textContent = (v > 0 ? "+" : "") + v;
      el.tpKey.classList.toggle("on", v !== 0);
      var hint = host.querySelector("#tp-off");
      if (hint) {
        hint.textContent = opts.transposeLabel ? opts.transposeLabel(v) : (v ? (v > 0 ? "+" : "") + v + " 반음" : "원키 (0)");
      }
    }

    /* ---- 이벤트 ---- */
    el.play.addEventListener("click", function () {
      if (player.playing) player.pause();
      else player.play();
    });
    el.stop.addEventListener("click", function () {
      player.stop();
      syncNow();
    });
    el.start.addEventListener("click", function () {
      var loopStart = player.loop.enabled ? player.loop.start : 0;
      player.seek(loopStart);
      syncNow();
    });
    el.metro.addEventListener("click", function () {
      state.metronome = !state.metronome;
      player.metronome = state.metronome;
      el.metro.classList.toggle("on", state.metronome);
    });
    el.countIn.addEventListener("click", function () {
      state.countIn = !state.countIn;
      player.countIn = state.countIn;
      el.countIn.classList.toggle("on", state.countIn);
    });
    el.loopToggle.addEventListener("click", function () {
      el.loopOn.checked = !el.loopOn.checked;
      applyLoop();
      el.loopToggle.classList.toggle("on", el.loopOn.checked);
    });
    el.loopOn.addEventListener("change", function () {
      applyLoop();
      el.loopToggle.classList.toggle("on", el.loopOn.checked);
    });
    el.loopStart.addEventListener("change", applyLoop);
    el.loopEnd.addEventListener("change", applyLoop);

    el.scrub.addEventListener("input", function () {
      var total = player.length() || 1;
      player.seek((Number(this.value) / 1000) * total);
    });

    el.tempo.addEventListener("input", function () {
      var pct = Number(this.value) || 100;
      setSpeedPct(pct);
      player.setSpeedLive(pct / 100);
      if (opts.onSpeed) opts.onSpeed(pct);
    });
    el.chips.forEach(function (chip) {
      chip.addEventListener("click", function () {
        var pct = Number(chip.dataset.speed);
        setSpeedPct(pct);
        player.setSpeedLive(pct / 100);
        if (opts.onSpeed) opts.onSpeed(pct);
      });
    });

    $("#tp-down", host).addEventListener("click", function () {
      if (state.transpose <= -6) return;
      player.setTranspose(state.transpose - 1);
      setTransposeUi(player.transpose);
      if (opts.onTranspose) opts.onTranspose(player.transpose);
    });
    $("#tp-reset", host).addEventListener("click", function () {
      player.setTranspose(0);
      setTransposeUi(0);
      if (opts.onTranspose) opts.onTranspose(0);
    });
    $("#tp-up", host).addEventListener("click", function () {
      if (state.transpose >= 6) return;
      player.setTranspose(state.transpose + 1);
      setTransposeUi(player.transpose);
      if (opts.onTranspose) opts.onTranspose(player.transpose);
    });

    var melSel = $("#melody-toggle", host);
    if (melSel && opts.melody) {
      melSel.addEventListener("change", function () {
        var on = melSel.value === "on";
        if (opts.melody.onChange) opts.melody.onChange(on);
      });
    }

    el.master.addEventListener("input", function () {
      var v = Number(this.value) / 100;
      player.setMasterVolume(v);
      if (opts.onMaster) opts.onMaster(v);
    });

    player.on("state", function (s) {
      setPlayingUi(s === "playing");
      if (s === "ended" || s === "stopped") syncNow();
    });

    if (opts.speedTrainer) {
      var stBox = document.createElement("div");
      stBox.className = "tp-row tp-train";
      stBox.innerHTML =
        '<label class="tp-check"><input type="checkbox" id="speed-trainer"> 스피드 트레이너</label>' +
        '<span class="tp-label">목표</span><input type="number" id="st-target" min="30" max="150" step="5" value="100" class="tp-num">' +
        '<span class="tp-val" id="st-read">꺼짐</span>';
      host.querySelector(".tp").appendChild(stBox);
      opts.speedTrainer($("#speed-trainer", host), $("#st-target", host), $("#st-read", host));
    }

    var raf = null;
    function syncNow() {
      var beat = player.currentBeat();
      var info = player.positionInfo(beat);
      el.posText = $("#pos-text", host);
      el.timeText = $("#time-text", host);
      if (el.posText) el.posText.textContent = info.bar + "마디 " + info.beat + "박 / " + (info.totalBars || 0) + "마디";
      if (el.timeText) {
        el.timeText.textContent = fmtTime(player.timeAt(beat)) + " / " + fmtTime(player.totalSeconds());
      }
      var total = player.length() || 1;
      if (document.activeElement !== el.scrub) el.scrub.value = String(Math.round((beat / total) * 1000));
      var bpmNow = player.bpmAt(beat);
      if (player.song && el.tempoBpm && Math.abs(bpmNow - (player.song.tempo || 0)) > 1) {
        el.tempoBpm.textContent = Math.round(bpmNow * state.speed) + " BPM";
      }
    }

    function frame() {
      if (player.playing) syncNow();
      raf = requestAnimationFrame(frame);
    }
    raf = requestAnimationFrame(frame);

    function setSoundfont(s) {
      state.soundfont = s;
      if (!el.sf) return;
      if (s && s.state === "idle") {
        el.sf.textContent = "🎹 리얼 음원 (재생 시 준비)";
        el.sf.className = "sf-pill";
        if (el.sfDetail) el.sfDetail.textContent = "재생을 누르면 곡에 필요한 GM 악기 샘플을 받아옵니다";
        return;
      }
      if (!s || s.state === "loading") {
        el.sf.textContent = "🎹 음원 준비…";
        el.sf.className = "sf-pill loading";
      } else if (s.state === "ready") {
        el.sf.textContent = "🎹 리얼 음원";
        el.sf.className = "sf-pill on";
      } else {
        el.sf.textContent = "🎛️ 내장 신스";
        el.sf.className = "sf-pill";
      }
      if (el.sfDetail) {
        el.sfDetail.textContent = s && s.state === "ready"
          ? "GM 악기 " + s.loaded + "종 로드 · 드럼은 신스 키트"
          : (s && s.state === "loading" ? "공개 사운드폰트에서 악기를 받아오는 중…" : "오프라인이거나 음원을 못 받았습니다 — 내장 신스로 재생 중");
      }
    }

    setSpeedPct(Math.round(state.speed * 100));
    setTransposeUi(state.transpose);
    syncLoopInputs();
    setPlayingUi(false);
    syncNow();

    return {
      refresh: function () {
        syncLoopInputs();
        setSpeedPct(Math.round((player.speed || 1) * 100));
        setTransposeUi(player.transpose || 0);
        syncNow();
      },
      setSoundfont: setSoundfont,
      setHint: function (text) { if (el.hint) el.hint.textContent = text || ""; },
      setTempoPct: function (pct) { setSpeedPct(pct); },
      refreshTranspose: refreshTranspose,
      el: el
    };
  }

  /* ================================================================== MIXER */

  var ROLE_COLORS = {
    lead: "#ffb703", rhythm: "#8ecae6", melody: "#ffd166", bass: "#90be6d",
    drums: "#f4978e", guitar: "#ffb703", keys: "#b5a6ff", other: "#9aa4b2"
  };

  function mixer(host, player, opts) {
    opts = opts || {};
    var md = midi();
    function bytesPerTrack(track) {
      return (track.notes || []).length;
    }

    function gmOptions(selected) {
      if (!md) return "";
      var out = [];
      var groups = [
        [0, "피아노"], [24, "기타"], [32, "베이스"], [40, "스트링"], [56, "브라스"],
        [64, "색소폰/목관"], [16, "오르간"], [48, "앙상블"], [80, "신스"], [104, "기타2"]
      ];
      out.push('<optgroup label="자주 쓰는">');
      [30, 29, 27, 25, 24, 33, 34, 32, 0, 4, 16, 48, 61, 65, 73].forEach(function (p) {
        out.push('<option value="' + p + '"' + (p === selected ? " selected" : "") + ">" + p + " · " + esc(md.gmKo(p)) + "</option>");
      });
      out.push("</optgroup>");
      groups.forEach(function (g) {
        out.push('<optgroup label="' + g[1] + '">');
        for (var p = g[0]; p < g[0] + 8 && p < 128; p++) {
          out.push('<option value="' + p + '"' + (p === selected ? " selected" : "") + ">" + p + " · " + esc(md.gmKo(p)) + "</option>");
        }
        out.push("</optgroup>");
      });
      return out.join("");
    }

    function render() {
      var song = player.song;
      if (!song) {
        host.innerHTML = '<div class="mix-empty">곡을 선택하세요</div>';
        return;
      }
      var tabTracks = opts.tabTracks ? opts.tabTracks() : [];
      var strips = (song.tracks || []).map(function (track, i) {
        var vol = player.volumes[track.id];
        if (vol === undefined) vol = track.volume === undefined ? 0.85 : track.volume;
        var color = ROLE_COLORS[track.role] || ROLE_COLORS[track.family] || ROLE_COLORS.other;
        var isTab = tabTracks.indexOf(track.id) >= 0;
        var count = bytesPerTrack(track);
        if (!count) return "";
        return (
          '<div class="strip' + (isTab ? " is-tab" : "") + '" data-track="' + esc(track.id) + '" style="--c:' + color + '">' +
            '<div class="strip-head">' +
              '<i class="led" data-led="' + esc(track.id) + '"></i>' +
              '<span class="strip-no">' + (i + 1) + "</span>" +
              '<b class="strip-name" title="' + esc(track.name) + '">' + esc(track.name) + "</b>" +
              '<span class="strip-notes">' + count + "</span>" +
            "</div>" +
            '<div class="strip-body">' +
              (track.isDrum
                ? '<span class="strip-prog drum">🥁 드럼 키트</span>'
                : '<select class="strip-prog" data-prog="' + esc(track.id) + '" aria-label="' + esc(track.name) + ' 악기">' + gmOptions(track.program || 0) + "</select>") +
              '<div class="strip-ms">' +
                '<button type="button" data-mute="' + esc(track.id) + '" title="음소거 (M)">M</button>' +
                '<button type="button" data-solo="' + esc(track.id) + '" title="솔로 (S)">S</button>' +
                (opts.showTab === false ? "" : '<button type="button" class="tabbtn" data-tab="' + esc(track.id) + '" title="이 트랙을 TAB·지판에 표시">TAB</button>') +
              "</div>" +
              '<input type="range" min="0" max="100" value="' + Math.round(vol * 100) + '" data-vol="' + esc(track.id) + '" aria-label="' + esc(track.name) + ' 볼륨">' +
            "</div>" +
          "</div>"
        );
      }).join("");

      host.innerHTML = '<div class="mixer" role="group" aria-label="멀티트랙 믹서">' + strips + "</div>";

      host.querySelectorAll("[data-mute]").forEach(function (btn) {
        if (player.mutes[btn.dataset.mute]) btn.classList.add("on-m");
        btn.addEventListener("click", function () {
          var id = btn.dataset.mute;
          var on = !btn.classList.contains("on-m");
          btn.classList.toggle("on-m", on);
          player.setMute(id, on);
          btn.closest(".strip").classList.toggle("muted", on);
          if (opts.onMix) opts.onMix();
        });
      });
      host.querySelectorAll("[data-solo]").forEach(function (btn) {
        if (player.solos[btn.dataset.solo]) btn.classList.add("on-s");
        btn.addEventListener("click", function () {
          var id = btn.dataset.solo;
          var on = !btn.classList.contains("on-s");
          btn.classList.toggle("on-s", on);
          player.setSolo(id, on);
          if (opts.onMix) opts.onMix();
        });
      });
      host.querySelectorAll("[data-vol]").forEach(function (input) {
        input.addEventListener("input", function () {
          var id = input.dataset.vol;
          player.setTrackVolume(id, Number(input.value) / 100);
          if (opts.onMix) opts.onMix();
        });
      });
      host.querySelectorAll("[data-prog]").forEach(function (sel) {
        sel.addEventListener("change", function () {
          player.setProgram(sel.dataset.prog, Number(sel.value));
          if (opts.onProgram) opts.onProgram(sel.dataset.prog, Number(sel.value));
        });
      });
      host.querySelectorAll("[data-tab]").forEach(function (btn) {
        btn.addEventListener("click", function () {
          if (opts.onTab) opts.onTab(btn.dataset.tab);
        });
      });
    }

    render();

    /* 발음 LED */
    var raf = null;
    var lastBeat = -1;
    function frame() {
      if (player.playing) {
        var beat = player.currentBeat();
        if (Math.abs(beat - lastBeat) > 0.02) {
          lastBeat = beat;
          var active = player.activeTracks(beat);
          var map = {};
          active.forEach(function (id) { map[id] = true; });
          host.querySelectorAll("[data-led]").forEach(function (led) {
            led.classList.toggle("on", !!map[led.dataset.led]);
          });
        }
      } else if (lastBeat !== -1) {
        lastBeat = -1;
        host.querySelectorAll(".led.on").forEach(function (led) { led.classList.remove("on"); });
      }
      raf = requestAnimationFrame(frame);
    }
    raf = requestAnimationFrame(frame);

    return {
      render: render,
      markTab: function (ids) {
        host.querySelectorAll(".strip").forEach(function (strip) {
          strip.classList.toggle("is-tab", ids.indexOf(strip.dataset.track) >= 0);
        });
      },
      destroy: function () { if (raf) cancelAnimationFrame(raf); }
    };
  }

  /* =============================================================== TIMELINE */

  var LANE_H = 7;
  var TOP = 16;

  function timeline(host, player, opts) {
    opts = opts || {};
    var canvas = document.createElement("canvas");
    canvas.className = "tl-canvas";
    canvas.setAttribute("role", "img");
    canvas.setAttribute("aria-label", "곡 타임라인 · 클릭하면 그 위치로 이동");
    host.innerHTML = "";
    host.appendChild(canvas);
    var staticLayer = document.createElement("canvas");
    var ctx = null;
    var sctx = null;
    try {
      ctx = canvas.getContext("2d");
      sctx = staticLayer.getContext("2d");
    } catch (e) { ctx = null; }
    if (!ctx || !sctx) {
      /* 캔버스를 쓸 수 없는 환경(jsdom 등) — 텍스트 대체물만 두고 끝낸다 */
      host.innerHTML = '<div class="tl-fallback" style="padding:10px;font-size:12px;color:#98a4b8">이 환경에서는 타임라인을 그릴 수 없습니다 (캔버스 미지원)</div>';
      return { render: function () {}, destroy: function () {} };
    }
    var dpr = Math.min(2, root.devicePixelRatio || 1);
    var geometry = { w: 0, h: 0 };
    var lastSong = null;
    var lastLoop = "";
    var dragging = false;

    function totalBeats() {
      return player.length() || 1;
    }

    function layout() {
      var w = host.clientWidth || 320;
      var tracks = (player.song && player.song.tracks ? player.song.tracks : []).filter(function (t) {
        return t.notes && t.notes.length;
      });
      var h = TOP + Math.max(1, Math.min(12, tracks.length)) * LANE_H + 10;
      geometry = { w: w, h: h, tracks: tracks };
      canvas.style.width = "100%";
      canvas.style.height = h + "px";
      canvas.width = Math.round(w * dpr);
      canvas.height = Math.round(h * dpr);
      staticLayer.width = canvas.width;
      staticLayer.height = canvas.height;
      drawStatic();
      drawOverlay();
    }

    function colorFor(track) {
      return ROLE_COLORS[track.role] || ROLE_COLORS[track.family] || "#8ecae6";
    }

    function drawStatic() {
      var song = player.song;
      sctx.setTransform(dpr, 0, 0, dpr, 0, 0);
      sctx.clearRect(0, 0, geometry.w, geometry.h);
      sctx.fillStyle = "#0d1014";
      sctx.fillRect(0, 0, geometry.w, geometry.h);
      if (!song) return;
      var total = totalBeats();
      var w = geometry.w;
      var tracks = geometry.tracks;
      var bars = song.bars || [4];

      /* 마디 눈금 */
      var acc = 0;
      var barCount = bars.length;
      var pxPerBar = w / barCount;
      var step = Math.max(1, Math.ceil(28 / Math.max(2, pxPerBar)));
      for (var i = 0; i < barCount; i++) {
        var x = (acc / total) * w;
        sctx.fillStyle = i % step === 0 ? "rgba(255,255,255,0.16)" : "rgba(255,255,255,0.05)";
        sctx.fillRect(Math.round(x), TOP - 10, 1, geometry.h - TOP + 8);
        if (i % step === 0) {
          sctx.fillStyle = "rgba(200,215,235,0.6)";
          sctx.font = "9px system-ui,sans-serif";
          sctx.fillText(String(i + 1), Math.round(x) + 1, 10);
        }
        acc += bars[i];
      }
      /* 트랙별 노트 레인 */
      tracks.slice(0, 12).forEach(function (track, lane) {
        var y = TOP + lane * LANE_H;
        sctx.fillStyle = lane % 2 ? "rgba(255,255,255,0.02)" : "rgba(255,255,255,0.04)";
        sctx.fillRect(0, y, w, LANE_H - 1);
        var color = colorFor(track);
        sctx.fillStyle = color;
        var notes = track.notes;
        var stride = 1;
        if (notes.length > w * 3) stride = Math.ceil(notes.length / (w * 3));
        for (var n = 0; n < notes.length; n += stride) {
          var note = notes[n];
          var nx = (note.b / total) * w;
          var nw = Math.max(1, (Math.max(0.06, note.d) / total) * w);
          sctx.fillRect(nx, y + 1, nw, LANE_H - 3);
        }
      });
      /* 노트 밀도 막대 */
      sctx.fillStyle = "rgba(255,183,3,0.18)";
      var buckets = Math.max(16, Math.floor(w / 4));
      var counts = new Float32Array(buckets);
      var maxC = 1;
      tracks.forEach(function (track) {
        track.notes.forEach(function (note) {
          var b = Math.min(buckets - 1, Math.floor((note.b / total) * buckets));
          counts[b] += 1;
          if (counts[b] > maxC) maxC = counts[b];
        });
      });
      for (var b2 = 0; b2 < buckets; b2++) {
        var bh = (counts[b2] / maxC) * (TOP - 4);
        sctx.fillRect((b2 / buckets) * w, TOP - 4 - bh, Math.max(1, w / buckets - 1), bh);
      }
    }

    function drawOverlay() {
      var song = player.song;
      var w = geometry.w;
      var h = geometry.h;
      ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
      ctx.clearRect(0, 0, w, h);
      if (!song) return;
      /* 정적 레이어(마디·노트)를 먼저 깔고 그 위에 재생선을 그린다 */
      try { ctx.drawImage(staticLayer, 0, 0, w, h); } catch (e) { /* noop */ }
      var total = totalBeats();
      var loopKey = player.loop.enabled ? player.loop.start + ":" + player.loop.end : "";
      if (loopKey !== lastLoop) {
        lastLoop = loopKey;
      }
      if (player.loop.enabled) {
        var x1 = (player.loop.start / total) * w;
        var x2 = (player.loop.end / total) * w;
        ctx.fillStyle = "rgba(255,183,3,0.14)";
        ctx.fillRect(x1, 0, Math.max(1, x2 - x1), h);
        ctx.fillStyle = "rgba(255,183,3,0.55)";
        ctx.fillRect(x1, 0, 1, h);
        ctx.fillRect(x2 - 1, 0, 1, h);
      }
      var beat = player.currentBeat();
      var px = (beat / total) * w;
      ctx.fillStyle = "#ff5d5d";
      ctx.fillRect(px, 0, 1.6, h);
      ctx.beginPath();
      ctx.arc(px, 3, 3, 0, Math.PI * 2);
      ctx.fill();
    }

    function beatFromEvent(ev) {
      var rect = canvas.getBoundingClientRect();
      var x = Math.max(0, Math.min(rect.width, ev.clientX - rect.left));
      return (x / rect.width) * totalBeats();
    }

    canvas.addEventListener("pointerdown", function (ev) {
      dragging = true;
      canvas.setPointerCapture && canvas.setPointerCapture(ev.pointerId);
      player.seek(beatFromEvent(ev));
      if (opts.onSeek) opts.onSeek();
    });
    canvas.addEventListener("pointermove", function (ev) {
      if (!dragging) return;
      player.seek(beatFromEvent(ev));
    });
    canvas.addEventListener("pointerup", function () {
      dragging = false;
    });
    canvas.addEventListener("pointercancel", function () {
      dragging = false;
    });

    var onResize = function () { layout(); };
    root.addEventListener("resize", onResize);
    var ro = null;
    if (root.ResizeObserver) {
      ro = new root.ResizeObserver(function () { layout(); });
      try { ro.observe(host); } catch (e) { /* noop */ }
    }

    function render() {
      lastSong = player.song;
      layout();
      drawOverlay();
    }

    render();
    var raf = null;
    var lastBeat = -1;
    function frame() {
      var beat = player.currentBeat();
      if (player.playing || dragging || Math.abs(beat - lastBeat) > 0.001) {
        lastBeat = beat;
        drawOverlay();
      }
      raf = requestAnimationFrame(frame);
    }
    raf = requestAnimationFrame(frame);

    return {
      render: render,
      destroy: function () {
        if (raf) cancelAnimationFrame(raf);
        root.removeEventListener("resize", onResize);
        if (ro) ro.disconnect();
      }
    };
  }

  return {
    transport: transport,
    mixer: mixer,
    timeline: timeline,
    ROLE_COLORS: ROLE_COLORS,
    fmtTime: fmtTime
  };
});
