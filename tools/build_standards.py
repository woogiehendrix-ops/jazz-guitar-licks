#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
재즈 스탠다드 10곡 데이터 생성기

  data/standards.json      : 10곡의 섹션/마디/코드/화성 분석/릭 매핑
  sql/seed_standards.sql   : 10곡 시드 SQL (All The Things You Are 는 sql/seed_attya.sql 담당)

실행:  python3 tools/build_standards.py
검증:  python3 tools/build_standards.py --check
"""

import json
import os
import sys

BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(BASE, "tools"))

from generate_data import (  # noqa: E402  (기존 화성 유틸 재사용)
    QUALITIES,
    SCALES,
    chord_parts,
    chord_tones,
    guide_tones,
    note_pc,
    scale_notes,
)
from standards_data import KEY_PLANS, NEW_SONGS  # noqa: E402

ROMAN = ["I", "bII", "II", "bIII", "III", "IV", "#IV", "V", "bVI", "VI", "bVII", "VII"]
PC_FLAT = ["C", "Db", "D", "Eb", "E", "F", "Gb", "G", "Ab", "A", "Bb", "B"]
SCALE_ALT = {
    "6": "Major Pentatonic / 6th",
    "m6": "Dorian / Melodic Minor",
    "m": "Aeolian / Minor Pentatonic",
    "maj": "Major Pentatonic",
    "dim": "Whole-Half Diminished",
    "7sus": "Mixolydian (sus)",
    "7b5": "Whole Tone / Lydian Dominant",
    "add9": "Major Pentatonic",
    "m7": "Aeolian / Minor Pentatonic + 9",
    "7": "Lydian Dominant / Bebop Dominant",
    "maj7": "Lydian",
    "dim7": "Half-Whole Diminished",
    "m7b5": "Locrian #2",
    "7alt": "Half-Whole Diminished",
    "7#5": "Whole Tone",
}
QUALITY_KR = {
    "6": "식스th (6)", "m6": "마이너 6th", "m": "마이너 트라이어드",
    "maj": "메이저 트라이어드", "dim": "디미니시드 트라이어드",
    "7sus": "서스 도미넌트", "7b5": "b5 도미넌트", "add9": "애드9",
    "m7": "마이너 7th", "7": "도미넌트 7th", "maj7": "메이저 7th",
    "dim7": "디미니시드 7th", "m7b5": "하프 디미니시드",
    "7alt": "얼터드 도미넌트", "7#5": "어그먼트 도미넌트",
}


def pc_name(value):
    return PC_FLAT[value % 12]


def key_root(key_center):
    return (key_center or "").split(" ")[0]


def roman_numeral(root, quality, tonic_pc):
    deg = (note_pc(root) - tonic_pc) % 12
    r = ROMAN[deg]
    if quality == "m7":
        r = r.lower() + "7"
    elif quality == "m7b5":
        r = r.lower() + "7b5"
    elif quality == "dim7":
        r = r.lower() + "°7"
    elif quality == "7":
        r += "7"
    elif quality == "7alt":
        r += "7alt"
    elif quality == "7#5":
        r += "7#5"
    elif quality == "7b5":
        r += "7b5"
    elif quality == "7sus":
        r += "7sus"
    elif quality == "6":
        r += "6"
    elif quality == "m6":
        r = r.lower() + "6"
    elif quality == "m":
        r = r.lower()
    elif quality == "dim":
        r = r.lower() + "°"
    elif quality == "add9":
        r += "add9"
    elif quality == "maj":
        pass
    else:
        r += "maj7"
    return r


def key_scale_pcs(tonic_pc, mode):
    ivs = [0, 2, 3, 5, 7, 8, 10] if mode == "minor" else [0, 2, 4, 5, 7, 9, 11]
    return [(tonic_pc + x) % 12 for x in ivs]


def score_key(symbols, tonic_pc, mode):
    scale = key_scale_pcs(tonic_pc, mode)
    n = len(symbols)
    if not n:
        return 0.0
    score = 0.0
    tonic_quality = ["maj7"] if mode == "major" else ["m7", "dim7"]
    for idx, sym in enumerate(symbols):
        root, quality, _bass, _rest, _alt = chord_parts(sym)
        _r, _q, tones = chord_tones(sym)
        root_pc = note_pc(root)
        rel = (root_pc - tonic_pc) % 12
        in_count = sum(1 for t in tones if note_pc(t["name"]) in scale)
        score += 2.0 * (in_count / max(1, len(tones)))
        if rel == 0 and quality == "maj7":
            score += 1.6 if mode == "major" else 0.2
        if rel == 0 and quality == "m7":
            score += 1.8 if mode == "minor" else 0.4
        if rel == 2 and quality == "m7":
            score += 0.9
        if rel == 7 and quality in ("7", "7alt", "7#5"):
            score += 1.2
        if rel == 9 and quality == "m7":
            score += 0.6
        if quality in ("7", "7#5") and in_count < 3 and rel != 7:
            score -= 0.8
        if idx == n - 1 and rel == 0 and quality in tonic_quality:
            score += 1.8
        if idx == 0 and rel == 0 and quality in tonic_quality:
            score += 0.6
        if idx + 1 < n:
            nr, nq, _b, _rest, _alt = chord_parts(symbols[idx + 1])
            next_rel = (note_pc(nr) - tonic_pc) % 12
            if rel == 7 and quality in ("7", "7alt", "7#5") and next_rel == 0 and nq in tonic_quality:
                score += 1.2
            if rel == 2 and quality == "m7" and next_rel == 7:
                score += 0.5
    return score


def detect_key(symbols):
    best = None
    for mode in ("major", "minor"):
        for p in range(12):
            s = score_key(symbols, p, mode)
            label = pc_name(p) + (" Major" if mode == "major" else " Minor")
            if best is None or s > best[0]:
                best = (s, label, p, mode)
    return {"center": best[1], "tonic_pc": best[2], "mode": best[3], "score": round(best[0], 3)}


def function_of(quality, rel_pc):
    if rel_pc == 0:
        return "토닉"
    if rel_pc == 7:
        return "도미넌트"
    if rel_pc in (2, 5):
        return "서브도미넌트"
    if rel_pc in (9, 4):
        return "토닉 대리"
    return "컬러 코드"


def analyze_chords(tokens, key):
    """주어진 조성 안에서 코드별 로마숫자/스케일/가이드톤 계산"""
    tonic_pc = key["tonic_pc"]
    chords = []
    for k, sym in enumerate(tokens):
        root, quality, _bass, _rest, _alt = chord_parts(sym)
        _r, _q, tones = chord_tones(sym)
        rel = (note_pc(root) - tonic_pc) % 12
        chords.append({
            "symbol": sym,
            "root": root,
            "quality": quality,
            "roman": roman_numeral(root, quality, tonic_pc),
            "function_label": function_of(quality, rel),
            "scale": QUALITIES[quality]["scale"],
            "scale_alt": SCALE_ALT.get(quality, ""),
            "scale_notes": scale_notes(root, QUALITIES[quality]["scale"]),
            "guide_tones": guide_tones(sym),
            "chord_tones": [t["name"] + "(" + t["interval"] + ")" for t in tones],
        })
    return chords


def voicing_hint(symbol, quality):
    if quality == "m7":
        return "5번줄 루트 Shell (%s)" % symbol
    if quality in ("7", "7alt", "7#5"):
        return "6번줄 루트 Shell (%s)" % symbol
    if quality == "maj7":
        return "6번줄 루트 Drop 3 (%s)" % symbol
    if quality == "m7b5":
        return "5번줄 루트 Drop 3 (%s)" % symbol
    return "4번줄 루트 (%s)" % symbol


def measure_analysis(tokens, key, chords, next_tokens):
    kname = key["center"]
    rs = [c["roman"] for c in chords]
    qs = [c["quality"] for c in chords]
    next_root = (chord_parts(next_tokens[0])[0] if next_tokens else None)

    if len(chords) == 2:
        a, b = chords[0], chords[1]
        step = (note_pc(b["root"]) - note_pc(a["root"])) % 12
        if a["quality"] == "m7" and b["quality"] in ("7", "7alt", "7#5") and step == 5:
            target = pc_name((note_pc(b["root"]) + 5) % 12)
            kind = "기본 ii–V" if rs[0].startswith("ii") else "ii–V(2-5) 진행"
            text = "%s의 %s→%s, %s. " % (kname, rs[0], rs[1], kind)
            if next_root and note_pc(next_root) == note_pc(target):
                text += "다음 %s 코드의 3도·7도를 목표로 잡으세요." % target
            else:
                text += "%s 코드를 향하는 흐름으로, %s의 3도·7도를 목표로 잡으세요." % (target, b["symbol"])
            return text
        if a["quality"] == "m7b5" and b["quality"] in ("7", "7alt", "7#5") and step == 5:
            target = pc_name((note_pc(b["root"]) + 5) % 12)
            return "%s의 %s→%s. %s를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요." % (
                kname, rs[0], rs[1], target)
        return "%s의 %s(%s) → %s(%s). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요." % (
            kname, rs[0], a["function_label"], rs[1], b["function_label"])

    c = chords[0]
    q = qs[0]
    r = rs[0]
    if q == "m7" and r.startswith("ii"):
        return "%s의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요." % kname
    if q == "m7" and r.startswith(("vi", "iii")):
        return "%s의 %s. 토닉 대리 컬러로, 같은 조의 3도·5도를 공통음으로 쓸 수 있습니다." % (kname, r)
    if q == "m7":
        return "%s의 %s. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다." % (kname, r)
    if q == "maj7" and r.startswith("I"):
        return "%s의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요." % kname
    if q == "maj7" and r.startswith("IV"):
        return "%s의 IVmaj7. 리디안(#11) 컬러가 자연스러운 자리입니다." % kname
    if q == "maj7":
        return "%s의 %s. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요." % (kname, r)
    if q in ("7", "7#5", "7alt"):
        if "alt" in q or "alt" in r or "#5" in r:
            return "%s의 %s. b9·#9·b13 얼터드 텐션으로 반음 해결하는 긴장감을 만듭니다." % (kname, r)
        if r.startswith("V"):
            return "%s의 %s. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요." % (kname, r)
        return "%s의 %s. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요." % (kname, r)
    if q == "m7b5":
        return "%s의 %s(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다." % (kname, r)
    if q == "dim7":
        return "%s의 %s(패싱 디미니시드). 근음 없는 도미넌트 7(b9)처럼 다음 코드로 해결됩니다." % (kname, r)
    return "%s의 %s(%s)." % (kname, r, QUALITY_KR.get(q, q))


def build_new_song(spec):
    sections = []
    measures = []
    number = 1
    for code, label, note, start, end in spec["sections"]:
        sections.append({
            "code": code, "label": label, "start": start, "end": end,
            "key_center": "", "note": note,
        })
    # 4마디 단위 프레이즈로 조성을 잡는다 (섹션 안의 전조도 따라가도록)
    flat_bars = []
    for code, bars in spec["chart"]:
        for bar in bars:
            flat_bars.append((code, bar))

    plan = spec.get("key_plan") or KEY_PLANS.get(spec["slug"], [])
    phrase_key = {}
    for i in range(len(flat_bars)):
        phrase_key[i] = None
    for code, lo, hi, key_center in plan:
        for no in range(lo, hi + 1):
            if 1 <= no <= len(flat_bars):
                phrase_key[no - 1] = {
                    "center": key_center,
                    "tonic_pc": note_pc(key_root(key_center)),
                    "mode": "minor" if key_center.endswith("Minor") else "major",
                }
    # 계획에 없는 구간은 4마디 단위 자동 분석
    start = 0
    while start < len(flat_bars):
        end = min(start + 4, len(flat_bars))
        if phrase_key[start] is None:
            pool = []
            for _, bar in flat_bars[start:end]:
                pool.extend(bar)
            k = detect_key(pool)
            for i in range(start, end):
                if phrase_key[i] is None:
                    phrase_key[i] = k
        start = end

    for idx, (code, tokens) in enumerate(flat_bars):
        next_tokens = flat_bars[idx + 1][1] if idx + 1 < len(flat_bars) else []
        key = phrase_key[idx]
        chords = analyze_chords(tokens, key)
        beats = 4.0 / len(tokens) if tokens else 4.0
        chord_rows = []
        for k, c in enumerate(chords):
            row = {
                "symbol": c["symbol"], "beat": round(k * beats, 2), "beats": beats,
                "root": c["root"], "quality": c["quality"], "roman": c["roman"],
                "function_label": c["function_label"], "scale": c["scale"],
                "scale_alt": c["scale_alt"], "scale_notes": c["scale_notes"],
                "guide_tones": c["guide_tones"], "chord_tones": c["chord_tones"],
            }
            chord_rows.append(row)
        measures.append({
            "number": number,
            "section": code,
            "key_center": key["center"],
            "analysis": measure_analysis(tokens, key, chords, next_tokens),
            "voicing_hint": voicing_hint(chords[0]["symbol"], chords[0]["quality"]),
            "chords_text": " / ".join(tokens),
            "chords": chord_rows,
            "licks": [],
            "_tokens": tokens,
            "_next": next_tokens,
            "_key": key,
        })
        number += 1

    overrides = spec.get("section_keys") or {}
    for sec in sections:
        rows = [m for m in measures if m["section"] == sec["code"]]
        if rows:
            votes = {}
            for m in rows:
                votes[m["key_center"]] = votes.get(m["key_center"], 0) + 1
            sec["key_center"] = max(votes.items(), key=lambda kv: kv[1])[0]
        if sec["code"] in overrides:
            sec["key_center"] = overrides[sec["code"]]

    song = {
        "id": spec["id"], "slug": spec["slug"], "title": spec["title"],
        "composer": spec["composer"], "lyricist": spec.get("lyricist", ""),
        "original_key": spec["original_key"], "tempo_bpm": spec["tempo_bpm"],
        "meter": spec["meter"], "song_form": spec["song_form"],
        "difficulty": spec["difficulty"], "tags": spec["tags"],
        "description": spec["description"], "is_seed": 1,
    }
    return {"song": song, "sections": sections, "measures": measures}


# ---------------------------------------------------------------------------
# 릭 매핑
# ---------------------------------------------------------------------------
def load_licks():
    with open(os.path.join(BASE, "data", "licks.json"), encoding="utf-8") as f:
        return json.load(f)["licks"]


def measure_tags(m):
    tags = set()
    tokens = m["_tokens"]
    nxt = m["_next"]
    seq = tokens + nxt
    for i in range(len(seq) - 1):
        ra, qa, _b, _r, _a = chord_parts(seq[i])
        rb, qb, _b2, _r2, _a2 = chord_parts(seq[i + 1])
        step = (note_pc(rb) - note_pc(ra)) % 12
        if qa == "m7" and qb in ("7", "7alt", "7#5") and step == 5:
            tags.add("ii-V")
            if i + 2 < len(seq):
                rc, qc, _b3, _r3, _a3 = chord_parts(seq[i + 2])
                if (note_pc(rc) - note_pc(rb)) % 12 == 5 and qc in ("maj7", "m7"):
                    tags.add("ii-V-I")
        if qa == "m7b5" and qb in ("7", "7alt", "7#5") and step == 5:
            tags.add("minor-ii-V")
    for sym in tokens:
        _r, q, _b, _rest, _alt = chord_parts(sym)
        if q in ("7alt", "7#5"):
            tags.add("altered")
        if q == "dim7":
            tags.add("diminished")
        if q == "maj7":
            tags.add("maj7")
        if q == "m7":
            tags.add("m7")
    if m["_next"]:
        _ra, _qa, _b, _r, _a = chord_parts(tokens[-1])
        rb, qb, _b2, _r2, _a2 = chord_parts(m["_next"][0])
        if (_qa in ("7", "7alt", "7#5") and qb == "maj7"
                and (note_pc(rb) - note_pc(_ra)) % 12 == 5):
            tags.add("V-I")
        if (_qa in ("7", "7alt", "7#5") and qb == "maj7"
                and (note_pc(rb) - note_pc(_ra)) % 12 == 1):
            tags.add("tritone")
    return tags


def lick_chords(lick):
    text = (lick.get("progression") or "").replace("|", " ").replace("/", " ")
    return [t for t in text.split() if t and t[0] in "ABCDEFG"]


def match_licks(measure, licks, usage=None):
    usage = usage if usage is not None else {}
    tags = measure_tags(measure)
    key = measure["_key"]
    kroot = key_root(key["center"])
    minor_ctx = key["mode"] == "minor"
    measure_syms = set(measure["_tokens"]) | set(measure["_next"])
    roots = {chord_parts(s)[0] for s in measure_syms}
    scored = []
    for lick in licks:
        pattern = (lick.get("pattern") or "").lower()
        title = (lick.get("title") or "").lower()
        lkey = lick.get("key_center") or ""
        lroot = key_root(lkey)
        score = 0
        if "ii-V-I" in tags and ("ii-v-i" in pattern or "ii-v-i" in title):
            score += 3
        if "ii-V" in tags and "ii-v" in pattern and "ii-v-i" not in pattern:
            score += 2
        if "minor-ii-V" in tags and ("minor ii-v-i" in pattern or "minor line" in pattern):
            score += 4
        if "altered" in tags and "altered" in pattern:
            score += 3
        if "diminished" in tags and "diminished" in pattern:
            score += 3
        if "tritone" in tags and "tritone" in pattern:
            score += 3
        if "V-I" in tags and "turnaround" in pattern:
            score += 2
        if "maj7" in tags and ("bebop" in pattern or "lydian" in pattern):
            score += 2
        if "m7" in tags and "minor line" in pattern:
            score += 2
        # 조성 일치
        if lkey and lkey == key["center"]:
            score += 4
        elif lroot and lroot == kroot:
            score += 1
        if minor_ctx and lkey.endswith("Major"):
            score -= 2
        if (not minor_ctx) and lkey.endswith("Minor"):
            score -= 1
        # 실제 코드 겹침
        overlap = 0
        for sym in lick_chords(lick):
            if sym in measure_syms:
                overlap += 2
            elif chord_parts(sym)[0] in roots:
                overlap += 1
        score += min(4, overlap)
        # 같은 릭이 한 곡에서 지나치게 반복되지 않도록 사용 횟수만큼 감점
        score -= 1.3 * usage.get(lick["id"], 0)
        if score >= 4:
            scored.append((score, lick))
    scored.sort(key=lambda x: (-x[0], x[1]["id"]))
    picked = []
    seen = set()
    for score, lick in scored:
        if lick["id"] in seen:
            continue
        seen.add(lick["id"])
        picked.append({
            "id": lick["id"], "title": lick["title"], "pattern": lick["pattern"],
            "difficulty": lick.get("difficulty"), "match_score": score,
        })
        usage[lick["id"]] = usage.get(lick["id"], 0) + 1
        if len(picked) >= 2:
            break
    if not picked:
        # 그래도 없으면: 같은 코드가 들어간 릭 → 같은 성질의 기본 릭 → 같은 키 릭
        symbol = measure["_tokens"][0]
        _r, quality, _b, _rest, _alt = chord_parts(symbol)
        exact = [l for l in licks if symbol in lick_chords(l)]
        if kroot:
            exact.sort(key=lambda l: 0 if kroot in (l.get("key_center") or "") else 1)
        base = {"m7": 7, "maj7": 5, "7": 11, "7alt": 11, "7#5": 11,
                "m7b5": 16, "dim7": 12, "6": 5, "m6": 7, "m": 7,
                "maj": 5, "dim": 12, "7sus": 11, "7b5": 11, "add9": 5}.get(quality)
        pool = exact + [l for l in licks if l["id"] == base]
        pool += [l for l in licks if l["id"] != base and kroot and kroot in (l.get("key_center") or "")]
        pool = sorted(pool, key=lambda l: (usage.get(l["id"], 0), l["id"]))
        if pool:
            lick = pool[0]
            usage[lick["id"]] = usage.get(lick["id"], 0) + 1
            picked.append({
                "id": lick["id"], "title": lick["title"], "pattern": lick["pattern"],
                "difficulty": lick.get("difficulty"), "match_score": 1,
            })
    return picked


# ---------------------------------------------------------------------------
# SQL
# ---------------------------------------------------------------------------
def sql_str(text):
    return "'" + str(text).replace("\\", " ").replace("'", "''") + "'"


def build_sql(songs):
    lines = []
    slugs = ", ".join(sql_str(s["song"]["slug"]) for s in songs)
    lines.append("-- =====================================================================")
    lines.append("-- 재즈 스탠다드 10곡 — 추가 9곡 시드 (자동 생성: tools/build_standards.py)")
    lines.append("-- 사용법:  sql/schema.sql  →  sql/seed_attya.sql  →  sql/seed_standards.sql")
    lines.append("--          (seed_attya.sql 이 All The Things You Are 와 릭 18개를 먼저 넣습니다)")
    lines.append("-- 이 파일은 9곡만 넣고, All The Things You Are 는 건드리지 않습니다.")
    lines.append("-- =====================================================================")
    lines.append("SET NAMES utf8mb4;")
    lines.append("SET FOREIGN_KEY_CHECKS = 0;")
    lines.append("USE jazz_guitar_db;")
    lines.append("")
    lines.append("-- 이전에 넣은 9곡 시드 정리 (직접 추가한 곡 is_seed=0 은 유지)")
    lines.append("DELETE FROM chords WHERE measure_id IN (SELECT id FROM measures WHERE song_id IN (SELECT id FROM songs WHERE slug IN (%s)));" % slugs)
    lines.append("DELETE FROM measure_licks WHERE measure_id IN (SELECT id FROM measures WHERE song_id IN (SELECT id FROM songs WHERE slug IN (%s)));" % slugs)
    lines.append("DELETE FROM measures WHERE song_id IN (SELECT id FROM songs WHERE slug IN (%s));" % slugs)
    lines.append("DELETE FROM sections WHERE song_id IN (SELECT id FROM songs WHERE slug IN (%s));" % slugs)
    lines.append("DELETE FROM songs WHERE slug IN (%s);" % slugs)
    lines.append("")
    lines.append("-- 릭이 없으면 먼저 seed_attya.sql 을 가져오세요.")
    lines.append("SELECT IF(COUNT(*) = 0, '경고: licks 테이블이 비었습니다. sql/seed_attya.sql 을 먼저 가져오세요.', CONCAT('릭 ', COUNT(*), '개 확인')) AS seed_check FROM licks;")
    lines.append("")

    for pack in songs:
        s = pack["song"]
        lines.append("-- ---------------------------------------------------------------------")
        lines.append("-- %s (%s)" % (s["title"], s["slug"]))
        lines.append("-- ---------------------------------------------------------------------")
        lines.append(
            "INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES\n"
            "(%d, %s, %s, %s, %s, %s, %d, %s, %s, %s, %s, %s, 1);" % (
                s["id"], sql_str(s["slug"]), sql_str(s["title"]), sql_str(s["composer"]),
                sql_str(s["lyricist"]), sql_str(s["original_key"]), s["tempo_bpm"],
                sql_str(s["meter"]), sql_str(s["song_form"]), sql_str(s["difficulty"]),
                sql_str(s["tags"]), sql_str(s["description"])))
        lines.append("")
        rows = []
        for i, sec in enumerate(pack["sections"], start=1):
            rows.append("(%d, %s, %s, %d, %d, %s, %s, %d)" % (
                s["id"], sql_str(sec["code"]), sql_str(sec["label"]), sec["start"], sec["end"],
                sql_str(sec["key_center"]), sql_str(sec["note"]), i))
        lines.append("INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES")
        lines.append(",\n".join(rows) + ";")
        lines.append("")

        mrows = []
        crows = []
        for m in pack["measures"]:
            mid = s["id"] * 100 + m["number"]
            mrows.append("(%d, %d, %d, %s, %s, %s, %s, %s)" % (
                mid, s["id"], m["number"], sql_str(m["section"]), sql_str(m["key_center"]),
                sql_str(m["chords_text"]), sql_str(m["analysis"]), sql_str(m["voicing_hint"])))
            for c in m["chords"]:
                crows.append("(%d, %.2f, %.2f, %s, %s, %s, %s, %s, %s, %s, %s, %s)" % (
                    mid, c["beat"], c["beats"], sql_str(c["symbol"]), sql_str(c["root"]),
                    sql_str(c["quality"]), sql_str(c["roman"]), sql_str(c["function_label"]),
                    sql_str(c["scale"]), sql_str(c["scale_alt"]),
                    sql_str(" / ".join(c["guide_tones"])), sql_str(", ".join(c["scale_notes"]))))
        lines.append("INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES")
        lines.append(",\n".join(mrows) + ";")
        lines.append("")
        lines.append("INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES")
        lines.append(",\n".join(crows) + ";")
        lines.append("")

    lines.append("-- ---------------------------------------------------------------------")
    lines.append("-- 마디 <-> 릭 연결 (릭 id 1~18 은 seed_attya.sql 이 넣는 릭)")
    lines.append("-- ---------------------------------------------------------------------")
    link_rows = []
    for pack in songs:
        s = pack["song"]
        for m in pack["measures"]:
            mid = s["id"] * 100 + m["number"]
            for lick in m["licks"]:
                link_rows.append(
                    "INSERT INTO measure_licks (measure_id, lick_id, note)\n"
                    "SELECT %d, %d, %s FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = %d);" % (
                        mid, lick["id"], sql_str(lick["pattern"]), lick["id"]))
    lines.append("\n".join(link_rows))
    lines.append("")
    lines.append("SET FOREIGN_KEY_CHECKS = 1;")
    lines.append("")
    lines.append("SELECT CONCAT('재즈 스탠다드 ', COUNT(*), '곡 준비 완료') AS message FROM songs WHERE is_seed = 1;")
    lines.append("")
    return "\n".join(lines)


# ---------------------------------------------------------------------------
def build():
    with open(os.path.join(BASE, "data", "attya.json"), encoding="utf-8") as f:
        attya = json.load(f)
    licks = load_licks()

    song1 = {
        "song": dict(attya["song"], is_seed=1),
        "sections": attya["sections"],
        "measures": attya["measures"],
    }
    by_measure = {}
    for lick in licks:
        for no in lick.get("measures", []):
            by_measure.setdefault(no, []).append({
                "id": lick["id"], "title": lick["title"], "pattern": lick["pattern"],
                "difficulty": lick.get("difficulty"), "match_score": 9,
            })
    song1_measure_numbers = {m["number"] for m in song1["measures"]}
    # 원본 릭 매핑이 비어 있는 마디는 같은 키/진행의 릭으로 보완
    extra_map = {14: 8, 15: 8, 16: 8, 20: 8, 34: 2, 35: 1}
    lick_by_id = {l["id"]: l for l in licks}
    for m in song1["measures"]:
        refs = [r for r in by_measure.get(m["number"], []) if m["number"] in song1_measure_numbers]
        if not refs and m["number"] in extra_map:
            lick = lick_by_id[extra_map[m["number"]]]
            refs = [{"id": lick["id"], "title": lick["title"], "pattern": lick["pattern"],
                     "difficulty": lick.get("difficulty"), "match_score": 8}]
        # 같은 릭이 여러 마디에 걸쳐 있어도 상위 3개만
        m["licks"] = refs[:3]

    packs = [song1]
    new_packs = []
    for spec in NEW_SONGS:
        pack = build_new_song(spec)
        usage = {}
        for m in pack["measures"]:
            m["licks"] = match_licks(m, licks, usage)
        new_packs.append(pack)
        packs.append(pack)

    # 내부 계산용 키 제거
    for pack in packs:
        for m in pack["measures"]:
            for key in ("_tokens", "_next", "_key"):
                m.pop(key, None)

    out = {
        "songs": packs,
        "meta": {
            "count": len(packs),
            "titles": [p["song"]["title"] for p in packs],
        },
    }
    with open(os.path.join(BASE, "data", "standards.json"), "w", encoding="utf-8") as f:
        json.dump(out, f, ensure_ascii=False, indent=1)
        f.write("\n")

    with open(os.path.join(BASE, "sql", "seed_standards.sql"), "w", encoding="utf-8") as f:
        f.write(build_sql(new_packs))

    return packs


def check(packs):
    problems = []
    for pack in packs:
        s = pack["song"]
        nums = [m["number"] for m in pack["measures"]]
        if nums != list(range(1, len(nums) + 1)):
            problems.append("%s: 마디 번호 불연속" % s["title"])
        for sec in pack["sections"]:
            if not [m for m in pack["measures"] if m["section"] == sec["code"]]:
                problems.append("%s: 섹션 %s 비어 있음" % (s["title"], sec["code"]))
        for m in pack["measures"]:
            if not m["chords"]:
                problems.append("%s %d마디: 코드 없음" % (s["title"], m["number"]))
            if not m["key_center"]:
                problems.append("%s %d마디: 키센터 없음" % (s["title"], m["number"]))
            for c in m["chords"]:
                if not c.get("roman"):
                    problems.append("%s %d마디 %s: 로마숫자 없음" % (s["title"], m["number"], c["symbol"]))
                if not c.get("scale_notes"):
                    problems.append("%s %d마디 %s: 스케일 없음" % (s["title"], m["number"], c["symbol"]))
                if len(c.get("guide_tones") or []) != 2:
                    problems.append("%s %d마디 %s: 가이드톤 이상" % (s["title"], m["number"], c["symbol"]))
    return problems


def main():
    packs = build()
    print("생성 완료: data/standards.json, sql/seed_standards.sql")
    for pack in packs:
        s = pack["song"]
        linked = sum(1 for m in pack["measures"] if m["licks"])
        print("  %-38s %2d마디  섹션 %d  릭매핑 %2d마디  키 %s" % (
            s["title"], len(pack["measures"]), len(pack["sections"]), linked, s["original_key"]))
    problems = check(packs)
    if problems:
        print("\n[검증 문제 %d]" % len(problems))
        for p in problems[:40]:
            print("  -", p)
        sys.exit(1)
    print("\n검증 OK: 마디/섹션/로마숫자/스케일/가이드톤 모두 채워짐")


if __name__ == "__main__":
    main()
