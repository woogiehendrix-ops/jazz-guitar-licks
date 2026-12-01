# 🎸 All The Things You Are — 재즈 기타 코드·릭 스터디

재즈 스탠다드 **All The Things You Are**(Jerome Kern, 1939)의 36마디를 교재 삼아,
**코드 화성 분석 · 재즈 기타 보이싱 · 릭(lick) 탭 연습 · 코드 진행 자동 분석**을 한 화면에서 하는 웹 애플리케이션입니다.

- **XAMPP 버전** (PHP 8 + MySQL/MariaDB + Apache): `index.php`, `api/*.php`, `sql/*.sql`
- **정적 미리보기 버전** (GitHub Pages, 설치 없이 바로): `docs/index.html`
  → 한 번도 설치하지 않고 폰·PC 브라우저에서 바로 열어 연습할 수 있습니다.

| 구분 | 주소 |
| --- | --- |
| GitHub Pages 미리보기 | https://woogiehendrix-ops.github.io/jazz-guitar-licks/ |
| XAMPP 로컬 실행 | http://localhost/jazz-guitar-apm/ |

> 두 버전은 **같은 화면, 같은 화성 엔진**으로 동작합니다.
> Pages 버전은 내장 데이터 + `localStorage`에 저장하고, XAMPP 버전은 MySQL에 저장합니다.

---

## 1. 무엇을 할 수 있나요

### ① 스탠다드 차트 (36마디 리드시트)
- A1(1–8) · A2(9–16) · B(17–24) · C/A'(25–36) 섹션별 리드시트를 한눈에.
- 마디마다 **코드 · 로마 숫자 기능(vi7, ii7, V7, Imaj7 …) · 키 센터** 표시.
- 마디를 누르면 오른쪽 패널에 그 마디의 **화성 해설 · 추천 스케일 · 가이드톤(3도/7도)** 이 나옵니다.

### ② 재즈 기타 코드 보이싱 + 손가락 번호
- 코드마다 **Shell / Drop 3 / Drop 2** 보이싱을 지판 다이어그램으로 표시.
- 각 점 안에 **권장 손가락 번호(1=검지, 2=중지, 3=약지, 4=소지)**, 줄/프렛 위치, 바레 표시.
- **스트럼 / 아르페지오 / 반복** 재생 (Web Audio 클린 기타 톤).
- 코드톤(R·3·5·7)을 지판 전체에 표시해 어디를 짚어야 하는지 바로 확인.

### ③ 릭(Lick) 라이브러리 — 음별 화성 해설
- All The Things You Are의 주요 진행에 맞춘 **릭 18개** 수록.
  (`ii-V-I in Ab/C/Eb/G/E`, `Dominant 7th Altered`, `Minor ii-V-i`, `Tritone Substitution`, `Diminished Passing`, `Chromatic Line`, `Turnaround` …)
- 릭을 열면:
  1. 지판 위에 **연주 순서(1, 2, 3…)와 프렛 포지션** 표시,
  2. 6줄 **ASCII 탭**,
  3. **음표별 분석 표** — 음이름, 줄/프렛, 코드 대비 인터벌(`R`, `b3`, `5`, `b7 (가이드톤)`, `9 (텐션)`, `b9 (얼터드)`, `Chromatic Approach`), 그리고 짧은 해설
     (예: *"Bbm7의 b7(Ab). 여기서 Eb7의 3도 G로 반음 내려가면 ii-V 연결이 자연스럽다."*)
- 표의 음을 **클릭**하거나 **재생**하면 지판의 해당 프렛과 설명이 실시간으로 하이라이트됩니다.
- 템포 슬라이더 · 반복 · 메트로놈 · **백킹 코드** 재생.

### ④ 코드 진행 자동 분석기
`Dm7 G7 Cmaj7 A7alt` 처럼 코드를 입력하면
- **조성 추정**(확신도 포함) · 코드별 **로마 숫자/스케일/가이드톤**,
- **ii-V-I / ii-V / 세컨더리 도미넌트 / 트라이톤 대리 / 패싱 디미니시드** 자동 검출,
- DB에서 **어울리는 릭 추천**(재생 버튼 포함).

### ⑤ 곡 & 릭 추가·수정·삭제 (CRUD)
- **곡 추가**: 제목/작곡가/키/템포와 함께 **리드시트 텍스트**를 붙여넣으면
  마디·코드·로마 숫자·스케일을 자동 분석해 저장합니다.
- **릭 추가**: 6줄 ASCII 탭을 붙여넣으면 줄/프렛/음이름/MIDI/인터벌을 자동 계산해 저장합니다.

---

## 2. XAMPP 설치부터 실행까지 (5분)

### 2-1. XAMPP 설치
1. https://www.apachefriends.org/ko/index.html 에서 **PHP 8.x 포함 버전**을 내려받아 설치합니다.

### 2-2. 폴더 복사
내려받은(또는 clone한) 이 프로젝트 폴더를 XAMPP의 `htdocs` 안에 복사합니다.

```
C:\xampp\htdocs\jazz-guitar-apm\          (Windows)
/Applications/XAMPP/htdocs/jazz-guitar-apm/   (macOS)
/opt/lampp/htdocs/jazz-guitar-apm/        (Linux)
```

최종적으로 `htdocs/jazz-guitar-apm/index.php` 가 있어야 합니다.

### 2-3. Apache · MySQL 실행
**XAMPP Control Panel**에서 `Apache` 와 `MySQL` 의 **Start** 버튼을 누릅니다.
(둘 다 초록색이 되면 준비 완료)

### 2-4. 데이터베이스 만들기 (phpMyAdmin)
1. 브라우저에서 http://localhost/phpmyadmin 접속
2. 상단 **가져오기(Import)** 탭 → **파일 선택** → `sql/schema.sql` → **실행(Go)**
   (`jazz_guitar_db` 데이터베이스와 테이블이 만들어집니다)
3. 다시 **가져오기** → `sql/seed_attya.sql` → **실행**
   (All The Things You Are 36마디 + 릭 18개가 채워집니다)

> ⚠️ 순서 중요: **schema.sql → seed_attya.sql**

### 2-5. 접속
브라우저에서 **http://localhost/jazz-guitar-apm/** 를 엽니다.

접속 정보는 `config/db.php` 에 있습니다 (XAMPP 기본값).

```php
host: localhost   user: root   password: ''   db: jazz_guitar_db   charset: utf8mb4
```

MySQL 비밀번호를 설정했다면 `config/db.php` 의 `JGA_DB_PASS` 를 고치세요.

### 2-6. 잘 안 될 때
| 증상 | 해결 |
| --- | --- |
| 화면은 뜨는데 상단에 "MySQL에 연결되지 않았습니다" | MySQL이 실행 중인지 확인 → `sql/schema.sql` 가져오기 여부 확인 |
| `Unknown database 'jazz_guitar_db'` | `sql/schema.sql` 을 먼저 가져오기 |
| `Access denied for user 'root'` | `config/db.php` 의 user/password 수정 |
| `could not find driver` | `php.ini` 에서 `extension=pdo_mysql` 주석 해제 후 Apache 재시작 |
| 포트 80 충돌 (Apache가 안 켜짐) | XAMPP Config → httpd.conf 의 `Listen 80` 을 `8080` 으로 바꾸고 http://localhost:8080/jazz-guitar-apm/ |
| DB 없이 화면만 보고 싶다 | 그래도 화면은 열립니다. 내장 JSON 데이터로 차트·릭 연습이 가능합니다. |

---

## 3. 폴더 구조

```
jazz-guitar-apm/
├── index.php               # XAMPP 진입 페이지 (차트/분석기/릭/관리)
├── config/
│   └── db.php              # DB 접속 설정 + 연결 실패 시 안내(JSON)
├── lib/
│   ├── theory.php          # 화성 엔진: 코드 파싱·스케일·조성 추정·진행 패턴 분석
│   ├── repository.php      # PDO CRUD (곡/마디/코드/릭)
│   └── http.php            # JSON 응답/입력 파싱/DB 확인
├── api/
│   ├── songs.php           # 곡 목록·상세·추가·수정·삭제
│   ├── measures.php        # 마디 조회(코드·릭 포함)
│   ├── licks.php           # 릭 목록·상세·추가·수정·삭제
│   └── analyze.php         # 코드 진행 분석 + 릭 추천
├── sql/
│   ├── schema.sql          # DB/테이블 생성
│   └── seed_attya.sql      # All The Things You Are 시드 데이터
├── data/                   # 시드와 동일한 JSON(단일 원본)
│   ├── attya.json          # 36마디 분석 + 섹션
│   ├── licks.json          # 릭 18개 (탭/음표/음별 해설)
│   └── voicings.json       # 보이싱 라이브러리(코드 성질별)
├── assets/
│   ├── shell.html          # 화면 골격(XAMPP/정적 공용)
│   ├── css/style.css
│   └── js/
│       ├── theory.js       # 화성 엔진(JS, PHP와 동일 규칙)
│       ├── fretboard.js    # 지판/다이어그램 SVG 렌더러
│       ├── audio.js        # Web Audio 기타 톤·메트로놈·릭 재생
│       └── app.js          # UI (차트·패널·분석기·라이브러리·CRUD)
├── docs/                   # GitHub Pages 정적 버전 (빌드 산출물)
│   ├── index.html
│   ├── assets/…
│   └── data/attya-data.js
├── tests/
│   ├── theory_test.php     # 화성 엔진 점검
│   ├── parity_dump.php/.js # PHP ↔ JS 결과 동일성 확인
│   └── …
├── tools/
│   ├── licks_data.py       # 릭 원본 데이터(파이썬)
│   ├── generate_data.py    # data/*.json + sql/seed_attya.sql 생성·검증
│   └── build_docs.py       # docs/ 정적 버전 빌드
└── README.md
```

---

## 4. DB 구조

| 테이블 | 설명 |
| --- | --- |
| `songs` | 곡 메타(제목, 작곡가, 원키, 템포 BPM, 박자, 형식, 난이도, 설명) |
| `sections` | 섹션(A1/A2/B/C)과 키 센터 |
| `measures` | 마디 번호, 섹션, 키 센터, 코드 요약, 화성 해설, 보이싱 힌트 |
| `chords` | 마디 안 코드(박 위치, 코드명, 성질, 로마 숫자, 기능, 추천 스케일, 가이드톤, 스케일 구성음) |
| `licks` | 릭(제목, 진행 패턴, 진행, 키, 난이도, 포지션, 템포, 6줄 탭, 음표 JSON, 설명, 팁) |
| `measure_licks` | 마디 ↔ 릭 매핑 |

`licks.notes_json` 한 음마다 아래를 담습니다.

```json
{
  "index": 4, "string": 2, "fret": 9, "note": "Ab4", "midi": 68, "freq": 415.3,
  "beat": 1.0, "dur": 0.5, "chord": "Bbm7",
  "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide",
  "comment": "Bbm7의 b7(Ab). 여기서 Eb7의 3도 G로 반음 내려가면 ii-V 연결이 자연스럽다.",
  "finger": 2
}
```

---

## 5. All The Things You Are — 수록 내용

36마디 전체를 **키 센터 / 로마 숫자 / 스케일 / 가이드톤**과 함께 수록했습니다.

| 섹션 | 마디 | 키 센터 | 주요 진행 |
| --- | --- | --- | --- |
| A1 | 1–8 | Ab Major → C Major | `Fm7 Bbm7 Eb7 Abmaj7 Dbmaj7 Dm7 G7 Cmaj7 Cmaj7` |
| A2 | 9–16 | Eb Major → G Major | `Cm7 Fm7 Bb7 Ebmaj7 Abmaj7 Am7 D7 Gmaj7 Gmaj7` |
| B | 17–24 | G Major → E Major → F minor | `Am7 D7 Gmaj7 Gmaj7 F#m7 B7 Emaj7 C7#5` |
| C/A' | 25–36 | Ab Major | `Fm7 Bbm7 Eb7 Abmaj7 Dbmaj7 Dbm7 Cm7 Bdim7 Bbm7 Eb7 Abmaj7 G7alt` |

- 대체 코드: 24마디 `C7alt`, 30마디 `Gb7`, 36마디 `C7alt` 도 함께 표기했습니다.
- 릭 18개는 위 진행(Ab/C/Eb/G/E의 ii-V-I, C7alt, Dbmaj7–Dbm7–Cm7–B°7 라인, 턴어라운드, 트라이톤 대리, 인클로저 등)에 맞춰 배치되어 있습니다.

---

## 6. 곡/릭 추가 문법

### 리드시트(곡 추가)
```
[A1]
Fm7 | Bbm7 | Eb7 | Abmaj7 | Dbmaj7 | Dm7 G7 | Cmaj7 | Cmaj7
[A2]
Cm7 | Fm7 | Bb7 | Ebmaj7 | Abmaj7 | Am7 D7 | Gmaj7 | Gmaj7
```
- `[섹션]` 으로 구역을 나눕니다.
- `|` 로 마디를 구분합니다.
- 한 마디에 코드가 2개면 `Dm7 G7` 처럼 띄어 씁니다(2박·4박 배치).
- 저장 시 각 마디의 조성·로마 숫자·스케일·가이드톤이 자동 계산됩니다.

### 탭(릭 추가)
```
e|-----------------------9--8--|
B|------9--11-9--------------|
G|---10----------10----------|
D|11----------------11-10----|
A|---------------------------|
E|---------------------------|
```
줄/프렛/음이름과 코드 대비 인터벌이 자동으로 계산되어 저장됩니다.

---

## 7. 개발자용

```bash
# 화성 엔진(PHP) 자체 점검
php tests/theory_test.php

# 데이터 재생성 (릭 원본 → JSON + seed SQL). 검증 리포트 포함
python3 tools/generate_data.py --check
python3 tools/generate_data.py

# 정적(GitHub Pages) 버전 다시 빌드
python3 tools/build_docs.py

# PHP ↔ JS 분석 결과 동일성 확인
php tests/parity_dump.php > /tmp/php.json && node tests/parity_dump.js > /tmp/js.json
```

화성 엔진(`lib/theory.php` ↔ `assets/js/theory.js`)은 같은 규칙으로 구현되어
같은 코드 진행에 대해 동일한 조성·로마 숫자·패턴을 돌려줍니다.

---

## 8. 크레딧

- **All The Things You Are** — music by Jerome Kern, lyrics by Oscar Hammerstein II (1939).
  이 저장소는 학습 목적으로 화성 분석과 연주 예시(릭)를 정리한 것입니다.
- 코드 보이싱/릭은 교육용으로 작성한 예시이며, 정답은 연주자마다 다를 수 있습니다.
- 화면·엔진 구현: HTML/CSS/Vanilla JS + PHP 8 (PDO) + MySQL/MariaDB.

## 라이선스

코드: MIT. 곡의 저작권은 원저작권자에게 있으며, 이 저장소에는 코드 진행(화성) 분석과 교육용 연주 예시만 포함합니다.
