#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
재즈 기타 스터디 웹앱 - 데이터 생성기 (유지보수용 도구)

이 스크립트가 아래 파일들의 "단일 원본(single source of truth)"이다.
    data/attya.json      : All The Things You Are 36마디 분석 데이터
    data/licks.json      : 릭 40개 (탭/음표/음별 화성 해설)
    data/voicings.json   : 코드 보이싱 라이브러리 (Drop2/Drop3/Shell, 운지번호)
    sql/seed_attya.sql   : 위 데이터를 MySQL/MariaDB(phpMyAdmin)에 넣는 SQL
    docs/data/*.js       : GitHub Pages 정적 버전용 window.JGA_DATA

실행:  python3 tools/generate_data.py          (파일 생성)
       python3 tools/generate_data.py --check  (검증 리포트만 출력)

주의: XAMPP 사용자는 이 파일을 실행할 필요가 없다. (완성된 결과물이 이미 포함됨)
"""

import json
import os
import re
import sys
from collections import OrderedDict

BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(BASE, "tools"))

# ---------------------------------------------------------------------------
# 0. 기본 음악 상수
# ---------------------------------------------------------------------------
LETTERS = ["C", "D", "E", "F", "G", "A", "B"]
LETTER_PC = {"C": 0, "D": 2, "E": 4, "F": 5, "G": 7, "A": 9, "B": 11}
PC_SHARP = ["C", "C#", "D", "D#", "E", "F", "F#", "G", "G#", "A", "A#", "B"]
PC_FLAT = ["C", "Db", "D", "Eb", "E", "F", "Gb", "G", "Ab", "A", "Bb", "B"]

# 기타 표준 튜닝 (6번줄 = 낮은 E)
OPEN_STRINGS = OrderedDict([(6, 40), (5, 45), (4, 50), (3, 55), (2, 59), (1, 64)])
STRING_NAME = {6: "E", 5: "A", 4: "D", 3: "G", 2: "B", 1: "e"}

QUALITIES = {
    "m7": dict(intervals=[0, 3, 7, 10], degrees=[1, 3, 5, 7], scale="Dorian",
               scale_intervals=[0, 2, 3, 5, 7, 9, 10], family="minor",
               labels=["R", "b3", "5", "b7"]),
    "7": dict(intervals=[0, 4, 7, 10], degrees=[1, 3, 5, 7], scale="Mixolydian",
              scale_intervals=[0, 2, 4, 5, 7, 9, 10], family="dominant",
              labels=["R", "3", "5", "b7"]),
    "maj7": dict(intervals=[0, 4, 7, 11], degrees=[1, 3, 5, 7], scale="Ionian",
                 scale_intervals=[0, 2, 4, 5, 7, 9, 11], family="major",
                 labels=["R", "3", "5", "7"]),
    "dim7": dict(intervals=[0, 3, 6, 9], degrees=[1, 3, 5, 7], scale="Whole-Half Diminished",
                 scale_intervals=[0, 2, 3, 5, 6, 8, 9, 11], family="diminished",
                 labels=["R", "b3", "b5", "bb7"]),
    "m7b5": dict(intervals=[0, 3, 6, 10], degrees=[1, 3, 5, 7], scale="Locrian",
                 scale_intervals=[0, 1, 3, 5, 6, 8, 10], family="half-diminished",
                 labels=["R", "b3", "b5", "b7"]),
    "7alt": dict(intervals=[0, 4, 7, 10], degrees=[1, 3, 5, 7], scale="Altered",
                 scale_intervals=[0, 1, 3, 4, 6, 8, 10], family="dominant",
                 labels=["R", "3", "5", "b7"]),
    "7#5": dict(intervals=[0, 4, 8, 10], degrees=[1, 3, 5, 7], scale="Altered",
                scale_intervals=[0, 1, 3, 4, 6, 8, 10], family="dominant",
                labels=["R", "3", "#5", "b7"]),
    # 6도 화음 · 트라이어드 · sus · b5 — 예전에는 maj7/m7/7 로 잘못 해석됐다
    "6": dict(intervals=[0, 4, 7, 9], degrees=[1, 3, 5, 6], scale="Ionian",
              scale_intervals=[0, 2, 4, 5, 7, 9, 11], family="major",
              labels=["R", "3", "5", "6"]),
    "m6": dict(intervals=[0, 3, 7, 9], degrees=[1, 3, 5, 6], scale="Dorian",
               scale_intervals=[0, 2, 3, 5, 7, 9, 10], family="minor",
               labels=["R", "b3", "5", "6"]),
    "m": dict(intervals=[0, 3, 7], degrees=[1, 3, 5], scale="Aeolian",
              scale_intervals=[0, 2, 3, 5, 7, 8, 10], family="minor",
              labels=["R", "b3", "5"]),
    "maj": dict(intervals=[0, 4, 7], degrees=[1, 3, 5], scale="Ionian",
                scale_intervals=[0, 2, 4, 5, 7, 9, 11], family="major",
                labels=["R", "3", "5"]),
    "dim": dict(intervals=[0, 3, 6], degrees=[1, 3, 5], scale="Whole-Half Diminished",
                scale_intervals=[0, 2, 3, 5, 6, 8, 9, 11], family="diminished",
                labels=["R", "b3", "b5"]),
    "7sus": dict(intervals=[0, 5, 7, 10], degrees=[1, 4, 5, 7], scale="Mixolydian",
                 scale_intervals=[0, 2, 4, 5, 7, 9, 10], family="dominant",
                 labels=["R", "4", "5", "b7"]),
    "7b5": dict(intervals=[0, 4, 6, 10], degrees=[1, 3, 5, 7], scale="Whole Tone",
                scale_intervals=[0, 2, 4, 6, 8, 10], family="dominant",
                labels=["R", "3", "b5", "b7"]),
    "add9": dict(intervals=[0, 4, 7, 2], degrees=[1, 3, 5, 9], scale="Ionian",
                 scale_intervals=[0, 2, 4, 5, 7, 9, 11], family="major",
                 labels=["R", "3", "5", "9"]),
}

SCALES = {
    "Dorian": [0, 2, 3, 5, 7, 9, 10],
    "Mixolydian": [0, 2, 4, 5, 7, 9, 10],
    "Ionian": [0, 2, 4, 5, 7, 9, 11],
    "Lydian": [0, 2, 4, 6, 7, 9, 11],
    "Aeolian": [0, 2, 3, 5, 7, 8, 10],
    "Altered": [0, 1, 3, 4, 6, 8, 10],
    "Whole-Half Diminished": [0, 2, 3, 5, 6, 8, 9, 11],
    "Locrian": [0, 1, 3, 5, 6, 8, 10],
    "Whole Tone": [0, 2, 4, 6, 8, 10],
    "Major Bebop": [0, 2, 4, 5, 7, 9, 10, 11],
    "Harmonic Minor": [0, 2, 3, 5, 7, 8, 11],
    "Melodic Minor": [0, 2, 3, 5, 7, 9, 11],
    "Lydian Dominant": [0, 2, 4, 6, 7, 9, 10],
    "Bebop Dominant": [0, 2, 4, 5, 7, 9, 10, 11],
    "Half-Whole Diminished": [0, 1, 3, 4, 6, 7, 9, 10],
}

INTERVAL_NAMES = {
    0: "R", 1: "b9", 2: "9", 3: "b3", 4: "3", 5: "11", 6: "b5/#11",
    7: "5", 8: "b13/#5", 9: "13", 10: "b7", 11: "7",
}


# ---------------------------------------------------------------------------
# 1. 음정/음이름 유틸
# ---------------------------------------------------------------------------
def parse_note(text):
    """'Bb3', 'F#4', 'Cb5', 'Ab' -> (letter, accidental, octave)"""
    text = text.strip()
    if not re.search(r"-?\d$", text):
        text = text + "4"
    m = re.match(r"^([A-Ga-g])([#b]{0,2})(-?\d)$", text)
    if not m:
        raise ValueError("bad note: " + text)
    letter = m.group(1).upper()
    acc = m.group(2)
    octv = int(m.group(3))
    return letter, acc, octv


def note_pc(text):
    letter, acc, _ = parse_note(text)
    v = LETTER_PC[letter] + acc.count("#") - acc.count("b")
    return v % 12


def note_midi(text):
    letter, acc, octv = parse_note(text)
    return 12 * (octv + 1) + LETTER_PC[letter] + acc.count("#") - acc.count("b")


def spell(root, semitones, degree):
    """루트 음이름에서 'degree'번째 음정(반음 semitones)을 올바른 철자로 계산"""
    letter, acc, _ = parse_note(root)
    idx = LETTERS.index(letter)
    target_idx = (idx + degree - 1) % 7
    octv_shift = (idx + degree - 1) // 7
    base_pc = LETTER_PC[LETTERS[target_idx]]
    root_pc = (LETTER_PC[letter] + acc.count("#") - acc.count("b")) % 12
    target_pc = (root_pc + semitones) % 12
    diff = (target_pc - base_pc) % 12
    if diff > 6:
        diff -= 12
    name = LETTERS[target_idx]
    if diff > 0:
        name += "#" * diff
    elif diff < 0:
        name += "b" * (-diff)
    return name


def chord_parts(symbol):
    """'Bbm7' -> ('Bb', 'm7') / 'C7#5' -> ('C', '7#5') / 'Cmaj7/G' -> ('C','maj7','G')"""
    s = symbol.strip()
    bass = None
    if "/" in s:
        s, bass = s.split("/", 1)
        bass = bass.strip()
    m = re.match(r"^([A-G][#b]?)(.*)$", s)
    if not m:
        raise ValueError("bad chord: " + symbol)
    root, rest = m.group(1), m.group(2)
    rest = rest.strip()
    qmap = {
        "": "maj", "maj": "maj7", "maj7": "maj7", "M7": "maj7", "Δ": "maj7", "maj9": "maj7",
        "m": "m", "min": "m", "m7": "m7", "-7": "m7", "-": "m", "m9": "m7",
        "m6": "m6", "min6": "m6",
        "7": "7", "9": "7", "13": "7", "7b9": "7", "7#9": "7", "7#11": "7",
        "7b13": "7", "7#5": "7#5", "7b5": "7b5", "7alt": "7alt", "alt": "7alt",
        "7sus4": "7sus", "7sus": "7sus", "sus4": "7sus", "sus": "7sus",
        "6": "6", "add9": "add9",
        "m7b5": "m7b5", "ø": "m7b5", "dim7": "dim7", "o7": "dim7", "°7": "dim7",
        "dim": "dim", "°": "dim",
    }
    quality = "maj7"
    for key in sorted(qmap.keys(), key=len, reverse=True):
        if rest == key or rest.startswith(key):
            quality = qmap[key]
            break
    alt = []
    for token in ["alt", "b9", "#9", "#11", "b13", "#5", "b5", "13", "9", "6"]:
        if token in rest:
            alt.append(token)
    return root, quality, bass, rest, alt


# ---------------------------------------------------------------------------
# 2. 코드/스케일 산출
# ---------------------------------------------------------------------------
def chord_tones(symbol):
    root, quality, bass, rest, alt = chord_parts(symbol)
    q = QUALITIES[quality]
    tones = []
    for iv, deg, label in zip(q["intervals"], q["degrees"], q["labels"]):
        # 라벨은 코드 성질표를 그대로 쓴다 (6도 화음의 6, sus의 4 등)
        tones.append(dict(name=spell(root, iv, deg), interval=label, degree=deg))
    return root, quality, tones


SCALE_DEGREES = {
    "Whole-Half Diminished": [1, 2, 3, 4, 5, 6, 6, 7],
    "Half-Whole Diminished": [1, 2, 3, 3, 4, 5, 6, 7],
    "Major Bebop": [1, 2, 3, 4, 5, 6, 7, 7],
    "Bebop Dominant": [1, 2, 3, 4, 5, 6, 7, 7],
}


def scale_notes(root, scale_name):
    ivs = SCALES[scale_name]
    degs = SCALE_DEGREES.get(scale_name, [1, 2, 3, 4, 5, 6, 7, 8])
    return [spell(root, iv, degs[i] if i < len(degs) else i + 1) for i, iv in enumerate(ivs)]


def guide_tones(symbol):
    """가이드톤 = 3도 + 7도 (트라이어드는 3도 + 5도)"""
    root, quality, bass, rest, alt = chord_parts(symbol)
    q = QUALITIES[quality]
    degs = q.get("degrees", [1, 3, 5, 7])
    i1 = 1
    i2 = 3 if len(q["intervals"]) > 3 else 2
    return [spell(root, q["intervals"][i1], degs[i1]), spell(root, q["intervals"][i2], degs[i2])]


# ---------------------------------------------------------------------------
# 3. All The Things You Are - 36마디
# ---------------------------------------------------------------------------
SECTIONS = [
    dict(code="A1", label="A1", start=1, end=8, key_center="Ab Major",
         note="Ab로 시작해 6마디에서 C 메이저로 전조. 곡의 주제 A."),
    dict(code="A2", label="A2", start=9, end=16, key_center="Eb Major",
         note="Cm7로 시작해 Eb로 확정, 14마디에서 G 메이저로 전조."),
    dict(code="B", label="B", start=17, end=24, key_center="G Major → E Major",
         note="G의 ii-V-I 뒤 F#m7-B7로 E에 도착, 마지막 마디 C7alt가 Fm로 되돌린다."),
    dict(code="C", label="A'", start=25, end=36, key_center="Ab Major",
         note="A1의 재현에 4마디가 더해진 12마디. Dbm7-Cm7-Bo7 라인과 턴어라운드가 백미."),
]

# (마디, 섹션, 키센터, [(코드, 박자)], 분석, 보이싱 힌트)
ATTYA = [
    (1, "A1", "Ab Major", [("Fm7", 4)],
     "36마디의 출발. Ab의 vi7(토닉 마이너)로 시작해 곡의 색을 먼저 정한다. 3도 Ab과 7도 Eb가 가이드톤.",
     "6번줄 루트 Shell (Fm7)"),
    (2, "A1", "Ab Major", [("Bbm7", 4)],
     "Ab의 ii7. 마디 3의 Eb7과 짝을 이뤄 가장 기본적인 ii-V를 만든다.",
     "5번줄 루트 Shell (Bbm7)"),
    (3, "A1", "Ab Major", [("Eb7", 4)],
     "Ab의 V7. b9(E)과 b13(Cb=B) 텐션을 섞으면 다음 Abmaj7의 3도 C로 반음 해결되는 소리가 난다.",
     "6번줄 루트 Drop 3 (Eb7)"),
    (4, "A1", "Ab Major", [("Abmaj7", 4)],
     "Ab 토닉. 1-4마디의 짧은 ii-V-I이 완성된다. 7도 G는 다음 Dbmaj7의 3도 F로 3도 하행.",
     "6번줄 루트 Drop 3 (Abmaj7)"),
    (5, "A1", "Ab Major", [("Dbmaj7", 4)],
     "Ab의 IVmaj7. 리디안 컬러(#11=G)가 자연스러운 자리로, 릭에서 G를 패싱으로 쓰면 세련된다.",
     "5번줄 루트 Drop 2 (Dbmaj7)"),
    (6, "A1", "Ab Major → C Major", [("Dm7", 2), ("G7", 2)],
     "C 메이저의 ii-V. Ab조의 #IV 자리에서 반음 위 Dm7이 나오며 조성이 C로 넘어간다. G7의 3도 B가 다음 Cmaj7의 7도.",
     "5번줄 루트 Shell (Dm7) → 6번줄 루트 Shell (G7)"),
    (7, "A1", "C Major", [("Cmaj7", 4)],
     "C 메이저 도착. A1이 C로 전조를 마친다. 7도 B가 다음 마디까지 유지된다.",
     "5번줄 루트 Drop 2 (Cmaj7)"),
    (8, "A1", "C Major", [("Cmaj7", 4)],
     "C 토닉 유지. 다음 A2의 Cm7(반음 내려간 vi)을 준비한다.",
     "5번줄 루트 Drop 2 (Cmaj7)"),
    (9, "A2", "Eb Major", [("Cm7", 4)],
     "Eb의 vi7. 동시에 Ab의 iii7이기도 해서 Cm7 한 마디가 두 조를 잇는 다리 역할을 한다.",
     "5번줄 루트 Shell (Cm7)"),
    (10, "A2", "Eb Major", [("Fm7", 4)],
     "Eb의 ii7. 마디 9-12는 Eb의 ii-V-I.",
     "6번줄 루트 Shell (Fm7)"),
    (11, "A2", "Eb Major", [("Bb7", 4)],
     "Eb의 V7. b9(Cb=B)을 쓰면 Eb의 3도 G로 반음 해결.",
     "6번줄 루트 Drop 3 (Bb7)"),
    (12, "A2", "Eb Major", [("Ebmaj7", 4)],
     "Eb 토닉 도착. A2의 전조가 확정된다.",
     "6번줄 루트 Drop 3 (Ebmaj7)"),
    (13, "A2", "Eb Major", [("Abmaj7", 4)],
     "Eb의 IVmaj7. 리디안 #11(D)을 릭에서 살리면 좋다.",
     "6번줄 루트 Drop 3 (Abmaj7)"),
    (14, "A2", "Eb Major → G Major", [("Am7", 2), ("D7", 2)],
     "G 메이저의 ii-V. Eb조에서 반음 위 Am7이 나와 G로 전조한다. D7의 3도 F#이 다음 Gmaj7의 7도.",
     "5번줄 루트 Shell (Am7) → 6번줄 루트 Shell (D7)"),
    (15, "A2", "G Major", [("Gmaj7", 4)],
     "G 토닉. A2가 G로 마무리된다.",
     "6번줄 루트 Drop 3 (Gmaj7)"),
    (16, "A2", "G Major", [("Gmaj7", 4)],
     "G 토닉 유지. B 섹션의 Am7로 자연스럽게 이어진다.",
     "6번줄 루트 Drop 3 (Gmaj7)"),
    (17, "B", "G Major", [("Am7", 4)],
     "G의 ii7. B 섹션은 G의 ii-V-I로 시작한다.",
     "5번줄 루트 Shell (Am7)"),
    (18, "B", "G Major", [("D7", 4)],
     "G의 V7. 9도 E를 넣으면 밝은 재즈 사운드.",
     "6번줄 루트 Drop 3 (D7)"),
    (19, "B", "G Major", [("Gmaj7", 4)],
     "G 토닉.",
     "6번줄 루트 Drop 3 (Gmaj7)"),
    (20, "B", "G Major", [("Gmaj7", 4)],
     "G 토닉 유지. 다음 F#m7이 반음 위 E조로 데려간다.",
     "6번줄 루트 Drop 3 (Gmaj7)"),
    (21, "B", "E Major", [("F#m7", 4)],
     "E의 ii7. G에서 반음 위 E로 전조가 시작된다.",
     "5번줄 루트 Shell (F#m7)"),
    (22, "B", "E Major", [("B7", 4)],
     "E의 V7. 3도 D#이 다음 Emaj7의 7도 D#으로 공통음 유지.",
     "6번줄 루트 Drop 3 (B7)"),
    (23, "B", "E Major", [("Emaj7", 4)],
     "E 토닉. 곡에서 가장 밝은 지점. 다음 마디 C7alt로 급전환한다.",
     "6번줄 루트 Drop 3 (Emaj7)"),
    (24, "B", "F minor", [("C7#5", 4)],
     "Fm의 V7alt(#5=b13). E에서 반음 내려온 C7alt가 Fm7로 되돌리는 턴어라운드. b9(Db)·#9(Eb)·#5(Ab) 텐션.",
     "6번줄 루트 Shell (C7alt)"),
    (25, "C", "Ab Major", [("Fm7", 4)],
     "A1의 재현(A'). Ab의 vi7로 돌아와 Fm의 토닉 마이너 사운드.",
     "6번줄 루트 Shell (Fm7)"),
    (26, "C", "Ab Major", [("Bbm7", 4)],
     "Ab의 ii7. 마디 25-28은 Ab의 ii-V-I.",
     "5번줄 루트 Shell (Bbm7)"),
    (27, "C", "Ab Major", [("Eb7", 4)],
     "Ab의 V7.",
     "6번줄 루트 Drop 3 (Eb7)"),
    (28, "C", "Ab Major", [("Abmaj7", 4)],
     "Ab 토닉.",
     "6번줄 루트 Drop 3 (Abmaj7)"),
    (29, "C", "Ab Major", [("Dbmaj7", 4)],
     "Ab의 IVmaj7. 여기서부터 4마디짜리 하행 크로매틱 라인이 시작된다.",
     "5번줄 루트 Drop 2 (Dbmaj7)"),
    (30, "C", "Ab Major", [("Dbm7", 4)],
     "IVmaj7이 IVm7으로 반음 내려온다. 같은 자리에서 Gb7(Ab의 bVII7, C7의 트라이톤 대리)으로 대체 연주되기도 한다.",
     "5번줄 루트 Shell (Dbm7)"),
    (31, "C", "Ab Major", [("Cm7", 4)],
     "Ab의 iii7. Dbm7 → Cm7 반음 하행으로 라인이 이어진다.",
     "5번줄 루트 Shell (Cm7)"),
    (32, "C", "Ab Major", [("Bdim7", 4)],
     "Cm7과 Bbm7 사이를 지나는 패싱 디미니시드. 근음 없는 G7b9(3도 B, 5도 D, 7도 F, b9 Ab)으로 이해하면 쉽다.",
     "4번줄 루트 (Bdim7)"),
    (33, "C", "Ab Major", [("Bbm7", 4)],
     "Ab의 ii7. 디미니시드가 ii로 해결된다.",
     "5번줄 루트 Shell (Bbm7)"),
    (34, "C", "Ab Major", [("Eb7", 4)],
     "Ab의 V7. 마지막 ii-V의 도미넌트.",
     "6번줄 루트 Drop 3 (Eb7)"),
    (35, "C", "Ab Major", [("Abmaj7", 4)],
     "Ab 토닉. 마지막 마디의 턴어라운드를 준비한다.",
     "6번줄 루트 Drop 3 (Abmaj7)"),
    (36, "C", "Ab Major", [("G7alt", 4)],
     "턴어라운드. G7alt는 Cm7(vi)의 V7alt, C7alt로 보면 Fm7(i)의 V7alt가 되어 처음 마디로 되돌린다. b9(Ab)·#9(Bb)·#5(Eb) 사용.",
     "6번줄 루트 Shell (G7alt)"),
]

# 대체 코드(같은 마디에서 자주 쓰이는 변형)
ALT_CHORDS = {
    24: [("C7alt", "C7#5와 같은 자리. #5 대신 b9/#9를 강조한 표기.")],
    30: [("Gb7", "Dbm7 대신 쓰이는 bVII7. C7의 트라이톤 대리로 Abmaj7에 해결.")],
    36: [("C7alt", "G7alt 대신 쓰이는 표기. Fm7(다음 코러스 첫 마디)로 직접 해결.")],
}

ROMAN = {
    ("A1", "Fm7"): ("vi7", "토닉 마이너"),
    ("A1", "Bbm7"): ("ii7", "서브도미넌트"),
    ("A1", "Eb7"): ("V7", "도미넌트"),
    ("A1", "Abmaj7"): ("Imaj7", "토닉"),
    ("A1", "Dbmaj7"): ("IVmaj7", "서브도미넌트"),
    ("A1", "Dm7"): ("ii7 (→C)", "세컨더리 ii7"),
    ("A1", "G7"): ("V7 (→C)", "세컨더리 도미넌트"),
    ("A1", "Cmaj7"): ("Imaj7 (C)", "새 토닉"),
    ("A2", "Cm7"): ("vi7 (Eb) / iii7 (Ab)", "토닉 마이너·중간 다리"),
    ("A2", "Fm7"): ("ii7 (Eb)", "서브도미넌트"),
    ("A2", "Bb7"): ("V7 (Eb)", "도미넌트"),
    ("A2", "Ebmaj7"): ("Imaj7 (Eb)", "새 토닉"),
    ("A2", "Abmaj7"): ("IVmaj7 (Eb)", "서브도미넌트"),
    ("A2", "Am7"): ("ii7 (→G)", "세컨더리 ii7"),
    ("A2", "D7"): ("V7 (→G)", "세컨더리 도미넌트"),
    ("A2", "Gmaj7"): ("Imaj7 (G)", "새 토닉"),
    ("B", "Am7"): ("ii7 (G)", "서브도미넌트"),
    ("B", "D7"): ("V7 (G)", "도미넌트"),
    ("B", "Gmaj7"): ("Imaj7 (G)", "토닉"),
    ("B", "F#m7"): ("ii7 (→E)", "세컨더리 ii7"),
    ("B", "B7"): ("V7 (→E)", "세컨더리 도미넌트"),
    ("B", "Emaj7"): ("Imaj7 (E)", "새 토닉"),
    ("B", "C7#5"): ("V7alt (Fm)", "턴어라운드 도미넌트"),
    ("C", "Fm7"): ("vi7", "토닉 마이너"),
    ("C", "Bbm7"): ("ii7", "서브도미넌트"),
    ("C", "Eb7"): ("V7", "도미넌트"),
    ("C", "Abmaj7"): ("Imaj7", "토닉"),
    ("C", "Dbmaj7"): ("IVmaj7", "서브도미넌트"),
    ("C", "Dbm7"): ("IVm7", "서브도미넌트 마이너"),
    ("C", "Cm7"): ("iii7", "토닉 대리"),
    ("C", "Bdim7"): ("bIII°7 / vii°7 (Cm)", "패싱 디미니시드"),
    ("C", "G7alt"): ("V7alt (Cm)", "턴어라운드 도미넌트"),
}

SCALE_CHOICE = {
    "m7": ("Dorian", "Aeolian / Minor Pentatonic + 9"),
    "7": ("Mixolydian", "Lydian Dominant / Bebop Dominant"),
    "maj7": ("Ionian", "Lydian"),
    "dim7": ("Whole-Half Diminished", "Half-Whole Diminished"),
    "m7b5": ("Locrian", "Locrian #2"),
    "7alt": ("Altered", "Half-Whole Diminished"),
    "7#5": ("Altered", "Whole Tone"),
}


def build_measures():
    measures = []
    for no, section, key, chords, analysis, hint in ATTYA:
        m = OrderedDict()
        m["number"] = no
        m["section"] = section
        m["key_center"] = key
        m["analysis"] = analysis
        m["voicing_hint"] = hint
        chord_list = []
        for symbol, beats in chords:
            root, quality, tones = chord_tones(symbol)
            scale_name, scale_alt = SCALE_CHOICE[quality]
            roman, fn = ROMAN.get((section, symbol), ("", ""))
            if section == "A2" and symbol == "Gmaj7":
                roman, fn = ("Imaj7 (G)", "새 토닉")
            chord_list.append(OrderedDict([
                ("symbol", symbol),
                ("beat", 0.0),
                ("beats", beats),
                ("root", root),
                ("quality", quality),
                ("roman", roman),
                ("function_label", fn),
                ("scale", scale_name),
                ("scale_alt", scale_alt),
                ("scale_notes", scale_notes(root, scale_name)),
                ("guide_tones", guide_tones(symbol)),
                ("chord_tones", [t["name"] + "(" + t["interval"] + ")" for t in tones]),
            ]))
        # beat 위치 계산 (앞 코드의 박자 누적)
        acc = 0.0
        for c in chord_list:
            c["beat"] = acc
            acc += c["beats"]
        m["chords"] = chord_list
        m["chords_text"] = " / ".join(c[0] for c in chords)
        m["alternatives"] = [dict(symbol=s, note=n) for s, n in ALT_CHORDS.get(no, [])]
        measures.append(m)
    return measures


# ---------------------------------------------------------------------------
# 4. 릭 정의  (음이름 + 길이(박). 코드 구간은 beat 위치로 자동 배정)
# ---------------------------------------------------------------------------
from licks_data import LICKS  # 릭 원본 데이터 (tools/licks_data.py)

# ---------------------------------------------------------------------------
# 5. 운지(fingering) 계산 + 탭 생성
# ---------------------------------------------------------------------------
def pitch_candidates(pitch, lo, hi):
    out = []
    for s, o in OPEN_STRINGS.items():
        f = pitch - o
        if 0 <= f <= 15:
            out.append((s, f, lo <= f <= hi))
    return out


def render_tab(placed, beats):
    """placed: [(beat, string, fret), ...] / beats: 총 길이 -> 6줄 ASCII 탭"""
    cells = int(round(max(beats, 0.5) * 2))  # 8분음표 칸
    width = cells * 3 + 1
    grid = {s: ["-"] * width for s in OPEN_STRINGS}
    for beat, s, f in placed:
        pos = int(round(beat * 2)) * 3
        text = str(f)
        for i, ch in enumerate(text):
            if pos + i < width:
                grid[s][pos + i] = ch
    lines = []
    for s in [1, 2, 3, 4, 5, 6]:
        lines.append(STRING_NAME[s] + "|" + "".join(grid[s]) + "|")
    return "\n".join(lines)


def total_chart_beats(lk):
    note_total = sum(d for p, d in lk["notes"] if p != "-")
    return max(sum(lk["chord_beats"]), note_total)


INTERVAL_ROLE = {
    "R": ("루트", "root"),
    "b3": ("단3도", "chord"),
    "3": ("장3도 (가이드톤)", "guide"),
    "5": ("완전5도", "chord"),
    "b7": ("단7도 (가이드톤)", "guide"),
    "7": ("장7도 (가이드톤)", "guide"),
    "bb7": ("감7도", "chord"),
    "b7": ("단7도 (가이드톤)", "guide"),
    "9": ("9도 (텐션)", "tension"),
    "b9": ("b9 (얼터드)", "altered"),
    "#9": ("#9 (얼터드)", "altered"),
    "11": ("11도 (텐션)", "tension"),
    "#11": ("#11 (텐션)", "tension"),
    "13": ("13도 (텐션)", "tension"),
    "b13": ("b13 (얼터드)", "altered"),
    "b5": ("b5 (얼터드)", "altered"),
    "#5": ("#5 (얼터드)", "altered"),
}

# 코드톤이 아닌 반음 위치의 기본 라벨
TENSION_LABELS = {1: "b9", 2: "9", 3: "#9", 5: "11", 6: "#11", 8: "b13", 9: "13", 10: "b7"}

# 코드 성질별로 '텐션(어울리는 음)'으로 인정되는 음정
FAMILY_TENSIONS = {
    "dominant": {1: "b9", 2: "9", 3: "#9", 5: "11", 6: "#11", 8: "b13", 9: "13"},
    "major": {2: "9", 5: "11", 6: "#11", 9: "13"},
    "minor": {2: "9", 5: "11", 9: "13"},
    "diminished": {2: "9", 5: "11", 9: "13"},
    "half-diminished": {1: "b9", 2: "9", 5: "11", 8: "b13", 9: "13"},
}


def analyze_note(pitch_name, chord_symbol, beat, prev_pitch, next_pitch, scale_override=None):
    croot, quality, tones = chord_tones(chord_symbol)
    q = QUALITIES[quality]
    pc = note_pc(pitch_name) % 12
    root_pc = note_pc(croot) % 12
    semis = (pc - root_pc) % 12
    scale_name = scale_override or q["scale"]
    scale_pcs = set((root_pc + x) % 12 for x in SCALES.get(scale_name, q["scale_intervals"]))
    chord_map = dict(zip(q["intervals"], q["labels"]))
    tensions = FAMILY_TENSIONS.get(q["family"], {})
    # 1) 코드톤인가? / 2) 그 코드 성질이 텐션으로 인정하는 음인가?
    if semis in chord_map:
        label = chord_map[semis]
        source = "chord"
    elif semis in tensions:
        label = tensions[semis]
        source = "tension"
    elif pc in scale_pcs:
        label = TENSION_LABELS.get(semis, "chromatic")
        source = "scale"
    else:
        label = "chromatic"
        source = "outside"
    chromatic = (source == "outside")
    name_kr, kind = INTERVAL_ROLE.get(label, (label, "tension"))
    if source == "scale":
        kind = "passing"
        name_kr = label + " (스케일 패싱)"
    if source == "outside":
        kind = "chromatic"
        name_kr = "크로매틱 어프로치"
    # 해설 자동 생성
    if kind == "guide":
        auto = chord_symbol + "의 " + ("3도" if label == "3" else "7도") + " 가이드톤."
    elif kind == "root":
        auto = chord_symbol + "의 루트."
    elif kind == "tension":
        auto = chord_symbol + "의 " + label + " 텐션."
    elif kind == "altered":
        auto = chord_symbol + "의 " + label + " 얼터드 텐션."
    elif kind == "chromatic":
        auto = "코드 스케일 밖의 크로매틱 패싱."
    elif kind == "passing":
        auto = chord_symbol + " 위 스케일 내 패싱 노트."
    else:
        auto = chord_symbol + "의 " + label + "."
    if prev_pitch is not None:
        d = note_midi(pitch_name) - note_midi(prev_pitch)
        if abs(d) == 1:
            auto += (" 반음 상행." if d > 0 else " 반음 하행.")
    return label, name_kr, kind, auto, chromatic


def build_licks():
    licks = []
    for idx, lk in enumerate(LICKS, start=1):
        # 쉼표("-")를 제외한 실제 음만으로 운지 계산
        sounding = [(p, d) for p, d in lk["notes"] if p != "-"]
        pitches = [p for p, d in sounding]
        durs = [d for p, d in sounding]
        total_beats = sum(lk["chord_beats"])
        midis = midis_in_order(pitches)
        # 여러 포지션 창을 시도해 '손이 가장 적게 벌어지는' 배치를 선택
        best = None
        for width in (3, 4, 5, 6):
            for lo in range(0, 14):
                fretted = assign_fretting(midis, lo, lo + width)
                if fretted is None:
                    continue
                span = max(f for s, f in fretted) - min(f for s, f in fretted)
                mean_f = sum(f for s, f in fretted) / float(len(fretted))
                cost = span * 10 + mean_f * 0.4 - 0.3 * len(set(s for s, f in fretted))
                if best is None or cost < best[0]:
                    best = (cost, fretted)
        assert best, lk["slug"]
        _, fretted = best
        hi = max(f for s, f in fretted)
        lo_used = min(f for s, f in fretted)
        # 코드 배정
        chord_of_beat = []
        acc = 0
        for ch, b in zip(lk["chords"], lk["chord_beats"]):
            chord_of_beat.append((acc, acc + b, ch))
            acc += b

        def chord_at(beat):
            for a, b, ch in chord_of_beat:
                if a <= beat < b:
                    return ch
            return lk["chords"][-1]

        notes = []
        placed = []
        beat = 0.0
        low_fret = min(f for s, f in fretted)
        overrides = lk.get("scale_overrides", {})
        chromatic_ok = set(lk.get("chromatic_ok", []))
        chromatic_found = []
        fret_i = 0
        note_no = 0
        all_notes = lk["notes"]
        for i, (pname, dur) in enumerate(all_notes):
            if pname == "-":
                beat += dur
                continue
            s, f = fretted[fret_i]
            fret_i += 1
            note_no += 1
            prev_p = next((p for p, d in reversed(all_notes[:i]) if p != "-"), None)
            next_p = next((p for p, d in all_notes[i + 1:] if p != "-"), None)
            ch = chord_at(beat)
            label, name_kr, kind, auto, is_chromatic = analyze_note(
                pname, ch, beat, prev_p, next_p, overrides.get(ch))
            if is_chromatic and i not in chromatic_ok:
                chromatic_found.append((i, pname, ch))
            comment = lk["comments"].get(i, auto)
            notes.append(OrderedDict([
                ("index", note_no),
                ("string", s),
                ("fret", f),
                ("note", pname),
                ("note_name", re.sub(r"-?\d", "", pname)),
                ("octave", int(re.search(r"-?\d", pname).group(0))),
                ("midi", note_midi(pname)),
                ("freq", round(440.0 * 2 ** ((note_midi(pname) - 69) / 12.0), 2)),
                ("beat", round(beat, 2)),
                ("dur", dur),
                ("chord", ch),
                ("interval", label),
                ("interval_kr", name_kr),
                ("role", kind),
                ("intentional_chromatic", bool(is_chromatic and i in chromatic_ok)),
                ("comment", comment),
                ("finger", max(1, min(4, f - low_fret + 1))),
            ]))
            placed.append((beat, s, f))
            beat += dur
        licks.append(OrderedDict([
            ("id", idx),
            ("slug", lk["slug"]),
            ("title", lk["title"]),
            ("pattern", lk["pattern"]),
            ("progression", lk["progression"]),
            ("key_center", lk["key_center"]),
            ("difficulty", lk["difficulty"]),
            ("tempo_bpm", lk["tempo"]),
            ("position", "%d–%d프렛" % (lo_used, hi) if hi > lo_used else "%d프렛" % hi),
            ("position_min", lo_used),
            ("position_max", hi),
            ("beats", total_beats),
            ("measures", lk["measures"]),
            ("description", lk["description"]),
            ("tips", lk["tips"]),
            ("tab", render_tab(placed, total_chart_beats(lk))),
            ("notes", notes),
            ("chromatic_notes", [dict(index=i + 1, note=n, chord=c) for i, n, c in chromatic_found]),
        ]))
    return licks


# ---------------------------------------------------------------------------
# 6. 보이싱 라이브러리 (Drop2 / Drop3 / Shell) + 운지번호
# ---------------------------------------------------------------------------
HEEL = {
    "maj7": dict(symbol_suffix="maj7"),
    "m7": dict(symbol_suffix="m7"),
    "7": dict(symbol_suffix="7"),
    "m7b5": dict(symbol_suffix="m7b5"),
    "dim7": dict(symbol_suffix="dim7"),
    "7alt": dict(symbol_suffix="7alt"),
}


VOICING_PCS = {"7alt": [0, 4, 8, 10]}


def chord_pcs(quality):
    if quality in VOICING_PCS:
        return [x % 12 for x in VOICING_PCS[quality]]
    return [x % 12 for x in QUALITIES[quality]["intervals"]]


def voice_shapes(quality):
    """해당 코드 성질의 보이싱 후보를 계산해 (줄집합, 프렛오프셋, 패밀리) 형태로 반환"""
    pcs = chord_pcs(quality)
    families = [
        ("drop3", [6, 4, 3, 2], 6),
        ("drop3", [5, 3, 2, 1], 5),
        ("drop2", [5, 4, 3, 2], 5),
        ("drop2", [4, 3, 2, 1], 4),
        ("shell", [6, 4, 3], 6),
        ("shell", [5, 3, 2], 5),
    ]
    out = []
    for fam, strings, root_string in families:
        n = len(strings)
        results = []
        # 각 줄에 코드톤(또는 3/7) 배정: 완전탐색
        tones = pcs
        def rec(i, assign):
            if i == n:
                frets = []
                for s, pc in zip(strings, assign):
                    o = OPEN_STRINGS[s]
                    found = None
                    for f in range(0, 13):
                        if (o + f) % 12 == pc:
                            found = f
                            break
                    frets.append(found)
                if any(f is None for f in frets):
                    return
                if min(frets) < 0 or max(frets) > 12:
                    return
                span = max(frets) - min(frets)
                # 루트가 가장 낮은 줄(=첫 줄)에 있어야 함
                if assign[0] != pcs[0]:
                    return
                # 4화음: 서로 다른 음 4개
                if len(set(assign)) < n:
                    return
                # 3화음 shell: 루트+3도+7도
                if fam == "shell":
                    if set(assign) - {pcs[0], pcs[1], pcs[3]}:
                        return
                # 성부 간격: 위성부가 아래성부보다 낮으면 안 됨
                pitches = [OPEN_STRINGS[s] + f for s, f in zip(strings, frets)]
                if pitches != sorted(pitches):
                    return
                results.append((span, max(frets), frets, assign, pitches))
                return
            for pc in tones:
                rec(i + 1, assign + [pc])
        rec(0, [])
        if not results:
            continue
        results.sort(key=lambda r: (r[0], r[1]))
        span, mx, frets, assign, pitches = results[0]
        if span > 5:
            continue
        out.append(dict(family=fam, strings=list(strings), root_string=root_string,
                        frets=frets, tones=assign, pitches=pitches, span=span))
    # 패밀리별로 가장 좋은 것 1개씩
    best = {}
    for o in out:
        key = o["family"] + str(o["root_string"])
        if key not in best or (o["span"], max(o["frets"])) < (best[key]["span"], max(best[key]["frets"])):
            best[key] = o
    return list(best.values())


def finger_for(frets, strings):
    """프렛 배치에서 권장 손가락 번호 추정 (1=검지 2=중지 3=약지 4=소지)"""
    uniq = sorted(set(f for f in frets if f > 0))
    if not uniq:
        return [1] * len(frets)
    if len(uniq) == 1:
        return [1 if f > 0 else 0 for f in frets]
    order = list(zip(frets, strings))
    mapping = {}
    if len(uniq) == 2:
        mapping[uniq[0]] = 1
        mapping[uniq[1]] = 3
    elif len(uniq) == 3:
        mapping[uniq[0]] = 1
        mapping[uniq[1]] = 2
        mapping[uniq[2]] = 4
    else:
        for i, f in enumerate(uniq[:4]):
            mapping[f] = i + 1
    fingers = []
    seen_at_fret = {}
    for f, s in order:
        if f == 0:
            fingers.append(0)
            continue
        base = mapping[f]
        seen_at_fret[f] = seen_at_fret.get(f, 0) + 1
        if f != uniq[0] and seen_at_fret[f] > 1 and base == 3:
            base = 3 if seen_at_fret[f] == 1 else 4
        fingers.append(base)
    return fingers


def build_voicings():
    lib = OrderedDict()
    names = {"drop3": "Drop 3", "drop2": "Drop 2", "shell": "Shell"}
    for quality in ["maj7", "m7", "7", "7alt", "m7b5", "dim7"]:
        shapes = voice_shapes(quality)
        entry = []
        for sh in shapes:
            fam = sh["family"]
            label = names[fam] + " (" + str(sh["root_string"]) + "번줄 루트)"
            entry.append(OrderedDict([
                ("quality", quality),
                ("family", fam),
                ("label", label),
                ("strings", sh["strings"]),
                ("root_string", sh["root_string"]),
                ("fret_offsets", [f - sh["frets"][0] for f in sh["frets"]]),
                ("base_frets", sh["frets"]),
                ("tones", sh["tones"]),
                ("fingers", finger_for(sh["frets"], sh["strings"])),
                ("span", sh["span"]),
            ]))
        lib[quality] = entry
    return lib


def voicing_for_chord(symbol, lib):
    """실제 코드 심볼에 대한 보이싱 목록 (루트 프렛 계산 포함)"""
    root, quality, bass, rest, alt = chord_parts(symbol)
    if quality not in lib:
        quality = "7" if "7" in rest else quality
    shapes = lib.get(quality, [])
    root_pc = note_pc(root)
    out = []
    for sh in shapes:
        root_string = sh["root_string"]
        root_fret = (root_pc - OPEN_STRINGS[root_string]) % 12
        frets = [root_fret + off for off in sh["fret_offsets"]]
        if min(frets) < 0:
            frets = [f + 12 for f in frets]
        while max(frets) > 15:
            frets = [f - 12 for f in frets]
        if min(frets) < 0 or max(frets) > 15:
            continue
        names = []
        for s, f in zip(sh["strings"], frets):
            midi = OPEN_STRINGS[s] + f
            names.append(PC_SHARP[midi % 12])
        out.append(OrderedDict([
            ("chord", symbol),
            ("quality", quality),
            ("label", sh["label"]),
            ("family", sh["family"]),
            ("strings", sh["strings"]),
            ("frets", frets),
            ("fingers", sh["fingers"]),
            ("notes", names),
            ("root_string", root_string),
        ]))
    return out


# ---------------------------------------------------------------------------
# 7. 출력
# ---------------------------------------------------------------------------
SONG = OrderedDict([
    ("id", 1),
    ("slug", "all-the-things-you-are"),
    ("title", "All The Things You Are"),
    ("composer", "Jerome Kern"),
    ("lyricist", "Oscar Hammerstein II"),
    ("original_key", "Ab Major"),
    ("tempo_bpm", 160),
    ("meter", "4/4"),
    ("song_form", "36마디 · A1(8) - A2(8) - B(8) - C/A'(12)"),
    ("difficulty", "중급 (Intermediate)"),
    ("tags", "jazz standard, bebop, ii-V-I, modulation, Jerome Kern"),
    ("description", "1939년 뮤지컬 《Very Warm for May》의 곡. 36마디 동안 Ab→C→Eb→G→E→Ab로 계속 전조하며, "
                    "거의 모든 마디가 ii-V-I로 이루어진 재즈 스탠다드의 교과서. 재즈 기타 코드/릭 학습의 첫 곡으로 가장 적합하다."),
])


def build_targets():
    measures = build_measures()
    licks = build_licks()
    voicings = build_voicings()
    return measures, licks, voicings


def midis_in_order(pitches):
    return [note_midi(p) for p in pitches]


def assign_fretting(pitches, lo, hi):
    """MIDI 음높이 열 -> 손가락 이동이 최소인 (줄, 프렛) 배치 (DP)"""
    layers = []
    for p in pitches:
        cands = pitch_candidates(p, lo, hi)
        if not cands:
            cands = pitch_candidates(p, 0, 17)
        if not cands:
            return None
        layers.append(cands)
    prev = {}
    for (s, f, inwin) in layers[0]:
        cost = (0 if inwin else 12) + 0.15 * abs(f - (lo + hi) / 2.0)
        prev[(s, f)] = (cost, [(s, f)])
    for li in range(1, len(layers)):
        cur = {}
        for (s, f, inwin) in layers[li]:
            best = None
            for (ps, pf), (pc, path) in prev.items():
                c = pc + 1.6 * abs(f - pf) + 1.2 * max(0, abs(s - ps) - 1) + 0.4 * abs(s - ps)
                if not inwin:
                    c += 12
                if f == 0 and pf > 3:
                    c += 6
                if best is None or c < best[0]:
                    best = (c, path + [(s, f)])
            cur[(s, f)] = best
        prev = cur
    return min(prev.values(), key=lambda v: v[0])[1]


def sql_escape(text):
    if text is None:
        return "NULL"
    return "'" + str(text).replace("\\", "\\\\").replace("'", "''") + "'"


def build_seed_sql(measures, licks, voicings):
    L = []
    L.append("-- =====================================================================")
    L.append("-- All The Things You Are - 초기 데이터 (자동 생성: tools/generate_data.py)")
    L.append("-- phpMyAdmin > 가져오기(Import)에서 이 파일을 실행하세요.")
    L.append("-- schema.sql을 먼저 실행해야 합니다.")
    L.append("-- =====================================================================")
    L.append("SET NAMES utf8mb4;")
    L.append("SET FOREIGN_KEY_CHECKS = 0;")
    L.append("")
    L.append("USE jazz_guitar_db;")
    L.append("")
    L.append("-- 기존 시드 데이터 정리 (직접 추가한 데이터는 is_seed=0 이라 유지됩니다)")
    L.append("DELETE ml FROM measure_licks ml JOIN licks l ON l.id = ml.lick_id WHERE l.is_seed = 1;")
    L.append("DELETE FROM licks WHERE is_seed = 1;")
    L.append("DELETE FROM chords WHERE measure_id IN (SELECT id FROM measures WHERE song_id IN (SELECT id FROM songs WHERE is_seed = 1));")
    L.append("DELETE FROM measures WHERE song_id IN (SELECT id FROM songs WHERE is_seed = 1);")
    L.append("DELETE FROM sections WHERE song_id IN (SELECT id FROM songs WHERE is_seed = 1);")
    L.append("DELETE FROM songs WHERE is_seed = 1;")
    L.append("")
    L.append("-- ---------------------------------------------------------------------")
    L.append("-- 곡")
    L.append("-- ---------------------------------------------------------------------")
    L.append("INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES")
    L.append("(1, %s, %s, %s, %s, %s, %d, %s, %s, %s, %s, %s, 1);" % (
        sql_escape(SONG["slug"]), sql_escape(SONG["title"]), sql_escape(SONG["composer"]),
        sql_escape(SONG["lyricist"]), sql_escape(SONG["original_key"]), SONG["tempo_bpm"],
        sql_escape(SONG["meter"]), sql_escape(SONG["song_form"]), sql_escape(SONG["difficulty"]),
        sql_escape(SONG["tags"]), sql_escape(SONG["description"])))
    L.append("")
    L.append("-- ---------------------------------------------------------------------")
    L.append("-- 섹션")
    L.append("-- ---------------------------------------------------------------------")
    L.append("INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES")
    rows = []
    for i, s in enumerate(SECTIONS):
        rows.append("(1, %s, %s, %d, %d, %s, %s, %d)" % (
            sql_escape(s["code"]), sql_escape(s["label"]), s["start"], s["end"],
            sql_escape(s["key_center"]), sql_escape(s["note"]), i + 1))
    L.append(",\n".join(rows) + ";")
    L.append("")
    L.append("-- ---------------------------------------------------------------------")
    L.append("-- 마디")
    L.append("-- ---------------------------------------------------------------------")
    L.append("INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES")
    rows = []
    for i, m in enumerate(measures, start=1):
        rows.append("(%d, 1, %d, %s, %s, %s, %s, %s)" % (
            m["number"], m["number"], sql_escape(m["section"]), sql_escape(m["key_center"]),
            sql_escape(m["chords_text"]), sql_escape(m["analysis"]), sql_escape(m["voicing_hint"])))
    L.append(",\n".join(rows) + ";")
    L.append("")
    L.append("-- ---------------------------------------------------------------------")
    L.append("-- 마디별 코드 (화성 분석 포함)")
    L.append("-- ---------------------------------------------------------------------")
    L.append("INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES")
    rows = []
    for m in measures:
        for c in m["chords"]:
            rows.append("(%d, %.1f, %.1f, %s, %s, %s, %s, %s, %s, %s, %s, %s)" % (
                m["number"], c["beat"], c["beats"], sql_escape(c["symbol"]), sql_escape(c["root"]),
                sql_escape(c["quality"]), sql_escape(c["roman"]), sql_escape(c["function_label"]),
                sql_escape(c["scale"]), sql_escape(c["scale_alt"]),
                sql_escape(" / ".join(c["guide_tones"])), sql_escape(", ".join(c["scale_notes"]))))
    L.append(",\n".join(rows) + ";")
    L.append("")
    L.append("-- ---------------------------------------------------------------------")
    L.append("-- 릭")
    L.append("-- ---------------------------------------------------------------------")
    L.append("INSERT INTO licks (id, slug, title, pattern, progression, key_center, difficulty, position_desc, tempo_bpm, beats, tab_text, notes_json, description, tips, is_seed) VALUES")
    rows = []
    for lk in licks:
        notes_json = json.dumps(lk["notes"], ensure_ascii=False)
        rows.append("(%d, %s, %s, %s, %s, %s, %s, %s, %d, %.1f, %s, %s, %s, %s, 1)" % (
            lk["id"], sql_escape(lk["slug"]), sql_escape(lk["title"]), sql_escape(lk["pattern"]),
            sql_escape(lk["progression"]), sql_escape(lk["key_center"]), sql_escape(lk["difficulty"]),
            sql_escape(lk["position"]), lk["tempo_bpm"], lk["beats"], sql_escape(lk["tab"]),
            sql_escape(notes_json), sql_escape(lk["description"]), sql_escape(lk["tips"])))
    L.append(",\n".join(rows) + ";")
    L.append("")
    L.append("-- ---------------------------------------------------------------------")
    L.append("-- 마디 <-> 릭 연결")
    L.append("-- ---------------------------------------------------------------------")
    L.append("INSERT INTO measure_licks (measure_id, lick_id, note) VALUES")
    rows = []
    seen = set()
    for lk in licks:
        for mn in lk["measures"]:
            key = (mn, lk["id"])
            if key in seen:
                continue
            seen.add(key)
            rows.append("(%d, %d, %s)" % (mn, lk["id"], sql_escape(lk["pattern"])))
    L.append(",\n".join(rows) + ";")
    L.append("")
    L.append("SET FOREIGN_KEY_CHECKS = 1;")
    L.append("")
    return "\n".join(L)


def build_check(measures, licks, voicings):
    """생성 데이터 자체 검증 리포트"""
    problems = []
    for lk in licks:
        for n in lk["notes"]:
            midi = OPEN_STRINGS[n["string"]] + n["fret"]
            if midi != n["midi"]:
                problems.append("%s #%d: string/fret(%d/%d) != %s" % (
                    lk["slug"], n["index"], n["string"], n["fret"], n["note"]))
        span = lk["position_max"] - lk["position_min"]
        if span > 5:
            problems.append("%s: span %d too wide" % (lk["slug"], span))
        for n in lk["notes"]:
            if n["role"] == "chromatic" and not n.get("intentional_chromatic"):
                problems.append("%s #%d %s over %s: %s" % (
                    lk["slug"], n["index"], n["note"], n["chord"], n["interval"]))
    for q, shapes in voicings.items():
        for sh in shapes:
            pcs = set((OPEN_STRINGS[s] + f) % 12 for s, f in zip(sh["strings"], sh["base_frets"]))
            want = set(chord_pcs(q))
            if sh["family"] == "shell":
                want = {chord_pcs(q)[0], chord_pcs(q)[1], chord_pcs(q)[3]}
            if pcs != want:
                problems.append("voicing %s %s: %s != %s" % (q, sh["label"], sorted(pcs), sorted(want)))
    return problems


def main():
    check_only = "--check" in sys.argv
    measures, licks, voicings = build_targets()
    problems = build_check(measures, licks, voicings)
    print("measures: %d, licks: %d, voicing families: %d" % (len(measures), len(licks), sum(len(v) for v in voicings.values())))
    if problems:
        print("검증 경고 %d건:" % len(problems))
        for p in problems:
            print("  -", p)
    else:
        print("검증 통과: 모든 음이 줄/프렛과 일치하고, 포지션 폭과 보이싱 구성음이 정확합니다.")
    if check_only:
        return

    data_dir = os.path.join(BASE, "data")
    os.makedirs(data_dir, exist_ok=True)
    attya = OrderedDict([("song", SONG), ("sections", SECTIONS), ("measures", measures)])
    with open(os.path.join(data_dir, "attya.json"), "w", encoding="utf-8") as f:
        json.dump(attya, f, ensure_ascii=False, indent=1)
    with open(os.path.join(data_dir, "licks.json"), "w", encoding="utf-8") as f:
        json.dump(OrderedDict([("licks", licks)]), f, ensure_ascii=False, indent=1)
    with open(os.path.join(data_dir, "voicings.json"), "w", encoding="utf-8") as f:
        json.dump(OrderedDict([("voicings", voicings)]), f, ensure_ascii=False, indent=1)
    sql_dir = os.path.join(BASE, "sql")
    os.makedirs(sql_dir, exist_ok=True)
    with open(os.path.join(sql_dir, "seed_attya.sql"), "w", encoding="utf-8") as f:
        f.write(build_seed_sql(measures, licks, voicings))
    print("생성 완료: data/*.json, sql/seed_attya.sql")


if __name__ == "__main__":
    main()
