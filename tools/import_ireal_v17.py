#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
재즈 스탠다드 v17 (35곡 → 65곡) 데이터 생성기

출처: iReal Pro 커뮤니티 차트를 JSON으로 옮긴 공개 코퍼스
      https://github.com/mikeoliphant/JazzStandards  (JazzStandards.json)
      → 마디(|)·박(,) 단위 코드가 그대로 들어 있어 그루브/베이스/컴핑 검증에 쓸 수 있다.

이 스크립트는 위 JSON에서 30곡을 뽑아
  tools/standards_data_v17.py  (MORE_SONGS, MORE_KEY_PLANS)
를 만든다. 생성된 모듈은 원본 JSON 없이도 빌드되도록 차트를 리터럴로 담는다.

실행: python3 tools/import_ireal_v17.py [JazzStandards.json 경로]
"""
import json
import os
import re
import sys

BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = sys.argv[1] if len(sys.argv) > 1 else "/workspace/work/ireal/JazzStandards.json"
OUT = os.path.join(BASE, "tools", "standards_data_v17.py")

NOTE = r"[A-G][#b]?"


APPRULES = [
    ('m7b5', 'm7b5'), ('ø', 'm7b5'), ('half-dim', 'm7b5'),
    ('dim7', 'dim7'), ('o7', 'dim7'), ('°7', 'dim7'),
    ('7alt', '7alt'), ('alt', '7alt'),
    ('7#5', '7#5'), ('7+5', '7#5'), ('aug7', '7#5'),
    ('maj9', 'maj7'), ('maj7', 'maj7'), ('ma7', 'maj7'), ('Δ7', 'maj7'), ('Δ', 'maj7'), ('M7', 'maj7'),
    ('maj', 'maj'),
    ('min7', 'm7'), ('m7', 'm7'), ('-7', 'm7'), ('m9', 'm7'),
    ('min6', 'm6'), ('m6', 'm6'),
    ('add9', 'add9'),
    ('7sus4', '7sus'), ('7sus', '7sus'), ('sus4', '7sus'), ('sus2', '7sus'), ('sus', '7sus'),
    ('7b5', '7b5'),
    ('dim', 'dim'), ('°', 'dim'),
    ('min', 'm'), ('m', 'm'), ('-', 'm'),
    ('13', '7'), ('11', '7'), ('9', '7'), ('7', '7'),
    ('6', '6'),
    ('', 'maj'),
]


def app_quality(rest):
    """assets/js/theory.js parseChord 와 같은 규칙으로 품질 추정."""
    low = rest.lower()
    for needle, q in APPRULES:
        if (low == '' if needle == '' else low.startswith(needle)):
            return q
    return 'maj7'


def norm_chord(sym):
    """앱의 parseChord 가 정확히 읽는 표기로 정규화."""
    s = str(sym).strip()
    if not s:
        return s
    s = re.sub(r"\([^)]*\)", "", s).strip()      # 괄호 대체코드는 주 코드만
    if not s:
        return s
    bass = None
    m = re.match(r"^(.*?)/(" + NOTE + r")$", s)
    if m:
        s, bass = m.group(1).strip(), m.group(2)
    m = re.match(r"^(" + NOTE + r")(.*)$", s)
    if not m:
        return s
    root, rest = m.group(1), (m.group(2) or "").strip()
    low = rest.lower()
    q = None
    if re.match(r"^(o7|°7|dim7|07)", low):
        q = "dim7"
    elif low in ("m/maj7", "m/maj", "mmaj7", "min/maj7", "m(maj7)", "m#7"):
        q = "m7"
    elif low in ("m11", "m9", "maj9", "maj7", "maj7#11"):
        q = "m7" if low.startswith("m1") or low == "m9" else "maj7"
    elif low in ("9sus", "9sus4", "11sus", "13sus", "7sus4", "7sus"):
        q = "7sus"
    elif low in ("13", "11", "9"):
        q = "7"
    elif low.startswith("7"):
        if "alt" in low:
            q = "7alt"
        elif "#5" in low or "+5" in low:
            q = "7#5"
        elif "b5" in low:
            q = "7b5"
        else:
            q = "7"
    if q is None:
        return s if not bass else "%s/%s" % (s, bass)
    # 앱이 이미 올바로 읽으면 표기를 그대로 살린다 (7b9·7#11·7b13 같은 색을 잃지 않게)
    if s and app_quality(rest) == q:
        return s if not bass else "%s/%s" % (s, bass)
    return root + q if not bass else "%s/%s" % (root + q, bass)


def bars_of(text):
    out = []
    for bar in str(text).split("|"):
        chords = [c for c in (norm_chord(x) for x in bar.split(",") if x.strip()) if c]
        out.append(chords)
    return out


# ---------------------------------------------------------------------------
# 곡별 메타데이터 + 레이아웃
#   layout: (표시 코드, 원본 섹션 index, 엔딩 index 또는 None, 최대 마디 수 또는 None)
#   원본 섹션에 엔딩이 2개면 A1=main+1엔딩, A2=main+2엔딩으로 펼친다.
# ---------------------------------------------------------------------------
SONGS = [
    dict(id=201, title="Four", slug="four", composer="Miles Davis", key="Eb Major", tempo=200,
         form="32마디 A–B–A–C", difficulty="중급",
         tags="jazz standard, bebop, ii-V, Eb major",
         description="1954년 Miles Davis가 자신의 콰르텟 앨범에 처음 담은 업템포 스윙. Ebmaj7이 두 마디 간 뒤 "
                     "Ebm7–Ab7(Ab 키의 ii–V)로 잠깐 그늘지고 Abm7–Db7(백도어 ii–V)로 Eb에 돌아오는 8마디가 A입니다. "
                     "브리지의 F#m7–B7은 반음 위 E 키를 스치듯 다녀오는 색채 변화입니다.",
         layout=[("A1", 0, None, None), ("B", 1, None, None), ("A2", 2, None, None), ("C", 3, None, None)],
         notes={"B": "Ebmaj7/G–F#m7–B7–Fm7–Bb7을 두 번. F#m7–B7이 반음 위 E 키의 ii–V로 반짝 지나갑니다.",
                "C": "브리지를 다시 가되 마지막 두 마디에 Gm7–Gbm7–Fm7–Bb7 반음 하행으로 Eb에 착지."}),
    dict(id=202, title="Donna Lee", slug="donna-lee", composer="Charlie Parker", key="Ab Major", tempo=220,
         form="32마디 A–B", difficulty="고급",
         tags="jazz standard, bebop, Indiana changes, Ab major",
         description="1947년 Charlie Parker와 Miles Davis가 함께 만든 비밥의 교과서. 인디애나(Back Home Again in Indiana)의 "
                     "코드를 바탕으로 하며 Ab의 I–VI7–II7 진행과 Bbm7–Eb7으로 미끄러지는 8마디가 계속 반복됩니다. "
                     "브리지는 Fm 위에서 C7b9가 세 번 맴도는 단조 구간입니다.",
         layout=[("A1", 0, None, None), ("B", 1, None, None)],
         notes={"B": "Fm–C7b9가 세 번 반복되고 Bdim7–Cm7–F7로 이어지는 단조 브리지. 반음 해결을 귀로 익히세요."}),
    dict(id=203, title="Ornithology", slug="ornithology", composer="Charlie Parker", key="G Major", tempo=196,
         form="32마디 A–B–A–C", difficulty="고급",
         tags="jazz standard, bebop, How High the Moon, G major",
         description="1946년 Charlie Parker가 How High the Moon의 코드 위에 새 멜로디를 얹은 비밥 표준곡. "
                     "Gmaj7–Gm7–C7–Fmaj7–Fm7–Bb7로 4도씩 내려가는 8마디와 Eb7–Am7b5–D7b9–Gm7의 단조 ii–V가 번갈아 나옵니다.",
         layout=[("A1", 0, None, None), ("B", 1, None, None), ("A2", 2, None, None), ("C", 3, None, None)],
         notes={"B": "Eb7–Am7b5–D7b9–Gm7–Am7b5–D7b9–Bm7–Em7–Am7–D7. G로 향하는 단조 ii–V가 두 번 겹칩니다.",
                "C": "Eb7–Am7b5–D7b9로 시작해 Gmaj7에 착지하고 Am7–D7로 마무리하는 엔딩."}),
    dict(id=204, title="Anthropology", slug="anthropology", composer="Charlie Parker", key="Bb Major", tempo=220,
         form="32마디 A–A–B–A", difficulty="고급",
         tags="jazz standard, bebop, rhythm changes, Bb major",
         description="리듬 체인지(I Got Rhythm) 위에 Parker와 Gillespie가 쓴 비밥 주제. Bbmaj7–G7–Cm7–F7로 도는 "
                     "I–VI–ii–V가 A의 뼈대이고, 브리지는 D7–G7–C7–F7 도미넌트가 5도씩 내려갑니다.",
         layout=[("A1", 0, 0, None), ("A2", 0, 1, None), ("B", 1, None, None), ("A3", 2, None, None)],
         notes={"A1": "Bbmaj7–G7–Cm7–F7 두 번, Fm7–Bb7–Eb7–Ab7로 빠져나가는 1엔딩.",
                "B": "D7–G7–C7–F7이 두 마디씩. 도미넌트가 5도씩 내려가는 연쇄를 3·b7으로 잡으세요.",
                "A3": "A를 다시 연주하고 Cm7–F7–Bb6로 끝나는 2엔딩."}),
    dict(id=205, title="How High the Moon", slug="how-high-the-moon", composer="Morgan Lewis", key="G Major",
         tempo=176, form="32마디 A–B–A–C", difficulty="중급",
         tags="jazz standard, swing, G major",
         description="1940년 브로드웨이 뮤지컬 《Two for the Show》의 곡. Gmaj7–Gm7–C7–Fmaj7–Fm7–Bb7로 4도권을 따라 "
                     "내려가는 8마디가 인상적이며, 비밥 곡 Ornithology가 바로 이 코드를 씁니다.",
         layout=[("A1", 0, None, None), ("B", 1, None, None), ("A2", 2, None, None), ("C", 3, None, None)],
         notes={"B": "Ebmaj7–Am7b5–D7b9–Gm7로 시작해 Gmaj7–Am7–D7–Bm7–E7–Am7–D7로 도는 브리지.",
                "C": "Gmaj7에 착지한 뒤 Am7–D7로 다시 도는 마지막 A."}),
    dict(id=206, title="Tune Up", slug="tune-up", composer="Miles Davis", key="D Major", tempo=180,
         form="32마디 A(16)×2", difficulty="중급",
         tags="jazz standard, bebop, ii-V-I, D major",
         description="Miles Davis의 ii–V–I 연습곡. Em7–A7–Dmaj7, Dm7–G7–Cmaj7, Cm7–F7–Bbmaj7로 4도씩 내려가는 "
                     "세 쌍의 ii–V–I가 8마디를 이루고, 4마디 엔딩이 붙어 16마디 A가 됩니다.",
         layout=[("A1", 0, 0, None), ("A2", 0, 1, None)],
         notes={"A1": "Em7–A7–Dmaj7, Dm7–G7–Cmaj7, Cm7–F7–Bbmaj7로 4도씩 내려가는 ii–V–I 세 쌍.",
                "A2": "같은 진행을 다시 가고 Em7–A7–Dmaj7으로 마무리하는 2엔딩."}),
    dict(id=207, title="Doxy", slug="doxy", composer="Sonny Rollins", key="Bb Major", tempo=152,
         form="16마디", difficulty="중급",
         tags="jazz standard, swing, bluesy, Bb major",
         description="1954년 Sonny Rollins의 16마디 곡. Bb7–D7–G7–C7–F7로 5도권을 타고 내려간 뒤 9~12마디에서 "
                     "Eb7–Eo7로 반음 위를 스치는, 12마디 블루스에 가까운 짧은 진행입니다.",
         layout=[("A", 0, None, None)],
         notes={"A": "Bb7–D7–G7–C7–F7–Bb7로 도는 5도권. 9~12마디 Eb7–Eo7–Bb7의 반음 이동이 포인트."}),
    dict(id=208, title="Joy Spring", slug="joy-spring", composer="Clifford Brown", key="F Major", tempo=168,
         form="32마디 A–B–C–A", difficulty="고급",
         tags="jazz standard, bebop, Clifford Brown, F major",
         description="1954년 트럼펫터 Clifford Brown의 대표작. Fmaj7–Gm7–C7–Bbm7–Eb7–Am7–Ab7–Gm7–C7–Abm7–Db7로 "
                     "반음씩 미끄러지는 A와 Gbmaj7로 반음 위에 올라서는 브리지가 특징입니다.",
         layout=[("A1", 0, None, None), ("B", 1, None, None), ("C", 2, None, None), ("A2", 3, None, None)],
         notes={"B": "Gbmaj7–Abm7–Db7로 반음 위 Gb에 올라섰다가 Bm7–E7, Bbm7–A7로 비틀며 내려오는 브리지.",
                "C": "Gmaj7–Gm7–C7–Fmaj7–Fm7–Bb7–Ebmaj7–Abm7–Db7–Gbmaj7–Gm7–C7로 반음씩 내려오는 C 섹션."}),
    dict(id=209, title="Along Came Betty", slug="along-came-betty", composer="Benny Golson", key="Ab Major",
         tempo=160, form="32마디 A–B–C", difficulty="고급",
         tags="jazz standard, hard bop, Benny Golson, Ab major",
         description="1958년 Benny Golson의 하드밥 표준곡. Bbm7–Bm7–E7으로 반음 위로 비켜 가는 2마디가 계속 나오고, "
                     "Amaj7–Ab7–Gmaj7–Gb7로 장7도씩 내려가는 4마디가 인상적입니다.",
         layout=[("A1", 0, None, None), ("B", 1, None, None), ("C", 2, None, 8)],
         notes={"A1": "Bbm7–Bm7–E7으로 반음 위에 비켰다가 Amaj7–Ab7–Gmaj7–Gb7로 한 마디씩 내려오는 16마디.",
                "B": "Cm7–F7–Am7b5–D7b9–Gm7–Gm7/F로 이어지는 8마디 브리지.",
                "C": "A를 축약해 다시 가고 Cm7b5–F7b13–Bbm7b5–Eb7#9로 Abmaj7에 착지하는 마지막 8마디."}),
    dict(id=210, title="Blues for Alice", slug="blues-for-alice", composer="Charlie Parker", key="F Major",
         tempo=210, form="12마디 블루스", difficulty="고급",
         tags="jazz standard, bebop, bird blues, F major",
         description="1951년 Charlie Parker의 '버드 블루스'. 12마디 블루스의 매 마디에 ii–V를 끼워 넣어 "
                     "Fmaj7–Em7b5–A7b9–Dm7–G7–Cm7–F7–Bb7–Bbm7–Eb7–Am7–D7–Abm7–Db7–Gm7–C7로 반음씩 내려갑니다.",
         layout=[("A", 0, None, None)],
         notes={"A": "12마디지만 코드는 30개. ii–V가 마디마다 반음씩 내려가는 '버드 블루스' 진행입니다."}),
    dict(id=211, title="Au Privave", slug="au-privave", composer="Charlie Parker", key="F Major", tempo=200,
         form="12마디 블루스", difficulty="중급",
         tags="jazz standard, bebop, blues, F major",
         description="1949년 Charlie Parker의 12마디 블루스. F7–Bb7–F7–Cm7–F7로 시작해 8마디째 Am7–D7, "
                     "11마디째 F7–D7–Gm7–C7로 도는 단순하지만 정통적인 비밥 블루스입니다.",
         layout=[("A", 0, None, None)],
         notes={"A": "F7–Bb7–F7–Cm7 F7 / Bb7–Bo7–F7–Am7 D7 / Gm7–C7–F7 D7–Gm7 C7. 6마디째 Bo7이 포인트."}),
    dict(id=212, title="Straight, No Chaser", slug="straight-no-chaser", composer="Thelonious Monk", key="Bb Major",
         tempo=160, form="12마디 블루스", difficulty="중급",
         tags="jazz standard, blues, Monk, Bb major",
         description="1951년 Thelonious Monk의 12마디 블루스. Bb7–Eb7–Bb7–F7만으로 도는 단순한 진행이지만 "
                     "4마디·4마디를 나눠 리프를 얹는 몽크 특유의 구성입니다.",
         layout=[("A", 0, None, None)],
         notes={"A": "Bb7 두 마디 → Eb7 두 마디 → Bb7 두 마디 → F7 두 마디. 리프를 세 번 반복하는 구성."}),
    dict(id=213, title="Mr. P.C.", slug="mr-pc", composer="John Coltrane", key="C Minor", tempo=200,
         form="12마디 단조 블루스", difficulty="고급",
         tags="jazz standard, minor blues, Coltrane, C minor",
         description="1959년 John Coltrane이 베이시스트 Paul Chambers에게 바친 12마디 단조 블루스. "
                     "Cm7–Fm7–Ab7–G7b13으로 도는 단순한 골격 위에서 텐션을 마음껏 쓸 수 있습니다.",
         layout=[("A", 0, None, None)],
         notes={"A": "Cm7 4마디 → Fm7 2마디 → Cm7 2마디 → Ab7–G7b13–Cm7–Cm7. 9마디째 Ab7이 단조 블루스의 표식."}),
    dict(id=214, title="Equinox", slug="equinox", composer="John Coltrane", key="C# Minor", tempo=96,
         form="12마디 단조 블루스", difficulty="중급",
         tags="jazz standard, minor blues, Coltrane, ballad, C# minor",
         description="1960년 Coltrane의 느린 단조 블루스. C#m7–F#m7–A7#11–G#7으로 도는 12마디로, "
                     "9마디의 A7#11(반음 위 도미넌트)이 만들어내는 어두운 긴장이 곡의 표정입니다.",
         layout=[("A", 0, None, None)],
         notes={"A": "C#m7 4마디 → F#m7 2마디 → C#m7 2마디 → A7#11–G#7–C#m7–C#m7."}),
    dict(id=215, title="Birk's Works", slug="birks-works", composer="Dizzy Gillespie", key="F Minor", tempo=200,
         form="12마디 단조 블루스", difficulty="중급",
         tags="jazz standard, bebop, minor blues, F minor",
         description="1951년 Dizzy Gillespie의 단조 블루스. Fm6–Gm7b5–C7b9–Cm7b5–F7b9–Bbm7–Abm7–Db7의 "
                     "반음과 5도권이 섞인 12마디로, 단조 블루스 중에서도 색이 진합니다.",
         layout=[("A", 0, None, None)],
         notes={"A": "Fm6–Gm7b5 C7b9–Fm6–Cm7b5 F7b9–Bbm7–Bbm7–Fm6–Fm6–Abm7 Db7–Gm7b5 C7b9–Fm6–Fm6."}),
    dict(id=216, title="Body and Soul", slug="body-and-soul", composer="Johnny Green", key="Db Major", tempo=66,
         form="32마디 A–A–B–A", difficulty="중급",
         tags="jazz standard, ballad, Db major",
         description="1930년 Johnny Green의 발라드. Ebm7–Bb7b13–Ebm7–Ab7–Dbmaj7–Gb7–Fm7–Eo7으로 이어지는 8마디가 "
                     "두 번, 브리지는 Dmaj7로 반음 위에 올라섰다가 Dm7–G7로 내려오는 8마디입니다. "
                     "재즈 발라드의 화성 교과서로 꼽힙니다.",
         layout=[("A1", 0, 0, None), ("A2", 0, 1, None), ("B", 1, None, None), ("A3", 2, None, None)],
         notes={"A1": "Ebm7–Bb7b13–Ebm7–Ab7–Dbmaj7–Gb7–Fm7–Eo7. iv–bVII7–I의 반음 이동이 계속됩니다.",
                "B": "Dmaj7로 반음 위에 올라섰다가 Dm7–G7–Cmaj7–Ebo7로 내려오는 8마디 브리지.",
                "A3": "A를 다시 가고 Db6–Gb7–Fm7b5–Bb7로 착지하는 마지막 8마디."}),
    dict(id=217, title="'Round Midnight", slug="round-midnight", composer="Thelonious Monk", key="Eb Minor",
         tempo=66, form="32마디 (인트로 8 + A–B–A + 코다)", difficulty="고급",
         tags="jazz standard, ballad, Monk, Eb minor",
         description="1944년 Thelonious Monk의 발라드. Ebm7–Ebm7/Db–Cm7b5–F7b9–Bbm7–Ebm7–Ab7로 반음씩 기어가는 "
                     "A, Cm7b5–B7#11–Bb7#11로 반음 위아래를 오가는 B, 그리고 마지막에 Ebmaj7#11로 끝나는 코다가 있습니다.",
         layout=[("Intro", 0, None, None), ("A1", 1, 0, None), ("B", 2, None, None), ("A2", 1, 1, None),
                 ("Coda", 3, None, None)],
         notes={"Intro": "Am7b5–D7#9–Gm7b5–C7#9–Fm7b5–Bb7#9–Ebm7–Ab7–Db7–Gb7–B7–Bb7#5. 반음씩 내려오는 인트로.",
                "A1": "Ebm7–Ebm7/Db–Cm7b5–F7b9–Bbm7–Ebm7–Ab7. iv–iii–ii–V–i의 하행이 곡의 뼈대입니다.",
                "B": "Cm7b5–B7#11–Bb7#11이 두 번, Abm7–Fm7–Bb7로 이어지는 브리지.",
                "Coda": "Cm7b5–F7–F#m7–B7–Bm7–E7–Fm7–Bb7–Eb–Ab–Db–Gb–Bb7b5b9–Ebmaj7#11로 끝나는 코다."}),
    dict(id=218, title="In a Sentimental Mood", slug="in-a-sentimental-mood", composer="Duke Ellington",
         key="D Minor", tempo=66, form="32마디 A–A–B–A", difficulty="중급",
         tags="jazz standard, ballad, Ellington, D minor",
         description="1935년 Duke Ellington의 발라드. Dm–Dm(maj7)–Dm7–Dm6로 반음씩 내려가는 4마디가 곡의 표식이고, "
                     "브리지는 Dbmaj7로 반음 위 장조로 확 밝아집니다.",
         layout=[("A1", 0, 0, None), ("A2", 0, 1, None), ("B", 1, None, None), ("A3", 2, None, None)],
         notes={"A1": "Dm–Dm(maj7)–Dm7–Dm6로 7도가 반음씩 내려가고 Gm–Gm(maj7)–Gm7–Em7b5 A7로 이어집니다.",
                "B": "Dbmaj7–Bbm7–Ebm7–Ab7로 반음 위 장조. A의 단조와 대비되는 밝은 8마디.",
                "A3": "A를 다시 가고 Gm7–C7b9–F6–Em7b5 A7로 끝나는 마지막 8마디."}),
    dict(id=219, title="Yesterdays", slug="yesterdays", composer="Jerome Kern", key="D Minor", tempo=132,
         form="16마디", difficulty="중급",
         tags="jazz standard, swing, Jerome Kern, D minor",
         description="1933년 Jerome Kern의 곡. Dm–Em7b5–A7b9로 시작해 Dm–Dm(maj7)–Dm7–Dm6의 반음 하행을 지나 "
                     "A7#5–D9–G13–C9–F13–Bbmaj7–Em7b5–A7b9로 5도권을 타고 내려오는 16마디입니다.",
         layout=[("A", 0, None, None)],
         notes={"A": "Dm–Em7b5 A7b9가 두 번, Dm(maj7)–Dm7–Dm6로 7도 하행, 그리고 A7#5부터 5도권으로 내려오는 후반부."}),
    dict(id=220, title="Softly, as in a Morning Sunrise", slug="softly-as-in-a-morning-sunrise",
         composer="Sigmund Romberg", key="C Minor", tempo=132, form="32마디 A–A–B–A", difficulty="중급",
         tags="jazz standard, minor swing, C minor",
         description="1928년 오페레타 《The New Moon》의 곡. Cm7–Dm7b5–G7b9로 도는 단조 ii–V가 계속되고, "
                     "브리지는 Ebmaj7–C7b9–Fm7–F#o7–Dm7b5–G7b9로 장조와 단조를 오갑니다.",
         layout=[("A1", 0, 0, None), ("A2", 0, 1, None), ("B", 1, None, None), ("A3", 2, None, None)],
         notes={"A1": "Cm7–Dm7b5 G7b9를 세 번 반복하고 마지막 두 마디로 도는 8마디.",
                "B": "Ebmaj7 두 마디 뒤 C7b9–Fm7–F#o7–Dm7b5–G7b9로 Cm에 돌아오는 브리지."}),
    dict(id=221, title="Song for My Father", slug="song-for-my-father", composer="Horace Silver", key="F Minor",
         tempo=130, form="24마디 A–B–A", difficulty="중급",
         tags="jazz standard, latin, hard bop, F minor",
         description="1964년 Horace Silver가 아버지에게 바친 곡. Fm7–Eb7–Db7–C7sus로 도는 8마디가 A, "
                     "Eb7–Fm7–Db7–C7로 도는 8마디가 B이며, 보사노바/라틴 그루브로 연주됩니다.",
         layout=[("A1", 0, None, None), ("B", 1, None, None), ("A2", 0, None, None)],
         notes={"A1": "Fm7–Eb7–Db7–C7sus. 단조 i–bVII–bVI–V의 하행이 리프처럼 반복됩니다.",
                "B": "Eb7–Fm7–Db7–C7로 4도 위에서 시작해 다시 Fm으로 돌아오는 8마디."}),
    dict(id=222, title="Nica's Dream", slug="nicas-dream", composer="Horace Silver", key="Bb Minor", tempo=168,
         form="32마디 A–B", difficulty="고급",
         tags="jazz standard, latin, hard bop, Bb minor",
         description="1956년 Horace Silver의 라틴 재즈곡. Bbm(maj7)–Abm(maj7)–Abm7–Db7–Gbmaj7–C7#5#9–F7#5로 "
                     "장7도 화음이 반음씩 내려가는 A와, Ab7sus–Fm7b5–Bb7#5로 도는 B가 대비됩니다.",
         layout=[("A1", 0, None, None), ("B", 1, None, None)],
         notes={"A1": "Bbm(maj7)–Abm(maj7)–Abm7–Db7–Gbmaj7–C7#5#9–F7#5. 메이저 7도 화음의 반음 하행이 인상적입니다.",
                "B": "Ab7sus–Fm7b5–Bb7#5–Eb7–Ab7–Dbmaj7–Em7 A7로 이어지는 16마디."}),
    dict(id=223, title="Footprints", slug="footprints", composer="Wayne Shorter", key="C Minor", tempo=132,
         form="24마디 (3/4)", difficulty="중급",
         tags="jazz standard, modal, waltz, Wayne Shorter, C minor",
         description="1966년 Wayne Shorter의 3/4 모달 곡. Cm11이 8마디, Fm11이 4마디, Cm11이 4마디 이어지고 "
                     "후반 8마디는 F#m7b5–F7#11–E7alt–A7alt로 반음씩 움직이는 브리지입니다. "
                     "앱에서는 3/4 박자로 재생됩니다.",
         layout=[("A", 0, None, None)],
         notes={"A": "Cm11 8마디 → Fm11 4마디 → Cm11 4마디 → F#m7b5–F7#11–E7alt–A7alt 4마디 → Cm11 4마디."},
         key_plan=[("A", 1, 16, "C Minor"), ("A", 17, 24, "C Minor")],
         meter="3/4"),
    dict(id=224, title="Maiden Voyage", slug="maiden-voyage", composer="Herbie Hancock", key="D Major", tempo=120,
         form="32마디 A–B–A–B", difficulty="중급",
         tags="jazz standard, modal, Herbie Hancock, D major",
         description="1965년 Herbie Hancock의 모달 곡. D9sus와 F9sus가 4마디씩 번갈아 나오고, "
                     "B 섹션은 Eb9sus–C#m9로 반음 위아래를 오갑니다. sus 화음만으로 만드는 떠 있는 느낌이 핵심입니다.",
         layout=[("A1", 0, None, None), ("B1", 1, None, None), ("A2", 0, None, None), ("B2", 1, None, None)],
         notes={"A1": "D9sus 4마디 → F9sus 4마디. 근음만 옮겨 다니며 같은 sus 색을 유지합니다.",
                "B1": "Eb9sus 4마디 → C#m9 4마디. 반음 위아래로 흔들리는 모달 브리지."}),
    dict(id=225, title="Cantaloupe Island", slug="cantaloupe-island", composer="Herbie Hancock", key="F Minor",
         tempo=110, form="16마디", difficulty="초중급",
         tags="jazz standard, modal, funk, Herbie Hancock, F minor",
         description="1964년 Herbie Hancock의 펑크 재즈곡. Fm11 4마디, Db7#11 4마디, Dm11 4마디, Fm11 4마디로 "
                     "단 네 개의 화음만 16마디를 돕니다. 리프와 컴핑의 그루브가 전부인 곡입니다.",
         layout=[("A", 0, None, None)],
         notes={"A": "Fm11 → Db7#11 → Dm11 → Fm11. 화음은 네 개뿐이고 리듬이 곡을 만듭니다."}),
    dict(id=226, title="Corcovado", slug="corcovado", composer="Antonio Carlos Jobim", key="C Major", tempo=128,
         form="32마디 A–B–A–C", difficulty="중급",
         tags="bossa nova, Jobim, C major",
         description="1960년 Jobim의 보사노바. D7/A–Abo7–Gm7–C7–Fo7–Fmaj7로 반음씩 내려가는 A와 "
                     "Fm7–Bb7–Em7–A7b13로 단조를 스치는 B가 조용히 이어집니다.",
         layout=[("A1", 0, None, None), ("B", 1, None, None), ("A2", 2, None, None), ("C", 3, None, 8)],
         notes={"A1": "D7/A–Abo7–Gm7–C7–Fo7–Fmaj7. 반음 하행 베이스가 곡의 표정입니다.",
                "B": "Fm7–Bb7–Em7–A7b13–D7–Dm7–Abo7로 도는 8마디 브리지.",
                "C": "Fm7–Bb7#11–Em7–Am7–Dm7–G7–Em7–A7b13으로 마무리하는 8마디."}),
    dict(id=227, title="Desafinado", slug="desafinado", composer="Antonio Carlos Jobim", key="F Major", tempo=128,
         form="64마디 A–A–B–A", difficulty="중급",
         tags="bossa nova, Jobim, F major",
         description="1959년 Jobim의 보사노바. Fmaj7–G7#11–Gm7–C7–Am7b5–D7b9로 반음과 4도를 오가는 A가 두 번, "
                     "B는 Amaj7–Bbo7–Bm7–E7로 3도 위에 올라섰다 내려옵니다.",
         layout=[("A1", 0, None, None), ("A2", 1, None, None), ("B", 2, None, None), ("A3", 3, None, 16)],
         notes={"A1": "Fmaj7–G7#11–Gm7–C7–Am7b5–D7b9–Gm7–A7b9–D7–D7b9–G7b9–Gbmaj7. 반음 이동이 잦은 16마디.",
                "B": "Amaj7–Bbo7–Bm7–E7로 3도 위 A에 올라섰다가 Cmaj7–C#o7–Dm7–G7로 내려오는 16마디.",
                "A3": "A를 다시 가고 Gm7–Bbm6–Fmaj7–Dm7–G7–Eb7–G7–Gm7 C7–F6으로 끝나는 마지막 16마디."}),
    dict(id=228, title="Chega de Saudade", slug="chega-de-saudade", composer="Antonio Carlos Jobim",
         key="D Minor", tempo=130, form="76마디 (인트로 8 + A–B–C–D)", difficulty="고급",
         tags="bossa nova, Jobim, No More Blues, D minor",
         description="1958년 Jobim과 Vinicius de Moraes의 곡으로 보사노바의 출발점이 된 작품. "
                     "Dm–Dm7/C–E7b9/B–Em7b5/Bb–A7b9로 반음씩 내려가는 A, Dmaj7로 밝아지는 C가 대비됩니다.",
         layout=[("Intro", 0, None, None), ("A", 1, None, None), ("B", 2, None, None), ("C", 3, None, None),
                 ("D", 4, None, None)],
         notes={"A": "Dm–Dm7/C–E7b9/B–Em7b5/Bb–A7b9. 베이스가 반음씩 내려가는 보사노바의 교과서적 진행.",
                "C": "Dmaj7–B7/D#–Em7–A7sus–A7–Do7로 장조로 밝아지는 구간.",
                "D": "Dmaj7–Bm7–E7–F#7–Bm7–Am7 D7–Gmaj7–Gm7–F#m7–B7–E7–A7로 5도권을 도는 마지막 구간."}),
    dict(id=229, title="One Note Samba", slug="one-note-samba", composer="Antonio Carlos Jobim", key="Bb Major",
         tempo=140, form="40마디 A–B–A", difficulty="중급",
         tags="bossa nova, Jobim, Bb major",
         description="1960년 Jobim의 보사노바. Dm7–Db7–Cm7–B7#11로 반음씩 내려가는 4마디 리프가 곡의 전부이고, "
                     "B 섹션에서 Ebm7–Ab7–Dbmaj7로 반음 위에 다녀옵니다. 멜로디가 거의 한 음만 쓰는 것으로 유명합니다.",
         layout=[("A1", 0, None, None), ("B", 1, None, None), ("A2", 2, None, None)],
         notes={"A1": "Dm7–Db7–Cm7–B7#11이 두 번, Fm7–Bb7–Ebmaj7–Ab7–Dm7–Db7–Cm7–B7#11–Bb6.",
                "B": "Ebm7–Ab7–Dbmaj7–C#m7–F#7–Bmaj7–Cm7b5 F7로 반음 위에 다녀오는 8마디."}),
    dict(id=230, title="Triste", slug="triste", composer="Antonio Carlos Jobim", key="A Major", tempo=132,
         form="32마디 A–B", difficulty="중급",
         tags="bossa nova, Jobim, A major",
         description="1967년 Jobim의 보사노바. Amaj7–Fmaj7#11–C#m7–F#7b9–Bm7–G#m7b5–C#7b9로 도는 A와 "
                     "Amaj7–Am7–D7으로 장조에서 단조로 흐려지는 B가 있습니다.",
         layout=[("A", 0, None, None), ("B", 1, None, 16)],
         notes={"A": "Amaj7–Fmaj7#11–C#m7–F#7b9–Bm7–G#m7b5 C#7b9–F#m7–G#7#9–C#maj7–D#m7 G#7–Bm7 E7.",
                "B": "Amaj7–Am7–D7로 같은 근음에서 장조와 단조를 오가는 16마디."}),
]

KEY_PLANS = {
    "mr-pc": [("A", 1, 12, "C Minor")],
    "equinox": [("A", 1, 12, "C# Minor")],
    "birks-works": [("A", 1, 12, "F Minor")],
    "straight-no-chaser": [("A", 1, 12, "Bb Major")],
    "song-for-my-father": [("A1", 1, 8, "F Minor"), ("B", 9, 16, "F Minor"), ("A2", 17, 24, "F Minor")],
    "footprints": [("A", 1, 16, "C Minor"), ("A", 17, 24, "C Minor")],
    "maiden-voyage": [("A1", 1, 8, "D Major"), ("B1", 9, 16, "Eb Major"), ("A2", 17, 24, "D Major"),
                      ("B2", 25, 32, "Eb Major")],
    "cantaloupe-island": [("A", 1, 4, "F Minor"), ("A", 5, 8, "Db Major"), ("A", 9, 12, "D Minor"),
                          ("A", 13, 16, "F Minor")],
    "body-and-soul": [("A1", 1, 8, "Db Major"), ("A2", 9, 16, "Db Major"), ("B", 17, 24, "D Major"),
                      ("A3", 25, 32, "Db Major")],
    "round-midnight": [("Intro", 1, 8, "Eb Minor"), ("A1", 9, 16, "Eb Minor"), ("B", 17, 24, "Eb Minor"),
                       ("A2", 25, 32, "Eb Minor"), ("Coda", 33, 41, "Eb Minor")],
    "in-a-sentimental-mood": [("A1", 1, 8, "D Minor"), ("A2", 9, 16, "D Minor"), ("B", 17, 24, "Db Major"),
                              ("A3", 25, 32, "D Minor")],
    "yesterdays": [("A", 1, 16, "D Minor")],
    "softly-as-in-a-morning-sunrise": [("A1", 1, 8, "C Minor"), ("A2", 9, 16, "C Minor"),
                                       ("B", 17, 24, "Eb Major"), ("A3", 25, 32, "C Minor")],
    "chega-de-saudade": [("Intro", 1, 8, "D Minor"), ("A", 9, 24, "D Minor"), ("B", 25, 40, "D Minor"),
                         ("C", 41, 56, "D Major"), ("D", 57, 76, "D Major")],
    "nicas-dream": [("A1", 1, 16, "Bb Minor"), ("B", 17, 32, "Ab Major")],
    "along-came-betty": [("A1", 1, 16, "Ab Major"), ("B", 17, 24, "Ab Major"), ("C", 25, 32, "Ab Major")],
}


def build():
    corpus = {t["Title"]: t for t in json.load(open(SRC, encoding="utf-8"))}
    lower = {k.lower(): v for k, v in corpus.items()}

    def key(t):
        return re.sub(r"[^a-z0-9]", "", t.lower())

    norm = {}
    for k, v in corpus.items():
        norm.setdefault(key(k), v)

    def find(title):
        if title in corpus:
            return corpus[title]
        if key(title) in norm:
            return norm[key(title)]
        hits = [v for k, v in corpus.items() if key(k).startswith(key(title))]
        if hits:
            return hits[0]
        raise KeyError(title)

    out = []
    for spec in SONGS:
        src = find(spec["title"])
        sections = src["Sections"]
        chart = []
        sec_meta = []
        number = 1
        for code, src_idx, ending, maxbars in spec["layout"]:
            sec = sections[src_idx]
            bars = bars_of(sec["MainSegment"]["Chords"])
            ends = sec.get("Endings") or []
            if ending is not None:
                if ending >= len(ends):
                    ending = len(ends) - 1
                bars = bars + bars_of(ends[ending]["Chords"])
            if maxbars:
                bars = bars[:maxbars]
            # 빈 마디(코드 없음)는 앞 마디 코드를 이어받는다 (iReal 에서 쉼표만 있는 칸)
            prev = None
            for b in bars:
                if not b and prev:
                    b.append(prev)
                if b:
                    prev = b[0]
            chart.append((code, bars))
            sec_meta.append((code, code, spec["notes"].get(code, ""), number, number + len(bars) - 1))
            number += len(bars)
        out.append(dict(spec=spec, chart=chart, sections=sec_meta, total=number - 1))

    lines = [
        "# -*- coding: utf-8 -*-",
        '"""',
        "재즈 스탠다드 30곡 추가분 (35곡 → 65곡) — id 135~164",
        "",
        "iReal Pro 커뮤니티 차트(공개 JSON 코퍼스 mikeoliphant/JazzStandards)의 마디별 코드를",
        "앱 표기로 정규화해 옮겼습니다. 곡 설명·섹션 해설은 직접 작성했습니다.",
        "보사노바 곡은 tags 에 'bossa nova' 가 있어 백킹 그루브가 자동으로 보사노바가 됩니다.",
        "",
        "이 파일은 tools/import_ireal_v17.py 가 생성합니다. 직접 고치지 마세요.",
        '"""',
        "",
        "MORE_SONGS = [",
    ]
    for entry in out:
        s, chart, secs = entry["spec"], entry["chart"], entry["sections"]
        lines.append("    dict(")
        lines.append("        id=%d," % s["id"])
        lines.append("        slug=%r," % s["slug"])
        lines.append("        title=%r," % s["title"])
        lines.append("        composer=%r," % s["composer"])
        lines.append("        lyricist=%r," % "")
        lines.append("        original_key=%r," % s["key"])
        lines.append("        tempo_bpm=%d," % s["tempo"])
        lines.append("        meter=%r," % s.get("meter", "4/4"))
        lines.append("        song_form=%r," % s["form"])
        lines.append("        difficulty=%r," % s["difficulty"])
        lines.append("        tags=%r," % s["tags"])
        lines.append("        description=%r," % s["description"])
        lines.append("        sections=[")
        for code, label, note, lo, hi in secs:
            lines.append("            (%r, %r, %r, %d, %d)," % (code, label, note, lo, hi))
        lines.append("        ],")
        lines.append("        chart=[")
        for code, bars in chart:
            lines.append("            (%r, [" % code)
            row = []
            for b in bars:
                row.append("[" + ", ".join(repr(c) for c in b) + "]")
            chunks = [row[i:i + 4] for i in range(0, len(row), 4)]
            for ch in chunks:
                lines.append("                " + ", ".join(ch) + ",")
            lines.append("            ]),")
        lines.append("        ],")
        lines.append("    ),")
    lines.append("]")
    lines.append("")
    lines.append("MORE_KEY_PLANS = {")
    for slug, plan in KEY_PLANS.items():
        lines.append("    %r: [" % slug)
        for code, lo, hi, key in plan:
            lines.append("        (%r, %d, %d, %r)," % (code, lo, hi, key))
        lines.append("    ],")
    lines.append("}")
    lines.append("")
    with open(OUT, "w", encoding="utf-8") as f:
        f.write("\n".join(lines))
    print("wrote", OUT, "(%d곡, %d마디)" % (len(out), sum(e["total"] for e in out)))
    for e in out:
        print("  %-32s %3d마디  섹션 %d  %s" % (e["spec"]["title"], e["total"], len(e["sections"]),
                                               "/".join(c for c, _ in e["chart"])))


if __name__ == "__main__":
    build()
