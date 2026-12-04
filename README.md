# 🎸 재즈 기타 스탠다드 65곡 — 코드·릭 스터디

재즈 스탠다드 **65곡**의 코드 진행을 교재로,
**화성 분석 · 재즈 기타 보이싱 · 릭 40종 연습 · 지판으로 만드는 릭 악보**를 한 화면에서 하는 웹 애플리케이션입니다.

- **XAMPP 버전** (PHP 8 + MySQL/MariaDB + Apache): `index.php`, `api/*.php`, `sql/*.sql`
- **정적 미리보기 버전** (GitHub Pages, 설치 없이 바로): `docs/index.html`
  → 한 번도 설치하지 않고 폰·PC 브라우저에서 바로 열어 연습할 수 있습니다.

| 구분 | 주소 |
| --- | --- |
| GitHub Pages 미리보기 | https://woogiehendrix-ops.github.io/jazz-guitar-licks/ |
| XAMPP 로컬 실행 | http://localhost/jazz-guitar-apm/ |
| 락 앱 (한 페이지 전환) | 상단 **🎷 재즈 ↔ 🤘 락 MIDI** 필 — Pages는 `/rock/`, InfinityFree는 `/rock/`, XAMPP는 `../rock-guitar-midi-tab/` |

> 두 버전은 **같은 화면, 같은 화성 엔진**으로 동작합니다.
> Pages 버전은 내장 데이터 + `localStorage`에 저장하고, XAMPP 버전은 MySQL에 저장합니다.

---

## v21 — 가짜 멜로디 제거 · 원곡 MIDI 59곡 내장 (2026-12-04)

사용자 피드백: “모든 곡이 멜로디 엉망”, “인터넷에 이미 mid파일은 널려있는데 왜 이모양”.

- **자동 생성 테마 멜로디(가짜 선율) 완전 제거** — `melody.js`·`melody-data.js`(65곡 자동 생성 선율)를 삭제하고, 백킹 이벤트에 `melody` 가 섞이지 않게 했습니다. 백킹은 **드럼 · 워킹 베이스 · 피아노 컴핑**만 연주합니다.
- **원곡 MIDI 59곡 내장** — `data/midi/*.mid` + `manifest.json`. The Real Book MIDI 아카이브(50곡) · midiworld · bitmidi 에서 받아 전곡 `MThd`·트랙·마디(16마디 이상)·템포를 검증했습니다.
- **곡 화면에 [🎼 원곡 MIDI] / [🎹 코드 반주] 선택** — 원곡 MIDI 가 있는 곡은 기본이 원곡 MIDI 재생이고, 필요하면 iReal Pro식 코드 반주로 바꿀 수 있습니다. 원곡 MIDI 모드에서는 락 앱과 같은 **트랜스포트·타임라인·멀티트랙 믹서**가 붙고, 믹서에서 멜로디 트랙만 끄고 반주만 들을 수 있습니다.
- **차트 학습은 그대로** — 원곡 MIDI 를 틀어도 화성 분석·보이싱·가이드톤·지판은 기존 스탠다드 데이터 그대로이고, 재생 위치가 차트 마디를 따라 하이라이트됩니다(원곡 길이와 차트 길이가 달라 비율로 표시).
- **원곡 MIDI 를 못 구한 6곡**(Polka Dots and Moonbeams · I Will Wait For You · Billie’s Bounce · Along Came Betty · Birk’s Works · Softly, as in a Morning Sunrise)은 **가짜 멜로디 없이 코드 반주만** 연주합니다.
- 테스트: `backing_test` 34 · `melody_test` 4(가짜 멜로디 가드) · `pitch_audit` 37 · `transpose` 11 · `tuner` 9 · `standards_test.py` 65곡 전부 통과.

## 0. v20 — 원곡 .mid 가져오기 · 리얼 음원 (2026-12-04)

- **`.mid` 가져오기 (재즈 앱에도 추가)** — 곡 선택 줄의 `＋ .mid 가져오기`로 Standard MIDI File 을 올리면, 마디마다 화성을 분석해 **코드 차트(Dm7 | G7 | Cmaj7 …)** 를 자동으로 만들고, 원곡 MIDI 트랙을 그대로 재생합니다. 차트·스케일·가이드톤·보이싱 학습은 기존과 똑같이 동작합니다.
- **리얼 음원** — 백킹 트랙(피아노 컴핑·업라이트 베이스·재즈 기타 멜로디·드럼)이 공개 GM 사운드폰트 샘플로 울립니다. 오프라인이면 내장 신스로 폴백. 스윙 라이드 패턴·2·4박 하이햇/림·보사노바 클라베·워킹 베이스는 그대로 유지됩니다.
- **MIDI 재생 패널** — 가져온 곡은 락 앱과 같은 Studio 트랜스포트(재생/정지/처음으로·배속 칩·키 이조·A-B 루프·메트로놈)와 멀티트랙 믹서·타임라인으로 재생됩니다. 재생 중인 마디가 차트에서 하이라이트되고 자동 스크롤합니다. 마디를 누르면 그 마디로 이동합니다.
- 가져온 곡은 브라우저(localStorage `jga:midi:songs`)에 저장되어 정적·PHP 배포본 어디서든 다시 열 수 있습니다.
- 테스트: `node tests/melody_test.js` 12 · `backing` 35 · `pitch_audit` 37 · `transpose` 11 · `tuner` 9 · `python3 tests/standards_test.py` OK · 백킹 불협 감사 위반 0.


## 0-1. v19 — 멜로디·박자 전면 재구축 (2026-12-04)

- **박자 격자를 하나로 통일**: 스윙 곡의 모든 멜로디 음은 1/3박 격자 위에만 놓입니다. 엇박 8분음표는 반드시 `박 + 2/3`(드럼 라이드 스킵과 같은 값)이고, 예전처럼 0.5박 스트레이트 8분음표가 한 마디 안에 섞이지 않습니다. 보사노바는 1/2박 격자만 씁니다. 65곡 × 두 그루브 전수 검사에서 **격자 이탈 0**.
- **가이드톤 골격 + 스케일 계단**: 마디의 화성(3·7도)에 닿는 음을 먼저 정하고 그 사이를 음계 계단으로 잇습니다. 프레이즈는 4마디(진술 a · 응답 b · 진술 a · 카덴스 c)이고 카덴스는 길게 착지하며 마디 끝을 비웁니다. 강박(1·3박)은 코드톤, 인접 음 진행 비율 78%.
- **곡별 데이터**: `data/melodies.json`(216KB)에 65곡 × 스윙/보사노바 선율을 마디·박자·코드 서명과 함께 저장하고 `assets/js/melody-data.js`로 싣습니다. 서명이 코드 차트와 다르거나 사용자가 만든 곡이면 같은 엔진이 즉석에서 만듭니다.
- **박자표 반영**: `meter`가 3/4인 곡(Footprints)은 이제 3박 마디로 반주·멜로디가 흐릅니다.
- 원곡의 저작권 있는 헤드 멜로디를 그대로 옮긴 것이 아니라, 각 곡의 화성·박자·형식에 맞춰 만든 **연습용 테마 선율**입니다.
- 테스트: `node tests/melody_test.js` 12개(격자·마디 범위·곡별 데이터 1:1 포함) + `backing_test` 35 · `pitch_audit` 37 · `transpose` 11 · `tuner` 9 통과.

## 0-1. v18 — 멜로디 추가 · 켜기/끄기 콤보상자 (2026-12-04)

- **리드 멜로디**: 65곡 모두 백킹 위에 테마 선율이 함께 재생됩니다. 곡의 코드·스케일·섹션 형식(AABA 등)을 따라 8마디 테마를 만들고, 같은 코드 진행이 돌아오는 섹션은 같은 선율을 다시 씁니다. 스윙은 셋잇단 8분음표, 보사노바는 스트레이트 8분음표 리듬입니다.
  - 원곡의 저작권 있는 멜로디를 그대로 옮긴 것이 아니라, 각 곡의 화성·리듬에 맞춰 만든 **연습용 테마 선율**입니다. 코드 차트만 있는 사용자 곡에도 자동으로 붙습니다.
- **멜로디 콤보상자**: 백킹 바 믹서의 `멜로디: 켜기 / 끄기`. 재생 중에 바꿔도 즉시 반영되고, 옆 슬라이더로 볼륨을 조절합니다.
- **이조**: 키를 ±6반음 옮기면 멜로디도 정확히 같은 반음만큼 함께 이동합니다(리듬·프레이즈 그대로).
- **불협화음 전수 감사**: `node tools/audit_melody_harmony.js` — 65곡 × 스윙/보사노바 × 8키(1,040회 재생)에서 멜로디↔베이스/컴핑 동시발음 445,704쌍의 단2도·b9 충돌 **0**, 강박 스케일 이탈 **0**.
- 테스트: `node tests/melody_test.js` (9개) + 기존 `backing_test` 35 · `pitch_audit` 37 · `transpose` 11 · `tuner` 9 · `standards_test.py` 통과.

## 1. 수록 곡 (65곡)

| # | 곡 | 키 | 마디 | 형식 |
| --- | --- | --- | --- | --- |
| 1 | All The Things You Are | Ab Major | 36 | A1–A2–B–C |
| 2 | Autumn Leaves | G Minor | 32 | AABA |
| 3 | Blue Bossa | C Minor | 16 | AA' |
| 4 | Fly Me to the Moon | C Major | 32 | AABA |
| 5 | Misty | Eb Major | 32 | AABA |
| 6 | Stella by Starlight | Bb Major | 32 | ABCD |
| 7 | There Will Never Be Another You | Eb Major | 32 | AABA |
| 8 | Solar | C Minor | 12 | 12마디 |
| 9 | Satin Doll | C Major | 32 | AABA |
| 10 | Confirmation | F Major | 32 | AABA |
| 11 | Oleo | Bb Major | 32 | AABA (리듬 체인지) |
| 12 | Polka Dots and Moonbeams | F Major | 32 | AABA |
| 13 | Days of Wine and Roses | F Major | 32 | ABAC |
| 14 | I Will Wait For You | D Minor | 32 | AA' |
| 15 | What Are You Doing the Rest of Your Life? | A Minor | 40 | AABA |
| 16 | Autumn in New York | F Major | 32 | AABA |
| 17 | All of Me | C Major | 32 | AABA |
| 18 | Blue Monk | Bb Blues | 12 | 12마디 블루스 |
| 19 | Billie's Bounce | F Blues | 12 | 12마디 블루스 |
| 20 | Now's the Time | F Blues | 12 | 12마디 블루스 |
| 21 | Take the "A" Train | C Major | 32 | AABA |
| 22 | On Green Dolphin Street | Eb Major | 32 | AABA |
| 23 | Summertime | A Minor | 16 | AB |
| 24 | So What | D Minor (Dorian) | 32 | AABA |
| 25 | Impressions | D Minor (Dorian) | 32 | AABA |
| 26 | Giant Steps | B / G / Eb | 16 | 16마디 |
| 27 | Nardis | E Minor | 16 | AB |
| 28 | Black Orpheus (Manhã de Carnaval) | A Minor | 32 | AABA (보사노바) |
| 29 | The Girl from Ipanema | F Major | 32 | ABA (보사노바) |
| 30 | Wave | D Major | 32 | AABA (보사노바) |
| 31 | Recorda Me | A Minor | 32 | AABA (라틴/보사노바) |
| 32 | Alone Together | D Minor | 32 | AABA |
| 33 | Have You Met Miss Jones? | F Major | 32 | AABA |
| 34 | Just Friends | G Major | 32 | ABAC |
| 35 | My Funny Valentine | C Minor | 32 | AABA |

### 2026-12 추가 30곡 (36~65번)

| # | 곡 | 키 | 마디 | 형식 |
| --- | --- | --- | --- | --- |
| 36 | Four | Eb Major | 32 | 32마디 A–B–A–C |
| 37 | Donna Lee | Ab Major | 32 | 32마디 A–B |
| 38 | Ornithology | G Major | 32 | 32마디 A–B–A–C |
| 39 | Anthropology | Bb Major | 32 | 32마디 A–A–B–A |
| 40 | How High the Moon | G Major | 32 | 32마디 A–B–A–C |
| 41 | Tune Up | D Major | 32 | 32마디 A(16)×2 |
| 42 | Doxy | Bb Major | 16 | 16마디 |
| 43 | Joy Spring | F Major | 32 | 32마디 A–B–C–A |
| 44 | Along Came Betty | Ab Major | 32 | 32마디 A–B–C |
| 45 | Blues for Alice | F Major | 12 | 12마디 블루스 |
| 46 | Au Privave | F Major | 12 | 12마디 블루스 |
| 47 | Straight, No Chaser | Bb Major | 12 | 12마디 블루스 |
| 48 | Mr. P.C. | C Minor | 12 | 12마디 단조 블루스 |
| 49 | Equinox | C# Minor | 12 | 12마디 단조 블루스 |
| 50 | Birk's Works | F Minor | 12 | 12마디 단조 블루스 |
| 51 | Body and Soul | Db Major | 32 | 32마디 A–A–B–A |
| 52 | 'Round Midnight | Eb Minor | 41 | 32마디 (인트로 8 + A–B–A + 코다) |
| 53 | In a Sentimental Mood | D Minor | 32 | 32마디 A–A–B–A |
| 54 | Yesterdays | D Minor | 16 | 16마디 |
| 55 | Softly, as in a Morning Sunrise | C Minor | 32 | 32마디 A–A–B–A |
| 56 | Song for My Father | F Minor | 24 | 24마디 A–B–A |
| 57 | Nica's Dream | Bb Minor | 32 | 32마디 A–B |
| 58 | Footprints | C Minor | 24 | 24마디 (3/4) |
| 59 | Maiden Voyage | D Major | 32 | 32마디 A–B–A–B |
| 60 | Cantaloupe Island | F Minor | 16 | 16마디 |
| 61 | Corcovado | C Major | 32 | 32마디 A–B–A–C |
| 62 | Desafinado | F Major | 64 | 64마디 A–A–B–A |
| 63 | Chega de Saudade | D Minor | 76 | 76마디 (인트로 8 + A–B–C–D) |
| 64 | One Note Samba | Bb Major | 40 | 40마디 A–B–A |
| 65 | Triste | A Major | 32 | 32마디 A–B |

각 곡은 **섹션 · 마디별 코드 · 키센터 · 로마숫자 · 스케일 · 가이드톤 · 코드톤 · 어울리는 릭**을 모두 갖고 있습니다. (65곡 · 1857마디)

---

## 2. 화면은 3개 흐름으로 단순합니다

> 상단 헤더의 **🎷 재즈 / 🤘 락 MIDI** 필로 락 기타 MIDI·TAB 앱(`../rock-guitar-midi-tab/`, 배포 시 `/rock/`)과 바로 오갈 수 있습니다.
> Pages 배포본에는 락 앱 정적판이 `docs/rock/` 으로 함께 들어갑니다.

### ① 스탠다드 차트
- 상단 **곡 선택 드롭다운 + 곡 칩(최근 3곡)**으로 한 번에 곡을 바꿉니다.
- **🎚️ 튜너** (헤더) — 마이크 크로매틱 튜너. Standard / Eb / Drop D 프리셋, 줄별 기준음 재생, ±5 cent IN TUNE 표시.
- 곡 헤더 아래 **▶ 백킹 재생 바** — iReal Pro처럼 코드 차트만으로 **드럼 · 워킹 베이스 · 컴핑**을 자동 연주합니다.
  - **워킹 베이스(v15·v16)**: 1박 루트 · 2박 5도 · 3박 가이드톤(3/7) · 4박은 **다음 마디 코드**의 근음으로 반음·온음 접근. 슬래시 코드는 적힌 베이스음(`Am/G#` → G#)을 치고, 한 마디에 코드가 2개(2박씩)면 2박은 5도/3도 코드톤으로 처리해 반음 충돌이 없습니다. 곡(구간) 마지막 마디는 근음으로 착지하며, 음역은 A1~G3 안에서 순차로 움직입니다.
  - **다이내믹·그루브(v16)**: 연주하듯 강약이 붙습니다. 베이스 1박 0.86~0.95 · 2박 0.69~0.75 · 3박 0.80~0.85 · 4박 어프로치 0.77~0.84, 약한 음은 로우패스가 낮아 먹먹하고 강한 음은 컷오프가 열려 단단합니다. 4마디 프레이즈 2마디째(3박 앞 `2+2/3`)에 짧은 **스킵/고스트 노트**(dur 0.22 · vel 0.32~0.42)가 들어가고, 16마디마다 4박 앞에도 한 번 더 들어갑니다.
  - **보사노바 베이스**: 스윙 워킹 대신 1박 루트(점4분) + 2.5박 5도 + 3.5박 다음 근음 접근의 투필 패턴
  - **컴핑 리듬 변주**: Charleston · 2박 뒤 push · 3-hit · 2+2/3 싱커페이션 등 6종 리듬을 마디·프레이즈별로 변주하며 타격마다 vel 0.45~0.98, **보이스 리딩**으로 직전 코드의 3·7도에서 가장 적게 움직이는 옥타브(C3~B4)를 골라 잡습니다.
  - **드럼 다이내믹**: 라이드 1·3박 강(0.90) / 2·4박 약(0.73), 스윙 스킵 노트는 0.33~0.50의 가벼운 터치, 2·4박 풋 하이햇과 림샷, 4마디 프레이즈 끝(및 8마디째)에 가벼운 스네어·킥 컴핑 액센트. 모든 음에 0~6ms 시드 기반 휴머나이즈(같은 곡은 항상 같은 그루브).
  - **스윙 / 보사노바** 그루브(곡에 맞는 그루브를 추천, 수동 전환 가능), **4박 카운트인**
  - **믹서**: 드럼 · 워킹 베이스 · 컴핑 각각 켜기/끄기 + 볼륨
  - **구간 반복**: 전체 곡 / 섹션(`A1` `A2` `B` `C`) / 시작~끝 마디 지정
  - 재생 중인 **마디 카드가 초록 테두리로 깜빡이고** `1·2·3·4` 박자 인디케이터가 따라갑니다
  - **템포 슬라이더 · 키 이조와 100% 연동** — 이조하면 베이스·컴핑도 이조된 코드로 연주합니다
- 곡 헤더 오른쪽 **키 이조 컨트롤(`−` / 키 배지 / `+` / `원키`)** 로 **−6 ~ +6 반음** 실시간 이조. 키 배지·섹션 조성·마디 코드(슬래시 베이스 포함)·스케일·가이드톤·텐션·보이싱 지판·릭 음별 표기·Web Audio 재생이 모두 같은 반음만큼 함께 움직입니다. 원본 데이터는 그대로 두고 표시·분석·오디오 레이어에서만 이조하며, 플랫/샵 표기는 이조된 조성의 조표를 따릅니다. 곡을 바꾸면 자동으로 원키(0)로 돌아갑니다.
- 마디 칸 안에 연주에 바로 쓰는 정보가 같이 나옵니다: **추천 스케일 · 가이드톤(3·7) · 추천 텐션 · 화성 역할 배지**(`ii–V`, `토닉`, `도미넌트`, `세컨더리 V`, `전조` …).
- 마디를 누르면 오른쪽 패널에 **화성 해설 · 스케일 · 가이드톤 · 코드 보이싱 · 추천 텐션 · 어울리는 릭**이 나옵니다.
- 보이싱 아래 **스케일 지판 · CAGED** — 현재 마디 코드의 **스케일음(S) · 가이드톤(3·7) · 루트(R)** 를 0~15프렛 6줄 전체 지판에 색으로 표시합니다. **전체 / 포지션 1~5** 버튼으로 넥 구간을 좁혀 연습하고, **음이름 ↔ 도수** 표기를 바꿀 수 있으며, 지판의 음을 누르면 소리가 납니다(키 이조 반영).
- 코드를 누르면 스트럼/아르페지오로 소리를 들어볼 수 있습니다.
- 차트 오른쪽 **`+ 새 곡 추가`** 버튼 → 제목·키·템포·코드 차트만 넣으면 자동 화성 분석 후 바로 차트에 추가됩니다.
- 곡 제목 옆 **`✏️ 곡 수정`** → 지금 보고 있는 곡의 제목·키·템포·코드 차트가 채워진 창이 열리고, 저장하면 마디·화성이 다시 분석되어 즉시 반영됩니다(DB `songs.php` PUT / Pages `localStorage`).
- **`🗑 삭제`** → 확인 후 곡과 그 마디·코드·릭 연결을 지우고 **다음 곡으로 자동 전환**합니다.
- 모바일에서 곡을 바꾸면 화면이 차트 위에 그대로 있고, **마디를 직접 눌렀을 때만** 아래 해설 패널로 부드럽게 내려갑니다.

### ② 릭 악보 만들기 (인터랙티브 릭 악보 에디터)
- **기타 지판을 클릭**하면 음이 순서대로 **6줄 타브 악보(TAB) + 마디선**으로 그려집니다.
- 박자 선택: **4분 · 8분 · 셋잇단 8분 · 16분 · 쉼표**
- **되돌리기 / 지우기**, 마디·박 위치 표시.
- **기준 코드**(예: `Dm7 G7 Cmaj7`)를 넣으면 각 음의 **코드톤 / 텐션 / 어프로치** 역할을 자동 분석하고, 지판에 코드톤을 옅게 표시합니다.
- **Web Audio 미리듣기** 후 제목을 넣고 **내 릭으로 저장**(XAMPP: MySQL `api/licks.php`, Pages: `localStorage`).

### ③ 릭 라이브러리 · 진행 분석
- 기본 릭 **40개**(ii–V–I · 단조 ii–V–i · 7alt/7#11/홀 톤/비밥 도미넌트 · 트라이톤 대리 · 턴어라운드 · 블루스 · Maj7/m7 솔로) + 내가 만든 릭을 검색·난이도 필터로 찾고, 지판/탭/음별 해설을 봅니다.
- 코드 진행을 입력하면 **조성 추정 · 로마숫자/스케일 · ii-V-I/트라이톤 대리/패싱 디미니시드 검출 · 어울리는 릭 추천**.

---

## 3. XAMPP 설치부터 실행까지 (5분)

### 3-1. XAMPP 설치
1. https://www.apachefriends.org/ko/index.html 에서 **PHP 8.x 포함 버전**을 내려받아 설치합니다.

### 3-2. 폴더 복사
프로젝트 폴더를 XAMPP의 `htdocs` 안에 복사합니다.

```
C:\xampp\htdocs\jazz-guitar-apm\          (Windows)
/Applications/XAMPP/htdocs/jazz-guitar-apm/   (macOS)
/opt/lampp/htdocs/jazz-guitar-apm/        (Linux)
```

### 3-3. Apache · MySQL 실행
**XAMPP Control Panel**에서 `Apache` 와 `MySQL` 의 **Start** 버튼을 누릅니다.

### 3-4. 데이터베이스 만들기 (phpMyAdmin)
1. http://localhost/phpmyadmin 접속 → **가져오기(Import)**
2. `sql/schema.sql` → 실행 (DB·테이블 생성)
3. `sql/seed_attya.sql` → 실행 (**All The Things You Are** + 릭 40개)
4. `sql/seed_standards.sql` → 실행 (**나머지 14곡**)

> ⚠️ 순서 중요: **schema.sql → seed_attya.sql → seed_standards.sql**
> `seed_standards.sql` 은 릭을 새로 넣지 않고 `seed_attya.sql` 이 넣은 릭 40개를 참조합니다.

#### 이미 v8(10곡·릭 18개)을 설치해 쓰고 있다면
`sql/seed_licks_v2.sql` **하나만** 가져오면 됩니다. 기존 곡·마디·내가 만든 릭은 그대로 두고
릭 19~40과 마디 연결만 더합니다(여러 번 실행해도 안전). 그다음 새 5곡까지 넣으려면 `sql/seed_standards.sql` 을 이어서 가져오세요.

```
기존 DB: seed_licks_v2.sql  →  seed_standards.sql
```

### 3-5. 접속
브라우저에서 **http://localhost/jazz-guitar-apm/** 를 엽니다.

접속 정보는 `config/db.php` 에 있습니다 (XAMPP 기본값).

```php
host: localhost   user: root   password: ''   db: jazz_guitar_db   charset: utf8mb4
```

### 3-6. 잘 안 될 때
| 증상 | 해결 |
| --- | --- |
| 상단에 "데이터베이스에 연결할 수 없습니다" | MySQL 실행 여부, `sql/schema.sql` 가져오기 여부 확인 |
| 곡이 1개만 보임 | `sql/seed_standards.sql` 을 아직 가져오지 않음 |
| `Unknown database 'jazz_guitar_db'` | `sql/schema.sql` 을 먼저 가져오기 |
| `could not find driver` | `php.ini` 에서 `extension=pdo_mysql` 주석 해제 후 Apache 재시작 |
| DB 없이 화면만 보고 싶다 | 그래도 화면은 열립니다. 내장 JSON 데이터로 65곡 연습이 가능합니다. |

---

## 4. 폴더 구조

```
jazz-guitar-apm/
├── index.php               # XAMPP 진입 페이지
├── config/db.php           # DB 접속 설정 + 연결 실패 시 안내(JSON)
├── lib/
│   ├── theory.php          # 화성 엔진 (코드 파싱·스케일·조성 추정·진행 패턴)
│   ├── repository.php      # PDO CRUD
│   └── http.php            # JSON 응답/입력 파싱
├── api/
│   ├── songs.php           # 곡 목록·상세·추가·수정·삭제
│   ├── measures.php        # 마디 조회
│   ├── licks.php           # 릭 목록·상세·추가(에디터 저장)·수정·삭제
│   └── analyze.php         # 코드 진행 분석 + 릭 추천
├── sql/
│   ├── schema.sql          # DB/테이블 생성
│   ├── seed_attya.sql      # All The Things You Are + 릭 40개
│   ├── seed_licks_v2.sql   # 릭 19~40 + 마디 연결만 추가 (기존 DB 업그레이드용)
│   └── seed_standards.sql  # 추가 14곡 (자동 생성)
├── data/
│   ├── standards.json      # 65곡 전체 1857마디 (섹션/마디/코드/분석/릭 매핑)
│   ├── attya.json          # 1번 곡 원본
│   ├── licks.json          # 릭 40개
│   └── voicings.json       # 보이싱 라이브러리
├── assets/
│   ├── shell.html          # 화면 골격(XAMPP/정적 공용)
│   ├── css/style.css
│   └── js/
│       ├── theory.js       # 화성 엔진(JS, PHP와 동일 규칙)
│       ├── fretboard.js    # 지판/다이어그램 SVG
│       ├── audio.js        # Web Audio 기타 톤·메트로놈
│       └── app.js          # UI (차트·패널·에디터·라이브러리·분석기)
├── docs/                   # GitHub Pages 정적 버전 (빌드 산출물)
├── tests/
│   ├── theory_test.php     # 화성 엔진 점검
│   ├── standards_test.py   # 65곡·40릭 데이터 검증
│   ├── transpose_test.js   # 키 이조 일관성 (jsdom)
│   ├── backing_test.js     # 백킹 트랙·CAGED 지판 (jsdom)
│   ├── tuner_test.js       # 크로매틱 튜너 피치 검출 (jsdom)
│   └── parity_dump.php/.js # PHP ↔ JS 결과 동일성 확인
└── tools/
    ├── standards_data.py   # 14곡 원본 차트/섹션/키 계획
    ├── build_standards.py  # data/standards.json + sql/seed_standards.sql 생성
    ├── licks_data.py       # 릭 1~18 원본 데이터
    ├── licks_data_more.py  # 릭 19~40 원본 데이터 (v9 확충분)
    ├── build_licks_v2_sql.py # sql/seed_licks_v2.sql 생성
    ├── generate_data.py    # 1번 곡/릭/보이싱 JSON + seed_attya.sql 생성
    └── build_docs.py       # docs/ 정적 버전 빌드
```

---

## 5. DB 구조

| 테이블 | 설명 |
| --- | --- |
| `songs` | 곡 메타(제목, 작곡가, 원키, 템포, 박자, 형식, 난이도, 설명) |
| `sections` | 섹션(A1/A2/B/C)과 키 센터 |
| `measures` | 마디 번호, 섹션, 키 센터, 코드 요약, 화성 해설, 보이싱 힌트 |
| `chords` | 마디 안 코드(박 위치, 코드명, 성질, 로마 숫자, 기능, 스케일, 가이드톤, 구성음) |
| `licks` | 릭(제목, 진행 패턴, 진행, 키, 난이도, 포지션, 템포, 탭, 음표 JSON, 설명, 팁) |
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

## 6. 곡/릭 추가 문법

### 새 곡 추가 (화면의 `+ 새 곡 추가`)
```
[A]
Fm7 | Bbm7 | Eb7 | Abmaj7 | Dbmaj7 | Dm7 G7 | Cmaj7 | Cmaj7
[B]
Am7 | D7 | Gmaj7 | Gmaj7
```
- `[섹션]` 으로 구역을 나눕니다.
- `|` 로 마디를 구분합니다.
- 한 마디에 코드가 2개면 `Dm7 G7` 처럼 띄어 씁니다(2박·2박 배치).
- 저장 시 각 마디의 조성·로마 숫자·스케일·가이드톤이 자동 계산됩니다.

### 곡 수정 · 삭제 (화면의 `✏️ 곡 수정` / `🗑 삭제`)
- **수정**: 지금 보고 있는 곡의 제목·키·템포·코드 차트가 미리 채워진 창이 열립니다. 차트를 고쳐 저장하면 그 곡의 마디/코드가 **통째로 다시 분석**됩니다(마디 수가 달라져도 OK).
  - 보내지 않은 항목(작곡자·곡 형식·설명 등)은 **지워지지 않고 그대로 유지**됩니다.
  - `[섹션]`·`|` 문법은 새 곡 추가와 같습니다. 화면의 차트를 다시 텍스트로 만들어 주므로 섹션/마디 순서가 그대로 보존됩니다.
- **삭제**: 확인창 뒤 곡 행을 지웁니다. DB는 `ON DELETE CASCADE` 로 마디·코드·릭 연결까지 함께 정리되고, 지운 곡이 마지막이면 "곡을 추가해 주세요" 안내로 바뀝니다.
  - XAMPP/InfinityFree(DB 모드): `DELETE` 로 실제 DB에서 삭제.
  - GitHub Pages(정적 모드): `localStorage` 에서 지우고, 기본 제공 곡은 지운 id를 기억해 목록에서 감춥니다(브라우저 저장소를 비우면 원래대로 돌아옴).

### 릭 악보 에디터
- 지판 클릭 → 음 기록, 박자 버튼으로 길이 선택, [쉼표]로 박 넘김.
- 기준 코드(`Dm7 G7 Cmaj7`)를 넣으면 음마다 `R · b3 · 5 · b7 · 9 · b13 · chromatic` 같은 인터벌과 역할이 붙습니다.
- 저장하면 DB(XAMPP) 또는 `localStorage`(Pages)에 들어가고, ③ 릭 라이브러리에 `내 릭` 배지로 표시됩니다.

---

## 7. 개발자용

### API 메서드 (XAMPP · InfinityFree 공통)

| 동작 | 요청 |
|---|---|
| 목록 | `GET api/songs.php` |
| 한 곡 | `GET api/songs.php?id=1` |
| 추가 | `POST api/songs.php` (JSON: `title`, `chart_text`, …) |
| 수정 | `PUT api/songs.php?id=1` 또는 `POST api/songs.php?id=1&_method=PUT` |
| 삭제 | `DELETE api/songs.php?id=1` 또는 `POST api/songs.php?id=1&_method=DELETE` |

무료 호스팅(InfinityFree 등)은 Apache/mod_security 단계에서 **PUT·DELETE 자체를 막는 경우가 있어**,
`lib/http.php` 가 `POST` 요청의 `_method` 를 읽어 같은 동작으로 처리합니다. 지원하는 방식 4가지:

```
POST api/songs.php?id=1&_method=PUT        # ① 쿼리스트링
POST api/songs.php   (_method=DELETE 폼)    # ② 폼 본문
POST api/songs.php   {"id":1,"_method":"PUT"}  # ③ JSON 본문
POST api/songs.php   X-HTTP-Method-Override: PUT  # ④ 헤더
```

화면(`assets/js/app.js`)은 먼저 실제 `PUT`/`DELETE` 로 보내고, 403·405·501·502·네트워크 오류가 나면
같은 요청을 **`POST` + `_method` 로 한 번 더** 보냅니다. 그래서 XAMPP와 InfinityFree 양쪽에서 수정·삭제가 동작합니다.

```bash
# 화성 엔진(PHP) 자체 점검
php tests/theory_test.php
node tests/transpose_test.js
node tests/backing_test.js
node tests/tuner_test.js

# 65곡·40릭 데이터 검증
python3 tests/standards_test.py

# 14곡 데이터/SQL 재생성  (data/standards.json, sql/seed_standards.sql)
python3 tools/build_standards.py

# 기존 DB 업그레이드용 릭 SQL 재생성 (sql/seed_licks_v2.sql)
python3 tools/build_licks_v2_sql.py

# 1번 곡/릭/보이싱 재생성   (data/attya.json, data/licks.json, sql/seed_attya.sql)
python3 tools/generate_data.py --check
python3 tools/generate_data.py

# 정적(GitHub Pages) 버전 다시 빌드 (docs/rock/ 락 앱 정적판 포함)
python3 tools/build_docs.py

# PHP ↔ JS 분석 결과 동일성 확인
php tests/parity_dump.php > /tmp/php.json && node tests/parity_dump.js > /tmp/js.json
```

> `tools/generate_data.py` 를 다시 돌린 뒤에는 `tools/build_standards.py` → `tools/build_licks_v2_sql.py` → `tools/build_docs.py` 순서로 다시 실행하세요.

화성 엔진(`lib/theory.php` ↔ `assets/js/theory.js`)은 같은 규칙으로 구현되어
같은 코드 진행에 대해 동일한 조성·로마 숫자·패턴을 돌려줍니다.

---

## 8. 크레딧

- **All The Things You Are** — Jerome Kern / Oscar Hammerstein II (1939)
- **Autumn Leaves** — Joseph Kosma / Jacques Prévert (1945)
- **Blue Bossa** — Kenny Dorham (1963)
- **Fly Me to the Moon** — Bart Howard (1954)
- **Misty** — Erroll Garner / Johnny Burke (1954)
- **Stella by Starlight** — Victor Young (1944)
- **There Will Never Be Another You** — Harry Warren / Mack Gordon (1942)
- **Solar** — Miles Davis (1954)
- **Satin Doll** — Duke Ellington / Billy Strayhorn / Johnny Mercer (1953)
- **Confirmation** — Charlie Parker (1945)
- **Oleo** — Sonny Rollins (1954)
- **Polka Dots and Moonbeams** — Jimmy Van Heusen / Johnny Burke (1940)
- **Days of Wine and Roses** — Henry Mancini / Johnny Mercer (1962)
- **I Will Wait For You** — Michel Legrand / Norman Gimbel (1964)
- **What Are You Doing the Rest of Your Life?** — Michel Legrand / Alan & Marilyn Bergman (1969)

코드 보이싱/릭 40종은 교육용으로 작성한 예시이며, 정답은 연주자마다 다를 수 있습니다.
35곡의 코드 진행은 Real Book / iReal Pro 계열 리드시트의 통용 버전을 기준으로 정리했고, 실제 밴드의 차트와는 세부가 다를 수 있습니다.
화면·엔진 구현: HTML/CSS/Vanilla JS + PHP 8 (PDO) + MySQL/MariaDB.

## 라이선스

코드: MIT. 곡의 저작권은 원저작권자에게 있으며, 이 저장소에는 코드 진행(화성) 분석과 교육용 연주 예시만 포함합니다.
