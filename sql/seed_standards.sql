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
DELETE FROM chords WHERE measure_id IN (SELECT id FROM measures WHERE song_id IN (SELECT id FROM songs WHERE slug IN ('autumn-leaves', 'blue-bossa', 'fly-me-to-the-moon', 'misty', 'stella-by-starlight', 'there-will-never-be-another-you', 'solar', 'satin-doll', 'confirmation', 'oleo', 'polka-dots-and-moonbeams', 'days-of-wine-and-roses', 'i-will-wait-for-you', 'what-are-you-doing-the-rest-of-your-life')));
DELETE FROM measure_licks WHERE measure_id IN (SELECT id FROM measures WHERE song_id IN (SELECT id FROM songs WHERE slug IN ('autumn-leaves', 'blue-bossa', 'fly-me-to-the-moon', 'misty', 'stella-by-starlight', 'there-will-never-be-another-you', 'solar', 'satin-doll', 'confirmation', 'oleo', 'polka-dots-and-moonbeams', 'days-of-wine-and-roses', 'i-will-wait-for-you', 'what-are-you-doing-the-rest-of-your-life')));
DELETE FROM measures WHERE song_id IN (SELECT id FROM songs WHERE slug IN ('autumn-leaves', 'blue-bossa', 'fly-me-to-the-moon', 'misty', 'stella-by-starlight', 'there-will-never-be-another-you', 'solar', 'satin-doll', 'confirmation', 'oleo', 'polka-dots-and-moonbeams', 'days-of-wine-and-roses', 'i-will-wait-for-you', 'what-are-you-doing-the-rest-of-your-life'));
DELETE FROM sections WHERE song_id IN (SELECT id FROM songs WHERE slug IN ('autumn-leaves', 'blue-bossa', 'fly-me-to-the-moon', 'misty', 'stella-by-starlight', 'there-will-never-be-another-you', 'solar', 'satin-doll', 'confirmation', 'oleo', 'polka-dots-and-moonbeams', 'days-of-wine-and-roses', 'i-will-wait-for-you', 'what-are-you-doing-the-rest-of-your-life'));
DELETE FROM songs WHERE slug IN ('autumn-leaves', 'blue-bossa', 'fly-me-to-the-moon', 'misty', 'stella-by-starlight', 'there-will-never-be-another-you', 'solar', 'satin-doll', 'confirmation', 'oleo', 'polka-dots-and-moonbeams', 'days-of-wine-and-roses', 'i-will-wait-for-you', 'what-are-you-doing-the-rest-of-your-life');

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
-- Oleo (oleo)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(110, 'oleo', 'Oleo', 'Sonny Rollins', '', 'Bb Major', 240, '4/4', '32마디 AABA', '고급', 'jazz standard, rhythm changes, bebop, Bb major', '1954년 Sonny Rollins의 리듬 체인지 곡. Gershwin의 《I Got Rhythm》 화성을 빌려 I–VI–ii–V(A)와 5도씩 내려가는 도미넌트 체인(B)으로 이루어진, 재즈 잼의 필수곡.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(110, 'A1', 'A1', 1, 8, 'Bb Major', 'Bb6–G7–Cm7–F7의 I–VI–ii–V 턴어라운드가 두 번, Fm7–Bb7–Eb–Ebm6로 이어진다.', 1),
(110, 'A2', 'A2', 9, 16, 'Bb Major', 'A1 반복. 마지막 마디가 Bb6로 떨어져 브리지를 준비한다.', 2),
(110, 'B', 'B', 17, 24, 'Bb Major', 'D7–G7–C7–F7이 2마디씩 5도 하행하는 리듬 체인지 브리지.', 3),
(110, 'A3', 'A3', 25, 32, 'Bb Major', 'A1을 다시 연주하고 Bb6로 마무리.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(11001, 110, 1, 'A1', 'Bb Major', 'Bb6 / G7', 'Bb Major의 Imaj7(토닉) → VI7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (Bb6)'),
(11002, 110, 2, 'A1', 'Bb Major', 'Cm7 / F7', 'Bb Major의 ii7→V7, 기본 ii–V. 다음 Bb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(11003, 110, 3, 'A1', 'Bb Major', 'Bb6 / G7', 'Bb Major의 Imaj7(토닉) → VI7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (Bb6)'),
(11004, 110, 4, 'A1', 'Bb Major', 'Cm7 / F7', 'Bb Major의 ii7→V7, 기본 ii–V. Bb 코드를 향하는 흐름으로, F7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(11005, 110, 5, 'A1', 'Bb Major', 'Fm7', 'Bb Major의 v7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(11006, 110, 6, 'A1', 'Bb Major', 'Bb7', 'Bb Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(11007, 110, 7, 'A1', 'Bb Major', 'Ebmaj7', 'Bb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(11008, 110, 8, 'A1', 'Bb Major', 'Ebm6', 'Bb Major의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Ebm6)'),
(11009, 110, 9, 'A2', 'Bb Major', 'Bb6 / G7', 'Bb Major의 Imaj7(토닉) → VI7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (Bb6)'),
(11010, 110, 10, 'A2', 'Bb Major', 'Cm7 / F7', 'Bb Major의 ii7→V7, 기본 ii–V. 다음 Bb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(11011, 110, 11, 'A2', 'Bb Major', 'Bb6 / G7', 'Bb Major의 Imaj7(토닉) → VI7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (Bb6)'),
(11012, 110, 12, 'A2', 'Bb Major', 'Cm7 / F7', 'Bb Major의 ii7→V7, 기본 ii–V. Bb 코드를 향하는 흐름으로, F7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(11013, 110, 13, 'A2', 'Bb Major', 'Fm7', 'Bb Major의 v7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(11014, 110, 14, 'A2', 'Bb Major', 'Bb7', 'Bb Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(11015, 110, 15, 'A2', 'Bb Major', 'Ebmaj7', 'Bb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(11016, 110, 16, 'A2', 'Bb Major', 'Bb6', 'Bb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Bb6)'),
(11017, 110, 17, 'B', 'Bb Major', 'D7', 'Bb Major의 III7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (D7)'),
(11018, 110, 18, 'B', 'Bb Major', 'D7', 'Bb Major의 III7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (D7)'),
(11019, 110, 19, 'B', 'Bb Major', 'G7', 'Bb Major의 VI7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (G7)'),
(11020, 110, 20, 'B', 'Bb Major', 'G7', 'Bb Major의 VI7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (G7)'),
(11021, 110, 21, 'B', 'Bb Major', 'C7', 'Bb Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (C7)'),
(11022, 110, 22, 'B', 'Bb Major', 'C7', 'Bb Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (C7)'),
(11023, 110, 23, 'B', 'Bb Major', 'F7', 'Bb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (F7)'),
(11024, 110, 24, 'B', 'Bb Major', 'F7', 'Bb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (F7)'),
(11025, 110, 25, 'A3', 'Bb Major', 'Bb6 / G7', 'Bb Major의 Imaj7(토닉) → VI7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (Bb6)'),
(11026, 110, 26, 'A3', 'Bb Major', 'Cm7 / F7', 'Bb Major의 ii7→V7, 기본 ii–V. 다음 Bb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(11027, 110, 27, 'A3', 'Bb Major', 'Bb6 / G7', 'Bb Major의 Imaj7(토닉) → VI7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (Bb6)'),
(11028, 110, 28, 'A3', 'Bb Major', 'Cm7 / F7', 'Bb Major의 ii7→V7, 기본 ii–V. Bb 코드를 향하는 흐름으로, F7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(11029, 110, 29, 'A3', 'Bb Major', 'Fm7', 'Bb Major의 v7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(11030, 110, 30, 'A3', 'Bb Major', 'Bb7', 'Bb Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(11031, 110, 31, 'A3', 'Bb Major', 'Ebmaj7', 'Bb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(11032, 110, 32, 'A3', 'Bb Major', 'Bb6', 'Bb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Bb6)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(11001, 0.00, 2.00, 'Bb6', 'Bb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(11001, 2.00, 2.00, 'G7', 'G', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(11002, 0.00, 2.00, 'Cm7', 'C', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(11002, 2.00, 2.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(11003, 0.00, 2.00, 'Bb6', 'Bb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(11003, 2.00, 2.00, 'G7', 'G', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(11004, 0.00, 2.00, 'Cm7', 'C', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(11004, 2.00, 2.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(11005, 0.00, 4.00, 'Fm7', 'F', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(11006, 0.00, 4.00, 'Bb7', 'Bb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(11007, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(11008, 0.00, 4.00, 'Ebm6', 'Eb', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(11009, 0.00, 2.00, 'Bb6', 'Bb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(11009, 2.00, 2.00, 'G7', 'G', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(11010, 0.00, 2.00, 'Cm7', 'C', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(11010, 2.00, 2.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(11011, 0.00, 2.00, 'Bb6', 'Bb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(11011, 2.00, 2.00, 'G7', 'G', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(11012, 0.00, 2.00, 'Cm7', 'C', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(11012, 2.00, 2.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(11013, 0.00, 4.00, 'Fm7', 'F', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(11014, 0.00, 4.00, 'Bb7', 'Bb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(11015, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(11016, 0.00, 4.00, 'Bb6', 'Bb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(11017, 0.00, 4.00, 'D7', 'D', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(11018, 0.00, 4.00, 'D7', 'D', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(11019, 0.00, 4.00, 'G7', 'G', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(11020, 0.00, 4.00, 'G7', 'G', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(11021, 0.00, 4.00, 'C7', 'C', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(11022, 0.00, 4.00, 'C7', 'C', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(11023, 0.00, 4.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(11024, 0.00, 4.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(11025, 0.00, 2.00, 'Bb6', 'Bb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(11025, 2.00, 2.00, 'G7', 'G', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(11026, 0.00, 2.00, 'Cm7', 'C', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(11026, 2.00, 2.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(11027, 0.00, 2.00, 'Bb6', 'Bb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(11027, 2.00, 2.00, 'G7', 'G', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(11028, 0.00, 2.00, 'Cm7', 'C', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(11028, 2.00, 2.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(11029, 0.00, 4.00, 'Fm7', 'F', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(11030, 0.00, 4.00, 'Bb7', 'Bb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(11031, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(11032, 0.00, 4.00, 'Bb6', 'Bb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A');

-- ---------------------------------------------------------------------
-- Polka Dots and Moonbeams (polka-dots-and-moonbeams)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(111, 'polka-dots-and-moonbeams', 'Polka Dots and Moonbeams', 'Jimmy Van Heusen', 'Johnny Burke', 'F Major', 72, '4/4', '32마디 AABA', '중급', 'jazz standard, ballad, modulation, F major', '1940년 Jimmy Van Heusen과 Johnny Burke의 발라드. A는 I–vi–ii–V로 부드럽게 돌고, 브리지에서 장3도 위 A장조로 전조했다가 A7–D7–Gm7–C7로 F에 돌아오는 구조가 백미.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(111, 'A1', 'A1', 1, 8, 'F Major', 'Fmaj7–Dm7–Gm7–C7의 I–vi–ii–V. 5마디 Dm7–Db7과 6마디 F–Am7–Abm7의 반음 하행이 포인트.', 1),
(111, 'A2', 'A2', 9, 16, 'F Major', 'A1 반복. 마지막 마디 E7이 브리지의 A장조로 넘긴다.', 2),
(111, 'B', 'B', 17, 24, 'A Major', 'Amaj7로 장3도 전조. A#dim7이 지나가고 A7–D7–Gm7–C7로 F에 귀환.', 3),
(111, 'A3', 'A3', 25, 32, 'F Major', 'A1을 다시 연주하고 F6–Gm7–C7로 마무리.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(11101, 111, 1, 'A1', 'F Major', 'Fmaj7 / Dm7', 'F Major의 Imaj7(토닉) → vi7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11102, 111, 2, 'A1', 'F Major', 'Gm7 / C7', 'F Major의 ii7→V7, 기본 ii–V. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(11103, 111, 3, 'A1', 'F Major', 'Fmaj7 / Dm7', 'F Major의 Imaj7(토닉) → vi7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11104, 111, 4, 'A1', 'F Major', 'Gm7 / A7', 'F Major의 ii7(서브도미넌트) → III7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Gm7)'),
(11105, 111, 5, 'A1', 'F Major', 'Dm7 / Db7', 'F Major의 vi7(토닉 대리) → bVI7(컬러 코드). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Dm7)'),
(11106, 111, 6, 'A1', 'F Major', 'Fmaj7 / Am7 / Abm7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11107, 111, 7, 'A1', 'F Major', 'Gm7 / C7', 'F Major의 ii7→V7, 기본 ii–V. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(11108, 111, 8, 'A1', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11109, 111, 9, 'A2', 'F Major', 'Fmaj7 / Dm7', 'F Major의 Imaj7(토닉) → vi7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11110, 111, 10, 'A2', 'F Major', 'Gm7 / C7', 'F Major의 ii7→V7, 기본 ii–V. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(11111, 111, 11, 'A2', 'F Major', 'Fmaj7 / Dm7', 'F Major의 Imaj7(토닉) → vi7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11112, 111, 12, 'A2', 'F Major', 'Gm7 / A7', 'F Major의 ii7(서브도미넌트) → III7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Gm7)'),
(11113, 111, 13, 'A2', 'F Major', 'Dm7 / Db7', 'F Major의 vi7(토닉 대리) → bVI7(컬러 코드). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Dm7)'),
(11114, 111, 14, 'A2', 'F Major', 'Fmaj7 / Am7 / Abm7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11115, 111, 15, 'A2', 'F Major', 'Gm7 / C7', 'F Major의 ii7→V7, 기본 ii–V. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(11116, 111, 16, 'A2', 'F Major', 'Fmaj7 / E7', 'F Major의 Imaj7(토닉) → VII7(컬러 코드). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11117, 111, 17, 'B', 'A Major', 'Amaj7 / A#dim7', 'A Major의 Imaj7(토닉) → bii°7(컬러 코드). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (Amaj7)'),
(11118, 111, 18, 'B', 'A Major', 'Bm7 / E7', 'A Major의 ii7→V7, 기본 ii–V. 다음 A 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Bm7)'),
(11119, 111, 19, 'B', 'A Major', 'Amaj7 / F#m7', 'A Major의 Imaj7(토닉) → vi7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (Amaj7)'),
(11120, 111, 20, 'B', 'A Major', 'Bm7', 'A Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Bm7)'),
(11121, 111, 21, 'B', 'A Major', 'Amaj7 / A#dim7', 'A Major의 Imaj7(토닉) → bii°7(컬러 코드). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (Amaj7)'),
(11122, 111, 22, 'B', 'A Major', 'Bm7 / E7', 'A Major의 ii7→V7, 기본 ii–V. 다음 A 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Bm7)'),
(11123, 111, 23, 'B', 'A Major', 'A7 / D7', 'A Major의 I7(토닉) → IV7(서브도미넌트). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Shell (A7)'),
(11124, 111, 24, 'B', 'A Major', 'Gm7 / C7', 'A Major의 bvii7→bIII7, ii–V(2-5) 진행. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(11125, 111, 25, 'A3', 'F Major', 'Fmaj7 / Dm7', 'F Major의 Imaj7(토닉) → vi7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11126, 111, 26, 'A3', 'F Major', 'Gm7 / C7', 'F Major의 ii7→V7, 기본 ii–V. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(11127, 111, 27, 'A3', 'F Major', 'Fmaj7 / Dm7', 'F Major의 Imaj7(토닉) → vi7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11128, 111, 28, 'A3', 'F Major', 'Gm7 / A7', 'F Major의 ii7(서브도미넌트) → III7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Gm7)'),
(11129, 111, 29, 'A3', 'F Major', 'Dm7 / Db7', 'F Major의 vi7(토닉 대리) → bVI7(컬러 코드). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Dm7)'),
(11130, 111, 30, 'A3', 'F Major', 'Fmaj7 / Am7 / Abm7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11131, 111, 31, 'A3', 'F Major', 'Gm7 / C7', 'F Major의 ii7→V7, 기본 ii–V. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(11132, 111, 32, 'A3', 'F Major', 'F6 / Gm7 / C7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (F6)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(11101, 0.00, 2.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11101, 2.00, 2.00, 'Dm7', 'D', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11102, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11102, 2.00, 2.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(11103, 0.00, 2.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11103, 2.00, 2.00, 'Dm7', 'D', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11104, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11104, 2.00, 2.00, 'A7', 'A', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(11105, 0.00, 2.00, 'Dm7', 'D', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11105, 2.00, 2.00, 'Db7', 'Db', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(11106, 0.00, 1.33, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11106, 1.33, 1.33, 'Am7', 'A', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(11106, 2.67, 1.33, 'Abm7', 'Ab', 'm7', 'biii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(11107, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11107, 2.00, 2.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(11108, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11109, 0.00, 2.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11109, 2.00, 2.00, 'Dm7', 'D', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11110, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11110, 2.00, 2.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(11111, 0.00, 2.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11111, 2.00, 2.00, 'Dm7', 'D', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11112, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11112, 2.00, 2.00, 'A7', 'A', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(11113, 0.00, 2.00, 'Dm7', 'D', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11113, 2.00, 2.00, 'Db7', 'Db', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(11114, 0.00, 1.33, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11114, 1.33, 1.33, 'Am7', 'A', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(11114, 2.67, 1.33, 'Abm7', 'Ab', 'm7', 'biii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(11115, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11115, 2.00, 2.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(11116, 0.00, 2.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11116, 2.00, 2.00, 'E7', 'E', '7', 'VII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(11117, 0.00, 2.00, 'Amaj7', 'A', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'C# / G#', 'A, B, C#, D, E, F#, G#'),
(11117, 2.00, 2.00, 'A#dim7', 'A#', 'dim7', 'bii°7', '컬러 코드', 'Whole-Half Diminished', 'Half-Whole Diminished', 'C# / G', 'A#, B#, C#, D#, E, F#, G, A'),
(11118, 0.00, 2.00, 'Bm7', 'B', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(11118, 2.00, 2.00, 'E7', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(11119, 0.00, 2.00, 'Amaj7', 'A', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'C# / G#', 'A, B, C#, D, E, F#, G#'),
(11119, 2.00, 2.00, 'F#m7', 'F#', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'A / E', 'F#, G#, A, B, C#, D#, E'),
(11120, 0.00, 4.00, 'Bm7', 'B', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(11121, 0.00, 2.00, 'Amaj7', 'A', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'C# / G#', 'A, B, C#, D, E, F#, G#'),
(11121, 2.00, 2.00, 'A#dim7', 'A#', 'dim7', 'bii°7', '컬러 코드', 'Whole-Half Diminished', 'Half-Whole Diminished', 'C# / G', 'A#, B#, C#, D#, E, F#, G, A'),
(11122, 0.00, 2.00, 'Bm7', 'B', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(11122, 2.00, 2.00, 'E7', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(11123, 0.00, 2.00, 'A7', 'A', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(11123, 2.00, 2.00, 'D7', 'D', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(11124, 0.00, 2.00, 'Gm7', 'G', 'm7', 'bvii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11124, 2.00, 2.00, 'C7', 'C', '7', 'bIII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(11125, 0.00, 2.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11125, 2.00, 2.00, 'Dm7', 'D', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11126, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11126, 2.00, 2.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(11127, 0.00, 2.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11127, 2.00, 2.00, 'Dm7', 'D', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11128, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11128, 2.00, 2.00, 'A7', 'A', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(11129, 0.00, 2.00, 'Dm7', 'D', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11129, 2.00, 2.00, 'Db7', 'Db', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(11130, 0.00, 1.33, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11130, 1.33, 1.33, 'Am7', 'A', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(11130, 2.67, 1.33, 'Abm7', 'Ab', 'm7', 'biii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(11131, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11131, 2.00, 2.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(11132, 0.00, 1.33, 'F6', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11132, 1.33, 1.33, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11132, 2.67, 1.33, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb');

-- ---------------------------------------------------------------------
-- Days of Wine and Roses (days-of-wine-and-roses)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(112, 'days-of-wine-and-roses', 'Days of Wine and Roses', 'Henry Mancini', 'Johnny Mercer', 'F Major', 120, '4/4', '32마디 ABAC', '중급', 'jazz standard, ABAC, ii-V, F major', '1962년 동명 영화의 주제가(아카데미 주제가상). 2마디째 Eb7#11로 곧바로 조성을 흔들고, B는 ii–V 연쇄, C는 Am7으로 시작해 Bm7b5–E7b9로 A단조를 거쳐 F로 돌아오는 ABAC 32마디.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(112, 'A1', 'A1', 1, 8, 'F Major', 'Fmaj7–Eb7#11–Am7–D7b9로 출발해 Gm7을 거쳐 Eb7로 A를 닫는다.', 1),
(112, 'B', 'B', 9, 16, 'F Major', 'Am7–Dm7–Gm7–Gm7/F–Em7b5–A7b9–Dm7–G7–Gm7–C7의 ii–V 연쇄.', 2),
(112, 'A2', 'A2', 17, 24, 'F Major', 'A1 반복.', 3),
(112, 'C', 'C', 25, 32, 'F Major', 'Am7–Dm7–Bm7b5–E7b9로 A단조를 만들고 Am7–D7–Gm7–C7로 F에 착지.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(11201, 112, 1, 'A1', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11202, 112, 2, 'A1', 'F Major', 'Eb7#11', 'F Major의 bVII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Eb7#11)'),
(11203, 112, 3, 'A1', 'F Major', 'Am7', 'F Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Am7)'),
(11204, 112, 4, 'A1', 'F Major', 'D7b9', 'F Major의 VI7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (D7b9)'),
(11205, 112, 5, 'A1', 'F Major', 'Gm7', 'F Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Gm7)'),
(11206, 112, 6, 'A1', 'F Major', 'Gm7', 'F Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Gm7)'),
(11207, 112, 7, 'A1', 'F Major', 'Eb7', 'F Major의 bVII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Eb7)'),
(11208, 112, 8, 'A1', 'F Major', 'Eb7', 'F Major의 bVII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Eb7)'),
(11209, 112, 9, 'B', 'F Major', 'Am7', 'F Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Am7)'),
(11210, 112, 10, 'B', 'F Major', 'Dm7', 'F Major의 vi7. 토닉 대리 컬러로, 같은 조의 3도·5도를 공통음으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(11211, 112, 11, 'B', 'F Major', 'Gm7', 'F Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Gm7)'),
(11212, 112, 12, 'B', 'F Major', 'Gm7/F', 'F Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Gm7/F)'),
(11213, 112, 13, 'B', 'F Major', 'Em7b5 / A7b9', 'F Major의 vii7b5→III7. D를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Em7b5)'),
(11214, 112, 14, 'B', 'F Major', 'Dm7 / G7', 'F Major의 vi7→II7, ii–V(2-5) 진행. C 코드를 향하는 흐름으로, G7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Dm7)'),
(11215, 112, 15, 'B', 'F Major', 'Gm7', 'F Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Gm7)'),
(11216, 112, 16, 'B', 'F Major', 'C7', 'F Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (C7)'),
(11217, 112, 17, 'A2', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11218, 112, 18, 'A2', 'F Major', 'Eb7#11', 'F Major의 bVII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Eb7#11)'),
(11219, 112, 19, 'A2', 'F Major', 'Am7', 'F Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Am7)'),
(11220, 112, 20, 'A2', 'F Major', 'D7b9', 'F Major의 VI7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (D7b9)'),
(11221, 112, 21, 'A2', 'F Major', 'Gm7', 'F Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Gm7)'),
(11222, 112, 22, 'A2', 'F Major', 'Gm7', 'F Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Gm7)'),
(11223, 112, 23, 'A2', 'F Major', 'Eb7', 'F Major의 bVII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Eb7)'),
(11224, 112, 24, 'A2', 'F Major', 'Eb7', 'F Major의 bVII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Eb7)'),
(11225, 112, 25, 'C', 'F Major', 'Am7', 'F Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Am7)'),
(11226, 112, 26, 'C', 'F Major', 'Dm7', 'F Major의 vi7. 토닉 대리 컬러로, 같은 조의 3도·5도를 공통음으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(11227, 112, 27, 'C', 'F Major', 'Bm7b5', 'F Major의 #iv7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Bm7b5)'),
(11228, 112, 28, 'C', 'F Major', 'E7b9', 'F Major의 VII7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (E7b9)'),
(11229, 112, 29, 'C', 'F Major', 'Am7 / D7', 'F Major의 iii7→VI7, 기본 ii–V. 다음 G 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)'),
(11230, 112, 30, 'C', 'F Major', 'Gm7 / C7', 'F Major의 ii7→V7, 기본 ii–V. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(11231, 112, 31, 'C', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11232, 112, 32, 'C', 'F Major', 'Gm7 / C7', 'F Major의 ii7→V7, 기본 ii–V. F 코드를 향하는 흐름으로, C7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(11201, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11202, 0.00, 4.00, 'Eb7#11', 'Eb', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(11203, 0.00, 4.00, 'Am7', 'A', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(11204, 0.00, 4.00, 'D7b9', 'D', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(11205, 0.00, 4.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11206, 0.00, 4.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11207, 0.00, 4.00, 'Eb7', 'Eb', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(11208, 0.00, 4.00, 'Eb7', 'Eb', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(11209, 0.00, 4.00, 'Am7', 'A', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(11210, 0.00, 4.00, 'Dm7', 'D', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11211, 0.00, 4.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11212, 0.00, 4.00, 'Gm7/F', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11213, 0.00, 2.00, 'Em7b5', 'E', 'm7b5', 'vii7b5', '컬러 코드', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(11213, 2.00, 2.00, 'A7b9', 'A', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(11214, 0.00, 2.00, 'Dm7', 'D', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11214, 2.00, 2.00, 'G7', 'G', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(11215, 0.00, 4.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11216, 0.00, 4.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(11217, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11218, 0.00, 4.00, 'Eb7#11', 'Eb', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(11219, 0.00, 4.00, 'Am7', 'A', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(11220, 0.00, 4.00, 'D7b9', 'D', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(11221, 0.00, 4.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11222, 0.00, 4.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11223, 0.00, 4.00, 'Eb7', 'Eb', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(11224, 0.00, 4.00, 'Eb7', 'Eb', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(11225, 0.00, 4.00, 'Am7', 'A', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(11226, 0.00, 4.00, 'Dm7', 'D', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11227, 0.00, 4.00, 'Bm7b5', 'B', 'm7b5', '#iv7b5', '컬러 코드', 'Locrian', 'Locrian #2', 'D / A', 'B, C, D, E, F, G, A'),
(11228, 0.00, 4.00, 'E7b9', 'E', '7', 'VII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(11229, 0.00, 2.00, 'Am7', 'A', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(11229, 2.00, 2.00, 'D7', 'D', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(11230, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11230, 2.00, 2.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(11231, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11232, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11232, 2.00, 2.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb');

-- ---------------------------------------------------------------------
-- I Will Wait For You (i-will-wait-for-you)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(113, 'i-will-wait-for-you', 'I Will Wait For You', 'Michel Legrand', 'Norman Gimbel', 'D Minor', 120, '4/4', '32마디 AA''', '중급', 'jazz standard, minor key, ii-V-i, D minor', '1964년 영화 《셰르부르의 우산》의 주제곡. D단조에서 D7b9–Gm7, Db7–C7로 이어지는 반음 하행과 Em7b5–A7b9의 단조 ii–V가 반복되는 32마디 AA'' 형식.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(113, 'A1', 'A1', 1, 16, 'D Minor', 'Dm7–D7b9–Gm7–Db7–C7sus–C7으로 내려가 Bbmaj7/F–Fmaj7에서 잠시 F장조, 다시 Em7b5–A7b9로 Dm7.', 1),
(113, 'A2', 'A2', 17, 32, 'D Minor', 'A1 반복. 마지막 두 마디를 Dm7로 길게 끌며 마무리.', 2);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(11301, 113, 1, 'A1', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(11302, 113, 2, 'A1', 'D Minor', 'D7b9', 'D Minor의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (D7b9)'),
(11303, 113, 3, 'A1', 'D Minor', 'Gm7', 'D Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(11304, 113, 4, 'A1', 'D Minor', 'Db7', 'D Minor의 VII7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Db7)'),
(11305, 113, 5, 'A1', 'D Minor', 'C7sus', 'D Minor의 bVII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (C7sus)'),
(11306, 113, 6, 'A1', 'D Minor', 'C7 / C7b9', 'D Minor의 bVII7(컬러 코드) → bVII7(컬러 코드). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Shell (C7)'),
(11307, 113, 7, 'A1', 'D Minor', 'Bbmaj7/F / Fmaj7', 'D Minor의 bVImaj7(컬러 코드) → bIIImaj7(컬러 코드). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (Bbmaj7/F)'),
(11308, 113, 8, 'A1', 'D Minor', 'Em7b5 / A7b9', 'D Minor의 ii7b5→V7. D를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Em7b5)'),
(11309, 113, 9, 'A1', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(11310, 113, 10, 'A1', 'D Minor', 'D7b9', 'D Minor의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (D7b9)'),
(11311, 113, 11, 'A1', 'D Minor', 'Gm7 / Gm7/F', 'D Minor의 iv7(서브도미넌트) → iv7(서브도미넌트). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Gm7)'),
(11312, 113, 12, 'A1', 'D Minor', 'Em7b5 / A7b9', 'D Minor의 ii7b5→V7. D를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Em7b5)'),
(11313, 113, 13, 'A1', 'D Minor', 'Dm7 / Bm7b5', 'D Minor의 i7(토닉) → vi7b5(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Dm7)'),
(11314, 113, 14, 'A1', 'D Minor', 'Em7b5 / A7b9', 'D Minor의 ii7b5→V7. D를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Em7b5)'),
(11315, 113, 15, 'A1', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(11316, 113, 16, 'A1', 'D Minor', 'Em7b5 / A7b9', 'D Minor의 ii7b5→V7. D를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Em7b5)'),
(11317, 113, 17, 'A2', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(11318, 113, 18, 'A2', 'D Minor', 'D7b9', 'D Minor의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (D7b9)'),
(11319, 113, 19, 'A2', 'D Minor', 'Gm7', 'D Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(11320, 113, 20, 'A2', 'D Minor', 'Db7', 'D Minor의 VII7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Db7)'),
(11321, 113, 21, 'A2', 'D Minor', 'C7sus', 'D Minor의 bVII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (C7sus)'),
(11322, 113, 22, 'A2', 'D Minor', 'C7 / C7b9', 'D Minor의 bVII7(컬러 코드) → bVII7(컬러 코드). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Shell (C7)'),
(11323, 113, 23, 'A2', 'D Minor', 'Bbmaj7/F / Fmaj7', 'D Minor의 bVImaj7(컬러 코드) → bIIImaj7(컬러 코드). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (Bbmaj7/F)'),
(11324, 113, 24, 'A2', 'D Minor', 'Em7b5 / A7b9', 'D Minor의 ii7b5→V7. D를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Em7b5)'),
(11325, 113, 25, 'A2', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(11326, 113, 26, 'A2', 'D Minor', 'D7b9', 'D Minor의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (D7b9)'),
(11327, 113, 27, 'A2', 'D Minor', 'Gm7 / Gm7/F', 'D Minor의 iv7(서브도미넌트) → iv7(서브도미넌트). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Gm7)'),
(11328, 113, 28, 'A2', 'D Minor', 'Em7b5 / A7b9', 'D Minor의 ii7b5→V7. D를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Em7b5)'),
(11329, 113, 29, 'A2', 'D Minor', 'Dm7 / Bm7b5', 'D Minor의 i7(토닉) → vi7b5(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Dm7)'),
(11330, 113, 30, 'A2', 'D Minor', 'Em7b5 / A7b9', 'D Minor의 ii7b5→V7. D를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Em7b5)'),
(11331, 113, 31, 'A2', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(11332, 113, 32, 'A2', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(11301, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11302, 0.00, 4.00, 'D7b9', 'D', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(11303, 0.00, 4.00, 'Gm7', 'G', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11304, 0.00, 4.00, 'Db7', 'Db', '7', 'VII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(11305, 0.00, 4.00, 'C7sus', 'C', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(11306, 0.00, 2.00, 'C7', 'C', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(11306, 2.00, 2.00, 'C7b9', 'C', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(11307, 0.00, 2.00, 'Bbmaj7/F', 'Bb', 'maj7', 'bVImaj7', '컬러 코드', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(11307, 2.00, 2.00, 'Fmaj7', 'F', 'maj7', 'bIIImaj7', '컬러 코드', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11308, 0.00, 2.00, 'Em7b5', 'E', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(11308, 2.00, 2.00, 'A7b9', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(11309, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11310, 0.00, 4.00, 'D7b9', 'D', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(11311, 0.00, 2.00, 'Gm7', 'G', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11311, 2.00, 2.00, 'Gm7/F', 'G', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11312, 0.00, 2.00, 'Em7b5', 'E', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(11312, 2.00, 2.00, 'A7b9', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(11313, 0.00, 2.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11313, 2.00, 2.00, 'Bm7b5', 'B', 'm7b5', 'vi7b5', '토닉 대리', 'Locrian', 'Locrian #2', 'D / A', 'B, C, D, E, F, G, A'),
(11314, 0.00, 2.00, 'Em7b5', 'E', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(11314, 2.00, 2.00, 'A7b9', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(11315, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11316, 0.00, 2.00, 'Em7b5', 'E', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(11316, 2.00, 2.00, 'A7b9', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(11317, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11318, 0.00, 4.00, 'D7b9', 'D', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(11319, 0.00, 4.00, 'Gm7', 'G', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11320, 0.00, 4.00, 'Db7', 'Db', '7', 'VII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(11321, 0.00, 4.00, 'C7sus', 'C', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(11322, 0.00, 2.00, 'C7', 'C', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(11322, 2.00, 2.00, 'C7b9', 'C', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(11323, 0.00, 2.00, 'Bbmaj7/F', 'Bb', 'maj7', 'bVImaj7', '컬러 코드', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(11323, 2.00, 2.00, 'Fmaj7', 'F', 'maj7', 'bIIImaj7', '컬러 코드', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11324, 0.00, 2.00, 'Em7b5', 'E', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(11324, 2.00, 2.00, 'A7b9', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(11325, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11326, 0.00, 4.00, 'D7b9', 'D', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(11327, 0.00, 2.00, 'Gm7', 'G', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11327, 2.00, 2.00, 'Gm7/F', 'G', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11328, 0.00, 2.00, 'Em7b5', 'E', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(11328, 2.00, 2.00, 'A7b9', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(11329, 0.00, 2.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11329, 2.00, 2.00, 'Bm7b5', 'B', 'm7b5', 'vi7b5', '토닉 대리', 'Locrian', 'Locrian #2', 'D / A', 'B, C, D, E, F, G, A'),
(11330, 0.00, 2.00, 'Em7b5', 'E', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(11330, 2.00, 2.00, 'A7b9', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(11331, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11332, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C');

-- ---------------------------------------------------------------------
-- What Are You Doing the Rest of Your Life? (what-are-you-doing-the-rest-of-your-life)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(114, 'what-are-you-doing-the-rest-of-your-life', 'What Are You Doing the Rest of Your Life?', 'Michel Legrand', 'Alan & Marilyn Bergman', 'A Minor', 64, '4/4', '40마디 AABA', '고급', 'jazz standard, ballad, modulation, A minor', '1969년 영화 《The Happy Ending》의 주제가. A는 Am–Am/G#–Am7/G–F#m7b5로 반음씩 내려가는 라인, B는 A장조에서 Gb장조까지 전조하는 40마디 AABA 발라드.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(114, 'A1', 'A1', 1, 8, 'A Minor', 'Am–Am/G#–Am7/G–F#m7b5–Fmaj7의 하행 라인 뒤 Dm7–Dm7/C–Bm7–E7b13.', 1),
(114, 'A2', 'A2', 9, 16, 'A Minor', 'A1 반복이되 6마디에서 Bm7b5–E7b9로 Amaj7에 해결.', 2),
(114, 'B', 'B', 17, 24, 'A Major', 'Bm7–E7–Amaj7로 A장조, Abm7–Db7–Gbmaj7로 Gb장조까지 전조한 뒤 Gm7–C7–Fmaj7–E7b13.', 3),
(114, 'A3', 'A3', 25, 40, 'A Minor', 'A를 다시 연주하고 Fmaj7–F7#1 1–Am7/E–Bm7b5–E7b13로 A단조에 돌아와 마무리.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(11401, 114, 1, 'A1', 'A Minor', 'Am / Am/G#', 'A Minor의 i7(토닉) → i7(토닉). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Am)'),
(11402, 114, 2, 'A1', 'A Minor', 'Am7/G / F#m7b5', 'A Minor의 i7(토닉) → vi7b5(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Am7/G)'),
(11403, 114, 3, 'A1', 'A Minor', 'Fmaj7', 'A Minor의 bVImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11404, 114, 4, 'A1', 'A Minor', 'Fmaj7', 'A Minor의 bVImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11405, 114, 5, 'A1', 'A Minor', 'Dm7', 'A Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(11406, 114, 6, 'A1', 'A Minor', 'Dm7/C', 'A Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7/C)'),
(11407, 114, 7, 'A1', 'A Minor', 'Bm7', 'A Minor의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Bm7)'),
(11408, 114, 8, 'A1', 'A Minor', 'E7b13', 'A Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (E7b13)'),
(11409, 114, 9, 'A2', 'A Minor', 'Am / Am/G#', 'A Minor의 i7(토닉) → i7(토닉). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Am)'),
(11410, 114, 10, 'A2', 'A Minor', 'Am7/G / F#m7b5', 'A Minor의 i7(토닉) → vi7b5(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Am7/G)'),
(11411, 114, 11, 'A2', 'A Minor', 'Fmaj7', 'A Minor의 bVImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11412, 114, 12, 'A2', 'A Minor', 'Fmaj7', 'A Minor의 bVImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11413, 114, 13, 'A2', 'A Minor', 'Dm7', 'A Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(11414, 114, 14, 'A2', 'A Minor', 'Bm7b5 / E7b9', 'A Minor의 ii7b5→V7. A를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Bm7b5)'),
(11415, 114, 15, 'A2', 'A Minor', 'Amaj7', 'A Minor의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Amaj7)'),
(11416, 114, 16, 'A2', 'A Minor', 'Amaj7', 'A Minor의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Amaj7)'),
(11417, 114, 17, 'B', 'A Major', 'Bm7 / E7', 'A Major의 ii7→V7, 기본 ii–V. 다음 A 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Bm7)'),
(11418, 114, 18, 'B', 'A Major', 'Amaj7 / F#m7', 'A Major의 Imaj7(토닉) → vi7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (Amaj7)'),
(11419, 114, 19, 'B', 'A Major', 'Bm7 / E7', 'A Major의 ii7→V7, 기본 ii–V. 다음 A 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Bm7)'),
(11420, 114, 20, 'B', 'A Major', 'Amaj7', 'A Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Amaj7)'),
(11421, 114, 21, 'B', 'Gb Major', 'Abm7 / Db7', 'Gb Major의 ii7→V7, 기본 ii–V. 다음 Gb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Abm7)'),
(11422, 114, 22, 'B', 'Gb Major', 'Gbmaj7', 'Gb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gbmaj7)'),
(11423, 114, 23, 'B', 'F Major', 'Gm7 / C7', 'F Major의 ii7→V7, 기본 ii–V. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(11424, 114, 24, 'B', 'F Major', 'Fmaj7 / E7b13', 'F Major의 Imaj7(토닉) → VII7(컬러 코드). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11425, 114, 25, 'A3', 'A Minor', 'Am / Am/G#', 'A Minor의 i7(토닉) → i7(토닉). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Am)'),
(11426, 114, 26, 'A3', 'A Minor', 'Am7/G / F#m7b5', 'A Minor의 i7(토닉) → vi7b5(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Am7/G)'),
(11427, 114, 27, 'A3', 'A Minor', 'Fmaj7', 'A Minor의 bVImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11428, 114, 28, 'A3', 'A Minor', 'Fmaj7', 'A Minor의 bVImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11429, 114, 29, 'A3', 'A Minor', 'Dm7', 'A Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(11430, 114, 30, 'A3', 'A Minor', 'Dm7/C', 'A Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7/C)'),
(11431, 114, 31, 'A3', 'A Minor', 'Bm7', 'A Minor의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Bm7)'),
(11432, 114, 32, 'A3', 'A Minor', 'E7b13', 'A Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (E7b13)'),
(11433, 114, 33, 'A3', 'A Minor', 'Fmaj7', 'A Minor의 bVImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11434, 114, 34, 'A3', 'A Minor', 'Bm7b5 / E7', 'A Minor의 ii7b5→V7. A를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Bm7b5)'),
(11435, 114, 35, 'A3', 'A Minor', 'Fmaj7', 'A Minor의 bVImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11436, 114, 36, 'A3', 'A Minor', 'F7#11', 'A Minor의 bVI7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (F7#11)'),
(11437, 114, 37, 'A3', 'A Minor', 'Am7/E', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7/E)'),
(11438, 114, 38, 'A3', 'A Minor', 'Bm7b5 / E7b13', 'A Minor의 ii7b5→V7. A를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Bm7b5)'),
(11439, 114, 39, 'A3', 'A Minor', 'Am', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am)'),
(11440, 114, 40, 'A3', 'A Minor', 'Bm7b5 / E7b9', 'A Minor의 ii7b5→V7. A를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Bm7b5)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(11401, 0.00, 2.00, 'Am', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(11401, 2.00, 2.00, 'Am/G#', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(11402, 0.00, 2.00, 'Am7/G', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(11402, 2.00, 2.00, 'F#m7b5', 'F#', 'm7b5', 'vi7b5', '토닉 대리', 'Locrian', 'Locrian #2', 'A / E', 'F#, G, A, B, C, D, E'),
(11403, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'bVImaj7', '컬러 코드', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11404, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'bVImaj7', '컬러 코드', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11405, 0.00, 4.00, 'Dm7', 'D', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11406, 0.00, 4.00, 'Dm7/C', 'D', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11407, 0.00, 4.00, 'Bm7', 'B', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(11408, 0.00, 4.00, 'E7b13', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(11409, 0.00, 2.00, 'Am', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(11409, 2.00, 2.00, 'Am/G#', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(11410, 0.00, 2.00, 'Am7/G', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(11410, 2.00, 2.00, 'F#m7b5', 'F#', 'm7b5', 'vi7b5', '토닉 대리', 'Locrian', 'Locrian #2', 'A / E', 'F#, G, A, B, C, D, E'),
(11411, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'bVImaj7', '컬러 코드', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11412, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'bVImaj7', '컬러 코드', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11413, 0.00, 4.00, 'Dm7', 'D', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11414, 0.00, 2.00, 'Bm7b5', 'B', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'D / A', 'B, C, D, E, F, G, A'),
(11414, 2.00, 2.00, 'E7b9', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(11415, 0.00, 4.00, 'Amaj7', 'A', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'C# / G#', 'A, B, C#, D, E, F#, G#'),
(11416, 0.00, 4.00, 'Amaj7', 'A', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'C# / G#', 'A, B, C#, D, E, F#, G#'),
(11417, 0.00, 2.00, 'Bm7', 'B', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(11417, 2.00, 2.00, 'E7', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(11418, 0.00, 2.00, 'Amaj7', 'A', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'C# / G#', 'A, B, C#, D, E, F#, G#'),
(11418, 2.00, 2.00, 'F#m7', 'F#', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'A / E', 'F#, G#, A, B, C#, D#, E'),
(11419, 0.00, 2.00, 'Bm7', 'B', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(11419, 2.00, 2.00, 'E7', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(11420, 0.00, 4.00, 'Amaj7', 'A', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'C# / G#', 'A, B, C#, D, E, F#, G#'),
(11421, 0.00, 2.00, 'Abm7', 'Ab', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(11421, 2.00, 2.00, 'Db7', 'Db', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(11422, 0.00, 4.00, 'Gbmaj7', 'Gb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'Bb / F', 'Gb, Ab, Bb, Cb, Db, Eb, F'),
(11423, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11423, 2.00, 2.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(11424, 0.00, 2.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11424, 2.00, 2.00, 'E7b13', 'E', '7', 'VII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(11425, 0.00, 2.00, 'Am', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(11425, 2.00, 2.00, 'Am/G#', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(11426, 0.00, 2.00, 'Am7/G', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(11426, 2.00, 2.00, 'F#m7b5', 'F#', 'm7b5', 'vi7b5', '토닉 대리', 'Locrian', 'Locrian #2', 'A / E', 'F#, G, A, B, C, D, E'),
(11427, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'bVImaj7', '컬러 코드', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11428, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'bVImaj7', '컬러 코드', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11429, 0.00, 4.00, 'Dm7', 'D', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11430, 0.00, 4.00, 'Dm7/C', 'D', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11431, 0.00, 4.00, 'Bm7', 'B', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(11432, 0.00, 4.00, 'E7b13', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(11433, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'bVImaj7', '컬러 코드', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11434, 0.00, 2.00, 'Bm7b5', 'B', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'D / A', 'B, C, D, E, F, G, A'),
(11434, 2.00, 2.00, 'E7', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(11435, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'bVImaj7', '컬러 코드', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11436, 0.00, 4.00, 'F7#11', 'F', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(11437, 0.00, 4.00, 'Am7/E', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(11438, 0.00, 2.00, 'Bm7b5', 'B', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'D / A', 'B, C, D, E, F, G, A'),
(11438, 2.00, 2.00, 'E7b13', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(11439, 0.00, 4.00, 'Am', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(11440, 0.00, 2.00, 'Bm7b5', 'B', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'D / A', 'B, C, D, E, F, G, A'),
(11440, 2.00, 2.00, 'E7b9', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D');

-- ---------------------------------------------------------------------
-- 마디 <-> 릭 연결 (릭 id 1~18 은 seed_attya.sql 이 넣는 릭)
-- ---------------------------------------------------------------------
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10101, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10101, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10102, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10102, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10103, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10103, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10104, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10105, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10105, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10106, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10107, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10108, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10109, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10109, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10110, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10111, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10112, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10113, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10113, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10114, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10115, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10116, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10117, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10117, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10118, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10119, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10120, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10121, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10122, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10123, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10124, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10125, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10126, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10127, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10128, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10129, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10130, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10131, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10132, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10201, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10201, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10202, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10202, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10203, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10204, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10204, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10205, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10205, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10206, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10206, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10207, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10208, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10209, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10210, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10211, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10212, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10213, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10213, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10214, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10214, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10215, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10216, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10301, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10301, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10302, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10302, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10303, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10303, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10304, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10304, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10305, 29, 'Whole Tone Dominant 7#5' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 29);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10305, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10306, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10306, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10307, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10307, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10308, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10309, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10309, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10310, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10310, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10311, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10311, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10312, 29, 'Whole Tone Dominant 7#5' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 29);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10312, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10313, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10314, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10314, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10315, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10316, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10316, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10317, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10317, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10318, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10318, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10319, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10319, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10320, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10321, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10321, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10322, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10322, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10323, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10324, 29, 'Whole Tone Dominant 7#5' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 29);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10324, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10325, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10326, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10327, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10328, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10329, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10329, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10330, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10331, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10332, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10401, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10401, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10402, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10402, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10403, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10403, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10404, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10404, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10405, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10405, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10406, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10406, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10407, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10407, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10408, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10409, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10409, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10410, 14, 'ii-V-I Major with b9 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 14);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10410, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10411, 30, 'Mixolydian Bebop Dominant' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 30);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10412, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10413, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10413, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10414, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10414, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10415, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10415, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10416, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10417, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10418, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10419, 17, 'Tritone Substitution' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 17);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10420, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10421, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10422, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10423, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10423, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10424, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10425, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10426, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10426, 14, 'ii-V-I Major with b9 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 14);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10427, 17, 'Tritone Substitution' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 17);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10428, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10429, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10430, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10431, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10431, 13, 'Turnaround (G7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 13);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10432, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10501, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10501, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10502, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10502, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10503, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10503, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10504, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10505, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10505, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10506, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10507, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10507, 30, 'Mixolydian Bebop Dominant' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 30);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10508, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10509, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10509, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10510, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10510, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10511, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10511, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10512, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10513, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10514, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10515, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10516, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10517, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10518, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10518, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10519, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10520, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10521, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10522, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10523, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10524, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10525, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10526, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10527, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10527, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10528, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10529, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10530, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10531, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10532, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10601, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10601, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10602, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10602, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10603, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10603, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10604, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10604, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10605, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10605, 30, 'Mixolydian Bebop Dominant' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 30);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10606, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10607, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10608, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10609, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10609, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10610, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10611, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10611, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10612, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10612, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10613, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10614, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10615, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10615, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10616, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10616, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10617, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10618, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10619, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10619, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10620, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10621, 13, 'Turnaround (G7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 13);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10622, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10623, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10624, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10625, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10626, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10627, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10628, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10629, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10630, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10631, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10631, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10632, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10701, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10701, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10702, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10702, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10703, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10704, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10705, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10706, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10707, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10708, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10709, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10709, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10710, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10711, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10712, 29, 'Whole Tone Dominant 7#5' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 29);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10801, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10801, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10802, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10802, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10803, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10803, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10804, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10804, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10805, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10805, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10806, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10806, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10807, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10807, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10808, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10808, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10809, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10809, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10810, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10810, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10811, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10811, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10812, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10812, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10813, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10813, 29, 'Whole Tone Dominant 7#5' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 29);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10814, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10815, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10815, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10816, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10816, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10817, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10817, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10818, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10818, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10819, 29, 'Whole Tone Dominant 7#5' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 29);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10819, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10820, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10821, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10822, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10823, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10823, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10824, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10824, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10825, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10826, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10827, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10828, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10829, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10830, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10831, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10832, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10901, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10901, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10902, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10902, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10903, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10903, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10904, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10904, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10905, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10905, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10906, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10906, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10907, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10907, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10908, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10908, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10909, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10909, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10910, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10910, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10911, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10911, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10912, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10912, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10913, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10914, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10914, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10915, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10915, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10916, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10916, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10917, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10917, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10918, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10918, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10919, 14, 'ii-V-I Major with b9 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 14);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10919, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10920, 30, 'Mixolydian Bebop Dominant' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 30);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10920, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10921, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10922, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10923, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10924, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10924, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10925, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10926, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10926, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10927, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10927, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10928, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10928, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10929, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10930, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10930, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10931, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10931, 13, 'Turnaround (G7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 13);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 10932, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11001, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11001, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11002, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11002, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11003, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11003, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11004, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11004, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11005, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11005, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11006, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11007, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11008, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11009, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11009, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11010, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11010, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11011, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11012, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11013, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11014, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11015, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11016, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11017, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11018, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11019, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11020, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11021, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11022, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11023, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11024, 13, 'Turnaround (G7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 13);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11025, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11026, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11026, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11027, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11028, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11029, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11030, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11031, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11032, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11101, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11101, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11102, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11102, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11103, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11103, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11104, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11104, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11105, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11105, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11106, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11106, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11107, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11107, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11108, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11108, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11109, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11109, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11110, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11110, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11111, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11112, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11113, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11114, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11114, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11115, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11115, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11116, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11117, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11117, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11118, 9, 'ii-V-I Major in E' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 9);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11118, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11119, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11120, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11121, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11122, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11123, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11124, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11124, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11125, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11126, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11126, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11127, 29, 'Whole Tone Dominant 7#5' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 29);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11128, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11129, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11130, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11131, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11131, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11132, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11201, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11201, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11202, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11202, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11203, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11203, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11204, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11204, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11205, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11206, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11207, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11208, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11209, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11210, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11211, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11212, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11212, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11213, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11213, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11214, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11214, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11215, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11216, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11216, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11217, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11217, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11218, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11219, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11220, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11221, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11222, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11223, 30, 'Mixolydian Bebop Dominant' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 30);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11224, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11225, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11226, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11227, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11228, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11229, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11229, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11230, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11230, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11231, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11231, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11232, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11301, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11302, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11303, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11304, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11305, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11306, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11307, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11307, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11308, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11308, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11309, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11310, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11311, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11312, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11313, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11314, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11315, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11316, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11317, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11318, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11319, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11320, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11321, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11322, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11323, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11324, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11325, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11326, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11327, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11328, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11329, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11330, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11331, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11332, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11401, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11402, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11403, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11404, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11405, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11406, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11407, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11408, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11409, 13, 'Turnaround (G7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 13);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11410, 14, 'ii-V-I Major with b9 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 14);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11411, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11412, 17, 'Tritone Substitution' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 17);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11413, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11413, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11414, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11414, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11415, 30, 'Mixolydian Bebop Dominant' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 30);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11416, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11417, 9, 'ii-V-I Major in E' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 9);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11417, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11418, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11418, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11419, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11419, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11420, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11421, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11422, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11422, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11423, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11423, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11424, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11424, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11425, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11426, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11427, 29, 'Whole Tone Dominant 7#5' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 29);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11428, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11429, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11430, 13, 'Turnaround (G7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 13);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11431, 14, 'ii-V-I Major with b9 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 14);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11432, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11433, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11434, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11435, 17, 'Tritone Substitution' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 17);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11436, 30, 'Mixolydian Bebop Dominant' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 30);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11437, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11438, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11439, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11440, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);

SET FOREIGN_KEY_CHECKS = 1;

SELECT CONCAT('재즈 스탠다드 ', COUNT(*), '곡 준비 완료') AS message FROM songs WHERE is_seed = 1;
