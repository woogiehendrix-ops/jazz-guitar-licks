#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""재즈 앱 전수 음정 감사 — 표준 데이터/릭/코드 파싱"""
import json, re, os, sys

BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OPEN = {6: 40, 5: 45, 4: 50, 3: 55, 2: 59, 1: 64}
PC = {"C": 0, "D": 2, "E": 4, "F": 5, "G": 7, "A": 9, "B": 11}
NAMES = ["C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B"]

def pc(name):
    m = re.match(r"^([A-Ga-g])([#b]{0,2})", str(name).strip())
    if not m: return None
    v = PC[m.group(1).upper()] + m.group(2).count("#") - m.group(2).count("b")
    return v % 12

def midi_name(m):
    return NAMES[m % 12] + str(m // 12 - 1)

def freq(m):
    return round(440 * 2 ** ((m - 69) / 12), 2)

QUAL = {
    "m7": (["R", "b3", "5", "b7"], [0, 3, 7, 10]),
    "7": (["R", "3", "5", "b7"], [0, 4, 7, 10]),
    "maj7": (["R", "3", "5", "7"], [0, 4, 7, 11]),
    "dim7": (["R", "b3", "b5", "bb7"], [0, 3, 6, 9]),
    "m7b5": (["R", "b3", "b5", "b7"], [0, 3, 6, 10]),
    "7alt": (["R", "3", "5", "b7"], [0, 4, 7, 10]),
    "7#5": (["R", "3", "#5", "b7"], [0, 4, 8, 10]),
    "6": (["R", "3", "5", "6"], [0, 4, 7, 9]),
    "m6": (["R", "b3", "5", "6"], [0, 3, 7, 9]),
    "7sus": (["R", "4", "5", "b7"], [0, 5, 7, 10]),
    "7b5": (["R", "3", "b5", "b7"], [0, 4, 6, 10]),
    "add9": (["R", "3", "5", "9"], [0, 4, 7, 2]),
    "dim": (["R", "b3", "b5"], [0, 3, 6]),
    "m6": (["R", "b3", "5", "6"], [0, 3, 7, 9]),
    "maj": (["R", "3", "5"], [0, 4, 7]),
    "m": (["R", "b3", "5"], [0, 3, 7]),
}

def parse_chord(sym):
    """앱 규칙을 그대로 재현(버그 포함)하지 않고, 올바른 해석을 기준으로 삼는다."""
    s = str(sym).strip()
    bass = None
    if "/" in s:
        s, bass = s.split("/", 1)
        s, bass = s.strip(), bass.strip()
    m = re.match(r"^([A-G][#b]?)(.*)$", s)
    root, rest = m.group(1), m.group(2).strip()
    low = rest.lower()
    q = "maj7"
    if low.startswith(("m7b5", "ø", "half-dim")): q = "m7b5"
    elif low.startswith(("dim7", "o7", "°7", "dim", "°")): q = "dim7"
    elif low.startswith(("7alt", "alt")): q = "7alt"
    elif low.startswith(("7#5", "7+5", "aug7")): q = "7#5"
    elif low.startswith(("maj7", "ma7", "Δ7", "Δ", "m7aj", "M7", "maj9", "maj")): q = "maj7"
    elif low.startswith(("m6", "min6")): q = "m6"
    elif low.startswith(("m7", "min7", "m9", "min9", "-7")): q = "m7"
    elif low.startswith(("m6", "min6")): q = "m6"
    elif low.startswith(("m", "min", "-")): q = "m"
    elif low.startswith("6"): q = "6"
    elif low.startswith(("7sus", "sus")): q = "7sus"
    elif low.startswith("7b5"): q = "7b5"
    elif low.startswith(("add9",)): q = "add9"
    elif low.startswith("dim"): q = "dim"
    elif low.startswith(("13", "11", "9", "7")): q = "7"
    return root, q, bass

def audit_chords(data, label):
    issues = []
    for entry in data:
        song = entry["song"] if "song" in entry else entry
        for m in entry["measures"]:
            for c in m.get("chords", []):
                sym = c["symbol"]
                root, q, bass = parse_chord(sym)
                if c.get("root") != root:
                    issues.append((song["slug"], m["number"], sym, "root", c.get("root"), root))
                if c.get("quality") != q:
                    issues.append((song["slug"], m["number"], sym, "quality", c.get("quality"), q))
                labels, ivs = QUAL[q]
                tones = [( (pc(root) + iv) % 12 ) for iv in ivs]
                # guide tones
                gt = c.get("guide_tones") or []
                want = []
                for iv in ivs[1:2] + ivs[3:4]:
                    want.append((pc(root) + iv) % 12)
                if len(gt) >= 2:
                    got = [pc(g) for g in gt]
                    if got[:2] != want and len(want) == 2:
                        issues.append((song["slug"], m["number"], sym, "guide_tones", gt, (root, q)))
                # chord_tones 토큰
                for tok in c.get("chord_tones") or []:
                    mm = re.match(r"^(.+?)\((.+)\)$", tok)
                    if not mm: continue
                    name, iv = mm.group(1), mm.group(2)
                    if name not in ("R",) and pc(name) not in tones:
                        issues.append((song["slug"], m["number"], sym, "chord_tone", tok, q))
    return issues

def audit_licks(licks):
    issues = []
    for l in licks:
        beats = l.get("beats") or 4
        for n in l.get("notes", []):
            s, f = n.get("string"), n.get("fret")
            if s not in OPEN:
                issues.append((l["slug"], n.get("index"), "string", s)); continue
            midi = OPEN[s] + f
            if f < 0 or f > 15:
                issues.append((l["slug"], n.get("index"), "fret", f))
            if n.get("midi") != midi:
                issues.append((l["slug"], n.get("index"), "midi", n.get("midi"), midi))
            if abs((n.get("freq") or 0) - freq(midi)) > 0.6:
                issues.append((l["slug"], n.get("index"), "freq", n.get("freq"), freq(midi)))
            nm = midi_name(midi)
            if n.get("note") and pc(n.get("note")) != midi % 12:
                issues.append((l["slug"], n.get("index"), "note", n.get("note"), nm))
            if pc(n.get("note")) != pc(nm):
                issues.append((l["slug"], n.get("index"), "note_pc", n.get("note"), nm))
            # interval vs chord
            ch = n.get("chord")
            if ch:
                r, q, _ = parse_chord(ch)
                labels, ivs = QUAL.get(q, QUAL["maj7"])
                rel = (pc(nm) - pc(r)) % 12
                want = labels[ivs.index(rel)] if rel in ivs else None
                if want and n.get("interval") != want:
                    issues.append((l["slug"], n.get("index"), "interval", n.get("interval"), want, ch, nm))
            if (n.get("beat") or 0) >= beats:
                issues.append((l["slug"], n.get("index"), "beat", n.get("beat"), beats))
    return issues

def main():
    std = json.load(open(os.path.join(BASE, "data", "standards.json"), encoding="utf-8"))["songs"]
    licks = json.load(open(os.path.join(BASE, "data", "licks.json"), encoding="utf-8"))["licks"]
    ci = audit_chords(std, "standards")
    li = audit_licks(licks)
    print("standards:", len(std), "songs, chord issues:", len(ci))
    from collections import Counter
    print(Counter([x[3] for x in ci]))
    for x in ci[:40]: print("  ", x)
    print("licks:", len(licks), "note issues:", len(li))
    print(Counter([x[2] for x in li]))
    for x in li[:40]: print("  ", x)
    # measure/lick 참조 확인
    ids = {l["id"] for l in licks}
    ref = []
    for song in std:
        for m in song["measures"]:
            for l in m.get("licks") or []:
                if l.get("id") not in ids:
                    ref.append((song["slug"], m["number"], l.get("id")))
    print("lick refs missing:", len(ref), ref[:10])

if __name__ == "__main__":
    main()
