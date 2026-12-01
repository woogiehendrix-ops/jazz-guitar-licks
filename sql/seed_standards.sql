-- =====================================================================
-- 재즈 스탠다드 10곡 — 추가 9곡 시드 (자동 생성: tools/build_standards.py)
-- 사용법:  sql/schema.sql  →  sql/seed_attya.sql  →  sql/seed_standards.sql
--          (seed_attya.sql 이 All The Things You Are 와 릭 18개를 먼저 넣습니다)
-- 이 파일은 9곡만 넣고, All The Things You Are 는 건드리지 않습니다.
-- =====================================================================
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;
USE jazz_guitar_db;

-- 이전에 넣은 9곡 시드 정리 (직접 추가한 곡 is_seed=0 은 유지)
DELETE FROM chords WHERE measure_id IN (SELECT id FROM measures WHERE song_id IN (SELECT id FROM songs WHERE slug IN ('autumn-leaves', 'blue-bossa', 'fly-me-to-the-moon', 'misty', 'stella-by-starlight', 'there-will-never-be-another-you', 'solar', 'satin-doll', 'confirmation')));
DELETE FROM measure_licks WHERE measure_id IN (SELECT id FROM measures WHERE song_id IN (SELECT id FROM songs WHERE slug IN ('autumn-leaves', 'blue-bossa', 'fly-me-to-the-moon', 'misty', 'stella-by-starlight', 'there-will-never-be-another-you', 'solar', 'satin-doll', 'confirmation')));
DELETE FROM measures WHERE song_id IN (SELECT id FROM songs WHERE slug IN ('autumn-leaves', 'blue-bossa', 'fly-me-to-the-moon', 'misty', 'stella-by-starlight', 'there-will-never-be-another-you', 'solar', 'satin-doll', 'confirmation'));
DELETE FROM sections WHERE song_id IN (SELECT id FROM songs WHERE slug IN ('autumn-leaves', 'blue-bossa', 'fly-me-to-the-moon', 'misty', 'stella-by-starlight', 'there-will-never-be-another-you', 'solar', 'satin-doll', 'confirmation'));
DELETE FROM songs WHERE slug IN ('autumn-leaves', 'blue-bossa', 'fly-me-to-the-moon', 'misty', 'stella-by-starlight', 'there-will-never-be-another-you', 'solar', 'satin-doll', 'confirmation');

-- 릭이 없으면 먼저 seed_attya.sql 을 가져오세요.
SELECT IF(COUNT(*) = 0, '경고: licks 테이블이 비었습니다. sql/seed_attya.sql 을 먼저 가져오세요.', CONCAT('릭 ', COUNT(*), '개 확인')) AS seed_check FROM licks;

-- ---------------------------------------------------------------------
-- Autumn Leaves (autumn-leaves)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(101, 'autumn-leaves', 'Autumn Leaves', 'Joseph Kosma', 'Jacques Prévert', 'G Minor', 120, '4/4', '32마디 AABA', '초중급', 'jazz standard, minor ii-V-i, ii-V, G minor', '1945년 영화 《Les Portes de la nuit》의 곡. Gm의 ii-V-i(Am7b5–D7–Gm7)와 Bb의 ii-V-I(Cm7–F7–Bbmaj7)가 번갈아 나오는, 단조 진행 학습의 첫 곡.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(101, 'A1', 'A1', 1, 8, 'Bb Major', 'Bb의 ii-V-I(Cm7–F7–Bbmaj7–Ebmaj7) 뒤 Gm의 ii-V-i로 착지.', 1),
(101, 'A2', 'A2', 9, 16, 'Bb Major', 'A1 반복. 8마디 Gm7에서 다음 섹션의 Am7b5로 이어진다.', 2),
(101, 'B', 'B', 17, 24, 'G Minor', 'Am7b5–D7–Gm7로 시작해 다시 Bb의 ii-V-I로 올라간다.', 3),
(101, 'A3', 'A3', 25, 32, 'G Minor', 'B와 같은 진행으로 Gm에 머문 뒤 처음 Cm7으로 돌아간다.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(10101, 101, 1, 'A1', 'Bb Major', 'Cm7', 'Bb Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Cm7)'),
(10102, 101, 2, 'A1', 'Bb Major', 'F7', 'Bb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (F7)'),
(10103, 101, 3, 'A1', 'Bb Major', 'Bbmaj7', 'Bb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Bbmaj7)'),
(10104, 101, 4, 'A1', 'Bb Major', 'Ebmaj7', 'Bb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(10105, 101, 5, 'A1', 'G Minor', 'Am7b5', 'G Minor의 ii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Am7b5)'),
(10106, 101, 6, 'A1', 'G Minor', 'D7', 'G Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (D7)'),
(10107, 101, 7, 'A1', 'G Minor', 'Gm7', 'G Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(10108, 101, 8, 'A1', 'G Minor', 'Gm7', 'G Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(10109, 101, 9, 'A2', 'Bb Major', 'Cm7', 'Bb Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Cm7)'),
(10110, 101, 10, 'A2', 'Bb Major', 'F7', 'Bb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (F7)'),
(10111, 101, 11, 'A2', 'Bb Major', 'Bbmaj7', 'Bb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Bbmaj7)'),
(10112, 101, 12, 'A2', 'Bb Major', 'Ebmaj7', 'Bb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(10113, 101, 13, 'A2', 'G Minor', 'Am7b5', 'G Minor의 ii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Am7b5)'),
(10114, 101, 14, 'A2', 'G Minor', 'D7', 'G Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (D7)'),
(10115, 101, 15, 'A2', 'G Minor', 'Gm7', 'G Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(10116, 101, 16, 'A2', 'G Minor', 'Gm7', 'G Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(10117, 101, 17, 'B', 'G Minor', 'Am7b5', 'G Minor의 ii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Am7b5)'),
(10118, 101, 18, 'B', 'G Minor', 'D7', 'G Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (D7)'),
(10119, 101, 19, 'B', 'G Minor', 'Gm7', 'G Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(10120, 101, 20, 'B', 'G Minor', 'Gm7', 'G Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(10121, 101, 21, 'B', 'Bb Major', 'Cm7', 'Bb Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Cm7)'),
(10122, 101, 22, 'B', 'Bb Major', 'F7', 'Bb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (F7)'),
(10123, 101, 23, 'B', 'Bb Major', 'Bbmaj7', 'Bb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Bbmaj7)'),
(10124, 101, 24, 'B', 'Bb Major', 'Ebmaj7', 'Bb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(10125, 101, 25, 'A3', 'G Minor', 'Am7b5', 'G Minor의 ii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Am7b5)'),
(10126, 101, 26, 'A3', 'G Minor', 'D7', 'G Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (D7)'),
(10127, 101, 27, 'A3', 'G Minor', 'Gm7', 'G Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(10128, 101, 28, 'A3', 'G Minor', 'Gm7', 'G Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(10129, 101, 29, 'A3', 'Bb Major', 'Cm7', 'Bb Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Cm7)'),
(10130, 101, 30, 'A3', 'Bb Major', 'F7', 'Bb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (F7)'),
(10131, 101, 31, 'A3', 'Bb Major', 'Bbmaj7', 'Bb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Bbmaj7)'),
(10132, 101, 32, 'A3', 'Bb Major', 'Ebmaj7', 'Bb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(10101, 0.00, 4.00, 'Cm7', 'C', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(10102, 0.00, 4.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(10103, 0.00, 4.00, 'Bbmaj7', 'Bb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(10104, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(10105, 0.00, 4.00, 'Am7b5', 'A', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'C / G', 'A, Bb, C, D, Eb, F, G'),
(10106, 0.00, 4.00, 'D7', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(10107, 0.00, 4.00, 'Gm7', 'G', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(10108, 0.00, 4.00, 'Gm7', 'G', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(10109, 0.00, 4.00, 'Cm7', 'C', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(10110, 0.00, 4.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(10111, 0.00, 4.00, 'Bbmaj7', 'Bb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(10112, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(10113, 0.00, 4.00, 'Am7b5', 'A', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'C / G', 'A, Bb, C, D, Eb, F, G'),
(10114, 0.00, 4.00, 'D7', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(10115, 0.00, 4.00, 'Gm7', 'G', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(10116, 0.00, 4.00, 'Gm7', 'G', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(10117, 0.00, 4.00, 'Am7b5', 'A', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'C / G', 'A, Bb, C, D, Eb, F, G'),
(10118, 0.00, 4.00, 'D7', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(10119, 0.00, 4.00, 'Gm7', 'G', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(10120, 0.00, 4.00, 'Gm7', 'G', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(10121, 0.00, 4.00, 'Cm7', 'C', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(10122, 0.00, 4.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(10123, 0.00, 4.00, 'Bbmaj7', 'Bb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(10124, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(10125, 0.00, 4.00, 'Am7b5', 'A', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'C / G', 'A, Bb, C, D, Eb, F, G'),
(10126, 0.00, 4.00, 'D7', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(10127, 0.00, 4.00, 'Gm7', 'G', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(10128, 0.00, 4.00, 'Gm7', 'G', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(10129, 0.00, 4.00, 'Cm7', 'C', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(10130, 0.00, 4.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(10131, 0.00, 4.00, 'Bbmaj7', 'Bb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(10132, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D');

-- ---------------------------------------------------------------------
-- Blue Bossa (blue-bossa)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(102, 'blue-bossa', 'Blue Bossa', 'Kenny Dorham', '', 'C Minor', 150, '4/4', '16마디 AA''', '초급', 'jazz standard, bossa nova, minor ii-V-i, C minor', '1963년 《Page One》 수록. Cm의 ii-V-i(Dm7b5–G7alt)와 IVm7–bVII7(Ebm7–Ab7)만으로 이루어진 16마디 보사노바. 단조 화성 입문에 가장 좋다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(102, 'A', 'A', 1, 8, 'C Minor', 'Cm7–Fm7의 반복 위에 Dm7b5–G7alt로 Cm에 해결하는 기본 단조 ii-V-i.', 1),
(102, 'B', 'B', 9, 16, 'Db Major', 'Ebm7–Ab7–Dbmaj7로 IVm7–bVII7–bIIImaj7을 만든 뒤 다시 Cm로 돌아온다.', 2);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(10201, 102, 1, 'A', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(10202, 102, 2, 'A', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(10203, 102, 3, 'A', 'C Minor', 'Fm7', 'C Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(10204, 102, 4, 'A', 'C Minor', 'Fm7', 'C Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(10205, 102, 5, 'A', 'C Minor', 'Dm7b5', 'C Minor의 ii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Dm7b5)'),
(10206, 102, 6, 'A', 'C Minor', 'G7alt', 'C Minor의 V7alt. b9·#9·b13 얼터드 텐션으로 반음 해결하는 긴장감을 만듭니다.', '6번줄 루트 Shell (G7alt)'),
(10207, 102, 7, 'A', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(10208, 102, 8, 'A', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(10209, 102, 9, 'B', 'Db Major', 'Ebm7', 'Db Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Ebm7)'),
(10210, 102, 10, 'B', 'Db Major', 'Ab7', 'Db Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Ab7)'),
(10211, 102, 11, 'B', 'Db Major', 'Dbmaj7', 'Db Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Dbmaj7)'),
(10212, 102, 12, 'B', 'Db Major', 'Dbmaj7', 'Db Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Dbmaj7)'),
(10213, 102, 13, 'B', 'C Minor', 'Dm7b5', 'C Minor의 ii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Dm7b5)'),
(10214, 102, 14, 'B', 'C Minor', 'G7alt', 'C Minor의 V7alt. b9·#9·b13 얼터드 텐션으로 반음 해결하는 긴장감을 만듭니다.', '6번줄 루트 Shell (G7alt)'),
(10215, 102, 15, 'B', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(10216, 102, 16, 'B', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(10201, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(10202, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(10203, 0.00, 4.00, 'Fm7', 'F', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(10204, 0.00, 4.00, 'Fm7', 'F', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(10205, 0.00, 4.00, 'Dm7b5', 'D', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'F / C', 'D, Eb, F, G, Ab, Bb, C'),
(10206, 0.00, 4.00, 'G7alt', 'G', '7alt', 'V7alt', '도미넌트', 'Altered', 'Half-Whole Diminished', 'B / F', 'G, Ab, Bb, Cb, Db, Eb, F'),
(10207, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(10208, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(10209, 0.00, 4.00, 'Ebm7', 'Eb', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(10210, 0.00, 4.00, 'Ab7', 'Ab', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(10211, 0.00, 4.00, 'Dbmaj7', 'Db', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F / C', 'Db, Eb, F, Gb, Ab, Bb, C'),
(10212, 0.00, 4.00, 'Dbmaj7', 'Db', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F / C', 'Db, Eb, F, Gb, Ab, Bb, C'),
(10213, 0.00, 4.00, 'Dm7b5', 'D', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'F / C', 'D, Eb, F, G, Ab, Bb, C'),
(10214, 0.00, 4.00, 'G7alt', 'G', '7alt', 'V7alt', '도미넌트', 'Altered', 'Half-Whole Diminished', 'B / F', 'G, Ab, Bb, Cb, Db, Eb, F'),
(10215, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(10216, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb');

-- ---------------------------------------------------------------------
-- Fly Me to the Moon (fly-me-to-the-moon)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(103, 'fly-me-to-the-moon', 'Fly Me to the Moon', 'Bart Howard', 'Bart Howard', 'C Major', 120, '4/4', '32마디 AABA', '초급', 'jazz standard, ii-V-I, turnaround, C major', '1954년 발표, 1964년 Frank Sinatra 녹음으로 유명해진 곡. 16마디 동안 Am7–Dm7–G7–Cmaj7의 ii-V-I과 Bm7b5–E7의 세컨더리 ii-V만으로 단순하게 되어 있어 처음 재즈 화성을 익히기 좋다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(103, 'A1', 'A1', 1, 8, 'C Major', 'Am7–Dm7–G7–Cmaj7, Fmaj7–Bm7b5–E7–Am7의 네 마디 패턴.', 1),
(103, 'A2', 'A2', 9, 16, 'C Major', 'A1 반복.', 2),
(103, 'B', 'B', 17, 24, 'C Major', 'Dm7–G7–Cmaj7이 두 번, 마지막에 C7으로 Ab조로 넘어갈 준비를 한다.', 3),
(103, 'A3', 'A3', 25, 32, 'C Major', 'Fmaj7–Bm7b5–E7–Am7로 시작해 Cmaj7에 착지하는 마지막 A.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(10301, 103, 1, 'A1', 'C Major', 'Am7', 'C Major의 vi7. 토닉 대리 컬러로, 같은 조의 3도·5도를 공통음으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(10302, 103, 2, 'A1', 'C Major', 'Dm7', 'C Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Dm7)'),
(10303, 103, 3, 'A1', 'C Major', 'G7', 'C Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (G7)'),
(10304, 103, 4, 'A1', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(10305, 103, 5, 'A1', 'C Major', 'Fmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(10306, 103, 6, 'A1', 'C Major', 'Bm7b5', 'C Major의 vii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Bm7b5)'),
(10307, 103, 7, 'A1', 'C Major', 'E7', 'C Major의 III7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (E7)'),
(10308, 103, 8, 'A1', 'C Major', 'Am7', 'C Major의 vi7. 토닉 대리 컬러로, 같은 조의 3도·5도를 공통음으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(10309, 103, 9, 'A2', 'C Major', 'Am7', 'C Major의 vi7. 토닉 대리 컬러로, 같은 조의 3도·5도를 공통음으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(10310, 103, 10, 'A2', 'C Major', 'Dm7', 'C Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Dm7)'),
(10311, 103, 11, 'A2', 'C Major', 'G7', 'C Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (G7)'),
(10312, 103, 12, 'A2', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(10313, 103, 13, 'A2', 'C Major', 'Fmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(10314, 103, 14, 'A2', 'C Major', 'Bm7b5', 'C Major의 vii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Bm7b5)'),
(10315, 103, 15, 'A2', 'C Major', 'E7', 'C Major의 III7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (E7)'),
(10316, 103, 16, 'A2', 'C Major', 'Am7', 'C Major의 vi7. 토닉 대리 컬러로, 같은 조의 3도·5도를 공통음으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(10317, 103, 17, 'B', 'C Major', 'Dm7', 'C Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Dm7)'),
(10318, 103, 18, 'B', 'C Major', 'G7', 'C Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (G7)'),
(10319, 103, 19, 'B', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(10320, 103, 20, 'B', 'C Major', 'Am7', 'C Major의 vi7. 토닉 대리 컬러로, 같은 조의 3도·5도를 공통음으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(10321, 103, 21, 'B', 'C Major', 'Dm7', 'C Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Dm7)'),
(10322, 103, 22, 'B', 'C Major', 'G7', 'C Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (G7)'),
(10323, 103, 23, 'B', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(10324, 103, 24, 'B', 'C Major', 'C7', 'C Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (C7)'),
(10325, 103, 25, 'A3', 'C Major', 'Fmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(10326, 103, 26, 'A3', 'C Major', 'Bm7b5', 'C Major의 vii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Bm7b5)'),
(10327, 103, 27, 'A3', 'C Major', 'E7', 'C Major의 III7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (E7)'),
(10328, 103, 28, 'A3', 'C Major', 'Am7', 'C Major의 vi7. 토닉 대리 컬러로, 같은 조의 3도·5도를 공통음으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(10329, 103, 29, 'A3', 'C Major', 'Dm7', 'C Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Dm7)'),
(10330, 103, 30, 'A3', 'C Major', 'G7', 'C Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (G7)'),
(10331, 103, 31, 'A3', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(10332, 103, 32, 'A3', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(10301, 0.00, 4.00, 'Am7', 'A', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(10302, 0.00, 4.00, 'Dm7', 'D', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(10303, 0.00, 4.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(10304, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(10305, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(10306, 0.00, 4.00, 'Bm7b5', 'B', 'm7b5', 'vii7b5', '컬러 코드', 'Locrian', 'Locrian #2', 'D / A', 'B, C, D, E, F, G, A'),
(10307, 0.00, 4.00, 'E7', 'E', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(10308, 0.00, 4.00, 'Am7', 'A', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(10309, 0.00, 4.00, 'Am7', 'A', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(10310, 0.00, 4.00, 'Dm7', 'D', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(10311, 0.00, 4.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(10312, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(10313, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(10314, 0.00, 4.00, 'Bm7b5', 'B', 'm7b5', 'vii7b5', '컬러 코드', 'Locrian', 'Locrian #2', 'D / A', 'B, C, D, E, F, G, A'),
(10315, 0.00, 4.00, 'E7', 'E', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(10316, 0.00, 4.00, 'Am7', 'A', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(10317, 0.00, 4.00, 'Dm7', 'D', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(10318, 0.00, 4.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(10319, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(10320, 0.00, 4.00, 'Am7', 'A', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(10321, 0.00, 4.00, 'Dm7', 'D', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(10322, 0.00, 4.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(10323, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(10324, 0.00, 4.00, 'C7', 'C', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(10325, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(10326, 0.00, 4.00, 'Bm7b5', 'B', 'm7b5', 'vii7b5', '컬러 코드', 'Locrian', 'Locrian #2', 'D / A', 'B, C, D, E, F, G, A'),
(10327, 0.00, 4.00, 'E7', 'E', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(10328, 0.00, 4.00, 'Am7', 'A', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(10329, 0.00, 4.00, 'Dm7', 'D', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(10330, 0.00, 4.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(10331, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(10332, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B');

-- ---------------------------------------------------------------------
-- Misty (misty)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(104, 'misty', 'Misty', 'Erroll Garner', 'Johnny Burke', 'Eb Major', 90, '4/4', '32마디 AABA', '중급', 'jazz standard, ballad, ii-V-I, Eb major', '1954년 Erroll Garner의 발라드. Bbm7–Eb7–Abmaj7–Abm7–Db7처럼 ii-V와 IVm7–bVII7가 계단식으로 내려가는 진행이 특징이다. 느린 템포로 화성 울림을 익히기 좋다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(104, 'A1', 'A1', 1, 8, 'Eb Major', 'Ebmaj7에서 Bbm7–Eb7–Abmaj7, Abm7–Db7로 IV까지 확장하는 8마디.', 1),
(104, 'A2', 'A2', 9, 16, 'Eb Major', 'A1 반복.', 2),
(104, 'B', 'B', 17, 24, 'Eb Major', 'Bbm7–Eb7로 시작해 Abmaj7에 머문 뒤 다시 Eb로 돌아오는 브리지.', 3),
(104, 'A3', 'A3', 25, 32, 'Eb Major', 'A1을 다시 연주하며 Ebmaj7로 마무리.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(10401, 104, 1, 'A1', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(10402, 104, 2, 'A1', 'Eb Major', 'Bbm7 / Eb7', 'Eb Major의 v7→I7, ii–V(2-5) 진행. 다음 Ab 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Bbm7)'),
(10403, 104, 3, 'A1', 'Eb Major', 'Abmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Abmaj7)'),
(10404, 104, 4, 'A1', 'Eb Major', 'Abm7 / Db7', 'Eb Major의 iv7→bVII7, ii–V(2-5) 진행. Gb 코드를 향하는 흐름으로, Db7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Abm7)'),
(10405, 104, 5, 'A1', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(10406, 104, 6, 'A1', 'Eb Major', 'Cm7 / F7', 'Eb Major의 vi7→II7, ii–V(2-5) 진행. Bb 코드를 향하는 흐름으로, F7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(10407, 104, 7, 'A1', 'Eb Major', 'Fm7 / Bb7', 'Eb Major의 ii7→V7, 기본 ii–V. 다음 Eb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Fm7)'),
(10408, 104, 8, 'A1', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(10409, 104, 9, 'A2', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(10410, 104, 10, 'A2', 'Eb Major', 'Bbm7 / Eb7', 'Eb Major의 v7→I7, ii–V(2-5) 진행. 다음 Ab 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Bbm7)'),
(10411, 104, 11, 'A2', 'Eb Major', 'Abmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Abmaj7)'),
(10412, 104, 12, 'A2', 'Eb Major', 'Abm7 / Db7', 'Eb Major의 iv7→bVII7, ii–V(2-5) 진행. Gb 코드를 향하는 흐름으로, Db7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Abm7)'),
(10413, 104, 13, 'A2', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(10414, 104, 14, 'A2', 'Eb Major', 'Cm7 / F7', 'Eb Major의 vi7→II7, ii–V(2-5) 진행. Bb 코드를 향하는 흐름으로, F7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(10415, 104, 15, 'A2', 'Eb Major', 'Fm7 / Bb7', 'Eb Major의 ii7→V7, 기본 ii–V. 다음 Eb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Fm7)'),
(10416, 104, 16, 'A2', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(10417, 104, 17, 'B', 'Eb Major', 'Bbm7', 'Eb Major의 v7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Bbm7)'),
(10418, 104, 18, 'B', 'Eb Major', 'Eb7', 'Eb Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Eb7)'),
(10419, 104, 19, 'B', 'Eb Major', 'Abmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Abmaj7)'),
(10420, 104, 20, 'B', 'Eb Major', 'Abm7 / Db7', 'Eb Major의 iv7→bVII7, ii–V(2-5) 진행. Gb 코드를 향하는 흐름으로, Db7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Abm7)'),
(10421, 104, 21, 'B', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(10422, 104, 22, 'B', 'Eb Major', 'Cm7 / F7', 'Eb Major의 vi7→II7, ii–V(2-5) 진행. Bb 코드를 향하는 흐름으로, F7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(10423, 104, 23, 'B', 'Eb Major', 'Fm7 / Bb7', 'Eb Major의 ii7→V7, 기본 ii–V. 다음 Eb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Fm7)'),
(10424, 104, 24, 'B', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(10425, 104, 25, 'A3', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(10426, 104, 26, 'A3', 'Eb Major', 'Bbm7 / Eb7', 'Eb Major의 v7→I7, ii–V(2-5) 진행. 다음 Ab 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Bbm7)'),
(10427, 104, 27, 'A3', 'Eb Major', 'Abmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Abmaj7)'),
(10428, 104, 28, 'A3', 'Eb Major', 'Abm7 / Db7', 'Eb Major의 iv7→bVII7, ii–V(2-5) 진행. Gb 코드를 향하는 흐름으로, Db7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Abm7)'),
(10429, 104, 29, 'A3', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(10430, 104, 30, 'A3', 'Eb Major', 'Cm7 / F7', 'Eb Major의 vi7→II7, ii–V(2-5) 진행. Bb 코드를 향하는 흐름으로, F7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(10431, 104, 31, 'A3', 'Eb Major', 'Fm7 / Bb7', 'Eb Major의 ii7→V7, 기본 ii–V. 다음 Eb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Fm7)'),
(10432, 104, 32, 'A3', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(10401, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(10402, 0.00, 2.00, 'Bbm7', 'Bb', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(10402, 2.00, 2.00, 'Eb7', 'Eb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(10403, 0.00, 4.00, 'Abmaj7', 'Ab', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'C / G', 'Ab, Bb, C, Db, Eb, F, G'),
(10404, 0.00, 2.00, 'Abm7', 'Ab', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(10404, 2.00, 2.00, 'Db7', 'Db', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(10405, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(10406, 0.00, 2.00, 'Cm7', 'C', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(10406, 2.00, 2.00, 'F7', 'F', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(10407, 0.00, 2.00, 'Fm7', 'F', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(10407, 2.00, 2.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(10408, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(10409, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(10410, 0.00, 2.00, 'Bbm7', 'Bb', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(10410, 2.00, 2.00, 'Eb7', 'Eb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(10411, 0.00, 4.00, 'Abmaj7', 'Ab', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'C / G', 'Ab, Bb, C, Db, Eb, F, G'),
(10412, 0.00, 2.00, 'Abm7', 'Ab', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(10412, 2.00, 2.00, 'Db7', 'Db', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(10413, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(10414, 0.00, 2.00, 'Cm7', 'C', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(10414, 2.00, 2.00, 'F7', 'F', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(10415, 0.00, 2.00, 'Fm7', 'F', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(10415, 2.00, 2.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(10416, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(10417, 0.00, 4.00, 'Bbm7', 'Bb', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(10418, 0.00, 4.00, 'Eb7', 'Eb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(10419, 0.00, 4.00, 'Abmaj7', 'Ab', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'C / G', 'Ab, Bb, C, Db, Eb, F, G'),
(10420, 0.00, 2.00, 'Abm7', 'Ab', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(10420, 2.00, 2.00, 'Db7', 'Db', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(10421, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(10422, 0.00, 2.00, 'Cm7', 'C', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(10422, 2.00, 2.00, 'F7', 'F', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(10423, 0.00, 2.00, 'Fm7', 'F', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(10423, 2.00, 2.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(10424, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(10425, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(10426, 0.00, 2.00, 'Bbm7', 'Bb', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(10426, 2.00, 2.00, 'Eb7', 'Eb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(10427, 0.00, 4.00, 'Abmaj7', 'Ab', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'C / G', 'Ab, Bb, C, Db, Eb, F, G'),
(10428, 0.00, 2.00, 'Abm7', 'Ab', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(10428, 2.00, 2.00, 'Db7', 'Db', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(10429, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(10430, 0.00, 2.00, 'Cm7', 'C', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(10430, 2.00, 2.00, 'F7', 'F', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(10431, 0.00, 2.00, 'Fm7', 'F', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(10431, 2.00, 2.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(10432, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D');

-- ---------------------------------------------------------------------
-- Stella by Starlight (stella-by-starlight)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(105, 'stella-by-starlight', 'Stella by Starlight', 'Victor Young', '', 'Bb Major', 120, '4/4', '32마디 ABCD', '고급', 'jazz standard, minor ii-V, modulation, Bb major', '1944년 영화 《The Uninvited》의 곡. Bb조이지만 Em7b5–A7b9로 시작해 8마디 만에 Bbmaj7에 도착하는, 조성이 계속 흔들리는 곡. 마지막 8마디의 단조 ii-V 세 번이 백미.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(105, 'A', 'A', 1, 8, 'Bb Major', 'Em7b5–A7b9, Cm7–F7, Fm7–Bb7로 세 번의 ii-V를 쌓고 Ebmaj7–Ab7로 Bb에 접근한다.', 1),
(105, 'B', 'B', 9, 16, 'Bb Major', 'Bbmaj7에서 시작해 Dm7, Fmaj7를 거쳐 Am7b5–D7b9로 G을 향한다.', 2),
(105, 'C', 'C', 17, 24, 'Bb Major', 'G7#5–Cm7–Ab7–Bbmaj7. 두 마디씩 유지되는 가장 안정된 구간.', 3),
(105, 'D', 'D', 25, 32, 'Bb Major', 'Em7b5–A7b9 → Dm7b5–G7b9 → Cm7b5–F7b9로 반음씩 내려가 Bbmaj7에 착지.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(10501, 105, 1, 'A', 'Bb Major', 'Em7b5', 'Bb Major의 #iv7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Em7b5)'),
(10502, 105, 2, 'A', 'Bb Major', 'A7b9', 'Bb Major의 VII7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (A7b9)'),
(10503, 105, 3, 'A', 'Bb Major', 'Cm7', 'Bb Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Cm7)'),
(10504, 105, 4, 'A', 'Bb Major', 'F7', 'Bb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (F7)'),
(10505, 105, 5, 'A', 'Bb Major', 'Fm7', 'Bb Major의 v7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(10506, 105, 6, 'A', 'Bb Major', 'Bb7', 'Bb Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(10507, 105, 7, 'A', 'Bb Major', 'Ebmaj7', 'Bb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(10508, 105, 8, 'A', 'Bb Major', 'Ab7', 'Bb Major의 bVII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Ab7)'),
(10509, 105, 9, 'B', 'Bb Major', 'Bbmaj7', 'Bb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Bbmaj7)'),
(10510, 105, 10, 'B', 'Bb Major', 'Em7b5 / A7b9', 'Bb Major의 #iv7b5→VII7. D를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Em7b5)'),
(10511, 105, 11, 'B', 'Bb Major', 'Dm7', 'Bb Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Dm7)'),
(10512, 105, 12, 'B', 'Bb Major', 'Bbm7 / Eb7', 'Bb Major의 i7→IV7, ii–V(2-5) 진행. Ab 코드를 향하는 흐름으로, Eb7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Bbm7)'),
(10513, 105, 13, 'B', 'Bb Major', 'Fmaj7', 'Bb Major의 Vmaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(10514, 105, 14, 'B', 'Bb Major', 'Em7b5 / A7', 'Bb Major의 #iv7b5→VII7. D를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Em7b5)'),
(10515, 105, 15, 'B', 'Bb Major', 'Am7b5', 'Bb Major의 vii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Am7b5)'),
(10516, 105, 16, 'B', 'Bb Major', 'D7b9', 'Bb Major의 III7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (D7b9)'),
(10517, 105, 17, 'C', 'Bb Major', 'G7#5', 'Bb Major의 VI7#5. b9·#9·b13 얼터드 텐션으로 반음 해결하는 긴장감을 만듭니다.', '6번줄 루트 Shell (G7#5)'),
(10518, 105, 18, 'C', 'Bb Major', 'G7#5', 'Bb Major의 VI7#5. b9·#9·b13 얼터드 텐션으로 반음 해결하는 긴장감을 만듭니다.', '6번줄 루트 Shell (G7#5)'),
(10519, 105, 19, 'C', 'Bb Major', 'Cm7', 'Bb Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Cm7)'),
(10520, 105, 20, 'C', 'Bb Major', 'Cm7', 'Bb Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Cm7)'),
(10521, 105, 21, 'C', 'Bb Major', 'Ab7', 'Bb Major의 bVII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Ab7)'),
(10522, 105, 22, 'C', 'Bb Major', 'Ab7', 'Bb Major의 bVII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Ab7)'),
(10523, 105, 23, 'C', 'Bb Major', 'Bbmaj7', 'Bb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Bbmaj7)'),
(10524, 105, 24, 'C', 'Bb Major', 'Bbmaj7', 'Bb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Bbmaj7)'),
(10525, 105, 25, 'D', 'Bb Major', 'Em7b5', 'Bb Major의 #iv7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Em7b5)'),
(10526, 105, 26, 'D', 'Bb Major', 'A7b9', 'Bb Major의 VII7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (A7b9)'),
(10527, 105, 27, 'D', 'Bb Major', 'Dm7b5', 'Bb Major의 iii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Dm7b5)'),
(10528, 105, 28, 'D', 'Bb Major', 'G7b9', 'Bb Major의 VI7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (G7b9)'),
(10529, 105, 29, 'D', 'Bb Major', 'Cm7b5', 'Bb Major의 ii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Cm7b5)'),
(10530, 105, 30, 'D', 'Bb Major', 'F7b9', 'Bb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (F7b9)'),
(10531, 105, 31, 'D', 'Bb Major', 'Bbmaj7', 'Bb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Bbmaj7)'),
(10532, 105, 32, 'D', 'Bb Major', 'Bbmaj7', 'Bb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Bbmaj7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(10501, 0.00, 4.00, 'Em7b5', 'E', 'm7b5', '#iv7b5', '컬러 코드', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(10502, 0.00, 4.00, 'A7b9', 'A', '7', 'VII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(10503, 0.00, 4.00, 'Cm7', 'C', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(10504, 0.00, 4.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(10505, 0.00, 4.00, 'Fm7', 'F', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(10506, 0.00, 4.00, 'Bb7', 'Bb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(10507, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(10508, 0.00, 4.00, 'Ab7', 'Ab', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(10509, 0.00, 4.00, 'Bbmaj7', 'Bb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(10510, 0.00, 2.00, 'Em7b5', 'E', 'm7b5', '#iv7b5', '컬러 코드', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(10510, 2.00, 2.00, 'A7b9', 'A', '7', 'VII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(10511, 0.00, 4.00, 'Dm7', 'D', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(10512, 0.00, 2.00, 'Bbm7', 'Bb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(10512, 2.00, 2.00, 'Eb7', 'Eb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(10513, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Vmaj7', '도미넌트', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(10514, 0.00, 2.00, 'Em7b5', 'E', 'm7b5', '#iv7b5', '컬러 코드', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(10514, 2.00, 2.00, 'A7', 'A', '7', 'VII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(10515, 0.00, 4.00, 'Am7b5', 'A', 'm7b5', 'vii7b5', '컬러 코드', 'Locrian', 'Locrian #2', 'C / G', 'A, Bb, C, D, Eb, F, G'),
(10516, 0.00, 4.00, 'D7b9', 'D', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(10517, 0.00, 4.00, 'G7#5', 'G', '7#5', 'VI7#5', '토닉 대리', 'Altered', 'Whole Tone', 'B / F', 'G, Ab, Bb, Cb, Db, Eb, F'),
(10518, 0.00, 4.00, 'G7#5', 'G', '7#5', 'VI7#5', '토닉 대리', 'Altered', 'Whole Tone', 'B / F', 'G, Ab, Bb, Cb, Db, Eb, F'),
(10519, 0.00, 4.00, 'Cm7', 'C', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(10520, 0.00, 4.00, 'Cm7', 'C', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(10521, 0.00, 4.00, 'Ab7', 'Ab', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(10522, 0.00, 4.00, 'Ab7', 'Ab', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(10523, 0.00, 4.00, 'Bbmaj7', 'Bb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(10524, 0.00, 4.00, 'Bbmaj7', 'Bb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(10525, 0.00, 4.00, 'Em7b5', 'E', 'm7b5', '#iv7b5', '컬러 코드', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(10526, 0.00, 4.00, 'A7b9', 'A', '7', 'VII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(10527, 0.00, 4.00, 'Dm7b5', 'D', 'm7b5', 'iii7b5', '토닉 대리', 'Locrian', 'Locrian #2', 'F / C', 'D, Eb, F, G, Ab, Bb, C'),
(10528, 0.00, 4.00, 'G7b9', 'G', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(10529, 0.00, 4.00, 'Cm7b5', 'C', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'Eb / Bb', 'C, Db, Eb, F, Gb, Ab, Bb'),
(10530, 0.00, 4.00, 'F7b9', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(10531, 0.00, 4.00, 'Bbmaj7', 'Bb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(10532, 0.00, 4.00, 'Bbmaj7', 'Bb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A');

-- ---------------------------------------------------------------------
-- There Will Never Be Another You (there-will-never-be-another-you)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(106, 'there-will-never-be-another-you', 'There Will Never Be Another You', 'Harry Warren', 'Mack Gordon', 'Eb Major', 160, '4/4', '32마디 AABA', '중급', 'jazz standard, ii-V, Abm7 Db7, Eb major', '1942년 영화 《Iceland》의 곡. Eb의 ii-V와 Abm7–Db7(IVm7–bVII7), C7(VI7)이 반복되는 밝은 스윙. 재즈 잼에서 가장 자주 부르는 곡 중 하나.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(106, 'A1', 'A1', 1, 8, 'Eb Major', 'Ebmaj7–Dm7b5–G7–Cm7–Bbm7–Eb7–Abmaj7–Abm7–Db7로 도는 8마디.', 1),
(106, 'A2', 'A2', 9, 16, 'Eb Major', 'Fm7–Bb7의 ii-V로 시작해 Gm7b5–C7으로 다음 A를 준비.', 2),
(106, 'B', 'B', 17, 24, 'Eb Major', 'Fm7–Bb7과 Gm7–C7이 번갈아 나오는 브리지.', 3),
(106, 'A3', 'A3', 25, 32, 'Eb Major', 'A2와 같은 진행을 Bbm7–Eb7으로 마무리해 처음으로 돌아간다.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(10601, 106, 1, 'A1', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(10602, 106, 2, 'A1', 'Eb Major', 'Dm7b5 / G7', 'Eb Major의 vii7b5→III7. C를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Dm7b5)'),
(10603, 106, 3, 'A1', 'Eb Major', 'Cm7', 'Eb Major의 vi7. 토닉 대리 컬러로, 같은 조의 3도·5도를 공통음으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(10604, 106, 4, 'A1', 'Eb Major', 'Bbm7 / Eb7', 'Eb Major의 v7→I7, ii–V(2-5) 진행. 다음 Ab 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Bbm7)'),
(10605, 106, 5, 'A1', 'Eb Major', 'Abmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Abmaj7)'),
(10606, 106, 6, 'A1', 'Eb Major', 'Abm7 / Db7', 'Eb Major의 iv7→bVII7, ii–V(2-5) 진행. Gb 코드를 향하는 흐름으로, Db7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Abm7)'),
(10607, 106, 7, 'A1', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(10608, 106, 8, 'A1', 'Eb Major', 'C7', 'Eb Major의 VI7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (C7)'),
(10609, 106, 9, 'A2', 'Eb Major', 'Fm7', 'Eb Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Fm7)'),
(10610, 106, 10, 'A2', 'Eb Major', 'Bb7', 'Eb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Bb7)'),
(10611, 106, 11, 'A2', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(10612, 106, 12, 'A2', 'Eb Major', 'Cm7 / F7', 'Eb Major의 vi7→II7, ii–V(2-5) 진행. Bb 코드를 향하는 흐름으로, F7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(10613, 106, 13, 'A2', 'Eb Major', 'Fm7', 'Eb Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Fm7)'),
(10614, 106, 14, 'A2', 'Eb Major', 'Bb7', 'Eb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Bb7)'),
(10615, 106, 15, 'A2', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(10616, 106, 16, 'A2', 'Eb Major', 'Gm7b5 / C7', 'Eb Major의 iii7b5→VI7. F를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Gm7b5)'),
(10617, 106, 17, 'B', 'Eb Major', 'Fm7', 'Eb Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Fm7)'),
(10618, 106, 18, 'B', 'Eb Major', 'Bb7', 'Eb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Bb7)'),
(10619, 106, 19, 'B', 'Eb Major', 'Gm7', 'Eb Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Gm7)'),
(10620, 106, 20, 'B', 'Eb Major', 'C7', 'Eb Major의 VI7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (C7)'),
(10621, 106, 21, 'B', 'Eb Major', 'Fm7', 'Eb Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Fm7)'),
(10622, 106, 22, 'B', 'Eb Major', 'Bb7', 'Eb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Bb7)'),
(10623, 106, 23, 'B', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(10624, 106, 24, 'B', 'Eb Major', 'C7', 'Eb Major의 VI7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (C7)'),
(10625, 106, 25, 'A3', 'Eb Major', 'Fm7', 'Eb Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Fm7)'),
(10626, 106, 26, 'A3', 'Eb Major', 'Bb7', 'Eb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Bb7)'),
(10627, 106, 27, 'A3', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(10628, 106, 28, 'A3', 'Eb Major', 'Cm7 / F7', 'Eb Major의 vi7→II7, ii–V(2-5) 진행. Bb 코드를 향하는 흐름으로, F7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(10629, 106, 29, 'A3', 'Eb Major', 'Fm7', 'Eb Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Fm7)'),
(10630, 106, 30, 'A3', 'Eb Major', 'Bb7', 'Eb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Bb7)'),
(10631, 106, 31, 'A3', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(10632, 106, 32, 'A3', 'Eb Major', 'Bbm7 / Eb7', 'Eb Major의 v7→I7, ii–V(2-5) 진행. Ab 코드를 향하는 흐름으로, Eb7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Bbm7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(10601, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(10602, 0.00, 2.00, 'Dm7b5', 'D', 'm7b5', 'vii7b5', '컬러 코드', 'Locrian', 'Locrian #2', 'F / C', 'D, Eb, F, G, Ab, Bb, C'),
(10602, 2.00, 2.00, 'G7', 'G', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(10603, 0.00, 4.00, 'Cm7', 'C', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(10604, 0.00, 2.00, 'Bbm7', 'Bb', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(10604, 2.00, 2.00, 'Eb7', 'Eb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(10605, 0.00, 4.00, 'Abmaj7', 'Ab', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'C / G', 'Ab, Bb, C, Db, Eb, F, G'),
(10606, 0.00, 2.00, 'Abm7', 'Ab', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(10606, 2.00, 2.00, 'Db7', 'Db', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(10607, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(10608, 0.00, 4.00, 'C7', 'C', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(10609, 0.00, 4.00, 'Fm7', 'F', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(10610, 0.00, 4.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(10611, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(10612, 0.00, 2.00, 'Cm7', 'C', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(10612, 2.00, 2.00, 'F7', 'F', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(10613, 0.00, 4.00, 'Fm7', 'F', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(10614, 0.00, 4.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(10615, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(10616, 0.00, 2.00, 'Gm7b5', 'G', 'm7b5', 'iii7b5', '토닉 대리', 'Locrian', 'Locrian #2', 'Bb / F', 'G, Ab, Bb, C, Db, Eb, F'),
(10616, 2.00, 2.00, 'C7', 'C', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(10617, 0.00, 4.00, 'Fm7', 'F', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(10618, 0.00, 4.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(10619, 0.00, 4.00, 'Gm7', 'G', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(10620, 0.00, 4.00, 'C7', 'C', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(10621, 0.00, 4.00, 'Fm7', 'F', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(10622, 0.00, 4.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(10623, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(10624, 0.00, 4.00, 'C7', 'C', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(10625, 0.00, 4.00, 'Fm7', 'F', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(10626, 0.00, 4.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(10627, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(10628, 0.00, 2.00, 'Cm7', 'C', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(10628, 2.00, 2.00, 'F7', 'F', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(10629, 0.00, 4.00, 'Fm7', 'F', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(10630, 0.00, 4.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(10631, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(10632, 0.00, 2.00, 'Bbm7', 'Bb', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(10632, 2.00, 2.00, 'Eb7', 'Eb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db');

-- ---------------------------------------------------------------------
-- Solar (solar)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(107, 'solar', 'Solar', 'Miles Davis', '', 'C Minor', 140, '4/4', '12마디', '중급', 'jazz standard, 12-bar, minor, C minor', '1954년 《Walkin''》 수록. 12마디 동안 Cm7–Fm7–Bb7–Ebmaj7–Am7b5–D7–Gm7–C7로 도는, 블루스 형식을 빌린 단조 진행. 마지막 두 마디의 ii-V가 다음 코러스를 준비한다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(107, 'A', 'A', 1, 12, 'C Minor', 'Cm7–Fm7–Bb7–Ebmaj7로 IV도까지 올라갔다가 Am7b5–D7–Gm7–C7로 돌아오는 12마디.', 1);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(10701, 107, 1, 'A', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(10702, 107, 2, 'A', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(10703, 107, 3, 'A', 'C Minor', 'Fm7', 'C Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(10704, 107, 4, 'A', 'C Minor', 'Fm7', 'C Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(10705, 107, 5, 'A', 'C Minor', 'Bb7', 'C Minor의 bVII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(10706, 107, 6, 'A', 'C Minor', 'Bb7', 'C Minor의 bVII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(10707, 107, 7, 'A', 'C Minor', 'Ebmaj7', 'C Minor의 bIIImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(10708, 107, 8, 'A', 'C Minor', 'Ebmaj7', 'C Minor의 bIIImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(10709, 107, 9, 'A', 'C Minor', 'Am7b5', 'C Minor의 vi7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Am7b5)'),
(10710, 107, 10, 'A', 'C Minor', 'D7b9', 'C Minor의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (D7b9)'),
(10711, 107, 11, 'A', 'C Minor', 'Gm7', 'C Minor의 v7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(10712, 107, 12, 'A', 'C Minor', 'C7b9', 'C Minor의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (C7b9)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(10701, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(10702, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(10703, 0.00, 4.00, 'Fm7', 'F', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(10704, 0.00, 4.00, 'Fm7', 'F', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(10705, 0.00, 4.00, 'Bb7', 'Bb', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(10706, 0.00, 4.00, 'Bb7', 'Bb', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(10707, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'bIIImaj7', '컬러 코드', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(10708, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'bIIImaj7', '컬러 코드', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(10709, 0.00, 4.00, 'Am7b5', 'A', 'm7b5', 'vi7b5', '토닉 대리', 'Locrian', 'Locrian #2', 'C / G', 'A, Bb, C, D, Eb, F, G'),
(10710, 0.00, 4.00, 'D7b9', 'D', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(10711, 0.00, 4.00, 'Gm7', 'G', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(10712, 0.00, 4.00, 'C7b9', 'C', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb');

-- ---------------------------------------------------------------------
-- Satin Doll (satin-doll)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(108, 'satin-doll', 'Satin Doll', 'Duke Ellington', 'Johnny Mercer', 'C Major', 130, '4/4', '32마디 AABA', '중급', 'jazz standard, swing, ii-V, Abm7 Db7, C major', '1953년 Duke Ellington과 Billy Strayhorn의 곡. Dm7–G7과 Em7–A7의 ii-V가 계속 이어지고, Abm7–Db7이 Cmaj7로 반음 해결되는 독특한 색을 가진다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(108, 'A1', 'A1', 1, 8, 'C Major', 'Dm7–G7, Em7–A7의 ii-V가 두 번씩, Abm7–Db7로 C에 해결.', 1),
(108, 'A2', 'A2', 9, 16, 'C Major', 'A1 반복. 마지막에 Cmaj7을 유지한다.', 2),
(108, 'B', 'B', 17, 24, 'C Major', 'Gm7–C7에서 Fmaj7로 가는 브리지, 마지막에 Abm7–Db7.', 3),
(108, 'A3', 'A3', 25, 32, 'C Major', 'A1을 다시 연주하며 Cmaj7로 마무리.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(10801, 108, 1, 'A1', 'C Major', 'Dm7 / G7', 'C Major의 ii7→V7, 기본 ii–V. C 코드를 향하는 흐름으로, G7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Dm7)'),
(10802, 108, 2, 'A1', 'C Major', 'Dm7 / G7', 'C Major의 ii7→V7, 기본 ii–V. C 코드를 향하는 흐름으로, G7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Dm7)'),
(10803, 108, 3, 'A1', 'C Major', 'Em7 / A7', 'C Major의 iii7→VI7, 기본 ii–V. D 코드를 향하는 흐름으로, A7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Em7)'),
(10804, 108, 4, 'A1', 'C Major', 'Em7 / A7', 'C Major의 iii7→VI7, 기본 ii–V. D 코드를 향하는 흐름으로, A7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Em7)'),
(10805, 108, 5, 'A1', 'C Major', 'Am7 / D7', 'C Major의 vi7→II7, ii–V(2-5) 진행. G 코드를 향하는 흐름으로, D7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)'),
(10806, 108, 6, 'A1', 'C Major', 'Abm7 / Db7', 'C Major의 bvi7→bII7, ii–V(2-5) 진행. Gb 코드를 향하는 흐름으로, Db7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Abm7)'),
(10807, 108, 7, 'A1', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(10808, 108, 8, 'A1', 'C Major', 'Dm7 / G7', 'C Major의 ii7→V7, 기본 ii–V. C 코드를 향하는 흐름으로, G7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Dm7)'),
(10809, 108, 9, 'A2', 'C Major', 'Dm7 / G7', 'C Major의 ii7→V7, 기본 ii–V. C 코드를 향하는 흐름으로, G7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Dm7)'),
(10810, 108, 10, 'A2', 'C Major', 'Dm7 / G7', 'C Major의 ii7→V7, 기본 ii–V. C 코드를 향하는 흐름으로, G7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Dm7)'),
(10811, 108, 11, 'A2', 'C Major', 'Em7 / A7', 'C Major의 iii7→VI7, 기본 ii–V. D 코드를 향하는 흐름으로, A7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Em7)'),
(10812, 108, 12, 'A2', 'C Major', 'Em7 / A7', 'C Major의 iii7→VI7, 기본 ii–V. D 코드를 향하는 흐름으로, A7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Em7)'),
(10813, 108, 13, 'A2', 'C Major', 'Am7 / D7', 'C Major의 vi7→II7, ii–V(2-5) 진행. G 코드를 향하는 흐름으로, D7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)'),
(10814, 108, 14, 'A2', 'C Major', 'Abm7 / Db7', 'C Major의 bvi7→bII7, ii–V(2-5) 진행. Gb 코드를 향하는 흐름으로, Db7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Abm7)'),
(10815, 108, 15, 'A2', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(10816, 108, 16, 'A2', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(10817, 108, 17, 'B', 'C Major', 'Gm7 / C7', 'C Major의 v7→I7, ii–V(2-5) 진행. F 코드를 향하는 흐름으로, C7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(10818, 108, 18, 'B', 'C Major', 'Gm7 / C7', 'C Major의 v7→I7, ii–V(2-5) 진행. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(10819, 108, 19, 'B', 'C Major', 'Fmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(10820, 108, 20, 'B', 'C Major', 'Fmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(10821, 108, 21, 'B', 'C Major', 'Am7 / D7', 'C Major의 vi7→II7, ii–V(2-5) 진행. G 코드를 향하는 흐름으로, D7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)'),
(10822, 108, 22, 'B', 'C Major', 'Abm7 / Db7', 'C Major의 bvi7→bII7, ii–V(2-5) 진행. Gb 코드를 향하는 흐름으로, Db7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Abm7)'),
(10823, 108, 23, 'B', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(10824, 108, 24, 'B', 'C Major', 'Dm7 / G7', 'C Major의 ii7→V7, 기본 ii–V. C 코드를 향하는 흐름으로, G7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Dm7)'),
(10825, 108, 25, 'A3', 'C Major', 'Dm7 / G7', 'C Major의 ii7→V7, 기본 ii–V. C 코드를 향하는 흐름으로, G7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Dm7)'),
(10826, 108, 26, 'A3', 'C Major', 'Dm7 / G7', 'C Major의 ii7→V7, 기본 ii–V. C 코드를 향하는 흐름으로, G7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Dm7)'),
(10827, 108, 27, 'A3', 'C Major', 'Em7 / A7', 'C Major의 iii7→VI7, 기본 ii–V. D 코드를 향하는 흐름으로, A7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Em7)'),
(10828, 108, 28, 'A3', 'C Major', 'Em7 / A7', 'C Major의 iii7→VI7, 기본 ii–V. D 코드를 향하는 흐름으로, A7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Em7)'),
(10829, 108, 29, 'A3', 'C Major', 'Am7 / D7', 'C Major의 vi7→II7, ii–V(2-5) 진행. G 코드를 향하는 흐름으로, D7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)'),
(10830, 108, 30, 'A3', 'C Major', 'Abm7 / Db7', 'C Major의 bvi7→bII7, ii–V(2-5) 진행. Gb 코드를 향하는 흐름으로, Db7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Abm7)'),
(10831, 108, 31, 'A3', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(10832, 108, 32, 'A3', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(10801, 0.00, 2.00, 'Dm7', 'D', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(10801, 2.00, 2.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(10802, 0.00, 2.00, 'Dm7', 'D', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(10802, 2.00, 2.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(10803, 0.00, 2.00, 'Em7', 'E', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(10803, 2.00, 2.00, 'A7', 'A', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(10804, 0.00, 2.00, 'Em7', 'E', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(10804, 2.00, 2.00, 'A7', 'A', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(10805, 0.00, 2.00, 'Am7', 'A', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(10805, 2.00, 2.00, 'D7', 'D', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(10806, 0.00, 2.00, 'Abm7', 'Ab', 'm7', 'bvi7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(10806, 2.00, 2.00, 'Db7', 'Db', '7', 'bII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(10807, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(10808, 0.00, 2.00, 'Dm7', 'D', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(10808, 2.00, 2.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(10809, 0.00, 2.00, 'Dm7', 'D', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(10809, 2.00, 2.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(10810, 0.00, 2.00, 'Dm7', 'D', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(10810, 2.00, 2.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(10811, 0.00, 2.00, 'Em7', 'E', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(10811, 2.00, 2.00, 'A7', 'A', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(10812, 0.00, 2.00, 'Em7', 'E', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(10812, 2.00, 2.00, 'A7', 'A', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(10813, 0.00, 2.00, 'Am7', 'A', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(10813, 2.00, 2.00, 'D7', 'D', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(10814, 0.00, 2.00, 'Abm7', 'Ab', 'm7', 'bvi7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(10814, 2.00, 2.00, 'Db7', 'Db', '7', 'bII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(10815, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(10816, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(10817, 0.00, 2.00, 'Gm7', 'G', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(10817, 2.00, 2.00, 'C7', 'C', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(10818, 0.00, 2.00, 'Gm7', 'G', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(10818, 2.00, 2.00, 'C7', 'C', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(10819, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(10820, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(10821, 0.00, 2.00, 'Am7', 'A', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(10821, 2.00, 2.00, 'D7', 'D', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(10822, 0.00, 2.00, 'Abm7', 'Ab', 'm7', 'bvi7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(10822, 2.00, 2.00, 'Db7', 'Db', '7', 'bII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(10823, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(10824, 0.00, 2.00, 'Dm7', 'D', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(10824, 2.00, 2.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(10825, 0.00, 2.00, 'Dm7', 'D', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(10825, 2.00, 2.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(10826, 0.00, 2.00, 'Dm7', 'D', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(10826, 2.00, 2.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(10827, 0.00, 2.00, 'Em7', 'E', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(10827, 2.00, 2.00, 'A7', 'A', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(10828, 0.00, 2.00, 'Em7', 'E', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(10828, 2.00, 2.00, 'A7', 'A', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(10829, 0.00, 2.00, 'Am7', 'A', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(10829, 2.00, 2.00, 'D7', 'D', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(10830, 0.00, 2.00, 'Abm7', 'Ab', 'm7', 'bvi7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(10830, 2.00, 2.00, 'Db7', 'Db', '7', 'bII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(10831, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(10832, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B');

-- ---------------------------------------------------------------------
-- Confirmation (confirmation)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(109, 'confirmation', 'Confirmation', 'Charlie Parker', '', 'F Major', 200, '4/4', '32마디 AABA', '고급', 'jazz standard, bebop, ii-V, F major', '1945년 Charlie Parker의 비밥 대표곡. Fmaj7–Em7b5–A7–Dm7–G7–Cm7–F7–Bb7로 이어지는 빠른 ii-V 연쇄가 특징이다. 널리 연주되는 리드시트를 바탕으로 정리했다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(109, 'A1', 'A1', 1, 8, 'F Major', 'Fmaj7에서 Em7b5–A7b9–Dm7–G7–Cm7–F7–Bb7로 내려가는 비밥 ii-V 연쇄.', 1),
(109, 'A2', 'A2', 9, 16, 'F Major', 'A1 반복.', 2),
(109, 'B', 'B', 17, 24, 'Bb Major', 'Cm7–F7–Bbmaj7, Bbm7–Eb7–Abmaj7, Am7–D7–Abm7–Db7로 전조를 반복하는 브리지.', 3),
(109, 'A3', 'A3', 25, 32, 'F Major', 'A1을 다시 연주하며 Fmaj7로 마무리.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(10901, 109, 1, 'A1', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(10902, 109, 2, 'A1', 'F Major', 'Em7b5 / A7b9', 'F Major의 vii7b5→III7. D를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Em7b5)'),
(10903, 109, 3, 'A1', 'F Major', 'Dm7 / G7', 'F Major의 vi7→II7, ii–V(2-5) 진행. 다음 C 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Dm7)'),
(10904, 109, 4, 'A1', 'F Major', 'Cm7 / F7', 'F Major의 v7→I7, ii–V(2-5) 진행. 다음 Bb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(10905, 109, 5, 'A1', 'F Major', 'Bb7', 'F Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(10906, 109, 6, 'A1', 'F Major', 'Am7 / D7', 'F Major의 iii7→VI7, 기본 ii–V. 다음 G 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)'),
(10907, 109, 7, 'A1', 'F Major', 'Gm7 / C7', 'F Major의 ii7→V7, 기본 ii–V. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(10908, 109, 8, 'A1', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(10909, 109, 9, 'A2', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(10910, 109, 10, 'A2', 'F Major', 'Em7b5 / A7b9', 'F Major의 vii7b5→III7. D를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Em7b5)'),
(10911, 109, 11, 'A2', 'F Major', 'Dm7 / G7', 'F Major의 vi7→II7, ii–V(2-5) 진행. 다음 C 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Dm7)'),
(10912, 109, 12, 'A2', 'F Major', 'Cm7 / F7', 'F Major의 v7→I7, ii–V(2-5) 진행. 다음 Bb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(10913, 109, 13, 'A2', 'F Major', 'Bb7', 'F Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(10914, 109, 14, 'A2', 'F Major', 'Am7 / D7', 'F Major의 iii7→VI7, 기본 ii–V. 다음 G 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)'),
(10915, 109, 15, 'A2', 'F Major', 'Gm7 / C7', 'F Major의 ii7→V7, 기본 ii–V. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(10916, 109, 16, 'A2', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(10917, 109, 17, 'B', 'Bb Major', 'Cm7 / F7', 'Bb Major의 ii7→V7, 기본 ii–V. 다음 Bb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(10918, 109, 18, 'B', 'Bb Major', 'Bbmaj7', 'Bb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Bbmaj7)'),
(10919, 109, 19, 'B', 'Bb Major', 'Bbm7 / Eb7', 'Bb Major의 i7→IV7, ii–V(2-5) 진행. 다음 Ab 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Bbm7)'),
(10920, 109, 20, 'B', 'Bb Major', 'Abmaj7', 'Bb Major의 bVIImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Abmaj7)'),
(10921, 109, 21, 'B', 'F Major', 'Am7 / D7', 'F Major의 iii7→VI7, 기본 ii–V. G 코드를 향하는 흐름으로, D7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)'),
(10922, 109, 22, 'B', 'F Major', 'Abm7 / Db7', 'F Major의 biii7→bVI7, ii–V(2-5) 진행. Gb 코드를 향하는 흐름으로, Db7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Abm7)'),
(10923, 109, 23, 'B', 'F Major', 'Gm7 / C7', 'F Major의 ii7→V7, 기본 ii–V. F 코드를 향하는 흐름으로, C7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(10924, 109, 24, 'B', 'F Major', 'Gm7 / C7', 'F Major의 ii7→V7, 기본 ii–V. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(10925, 109, 25, 'A3', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(10926, 109, 26, 'A3', 'F Major', 'Em7b5 / A7b9', 'F Major의 vii7b5→III7. D를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Em7b5)'),
(10927, 109, 27, 'A3', 'F Major', 'Dm7 / G7', 'F Major의 vi7→II7, ii–V(2-5) 진행. 다음 C 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Dm7)'),
(10928, 109, 28, 'A3', 'F Major', 'Cm7 / F7', 'F Major의 v7→I7, ii–V(2-5) 진행. 다음 Bb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(10929, 109, 29, 'A3', 'F Major', 'Bb7', 'F Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(10930, 109, 30, 'A3', 'F Major', 'Am7 / D7', 'F Major의 iii7→VI7, 기본 ii–V. 다음 G 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)'),
(10931, 109, 31, 'A3', 'F Major', 'Gm7 / C7', 'F Major의 ii7→V7, 기본 ii–V. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(10932, 109, 32, 'A3', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(10901, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(10902, 0.00, 2.00, 'Em7b5', 'E', 'm7b5', 'vii7b5', '컬러 코드', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(10902, 2.00, 2.00, 'A7b9', 'A', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(10903, 0.00, 2.00, 'Dm7', 'D', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(10903, 2.00, 2.00, 'G7', 'G', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(10904, 0.00, 2.00, 'Cm7', 'C', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(10904, 2.00, 2.00, 'F7', 'F', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(10905, 0.00, 4.00, 'Bb7', 'Bb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(10906, 0.00, 2.00, 'Am7', 'A', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(10906, 2.00, 2.00, 'D7', 'D', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(10907, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(10907, 2.00, 2.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(10908, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(10909, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(10910, 0.00, 2.00, 'Em7b5', 'E', 'm7b5', 'vii7b5', '컬러 코드', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(10910, 2.00, 2.00, 'A7b9', 'A', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(10911, 0.00, 2.00, 'Dm7', 'D', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(10911, 2.00, 2.00, 'G7', 'G', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(10912, 0.00, 2.00, 'Cm7', 'C', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(10912, 2.00, 2.00, 'F7', 'F', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(10913, 0.00, 4.00, 'Bb7', 'Bb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(10914, 0.00, 2.00, 'Am7', 'A', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(10914, 2.00, 2.00, 'D7', 'D', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(10915, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(10915, 2.00, 2.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(10916, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(10917, 0.00, 2.00, 'Cm7', 'C', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(10917, 2.00, 2.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(10918, 0.00, 4.00, 'Bbmaj7', 'Bb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(10919, 0.00, 2.00, 'Bbm7', 'Bb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(10919, 2.00, 2.00, 'Eb7', 'Eb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(10920, 0.00, 4.00, 'Abmaj7', 'Ab', 'maj7', 'bVIImaj7', '컬러 코드', 'Ionian', 'Lydian', 'C / G', 'Ab, Bb, C, Db, Eb, F, G'),
(10921, 0.00, 2.00, 'Am7', 'A', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(10921, 2.00, 2.00, 'D7', 'D', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(10922, 0.00, 2.00, 'Abm7', 'Ab', 'm7', 'biii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(10922, 2.00, 2.00, 'Db7', 'Db', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(10923, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(10923, 2.00, 2.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(10924, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(10924, 2.00, 2.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(10925, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(10926, 0.00, 2.00, 'Em7b5', 'E', 'm7b5', 'vii7b5', '컬러 코드', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(10926, 2.00, 2.00, 'A7b9', 'A', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(10927, 0.00, 2.00, 'Dm7', 'D', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(10927, 2.00, 2.00, 'G7', 'G', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(10928, 0.00, 2.00, 'Cm7', 'C', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(10928, 2.00, 2.00, 'F7', 'F', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(10929, 0.00, 4.00, 'Bb7', 'Bb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(10930, 0.00, 2.00, 'Am7', 'A', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(10930, 2.00, 2.00, 'D7', 'D', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(10931, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(10931, 2.00, 2.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(10932, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E');

-- ---------------------------------------------------------------------
-- 마디 <-> 릭 연결 (릭 id 1~18 은 seed_attya.sql 이 넣는 릭)
-- ---------------------------------------------------------------------
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10101, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10102, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10103, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10104, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10105, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10106, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10107, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10108, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10109, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10110, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10111, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10112, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10113, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10114, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10115, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10116, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10117, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10118, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10119, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10120, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10121, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10122, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10123, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10124, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10125, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10126, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10127, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10128, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10129, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10130, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10131, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10132, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10201, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10202, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10203, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10204, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10205, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10206, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10206, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10207, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10208, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10209, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10210, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10211, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10212, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10213, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10214, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10214, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10215, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10216, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10301, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10301, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10302, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10302, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10303, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10303, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10304, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10304, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10305, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10305, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10306, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10306, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10307, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10307, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10308, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10308, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10309, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10309, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10310, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10310, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10311, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10311, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10312, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10312, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10313, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10313, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10314, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10314, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10315, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10315, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10316, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10316, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10317, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10317, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10318, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10318, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10319, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10319, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10320, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10320, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10321, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10321, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10322, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10322, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10323, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10323, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10324, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10324, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10325, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10325, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10326, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10326, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10327, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10327, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10328, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10328, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10329, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10329, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10330, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10330, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10331, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10331, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10332, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10332, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10401, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10401, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10402, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10402, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10403, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10403, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10404, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10404, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10405, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10405, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10406, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10406, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10407, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10407, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10408, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10408, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10409, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10409, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10410, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10410, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10411, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10411, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10412, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10412, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10413, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10413, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10414, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10414, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10415, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10415, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10416, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10416, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10417, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10417, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10418, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10418, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10419, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10419, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10420, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10420, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10421, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10421, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10422, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10422, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10423, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10423, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10424, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10424, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10425, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10425, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10426, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10426, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10427, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10427, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10428, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10428, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10429, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10429, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10430, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10430, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10431, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10431, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10432, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10432, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10501, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10501, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10502, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10503, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10504, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10505, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10505, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10506, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10507, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10508, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10509, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10509, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10510, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10510, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10511, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10511, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10512, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10512, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10513, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10513, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10514, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10514, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10515, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10515, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10516, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10517, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10518, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10518, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10519, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10520, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10521, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10522, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10523, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10524, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10525, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10525, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10526, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10527, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10527, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10528, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10529, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10529, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10530, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10531, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10532, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10601, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10601, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10602, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10602, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10603, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10603, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10604, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10604, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10605, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10605, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10606, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10606, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10607, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10607, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10608, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10608, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10609, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10609, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10610, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10610, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10611, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10611, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10612, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10612, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10613, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10613, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10614, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10614, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10615, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10615, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10616, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10616, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10617, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10617, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10618, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10618, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10619, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10619, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10620, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10620, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10621, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10621, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10622, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10622, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10623, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10623, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10624, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10624, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10625, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10625, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10626, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10626, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10627, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10627, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10628, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10628, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10629, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10629, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10630, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10630, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10631, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10631, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10632, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10632, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10701, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10702, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10703, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10704, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10705, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10706, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10707, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10708, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10709, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10710, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10711, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10712, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10801, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10801, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10802, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10802, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10803, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10803, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10804, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10804, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10805, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10805, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10806, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10806, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10807, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10807, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10808, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10808, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10809, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10809, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10810, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10810, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10811, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10811, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10812, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10812, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10813, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10813, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10814, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10814, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10815, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10815, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10816, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10816, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10817, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10817, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10818, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10818, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10819, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10819, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10820, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10820, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10821, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10821, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10822, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10822, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10823, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10823, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10824, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10824, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10825, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10825, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10826, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10826, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10827, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10827, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10828, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10828, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10829, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10829, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10830, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10830, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10831, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10831, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10832, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10832, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10901, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10901, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10902, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10902, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10903, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10903, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10904, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10905, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10906, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10906, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10907, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10907, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10908, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10909, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10909, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10910, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10910, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10911, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10911, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10912, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10913, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10914, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10914, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10915, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10915, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10916, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10917, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10917, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10918, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10918, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10919, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10919, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10920, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10921, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10922, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10923, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10924, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10924, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10925, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10925, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10926, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10926, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10927, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10927, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10928, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10929, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10930, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10930, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10931, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10931, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10932, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);

SET FOREIGN_KEY_CHECKS = 1;

SELECT CONCAT('재즈 스탠다드 ', COUNT(*), '곡 준비 완료') AS message FROM songs WHERE is_seed = 1;
