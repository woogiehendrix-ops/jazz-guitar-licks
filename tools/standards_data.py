#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
재즈 스탠다드 10곡 원본 차트 (마디별 코드 진행)

build_standards.py 가 이 데이터를 읽어
  - 마디별 키센터 / 로마숫자 / 스케일 / 가이드톤 / 코드톤을 계산하고
  - data/standards.json  과  sql/seed_standards.sql 을 만든다.

차트 표기 규칙
  - 한 줄 = 한 마디.  "코드1 코드2" 처럼 띄어 쓰면 한 마디에 코드 2개(2박 + 2박).
  - 섹션은 (코드, 라벨, 설명, [마디, ...]) 튜플.
"""

# 곡 1번(All The Things You Are)은 이미 정교하게 손으로 다듬은
# data/attya.json 을 그대로 사용한다. (build_standards.py 참고)

NEW_SONGS = [
    dict(
        id=101,
        slug="autumn-leaves",
        title="Autumn Leaves",
        composer="Joseph Kosma",
        lyricist="Jacques Prévert",
        original_key="G Minor",
        tempo_bpm=120,
        meter="4/4",
        song_form="32마디 AABA",
        difficulty="초중급",
        tags="jazz standard, minor ii-V-i, ii-V, G minor",
        description="1945년 영화 《Les Portes de la nuit》의 곡. Gm의 ii-V-i(Am7b5–D7–Gm7)와 Bb의 ii-V-I(Cm7–F7–Bbmaj7)가 번갈아 나오는, 단조 진행 학습의 첫 곡.",
        sections=[
            ("A1", "A1", "Bb의 ii-V-I(Cm7–F7–Bbmaj7–Ebmaj7) 뒤 Gm의 ii-V-i로 착지.", 1, 8),
            ("A2", "A2", "A1 반복. 8마디 Gm7에서 다음 섹션의 Am7b5로 이어진다.", 9, 16),
            ("B", "B", "Am7b5–D7–Gm7로 시작해 다시 Bb의 ii-V-I로 올라간다.", 17, 24),
            ("A3", "A3", "B와 같은 진행으로 Gm에 머문 뒤 처음 Cm7으로 돌아간다.", 25, 32),
        ],
        chart=[
            ("A1", [
                ["Cm7"], ["F7"], ["Bbmaj7"], ["Ebmaj7"],
                ["Am7b5"], ["D7"], ["Gm7"], ["Gm7"],
            ]),
            ("A2", [
                ["Cm7"], ["F7"], ["Bbmaj7"], ["Ebmaj7"],
                ["Am7b5"], ["D7"], ["Gm7"], ["Gm7"],
            ]),
            ("B", [
                ["Am7b5"], ["D7"], ["Gm7"], ["Gm7"],
                ["Cm7"], ["F7"], ["Bbmaj7"], ["Ebmaj7"],
            ]),
            ("A3", [
                ["Am7b5"], ["D7"], ["Gm7"], ["Gm7"],
                ["Cm7"], ["F7"], ["Bbmaj7"], ["Ebmaj7"],
            ]),
        ],
    ),
    dict(
        id=102,
        slug="blue-bossa",
        title="Blue Bossa",
        composer="Kenny Dorham",
        original_key="C Minor",
        tempo_bpm=150,
        meter="4/4",
        song_form="16마디 AA'",
        difficulty="초급",
        tags="jazz standard, bossa nova, minor ii-V-i, C minor",
        description="1963년 《Page One》 수록. Cm의 ii-V-i(Dm7b5–G7alt)와 IVm7–bVII7(Ebm7–Ab7)만으로 이루어진 16마디 보사노바. 단조 화성 입문에 가장 좋다.",
        sections=[
            ("A", "A", "Cm7–Fm7의 반복 위에 Dm7b5–G7alt로 Cm에 해결하는 기본 단조 ii-V-i.", 1, 8),
            ("B", "B", "Ebm7–Ab7–Dbmaj7로 IVm7–bVII7–bIIImaj7을 만든 뒤 다시 Cm로 돌아온다.", 9, 16),
        ],
        chart=[
            ("A", [
                ["Cm7"], ["Cm7"], ["Fm7"], ["Fm7"],
                ["Dm7b5"], ["G7alt"], ["Cm7"], ["Cm7"],
            ]),
            ("B", [
                ["Ebm7"], ["Ab7"], ["Dbmaj7"], ["Dbmaj7"],
                ["Dm7b5"], ["G7alt"], ["Cm7"], ["Cm7"],
            ]),
        ],
    ),
    dict(
        id=103,
        slug="fly-me-to-the-moon",
        title="Fly Me to the Moon",
        composer="Bart Howard",
        lyricist="Bart Howard",
        original_key="C Major",
        tempo_bpm=120,
        meter="4/4",
        song_form="32마디 AABA",
        difficulty="초급",
        tags="jazz standard, ii-V-I, turnaround, C major",
        description="1954년 발표, 1964년 Frank Sinatra 녹음으로 유명해진 곡. 16마디 동안 Am7–Dm7–G7–Cmaj7의 ii-V-I과 Bm7b5–E7의 세컨더리 ii-V만으로 단순하게 되어 있어 처음 재즈 화성을 익히기 좋다.",
        sections=[
            ("A1", "A1", "Am7–Dm7–G7–Cmaj7, Fmaj7–Bm7b5–E7–Am7의 네 마디 패턴.", 1, 8),
            ("A2", "A2", "A1 반복.", 9, 16),
            ("B", "B", "Dm7–G7–Cmaj7이 두 번, 마지막에 C7으로 Ab조로 넘어갈 준비를 한다.", 17, 24),
            ("A3", "A3", "Fmaj7–Bm7b5–E7–Am7로 시작해 Cmaj7에 착지하는 마지막 A.", 25, 32),
        ],
        chart=[
            ("A1", [
                ["Am7"], ["Dm7"], ["G7"], ["Cmaj7"],
                ["Fmaj7"], ["Bm7b5"], ["E7"], ["Am7"],
            ]),
            ("A2", [
                ["Am7"], ["Dm7"], ["G7"], ["Cmaj7"],
                ["Fmaj7"], ["Bm7b5"], ["E7"], ["Am7"],
            ]),
            ("B", [
                ["Dm7"], ["G7"], ["Cmaj7"], ["Am7"],
                ["Dm7"], ["G7"], ["Cmaj7"], ["C7"],
            ]),
            ("A3", [
                ["Fmaj7"], ["Bm7b5"], ["E7"], ["Am7"],
                ["Dm7"], ["G7"], ["Cmaj7"], ["Cmaj7"],
            ]),
        ],
    ),
    dict(
        id=104,
        slug="misty",
        title="Misty",
        composer="Erroll Garner",
        lyricist="Johnny Burke",
        original_key="Eb Major",
        tempo_bpm=90,
        meter="4/4",
        song_form="32마디 AABA",
        difficulty="중급",
        tags="jazz standard, ballad, ii-V-I, Eb major",
        description="1954년 Erroll Garner의 발라드. Bbm7–Eb7–Abmaj7–Abm7–Db7처럼 ii-V와 IVm7–bVII7가 계단식으로 내려가는 진행이 특징이다. 느린 템포로 화성 울림을 익히기 좋다.",
        sections=[
            ("A1", "A1", "Ebmaj7에서 Bbm7–Eb7–Abmaj7, Abm7–Db7로 IV까지 확장하는 8마디.", 1, 8),
            ("A2", "A2", "A1 반복.", 9, 16),
            ("B", "B", "Bbm7–Eb7로 시작해 Abmaj7에 머문 뒤 다시 Eb로 돌아오는 브리지.", 17, 24),
            ("A3", "A3", "A1을 다시 연주하며 Ebmaj7로 마무리.", 25, 32),
        ],
        chart=[
            ("A1", [
                ["Ebmaj7"], ["Bbm7", "Eb7"], ["Abmaj7"], ["Abm7", "Db7"],
                ["Ebmaj7"], ["Cm7", "F7"], ["Fm7", "Bb7"], ["Ebmaj7"],
            ]),
            ("A2", [
                ["Ebmaj7"], ["Bbm7", "Eb7"], ["Abmaj7"], ["Abm7", "Db7"],
                ["Ebmaj7"], ["Cm7", "F7"], ["Fm7", "Bb7"], ["Ebmaj7"],
            ]),
            ("B", [
                ["Bbm7"], ["Eb7"], ["Abmaj7"], ["Abm7", "Db7"],
                ["Ebmaj7"], ["Cm7", "F7"], ["Fm7", "Bb7"], ["Ebmaj7"],
            ]),
            ("A3", [
                ["Ebmaj7"], ["Bbm7", "Eb7"], ["Abmaj7"], ["Abm7", "Db7"],
                ["Ebmaj7"], ["Cm7", "F7"], ["Fm7", "Bb7"], ["Ebmaj7"],
            ]),
        ],
    ),
    dict(
        id=105,
        slug="stella-by-starlight",
        title="Stella by Starlight",
        composer="Victor Young",
        original_key="Bb Major",
        tempo_bpm=120,
        meter="4/4",
        song_form="32마디 ABCD",
        difficulty="고급",
        tags="jazz standard, minor ii-V, modulation, Bb major",
        description="1944년 영화 《The Uninvited》의 곡. Bb조이지만 Em7b5–A7b9로 시작해 8마디 만에 Bbmaj7에 도착하는, 조성이 계속 흔들리는 곡. 마지막 8마디의 단조 ii-V 세 번이 백미.",
        sections=[
            ("A", "A", "Em7b5–A7b9, Cm7–F7, Fm7–Bb7로 세 번의 ii-V를 쌓고 Ebmaj7–Ab7로 Bb에 접근한다.", 1, 8),
            ("B", "B", "Bbmaj7에서 시작해 Dm7, Fmaj7를 거쳐 Am7b5–D7b9로 G을 향한다.", 9, 16),
            ("C", "C", "G7#5–Cm7–Ab7–Bbmaj7. 두 마디씩 유지되는 가장 안정된 구간.", 17, 24),
            ("D", "D", "Em7b5–A7b9 → Dm7b5–G7b9 → Cm7b5–F7b9로 반음씩 내려가 Bbmaj7에 착지.", 25, 32),
        ],
        chart=[
            ("A", [
                ["Em7b5"], ["A7b9"], ["Cm7"], ["F7"],
                ["Fm7"], ["Bb7"], ["Ebmaj7"], ["Ab7"],
            ]),
            ("B", [
                ["Bbmaj7"], ["Em7b5", "A7b9"], ["Dm7"], ["Bbm7", "Eb7"],
                ["Fmaj7"], ["Em7b5", "A7"], ["Am7b5"], ["D7b9"],
            ]),
            ("C", [
                ["G7#5"], ["G7#5"], ["Cm7"], ["Cm7"],
                ["Ab7"], ["Ab7"], ["Bbmaj7"], ["Bbmaj7"],
            ]),
            ("D", [
                ["Em7b5"], ["A7b9"], ["Dm7b5"], ["G7b9"],
                ["Cm7b5"], ["F7b9"], ["Bbmaj7"], ["Bbmaj7"],
            ]),
        ],
    ),
    dict(
        id=106,
        slug="there-will-never-be-another-you",
        title="There Will Never Be Another You",
        composer="Harry Warren",
        lyricist="Mack Gordon",
        original_key="Eb Major",
        tempo_bpm=160,
        meter="4/4",
        song_form="32마디 AABA",
        difficulty="중급",
        tags="jazz standard, ii-V, Abm7 Db7, Eb major",
        description="1942년 영화 《Iceland》의 곡. Eb의 ii-V와 Abm7–Db7(IVm7–bVII7), C7(VI7)이 반복되는 밝은 스윙. 재즈 잼에서 가장 자주 부르는 곡 중 하나.",
        sections=[
            ("A1", "A1", "Ebmaj7–Dm7b5–G7–Cm7–Bbm7–Eb7–Abmaj7–Abm7–Db7로 도는 8마디.", 1, 8),
            ("A2", "A2", "Fm7–Bb7의 ii-V로 시작해 Gm7b5–C7으로 다음 A를 준비.", 9, 16),
            ("B", "B", "Fm7–Bb7과 Gm7–C7이 번갈아 나오는 브리지.", 17, 24),
            ("A3", "A3", "A2와 같은 진행을 Bbm7–Eb7으로 마무리해 처음으로 돌아간다.", 25, 32),
        ],
        chart=[
            ("A1", [
                ["Ebmaj7"], ["Dm7b5", "G7"], ["Cm7"], ["Bbm7", "Eb7"],
                ["Abmaj7"], ["Abm7", "Db7"], ["Ebmaj7"], ["C7"],
            ]),
            ("A2", [
                ["Fm7"], ["Bb7"], ["Ebmaj7"], ["Cm7", "F7"],
                ["Fm7"], ["Bb7"], ["Ebmaj7"], ["Gm7b5", "C7"],
            ]),
            ("B", [
                ["Fm7"], ["Bb7"], ["Gm7"], ["C7"],
                ["Fm7"], ["Bb7"], ["Ebmaj7"], ["C7"],
            ]),
            ("A3", [
                ["Fm7"], ["Bb7"], ["Ebmaj7"], ["Cm7", "F7"],
                ["Fm7"], ["Bb7"], ["Ebmaj7"], ["Bbm7", "Eb7"],
            ]),
        ],
    ),
    dict(
        id=107,
        slug="solar",
        title="Solar",
        composer="Miles Davis",
        original_key="C Minor",
        tempo_bpm=140,
        meter="4/4",
        song_form="12마디",
        difficulty="중급",
        tags="jazz standard, 12-bar, minor, C minor",
        description="1954년 《Walkin'》 수록. 12마디 동안 Cm7–Fm7–Bb7–Ebmaj7–Am7b5–D7–Gm7–C7로 도는, 블루스 형식을 빌린 단조 진행. 마지막 두 마디의 ii-V가 다음 코러스를 준비한다.",
        sections=[
            ("A", "A", "Cm7–Fm7–Bb7–Ebmaj7로 IV도까지 올라갔다가 Am7b5–D7–Gm7–C7로 돌아오는 12마디.", 1, 12),
        ],
        chart=[
            ("A", [
                ["Cm7"], ["Cm7"], ["Fm7"], ["Fm7"],
                ["Bb7"], ["Bb7"], ["Ebmaj7"], ["Ebmaj7"],
                ["Am7b5"], ["D7b9"], ["Gm7"], ["C7b9"],
            ]),
        ],
    ),
    dict(
        id=108,
        slug="satin-doll",
        title="Satin Doll",
        composer="Duke Ellington",
        lyricist="Johnny Mercer",
        original_key="C Major",
        tempo_bpm=130,
        meter="4/4",
        song_form="32마디 AABA",
        difficulty="중급",
        tags="jazz standard, swing, ii-V, Abm7 Db7, C major",
        description="1953년 Duke Ellington과 Billy Strayhorn의 곡. Dm7–G7과 Em7–A7의 ii-V가 계속 이어지고, Abm7–Db7이 Cmaj7로 반음 해결되는 독특한 색을 가진다.",
        sections=[
            ("A1", "A1", "Dm7–G7, Em7–A7의 ii-V가 두 번씩, Abm7–Db7로 C에 해결.", 1, 8),
            ("A2", "A2", "A1 반복. 마지막에 Cmaj7을 유지한다.", 9, 16),
            ("B", "B", "Gm7–C7에서 Fmaj7로 가는 브리지, 마지막에 Abm7–Db7.", 17, 24),
            ("A3", "A3", "A1을 다시 연주하며 Cmaj7로 마무리.", 25, 32),
        ],
        chart=[
            ("A1", [
                ["Dm7", "G7"], ["Dm7", "G7"], ["Em7", "A7"], ["Em7", "A7"],
                ["Am7", "D7"], ["Abm7", "Db7"], ["Cmaj7"], ["Dm7", "G7"],
            ]),
            ("A2", [
                ["Dm7", "G7"], ["Dm7", "G7"], ["Em7", "A7"], ["Em7", "A7"],
                ["Am7", "D7"], ["Abm7", "Db7"], ["Cmaj7"], ["Cmaj7"],
            ]),
            ("B", [
                ["Gm7", "C7"], ["Gm7", "C7"], ["Fmaj7"], ["Fmaj7"],
                ["Am7", "D7"], ["Abm7", "Db7"], ["Cmaj7"], ["Dm7", "G7"],
            ]),
            ("A3", [
                ["Dm7", "G7"], ["Dm7", "G7"], ["Em7", "A7"], ["Em7", "A7"],
                ["Am7", "D7"], ["Abm7", "Db7"], ["Cmaj7"], ["Cmaj7"],
            ]),
        ],
    ),
    dict(
        id=109,
        slug="confirmation",
        title="Confirmation",
        composer="Charlie Parker",
        original_key="F Major",
        tempo_bpm=200,
        meter="4/4",
        song_form="32마디 AABA",
        difficulty="고급",
        tags="jazz standard, bebop, ii-V, F major",
        description="1945년 Charlie Parker의 비밥 대표곡. Fmaj7–Em7b5–A7–Dm7–G7–Cm7–F7–Bb7로 이어지는 빠른 ii-V 연쇄가 특징이다. 널리 연주되는 리드시트를 바탕으로 정리했다.",
        sections=[
            ("A1", "A1", "Fmaj7에서 Em7b5–A7b9–Dm7–G7–Cm7–F7–Bb7로 내려가는 비밥 ii-V 연쇄.", 1, 8),
            ("A2", "A2", "A1 반복.", 9, 16),
            ("B", "B", "Cm7–F7–Bbmaj7, Bbm7–Eb7–Abmaj7, Am7–D7–Abm7–Db7로 전조를 반복하는 브리지.", 17, 24),
            ("A3", "A3", "A1을 다시 연주하며 Fmaj7로 마무리.", 25, 32),
        ],
        chart=[
            ("A1", [
                ["Fmaj7"], ["Em7b5", "A7b9"], ["Dm7", "G7"], ["Cm7", "F7"],
                ["Bb7"], ["Am7", "D7"], ["Gm7", "C7"], ["Fmaj7"],
            ]),
            ("A2", [
                ["Fmaj7"], ["Em7b5", "A7b9"], ["Dm7", "G7"], ["Cm7", "F7"],
                ["Bb7"], ["Am7", "D7"], ["Gm7", "C7"], ["Fmaj7"],
            ]),
            ("B", [
                ["Cm7", "F7"], ["Bbmaj7"], ["Bbm7", "Eb7"], ["Abmaj7"],
                ["Am7", "D7"], ["Abm7", "Db7"], ["Gm7", "C7"], ["Gm7", "C7"],
            ]),
            ("A3", [
                ["Fmaj7"], ["Em7b5", "A7b9"], ["Dm7", "G7"], ["Cm7", "F7"],
                ["Bb7"], ["Am7", "D7"], ["Gm7", "C7"], ["Fmaj7"],
            ]),
        ],
    ),
]


# ---------------------------------------------------------------------------
# 마디 구간별 조성 (전조를 그대로 반영) — (섹션, 시작마디, 끝마디, 키)
# ---------------------------------------------------------------------------
KEY_PLANS = {
    "autumn-leaves": [
        ("A1", 1, 4, "Bb Major"), ("A1", 5, 8, "G Minor"),
        ("A2", 9, 12, "Bb Major"), ("A2", 13, 16, "G Minor"),
        ("B", 17, 20, "G Minor"), ("B", 21, 24, "Bb Major"),
        ("A3", 25, 28, "G Minor"), ("A3", 29, 32, "Bb Major"),
    ],
    "blue-bossa": [
        ("A", 1, 8, "C Minor"),
        ("B", 9, 12, "Db Major"), ("B", 13, 16, "C Minor"),
    ],
    "fly-me-to-the-moon": [
        ("A1", 1, 8, "C Major"), ("A2", 9, 16, "C Major"),
        ("B", 17, 24, "C Major"), ("A3", 25, 32, "C Major"),
    ],
    "misty": [
        ("A1", 1, 8, "Eb Major"), ("A2", 9, 16, "Eb Major"),
        ("B", 17, 24, "Eb Major"), ("A3", 25, 32, "Eb Major"),
    ],
    "stella-by-starlight": [
        ("A", 1, 8, "Bb Major"), ("B", 9, 16, "Bb Major"),
        ("C", 17, 24, "Bb Major"), ("D", 25, 32, "Bb Major"),
    ],
    "there-will-never-be-another-you": [
        ("A1", 1, 8, "Eb Major"), ("A2", 9, 16, "Eb Major"),
        ("B", 17, 24, "Eb Major"), ("A3", 25, 32, "Eb Major"),
    ],
    "solar": [("A", 1, 12, "C Minor")],
    "satin-doll": [
        ("A1", 1, 8, "C Major"), ("A2", 9, 16, "C Major"),
        ("B", 17, 24, "C Major"), ("A3", 25, 32, "C Major"),
    ],
    "confirmation": [
        ("A1", 1, 8, "F Major"), ("A2", 9, 16, "F Major"),
        ("B", 17, 20, "Bb Major"), ("B", 21, 24, "F Major"),
        ("A3", 25, 32, "F Major"),
    ],
}

# ---------------------------------------------------------------------------
# v9 추가 5곡 (id 110~114) — 기존 10곡은 그대로 두고 뒤에 붙인다.
#   · 코드 진행은 Real Book / iReal Pro 계열 리드시트의 통용 버전을 기준으로 했다.
#   · 한 마디에 코드가 2개 이상이면 띄어 쓴다(박을 균등 배분).
# ---------------------------------------------------------------------------
NEW_SONGS += [
    dict(
        id=110,
        slug="oleo",
        title="Oleo",
        composer="Sonny Rollins",
        lyricist="",
        original_key="Bb Major",
        tempo_bpm=240,
        meter="4/4",
        song_form="32마디 AABA",
        difficulty="고급",
        tags="jazz standard, rhythm changes, bebop, Bb major",
        description="1954년 Sonny Rollins의 리듬 체인지 곡. Gershwin의 《I Got Rhythm》 화성을 빌려 I–VI–ii–V(A)와 5도씩 내려가는 도미넌트 체인(B)으로 이루어진, 재즈 잼의 필수곡.",
        sections=[
            ("A1", "A1", "Bb6–G7–Cm7–F7의 I–VI–ii–V 턴어라운드가 두 번, Fm7–Bb7–Eb–Ebm6로 이어진다.", 1, 8),
            ("A2", "A2", "A1 반복. 마지막 마디가 Bb6로 떨어져 브리지를 준비한다.", 9, 16),
            ("B", "B", "D7–G7–C7–F7이 2마디씩 5도 하행하는 리듬 체인지 브리지.", 17, 24),
            ("A3", "A3", "A1을 다시 연주하고 Bb6로 마무리.", 25, 32),
        ],
        chart=[
            ("A1", [
                ["Bb6", "G7"], ["Cm7", "F7"], ["Bb6", "G7"], ["Cm7", "F7"],
                ["Fm7"], ["Bb7"], ["Ebmaj7"], ["Ebm6"],
            ]),
            ("A2", [
                ["Bb6", "G7"], ["Cm7", "F7"], ["Bb6", "G7"], ["Cm7", "F7"],
                ["Fm7"], ["Bb7"], ["Ebmaj7"], ["Bb6"],
            ]),
            ("B", [
                ["D7"], ["D7"], ["G7"], ["G7"],
                ["C7"], ["C7"], ["F7"], ["F7"],
            ]),
            ("A3", [
                ["Bb6", "G7"], ["Cm7", "F7"], ["Bb6", "G7"], ["Cm7", "F7"],
                ["Fm7"], ["Bb7"], ["Ebmaj7"], ["Bb6"],
            ]),
        ],
    ),
    dict(
        id=111,
        slug="polka-dots-and-moonbeams",
        title="Polka Dots and Moonbeams",
        composer="Jimmy Van Heusen",
        lyricist="Johnny Burke",
        original_key="F Major",
        tempo_bpm=72,
        meter="4/4",
        song_form="32마디 AABA",
        difficulty="중급",
        tags="jazz standard, ballad, modulation, F major",
        description="1940년 Jimmy Van Heusen과 Johnny Burke의 발라드. A는 I–vi–ii–V로 부드럽게 돌고, 브리지에서 장3도 위 A장조로 전조했다가 A7–D7–Gm7–C7로 F에 돌아오는 구조가 백미.",
        sections=[
            ("A1", "A1", "Fmaj7–Dm7–Gm7–C7의 I–vi–ii–V. 5마디 Dm7–Db7과 6마디 F–Am7–Abm7의 반음 하행이 포인트.", 1, 8),
            ("A2", "A2", "A1 반복. 마지막 마디 E7이 브리지의 A장조로 넘긴다.", 9, 16),
            ("B", "B", "Amaj7로 장3도 전조. A#dim7이 지나가고 A7–D7–Gm7–C7로 F에 귀환.", 17, 24),
            ("A3", "A3", "A1을 다시 연주하고 F6–Gm7–C7로 마무리.", 25, 32),
        ],
        chart=[
            ("A1", [
                ["Fmaj7", "Dm7"], ["Gm7", "C7"], ["Fmaj7", "Dm7"], ["Gm7", "A7"],
                ["Dm7", "Db7"], ["Fmaj7", "Am7", "Abm7"], ["Gm7", "C7"], ["Fmaj7"],
            ]),
            ("A2", [
                ["Fmaj7", "Dm7"], ["Gm7", "C7"], ["Fmaj7", "Dm7"], ["Gm7", "A7"],
                ["Dm7", "Db7"], ["Fmaj7", "Am7", "Abm7"], ["Gm7", "C7"], ["Fmaj7", "E7"],
            ]),
            ("B", [
                ["Amaj7", "A#dim7"], ["Bm7", "E7"], ["Amaj7", "F#m7"], ["Bm7"],
                ["Amaj7", "A#dim7"], ["Bm7", "E7"], ["A7", "D7"], ["Gm7", "C7"],
            ]),
            ("A3", [
                ["Fmaj7", "Dm7"], ["Gm7", "C7"], ["Fmaj7", "Dm7"], ["Gm7", "A7"],
                ["Dm7", "Db7"], ["Fmaj7", "Am7", "Abm7"], ["Gm7", "C7"], ["F6", "Gm7", "C7"],
            ]),
        ],
    ),
    dict(
        id=112,
        slug="days-of-wine-and-roses",
        title="Days of Wine and Roses",
        composer="Henry Mancini",
        lyricist="Johnny Mercer",
        original_key="F Major",
        tempo_bpm=120,
        meter="4/4",
        song_form="32마디 ABAC",
        difficulty="중급",
        tags="jazz standard, ABAC, ii-V, F major",
        description="1962년 동명 영화의 주제가(아카데미 주제가상). 2마디째 Eb7#11로 곧바로 조성을 흔들고, B는 ii–V 연쇄, C는 Am7으로 시작해 Bm7b5–E7b9로 A단조를 거쳐 F로 돌아오는 ABAC 32마디.",
        sections=[
            ("A1", "A1", "Fmaj7–Eb7#11–Am7–D7b9로 출발해 Gm7을 거쳐 Eb7로 A를 닫는다.", 1, 8),
            ("B", "B", "Am7–Dm7–Gm7–Gm7/F–Em7b5–A7b9–Dm7–G7–Gm7–C7의 ii–V 연쇄.", 9, 16),
            ("A2", "A2", "A1 반복.", 17, 24),
            ("C", "C", "Am7–Dm7–Bm7b5–E7b9로 A단조를 만들고 Am7–D7–Gm7–C7로 F에 착지.", 25, 32),
        ],
        chart=[
            ("A1", [
                ["Fmaj7"], ["Eb7#11"], ["Am7"], ["D7b9"],
                ["Gm7"], ["Gm7"], ["Eb7"], ["Eb7"],
            ]),
            ("B", [
                ["Am7"], ["Dm7"], ["Gm7"], ["Gm7/F"],
                ["Em7b5", "A7b9"], ["Dm7", "G7"], ["Gm7"], ["C7"],
            ]),
            ("A2", [
                ["Fmaj7"], ["Eb7#11"], ["Am7"], ["D7b9"],
                ["Gm7"], ["Gm7"], ["Eb7"], ["Eb7"],
            ]),
            ("C", [
                ["Am7"], ["Dm7"], ["Bm7b5"], ["E7b9"],
                ["Am7", "D7"], ["Gm7", "C7"], ["Fmaj7"], ["Gm7", "C7"],
            ]),
        ],
    ),
    dict(
        id=113,
        slug="i-will-wait-for-you",
        title="I Will Wait For You",
        composer="Michel Legrand",
        lyricist="Norman Gimbel",
        original_key="D Minor",
        tempo_bpm=120,
        meter="4/4",
        song_form="32마디 AA'",
        difficulty="중급",
        tags="jazz standard, minor key, ii-V-i, D minor",
        description="1964년 영화 《셰르부르의 우산》의 주제곡. D단조에서 D7b9–Gm7, Db7–C7로 이어지는 반음 하행과 Em7b5–A7b9의 단조 ii–V가 반복되는 32마디 AA' 형식.",
        sections=[
            ("A1", "A1", "Dm7–D7b9–Gm7–Db7–C7sus–C7으로 내려가 Bbmaj7/F–Fmaj7에서 잠시 F장조, 다시 Em7b5–A7b9로 Dm7.", 1, 16),
            ("A2", "A2", "A1 반복. 마지막 두 마디를 Dm7로 길게 끌며 마무리.", 17, 32),
        ],
        chart=[
            ("A1", [
                ["Dm7"], ["D7b9"], ["Gm7"], ["Db7"],
                ["C7sus"], ["C7", "C7b9"], ["Bbmaj7/F", "Fmaj7"], ["Em7b5", "A7b9"],
                ["Dm7"], ["D7b9"], ["Gm7", "Gm7/F"], ["Em7b5", "A7b9"],
                ["Dm7", "Bm7b5"], ["Em7b5", "A7b9"], ["Dm7"], ["Em7b5", "A7b9"],
            ]),
            ("A2", [
                ["Dm7"], ["D7b9"], ["Gm7"], ["Db7"],
                ["C7sus"], ["C7", "C7b9"], ["Bbmaj7/F", "Fmaj7"], ["Em7b5", "A7b9"],
                ["Dm7"], ["D7b9"], ["Gm7", "Gm7/F"], ["Em7b5", "A7b9"],
                ["Dm7", "Bm7b5"], ["Em7b5", "A7b9"], ["Dm7"], ["Dm7"],
            ]),
        ],
    ),
    dict(
        id=114,
        slug="what-are-you-doing-the-rest-of-your-life",
        title="What Are You Doing the Rest of Your Life?",
        composer="Michel Legrand",
        lyricist="Alan & Marilyn Bergman",
        original_key="A Minor",
        tempo_bpm=64,
        meter="4/4",
        song_form="40마디 AABA",
        difficulty="고급",
        tags="jazz standard, ballad, modulation, A minor",
        description="1969년 영화 《The Happy Ending》의 주제가. A는 Am–Am/G#–Am7/G–F#m7b5로 반음씩 내려가는 라인, B는 A장조에서 Gb장조까지 전조하는 40마디 AABA 발라드.",
        sections=[
            ("A1", "A1", "Am–Am/G#–Am7/G–F#m7b5–Fmaj7의 하행 라인 뒤 Dm7–Dm7/C–Bm7–E7b13.", 1, 8),
            ("A2", "A2", "A1 반복이되 6마디에서 Bm7b5–E7b9로 Amaj7에 해결.", 9, 16),
            ("B", "B", "Bm7–E7–Amaj7로 A장조, Abm7–Db7–Gbmaj7로 Gb장조까지 전조한 뒤 Gm7–C7–Fmaj7–E7b13.", 17, 24),
            ("A3", "A3", "A를 다시 연주하고 Fmaj7–F7#1 1–Am7/E–Bm7b5–E7b13로 A단조에 돌아와 마무리.", 25, 40),
        ],
        chart=[
            ("A1", [
                ["Am", "Am/G#"], ["Am7/G", "F#m7b5"], ["Fmaj7"], ["Fmaj7"],
                ["Dm7"], ["Dm7/C"], ["Bm7"], ["E7b13"],
            ]),
            ("A2", [
                ["Am", "Am/G#"], ["Am7/G", "F#m7b5"], ["Fmaj7"], ["Fmaj7"],
                ["Dm7"], ["Bm7b5", "E7b9"], ["Amaj7"], ["Amaj7"],
            ]),
            ("B", [
                ["Bm7", "E7"], ["Amaj7", "F#m7"], ["Bm7", "E7"], ["Amaj7"],
                ["Abm7", "Db7"], ["Gbmaj7"], ["Gm7", "C7"], ["Fmaj7", "E7b13"],
            ]),
            ("A3", [
                ["Am", "Am/G#"], ["Am7/G", "F#m7b5"], ["Fmaj7"], ["Fmaj7"],
                ["Dm7"], ["Dm7/C"], ["Bm7"], ["E7b13"],
                ["Fmaj7"], ["Bm7b5", "E7"], ["Fmaj7"], ["F7#11"],
                ["Am7/E"], ["Bm7b5", "E7b13"], ["Am"], ["Bm7b5", "E7b9"],
            ]),
        ],
    ),
]

# ---------------------------------------------------------------------------
# v13 추가 20곡 (id 115~134, 총 35곡) — 별도 모듈에서 불러온다
#   · Real Book / iReal Pro 계열 통용 리드시트 기준
#   · 보사노바 곡은 tags 에 "bossa nova" 포함 → 백킹 그루브 자동 추천
# ---------------------------------------------------------------------------
from standards_data_v13 import MORE_SONGS, MORE_KEY_PLANS  # noqa: E402

NEW_SONGS += MORE_SONGS

KEY_PLANS.update({
    "oleo": [
        ("A1", 1, 8, "Bb Major"), ("A2", 9, 16, "Bb Major"),
        ("B", 17, 24, "Bb Major"), ("A3", 25, 32, "Bb Major"),
    ],
    "polka-dots-and-moonbeams": [
        ("A1", 1, 8, "F Major"), ("A2", 9, 16, "F Major"),
        ("B", 17, 24, "A Major"), ("A3", 25, 32, "F Major"),
    ],
    "days-of-wine-and-roses": [
        ("A1", 1, 8, "F Major"), ("B", 9, 16, "F Major"),
        ("A2", 17, 24, "F Major"), ("C", 25, 32, "F Major"),
    ],
    "i-will-wait-for-you": [
        ("A1", 1, 16, "D Minor"), ("A2", 17, 32, "D Minor"),
    ],
    "what-are-you-doing-the-rest-of-your-life": [
        ("A1", 1, 8, "A Minor"), ("A2", 9, 16, "A Minor"),
        ("B", 17, 20, "A Major"), ("B", 21, 22, "Gb Major"), ("B", 23, 24, "F Major"),
        ("A3", 25, 40, "A Minor"),
    ],
})

# v13 추가 20곡의 마디 구간별 조성
KEY_PLANS.update(MORE_KEY_PLANS)

# ---------------------------------------------------------------------------
# v17 추가 30곡 (id 135~164, 총 65곡)
#   · iReal Pro 커뮤니티 차트(공개 JSON 코퍼스)의 마디별 코드를 앱 표기로 정규화
#   · 생성: python3 tools/import_ireal_v17.py
# ---------------------------------------------------------------------------
from standards_data_v17 import MORE_SONGS as MORE_SONGS_V17, MORE_KEY_PLANS as MORE_KEY_PLANS_V17  # noqa: E402

NEW_SONGS += MORE_SONGS_V17
KEY_PLANS.update(MORE_KEY_PLANS_V17)
