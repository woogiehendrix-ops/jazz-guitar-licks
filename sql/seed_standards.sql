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
DELETE FROM chords WHERE measure_id IN (SELECT id FROM measures WHERE song_id IN (SELECT id FROM songs WHERE slug IN ('autumn-leaves', 'blue-bossa', 'fly-me-to-the-moon', 'misty', 'stella-by-starlight', 'there-will-never-be-another-you', 'solar', 'satin-doll', 'confirmation', 'oleo', 'polka-dots-and-moonbeams', 'days-of-wine-and-roses', 'i-will-wait-for-you', 'what-are-you-doing-the-rest-of-your-life', 'autumn-in-new-york', 'all-of-me', 'blue-monk', 'billies-bounce', 'nows-the-time', 'take-the-a-train', 'on-green-dolphin-street', 'summertime', 'so-what', 'impressions', 'giant-steps', 'nardis', 'black-orpheus', 'the-girl-from-ipanema', 'wave', 'recorda-me', 'alone-together', 'have-you-met-miss-jones', 'just-friends', 'my-funny-valentine', 'four', 'donna-lee', 'ornithology', 'anthropology', 'how-high-the-moon', 'tune-up', 'doxy', 'joy-spring', 'along-came-betty', 'blues-for-alice', 'au-privave', 'straight-no-chaser', 'mr-pc', 'equinox', 'birks-works', 'body-and-soul', 'round-midnight', 'in-a-sentimental-mood', 'yesterdays', 'softly-as-in-a-morning-sunrise', 'song-for-my-father', 'nicas-dream', 'footprints', 'maiden-voyage', 'cantaloupe-island', 'corcovado', 'desafinado', 'chega-de-saudade', 'one-note-samba', 'triste')));
DELETE FROM measure_licks WHERE measure_id IN (SELECT id FROM measures WHERE song_id IN (SELECT id FROM songs WHERE slug IN ('autumn-leaves', 'blue-bossa', 'fly-me-to-the-moon', 'misty', 'stella-by-starlight', 'there-will-never-be-another-you', 'solar', 'satin-doll', 'confirmation', 'oleo', 'polka-dots-and-moonbeams', 'days-of-wine-and-roses', 'i-will-wait-for-you', 'what-are-you-doing-the-rest-of-your-life', 'autumn-in-new-york', 'all-of-me', 'blue-monk', 'billies-bounce', 'nows-the-time', 'take-the-a-train', 'on-green-dolphin-street', 'summertime', 'so-what', 'impressions', 'giant-steps', 'nardis', 'black-orpheus', 'the-girl-from-ipanema', 'wave', 'recorda-me', 'alone-together', 'have-you-met-miss-jones', 'just-friends', 'my-funny-valentine', 'four', 'donna-lee', 'ornithology', 'anthropology', 'how-high-the-moon', 'tune-up', 'doxy', 'joy-spring', 'along-came-betty', 'blues-for-alice', 'au-privave', 'straight-no-chaser', 'mr-pc', 'equinox', 'birks-works', 'body-and-soul', 'round-midnight', 'in-a-sentimental-mood', 'yesterdays', 'softly-as-in-a-morning-sunrise', 'song-for-my-father', 'nicas-dream', 'footprints', 'maiden-voyage', 'cantaloupe-island', 'corcovado', 'desafinado', 'chega-de-saudade', 'one-note-samba', 'triste')));
DELETE FROM measures WHERE song_id IN (SELECT id FROM songs WHERE slug IN ('autumn-leaves', 'blue-bossa', 'fly-me-to-the-moon', 'misty', 'stella-by-starlight', 'there-will-never-be-another-you', 'solar', 'satin-doll', 'confirmation', 'oleo', 'polka-dots-and-moonbeams', 'days-of-wine-and-roses', 'i-will-wait-for-you', 'what-are-you-doing-the-rest-of-your-life', 'autumn-in-new-york', 'all-of-me', 'blue-monk', 'billies-bounce', 'nows-the-time', 'take-the-a-train', 'on-green-dolphin-street', 'summertime', 'so-what', 'impressions', 'giant-steps', 'nardis', 'black-orpheus', 'the-girl-from-ipanema', 'wave', 'recorda-me', 'alone-together', 'have-you-met-miss-jones', 'just-friends', 'my-funny-valentine', 'four', 'donna-lee', 'ornithology', 'anthropology', 'how-high-the-moon', 'tune-up', 'doxy', 'joy-spring', 'along-came-betty', 'blues-for-alice', 'au-privave', 'straight-no-chaser', 'mr-pc', 'equinox', 'birks-works', 'body-and-soul', 'round-midnight', 'in-a-sentimental-mood', 'yesterdays', 'softly-as-in-a-morning-sunrise', 'song-for-my-father', 'nicas-dream', 'footprints', 'maiden-voyage', 'cantaloupe-island', 'corcovado', 'desafinado', 'chega-de-saudade', 'one-note-samba', 'triste'));
DELETE FROM sections WHERE song_id IN (SELECT id FROM songs WHERE slug IN ('autumn-leaves', 'blue-bossa', 'fly-me-to-the-moon', 'misty', 'stella-by-starlight', 'there-will-never-be-another-you', 'solar', 'satin-doll', 'confirmation', 'oleo', 'polka-dots-and-moonbeams', 'days-of-wine-and-roses', 'i-will-wait-for-you', 'what-are-you-doing-the-rest-of-your-life', 'autumn-in-new-york', 'all-of-me', 'blue-monk', 'billies-bounce', 'nows-the-time', 'take-the-a-train', 'on-green-dolphin-street', 'summertime', 'so-what', 'impressions', 'giant-steps', 'nardis', 'black-orpheus', 'the-girl-from-ipanema', 'wave', 'recorda-me', 'alone-together', 'have-you-met-miss-jones', 'just-friends', 'my-funny-valentine', 'four', 'donna-lee', 'ornithology', 'anthropology', 'how-high-the-moon', 'tune-up', 'doxy', 'joy-spring', 'along-came-betty', 'blues-for-alice', 'au-privave', 'straight-no-chaser', 'mr-pc', 'equinox', 'birks-works', 'body-and-soul', 'round-midnight', 'in-a-sentimental-mood', 'yesterdays', 'softly-as-in-a-morning-sunrise', 'song-for-my-father', 'nicas-dream', 'footprints', 'maiden-voyage', 'cantaloupe-island', 'corcovado', 'desafinado', 'chega-de-saudade', 'one-note-samba', 'triste'));
DELETE FROM songs WHERE slug IN ('autumn-leaves', 'blue-bossa', 'fly-me-to-the-moon', 'misty', 'stella-by-starlight', 'there-will-never-be-another-you', 'solar', 'satin-doll', 'confirmation', 'oleo', 'polka-dots-and-moonbeams', 'days-of-wine-and-roses', 'i-will-wait-for-you', 'what-are-you-doing-the-rest-of-your-life', 'autumn-in-new-york', 'all-of-me', 'blue-monk', 'billies-bounce', 'nows-the-time', 'take-the-a-train', 'on-green-dolphin-street', 'summertime', 'so-what', 'impressions', 'giant-steps', 'nardis', 'black-orpheus', 'the-girl-from-ipanema', 'wave', 'recorda-me', 'alone-together', 'have-you-met-miss-jones', 'just-friends', 'my-funny-valentine', 'four', 'donna-lee', 'ornithology', 'anthropology', 'how-high-the-moon', 'tune-up', 'doxy', 'joy-spring', 'along-came-betty', 'blues-for-alice', 'au-privave', 'straight-no-chaser', 'mr-pc', 'equinox', 'birks-works', 'body-and-soul', 'round-midnight', 'in-a-sentimental-mood', 'yesterdays', 'softly-as-in-a-morning-sunrise', 'song-for-my-father', 'nicas-dream', 'footprints', 'maiden-voyage', 'cantaloupe-island', 'corcovado', 'desafinado', 'chega-de-saudade', 'one-note-samba', 'triste');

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
(11001, 110, 1, 'A1', 'Bb Major', 'Bb6 / G7', 'Bb Major의 I6(토닉) → VI7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '4번줄 루트 (Bb6)'),
(11002, 110, 2, 'A1', 'Bb Major', 'Cm7 / F7', 'Bb Major의 ii7→V7, 기본 ii–V. 다음 Bb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(11003, 110, 3, 'A1', 'Bb Major', 'Bb6 / G7', 'Bb Major의 I6(토닉) → VI7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '4번줄 루트 (Bb6)'),
(11004, 110, 4, 'A1', 'Bb Major', 'Cm7 / F7', 'Bb Major의 ii7→V7, 기본 ii–V. Bb 코드를 향하는 흐름으로, F7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(11005, 110, 5, 'A1', 'Bb Major', 'Fm7', 'Bb Major의 v7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(11006, 110, 6, 'A1', 'Bb Major', 'Bb7', 'Bb Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(11007, 110, 7, 'A1', 'Bb Major', 'Ebmaj7', 'Bb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(11008, 110, 8, 'A1', 'Bb Major', 'Ebm6', 'Bb Major의 iv6(마이너 6th).', '4번줄 루트 (Ebm6)'),
(11009, 110, 9, 'A2', 'Bb Major', 'Bb6 / G7', 'Bb Major의 I6(토닉) → VI7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '4번줄 루트 (Bb6)'),
(11010, 110, 10, 'A2', 'Bb Major', 'Cm7 / F7', 'Bb Major의 ii7→V7, 기본 ii–V. 다음 Bb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(11011, 110, 11, 'A2', 'Bb Major', 'Bb6 / G7', 'Bb Major의 I6(토닉) → VI7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '4번줄 루트 (Bb6)'),
(11012, 110, 12, 'A2', 'Bb Major', 'Cm7 / F7', 'Bb Major의 ii7→V7, 기본 ii–V. Bb 코드를 향하는 흐름으로, F7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(11013, 110, 13, 'A2', 'Bb Major', 'Fm7', 'Bb Major의 v7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(11014, 110, 14, 'A2', 'Bb Major', 'Bb7', 'Bb Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(11015, 110, 15, 'A2', 'Bb Major', 'Ebmaj7', 'Bb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(11016, 110, 16, 'A2', 'Bb Major', 'Bb6', 'Bb Major의 I6(식스th (6)).', '4번줄 루트 (Bb6)'),
(11017, 110, 17, 'B', 'Bb Major', 'D7', 'Bb Major의 III7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (D7)'),
(11018, 110, 18, 'B', 'Bb Major', 'D7', 'Bb Major의 III7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (D7)'),
(11019, 110, 19, 'B', 'Bb Major', 'G7', 'Bb Major의 VI7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (G7)'),
(11020, 110, 20, 'B', 'Bb Major', 'G7', 'Bb Major의 VI7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (G7)'),
(11021, 110, 21, 'B', 'Bb Major', 'C7', 'Bb Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (C7)'),
(11022, 110, 22, 'B', 'Bb Major', 'C7', 'Bb Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (C7)'),
(11023, 110, 23, 'B', 'Bb Major', 'F7', 'Bb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (F7)'),
(11024, 110, 24, 'B', 'Bb Major', 'F7', 'Bb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (F7)'),
(11025, 110, 25, 'A3', 'Bb Major', 'Bb6 / G7', 'Bb Major의 I6(토닉) → VI7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '4번줄 루트 (Bb6)'),
(11026, 110, 26, 'A3', 'Bb Major', 'Cm7 / F7', 'Bb Major의 ii7→V7, 기본 ii–V. 다음 Bb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(11027, 110, 27, 'A3', 'Bb Major', 'Bb6 / G7', 'Bb Major의 I6(토닉) → VI7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '4번줄 루트 (Bb6)'),
(11028, 110, 28, 'A3', 'Bb Major', 'Cm7 / F7', 'Bb Major의 ii7→V7, 기본 ii–V. Bb 코드를 향하는 흐름으로, F7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(11029, 110, 29, 'A3', 'Bb Major', 'Fm7', 'Bb Major의 v7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(11030, 110, 30, 'A3', 'Bb Major', 'Bb7', 'Bb Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(11031, 110, 31, 'A3', 'Bb Major', 'Ebmaj7', 'Bb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(11032, 110, 32, 'A3', 'Bb Major', 'Bb6', 'Bb Major의 I6(식스th (6)).', '4번줄 루트 (Bb6)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(11001, 0.00, 2.00, 'Bb6', 'Bb', '6', 'I6', '토닉', 'Ionian', 'Major Pentatonic / 6th', 'D / G', 'Bb, C, D, Eb, F, G, A'),
(11001, 2.00, 2.00, 'G7', 'G', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(11002, 0.00, 2.00, 'Cm7', 'C', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(11002, 2.00, 2.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(11003, 0.00, 2.00, 'Bb6', 'Bb', '6', 'I6', '토닉', 'Ionian', 'Major Pentatonic / 6th', 'D / G', 'Bb, C, D, Eb, F, G, A'),
(11003, 2.00, 2.00, 'G7', 'G', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(11004, 0.00, 2.00, 'Cm7', 'C', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(11004, 2.00, 2.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(11005, 0.00, 4.00, 'Fm7', 'F', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(11006, 0.00, 4.00, 'Bb7', 'Bb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(11007, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(11008, 0.00, 4.00, 'Ebm6', 'Eb', 'm6', 'iv6', '서브도미넌트', 'Dorian', 'Dorian / Melodic Minor', 'Gb / C', 'Eb, F, Gb, Ab, Bb, C, Db'),
(11009, 0.00, 2.00, 'Bb6', 'Bb', '6', 'I6', '토닉', 'Ionian', 'Major Pentatonic / 6th', 'D / G', 'Bb, C, D, Eb, F, G, A'),
(11009, 2.00, 2.00, 'G7', 'G', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(11010, 0.00, 2.00, 'Cm7', 'C', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(11010, 2.00, 2.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(11011, 0.00, 2.00, 'Bb6', 'Bb', '6', 'I6', '토닉', 'Ionian', 'Major Pentatonic / 6th', 'D / G', 'Bb, C, D, Eb, F, G, A'),
(11011, 2.00, 2.00, 'G7', 'G', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(11012, 0.00, 2.00, 'Cm7', 'C', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(11012, 2.00, 2.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(11013, 0.00, 4.00, 'Fm7', 'F', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(11014, 0.00, 4.00, 'Bb7', 'Bb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(11015, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(11016, 0.00, 4.00, 'Bb6', 'Bb', '6', 'I6', '토닉', 'Ionian', 'Major Pentatonic / 6th', 'D / G', 'Bb, C, D, Eb, F, G, A'),
(11017, 0.00, 4.00, 'D7', 'D', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(11018, 0.00, 4.00, 'D7', 'D', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(11019, 0.00, 4.00, 'G7', 'G', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(11020, 0.00, 4.00, 'G7', 'G', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(11021, 0.00, 4.00, 'C7', 'C', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(11022, 0.00, 4.00, 'C7', 'C', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(11023, 0.00, 4.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(11024, 0.00, 4.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(11025, 0.00, 2.00, 'Bb6', 'Bb', '6', 'I6', '토닉', 'Ionian', 'Major Pentatonic / 6th', 'D / G', 'Bb, C, D, Eb, F, G, A'),
(11025, 2.00, 2.00, 'G7', 'G', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(11026, 0.00, 2.00, 'Cm7', 'C', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(11026, 2.00, 2.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(11027, 0.00, 2.00, 'Bb6', 'Bb', '6', 'I6', '토닉', 'Ionian', 'Major Pentatonic / 6th', 'D / G', 'Bb, C, D, Eb, F, G, A'),
(11027, 2.00, 2.00, 'G7', 'G', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(11028, 0.00, 2.00, 'Cm7', 'C', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(11028, 2.00, 2.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(11029, 0.00, 4.00, 'Fm7', 'F', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(11030, 0.00, 4.00, 'Bb7', 'Bb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(11031, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(11032, 0.00, 4.00, 'Bb6', 'Bb', '6', 'I6', '토닉', 'Ionian', 'Major Pentatonic / 6th', 'D / G', 'Bb, C, D, Eb, F, G, A');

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
(11132, 111, 32, 'A3', 'F Major', 'F6 / Gm7 / C7', 'F Major의 I6(식스th (6)).', '4번줄 루트 (F6)');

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
(11117, 2.00, 2.00, 'A#dim7', 'A#', 'dim7', 'bii°7', '컬러 코드', 'Whole-Half Diminished', 'Half-Whole Diminished', 'C# / G', 'A#, B#, C#, D#, E, F#, F##, G##'),
(11118, 0.00, 2.00, 'Bm7', 'B', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(11118, 2.00, 2.00, 'E7', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(11119, 0.00, 2.00, 'Amaj7', 'A', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'C# / G#', 'A, B, C#, D, E, F#, G#'),
(11119, 2.00, 2.00, 'F#m7', 'F#', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'A / E', 'F#, G#, A, B, C#, D#, E'),
(11120, 0.00, 4.00, 'Bm7', 'B', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(11121, 0.00, 2.00, 'Amaj7', 'A', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'C# / G#', 'A, B, C#, D, E, F#, G#'),
(11121, 2.00, 2.00, 'A#dim7', 'A#', 'dim7', 'bii°7', '컬러 코드', 'Whole-Half Diminished', 'Half-Whole Diminished', 'C# / G', 'A#, B#, C#, D#, E, F#, F##, G##'),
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
(11132, 0.00, 1.33, 'F6', 'F', '6', 'I6', '토닉', 'Ionian', 'Major Pentatonic / 6th', 'A / D', 'F, G, A, Bb, C, D, E'),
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
(11305, 113, 5, 'A1', 'D Minor', 'C7sus', 'D Minor의 bVII7sus(서스 도미넌트).', '4번줄 루트 (C7sus)'),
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
(11321, 113, 21, 'A2', 'D Minor', 'C7sus', 'D Minor의 bVII7sus(서스 도미넌트).', '4번줄 루트 (C7sus)'),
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
(11305, 0.00, 4.00, 'C7sus', 'C', '7sus', 'bVII7sus', '컬러 코드', 'Mixolydian', 'Mixolydian (sus)', 'F / Bb', 'C, D, E, F, G, A, Bb'),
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
(11321, 0.00, 4.00, 'C7sus', 'C', '7sus', 'bVII7sus', '컬러 코드', 'Mixolydian', 'Mixolydian (sus)', 'F / Bb', 'C, D, E, F, G, A, Bb'),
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
(11401, 114, 1, 'A1', 'A Minor', 'Am / Am/G#', 'A Minor의 i(토닉) → i(토닉). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '4번줄 루트 (Am)'),
(11402, 114, 2, 'A1', 'A Minor', 'Am7/G / F#m7b5', 'A Minor의 i7(토닉) → vi7b5(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Am7/G)'),
(11403, 114, 3, 'A1', 'A Minor', 'Fmaj7', 'A Minor의 bVImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11404, 114, 4, 'A1', 'A Minor', 'Fmaj7', 'A Minor의 bVImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11405, 114, 5, 'A1', 'A Minor', 'Dm7', 'A Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(11406, 114, 6, 'A1', 'A Minor', 'Dm7/C', 'A Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7/C)'),
(11407, 114, 7, 'A1', 'A Minor', 'Bm7', 'A Minor의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Bm7)'),
(11408, 114, 8, 'A1', 'A Minor', 'E7b13', 'A Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (E7b13)'),
(11409, 114, 9, 'A2', 'A Minor', 'Am / Am/G#', 'A Minor의 i(토닉) → i(토닉). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '4번줄 루트 (Am)'),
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
(11425, 114, 25, 'A3', 'A Minor', 'Am / Am/G#', 'A Minor의 i(토닉) → i(토닉). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '4번줄 루트 (Am)'),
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
(11439, 114, 39, 'A3', 'A Minor', 'Am', 'A Minor의 i(마이너 트라이어드).', '4번줄 루트 (Am)'),
(11440, 114, 40, 'A3', 'A Minor', 'Bm7b5 / E7b9', 'A Minor의 ii7b5→V7. A를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Bm7b5)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(11401, 0.00, 2.00, 'Am', 'A', 'm', 'i', '토닉', 'Aeolian', 'Aeolian / Minor Pentatonic', 'C / E', 'A, B, C, D, E, F, G'),
(11401, 2.00, 2.00, 'Am/G#', 'A', 'm', 'i', '토닉', 'Aeolian', 'Aeolian / Minor Pentatonic', 'C / E', 'A, B, C, D, E, F, G'),
(11402, 0.00, 2.00, 'Am7/G', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(11402, 2.00, 2.00, 'F#m7b5', 'F#', 'm7b5', 'vi7b5', '토닉 대리', 'Locrian', 'Locrian #2', 'A / E', 'F#, G, A, B, C, D, E'),
(11403, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'bVImaj7', '컬러 코드', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11404, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'bVImaj7', '컬러 코드', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11405, 0.00, 4.00, 'Dm7', 'D', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11406, 0.00, 4.00, 'Dm7/C', 'D', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11407, 0.00, 4.00, 'Bm7', 'B', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(11408, 0.00, 4.00, 'E7b13', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(11409, 0.00, 2.00, 'Am', 'A', 'm', 'i', '토닉', 'Aeolian', 'Aeolian / Minor Pentatonic', 'C / E', 'A, B, C, D, E, F, G'),
(11409, 2.00, 2.00, 'Am/G#', 'A', 'm', 'i', '토닉', 'Aeolian', 'Aeolian / Minor Pentatonic', 'C / E', 'A, B, C, D, E, F, G'),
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
(11425, 0.00, 2.00, 'Am', 'A', 'm', 'i', '토닉', 'Aeolian', 'Aeolian / Minor Pentatonic', 'C / E', 'A, B, C, D, E, F, G'),
(11425, 2.00, 2.00, 'Am/G#', 'A', 'm', 'i', '토닉', 'Aeolian', 'Aeolian / Minor Pentatonic', 'C / E', 'A, B, C, D, E, F, G'),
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
(11439, 0.00, 4.00, 'Am', 'A', 'm', 'i', '토닉', 'Aeolian', 'Aeolian / Minor Pentatonic', 'C / E', 'A, B, C, D, E, F, G'),
(11440, 0.00, 2.00, 'Bm7b5', 'B', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'D / A', 'B, C, D, E, F, G, A'),
(11440, 2.00, 2.00, 'E7b9', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D');

-- ---------------------------------------------------------------------
-- Autumn in New York (autumn-in-new-york)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(115, 'autumn-in-new-york', 'Autumn in New York', 'Vernon Duke', 'Vernon Duke', 'F Major', 72, '4/4', '32마디 AABA', '중급', 'jazz standard, ballad, ii-V, F major', '1934년 뮤지컬 《Thumbs Up》의 발라드. F의 Imaj7에서 Am7b5–D7b9의 단조 ii–V를 지나 Gm7–C7로 돌아오는 8마디 A가 두 번, 브리지에서 Bbmaj7으로 밝아졌다가 다시 F로 내려앉는 32마디 AABA.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(115, 'A1', 'A1', 1, 8, 'F Major', 'Fmaj7–Gm7–C7로 시작해 Am7b5–D7b9–Gm7–C7로 F에 착지하는 8마디.', 1),
(115, 'A2', 'A2', 9, 16, 'F Major', 'A1 반복. 마지막 마디에서 브리지의 Bbmaj7을 준비한다.', 2),
(115, 'B', 'B', 17, 24, 'F Major', 'Bbmaj7에서 Am7–D7, Gm7–C7로 내려오며 F로 돌아오는 브리지.', 3),
(115, 'A3', 'A3', 25, 32, 'F Major', 'A1을 다시 연주하고 Fmaj7로 마무리.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(11501, 115, 1, 'A1', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11502, 115, 2, 'A1', 'F Major', 'Gm7 / C7', 'F Major의 ii7→V7, 기본 ii–V. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(11503, 115, 3, 'A1', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11504, 115, 4, 'A1', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11505, 115, 5, 'A1', 'F Major', 'Am7b5 / D7b9', 'F Major의 iii7b5→VI7. G를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Am7b5)'),
(11506, 115, 6, 'A1', 'F Major', 'Gm7', 'F Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Gm7)'),
(11507, 115, 7, 'A1', 'F Major', 'C7', 'F Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (C7)'),
(11508, 115, 8, 'A1', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11509, 115, 9, 'A2', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11510, 115, 10, 'A2', 'F Major', 'Gm7 / C7', 'F Major의 ii7→V7, 기본 ii–V. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(11511, 115, 11, 'A2', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11512, 115, 12, 'A2', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11513, 115, 13, 'A2', 'F Major', 'Am7b5 / D7b9', 'F Major의 iii7b5→VI7. G를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Am7b5)'),
(11514, 115, 14, 'A2', 'F Major', 'Gm7', 'F Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Gm7)'),
(11515, 115, 15, 'A2', 'F Major', 'C7', 'F Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (C7)'),
(11516, 115, 16, 'A2', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11517, 115, 17, 'B', 'F Major', 'Bbmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Bbmaj7)'),
(11518, 115, 18, 'B', 'F Major', 'Bbmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Bbmaj7)'),
(11519, 115, 19, 'B', 'F Major', 'Am7 / D7', 'F Major의 iii7→VI7, 기본 ii–V. 다음 G 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)'),
(11520, 115, 20, 'B', 'F Major', 'Gm7', 'F Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Gm7)'),
(11521, 115, 21, 'B', 'F Major', 'Gm7', 'F Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Gm7)'),
(11522, 115, 22, 'B', 'F Major', 'C7', 'F Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (C7)'),
(11523, 115, 23, 'B', 'F Major', 'Am7 / D7', 'F Major의 iii7→VI7, 기본 ii–V. 다음 G 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)'),
(11524, 115, 24, 'B', 'F Major', 'Gm7 / C7', 'F Major의 ii7→V7, 기본 ii–V. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(11525, 115, 25, 'A3', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11526, 115, 26, 'A3', 'F Major', 'Gm7 / C7', 'F Major의 ii7→V7, 기본 ii–V. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(11527, 115, 27, 'A3', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11528, 115, 28, 'A3', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11529, 115, 29, 'A3', 'F Major', 'Am7b5 / D7b9', 'F Major의 iii7b5→VI7. G를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Am7b5)'),
(11530, 115, 30, 'A3', 'F Major', 'Gm7', 'F Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Gm7)'),
(11531, 115, 31, 'A3', 'F Major', 'C7', 'F Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (C7)'),
(11532, 115, 32, 'A3', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(11501, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11502, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11502, 2.00, 2.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(11503, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11504, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11505, 0.00, 2.00, 'Am7b5', 'A', 'm7b5', 'iii7b5', '토닉 대리', 'Locrian', 'Locrian #2', 'C / G', 'A, Bb, C, D, Eb, F, G'),
(11505, 2.00, 2.00, 'D7b9', 'D', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(11506, 0.00, 4.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11507, 0.00, 4.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(11508, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11509, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11510, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11510, 2.00, 2.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(11511, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11512, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11513, 0.00, 2.00, 'Am7b5', 'A', 'm7b5', 'iii7b5', '토닉 대리', 'Locrian', 'Locrian #2', 'C / G', 'A, Bb, C, D, Eb, F, G'),
(11513, 2.00, 2.00, 'D7b9', 'D', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(11514, 0.00, 4.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11515, 0.00, 4.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(11516, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11517, 0.00, 4.00, 'Bbmaj7', 'Bb', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(11518, 0.00, 4.00, 'Bbmaj7', 'Bb', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(11519, 0.00, 2.00, 'Am7', 'A', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(11519, 2.00, 2.00, 'D7', 'D', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(11520, 0.00, 4.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11521, 0.00, 4.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11522, 0.00, 4.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(11523, 0.00, 2.00, 'Am7', 'A', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(11523, 2.00, 2.00, 'D7', 'D', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(11524, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11524, 2.00, 2.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(11525, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11526, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11526, 2.00, 2.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(11527, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11528, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11529, 0.00, 2.00, 'Am7b5', 'A', 'm7b5', 'iii7b5', '토닉 대리', 'Locrian', 'Locrian #2', 'C / G', 'A, Bb, C, D, Eb, F, G'),
(11529, 2.00, 2.00, 'D7b9', 'D', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(11530, 0.00, 4.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(11531, 0.00, 4.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(11532, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E');

-- ---------------------------------------------------------------------
-- All of Me (all-of-me)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(116, 'all-of-me', 'All of Me', 'Gerald Marks', 'Seymour Simons', 'C Major', 120, '4/4', '32마디 AABA', '초급', 'jazz standard, swing, I-VI-ii-V, C major', '1931년 Gerald Marks와 Seymour Simons의 곡. C–E7–A7–Dm7의 I–VI–II–V와 E7–Am7–D7–Dm7–G7의 연쇄가 전부라, 재즈 화성의 기본 연결을 몸에 익히는 첫 스윙 곡입니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(116, 'A1', 'A1', 1, 8, 'C Major', 'Cmaj7–E7–A7–Dm7로 도는 I–VI–II–V 8마디.', 1),
(116, 'A2', 'A2', 9, 16, 'C Major', 'E7–Am7–D7–Dm7–G7로 이어져 Cmaj7에 해결.', 2),
(116, 'B', 'B', 17, 24, 'C Major', 'Fmaj7–Fm7–Cmaj7–A7. IV–IVm–I의 반음 하행이 포인트.', 3),
(116, 'A3', 'A3', 25, 32, 'C Major', 'A1을 다시 연주하고 Dm7–G7–Cmaj7로 끝난다.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(11601, 116, 1, 'A1', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(11602, 116, 2, 'A1', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(11603, 116, 3, 'A1', 'C Major', 'E7', 'C Major의 III7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (E7)'),
(11604, 116, 4, 'A1', 'C Major', 'E7', 'C Major의 III7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (E7)'),
(11605, 116, 5, 'A1', 'C Major', 'A7', 'C Major의 VI7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (A7)'),
(11606, 116, 6, 'A1', 'C Major', 'A7', 'C Major의 VI7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (A7)'),
(11607, 116, 7, 'A1', 'C Major', 'Dm7', 'C Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Dm7)'),
(11608, 116, 8, 'A1', 'C Major', 'Dm7', 'C Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Dm7)'),
(11609, 116, 9, 'A2', 'C Major', 'E7', 'C Major의 III7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (E7)'),
(11610, 116, 10, 'A2', 'C Major', 'E7', 'C Major의 III7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (E7)'),
(11611, 116, 11, 'A2', 'C Major', 'Am7', 'C Major의 vi7. 토닉 대리 컬러로, 같은 조의 3도·5도를 공통음으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(11612, 116, 12, 'A2', 'C Major', 'Am7', 'C Major의 vi7. 토닉 대리 컬러로, 같은 조의 3도·5도를 공통음으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(11613, 116, 13, 'A2', 'C Major', 'D7', 'C Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (D7)'),
(11614, 116, 14, 'A2', 'C Major', 'D7', 'C Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (D7)'),
(11615, 116, 15, 'A2', 'C Major', 'Dm7 / G7', 'C Major의 ii7→V7, 기본 ii–V. 다음 C 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Dm7)'),
(11616, 116, 16, 'A2', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(11617, 116, 17, 'B', 'C Major', 'Fmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(11618, 116, 18, 'B', 'C Major', 'Fm7', 'C Major의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(11619, 116, 19, 'B', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(11620, 116, 20, 'B', 'C Major', 'A7', 'C Major의 VI7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (A7)'),
(11621, 116, 21, 'B', 'C Major', 'Dm7', 'C Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Dm7)'),
(11622, 116, 22, 'B', 'C Major', 'G7', 'C Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (G7)'),
(11623, 116, 23, 'B', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(11624, 116, 24, 'B', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(11625, 116, 25, 'A3', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(11626, 116, 26, 'A3', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(11627, 116, 27, 'A3', 'C Major', 'E7', 'C Major의 III7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (E7)'),
(11628, 116, 28, 'A3', 'C Major', 'E7', 'C Major의 III7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (E7)'),
(11629, 116, 29, 'A3', 'C Major', 'A7', 'C Major의 VI7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (A7)'),
(11630, 116, 30, 'A3', 'C Major', 'A7', 'C Major의 VI7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (A7)'),
(11631, 116, 31, 'A3', 'C Major', 'Dm7 / G7', 'C Major의 ii7→V7, 기본 ii–V. 다음 C 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Dm7)'),
(11632, 116, 32, 'A3', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(11601, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(11602, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(11603, 0.00, 4.00, 'E7', 'E', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(11604, 0.00, 4.00, 'E7', 'E', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(11605, 0.00, 4.00, 'A7', 'A', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(11606, 0.00, 4.00, 'A7', 'A', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(11607, 0.00, 4.00, 'Dm7', 'D', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11608, 0.00, 4.00, 'Dm7', 'D', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11609, 0.00, 4.00, 'E7', 'E', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(11610, 0.00, 4.00, 'E7', 'E', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(11611, 0.00, 4.00, 'Am7', 'A', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(11612, 0.00, 4.00, 'Am7', 'A', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(11613, 0.00, 4.00, 'D7', 'D', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(11614, 0.00, 4.00, 'D7', 'D', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(11615, 0.00, 2.00, 'Dm7', 'D', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11615, 2.00, 2.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(11616, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(11617, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(11618, 0.00, 4.00, 'Fm7', 'F', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(11619, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(11620, 0.00, 4.00, 'A7', 'A', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(11621, 0.00, 4.00, 'Dm7', 'D', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11622, 0.00, 4.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(11623, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(11624, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(11625, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(11626, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(11627, 0.00, 4.00, 'E7', 'E', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(11628, 0.00, 4.00, 'E7', 'E', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(11629, 0.00, 4.00, 'A7', 'A', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(11630, 0.00, 4.00, 'A7', 'A', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(11631, 0.00, 2.00, 'Dm7', 'D', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(11631, 2.00, 2.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(11632, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B');

-- ---------------------------------------------------------------------
-- Blue Monk (blue-monk)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(117, 'blue-monk', 'Blue Monk', 'Thelonious Monk', '', 'Bb Major', 120, '4/4', '12마디 블루스', '초급', 'jazz standard, blues, 12-bar, Bb blues', '1954년 《Thelonious Monk Trio》 수록. Bb 블루스 12마디로, 단순한 I–IV–V 위에 반음으로 미끄러지는 몽크 특유의 라인을 얹은 곡입니다. 9마디 F7 뒤에 Eb7을 두는 것이 이 곡의 맛입니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(117, 'A', 'A', 1, 12, 'Bb Major', 'Bb7–Eb7–Bb7–F7의 12마디 블루스. 9~10마디가 F7–Eb7인 점이 일반 블루스와 다르다.', 1);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(11701, 117, 1, 'A', 'Bb Major', 'Bb7', 'Bb Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(11702, 117, 2, 'A', 'Bb Major', 'Eb7', 'Bb Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Eb7)'),
(11703, 117, 3, 'A', 'Bb Major', 'Bb7', 'Bb Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(11704, 117, 4, 'A', 'Bb Major', 'Bb7', 'Bb Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(11705, 117, 5, 'A', 'Bb Major', 'Eb7', 'Bb Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Eb7)'),
(11706, 117, 6, 'A', 'Bb Major', 'Eb7', 'Bb Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Eb7)'),
(11707, 117, 7, 'A', 'Bb Major', 'Bb7', 'Bb Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(11708, 117, 8, 'A', 'Bb Major', 'Bb7', 'Bb Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(11709, 117, 9, 'A', 'Bb Major', 'F7', 'Bb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (F7)'),
(11710, 117, 10, 'A', 'Bb Major', 'Eb7', 'Bb Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Eb7)'),
(11711, 117, 11, 'A', 'Bb Major', 'Bb7', 'Bb Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(11712, 117, 12, 'A', 'Bb Major', 'F7', 'Bb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (F7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(11701, 0.00, 4.00, 'Bb7', 'Bb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(11702, 0.00, 4.00, 'Eb7', 'Eb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(11703, 0.00, 4.00, 'Bb7', 'Bb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(11704, 0.00, 4.00, 'Bb7', 'Bb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(11705, 0.00, 4.00, 'Eb7', 'Eb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(11706, 0.00, 4.00, 'Eb7', 'Eb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(11707, 0.00, 4.00, 'Bb7', 'Bb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(11708, 0.00, 4.00, 'Bb7', 'Bb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(11709, 0.00, 4.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(11710, 0.00, 4.00, 'Eb7', 'Eb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(11711, 0.00, 4.00, 'Bb7', 'Bb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(11712, 0.00, 4.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb');

-- ---------------------------------------------------------------------
-- Billie's Bounce (billies-bounce)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(118, 'billies-bounce', 'Billie''s Bounce', 'Charlie Parker', '', 'F Major', 160, '4/4', '12마디 블루스', '중급', 'jazz standard, bebop, blues, 12-bar, F blues', '1945년 Charlie Parker의 첫 세션에서 녹음된 F 블루스. 12마디 기본 블루스 위에 비밥 라인을 얹는 연습의 표준이며, 마지막 두 마디를 C7으로 둬 다음 코러스를 준비합니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(118, 'A', 'A', 1, 12, 'F Major', 'F7–Bb7–F7–C7의 12마디 F 블루스.', 1);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(11801, 118, 1, 'A', 'F Major', 'F7', 'F Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (F7)'),
(11802, 118, 2, 'A', 'F Major', 'Bb7', 'F Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(11803, 118, 3, 'A', 'F Major', 'F7', 'F Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (F7)'),
(11804, 118, 4, 'A', 'F Major', 'F7', 'F Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (F7)'),
(11805, 118, 5, 'A', 'F Major', 'Bb7', 'F Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(11806, 118, 6, 'A', 'F Major', 'Bb7', 'F Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(11807, 118, 7, 'A', 'F Major', 'F7', 'F Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (F7)'),
(11808, 118, 8, 'A', 'F Major', 'F7', 'F Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (F7)'),
(11809, 118, 9, 'A', 'F Major', 'C7', 'F Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (C7)'),
(11810, 118, 10, 'A', 'F Major', 'Bb7', 'F Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(11811, 118, 11, 'A', 'F Major', 'F7', 'F Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (F7)'),
(11812, 118, 12, 'A', 'F Major', 'C7', 'F Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (C7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(11801, 0.00, 4.00, 'F7', 'F', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(11802, 0.00, 4.00, 'Bb7', 'Bb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(11803, 0.00, 4.00, 'F7', 'F', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(11804, 0.00, 4.00, 'F7', 'F', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(11805, 0.00, 4.00, 'Bb7', 'Bb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(11806, 0.00, 4.00, 'Bb7', 'Bb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(11807, 0.00, 4.00, 'F7', 'F', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(11808, 0.00, 4.00, 'F7', 'F', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(11809, 0.00, 4.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(11810, 0.00, 4.00, 'Bb7', 'Bb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(11811, 0.00, 4.00, 'F7', 'F', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(11812, 0.00, 4.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb');

-- ---------------------------------------------------------------------
-- Now's the Time (nows-the-time)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(119, 'nows-the-time', 'Now''s the Time', 'Charlie Parker', '', 'F Major', 140, '4/4', '12마디 블루스', '초중급', 'jazz standard, bebop, blues, 12-bar, F blues', '1945년 Charlie Parker의 F 블루스. 《Billie''s Bounce》와 같은 12마디 진행을 쓰지만 템포가 조금 느려, 블루스 스케일과 비밥 어프로치를 처음 연결하기 좋습니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(119, 'A', 'A', 1, 12, 'F Major', 'F7–Bb7–F7–C7의 12마디 F 블루스.', 1);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(11901, 119, 1, 'A', 'F Major', 'F7', 'F Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (F7)'),
(11902, 119, 2, 'A', 'F Major', 'Bb7', 'F Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(11903, 119, 3, 'A', 'F Major', 'F7', 'F Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (F7)'),
(11904, 119, 4, 'A', 'F Major', 'F7', 'F Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (F7)'),
(11905, 119, 5, 'A', 'F Major', 'Bb7', 'F Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(11906, 119, 6, 'A', 'F Major', 'Bb7', 'F Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(11907, 119, 7, 'A', 'F Major', 'F7', 'F Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (F7)'),
(11908, 119, 8, 'A', 'F Major', 'F7', 'F Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (F7)'),
(11909, 119, 9, 'A', 'F Major', 'C7', 'F Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (C7)'),
(11910, 119, 10, 'A', 'F Major', 'Bb7', 'F Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(11911, 119, 11, 'A', 'F Major', 'F7', 'F Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (F7)'),
(11912, 119, 12, 'A', 'F Major', 'C7', 'F Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (C7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(11901, 0.00, 4.00, 'F7', 'F', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(11902, 0.00, 4.00, 'Bb7', 'Bb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(11903, 0.00, 4.00, 'F7', 'F', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(11904, 0.00, 4.00, 'F7', 'F', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(11905, 0.00, 4.00, 'Bb7', 'Bb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(11906, 0.00, 4.00, 'Bb7', 'Bb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(11907, 0.00, 4.00, 'F7', 'F', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(11908, 0.00, 4.00, 'F7', 'F', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(11909, 0.00, 4.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(11910, 0.00, 4.00, 'Bb7', 'Bb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(11911, 0.00, 4.00, 'F7', 'F', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(11912, 0.00, 4.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb');

-- ---------------------------------------------------------------------
-- Take the "A" Train (take-the-a-train)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(120, 'take-the-a-train', 'Take the "A" Train', 'Billy Strayhorn', 'Billy Strayhorn', 'C Major', 160, '4/4', '32마디 AABA', '초중급', 'jazz standard, swing, Duke Ellington, C major', '1939년 Billy Strayhorn이 Duke Ellington 악단을 위해 쓴 곡. C6–D7–Dm7–G7의 단순한 A와, Fmaj7이 네 마디 이어지다 D7–Dm7–G7로 돌아오는 브리지로 된 32마디 AABA입니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(120, 'A1', 'A1', 1, 8, 'C Major', 'C6–D7–Dm7–G7의 8마디. D7이 두 마디 이어지는 것이 포인트.', 1),
(120, 'A2', 'A2', 9, 16, 'C Major', 'A1 반복.', 2),
(120, 'B', 'B', 17, 24, 'C Major', 'Fmaj7 네 마디 뒤 D7–Dm7–G7로 C를 준비하는 브리지.', 3),
(120, 'A3', 'A3', 25, 32, 'C Major', 'A1을 다시 연주하고 C6로 마무리.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(12001, 120, 1, 'A1', 'C Major', 'Cmaj7 / Cmaj7', 'C Major의 Imaj7(토닉) → Imaj7(토닉). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(12002, 120, 2, 'A1', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(12003, 120, 3, 'A1', 'C Major', 'D7', 'C Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (D7)'),
(12004, 120, 4, 'A1', 'C Major', 'D7', 'C Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (D7)'),
(12005, 120, 5, 'A1', 'C Major', 'Dm7', 'C Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Dm7)'),
(12006, 120, 6, 'A1', 'C Major', 'G7', 'C Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (G7)'),
(12007, 120, 7, 'A1', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(12008, 120, 8, 'A1', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(12009, 120, 9, 'A2', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(12010, 120, 10, 'A2', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(12011, 120, 11, 'A2', 'C Major', 'D7', 'C Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (D7)'),
(12012, 120, 12, 'A2', 'C Major', 'D7', 'C Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (D7)'),
(12013, 120, 13, 'A2', 'C Major', 'Dm7', 'C Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Dm7)'),
(12014, 120, 14, 'A2', 'C Major', 'G7', 'C Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (G7)'),
(12015, 120, 15, 'A2', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(12016, 120, 16, 'A2', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(12017, 120, 17, 'B', 'C Major', 'Fmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(12018, 120, 18, 'B', 'C Major', 'Fmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(12019, 120, 19, 'B', 'C Major', 'Fmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(12020, 120, 20, 'B', 'C Major', 'Fmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(12021, 120, 21, 'B', 'C Major', 'D7', 'C Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (D7)'),
(12022, 120, 22, 'B', 'C Major', 'D7', 'C Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (D7)'),
(12023, 120, 23, 'B', 'C Major', 'Dm7', 'C Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Dm7)'),
(12024, 120, 24, 'B', 'C Major', 'G7', 'C Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (G7)'),
(12025, 120, 25, 'A3', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(12026, 120, 26, 'A3', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(12027, 120, 27, 'A3', 'C Major', 'D7', 'C Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (D7)'),
(12028, 120, 28, 'A3', 'C Major', 'D7', 'C Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (D7)'),
(12029, 120, 29, 'A3', 'C Major', 'Dm7', 'C Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Dm7)'),
(12030, 120, 30, 'A3', 'C Major', 'G7', 'C Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (G7)'),
(12031, 120, 31, 'A3', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(12032, 120, 32, 'A3', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(12001, 0.00, 2.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(12001, 2.00, 2.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(12002, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(12003, 0.00, 4.00, 'D7', 'D', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(12004, 0.00, 4.00, 'D7', 'D', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(12005, 0.00, 4.00, 'Dm7', 'D', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12006, 0.00, 4.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(12007, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(12008, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(12009, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(12010, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(12011, 0.00, 4.00, 'D7', 'D', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(12012, 0.00, 4.00, 'D7', 'D', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(12013, 0.00, 4.00, 'Dm7', 'D', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12014, 0.00, 4.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(12015, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(12016, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(12017, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(12018, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(12019, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(12020, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(12021, 0.00, 4.00, 'D7', 'D', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(12022, 0.00, 4.00, 'D7', 'D', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(12023, 0.00, 4.00, 'Dm7', 'D', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12024, 0.00, 4.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(12025, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(12026, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(12027, 0.00, 4.00, 'D7', 'D', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(12028, 0.00, 4.00, 'D7', 'D', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(12029, 0.00, 4.00, 'Dm7', 'D', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12030, 0.00, 4.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(12031, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(12032, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B');

-- ---------------------------------------------------------------------
-- On Green Dolphin Street (on-green-dolphin-street)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(121, 'on-green-dolphin-street', 'On Green Dolphin Street', 'Bronisław Kaper', 'Ned Washington', 'Eb Major', 130, '4/4', '32마디 AABA', '중급', 'jazz standard, latin, Eb major', '1947년 영화 《Green Dolphin Street》의 주제곡. Ebmaj7이 길게 이어지다 Ebm7–Ab7로 반음 내려가는 A와, Fm7–Bb7·Abm7–Db7로 Eb를 감싸는 브리지가 대비를 이룹니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(121, 'A1', 'A1', 1, 8, 'Eb Major', 'Ebmaj7–Ebm7–Ab7–Ebmaj7의 8마디. Ebm7–Ab7이 IVm7–bVII7 색을 만든다.', 1),
(121, 'A2', 'A2', 9, 16, 'Eb Major', 'A1 반복.', 2),
(121, 'B', 'B', 17, 24, 'Eb Major', 'Fm7–Bb7과 Abm7–Db7의 ii–V가 번갈아 나오는 브리지.', 3),
(121, 'A3', 'A3', 25, 32, 'Eb Major', 'A1을 다시 연주하고 Ebmaj7로 마무리.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(12101, 121, 1, 'A1', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(12102, 121, 2, 'A1', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(12103, 121, 3, 'A1', 'Eb Major', 'Ebm7 / Ab7', 'Eb Major의 i7→IV7, ii–V(2-5) 진행. Db 코드를 향하는 흐름으로, Ab7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Ebm7)'),
(12104, 121, 4, 'A1', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(12105, 121, 5, 'A1', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(12106, 121, 6, 'A1', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(12107, 121, 7, 'A1', 'Eb Major', 'Ebm7 / Ab7', 'Eb Major의 i7→IV7, ii–V(2-5) 진행. Db 코드를 향하는 흐름으로, Ab7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Ebm7)'),
(12108, 121, 8, 'A1', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(12109, 121, 9, 'A2', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(12110, 121, 10, 'A2', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(12111, 121, 11, 'A2', 'Eb Major', 'Ebm7 / Ab7', 'Eb Major의 i7→IV7, ii–V(2-5) 진행. Db 코드를 향하는 흐름으로, Ab7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Ebm7)'),
(12112, 121, 12, 'A2', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(12113, 121, 13, 'A2', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(12114, 121, 14, 'A2', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(12115, 121, 15, 'A2', 'Eb Major', 'Ebm7 / Ab7', 'Eb Major의 i7→IV7, ii–V(2-5) 진행. Db 코드를 향하는 흐름으로, Ab7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Ebm7)'),
(12116, 121, 16, 'A2', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(12117, 121, 17, 'B', 'Eb Major', 'Fm7', 'Eb Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Fm7)'),
(12118, 121, 18, 'B', 'Eb Major', 'Bb7', 'Eb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Bb7)'),
(12119, 121, 19, 'B', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(12120, 121, 20, 'B', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(12121, 121, 21, 'B', 'Eb Major', 'Abm7', 'Eb Major의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Abm7)'),
(12122, 121, 22, 'B', 'Eb Major', 'Db7', 'Eb Major의 bVII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Db7)'),
(12123, 121, 23, 'B', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(12124, 121, 24, 'B', 'Eb Major', 'Bb7', 'Eb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Bb7)'),
(12125, 121, 25, 'A3', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(12126, 121, 26, 'A3', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(12127, 121, 27, 'A3', 'Eb Major', 'Ebm7 / Ab7', 'Eb Major의 i7→IV7, ii–V(2-5) 진행. Db 코드를 향하는 흐름으로, Ab7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Ebm7)'),
(12128, 121, 28, 'A3', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(12129, 121, 29, 'A3', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(12130, 121, 30, 'A3', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(12131, 121, 31, 'A3', 'Eb Major', 'Ebm7 / Ab7', 'Eb Major의 i7→IV7, ii–V(2-5) 진행. Db 코드를 향하는 흐름으로, Ab7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Ebm7)'),
(12132, 121, 32, 'A3', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(12101, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(12102, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(12103, 0.00, 2.00, 'Ebm7', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(12103, 2.00, 2.00, 'Ab7', 'Ab', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(12104, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(12105, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(12106, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(12107, 0.00, 2.00, 'Ebm7', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(12107, 2.00, 2.00, 'Ab7', 'Ab', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(12108, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(12109, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(12110, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(12111, 0.00, 2.00, 'Ebm7', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(12111, 2.00, 2.00, 'Ab7', 'Ab', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(12112, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(12113, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(12114, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(12115, 0.00, 2.00, 'Ebm7', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(12115, 2.00, 2.00, 'Ab7', 'Ab', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(12116, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(12117, 0.00, 4.00, 'Fm7', 'F', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(12118, 0.00, 4.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(12119, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(12120, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(12121, 0.00, 4.00, 'Abm7', 'Ab', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(12122, 0.00, 4.00, 'Db7', 'Db', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(12123, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(12124, 0.00, 4.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(12125, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(12126, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(12127, 0.00, 2.00, 'Ebm7', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(12127, 2.00, 2.00, 'Ab7', 'Ab', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(12128, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(12129, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(12130, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(12131, 0.00, 2.00, 'Ebm7', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(12131, 2.00, 2.00, 'Ab7', 'Ab', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(12132, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D');

-- ---------------------------------------------------------------------
-- Summertime (summertime)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(122, 'summertime', 'Summertime', 'George Gershwin', 'DuBose Heyward', 'A Minor', 80, '4/4', '16마디 AB', '초중급', 'jazz standard, ballad, minor, A minor', '1935년 오페라 《Porgy and Bess》의 아리아. Am7–Bm7b5–E7b9의 단조 ii–V와 Dm7으로의 IV 이동이 반복되는 16마디로, 느린 템포에서 단조 화성의 울림을 익히기 좋습니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(122, 'A', 'A', 1, 8, 'A Minor', 'Am7과 Bm7b5–E7b9로 도는 8마디.', 1),
(122, 'B', 'B', 9, 16, 'A Minor', 'Dm7으로 IV를 만든 뒤 Am7–Bm7b5–E7b9로 돌아오는 8마디.', 2);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(12201, 122, 1, 'A', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(12202, 122, 2, 'A', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(12203, 122, 3, 'A', 'A Minor', 'Bm7b5 / E7b9', 'A Minor의 ii7b5→V7. A를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Bm7b5)'),
(12204, 122, 4, 'A', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(12205, 122, 5, 'A', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(12206, 122, 6, 'A', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(12207, 122, 7, 'A', 'A Minor', 'Bm7b5 / E7b9', 'A Minor의 ii7b5→V7. A를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Bm7b5)'),
(12208, 122, 8, 'A', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(12209, 122, 9, 'B', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(12210, 122, 10, 'B', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(12211, 122, 11, 'B', 'A Minor', 'Dm7', 'A Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12212, 122, 12, 'B', 'A Minor', 'Dm7', 'A Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12213, 122, 13, 'B', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(12214, 122, 14, 'B', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(12215, 122, 15, 'B', 'A Minor', 'Bm7b5 / E7b9', 'A Minor의 ii7b5→V7. A를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Bm7b5)'),
(12216, 122, 16, 'B', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(12201, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12202, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12203, 0.00, 2.00, 'Bm7b5', 'B', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'D / A', 'B, C, D, E, F, G, A'),
(12203, 2.00, 2.00, 'E7b9', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(12204, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12205, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12206, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12207, 0.00, 2.00, 'Bm7b5', 'B', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'D / A', 'B, C, D, E, F, G, A'),
(12207, 2.00, 2.00, 'E7b9', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(12208, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12209, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12210, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12211, 0.00, 4.00, 'Dm7', 'D', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12212, 0.00, 4.00, 'Dm7', 'D', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12213, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12214, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12215, 0.00, 2.00, 'Bm7b5', 'B', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'D / A', 'B, C, D, E, F, G, A'),
(12215, 2.00, 2.00, 'E7b9', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(12216, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G');

-- ---------------------------------------------------------------------
-- So What (so-what)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(123, 'so-what', 'So What', 'Miles Davis', '', 'D Minor', 136, '4/4', '32마디 AABA', '중급', 'jazz standard, modal, dorian, D minor', '1959년 《Kind of Blue》의 첫 곡. 8마디 D 도리안과 8마디 Eb 도리안이 AABA로 놓이는 모달 재즈의 교과서입니다. 코드가 두 개뿐이라 스케일의 색을 듣는 연습에 좋습니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(123, 'A1', 'A1', 1, 8, 'D Minor', 'D 도리안(Dm7) 8마디.', 1),
(123, 'A2', 'A2', 9, 16, 'D Minor', 'A1 반복.', 2),
(123, 'B', 'B', 17, 24, 'Eb Minor', '반음 위 Eb 도리안(Ebm7) 8마디.', 3),
(123, 'A3', 'A3', 25, 32, 'D Minor', 'D 도리안으로 돌아와 마무리.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(12301, 123, 1, 'A1', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12302, 123, 2, 'A1', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12303, 123, 3, 'A1', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12304, 123, 4, 'A1', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12305, 123, 5, 'A1', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12306, 123, 6, 'A1', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12307, 123, 7, 'A1', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12308, 123, 8, 'A1', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12309, 123, 9, 'A2', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12310, 123, 10, 'A2', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12311, 123, 11, 'A2', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12312, 123, 12, 'A2', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12313, 123, 13, 'A2', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12314, 123, 14, 'A2', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12315, 123, 15, 'A2', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12316, 123, 16, 'A2', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12317, 123, 17, 'B', 'Eb Minor', 'Ebm7', 'Eb Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Ebm7)'),
(12318, 123, 18, 'B', 'Eb Minor', 'Ebm7', 'Eb Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Ebm7)'),
(12319, 123, 19, 'B', 'Eb Minor', 'Ebm7', 'Eb Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Ebm7)'),
(12320, 123, 20, 'B', 'Eb Minor', 'Ebm7', 'Eb Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Ebm7)'),
(12321, 123, 21, 'B', 'Eb Minor', 'Ebm7', 'Eb Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Ebm7)'),
(12322, 123, 22, 'B', 'Eb Minor', 'Ebm7', 'Eb Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Ebm7)'),
(12323, 123, 23, 'B', 'Eb Minor', 'Ebm7', 'Eb Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Ebm7)'),
(12324, 123, 24, 'B', 'Eb Minor', 'Ebm7', 'Eb Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Ebm7)'),
(12325, 123, 25, 'A3', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12326, 123, 26, 'A3', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12327, 123, 27, 'A3', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12328, 123, 28, 'A3', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12329, 123, 29, 'A3', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12330, 123, 30, 'A3', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12331, 123, 31, 'A3', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12332, 123, 32, 'A3', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(12301, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12302, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12303, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12304, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12305, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12306, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12307, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12308, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12309, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12310, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12311, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12312, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12313, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12314, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12315, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12316, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12317, 0.00, 4.00, 'Ebm7', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(12318, 0.00, 4.00, 'Ebm7', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(12319, 0.00, 4.00, 'Ebm7', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(12320, 0.00, 4.00, 'Ebm7', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(12321, 0.00, 4.00, 'Ebm7', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(12322, 0.00, 4.00, 'Ebm7', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(12323, 0.00, 4.00, 'Ebm7', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(12324, 0.00, 4.00, 'Ebm7', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(12325, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12326, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12327, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12328, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12329, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12330, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12331, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12332, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C');

-- ---------------------------------------------------------------------
-- Impressions (impressions)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(124, 'impressions', 'Impressions', 'John Coltrane', '', 'D Minor', 220, '4/4', '32마디 AABA', '고급', 'jazz standard, modal, dorian, D minor', '1961년 《Impressions》 수록. 《So What》과 같은 D–Eb 도리안 AABA 위에 콜트레인의 빠른 3연음 라인을 얹는 곡으로, 모달 진행을 빠른 템포에서 버티는 연습이 됩니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(124, 'A1', 'A1', 1, 8, 'D Minor', 'D 도리안 8마디.', 1),
(124, 'A2', 'A2', 9, 16, 'D Minor', 'A1 반복.', 2),
(124, 'B', 'B', 17, 24, 'Eb Minor', 'Eb 도리안 8마디.', 3),
(124, 'A3', 'A3', 25, 32, 'D Minor', 'D 도리안으로 복귀.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(12401, 124, 1, 'A1', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12402, 124, 2, 'A1', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12403, 124, 3, 'A1', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12404, 124, 4, 'A1', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12405, 124, 5, 'A1', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12406, 124, 6, 'A1', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12407, 124, 7, 'A1', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12408, 124, 8, 'A1', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12409, 124, 9, 'A2', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12410, 124, 10, 'A2', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12411, 124, 11, 'A2', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12412, 124, 12, 'A2', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12413, 124, 13, 'A2', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12414, 124, 14, 'A2', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12415, 124, 15, 'A2', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12416, 124, 16, 'A2', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12417, 124, 17, 'B', 'Eb Minor', 'Ebm7', 'Eb Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Ebm7)'),
(12418, 124, 18, 'B', 'Eb Minor', 'Ebm7', 'Eb Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Ebm7)'),
(12419, 124, 19, 'B', 'Eb Minor', 'Ebm7', 'Eb Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Ebm7)'),
(12420, 124, 20, 'B', 'Eb Minor', 'Ebm7', 'Eb Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Ebm7)'),
(12421, 124, 21, 'B', 'Eb Minor', 'Ebm7', 'Eb Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Ebm7)'),
(12422, 124, 22, 'B', 'Eb Minor', 'Ebm7', 'Eb Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Ebm7)'),
(12423, 124, 23, 'B', 'Eb Minor', 'Ebm7', 'Eb Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Ebm7)'),
(12424, 124, 24, 'B', 'Eb Minor', 'Ebm7', 'Eb Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Ebm7)'),
(12425, 124, 25, 'A3', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12426, 124, 26, 'A3', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12427, 124, 27, 'A3', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12428, 124, 28, 'A3', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12429, 124, 29, 'A3', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12430, 124, 30, 'A3', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12431, 124, 31, 'A3', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12432, 124, 32, 'A3', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(12401, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12402, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12403, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12404, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12405, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12406, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12407, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12408, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12409, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12410, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12411, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12412, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12413, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12414, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12415, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12416, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12417, 0.00, 4.00, 'Ebm7', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(12418, 0.00, 4.00, 'Ebm7', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(12419, 0.00, 4.00, 'Ebm7', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(12420, 0.00, 4.00, 'Ebm7', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(12421, 0.00, 4.00, 'Ebm7', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(12422, 0.00, 4.00, 'Ebm7', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(12423, 0.00, 4.00, 'Ebm7', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(12424, 0.00, 4.00, 'Ebm7', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(12425, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12426, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12427, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12428, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12429, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12430, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12431, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12432, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C');

-- ---------------------------------------------------------------------
-- Giant Steps (giant-steps)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(125, 'giant-steps', 'Giant Steps', 'John Coltrane', '', 'B Major', 240, '4/4', '16마디', '고급', 'jazz standard, bebop, coltrane changes, B major', '1960년 《Giant Steps》. B–G–Eb 세 조성을 장3도 간격으로 도는 ''콜트레인 체인지''의 원형으로, 16마디 동안 ii–V가 조를 바꿔 가며 이어집니다. 빠른 템포에서 3도·7도 이동을 정확히 잡는 훈련용입니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(125, 'A', 'A', 1, 8, 'B / G / Eb', 'Bmaj7–D7–Gmaj7–Bb7–Ebmaj7–Am7–D7으로 B·G·Eb를 오가는 8마디.', 1),
(125, 'B', 'B', 9, 16, 'B / G / Eb', 'A와 같은 순환을 한 번 더 반복하고 C#m7–F#7로 B에 돌아오는 8마디.', 2);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(12501, 125, 1, 'A', 'B Major', 'Bmaj7', 'B Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Bmaj7)'),
(12502, 125, 2, 'A', 'B Major', 'D7', 'B Major의 bIII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (D7)'),
(12503, 125, 3, 'A', 'G Major', 'Gmaj7', 'G Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gmaj7)'),
(12504, 125, 4, 'A', 'G Major', 'Bb7', 'G Major의 bIII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(12505, 125, 5, 'A', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(12506, 125, 6, 'A', 'G Major', 'Am7 / D7', 'G Major의 ii7→V7, 기본 ii–V. 다음 G 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)'),
(12507, 125, 7, 'A', 'G Major', 'Gmaj7', 'G Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gmaj7)'),
(12508, 125, 8, 'A', 'G Major', 'C#m7 / F#7', 'G Major의 #iv7→VII7, ii–V(2-5) 진행. 다음 B 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (C#m7)'),
(12509, 125, 9, 'B', 'B Major', 'Bmaj7', 'B Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Bmaj7)'),
(12510, 125, 10, 'B', 'B Major', 'D7', 'B Major의 bIII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (D7)'),
(12511, 125, 11, 'B', 'G Major', 'Gmaj7', 'G Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gmaj7)'),
(12512, 125, 12, 'B', 'G Major', 'Bb7', 'G Major의 bIII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(12513, 125, 13, 'B', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(12514, 125, 14, 'B', 'G Major', 'Am7 / D7', 'G Major의 ii7→V7, 기본 ii–V. 다음 G 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)'),
(12515, 125, 15, 'B', 'G Major', 'Gmaj7', 'G Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gmaj7)'),
(12516, 125, 16, 'B', 'G Major', 'C#m7 / F#7', 'G Major의 #iv7→VII7, ii–V(2-5) 진행. B 코드를 향하는 흐름으로, F#7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (C#m7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(12501, 0.00, 4.00, 'Bmaj7', 'B', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'D# / A#', 'B, C#, D#, E, F#, G#, A#'),
(12502, 0.00, 4.00, 'D7', 'D', '7', 'bIII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(12503, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#'),
(12504, 0.00, 4.00, 'Bb7', 'Bb', '7', 'bIII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(12505, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(12506, 0.00, 2.00, 'Am7', 'A', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12506, 2.00, 2.00, 'D7', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(12507, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#'),
(12508, 0.00, 2.00, 'C#m7', 'C#', 'm7', '#iv7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'E / B', 'C#, D#, E, F#, G#, A#, B'),
(12508, 2.00, 2.00, 'F#7', 'F#', '7', 'VII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A# / E', 'F#, G#, A#, B, C#, D#, E'),
(12509, 0.00, 4.00, 'Bmaj7', 'B', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'D# / A#', 'B, C#, D#, E, F#, G#, A#'),
(12510, 0.00, 4.00, 'D7', 'D', '7', 'bIII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(12511, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#'),
(12512, 0.00, 4.00, 'Bb7', 'Bb', '7', 'bIII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(12513, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(12514, 0.00, 2.00, 'Am7', 'A', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12514, 2.00, 2.00, 'D7', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(12515, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#'),
(12516, 0.00, 2.00, 'C#m7', 'C#', 'm7', '#iv7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'E / B', 'C#, D#, E, F#, G#, A#, B'),
(12516, 2.00, 2.00, 'F#7', 'F#', '7', 'VII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A# / E', 'F#, G#, A#, B, C#, D#, E');

-- ---------------------------------------------------------------------
-- Nardis (nardis)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(126, 'nardis', 'Nardis', 'Miles Davis', '', 'E Minor', 140, '4/4', '16마디 AB', '중급', 'jazz standard, minor, modal, E minor', 'Miles Davis가 1950년대 말에 쓴 곡으로 Bill Evans 트리오가 널리 알렸습니다. Em7–Fmaj7의 반음 위 이동이 A에서 반복되고, B에서 Am7–Bm7–Cmaj7–B7로 E단조의 색을 넓히는 16마디입니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(126, 'A', 'A', 1, 8, 'E Minor', 'Em7과 Fmaj7이 두 마디씩 번갈아 나오는 8마디.', 1),
(126, 'B', 'B', 9, 16, 'E Minor', 'Am7–Bm7–Cmaj7–B7로 E단조 주변을 도는 8마디.', 2);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(12601, 126, 1, 'A', 'E Minor', 'Em7', 'E Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Em7)'),
(12602, 126, 2, 'A', 'E Minor', 'Em7', 'E Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Em7)'),
(12603, 126, 3, 'A', 'E Minor', 'Fmaj7', 'E Minor의 bIImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(12604, 126, 4, 'A', 'E Minor', 'Fmaj7', 'E Minor의 bIImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(12605, 126, 5, 'A', 'E Minor', 'Em7', 'E Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Em7)'),
(12606, 126, 6, 'A', 'E Minor', 'Em7', 'E Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Em7)'),
(12607, 126, 7, 'A', 'E Minor', 'Fmaj7', 'E Minor의 bIImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(12608, 126, 8, 'A', 'E Minor', 'Fmaj7', 'E Minor의 bIImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(12609, 126, 9, 'B', 'E Minor', 'Am7', 'E Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(12610, 126, 10, 'B', 'E Minor', 'Am7', 'E Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(12611, 126, 11, 'B', 'E Minor', 'Bm7', 'E Minor의 v7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Bm7)'),
(12612, 126, 12, 'B', 'E Minor', 'Bm7', 'E Minor의 v7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Bm7)'),
(12613, 126, 13, 'B', 'E Minor', 'Cmaj7', 'E Minor의 bVImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(12614, 126, 14, 'B', 'E Minor', 'Cmaj7', 'E Minor의 bVImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(12615, 126, 15, 'B', 'E Minor', 'B7', 'E Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (B7)'),
(12616, 126, 16, 'B', 'E Minor', 'B7', 'E Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (B7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(12601, 0.00, 4.00, 'Em7', 'E', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(12602, 0.00, 4.00, 'Em7', 'E', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(12603, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'bIImaj7', '컬러 코드', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(12604, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'bIImaj7', '컬러 코드', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(12605, 0.00, 4.00, 'Em7', 'E', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(12606, 0.00, 4.00, 'Em7', 'E', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(12607, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'bIImaj7', '컬러 코드', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(12608, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'bIImaj7', '컬러 코드', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(12609, 0.00, 4.00, 'Am7', 'A', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12610, 0.00, 4.00, 'Am7', 'A', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12611, 0.00, 4.00, 'Bm7', 'B', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(12612, 0.00, 4.00, 'Bm7', 'B', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(12613, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'bVImaj7', '컬러 코드', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(12614, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'bVImaj7', '컬러 코드', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(12615, 0.00, 4.00, 'B7', 'B', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D# / A', 'B, C#, D#, E, F#, G#, A'),
(12616, 0.00, 4.00, 'B7', 'B', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D# / A', 'B, C#, D#, E, F#, G#, A');

-- ---------------------------------------------------------------------
-- Black Orpheus (black-orpheus)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(127, 'black-orpheus', 'Black Orpheus', 'Luiz Bonfá', 'Antônio Maria', 'A Minor', 140, '4/4', '32마디 AABA', '초중급', 'jazz standard, bossa nova, latin, A minor', '1959년 영화 《Orfeu Negro》의 주제가 ''Manhã de Carnaval''. Am7–Bm7b5–E7b9의 단조 ii–V가 반복되고, 브리지에서 Dm7으로 밝아지는 보사노바입니다. 느긋한 8분음표 컴핑으로 연습하세요.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(127, 'A1', 'A1', 1, 8, 'A Minor', 'Am7과 Bm7b5–E7b9로 도는 8마디.', 1),
(127, 'A2', 'A2', 9, 16, 'A Minor', 'A1 반복.', 2),
(127, 'B', 'B', 17, 24, 'A Minor', 'Dm7으로 IV를 만든 뒤 Am7–Bm7b5–E7b9로 돌아오는 브리지.', 3),
(127, 'A3', 'A3', 25, 32, 'A Minor', 'A1을 다시 연주하고 Am7로 마무리.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(12701, 127, 1, 'A1', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(12702, 127, 2, 'A1', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(12703, 127, 3, 'A1', 'A Minor', 'Bm7b5', 'A Minor의 ii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Bm7b5)'),
(12704, 127, 4, 'A1', 'A Minor', 'E7b9', 'A Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (E7b9)'),
(12705, 127, 5, 'A1', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(12706, 127, 6, 'A1', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(12707, 127, 7, 'A1', 'A Minor', 'Bm7b5', 'A Minor의 ii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Bm7b5)'),
(12708, 127, 8, 'A1', 'A Minor', 'E7b9', 'A Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (E7b9)'),
(12709, 127, 9, 'A2', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(12710, 127, 10, 'A2', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(12711, 127, 11, 'A2', 'A Minor', 'Bm7b5', 'A Minor의 ii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Bm7b5)'),
(12712, 127, 12, 'A2', 'A Minor', 'E7b9', 'A Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (E7b9)'),
(12713, 127, 13, 'A2', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(12714, 127, 14, 'A2', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(12715, 127, 15, 'A2', 'A Minor', 'Bm7b5', 'A Minor의 ii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Bm7b5)'),
(12716, 127, 16, 'A2', 'A Minor', 'E7b9', 'A Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (E7b9)'),
(12717, 127, 17, 'B', 'A Minor', 'Dm7', 'A Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12718, 127, 18, 'B', 'A Minor', 'Dm7', 'A Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12719, 127, 19, 'B', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(12720, 127, 20, 'B', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(12721, 127, 21, 'B', 'A Minor', 'Bm7b5', 'A Minor의 ii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Bm7b5)'),
(12722, 127, 22, 'B', 'A Minor', 'E7b9', 'A Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (E7b9)'),
(12723, 127, 23, 'B', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(12724, 127, 24, 'B', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(12725, 127, 25, 'A3', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(12726, 127, 26, 'A3', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(12727, 127, 27, 'A3', 'A Minor', 'Bm7b5', 'A Minor의 ii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Bm7b5)'),
(12728, 127, 28, 'A3', 'A Minor', 'E7b9', 'A Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (E7b9)'),
(12729, 127, 29, 'A3', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(12730, 127, 30, 'A3', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(12731, 127, 31, 'A3', 'A Minor', 'Bm7b5', 'A Minor의 ii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Bm7b5)'),
(12732, 127, 32, 'A3', 'A Minor', 'E7b9', 'A Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (E7b9)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(12701, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12702, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12703, 0.00, 4.00, 'Bm7b5', 'B', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'D / A', 'B, C, D, E, F, G, A'),
(12704, 0.00, 4.00, 'E7b9', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(12705, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12706, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12707, 0.00, 4.00, 'Bm7b5', 'B', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'D / A', 'B, C, D, E, F, G, A'),
(12708, 0.00, 4.00, 'E7b9', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(12709, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12710, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12711, 0.00, 4.00, 'Bm7b5', 'B', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'D / A', 'B, C, D, E, F, G, A'),
(12712, 0.00, 4.00, 'E7b9', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(12713, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12714, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12715, 0.00, 4.00, 'Bm7b5', 'B', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'D / A', 'B, C, D, E, F, G, A'),
(12716, 0.00, 4.00, 'E7b9', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(12717, 0.00, 4.00, 'Dm7', 'D', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12718, 0.00, 4.00, 'Dm7', 'D', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12719, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12720, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12721, 0.00, 4.00, 'Bm7b5', 'B', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'D / A', 'B, C, D, E, F, G, A'),
(12722, 0.00, 4.00, 'E7b9', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(12723, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12724, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12725, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12726, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12727, 0.00, 4.00, 'Bm7b5', 'B', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'D / A', 'B, C, D, E, F, G, A'),
(12728, 0.00, 4.00, 'E7b9', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(12729, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12730, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12731, 0.00, 4.00, 'Bm7b5', 'B', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'D / A', 'B, C, D, E, F, G, A'),
(12732, 0.00, 4.00, 'E7b9', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D');

-- ---------------------------------------------------------------------
-- The Girl from Ipanema (the-girl-from-ipanema)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(128, 'the-girl-from-ipanema', 'The Girl from Ipanema', 'Antônio Carlos Jobim', 'Vinícius de Moraes', 'F Major', 130, '4/4', '32마디 ABA', '초중급', 'jazz standard, bossa nova, latin, F major', '1962년 Jobim과 Vinícius de Moraes의 곡. Fmaj7–G7–Gm7–F#7#11의 8마디가 두 번 이어지고, 브리지에서 Gbmaj7으로 반음 위로 올라갔다가 F로 돌아오는 보사노바의 대표곡입니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(128, 'A1', 'A1', 1, 16, 'F Major', 'Fmaj7–G7–Gm7–F#7#11의 8마디를 두 번 반복하는 16마디.', 1),
(128, 'B', 'B', 17, 24, 'Gb → F Major', 'Gbmaj7–B7으로 반음 위 조성을 거쳐 Fmaj7–Dm7–G7로 돌아오는 브리지.', 2),
(128, 'A2', 'A2', 25, 32, 'F Major', 'A의 8마디를 다시 연주하고 Fmaj7로 끝난다.', 3);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(12801, 128, 1, 'A1', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(12802, 128, 2, 'A1', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(12803, 128, 3, 'A1', 'F Major', 'G7', 'F Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (G7)'),
(12804, 128, 4, 'A1', 'F Major', 'G7', 'F Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (G7)'),
(12805, 128, 5, 'A1', 'F Major', 'Gm7', 'F Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Gm7)'),
(12806, 128, 6, 'A1', 'F Major', 'Gm7', 'F Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Gm7)'),
(12807, 128, 7, 'A1', 'F Major', 'F#7#11', 'F Major의 bII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (F#7#11)'),
(12808, 128, 8, 'A1', 'F Major', 'F#7#11', 'F Major의 bII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (F#7#11)'),
(12809, 128, 9, 'A1', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(12810, 128, 10, 'A1', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(12811, 128, 11, 'A1', 'F Major', 'G7', 'F Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (G7)'),
(12812, 128, 12, 'A1', 'F Major', 'G7', 'F Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (G7)'),
(12813, 128, 13, 'A1', 'F Major', 'Gm7', 'F Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Gm7)'),
(12814, 128, 14, 'A1', 'F Major', 'Gm7', 'F Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Gm7)'),
(12815, 128, 15, 'A1', 'F Major', 'F#7#11', 'F Major의 bII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (F#7#11)'),
(12816, 128, 16, 'A1', 'F Major', 'F#7#11', 'F Major의 bII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (F#7#11)'),
(12817, 128, 17, 'B', 'Gb Major', 'Gbmaj7', 'Gb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gbmaj7)'),
(12818, 128, 18, 'B', 'Gb Major', 'Gbmaj7', 'Gb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gbmaj7)'),
(12819, 128, 19, 'B', 'Gb Major', 'B7', 'Gb Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (B7)'),
(12820, 128, 20, 'B', 'Gb Major', 'B7', 'Gb Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (B7)'),
(12821, 128, 21, 'B', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(12822, 128, 22, 'B', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(12823, 128, 23, 'B', 'F Major', 'Dm7', 'F Major의 vi7. 토닉 대리 컬러로, 같은 조의 3도·5도를 공통음으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(12824, 128, 24, 'B', 'F Major', 'G7', 'F Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (G7)'),
(12825, 128, 25, 'A2', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(12826, 128, 26, 'A2', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(12827, 128, 27, 'A2', 'F Major', 'G7', 'F Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (G7)'),
(12828, 128, 28, 'A2', 'F Major', 'G7', 'F Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (G7)'),
(12829, 128, 29, 'A2', 'F Major', 'Gm7', 'F Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Gm7)'),
(12830, 128, 30, 'A2', 'F Major', 'Gm7', 'F Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Gm7)'),
(12831, 128, 31, 'A2', 'F Major', 'F#7#11', 'F Major의 bII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (F#7#11)'),
(12832, 128, 32, 'A2', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(12801, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(12802, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(12803, 0.00, 4.00, 'G7', 'G', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(12804, 0.00, 4.00, 'G7', 'G', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(12805, 0.00, 4.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(12806, 0.00, 4.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(12807, 0.00, 4.00, 'F#7#11', 'F#', '7', 'bII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A# / E', 'F#, G#, A#, B, C#, D#, E'),
(12808, 0.00, 4.00, 'F#7#11', 'F#', '7', 'bII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A# / E', 'F#, G#, A#, B, C#, D#, E'),
(12809, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(12810, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(12811, 0.00, 4.00, 'G7', 'G', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(12812, 0.00, 4.00, 'G7', 'G', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(12813, 0.00, 4.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(12814, 0.00, 4.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(12815, 0.00, 4.00, 'F#7#11', 'F#', '7', 'bII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A# / E', 'F#, G#, A#, B, C#, D#, E'),
(12816, 0.00, 4.00, 'F#7#11', 'F#', '7', 'bII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A# / E', 'F#, G#, A#, B, C#, D#, E'),
(12817, 0.00, 4.00, 'Gbmaj7', 'Gb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'Bb / F', 'Gb, Ab, Bb, Cb, Db, Eb, F'),
(12818, 0.00, 4.00, 'Gbmaj7', 'Gb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'Bb / F', 'Gb, Ab, Bb, Cb, Db, Eb, F'),
(12819, 0.00, 4.00, 'B7', 'B', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D# / A', 'B, C#, D#, E, F#, G#, A'),
(12820, 0.00, 4.00, 'B7', 'B', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D# / A', 'B, C#, D#, E, F#, G#, A'),
(12821, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(12822, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(12823, 0.00, 4.00, 'Dm7', 'D', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12824, 0.00, 4.00, 'G7', 'G', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(12825, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(12826, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(12827, 0.00, 4.00, 'G7', 'G', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(12828, 0.00, 4.00, 'G7', 'G', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(12829, 0.00, 4.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(12830, 0.00, 4.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(12831, 0.00, 4.00, 'F#7#11', 'F#', '7', 'bII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A# / E', 'F#, G#, A#, B, C#, D#, E'),
(12832, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E');

-- ---------------------------------------------------------------------
-- Wave (wave)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(129, 'wave', 'Wave', 'Antônio Carlos Jobim', 'Antônio Carlos Jobim', 'D Major', 130, '4/4', '32마디 AABA', '중급', 'jazz standard, bossa nova, latin, D major', '1967년 Jobim의 보사노바. Dmaj7–Am7–D7–Gmaj7–Gm7–C7–Fmaj7–Bbmaj7로 5도씩 내려가는 A와, Fm7–Bb7·Ebm7–Ab7로 반음 위 조성을 스치는 브리지가 매력입니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(129, 'A1', 'A1', 1, 8, 'D Major', 'Dmaj7에서 5도 하행하는 8마디.', 1),
(129, 'A2', 'A2', 9, 16, 'D Major', 'A1 반복.', 2),
(129, 'B', 'B', 17, 24, 'Eb / Db / D', 'Fm7–Bb7–Ebmaj7, Ebm7–Ab7–Dbmaj7를 거쳐 D로 돌아오는 브리지.', 3),
(129, 'A3', 'A3', 25, 32, 'D Major', 'A1을 다시 연주하고 Dmaj7로 마무리.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(12901, 129, 1, 'A1', 'D Major', 'Dmaj7', 'D Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Dmaj7)'),
(12902, 129, 2, 'A1', 'D Major', 'Dmaj7', 'D Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Dmaj7)'),
(12903, 129, 3, 'A1', 'D Major', 'Am7 / D7', 'D Major의 v7→I7, ii–V(2-5) 진행. 다음 G 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)'),
(12904, 129, 4, 'A1', 'D Major', 'Gmaj7', 'D Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gmaj7)'),
(12905, 129, 5, 'A1', 'D Major', 'Gm7 / C7', 'D Major의 iv7→bVII7, ii–V(2-5) 진행. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(12906, 129, 6, 'A1', 'D Major', 'Fmaj7', 'D Major의 bIIImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(12907, 129, 7, 'A1', 'D Major', 'Bbmaj7', 'D Major의 bVImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Bbmaj7)'),
(12908, 129, 8, 'A1', 'D Major', 'Em7 / A7', 'D Major의 ii7→V7, 기본 ii–V. 다음 D 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Em7)'),
(12909, 129, 9, 'A2', 'D Major', 'Dmaj7', 'D Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Dmaj7)'),
(12910, 129, 10, 'A2', 'D Major', 'Dmaj7', 'D Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Dmaj7)'),
(12911, 129, 11, 'A2', 'D Major', 'Am7 / D7', 'D Major의 v7→I7, ii–V(2-5) 진행. 다음 G 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)'),
(12912, 129, 12, 'A2', 'D Major', 'Gmaj7', 'D Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gmaj7)'),
(12913, 129, 13, 'A2', 'D Major', 'Gm7 / C7', 'D Major의 iv7→bVII7, ii–V(2-5) 진행. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(12914, 129, 14, 'A2', 'D Major', 'Fmaj7', 'D Major의 bIIImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(12915, 129, 15, 'A2', 'D Major', 'Bbmaj7', 'D Major의 bVImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Bbmaj7)'),
(12916, 129, 16, 'A2', 'D Major', 'Dmaj7', 'D Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Dmaj7)'),
(12917, 129, 17, 'B', 'Eb Major', 'Fm7 / Bb7', 'Eb Major의 ii7→V7, 기본 ii–V. 다음 Eb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Fm7)'),
(12918, 129, 18, 'B', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(12919, 129, 19, 'B', 'Db Major', 'Ebm7 / Ab7', 'Db Major의 ii7→V7, 기본 ii–V. 다음 Db 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Ebm7)'),
(12920, 129, 20, 'B', 'Db Major', 'Dbmaj7', 'Db Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Dbmaj7)'),
(12921, 129, 21, 'B', 'G Major', 'Dm7 / G7', 'G Major의 v7→I7, ii–V(2-5) 진행. C 코드를 향하는 흐름으로, G7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Dm7)'),
(12922, 129, 22, 'B', 'G Major', 'Gmaj7', 'G Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gmaj7)'),
(12923, 129, 23, 'B', 'D Major', 'Em7 / A7', 'D Major의 ii7→V7, 기본 ii–V. 다음 D 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Em7)'),
(12924, 129, 24, 'B', 'D Major', 'Dmaj7', 'D Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Dmaj7)'),
(12925, 129, 25, 'A3', 'D Major', 'Dmaj7', 'D Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Dmaj7)'),
(12926, 129, 26, 'A3', 'D Major', 'Dmaj7', 'D Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Dmaj7)'),
(12927, 129, 27, 'A3', 'D Major', 'Am7 / D7', 'D Major의 v7→I7, ii–V(2-5) 진행. 다음 G 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)'),
(12928, 129, 28, 'A3', 'D Major', 'Gmaj7', 'D Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gmaj7)'),
(12929, 129, 29, 'A3', 'D Major', 'Gm7 / C7', 'D Major의 iv7→bVII7, ii–V(2-5) 진행. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(12930, 129, 30, 'A3', 'D Major', 'Fmaj7', 'D Major의 bIIImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(12931, 129, 31, 'A3', 'D Major', 'Bbmaj7', 'D Major의 bVImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Bbmaj7)'),
(12932, 129, 32, 'A3', 'D Major', 'Em7 / A7', 'D Major의 ii7→V7, 기본 ii–V. D 코드를 향하는 흐름으로, A7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Em7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(12901, 0.00, 4.00, 'Dmaj7', 'D', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F# / C#', 'D, E, F#, G, A, B, C#'),
(12902, 0.00, 4.00, 'Dmaj7', 'D', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F# / C#', 'D, E, F#, G, A, B, C#'),
(12903, 0.00, 2.00, 'Am7', 'A', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12903, 2.00, 2.00, 'D7', 'D', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(12904, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#'),
(12905, 0.00, 2.00, 'Gm7', 'G', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(12905, 2.00, 2.00, 'C7', 'C', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(12906, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'bIIImaj7', '컬러 코드', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(12907, 0.00, 4.00, 'Bbmaj7', 'Bb', 'maj7', 'bVImaj7', '컬러 코드', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(12908, 0.00, 2.00, 'Em7', 'E', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(12908, 2.00, 2.00, 'A7', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(12909, 0.00, 4.00, 'Dmaj7', 'D', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F# / C#', 'D, E, F#, G, A, B, C#'),
(12910, 0.00, 4.00, 'Dmaj7', 'D', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F# / C#', 'D, E, F#, G, A, B, C#'),
(12911, 0.00, 2.00, 'Am7', 'A', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12911, 2.00, 2.00, 'D7', 'D', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(12912, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#'),
(12913, 0.00, 2.00, 'Gm7', 'G', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(12913, 2.00, 2.00, 'C7', 'C', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(12914, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'bIIImaj7', '컬러 코드', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(12915, 0.00, 4.00, 'Bbmaj7', 'Bb', 'maj7', 'bVImaj7', '컬러 코드', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(12916, 0.00, 4.00, 'Dmaj7', 'D', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F# / C#', 'D, E, F#, G, A, B, C#'),
(12917, 0.00, 2.00, 'Fm7', 'F', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(12917, 2.00, 2.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(12918, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(12919, 0.00, 2.00, 'Ebm7', 'Eb', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(12919, 2.00, 2.00, 'Ab7', 'Ab', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(12920, 0.00, 4.00, 'Dbmaj7', 'Db', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F / C', 'Db, Eb, F, Gb, Ab, Bb, C'),
(12921, 0.00, 2.00, 'Dm7', 'D', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(12921, 2.00, 2.00, 'G7', 'G', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(12922, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#'),
(12923, 0.00, 2.00, 'Em7', 'E', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(12923, 2.00, 2.00, 'A7', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(12924, 0.00, 4.00, 'Dmaj7', 'D', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F# / C#', 'D, E, F#, G, A, B, C#'),
(12925, 0.00, 4.00, 'Dmaj7', 'D', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F# / C#', 'D, E, F#, G, A, B, C#'),
(12926, 0.00, 4.00, 'Dmaj7', 'D', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F# / C#', 'D, E, F#, G, A, B, C#'),
(12927, 0.00, 2.00, 'Am7', 'A', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(12927, 2.00, 2.00, 'D7', 'D', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(12928, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#'),
(12929, 0.00, 2.00, 'Gm7', 'G', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(12929, 2.00, 2.00, 'C7', 'C', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(12930, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'bIIImaj7', '컬러 코드', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(12931, 0.00, 4.00, 'Bbmaj7', 'Bb', 'maj7', 'bVImaj7', '컬러 코드', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(12932, 0.00, 2.00, 'Em7', 'E', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(12932, 2.00, 2.00, 'A7', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G');

-- ---------------------------------------------------------------------
-- Recorda Me (recorda-me)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(130, 'recorda-me', 'Recorda Me', 'Joe Henderson', '', 'A Minor', 180, '4/4', '32마디 AABA', '중급', 'jazz standard, latin, bossa nova, A minor', '1963년 Joe Henderson의 데뷔작 《Page One》 수록. Am7과 Dm7의 두 코드가 대부분을 차지하고 B에서 Bm7b5–E7b9가 나오는, 라틴 리듬으로 도는 단조 곡입니다. 라틴/보사노바 컴핑과 모달 솔로에 좋습니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(130, 'A1', 'A1', 1, 8, 'A Minor', 'Am7 네 마디와 Dm7–Am7의 8마디.', 1),
(130, 'A2', 'A2', 9, 16, 'A Minor', 'A1 반복.', 2),
(130, 'B', 'B', 17, 24, 'A Minor', 'Bm7b5–E7b9로 단조 ii–V를 만들고 Dm7–Am7–E7b9로 돌아오는 브리지.', 3),
(130, 'A3', 'A3', 25, 32, 'A Minor', 'A1을 다시 연주하고 Am7로 마무리.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(13001, 130, 1, 'A1', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(13002, 130, 2, 'A1', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(13003, 130, 3, 'A1', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(13004, 130, 4, 'A1', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(13005, 130, 5, 'A1', 'A Minor', 'Dm7', 'A Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(13006, 130, 6, 'A1', 'A Minor', 'Dm7', 'A Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(13007, 130, 7, 'A1', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(13008, 130, 8, 'A1', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(13009, 130, 9, 'A2', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(13010, 130, 10, 'A2', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(13011, 130, 11, 'A2', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(13012, 130, 12, 'A2', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(13013, 130, 13, 'A2', 'A Minor', 'Dm7', 'A Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(13014, 130, 14, 'A2', 'A Minor', 'Dm7', 'A Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(13015, 130, 15, 'A2', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(13016, 130, 16, 'A2', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(13017, 130, 17, 'B', 'A Minor', 'Bm7b5', 'A Minor의 ii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Bm7b5)'),
(13018, 130, 18, 'B', 'A Minor', 'E7b9', 'A Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (E7b9)'),
(13019, 130, 19, 'B', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(13020, 130, 20, 'B', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(13021, 130, 21, 'B', 'A Minor', 'Dm7', 'A Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(13022, 130, 22, 'B', 'A Minor', 'Dm7', 'A Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(13023, 130, 23, 'B', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(13024, 130, 24, 'B', 'A Minor', 'E7b9', 'A Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (E7b9)'),
(13025, 130, 25, 'A3', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(13026, 130, 26, 'A3', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(13027, 130, 27, 'A3', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(13028, 130, 28, 'A3', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(13029, 130, 29, 'A3', 'A Minor', 'Dm7', 'A Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(13030, 130, 30, 'A3', 'A Minor', 'Dm7', 'A Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(13031, 130, 31, 'A3', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(13032, 130, 32, 'A3', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(13001, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13002, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13003, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13004, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13005, 0.00, 4.00, 'Dm7', 'D', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13006, 0.00, 4.00, 'Dm7', 'D', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13007, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13008, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13009, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13010, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13011, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13012, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13013, 0.00, 4.00, 'Dm7', 'D', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13014, 0.00, 4.00, 'Dm7', 'D', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13015, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13016, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13017, 0.00, 4.00, 'Bm7b5', 'B', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'D / A', 'B, C, D, E, F, G, A'),
(13018, 0.00, 4.00, 'E7b9', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(13019, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13020, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13021, 0.00, 4.00, 'Dm7', 'D', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13022, 0.00, 4.00, 'Dm7', 'D', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13023, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13024, 0.00, 4.00, 'E7b9', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(13025, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13026, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13027, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13028, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13029, 0.00, 4.00, 'Dm7', 'D', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13030, 0.00, 4.00, 'Dm7', 'D', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13031, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13032, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G');

-- ---------------------------------------------------------------------
-- Alone Together (alone-together)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(131, 'alone-together', 'Alone Together', 'Arthur Schwartz', 'Howard Dietz', 'D Minor', 120, '4/4', '32마디 AABA', '중급', 'jazz standard, minor, ii-V, D minor', '1932년 뮤지컬 《Flying Colors》의 곡. Dm7–Bbm7–Eb7–Dm7의 반음 위 IVm7–bVII7과 Em7b5–A7b9의 단조 ii–V가 A에서 반복되고, 브리지에서 Gm7–C7–Fmaj7로 밝아지는 32마디입니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(131, 'A1', 'A1', 1, 8, 'D Minor', 'Dm7과 Bbm7–Eb7, Em7b5–A7b9로 도는 8마디.', 1),
(131, 'A2', 'A2', 9, 16, 'D Minor', 'A1 반복.', 2),
(131, 'B', 'B', 17, 24, 'F Major → D Minor', 'Gm7–C7–Fmaj7로 밝아졌다가 Bbm7–Eb7–A7b9로 Dm7을 준비하는 브리지.', 3),
(131, 'A3', 'A3', 25, 32, 'D Minor', 'A1을 다시 연주하고 Dm7로 마무리.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(13101, 131, 1, 'A1', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(13102, 131, 2, 'A1', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(13103, 131, 3, 'A1', 'D Minor', 'Bbm7 / Eb7', 'D Minor의 bvi7→bII7, ii–V(2-5) 진행. Ab 코드를 향하는 흐름으로, Eb7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Bbm7)'),
(13104, 131, 4, 'A1', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(13105, 131, 5, 'A1', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(13106, 131, 6, 'A1', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(13107, 131, 7, 'A1', 'D Minor', 'Em7b5 / A7b9', 'D Minor의 ii7b5→V7. D를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Em7b5)'),
(13108, 131, 8, 'A1', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(13109, 131, 9, 'A2', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(13110, 131, 10, 'A2', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(13111, 131, 11, 'A2', 'D Minor', 'Bbm7 / Eb7', 'D Minor의 bvi7→bII7, ii–V(2-5) 진행. Ab 코드를 향하는 흐름으로, Eb7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Bbm7)'),
(13112, 131, 12, 'A2', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(13113, 131, 13, 'A2', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(13114, 131, 14, 'A2', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(13115, 131, 15, 'A2', 'D Minor', 'Em7b5 / A7b9', 'D Minor의 ii7b5→V7. D를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Em7b5)'),
(13116, 131, 16, 'A2', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(13117, 131, 17, 'B', 'F Major', 'Gm7', 'F Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Gm7)'),
(13118, 131, 18, 'B', 'F Major', 'Gm7', 'F Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Gm7)'),
(13119, 131, 19, 'B', 'F Major', 'C7', 'F Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (C7)'),
(13120, 131, 20, 'B', 'F Major', 'C7', 'F Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (C7)'),
(13121, 131, 21, 'B', 'D Minor', 'Fmaj7', 'D Minor의 bIIImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(13122, 131, 22, 'B', 'D Minor', 'Fmaj7', 'D Minor의 bIIImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(13123, 131, 23, 'B', 'D Minor', 'Bbm7 / Eb7', 'D Minor의 bvi7→bII7, ii–V(2-5) 진행. Ab 코드를 향하는 흐름으로, Eb7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Bbm7)'),
(13124, 131, 24, 'B', 'D Minor', 'A7b9', 'D Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (A7b9)'),
(13125, 131, 25, 'A3', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(13126, 131, 26, 'A3', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(13127, 131, 27, 'A3', 'D Minor', 'Bbm7 / Eb7', 'D Minor의 bvi7→bII7, ii–V(2-5) 진행. Ab 코드를 향하는 흐름으로, Eb7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Bbm7)'),
(13128, 131, 28, 'A3', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(13129, 131, 29, 'A3', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(13130, 131, 30, 'A3', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(13131, 131, 31, 'A3', 'D Minor', 'Em7b5 / A7b9', 'D Minor의 ii7b5→V7. D를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Em7b5)'),
(13132, 131, 32, 'A3', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(13101, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13102, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13103, 0.00, 2.00, 'Bbm7', 'Bb', 'm7', 'bvi7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(13103, 2.00, 2.00, 'Eb7', 'Eb', '7', 'bII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(13104, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13105, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13106, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13107, 0.00, 2.00, 'Em7b5', 'E', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(13107, 2.00, 2.00, 'A7b9', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(13108, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13109, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13110, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13111, 0.00, 2.00, 'Bbm7', 'Bb', 'm7', 'bvi7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(13111, 2.00, 2.00, 'Eb7', 'Eb', '7', 'bII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(13112, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13113, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13114, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13115, 0.00, 2.00, 'Em7b5', 'E', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(13115, 2.00, 2.00, 'A7b9', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(13116, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13117, 0.00, 4.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(13118, 0.00, 4.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(13119, 0.00, 4.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(13120, 0.00, 4.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(13121, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'bIIImaj7', '컬러 코드', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(13122, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'bIIImaj7', '컬러 코드', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(13123, 0.00, 2.00, 'Bbm7', 'Bb', 'm7', 'bvi7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(13123, 2.00, 2.00, 'Eb7', 'Eb', '7', 'bII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(13124, 0.00, 4.00, 'A7b9', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(13125, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13126, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13127, 0.00, 2.00, 'Bbm7', 'Bb', 'm7', 'bvi7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(13127, 2.00, 2.00, 'Eb7', 'Eb', '7', 'bII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(13128, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13129, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13130, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13131, 0.00, 2.00, 'Em7b5', 'E', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(13131, 2.00, 2.00, 'A7b9', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(13132, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C');

-- ---------------------------------------------------------------------
-- Have You Met Miss Jones? (have-you-met-miss-jones)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(132, 'have-you-met-miss-jones', 'Have You Met Miss Jones?', 'Richard Rodgers', 'Lorenz Hart', 'F Major', 150, '4/4', '32마디 AABA', '중급', 'jazz standard, swing, modulation, F major', '1937년 뮤지컬 《I''d Rather Be Right》의 곡. A는 Fmaj7과 Gm7–C7의 단순한 ii–V이고, 브리지가 G→Gb 장조를 장3도 간격으로 도는 것으로 유명합니다. 그 브리지 때문에 《Giant Steps》의 선조로 자주 언급됩니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(132, 'A1', 'A1', 1, 8, 'F Major', 'Fmaj7과 Gm7–C7로 도는 8마디.', 1),
(132, 'A2', 'A2', 9, 16, 'F Major', 'Bb7을 거쳐 F로 돌아오는 두 번째 A.', 2),
(132, 'B', 'B', 17, 24, 'G / Gb → F', 'Am7–D7–Gmaj7과 Abm7–Db7–Gbmaj7로 장3도 전조하는 브리지.', 3),
(132, 'A3', 'A3', 25, 32, 'F Major', 'A1을 다시 연주하고 Fmaj7로 마무리.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(13201, 132, 1, 'A1', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(13202, 132, 2, 'A1', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(13203, 132, 3, 'A1', 'F Major', 'Gm7 / C7', 'F Major의 ii7→V7, 기본 ii–V. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(13204, 132, 4, 'A1', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(13205, 132, 5, 'A1', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(13206, 132, 6, 'A1', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(13207, 132, 7, 'A1', 'F Major', 'Gm7 / C7', 'F Major의 ii7→V7, 기본 ii–V. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(13208, 132, 8, 'A1', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(13209, 132, 9, 'A2', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(13210, 132, 10, 'A2', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(13211, 132, 11, 'A2', 'F Major', 'Bb7', 'F Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(13212, 132, 12, 'A2', 'F Major', 'Bb7', 'F Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(13213, 132, 13, 'A2', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(13214, 132, 14, 'A2', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(13215, 132, 15, 'A2', 'F Major', 'Gm7 / C7', 'F Major의 ii7→V7, 기본 ii–V. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(13216, 132, 16, 'A2', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(13217, 132, 17, 'B', 'G Major', 'Am7 / D7', 'G Major의 ii7→V7, 기본 ii–V. 다음 G 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)'),
(13218, 132, 18, 'B', 'G Major', 'Gmaj7', 'G Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gmaj7)'),
(13219, 132, 19, 'B', 'G Major', 'Am7 / D7', 'G Major의 ii7→V7, 기본 ii–V. 다음 G 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)'),
(13220, 132, 20, 'B', 'G Major', 'Gmaj7', 'G Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gmaj7)'),
(13221, 132, 21, 'B', 'Gb Major', 'Abm7 / Db7', 'Gb Major의 ii7→V7, 기본 ii–V. 다음 Gb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Abm7)'),
(13222, 132, 22, 'B', 'Gb Major', 'Gbmaj7', 'Gb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gbmaj7)'),
(13223, 132, 23, 'B', 'Gb Major', 'Abm7 / Db7', 'Gb Major의 ii7→V7, 기본 ii–V. 다음 Gb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Abm7)'),
(13224, 132, 24, 'B', 'Gb Major', 'Gbmaj7', 'Gb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gbmaj7)'),
(13225, 132, 25, 'A3', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(13226, 132, 26, 'A3', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(13227, 132, 27, 'A3', 'F Major', 'Gm7 / C7', 'F Major의 ii7→V7, 기본 ii–V. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(13228, 132, 28, 'A3', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(13229, 132, 29, 'A3', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(13230, 132, 30, 'A3', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(13231, 132, 31, 'A3', 'F Major', 'Gm7 / C7', 'F Major의 ii7→V7, 기본 ii–V. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(13232, 132, 32, 'A3', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(13201, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(13202, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(13203, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(13203, 2.00, 2.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(13204, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(13205, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(13206, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(13207, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(13207, 2.00, 2.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(13208, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(13209, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(13210, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(13211, 0.00, 4.00, 'Bb7', 'Bb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(13212, 0.00, 4.00, 'Bb7', 'Bb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(13213, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(13214, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(13215, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(13215, 2.00, 2.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(13216, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(13217, 0.00, 2.00, 'Am7', 'A', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13217, 2.00, 2.00, 'D7', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(13218, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#'),
(13219, 0.00, 2.00, 'Am7', 'A', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13219, 2.00, 2.00, 'D7', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(13220, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#'),
(13221, 0.00, 2.00, 'Abm7', 'Ab', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(13221, 2.00, 2.00, 'Db7', 'Db', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(13222, 0.00, 4.00, 'Gbmaj7', 'Gb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'Bb / F', 'Gb, Ab, Bb, Cb, Db, Eb, F'),
(13223, 0.00, 2.00, 'Abm7', 'Ab', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(13223, 2.00, 2.00, 'Db7', 'Db', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(13224, 0.00, 4.00, 'Gbmaj7', 'Gb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'Bb / F', 'Gb, Ab, Bb, Cb, Db, Eb, F'),
(13225, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(13226, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(13227, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(13227, 2.00, 2.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(13228, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(13229, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(13230, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(13231, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(13231, 2.00, 2.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(13232, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E');

-- ---------------------------------------------------------------------
-- Just Friends (just-friends)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(133, 'just-friends', 'Just Friends', 'John Klenner', 'Sam M. Lewis', 'G Major', 140, '4/4', '32마디 ABAC', '중급', 'jazz standard, swing, modulation, G major', '1931년 John Klenner와 Sam M. Lewis의 곡. Gmaj7–Gm6–Dm7–G7–Cmaj7로 IV까지 내려갔다가 Cm7–F7–Bbmaj7로 반음 위 Bb를 스치는 32마디 ABAC입니다. 발라드로도 스윙으로도 연주됩니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(133, 'A1', 'A1', 1, 8, 'G Major', 'Gmaj7–Gm6–Dm7–G7–Cmaj7로 도는 8마디.', 1),
(133, 'B', 'B', 9, 16, 'Bb → G Major', 'Cm7–F7–Bbmaj7로 Bb를 거쳐 Am7–D7–Gmaj7로 돌아오는 8마디.', 2),
(133, 'A2', 'A2', 17, 24, 'G Major', 'A1을 다시 연주하고 D7로 다음 섹션을 준비.', 3),
(133, 'C', 'C', 25, 32, 'Bb → G Major', 'Cm7–F7–Bbmaj7과 Am7–D7을 거쳐 Gmaj7로 마무리.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(13301, 133, 1, 'A1', 'G Major', 'Gmaj7', 'G Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gmaj7)'),
(13302, 133, 2, 'A1', 'G Major', 'Gmaj7', 'G Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gmaj7)'),
(13303, 133, 3, 'A1', 'G Major', 'Gm6', 'G Major의 i6(마이너 6th).', '4번줄 루트 (Gm6)'),
(13304, 133, 4, 'A1', 'G Major', 'Gm6', 'G Major의 i6(마이너 6th).', '4번줄 루트 (Gm6)'),
(13305, 133, 5, 'A1', 'G Major', 'Dm7', 'G Major의 v7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(13306, 133, 6, 'A1', 'G Major', 'G7', 'G Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (G7)'),
(13307, 133, 7, 'A1', 'G Major', 'Cmaj7', 'G Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(13308, 133, 8, 'A1', 'G Major', 'Cmaj7', 'G Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(13309, 133, 9, 'B', 'Bb Major', 'Cm7', 'Bb Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Cm7)'),
(13310, 133, 10, 'B', 'Bb Major', 'F7', 'Bb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (F7)'),
(13311, 133, 11, 'B', 'Bb Major', 'Bbmaj7', 'Bb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Bbmaj7)'),
(13312, 133, 12, 'B', 'Bb Major', 'Bbmaj7', 'Bb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Bbmaj7)'),
(13313, 133, 13, 'B', 'G Major', 'Am7', 'G Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Am7)'),
(13314, 133, 14, 'B', 'G Major', 'D7', 'G Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (D7)'),
(13315, 133, 15, 'B', 'G Major', 'Gmaj7', 'G Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gmaj7)'),
(13316, 133, 16, 'B', 'G Major', 'D7', 'G Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (D7)'),
(13317, 133, 17, 'A2', 'G Major', 'Gmaj7', 'G Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gmaj7)'),
(13318, 133, 18, 'A2', 'G Major', 'Gmaj7', 'G Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gmaj7)'),
(13319, 133, 19, 'A2', 'G Major', 'Gm6', 'G Major의 i6(마이너 6th).', '4번줄 루트 (Gm6)'),
(13320, 133, 20, 'A2', 'G Major', 'Gm6', 'G Major의 i6(마이너 6th).', '4번줄 루트 (Gm6)'),
(13321, 133, 21, 'A2', 'G Major', 'Dm7', 'G Major의 v7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(13322, 133, 22, 'A2', 'G Major', 'G7', 'G Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (G7)'),
(13323, 133, 23, 'A2', 'G Major', 'Cmaj7', 'G Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(13324, 133, 24, 'A2', 'G Major', 'Cmaj7', 'G Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(13325, 133, 25, 'C', 'Bb Major', 'Cm7', 'Bb Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Cm7)'),
(13326, 133, 26, 'C', 'Bb Major', 'F7', 'Bb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (F7)'),
(13327, 133, 27, 'C', 'Bb Major', 'Bbmaj7', 'Bb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Bbmaj7)'),
(13328, 133, 28, 'C', 'Bb Major', 'Bbmaj7', 'Bb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Bbmaj7)'),
(13329, 133, 29, 'C', 'G Major', 'Am7', 'G Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Am7)'),
(13330, 133, 30, 'C', 'G Major', 'D7', 'G Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (D7)'),
(13331, 133, 31, 'C', 'G Major', 'Gmaj7', 'G Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gmaj7)'),
(13332, 133, 32, 'C', 'G Major', 'Gmaj7', 'G Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gmaj7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(13301, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#'),
(13302, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#'),
(13303, 0.00, 4.00, 'Gm6', 'G', 'm6', 'i6', '토닉', 'Dorian', 'Dorian / Melodic Minor', 'Bb / E', 'G, A, Bb, C, D, E, F'),
(13304, 0.00, 4.00, 'Gm6', 'G', 'm6', 'i6', '토닉', 'Dorian', 'Dorian / Melodic Minor', 'Bb / E', 'G, A, Bb, C, D, E, F'),
(13305, 0.00, 4.00, 'Dm7', 'D', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13306, 0.00, 4.00, 'G7', 'G', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(13307, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(13308, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(13309, 0.00, 4.00, 'Cm7', 'C', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(13310, 0.00, 4.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(13311, 0.00, 4.00, 'Bbmaj7', 'Bb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(13312, 0.00, 4.00, 'Bbmaj7', 'Bb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(13313, 0.00, 4.00, 'Am7', 'A', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13314, 0.00, 4.00, 'D7', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(13315, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#'),
(13316, 0.00, 4.00, 'D7', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(13317, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#'),
(13318, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#'),
(13319, 0.00, 4.00, 'Gm6', 'G', 'm6', 'i6', '토닉', 'Dorian', 'Dorian / Melodic Minor', 'Bb / E', 'G, A, Bb, C, D, E, F'),
(13320, 0.00, 4.00, 'Gm6', 'G', 'm6', 'i6', '토닉', 'Dorian', 'Dorian / Melodic Minor', 'Bb / E', 'G, A, Bb, C, D, E, F'),
(13321, 0.00, 4.00, 'Dm7', 'D', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13322, 0.00, 4.00, 'G7', 'G', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(13323, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(13324, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(13325, 0.00, 4.00, 'Cm7', 'C', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(13326, 0.00, 4.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(13327, 0.00, 4.00, 'Bbmaj7', 'Bb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(13328, 0.00, 4.00, 'Bbmaj7', 'Bb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(13329, 0.00, 4.00, 'Am7', 'A', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13330, 0.00, 4.00, 'D7', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(13331, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#'),
(13332, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#');

-- ---------------------------------------------------------------------
-- My Funny Valentine (my-funny-valentine)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(134, 'my-funny-valentine', 'My Funny Valentine', 'Richard Rodgers', 'Lorenz Hart', 'C Minor', 70, '4/4', '32마디 AABA', '중급', 'jazz standard, ballad, minor, C minor', '1937년 뮤지컬 《Babes in Arms》의 발라드. Cm7–Cm6–Abmaj7–Fm7–Dm7b5–G7b9로 C단조를 천천히 도는 A와, Fm7–Bbm7–Ebmaj7–Abmaj7로 IV 쪽을 크게 여는 브리지가 대비를 만듭니다. 아주 느린 템포로 화성 울림을 듣기 좋습니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(134, 'A1', 'A1', 1, 8, 'C Minor', 'Cm7–Cm6–Abmaj7–Fm7–Dm7b5–G7b9의 8마디.', 1),
(134, 'A2', 'A2', 9, 16, 'C Minor', 'A1 반복.', 2),
(134, 'B', 'B', 17, 24, 'Eb Major → C Minor', 'Fm7–Bbm7–Ebmaj7–Abmaj7로 밝아졌다가 Dm7b5–G7b9로 Cm7을 준비하는 브리지.', 3),
(134, 'A3', 'A3', 25, 32, 'C Minor', 'A1을 다시 연주하고 Cm7로 마무리.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(13401, 134, 1, 'A1', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(13402, 134, 2, 'A1', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(13403, 134, 3, 'A1', 'C Minor', 'Cm6', 'C Minor의 i6(마이너 6th).', '4번줄 루트 (Cm6)'),
(13404, 134, 4, 'A1', 'C Minor', 'Cm6', 'C Minor의 i6(마이너 6th).', '4번줄 루트 (Cm6)'),
(13405, 134, 5, 'A1', 'C Minor', 'Abmaj7', 'C Minor의 bVImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Abmaj7)'),
(13406, 134, 6, 'A1', 'C Minor', 'Fm7', 'C Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(13407, 134, 7, 'A1', 'C Minor', 'Dm7b5 / G7b9', 'C Minor의 ii7b5→V7. C를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Dm7b5)'),
(13408, 134, 8, 'A1', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(13409, 134, 9, 'A2', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(13410, 134, 10, 'A2', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(13411, 134, 11, 'A2', 'C Minor', 'Cm6', 'C Minor의 i6(마이너 6th).', '4번줄 루트 (Cm6)'),
(13412, 134, 12, 'A2', 'C Minor', 'Cm6', 'C Minor의 i6(마이너 6th).', '4번줄 루트 (Cm6)'),
(13413, 134, 13, 'A2', 'C Minor', 'Abmaj7', 'C Minor의 bVImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Abmaj7)'),
(13414, 134, 14, 'A2', 'C Minor', 'Fm7', 'C Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(13415, 134, 15, 'A2', 'C Minor', 'Dm7b5 / G7b9', 'C Minor의 ii7b5→V7. C를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Dm7b5)'),
(13416, 134, 16, 'A2', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(13417, 134, 17, 'B', 'Eb Major', 'Fm7', 'Eb Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Fm7)'),
(13418, 134, 18, 'B', 'Eb Major', 'Bbm7', 'Eb Major의 v7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Bbm7)'),
(13419, 134, 19, 'B', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(13420, 134, 20, 'B', 'Eb Major', 'Abmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Abmaj7)'),
(13421, 134, 21, 'B', 'C Minor', 'Dm7b5', 'C Minor의 ii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Dm7b5)'),
(13422, 134, 22, 'B', 'C Minor', 'G7b9', 'C Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (G7b9)'),
(13423, 134, 23, 'B', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(13424, 134, 24, 'B', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(13425, 134, 25, 'A3', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(13426, 134, 26, 'A3', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(13427, 134, 27, 'A3', 'C Minor', 'Cm6', 'C Minor의 i6(마이너 6th).', '4번줄 루트 (Cm6)'),
(13428, 134, 28, 'A3', 'C Minor', 'Cm6', 'C Minor의 i6(마이너 6th).', '4번줄 루트 (Cm6)'),
(13429, 134, 29, 'A3', 'C Minor', 'Abmaj7', 'C Minor의 bVImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Abmaj7)'),
(13430, 134, 30, 'A3', 'C Minor', 'Fm7', 'C Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(13431, 134, 31, 'A3', 'C Minor', 'Dm7b5 / G7b9', 'C Minor의 ii7b5→V7. C를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Dm7b5)'),
(13432, 134, 32, 'A3', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(13401, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(13402, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(13403, 0.00, 4.00, 'Cm6', 'C', 'm6', 'i6', '토닉', 'Dorian', 'Dorian / Melodic Minor', 'Eb / A', 'C, D, Eb, F, G, A, Bb'),
(13404, 0.00, 4.00, 'Cm6', 'C', 'm6', 'i6', '토닉', 'Dorian', 'Dorian / Melodic Minor', 'Eb / A', 'C, D, Eb, F, G, A, Bb'),
(13405, 0.00, 4.00, 'Abmaj7', 'Ab', 'maj7', 'bVImaj7', '컬러 코드', 'Ionian', 'Lydian', 'C / G', 'Ab, Bb, C, Db, Eb, F, G'),
(13406, 0.00, 4.00, 'Fm7', 'F', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(13407, 0.00, 2.00, 'Dm7b5', 'D', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'F / C', 'D, Eb, F, G, Ab, Bb, C'),
(13407, 2.00, 2.00, 'G7b9', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(13408, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(13409, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(13410, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(13411, 0.00, 4.00, 'Cm6', 'C', 'm6', 'i6', '토닉', 'Dorian', 'Dorian / Melodic Minor', 'Eb / A', 'C, D, Eb, F, G, A, Bb'),
(13412, 0.00, 4.00, 'Cm6', 'C', 'm6', 'i6', '토닉', 'Dorian', 'Dorian / Melodic Minor', 'Eb / A', 'C, D, Eb, F, G, A, Bb'),
(13413, 0.00, 4.00, 'Abmaj7', 'Ab', 'maj7', 'bVImaj7', '컬러 코드', 'Ionian', 'Lydian', 'C / G', 'Ab, Bb, C, Db, Eb, F, G'),
(13414, 0.00, 4.00, 'Fm7', 'F', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(13415, 0.00, 2.00, 'Dm7b5', 'D', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'F / C', 'D, Eb, F, G, Ab, Bb, C'),
(13415, 2.00, 2.00, 'G7b9', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(13416, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(13417, 0.00, 4.00, 'Fm7', 'F', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(13418, 0.00, 4.00, 'Bbm7', 'Bb', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(13419, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(13420, 0.00, 4.00, 'Abmaj7', 'Ab', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'C / G', 'Ab, Bb, C, Db, Eb, F, G'),
(13421, 0.00, 4.00, 'Dm7b5', 'D', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'F / C', 'D, Eb, F, G, Ab, Bb, C'),
(13422, 0.00, 4.00, 'G7b9', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(13423, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(13424, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(13425, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(13426, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(13427, 0.00, 4.00, 'Cm6', 'C', 'm6', 'i6', '토닉', 'Dorian', 'Dorian / Melodic Minor', 'Eb / A', 'C, D, Eb, F, G, A, Bb'),
(13428, 0.00, 4.00, 'Cm6', 'C', 'm6', 'i6', '토닉', 'Dorian', 'Dorian / Melodic Minor', 'Eb / A', 'C, D, Eb, F, G, A, Bb'),
(13429, 0.00, 4.00, 'Abmaj7', 'Ab', 'maj7', 'bVImaj7', '컬러 코드', 'Ionian', 'Lydian', 'C / G', 'Ab, Bb, C, Db, Eb, F, G'),
(13430, 0.00, 4.00, 'Fm7', 'F', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(13431, 0.00, 2.00, 'Dm7b5', 'D', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'F / C', 'D, Eb, F, G, Ab, Bb, C'),
(13431, 2.00, 2.00, 'G7b9', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(13432, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb');

-- ---------------------------------------------------------------------
-- Four (four)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(135, 'four', 'Four', 'Miles Davis', '', 'Eb Major', 200, '4/4', '32마디 A–B–A–C', '중급', 'jazz standard, bebop, ii-V, Eb major', '1954년 Miles Davis가 자신의 콰르텟 앨범에 처음 담은 업템포 스윙. Ebmaj7이 두 마디 간 뒤 Ebm7–Ab7(Ab 키의 ii–V)로 잠깐 그늘지고 Abm7–Db7(백도어 ii–V)로 Eb에 돌아오는 8마디가 A입니다. 브리지의 F#m7–B7은 반음 위 E 키를 스치듯 다녀오는 색채 변화입니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(135, 'A1', 'A1', 1, 8, 'Eb Major', '', 1),
(135, 'B', 'B', 9, 16, 'Eb Major', 'Ebmaj7/G–F#m7–B7–Fm7–Bb7을 두 번. F#m7–B7이 반음 위 E 키의 ii–V로 반짝 지나갑니다.', 2),
(135, 'A2', 'A2', 17, 24, 'Eb Major', '', 3),
(135, 'C', 'C', 25, 32, 'Eb Major', '브리지를 다시 가되 마지막 두 마디에 Gm7–Gbm7–Fm7–Bb7 반음 하행으로 Eb에 착지.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(13501, 135, 1, 'A1', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(13502, 135, 2, 'A1', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(13503, 135, 3, 'A1', 'Eb Major', 'Ebm7', 'Eb Major의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Ebm7)'),
(13504, 135, 4, 'A1', 'Eb Major', 'Ab7', 'Eb Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Ab7)'),
(13505, 135, 5, 'A1', 'F Minor', 'Fm7', 'F Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(13506, 135, 6, 'A1', 'F Minor', 'Fm7', 'F Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(13507, 135, 7, 'A1', 'F Minor', 'Abm7', 'F Minor의 biii7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Abm7)'),
(13508, 135, 8, 'A1', 'F Minor', 'Db7', 'F Minor의 bVI7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Db7)'),
(13509, 135, 9, 'B', 'Eb Major', 'Ebmaj7/G', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7/G)'),
(13510, 135, 10, 'B', 'Eb Major', 'F#m7 / B7', 'Eb Major의 biii7→bVI7, ii–V(2-5) 진행. E 코드를 향하는 흐름으로, B7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (F#m7)'),
(13511, 135, 11, 'B', 'Eb Major', 'Fm7', 'Eb Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Fm7)'),
(13512, 135, 12, 'B', 'Eb Major', 'Bb7', 'Eb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Bb7)'),
(13513, 135, 13, 'B', 'Eb Major', 'Ebmaj7/G', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7/G)'),
(13514, 135, 14, 'B', 'Eb Major', 'F#m7 / B7', 'Eb Major의 biii7→bVI7, ii–V(2-5) 진행. E 코드를 향하는 흐름으로, B7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (F#m7)'),
(13515, 135, 15, 'B', 'Eb Major', 'Fm7', 'Eb Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Fm7)'),
(13516, 135, 16, 'B', 'Eb Major', 'Bb7', 'Eb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Bb7)'),
(13517, 135, 17, 'A2', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(13518, 135, 18, 'A2', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(13519, 135, 19, 'A2', 'Eb Major', 'Ebm7', 'Eb Major의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Ebm7)'),
(13520, 135, 20, 'A2', 'Eb Major', 'Ab7', 'Eb Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Ab7)'),
(13521, 135, 21, 'A2', 'F Minor', 'Fm7', 'F Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(13522, 135, 22, 'A2', 'F Minor', 'Fm7', 'F Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(13523, 135, 23, 'A2', 'F Minor', 'Abm7', 'F Minor의 biii7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Abm7)'),
(13524, 135, 24, 'A2', 'F Minor', 'Db7', 'F Minor의 bVI7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Db7)'),
(13525, 135, 25, 'C', 'Eb Major', 'Ebmaj7/G', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7/G)'),
(13526, 135, 26, 'C', 'Eb Major', 'F#m7 / B7', 'Eb Major의 biii7→bVI7, ii–V(2-5) 진행. E 코드를 향하는 흐름으로, B7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (F#m7)'),
(13527, 135, 27, 'C', 'Eb Major', 'Fm7', 'Eb Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Fm7)'),
(13528, 135, 28, 'C', 'Eb Major', 'Bb7', 'Eb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Bb7)'),
(13529, 135, 29, 'C', 'Eb Major', 'Gm7 / Gbm7', 'Eb Major의 iii7(토닉 대리) → biii7(컬러 코드). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Gm7)'),
(13530, 135, 30, 'C', 'Eb Major', 'Fm7 / Bb7', 'Eb Major의 ii7→V7, 기본 ii–V. 다음 Eb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Fm7)'),
(13531, 135, 31, 'C', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(13532, 135, 32, 'C', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(13501, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(13502, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(13503, 0.00, 4.00, 'Ebm7', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(13504, 0.00, 4.00, 'Ab7', 'Ab', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(13505, 0.00, 4.00, 'Fm7', 'F', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(13506, 0.00, 4.00, 'Fm7', 'F', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(13507, 0.00, 4.00, 'Abm7', 'Ab', 'm7', 'biii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(13508, 0.00, 4.00, 'Db7', 'Db', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(13509, 0.00, 4.00, 'Ebmaj7/G', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(13510, 0.00, 2.00, 'F#m7', 'F#', 'm7', 'biii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'A / E', 'F#, G#, A, B, C#, D#, E'),
(13510, 2.00, 2.00, 'B7', 'B', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D# / A', 'B, C#, D#, E, F#, G#, A'),
(13511, 0.00, 4.00, 'Fm7', 'F', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(13512, 0.00, 4.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(13513, 0.00, 4.00, 'Ebmaj7/G', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(13514, 0.00, 2.00, 'F#m7', 'F#', 'm7', 'biii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'A / E', 'F#, G#, A, B, C#, D#, E'),
(13514, 2.00, 2.00, 'B7', 'B', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D# / A', 'B, C#, D#, E, F#, G#, A'),
(13515, 0.00, 4.00, 'Fm7', 'F', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(13516, 0.00, 4.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(13517, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(13518, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(13519, 0.00, 4.00, 'Ebm7', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(13520, 0.00, 4.00, 'Ab7', 'Ab', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(13521, 0.00, 4.00, 'Fm7', 'F', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(13522, 0.00, 4.00, 'Fm7', 'F', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(13523, 0.00, 4.00, 'Abm7', 'Ab', 'm7', 'biii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(13524, 0.00, 4.00, 'Db7', 'Db', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(13525, 0.00, 4.00, 'Ebmaj7/G', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(13526, 0.00, 2.00, 'F#m7', 'F#', 'm7', 'biii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'A / E', 'F#, G#, A, B, C#, D#, E'),
(13526, 2.00, 2.00, 'B7', 'B', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D# / A', 'B, C#, D#, E, F#, G#, A'),
(13527, 0.00, 4.00, 'Fm7', 'F', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(13528, 0.00, 4.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(13529, 0.00, 2.00, 'Gm7', 'G', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(13529, 2.00, 2.00, 'Gbm7', 'Gb', 'm7', 'biii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bbb / Fb', 'Gb, Ab, Bbb, Cb, Db, Eb, Fb'),
(13530, 0.00, 2.00, 'Fm7', 'F', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(13530, 2.00, 2.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(13531, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(13532, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D');

-- ---------------------------------------------------------------------
-- Donna Lee (donna-lee)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(136, 'donna-lee', 'Donna Lee', 'Charlie Parker', '', 'Ab Major', 220, '4/4', '32마디 A–B', '고급', 'jazz standard, bebop, Indiana changes, Ab major', '1947년 Charlie Parker와 Miles Davis가 함께 만든 비밥의 교과서. 인디애나(Back Home Again in Indiana)의 코드를 바탕으로 하며 Ab의 I–VI7–II7 진행과 Bbm7–Eb7으로 미끄러지는 8마디가 계속 반복됩니다. 브리지는 Fm 위에서 C7b9가 세 번 맴도는 단조 구간입니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(136, 'A1', 'A1', 1, 16, 'Ab Major', '', 1),
(136, 'B', 'B', 17, 32, 'F Minor', 'Fm–C7b9가 세 번 반복되고 Bdim7–Cm7–F7로 이어지는 단조 브리지. 반음 해결을 귀로 익히세요.', 2);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(13601, 136, 1, 'A1', 'Eb Major', 'Abmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Abmaj7)'),
(13602, 136, 2, 'A1', 'Eb Major', 'F7', 'Eb Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (F7)'),
(13603, 136, 3, 'A1', 'Eb Major', 'Bb7', 'Eb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Bb7)'),
(13604, 136, 4, 'A1', 'Eb Major', 'Bb7', 'Eb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Bb7)'),
(13605, 136, 5, 'A1', 'Ab Major', 'Bbm7', 'Ab Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Bbm7)'),
(13606, 136, 6, 'A1', 'Ab Major', 'Eb7', 'Ab Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Eb7)'),
(13607, 136, 7, 'A1', 'Ab Major', 'Abmaj7', 'Ab Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Abmaj7)'),
(13608, 136, 8, 'A1', 'Ab Major', 'Ebm7 / Ab7', 'Ab Major의 v7→I7, ii–V(2-5) 진행. 다음 Db 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Ebm7)'),
(13609, 136, 9, 'A1', 'Db Major', 'Dbmaj7', 'Db Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Dbmaj7)'),
(13610, 136, 10, 'A1', 'Db Major', 'Gb7', 'Db Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Gb7)'),
(13611, 136, 11, 'A1', 'Db Major', 'Abmaj7', 'Db Major의 Vmaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Abmaj7)'),
(13612, 136, 12, 'A1', 'Db Major', 'F7', 'Db Major의 III7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (F7)'),
(13613, 136, 13, 'A1', 'Ab Major', 'Bb7', 'Ab Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(13614, 136, 14, 'A1', 'Ab Major', 'Bb7', 'Ab Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(13615, 136, 15, 'A1', 'Ab Major', 'Bbm7', 'Ab Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Bbm7)'),
(13616, 136, 16, 'A1', 'Ab Major', 'Eb7', 'Ab Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Eb7)'),
(13617, 136, 17, 'B', 'Eb Major', 'Abmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Abmaj7)'),
(13618, 136, 18, 'B', 'Eb Major', 'F7', 'Eb Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (F7)'),
(13619, 136, 19, 'B', 'Eb Major', 'Bb7', 'Eb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Bb7)'),
(13620, 136, 20, 'B', 'Eb Major', 'Bb7', 'Eb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Bb7)'),
(13621, 136, 21, 'B', 'F Minor', 'Gm7b5', 'F Minor의 ii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Gm7b5)'),
(13622, 136, 22, 'B', 'F Minor', 'C7b9', 'F Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (C7b9)'),
(13623, 136, 23, 'B', 'F Minor', 'Fm', 'F Minor의 i(마이너 트라이어드).', '4번줄 루트 (Fm)'),
(13624, 136, 24, 'B', 'F Minor', 'C7b9', 'F Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (C7b9)'),
(13625, 136, 25, 'B', 'F Minor', 'Fm', 'F Minor의 i(마이너 트라이어드).', '4번줄 루트 (Fm)'),
(13626, 136, 26, 'B', 'F Minor', 'C7b9', 'F Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (C7b9)'),
(13627, 136, 27, 'B', 'F Minor', 'Fm', 'F Minor의 i(마이너 트라이어드).', '4번줄 루트 (Fm)'),
(13628, 136, 28, 'B', 'F Minor', 'Bdim7', 'F Minor의 #iv°7(패싱 디미니시드). 근음 없는 도미넌트 7(b9)처럼 다음 코드로 해결됩니다.', '4번줄 루트 (Bdim7)'),
(13629, 136, 29, 'B', 'Ab Major', 'Cm7 / F7', 'Ab Major의 iii7→VI7, 기본 ii–V. 다음 Bb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(13630, 136, 30, 'B', 'Ab Major', 'Bbm7 / Eb7', 'Ab Major의 ii7→V7, 기본 ii–V. 다음 Ab 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Bbm7)'),
(13631, 136, 31, 'B', 'Ab Major', 'Abmaj7', 'Ab Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Abmaj7)'),
(13632, 136, 32, 'B', 'Ab Major', 'Bbm7 / Eb7', 'Ab Major의 ii7→V7, 기본 ii–V. Ab 코드를 향하는 흐름으로, Eb7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Bbm7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(13601, 0.00, 4.00, 'Abmaj7', 'Ab', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'C / G', 'Ab, Bb, C, Db, Eb, F, G'),
(13602, 0.00, 4.00, 'F7', 'F', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(13603, 0.00, 4.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(13604, 0.00, 4.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(13605, 0.00, 4.00, 'Bbm7', 'Bb', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(13606, 0.00, 4.00, 'Eb7', 'Eb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(13607, 0.00, 4.00, 'Abmaj7', 'Ab', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'C / G', 'Ab, Bb, C, Db, Eb, F, G'),
(13608, 0.00, 2.00, 'Ebm7', 'Eb', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(13608, 2.00, 2.00, 'Ab7', 'Ab', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(13609, 0.00, 4.00, 'Dbmaj7', 'Db', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F / C', 'Db, Eb, F, Gb, Ab, Bb, C'),
(13610, 0.00, 4.00, 'Gb7', 'Gb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'Bb / Fb', 'Gb, Ab, Bb, Cb, Db, Eb, Fb'),
(13611, 0.00, 4.00, 'Abmaj7', 'Ab', 'maj7', 'Vmaj7', '도미넌트', 'Ionian', 'Lydian', 'C / G', 'Ab, Bb, C, Db, Eb, F, G'),
(13612, 0.00, 4.00, 'F7', 'F', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(13613, 0.00, 4.00, 'Bb7', 'Bb', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(13614, 0.00, 4.00, 'Bb7', 'Bb', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(13615, 0.00, 4.00, 'Bbm7', 'Bb', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(13616, 0.00, 4.00, 'Eb7', 'Eb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(13617, 0.00, 4.00, 'Abmaj7', 'Ab', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'C / G', 'Ab, Bb, C, Db, Eb, F, G'),
(13618, 0.00, 4.00, 'F7', 'F', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(13619, 0.00, 4.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(13620, 0.00, 4.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(13621, 0.00, 4.00, 'Gm7b5', 'G', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'Bb / F', 'G, Ab, Bb, C, Db, Eb, F'),
(13622, 0.00, 4.00, 'C7b9', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(13623, 0.00, 4.00, 'Fm', 'F', 'm', 'i', '토닉', 'Aeolian', 'Aeolian / Minor Pentatonic', 'Ab / C', 'F, G, Ab, Bb, C, Db, Eb'),
(13624, 0.00, 4.00, 'C7b9', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(13625, 0.00, 4.00, 'Fm', 'F', 'm', 'i', '토닉', 'Aeolian', 'Aeolian / Minor Pentatonic', 'Ab / C', 'F, G, Ab, Bb, C, Db, Eb'),
(13626, 0.00, 4.00, 'C7b9', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(13627, 0.00, 4.00, 'Fm', 'F', 'm', 'i', '토닉', 'Aeolian', 'Aeolian / Minor Pentatonic', 'Ab / C', 'F, G, Ab, Bb, C, Db, Eb'),
(13628, 0.00, 4.00, 'Bdim7', 'B', 'dim7', '#iv°7', '컬러 코드', 'Whole-Half Diminished', 'Half-Whole Diminished', 'D / Ab', 'B, C#, D, E, F, G, G#, A#'),
(13629, 0.00, 2.00, 'Cm7', 'C', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(13629, 2.00, 2.00, 'F7', 'F', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(13630, 0.00, 2.00, 'Bbm7', 'Bb', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(13630, 2.00, 2.00, 'Eb7', 'Eb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(13631, 0.00, 4.00, 'Abmaj7', 'Ab', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'C / G', 'Ab, Bb, C, Db, Eb, F, G'),
(13632, 0.00, 2.00, 'Bbm7', 'Bb', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(13632, 2.00, 2.00, 'Eb7', 'Eb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db');

-- ---------------------------------------------------------------------
-- Ornithology (ornithology)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(137, 'ornithology', 'Ornithology', 'Charlie Parker', '', 'G Major', 196, '4/4', '32마디 A–B–A–C', '고급', 'jazz standard, bebop, How High the Moon, G major', '1946년 Charlie Parker가 How High the Moon의 코드 위에 새 멜로디를 얹은 비밥 표준곡. Gmaj7–Gm7–C7–Fmaj7–Fm7–Bb7로 4도씩 내려가는 8마디와 Eb7–Am7b5–D7b9–Gm7의 단조 ii–V가 번갈아 나옵니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(137, 'A1', 'A1', 1, 8, 'G Major', '', 1),
(137, 'B', 'B', 9, 16, 'G Minor', 'Eb7–Am7b5–D7b9–Gm7–Am7b5–D7b9–Bm7–Em7–Am7–D7. G로 향하는 단조 ii–V가 두 번 겹칩니다.', 2),
(137, 'A2', 'A2', 17, 24, 'G Major', '', 3),
(137, 'C', 'C', 25, 32, 'G Major', 'Eb7–Am7b5–D7b9로 시작해 Gmaj7에 착지하고 Am7–D7로 마무리하는 엔딩.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(13701, 137, 1, 'A1', 'G Major', 'Gmaj7', 'G Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gmaj7)'),
(13702, 137, 2, 'A1', 'G Major', 'Gmaj7', 'G Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gmaj7)'),
(13703, 137, 3, 'A1', 'G Major', 'Gm7', 'G Major의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(13704, 137, 4, 'A1', 'G Major', 'C7', 'G Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (C7)'),
(13705, 137, 5, 'A1', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(13706, 137, 6, 'A1', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(13707, 137, 7, 'A1', 'F Major', 'Fm7', 'F Major의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(13708, 137, 8, 'A1', 'F Major', 'Bb7', 'F Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(13709, 137, 9, 'B', 'G Minor', 'Eb7', 'G Minor의 bVI7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Eb7)'),
(13710, 137, 10, 'B', 'G Minor', 'Am7b5 / D7b9', 'G Minor의 ii7b5→V7. G를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Am7b5)'),
(13711, 137, 11, 'B', 'G Minor', 'Gm7', 'G Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(13712, 137, 12, 'B', 'G Minor', 'Am7b5 / D7b9', 'G Minor의 ii7b5→V7. G를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Am7b5)'),
(13713, 137, 13, 'B', 'G Major', 'Bm7', 'G Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Bm7)'),
(13714, 137, 14, 'B', 'G Major', 'Em7', 'G Major의 vi7. 토닉 대리 컬러로, 같은 조의 3도·5도를 공통음으로 쓸 수 있습니다.', '5번줄 루트 Shell (Em7)'),
(13715, 137, 15, 'B', 'G Major', 'Am7', 'G Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Am7)'),
(13716, 137, 16, 'B', 'G Major', 'D7', 'G Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (D7)'),
(13717, 137, 17, 'A2', 'G Major', 'Gmaj7', 'G Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gmaj7)'),
(13718, 137, 18, 'A2', 'G Major', 'Gmaj7', 'G Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gmaj7)'),
(13719, 137, 19, 'A2', 'G Major', 'Gm7', 'G Major의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(13720, 137, 20, 'A2', 'G Major', 'C7', 'G Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (C7)'),
(13721, 137, 21, 'A2', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(13722, 137, 22, 'A2', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(13723, 137, 23, 'A2', 'F Major', 'Fm7', 'F Major의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(13724, 137, 24, 'A2', 'F Major', 'Bb7', 'F Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(13725, 137, 25, 'C', 'G Major', 'Eb7', 'G Major의 bVI7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Eb7)'),
(13726, 137, 26, 'C', 'G Major', 'Am7b5 / D7b9', 'G Major의 ii7b5→V7. G를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Am7b5)'),
(13727, 137, 27, 'C', 'G Major', 'Gmaj7', 'G Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gmaj7)'),
(13728, 137, 28, 'C', 'G Major', 'Am7 / D7', 'G Major의 ii7→V7, 기본 ii–V. G 코드를 향하는 흐름으로, D7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)'),
(13729, 137, 29, 'C', 'A Minor', 'Bm7 / E7', 'A Minor의 ii7→V7, 기본 ii–V. 다음 A 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Bm7)'),
(13730, 137, 30, 'C', 'A Minor', 'Am7 / D7', 'A Minor의 i7→IV7, ii–V(2-5) 진행. 다음 G 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)'),
(13731, 137, 31, 'C', 'A Minor', 'G6', 'A Minor의 bVII6(식스th (6)).', '4번줄 루트 (G6)'),
(13732, 137, 32, 'C', 'A Minor', 'Am7 / D7', 'A Minor의 i7→IV7, ii–V(2-5) 진행. G 코드를 향하는 흐름으로, D7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(13701, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#'),
(13702, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#'),
(13703, 0.00, 4.00, 'Gm7', 'G', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(13704, 0.00, 4.00, 'C7', 'C', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(13705, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(13706, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(13707, 0.00, 4.00, 'Fm7', 'F', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(13708, 0.00, 4.00, 'Bb7', 'Bb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(13709, 0.00, 4.00, 'Eb7', 'Eb', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(13710, 0.00, 2.00, 'Am7b5', 'A', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'C / G', 'A, Bb, C, D, Eb, F, G'),
(13710, 2.00, 2.00, 'D7b9', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(13711, 0.00, 4.00, 'Gm7', 'G', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(13712, 0.00, 2.00, 'Am7b5', 'A', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'C / G', 'A, Bb, C, D, Eb, F, G'),
(13712, 2.00, 2.00, 'D7b9', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(13713, 0.00, 4.00, 'Bm7', 'B', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(13714, 0.00, 4.00, 'Em7', 'E', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(13715, 0.00, 4.00, 'Am7', 'A', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13716, 0.00, 4.00, 'D7', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(13717, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#'),
(13718, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#'),
(13719, 0.00, 4.00, 'Gm7', 'G', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(13720, 0.00, 4.00, 'C7', 'C', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(13721, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(13722, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(13723, 0.00, 4.00, 'Fm7', 'F', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(13724, 0.00, 4.00, 'Bb7', 'Bb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(13725, 0.00, 4.00, 'Eb7', 'Eb', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(13726, 0.00, 2.00, 'Am7b5', 'A', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'C / G', 'A, Bb, C, D, Eb, F, G'),
(13726, 2.00, 2.00, 'D7b9', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(13727, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#'),
(13728, 0.00, 2.00, 'Am7', 'A', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13728, 2.00, 2.00, 'D7', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(13729, 0.00, 2.00, 'Bm7', 'B', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(13729, 2.00, 2.00, 'E7', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(13730, 0.00, 2.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13730, 2.00, 2.00, 'D7', 'D', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(13731, 0.00, 4.00, 'G6', 'G', '6', 'bVII6', '컬러 코드', 'Ionian', 'Major Pentatonic / 6th', 'B / E', 'G, A, B, C, D, E, F#'),
(13732, 0.00, 2.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13732, 2.00, 2.00, 'D7', 'D', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C');

-- ---------------------------------------------------------------------
-- Anthropology (anthropology)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(138, 'anthropology', 'Anthropology', 'Charlie Parker', '', 'Bb Major', 220, '4/4', '32마디 A–A–B–A', '고급', 'jazz standard, bebop, rhythm changes, Bb major', '리듬 체인지(I Got Rhythm) 위에 Parker와 Gillespie가 쓴 비밥 주제. Bbmaj7–G7–Cm7–F7로 도는 I–VI–ii–V가 A의 뼈대이고, 브리지는 D7–G7–C7–F7 도미넌트가 5도씩 내려갑니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(138, 'A1', 'A1', 1, 8, 'C Minor', 'Bbmaj7–G7–Cm7–F7 두 번, Fm7–Bb7–Eb7–Ab7로 빠져나가는 1엔딩.', 1),
(138, 'A2', 'A2', 9, 16, 'C Minor', '', 2),
(138, 'B', 'B', 17, 24, 'G Major', 'D7–G7–C7–F7이 두 마디씩. 도미넌트가 5도씩 내려가는 연쇄를 3·b7으로 잡으세요.', 3),
(138, 'A3', 'A3', 25, 32, 'C Minor', 'A를 다시 연주하고 Cm7–F7–Bb6로 끝나는 2엔딩.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(13801, 138, 1, 'A1', 'C Minor', 'Bbmaj7 / G7', 'C Minor의 bVIImaj7(컬러 코드) → V7(도미넌트). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (Bbmaj7)'),
(13802, 138, 2, 'A1', 'C Minor', 'Cm7 / F7', 'C Minor의 i7→IV7, ii–V(2-5) 진행. Bb 코드를 향하는 흐름으로, F7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(13803, 138, 3, 'A1', 'C Minor', 'Dm7 / G7', 'C Minor의 ii7→V7, 기본 ii–V. 다음 C 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Dm7)'),
(13804, 138, 4, 'A1', 'C Minor', 'Cm7 / F7', 'C Minor의 i7→IV7, ii–V(2-5) 진행. Bb 코드를 향하는 흐름으로, F7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(13805, 138, 5, 'A1', 'C Minor', 'Fm7 / Bb7', 'C Minor의 iv7→bVII7, ii–V(2-5) 진행. 다음 Eb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Fm7)'),
(13806, 138, 6, 'A1', 'C Minor', 'Eb7 / Ab7', 'C Minor의 bIII7(컬러 코드) → bVI7(컬러 코드). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Shell (Eb7)'),
(13807, 138, 7, 'A1', 'C Minor', 'Dm7 / G7', 'C Minor의 ii7→V7, 기본 ii–V. 다음 C 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Dm7)'),
(13808, 138, 8, 'A1', 'C Minor', 'Cm7 / F7', 'C Minor의 i7→IV7, ii–V(2-5) 진행. 다음 Bb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(13809, 138, 9, 'A2', 'C Minor', 'Bbmaj7 / G7', 'C Minor의 bVIImaj7(컬러 코드) → V7(도미넌트). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (Bbmaj7)'),
(13810, 138, 10, 'A2', 'C Minor', 'Cm7 / F7', 'C Minor의 i7→IV7, ii–V(2-5) 진행. Bb 코드를 향하는 흐름으로, F7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(13811, 138, 11, 'A2', 'C Minor', 'Dm7 / G7', 'C Minor의 ii7→V7, 기본 ii–V. 다음 C 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Dm7)'),
(13812, 138, 12, 'A2', 'C Minor', 'Cm7 / F7', 'C Minor의 i7→IV7, ii–V(2-5) 진행. Bb 코드를 향하는 흐름으로, F7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(13813, 138, 13, 'A2', 'Eb Major', 'Fm7 / Bb7', 'Eb Major의 ii7→V7, 기본 ii–V. 다음 Eb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Fm7)'),
(13814, 138, 14, 'A2', 'Eb Major', 'Eb7 / Ab7', 'Eb Major의 I7(토닉) → IV7(서브도미넌트). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Shell (Eb7)'),
(13815, 138, 15, 'A2', 'Eb Major', 'Cm7 / F7', 'Eb Major의 vi7→II7, ii–V(2-5) 진행. 다음 Bb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(13816, 138, 16, 'A2', 'Eb Major', 'Bb6', 'Eb Major의 V6(식스th (6)).', '4번줄 루트 (Bb6)'),
(13817, 138, 17, 'B', 'G Major', 'D7', 'G Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (D7)'),
(13818, 138, 18, 'B', 'G Major', 'D7', 'G Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (D7)'),
(13819, 138, 19, 'B', 'G Major', 'G7', 'G Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (G7)'),
(13820, 138, 20, 'B', 'G Major', 'G7', 'G Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (G7)'),
(13821, 138, 21, 'B', 'F Major', 'C7', 'F Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (C7)'),
(13822, 138, 22, 'B', 'F Major', 'C7', 'F Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (C7)'),
(13823, 138, 23, 'B', 'F Major', 'F7', 'F Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (F7)'),
(13824, 138, 24, 'B', 'F Major', 'F7', 'F Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (F7)'),
(13825, 138, 25, 'A3', 'C Minor', 'Bbmaj7 / G7', 'C Minor의 bVIImaj7(컬러 코드) → V7(도미넌트). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (Bbmaj7)'),
(13826, 138, 26, 'A3', 'C Minor', 'Cm7 / F7', 'C Minor의 i7→IV7, ii–V(2-5) 진행. Bb 코드를 향하는 흐름으로, F7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(13827, 138, 27, 'A3', 'C Minor', 'Dm7 / G7', 'C Minor의 ii7→V7, 기본 ii–V. 다음 C 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Dm7)'),
(13828, 138, 28, 'A3', 'C Minor', 'Cm7 / F7', 'C Minor의 i7→IV7, ii–V(2-5) 진행. Bb 코드를 향하는 흐름으로, F7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(13829, 138, 29, 'A3', 'Eb Major', 'Fm7 / Bb7', 'Eb Major의 ii7→V7, 기본 ii–V. 다음 Eb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Fm7)'),
(13830, 138, 30, 'A3', 'Eb Major', 'Eb7 / Ab7', 'Eb Major의 I7(토닉) → IV7(서브도미넌트). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Shell (Eb7)'),
(13831, 138, 31, 'A3', 'Eb Major', 'Cm7 / F7', 'Eb Major의 vi7→II7, ii–V(2-5) 진행. 다음 Bb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(13832, 138, 32, 'A3', 'Eb Major', 'Bb6', 'Eb Major의 V6(식스th (6)).', '4번줄 루트 (Bb6)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(13801, 0.00, 2.00, 'Bbmaj7', 'Bb', 'maj7', 'bVIImaj7', '컬러 코드', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(13801, 2.00, 2.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(13802, 0.00, 2.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(13802, 2.00, 2.00, 'F7', 'F', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(13803, 0.00, 2.00, 'Dm7', 'D', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13803, 2.00, 2.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(13804, 0.00, 2.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(13804, 2.00, 2.00, 'F7', 'F', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(13805, 0.00, 2.00, 'Fm7', 'F', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(13805, 2.00, 2.00, 'Bb7', 'Bb', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(13806, 0.00, 2.00, 'Eb7', 'Eb', '7', 'bIII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(13806, 2.00, 2.00, 'Ab7', 'Ab', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(13807, 0.00, 2.00, 'Dm7', 'D', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13807, 2.00, 2.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(13808, 0.00, 2.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(13808, 2.00, 2.00, 'F7', 'F', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(13809, 0.00, 2.00, 'Bbmaj7', 'Bb', 'maj7', 'bVIImaj7', '컬러 코드', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(13809, 2.00, 2.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(13810, 0.00, 2.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(13810, 2.00, 2.00, 'F7', 'F', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(13811, 0.00, 2.00, 'Dm7', 'D', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13811, 2.00, 2.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(13812, 0.00, 2.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(13812, 2.00, 2.00, 'F7', 'F', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(13813, 0.00, 2.00, 'Fm7', 'F', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(13813, 2.00, 2.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(13814, 0.00, 2.00, 'Eb7', 'Eb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(13814, 2.00, 2.00, 'Ab7', 'Ab', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(13815, 0.00, 2.00, 'Cm7', 'C', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(13815, 2.00, 2.00, 'F7', 'F', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(13816, 0.00, 4.00, 'Bb6', 'Bb', '6', 'V6', '도미넌트', 'Ionian', 'Major Pentatonic / 6th', 'D / G', 'Bb, C, D, Eb, F, G, A'),
(13817, 0.00, 4.00, 'D7', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(13818, 0.00, 4.00, 'D7', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(13819, 0.00, 4.00, 'G7', 'G', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(13820, 0.00, 4.00, 'G7', 'G', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(13821, 0.00, 4.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(13822, 0.00, 4.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(13823, 0.00, 4.00, 'F7', 'F', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(13824, 0.00, 4.00, 'F7', 'F', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(13825, 0.00, 2.00, 'Bbmaj7', 'Bb', 'maj7', 'bVIImaj7', '컬러 코드', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(13825, 2.00, 2.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(13826, 0.00, 2.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(13826, 2.00, 2.00, 'F7', 'F', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(13827, 0.00, 2.00, 'Dm7', 'D', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(13827, 2.00, 2.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(13828, 0.00, 2.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(13828, 2.00, 2.00, 'F7', 'F', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(13829, 0.00, 2.00, 'Fm7', 'F', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(13829, 2.00, 2.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(13830, 0.00, 2.00, 'Eb7', 'Eb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(13830, 2.00, 2.00, 'Ab7', 'Ab', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(13831, 0.00, 2.00, 'Cm7', 'C', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(13831, 2.00, 2.00, 'F7', 'F', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(13832, 0.00, 4.00, 'Bb6', 'Bb', '6', 'V6', '도미넌트', 'Ionian', 'Major Pentatonic / 6th', 'D / G', 'Bb, C, D, Eb, F, G, A');

-- ---------------------------------------------------------------------
-- How High the Moon (how-high-the-moon)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(139, 'how-high-the-moon', 'How High the Moon', 'Morgan Lewis', '', 'G Major', 176, '4/4', '32마디 A–B–A–C', '중급', 'jazz standard, swing, G major', '1940년 브로드웨이 뮤지컬 《Two for the Show》의 곡. Gmaj7–Gm7–C7–Fmaj7–Fm7–Bb7로 4도권을 따라 내려가는 8마디가 인상적이며, 비밥 곡 Ornithology가 바로 이 코드를 씁니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(139, 'A1', 'A1', 1, 8, 'G Major', '', 1),
(139, 'B', 'B', 9, 16, 'G Minor', 'Ebmaj7–Am7b5–D7b9–Gm7로 시작해 Gmaj7–Am7–D7–Bm7–E7–Am7–D7로 도는 브리지.', 2),
(139, 'A2', 'A2', 17, 24, 'G Major', '', 3),
(139, 'C', 'C', 25, 32, 'G Major', 'Gmaj7에 착지한 뒤 Am7–D7로 다시 도는 마지막 A.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(13901, 139, 1, 'A1', 'G Major', 'Gmaj7', 'G Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gmaj7)'),
(13902, 139, 2, 'A1', 'G Major', 'Gmaj7', 'G Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gmaj7)'),
(13903, 139, 3, 'A1', 'G Major', 'Gm7', 'G Major의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(13904, 139, 4, 'A1', 'G Major', 'C7', 'G Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (C7)'),
(13905, 139, 5, 'A1', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(13906, 139, 6, 'A1', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(13907, 139, 7, 'A1', 'F Major', 'Fm7', 'F Major의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(13908, 139, 8, 'A1', 'F Major', 'Bb7', 'F Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(13909, 139, 9, 'B', 'G Minor', 'Ebmaj7', 'G Minor의 bVImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(13910, 139, 10, 'B', 'G Minor', 'Am7b5 / D7b9', 'G Minor의 ii7b5→V7. G를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Am7b5)'),
(13911, 139, 11, 'B', 'G Minor', 'Gm7', 'G Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(13912, 139, 12, 'B', 'G Minor', 'Am7b5 / D7b9', 'G Minor의 ii7b5→V7. G를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Am7b5)'),
(13913, 139, 13, 'B', 'G Major', 'Gmaj7', 'G Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gmaj7)'),
(13914, 139, 14, 'B', 'G Major', 'Am7 / D7', 'G Major의 ii7→V7, 기본 ii–V. G 코드를 향하는 흐름으로, D7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)'),
(13915, 139, 15, 'B', 'G Major', 'Bm7 / E7', 'G Major의 iii7→VI7, 기본 ii–V. 다음 A 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Bm7)'),
(13916, 139, 16, 'B', 'G Major', 'Am7 / D7', 'G Major의 ii7→V7, 기본 ii–V. 다음 G 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)'),
(13917, 139, 17, 'A2', 'G Major', 'Gmaj7', 'G Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gmaj7)'),
(13918, 139, 18, 'A2', 'G Major', 'Gmaj7', 'G Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gmaj7)'),
(13919, 139, 19, 'A2', 'G Major', 'Gm7', 'G Major의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(13920, 139, 20, 'A2', 'G Major', 'C7', 'G Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (C7)'),
(13921, 139, 21, 'A2', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(13922, 139, 22, 'A2', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(13923, 139, 23, 'A2', 'F Major', 'Fm7', 'F Major의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(13924, 139, 24, 'A2', 'F Major', 'Bb7', 'F Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(13925, 139, 25, 'C', 'G Major', 'Ebmaj7', 'G Major의 bVImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(13926, 139, 26, 'C', 'G Major', 'Am7b5 / D7b9', 'G Major의 ii7b5→V7. G를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Am7b5)'),
(13927, 139, 27, 'C', 'G Major', 'Gmaj7', 'G Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gmaj7)'),
(13928, 139, 28, 'C', 'G Major', 'Am7 / D7', 'G Major의 ii7→V7, 기본 ii–V. G 코드를 향하는 흐름으로, D7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)'),
(13929, 139, 29, 'C', 'A Minor', 'Bm7 / E7', 'A Minor의 ii7→V7, 기본 ii–V. 다음 A 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Bm7)'),
(13930, 139, 30, 'C', 'A Minor', 'Am7 / D7', 'A Minor의 i7→IV7, ii–V(2-5) 진행. 다음 G 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)'),
(13931, 139, 31, 'C', 'A Minor', 'G6', 'A Minor의 bVII6(식스th (6)).', '4번줄 루트 (G6)'),
(13932, 139, 32, 'C', 'A Minor', 'Am7 / D7', 'A Minor의 i7→IV7, ii–V(2-5) 진행. G 코드를 향하는 흐름으로, D7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(13901, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#'),
(13902, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#'),
(13903, 0.00, 4.00, 'Gm7', 'G', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(13904, 0.00, 4.00, 'C7', 'C', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(13905, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(13906, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(13907, 0.00, 4.00, 'Fm7', 'F', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(13908, 0.00, 4.00, 'Bb7', 'Bb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(13909, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'bVImaj7', '컬러 코드', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(13910, 0.00, 2.00, 'Am7b5', 'A', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'C / G', 'A, Bb, C, D, Eb, F, G'),
(13910, 2.00, 2.00, 'D7b9', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(13911, 0.00, 4.00, 'Gm7', 'G', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(13912, 0.00, 2.00, 'Am7b5', 'A', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'C / G', 'A, Bb, C, D, Eb, F, G'),
(13912, 2.00, 2.00, 'D7b9', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(13913, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#'),
(13914, 0.00, 2.00, 'Am7', 'A', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13914, 2.00, 2.00, 'D7', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(13915, 0.00, 2.00, 'Bm7', 'B', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(13915, 2.00, 2.00, 'E7', 'E', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(13916, 0.00, 2.00, 'Am7', 'A', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13916, 2.00, 2.00, 'D7', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(13917, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#'),
(13918, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#'),
(13919, 0.00, 4.00, 'Gm7', 'G', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(13920, 0.00, 4.00, 'C7', 'C', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(13921, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(13922, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(13923, 0.00, 4.00, 'Fm7', 'F', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(13924, 0.00, 4.00, 'Bb7', 'Bb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(13925, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'bVImaj7', '컬러 코드', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(13926, 0.00, 2.00, 'Am7b5', 'A', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'C / G', 'A, Bb, C, D, Eb, F, G'),
(13926, 2.00, 2.00, 'D7b9', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(13927, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#'),
(13928, 0.00, 2.00, 'Am7', 'A', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13928, 2.00, 2.00, 'D7', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(13929, 0.00, 2.00, 'Bm7', 'B', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(13929, 2.00, 2.00, 'E7', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(13930, 0.00, 2.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13930, 2.00, 2.00, 'D7', 'D', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(13931, 0.00, 4.00, 'G6', 'G', '6', 'bVII6', '컬러 코드', 'Ionian', 'Major Pentatonic / 6th', 'B / E', 'G, A, B, C, D, E, F#'),
(13932, 0.00, 2.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(13932, 2.00, 2.00, 'D7', 'D', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C');

-- ---------------------------------------------------------------------
-- Tune Up (tune-up)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(140, 'tune-up', 'Tune Up', 'Miles Davis', '', 'D Major', 180, '4/4', '32마디 A(16)×2', '중급', 'jazz standard, bebop, ii-V-I, D major', 'Miles Davis의 ii–V–I 연습곡. Em7–A7–Dmaj7, Dm7–G7–Cmaj7, Cm7–F7–Bbmaj7로 4도씩 내려가는 세 쌍의 ii–V–I가 8마디를 이루고, 4마디 엔딩이 붙어 16마디 A가 됩니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(140, 'A1', 'A1', 1, 16, 'Bb Major', 'Em7–A7–Dmaj7, Dm7–G7–Cmaj7, Cm7–F7–Bbmaj7로 4도씩 내려가는 ii–V–I 세 쌍.', 1),
(140, 'A2', 'A2', 17, 32, 'D Major', '같은 진행을 다시 가고 Em7–A7–Dmaj7으로 마무리하는 2엔딩.', 2);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(14001, 140, 1, 'A1', 'D Major', 'Em7', 'D Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Em7)'),
(14002, 140, 2, 'A1', 'D Major', 'A7', 'D Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (A7)'),
(14003, 140, 3, 'A1', 'D Major', 'Dmaj7', 'D Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Dmaj7)'),
(14004, 140, 4, 'A1', 'D Major', 'Dmaj7', 'D Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Dmaj7)'),
(14005, 140, 5, 'A1', 'C Major', 'Dm7', 'C Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Dm7)'),
(14006, 140, 6, 'A1', 'C Major', 'G7', 'C Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (G7)'),
(14007, 140, 7, 'A1', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(14008, 140, 8, 'A1', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(14009, 140, 9, 'A1', 'Bb Major', 'Cm7', 'Bb Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Cm7)'),
(14010, 140, 10, 'A1', 'Bb Major', 'F7', 'Bb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (F7)'),
(14011, 140, 11, 'A1', 'Bb Major', 'Bbmaj7', 'Bb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Bbmaj7)'),
(14012, 140, 12, 'A1', 'Bb Major', 'Gm7', 'Bb Major의 vi7. 토닉 대리 컬러로, 같은 조의 3도·5도를 공통음으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(14013, 140, 13, 'A1', 'Bb Major', 'Em7', 'Bb Major의 #iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Em7)'),
(14014, 140, 14, 'A1', 'Bb Major', 'F7', 'Bb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (F7)'),
(14015, 140, 15, 'A1', 'Bb Major', 'Bbmaj7', 'Bb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Bbmaj7)'),
(14016, 140, 16, 'A1', 'Bb Major', 'A7', 'Bb Major의 VII7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (A7)'),
(14017, 140, 17, 'A2', 'D Major', 'Em7', 'D Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Em7)'),
(14018, 140, 18, 'A2', 'D Major', 'A7', 'D Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (A7)'),
(14019, 140, 19, 'A2', 'D Major', 'Dmaj7', 'D Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Dmaj7)'),
(14020, 140, 20, 'A2', 'D Major', 'Dmaj7', 'D Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Dmaj7)'),
(14021, 140, 21, 'A2', 'C Major', 'Dm7', 'C Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Dm7)'),
(14022, 140, 22, 'A2', 'C Major', 'G7', 'C Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (G7)'),
(14023, 140, 23, 'A2', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(14024, 140, 24, 'A2', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(14025, 140, 25, 'A2', 'Bb Major', 'Cm7', 'Bb Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Cm7)'),
(14026, 140, 26, 'A2', 'Bb Major', 'F7', 'Bb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (F7)'),
(14027, 140, 27, 'A2', 'Bb Major', 'Bbmaj7', 'Bb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Bbmaj7)'),
(14028, 140, 28, 'A2', 'Bb Major', 'Gm7', 'Bb Major의 vi7. 토닉 대리 컬러로, 같은 조의 3도·5도를 공통음으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(14029, 140, 29, 'A2', 'D Major', 'Em7', 'D Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Em7)'),
(14030, 140, 30, 'A2', 'D Major', 'A7', 'D Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (A7)'),
(14031, 140, 31, 'A2', 'D Major', 'Dmaj7', 'D Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Dmaj7)'),
(14032, 140, 32, 'A2', 'D Major', 'Dmaj7', 'D Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Dmaj7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(14001, 0.00, 4.00, 'Em7', 'E', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(14002, 0.00, 4.00, 'A7', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(14003, 0.00, 4.00, 'Dmaj7', 'D', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F# / C#', 'D, E, F#, G, A, B, C#'),
(14004, 0.00, 4.00, 'Dmaj7', 'D', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F# / C#', 'D, E, F#, G, A, B, C#'),
(14005, 0.00, 4.00, 'Dm7', 'D', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(14006, 0.00, 4.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(14007, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(14008, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(14009, 0.00, 4.00, 'Cm7', 'C', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(14010, 0.00, 4.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(14011, 0.00, 4.00, 'Bbmaj7', 'Bb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(14012, 0.00, 4.00, 'Gm7', 'G', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(14013, 0.00, 4.00, 'Em7', 'E', 'm7', '#iv7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(14014, 0.00, 4.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(14015, 0.00, 4.00, 'Bbmaj7', 'Bb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(14016, 0.00, 4.00, 'A7', 'A', '7', 'VII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(14017, 0.00, 4.00, 'Em7', 'E', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(14018, 0.00, 4.00, 'A7', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(14019, 0.00, 4.00, 'Dmaj7', 'D', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F# / C#', 'D, E, F#, G, A, B, C#'),
(14020, 0.00, 4.00, 'Dmaj7', 'D', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F# / C#', 'D, E, F#, G, A, B, C#'),
(14021, 0.00, 4.00, 'Dm7', 'D', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(14022, 0.00, 4.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(14023, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(14024, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(14025, 0.00, 4.00, 'Cm7', 'C', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(14026, 0.00, 4.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(14027, 0.00, 4.00, 'Bbmaj7', 'Bb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(14028, 0.00, 4.00, 'Gm7', 'G', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(14029, 0.00, 4.00, 'Em7', 'E', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(14030, 0.00, 4.00, 'A7', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(14031, 0.00, 4.00, 'Dmaj7', 'D', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F# / C#', 'D, E, F#, G, A, B, C#'),
(14032, 0.00, 4.00, 'Dmaj7', 'D', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F# / C#', 'D, E, F#, G, A, B, C#');

-- ---------------------------------------------------------------------
-- Doxy (doxy)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(141, 'doxy', 'Doxy', 'Sonny Rollins', '', 'Bb Major', 152, '4/4', '16마디', '중급', 'jazz standard, swing, bluesy, Bb major', '1954년 Sonny Rollins의 16마디 곡. Bb7–D7–G7–C7–F7로 5도권을 타고 내려간 뒤 9~12마디에서 Eb7–Eo7로 반음 위를 스치는, 12마디 블루스에 가까운 짧은 진행입니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(141, 'A', 'A', 1, 16, 'Eb Major', 'Bb7–D7–G7–C7–F7–Bb7로 도는 5도권. 9~12마디 Eb7–Eo7–Bb7의 반음 이동이 포인트.', 1);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(14101, 141, 1, 'A', 'Eb Major', 'Bb7 / D7', 'Eb Major의 V7(도미넌트) → VII7(컬러 코드). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Shell (Bb7)'),
(14102, 141, 2, 'A', 'Eb Major', 'G7', 'Eb Major의 III7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (G7)'),
(14103, 141, 3, 'A', 'Eb Major', 'C7 / F7', 'Eb Major의 VI7(토닉 대리) → II7(서브도미넌트). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Shell (C7)'),
(14104, 141, 4, 'A', 'Eb Major', 'Bb7', 'Eb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Bb7)'),
(14105, 141, 5, 'A', 'F Major', 'Bb7 / D7', 'F Major의 IV7(서브도미넌트) → VI7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Shell (Bb7)'),
(14106, 141, 6, 'A', 'F Major', 'G7', 'F Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (G7)'),
(14107, 141, 7, 'A', 'F Major', 'C7', 'F Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (C7)'),
(14108, 141, 8, 'A', 'F Major', 'F7', 'F Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (F7)'),
(14109, 141, 9, 'A', 'Eb Major', 'Bb7', 'Eb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Bb7)'),
(14110, 141, 10, 'A', 'Eb Major', 'Bb7', 'Eb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Bb7)'),
(14111, 141, 11, 'A', 'Eb Major', 'Eb7', 'Eb Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Eb7)'),
(14112, 141, 12, 'A', 'Eb Major', 'Edim7', 'Eb Major의 bii°7(패싱 디미니시드). 근음 없는 도미넌트 7(b9)처럼 다음 코드로 해결됩니다.', '4번줄 루트 (Edim7)'),
(14113, 141, 13, 'A', 'Bb Major', 'Bb7 / D7', 'Bb Major의 I7(토닉) → III7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Shell (Bb7)'),
(14114, 141, 14, 'A', 'Bb Major', 'G7', 'Bb Major의 VI7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (G7)'),
(14115, 141, 15, 'A', 'Bb Major', 'C7 / F7', 'Bb Major의 II7(서브도미넌트) → V7(도미넌트). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Shell (C7)'),
(14116, 141, 16, 'A', 'Bb Major', 'Bb7 / F7', 'Bb Major의 I7(토닉) → V7(도미넌트). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Shell (Bb7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(14101, 0.00, 2.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(14101, 2.00, 2.00, 'D7', 'D', '7', 'VII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(14102, 0.00, 4.00, 'G7', 'G', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(14103, 0.00, 2.00, 'C7', 'C', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(14103, 2.00, 2.00, 'F7', 'F', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(14104, 0.00, 4.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(14105, 0.00, 2.00, 'Bb7', 'Bb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(14105, 2.00, 2.00, 'D7', 'D', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(14106, 0.00, 4.00, 'G7', 'G', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(14107, 0.00, 4.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(14108, 0.00, 4.00, 'F7', 'F', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(14109, 0.00, 4.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(14110, 0.00, 4.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(14111, 0.00, 4.00, 'Eb7', 'Eb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(14112, 0.00, 4.00, 'Edim7', 'E', 'dim7', 'bii°7', '컬러 코드', 'Whole-Half Diminished', 'Half-Whole Diminished', 'G / Db', 'E, F#, G, A, Bb, C, C#, D#'),
(14113, 0.00, 2.00, 'Bb7', 'Bb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(14113, 2.00, 2.00, 'D7', 'D', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(14114, 0.00, 4.00, 'G7', 'G', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(14115, 0.00, 2.00, 'C7', 'C', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(14115, 2.00, 2.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(14116, 0.00, 2.00, 'Bb7', 'Bb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(14116, 2.00, 2.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb');

-- ---------------------------------------------------------------------
-- Joy Spring (joy-spring)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(142, 'joy-spring', 'Joy Spring', 'Clifford Brown', '', 'F Major', 168, '4/4', '32마디 A–B–C–A', '고급', 'jazz standard, bebop, Clifford Brown, F major', '1954년 트럼펫터 Clifford Brown의 대표작. Fmaj7–Gm7–C7–Bbm7–Eb7–Am7–Ab7–Gm7–C7–Abm7–Db7로 반음씩 미끄러지는 A와 Gbmaj7로 반음 위에 올라서는 브리지가 특징입니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(142, 'A1', 'A1', 1, 8, 'F Major', '', 1),
(142, 'B', 'B', 9, 16, 'Gb Major', 'Gbmaj7–Abm7–Db7로 반음 위 Gb에 올라섰다가 Bm7–E7, Bbm7–A7로 비틀며 내려오는 브리지.', 2),
(142, 'C', 'C', 17, 24, 'F Major', 'Gmaj7–Gm7–C7–Fmaj7–Fm7–Bb7–Ebmaj7–Abm7–Db7–Gbmaj7–Gm7–C7로 반음씩 내려오는 C 섹션.', 3),
(142, 'A2', 'A2', 25, 32, 'F Major', '', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(14201, 142, 1, 'A1', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(14202, 142, 2, 'A1', 'F Major', 'Gm7 / C7', 'F Major의 ii7→V7, 기본 ii–V. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(14203, 142, 3, 'A1', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(14204, 142, 4, 'A1', 'F Major', 'Bbm7 / Eb7', 'F Major의 iv7→bVII7, ii–V(2-5) 진행. Ab 코드를 향하는 흐름으로, Eb7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Bbm7)'),
(14205, 142, 5, 'A1', 'F Major', 'Am7 / Ab7', 'F Major의 iii7(토닉 대리) → bIII7(컬러 코드). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Am7)'),
(14206, 142, 6, 'A1', 'F Major', 'Gm7 / C7', 'F Major의 ii7→V7, 기본 ii–V. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(14207, 142, 7, 'A1', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(14208, 142, 8, 'A1', 'F Major', 'Abm7 / Db7', 'F Major의 biii7→bVI7, ii–V(2-5) 진행. 다음 Gb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Abm7)'),
(14209, 142, 9, 'B', 'Gb Major', 'Gbmaj7', 'Gb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gbmaj7)'),
(14210, 142, 10, 'B', 'Gb Major', 'Abm7 / Db7', 'Gb Major의 ii7→V7, 기본 ii–V. 다음 Gb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Abm7)'),
(14211, 142, 11, 'B', 'Gb Major', 'Gbmaj7', 'Gb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gbmaj7)'),
(14212, 142, 12, 'B', 'Gb Major', 'Bm7 / E7', 'Gb Major의 iv7→bVII7, ii–V(2-5) 진행. A 코드를 향하는 흐름으로, E7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Bm7)'),
(14213, 142, 13, 'B', 'Gb Major', 'Bbm7 / A7', 'Gb Major의 iii7(토닉 대리) → bIII7(컬러 코드). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Bbm7)'),
(14214, 142, 14, 'B', 'Gb Major', 'Abm7 / Db7', 'Gb Major의 ii7→V7, 기본 ii–V. 다음 Gb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Abm7)'),
(14215, 142, 15, 'B', 'Gb Major', 'Gbmaj7', 'Gb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gbmaj7)'),
(14216, 142, 16, 'B', 'Gb Major', 'Am7 / D7', 'Gb Major의 biii7→bVI7, ii–V(2-5) 진행. 다음 G 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)'),
(14217, 142, 17, 'C', 'F Major', 'Gmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gmaj7)'),
(14218, 142, 18, 'C', 'F Major', 'Gm7 / C7', 'F Major의 ii7→V7, 기본 ii–V. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(14219, 142, 19, 'C', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(14220, 142, 20, 'C', 'F Major', 'Fm7 / Bb7', 'F Major의 i7→IV7, ii–V(2-5) 진행. 다음 Eb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Fm7)'),
(14221, 142, 21, 'C', 'Gb Major', 'Ebmaj7', 'Gb Major의 VImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(14222, 142, 22, 'C', 'Gb Major', 'Abm7 / Db7', 'Gb Major의 ii7→V7, 기본 ii–V. 다음 Gb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Abm7)'),
(14223, 142, 23, 'C', 'Gb Major', 'Gbmaj7', 'Gb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gbmaj7)'),
(14224, 142, 24, 'C', 'Gb Major', 'Gm7 / C7', 'Gb Major의 bii7→#IV7, ii–V(2-5) 진행. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(14225, 142, 25, 'A2', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(14226, 142, 26, 'A2', 'F Major', 'Gm7 / C7', 'F Major의 ii7→V7, 기본 ii–V. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(14227, 142, 27, 'A2', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(14228, 142, 28, 'A2', 'F Major', 'Bbm7 / Eb7', 'F Major의 iv7→bVII7, ii–V(2-5) 진행. Ab 코드를 향하는 흐름으로, Eb7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Bbm7)'),
(14229, 142, 29, 'A2', 'F Major', 'Am7 / Ab7', 'F Major의 iii7(토닉 대리) → bIII7(컬러 코드). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Am7)'),
(14230, 142, 30, 'A2', 'F Major', 'Gm7 / C7', 'F Major의 ii7→V7, 기본 ii–V. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(14231, 142, 31, 'A2', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(14232, 142, 32, 'A2', 'F Major', 'Gm7 / C7', 'F Major의 ii7→V7, 기본 ii–V. F 코드를 향하는 흐름으로, C7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(14201, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(14202, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(14202, 2.00, 2.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(14203, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(14204, 0.00, 2.00, 'Bbm7', 'Bb', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(14204, 2.00, 2.00, 'Eb7', 'Eb', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(14205, 0.00, 2.00, 'Am7', 'A', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(14205, 2.00, 2.00, 'Ab7', 'Ab', '7', 'bIII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(14206, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(14206, 2.00, 2.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(14207, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(14208, 0.00, 2.00, 'Abm7', 'Ab', 'm7', 'biii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(14208, 2.00, 2.00, 'Db7', 'Db', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(14209, 0.00, 4.00, 'Gbmaj7', 'Gb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'Bb / F', 'Gb, Ab, Bb, Cb, Db, Eb, F'),
(14210, 0.00, 2.00, 'Abm7', 'Ab', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(14210, 2.00, 2.00, 'Db7', 'Db', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(14211, 0.00, 4.00, 'Gbmaj7', 'Gb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'Bb / F', 'Gb, Ab, Bb, Cb, Db, Eb, F'),
(14212, 0.00, 2.00, 'Bm7', 'B', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(14212, 2.00, 2.00, 'E7', 'E', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(14213, 0.00, 2.00, 'Bbm7', 'Bb', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(14213, 2.00, 2.00, 'A7', 'A', '7', 'bIII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(14214, 0.00, 2.00, 'Abm7', 'Ab', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(14214, 2.00, 2.00, 'Db7', 'Db', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(14215, 0.00, 4.00, 'Gbmaj7', 'Gb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'Bb / F', 'Gb, Ab, Bb, Cb, Db, Eb, F'),
(14216, 0.00, 2.00, 'Am7', 'A', 'm7', 'biii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(14216, 2.00, 2.00, 'D7', 'D', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(14217, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'IImaj7', '서브도미넌트', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#'),
(14218, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(14218, 2.00, 2.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(14219, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(14220, 0.00, 2.00, 'Fm7', 'F', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(14220, 2.00, 2.00, 'Bb7', 'Bb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(14221, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'VImaj7', '토닉 대리', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(14222, 0.00, 2.00, 'Abm7', 'Ab', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(14222, 2.00, 2.00, 'Db7', 'Db', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(14223, 0.00, 4.00, 'Gbmaj7', 'Gb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'Bb / F', 'Gb, Ab, Bb, Cb, Db, Eb, F'),
(14224, 0.00, 2.00, 'Gm7', 'G', 'm7', 'bii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(14224, 2.00, 2.00, 'C7', 'C', '7', '#IV7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(14225, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(14226, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(14226, 2.00, 2.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(14227, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(14228, 0.00, 2.00, 'Bbm7', 'Bb', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(14228, 2.00, 2.00, 'Eb7', 'Eb', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(14229, 0.00, 2.00, 'Am7', 'A', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(14229, 2.00, 2.00, 'Ab7', 'Ab', '7', 'bIII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(14230, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(14230, 2.00, 2.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(14231, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(14232, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(14232, 2.00, 2.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb');

-- ---------------------------------------------------------------------
-- Along Came Betty (along-came-betty)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(143, 'along-came-betty', 'Along Came Betty', 'Benny Golson', '', 'Ab Major', 160, '4/4', '32마디 A–B–C', '고급', 'jazz standard, hard bop, Benny Golson, Ab major', '1958년 Benny Golson의 하드밥 표준곡. Bbm7–Bm7–E7으로 반음 위로 비켜 가는 2마디가 계속 나오고, Amaj7–Ab7–Gmaj7–Gb7로 장7도씩 내려가는 4마디가 인상적입니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(143, 'A1', 'A1', 1, 16, 'Ab Major', 'Bbm7–Bm7–E7으로 반음 위에 비켰다가 Amaj7–Ab7–Gmaj7–Gb7로 한 마디씩 내려오는 16마디.', 1),
(143, 'B', 'B', 17, 24, 'Ab Major', 'Cm7–F7–Am7b5–D7b9–Gm7–Gm7/F로 이어지는 8마디 브리지.', 2),
(143, 'C', 'C', 25, 32, 'Ab Major', 'A를 축약해 다시 가고 Cm7b5–F7b13–Bbm7b5–Eb7#9로 Abmaj7에 착지하는 마지막 8마디.', 3);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(14301, 143, 1, 'A1', 'Ab Major', 'Bbm7', 'Ab Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Bbm7)'),
(14302, 143, 2, 'A1', 'Ab Major', 'Bm7 / E7', 'Ab Major의 biii7→bVI7, ii–V(2-5) 진행. A 코드를 향하는 흐름으로, E7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Bm7)'),
(14303, 143, 3, 'A1', 'Ab Major', 'Bbm7', 'Ab Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Bbm7)'),
(14304, 143, 4, 'A1', 'Ab Major', 'Bm7 / E7', 'Ab Major의 biii7→bVI7, ii–V(2-5) 진행. 다음 A 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Bm7)'),
(14305, 143, 5, 'A1', 'Ab Major', 'Amaj7', 'Ab Major의 bIImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Amaj7)'),
(14306, 143, 6, 'A1', 'Ab Major', 'Ab7', 'Ab Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Ab7)'),
(14307, 143, 7, 'A1', 'Ab Major', 'Gmaj7', 'Ab Major의 VIImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Gmaj7)'),
(14308, 143, 8, 'A1', 'Ab Major', 'Gb7', 'Ab Major의 bVII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Gb7)'),
(14309, 143, 9, 'A1', 'Ab Major', 'F#m7', 'Ab Major의 bvii7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (F#m7)'),
(14310, 143, 10, 'A1', 'Ab Major', 'Gm7 / C7', 'Ab Major의 vii7→III7, ii–V(2-5) 진행. F 코드를 향하는 흐름으로, C7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(14311, 143, 11, 'A1', 'Ab Major', 'F#m7', 'Ab Major의 bvii7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (F#m7)'),
(14312, 143, 12, 'A1', 'Ab Major', 'Gm7 / C7', 'Ab Major의 vii7→III7, ii–V(2-5) 진행. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(14313, 143, 13, 'A1', 'Ab Major', 'Fmaj7', 'Ab Major의 VImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(14314, 143, 14, 'A1', 'Ab Major', 'A7b9', 'Ab Major의 bII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (A7b9)'),
(14315, 143, 15, 'A1', 'Ab Major', 'Dm7', 'Ab Major의 #iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(14316, 143, 16, 'A1', 'Ab Major', 'G7', 'Ab Major의 VII7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (G7)'),
(14317, 143, 17, 'B', 'Ab Major', 'Cm7', 'Ab Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Cm7)'),
(14318, 143, 18, 'B', 'Ab Major', 'F7', 'Ab Major의 VI7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (F7)'),
(14319, 143, 19, 'B', 'Ab Major', 'Am7b5 / D7b9', 'Ab Major의 bii7b5→#IV7. G를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Am7b5)'),
(14320, 143, 20, 'B', 'Ab Major', 'Gm7 / Gm7/F', 'Ab Major의 vii7(컬러 코드) → vii7(컬러 코드). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Gm7)'),
(14321, 143, 21, 'B', 'Ab Major', 'Em7b5', 'Ab Major의 bvi7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Em7b5)'),
(14322, 143, 22, 'B', 'Ab Major', 'A7b9', 'Ab Major의 bII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (A7b9)'),
(14323, 143, 23, 'B', 'Ab Major', 'Fm7', 'Ab Major의 vi7. 토닉 대리 컬러로, 같은 조의 3도·5도를 공통음으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(14324, 143, 24, 'B', 'Ab Major', 'Bb7', 'Ab Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(14325, 143, 25, 'C', 'Ab Major', 'Bbm7', 'Ab Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Bbm7)'),
(14326, 143, 26, 'C', 'Ab Major', 'Bm7 / E7', 'Ab Major의 biii7→bVI7, ii–V(2-5) 진행. A 코드를 향하는 흐름으로, E7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Bm7)'),
(14327, 143, 27, 'C', 'Ab Major', 'Bbm7', 'Ab Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Bbm7)'),
(14328, 143, 28, 'C', 'Ab Major', 'Bm7 / E7', 'Ab Major의 biii7→bVI7, ii–V(2-5) 진행. A 코드를 향하는 흐름으로, E7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Bm7)'),
(14329, 143, 29, 'C', 'Ab Major', 'Cm7b5', 'Ab Major의 iii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Cm7b5)'),
(14330, 143, 30, 'C', 'Ab Major', 'F7b13', 'Ab Major의 VI7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (F7b13)'),
(14331, 143, 31, 'C', 'Ab Major', 'Bbm7b5', 'Ab Major의 ii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Bbm7b5)'),
(14332, 143, 32, 'C', 'Ab Major', 'Eb7#9', 'Ab Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Eb7#9)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(14301, 0.00, 4.00, 'Bbm7', 'Bb', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(14302, 0.00, 2.00, 'Bm7', 'B', 'm7', 'biii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(14302, 2.00, 2.00, 'E7', 'E', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(14303, 0.00, 4.00, 'Bbm7', 'Bb', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(14304, 0.00, 2.00, 'Bm7', 'B', 'm7', 'biii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(14304, 2.00, 2.00, 'E7', 'E', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(14305, 0.00, 4.00, 'Amaj7', 'A', 'maj7', 'bIImaj7', '컬러 코드', 'Ionian', 'Lydian', 'C# / G#', 'A, B, C#, D, E, F#, G#'),
(14306, 0.00, 4.00, 'Ab7', 'Ab', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(14307, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'VIImaj7', '컬러 코드', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#'),
(14308, 0.00, 4.00, 'Gb7', 'Gb', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'Bb / Fb', 'Gb, Ab, Bb, Cb, Db, Eb, Fb'),
(14309, 0.00, 4.00, 'F#m7', 'F#', 'm7', 'bvii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'A / E', 'F#, G#, A, B, C#, D#, E'),
(14310, 0.00, 2.00, 'Gm7', 'G', 'm7', 'vii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(14310, 2.00, 2.00, 'C7', 'C', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(14311, 0.00, 4.00, 'F#m7', 'F#', 'm7', 'bvii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'A / E', 'F#, G#, A, B, C#, D#, E'),
(14312, 0.00, 2.00, 'Gm7', 'G', 'm7', 'vii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(14312, 2.00, 2.00, 'C7', 'C', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(14313, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'VImaj7', '토닉 대리', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(14314, 0.00, 4.00, 'A7b9', 'A', '7', 'bII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(14315, 0.00, 4.00, 'Dm7', 'D', 'm7', '#iv7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(14316, 0.00, 4.00, 'G7', 'G', '7', 'VII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(14317, 0.00, 4.00, 'Cm7', 'C', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(14318, 0.00, 4.00, 'F7', 'F', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(14319, 0.00, 2.00, 'Am7b5', 'A', 'm7b5', 'bii7b5', '컬러 코드', 'Locrian', 'Locrian #2', 'C / G', 'A, Bb, C, D, Eb, F, G'),
(14319, 2.00, 2.00, 'D7b9', 'D', '7', '#IV7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(14320, 0.00, 2.00, 'Gm7', 'G', 'm7', 'vii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(14320, 2.00, 2.00, 'Gm7/F', 'G', 'm7', 'vii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(14321, 0.00, 4.00, 'Em7b5', 'E', 'm7b5', 'bvi7b5', '컬러 코드', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(14322, 0.00, 4.00, 'A7b9', 'A', '7', 'bII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(14323, 0.00, 4.00, 'Fm7', 'F', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(14324, 0.00, 4.00, 'Bb7', 'Bb', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(14325, 0.00, 4.00, 'Bbm7', 'Bb', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(14326, 0.00, 2.00, 'Bm7', 'B', 'm7', 'biii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(14326, 2.00, 2.00, 'E7', 'E', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(14327, 0.00, 4.00, 'Bbm7', 'Bb', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(14328, 0.00, 2.00, 'Bm7', 'B', 'm7', 'biii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(14328, 2.00, 2.00, 'E7', 'E', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(14329, 0.00, 4.00, 'Cm7b5', 'C', 'm7b5', 'iii7b5', '토닉 대리', 'Locrian', 'Locrian #2', 'Eb / Bb', 'C, Db, Eb, F, Gb, Ab, Bb'),
(14330, 0.00, 4.00, 'F7b13', 'F', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(14331, 0.00, 4.00, 'Bbm7b5', 'Bb', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'Db / Ab', 'Bb, Cb, Db, Eb, Fb, Gb, Ab'),
(14332, 0.00, 4.00, 'Eb7#9', 'Eb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db');

-- ---------------------------------------------------------------------
-- Blues for Alice (blues-for-alice)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(144, 'blues-for-alice', 'Blues for Alice', 'Charlie Parker', '', 'F Major', 210, '4/4', '12마디 블루스', '고급', 'jazz standard, bebop, bird blues, F major', '1951년 Charlie Parker의 ''버드 블루스''. 12마디 블루스의 매 마디에 ii–V를 끼워 넣어 Fmaj7–Em7b5–A7b9–Dm7–G7–Cm7–F7–Bb7–Bbm7–Eb7–Am7–D7–Abm7–Db7–Gm7–C7로 반음씩 내려갑니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(144, 'A', 'A', 1, 12, 'D Minor', '12마디지만 코드는 30개. ii–V가 마디마다 반음씩 내려가는 ''버드 블루스'' 진행입니다.', 1);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(14401, 144, 1, 'A', 'D Minor', 'Fmaj7', 'D Minor의 bIIImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(14402, 144, 2, 'A', 'D Minor', 'Em7b5 / A7b9', 'D Minor의 ii7b5→V7. D를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Em7b5)'),
(14403, 144, 3, 'A', 'D Minor', 'Dm7 / G7', 'D Minor의 i7→IV7, ii–V(2-5) 진행. 다음 C 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Dm7)'),
(14404, 144, 4, 'A', 'D Minor', 'Cm7 / F7', 'D Minor의 bvii7→bIII7, ii–V(2-5) 진행. 다음 Bb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(14405, 144, 5, 'A', 'Ab Major', 'Bb7', 'Ab Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(14406, 144, 6, 'A', 'Ab Major', 'Bbm7 / Eb7', 'Ab Major의 ii7→V7, 기본 ii–V. Ab 코드를 향하는 흐름으로, Eb7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Bbm7)'),
(14407, 144, 7, 'A', 'Ab Major', 'Am7 / D7', 'Ab Major의 bii7→#IV7, ii–V(2-5) 진행. G 코드를 향하는 흐름으로, D7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)'),
(14408, 144, 8, 'A', 'Ab Major', 'Abm7 / Db7', 'Ab Major의 i7→IV7, ii–V(2-5) 진행. Gb 코드를 향하는 흐름으로, Db7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Abm7)'),
(14409, 144, 9, 'A', 'F Major', 'Gm7', 'F Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Gm7)'),
(14410, 144, 10, 'A', 'F Major', 'C7', 'F Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (C7)'),
(14411, 144, 11, 'A', 'F Major', 'Am7 / Dm7', 'F Major의 iii7(토닉 대리) → vi7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Am7)'),
(14412, 144, 12, 'A', 'F Major', 'Gm7 / C7', 'F Major의 ii7→V7, 기본 ii–V. F 코드를 향하는 흐름으로, C7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(14401, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'bIIImaj7', '컬러 코드', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(14402, 0.00, 2.00, 'Em7b5', 'E', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(14402, 2.00, 2.00, 'A7b9', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(14403, 0.00, 2.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(14403, 2.00, 2.00, 'G7', 'G', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(14404, 0.00, 2.00, 'Cm7', 'C', 'm7', 'bvii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(14404, 2.00, 2.00, 'F7', 'F', '7', 'bIII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(14405, 0.00, 4.00, 'Bb7', 'Bb', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(14406, 0.00, 2.00, 'Bbm7', 'Bb', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(14406, 2.00, 2.00, 'Eb7', 'Eb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(14407, 0.00, 2.00, 'Am7', 'A', 'm7', 'bii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(14407, 2.00, 2.00, 'D7', 'D', '7', '#IV7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(14408, 0.00, 2.00, 'Abm7', 'Ab', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(14408, 2.00, 2.00, 'Db7', 'Db', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(14409, 0.00, 4.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(14410, 0.00, 4.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(14411, 0.00, 2.00, 'Am7', 'A', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(14411, 2.00, 2.00, 'Dm7', 'D', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(14412, 0.00, 2.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(14412, 2.00, 2.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb');

-- ---------------------------------------------------------------------
-- Au Privave (au-privave)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(145, 'au-privave', 'Au Privave', 'Charlie Parker', '', 'F Major', 200, '4/4', '12마디 블루스', '중급', 'jazz standard, bebop, blues, F major', '1949년 Charlie Parker의 12마디 블루스. F7–Bb7–F7–Cm7–F7로 시작해 8마디째 Am7–D7, 11마디째 F7–D7–Gm7–C7로 도는 단순하지만 정통적인 비밥 블루스입니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(145, 'A', 'A', 1, 12, 'G Minor', 'F7–Bb7–F7–Cm7 F7 / Bb7–Bo7–F7–Am7 D7 / Gm7–C7–F7 D7–Gm7 C7. 6마디째 Bo7이 포인트.', 1);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(14501, 145, 1, 'A', 'Bb Major', 'F7', 'Bb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (F7)'),
(14502, 145, 2, 'A', 'Bb Major', 'Bb7', 'Bb Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(14503, 145, 3, 'A', 'Bb Major', 'F7', 'Bb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (F7)'),
(14504, 145, 4, 'A', 'Bb Major', 'Cm7 / F7', 'Bb Major의 ii7→V7, 기본 ii–V. 다음 Bb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Cm7)'),
(14505, 145, 5, 'A', 'G Minor', 'Bb7', 'G Minor의 bIII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(14506, 145, 6, 'A', 'G Minor', 'Bdim7', 'G Minor의 iii°7(패싱 디미니시드). 근음 없는 도미넌트 7(b9)처럼 다음 코드로 해결됩니다.', '4번줄 루트 (Bdim7)'),
(14507, 145, 7, 'A', 'G Minor', 'F7', 'G Minor의 bVII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (F7)'),
(14508, 145, 8, 'A', 'G Minor', 'Am7 / D7', 'G Minor의 ii7→V7, 기본 ii–V. 다음 G 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)'),
(14509, 145, 9, 'A', 'G Minor', 'Gm7', 'G Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(14510, 145, 10, 'A', 'G Minor', 'C7', 'G Minor의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (C7)'),
(14511, 145, 11, 'A', 'G Minor', 'F7 / D7', 'G Minor의 bVII7(컬러 코드) → V7(도미넌트). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Shell (F7)'),
(14512, 145, 12, 'A', 'G Minor', 'Gm7 / C7', 'G Minor의 i7→IV7, ii–V(2-5) 진행. F 코드를 향하는 흐름으로, C7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(14501, 0.00, 4.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(14502, 0.00, 4.00, 'Bb7', 'Bb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(14503, 0.00, 4.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(14504, 0.00, 2.00, 'Cm7', 'C', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(14504, 2.00, 2.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(14505, 0.00, 4.00, 'Bb7', 'Bb', '7', 'bIII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(14506, 0.00, 4.00, 'Bdim7', 'B', 'dim7', 'iii°7', '토닉 대리', 'Whole-Half Diminished', 'Half-Whole Diminished', 'D / Ab', 'B, C#, D, E, F, G, G#, A#'),
(14507, 0.00, 4.00, 'F7', 'F', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(14508, 0.00, 2.00, 'Am7', 'A', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(14508, 2.00, 2.00, 'D7', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(14509, 0.00, 4.00, 'Gm7', 'G', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(14510, 0.00, 4.00, 'C7', 'C', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(14511, 0.00, 2.00, 'F7', 'F', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(14511, 2.00, 2.00, 'D7', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(14512, 0.00, 2.00, 'Gm7', 'G', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(14512, 2.00, 2.00, 'C7', 'C', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb');

-- ---------------------------------------------------------------------
-- Straight, No Chaser (straight-no-chaser)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(146, 'straight-no-chaser', 'Straight, No Chaser', 'Thelonious Monk', '', 'Bb Major', 160, '4/4', '12마디 블루스', '중급', 'jazz standard, blues, Monk, Bb major', '1951년 Thelonious Monk의 12마디 블루스. Bb7–Eb7–Bb7–F7만으로 도는 단순한 진행이지만 4마디·4마디를 나눠 리프를 얹는 몽크 특유의 구성입니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(146, 'A', 'A', 1, 12, 'Bb Major', 'Bb7 두 마디 → Eb7 두 마디 → Bb7 두 마디 → F7 두 마디. 리프를 세 번 반복하는 구성.', 1);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(14601, 146, 1, 'A', 'Bb Major', 'Bb7', 'Bb Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(14602, 146, 2, 'A', 'Bb Major', 'Eb7', 'Bb Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Eb7)'),
(14603, 146, 3, 'A', 'Bb Major', 'Bb7', 'Bb Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(14604, 146, 4, 'A', 'Bb Major', 'Bb7', 'Bb Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(14605, 146, 5, 'A', 'Bb Major', 'Eb7', 'Bb Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Eb7)'),
(14606, 146, 6, 'A', 'Bb Major', 'Eb7', 'Bb Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Eb7)'),
(14607, 146, 7, 'A', 'Bb Major', 'Bb7', 'Bb Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(14608, 146, 8, 'A', 'Bb Major', 'Bb7', 'Bb Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(14609, 146, 9, 'A', 'Bb Major', 'F7', 'Bb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (F7)'),
(14610, 146, 10, 'A', 'Bb Major', 'F7', 'Bb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (F7)'),
(14611, 146, 11, 'A', 'Bb Major', 'Bb7', 'Bb Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(14612, 146, 12, 'A', 'Bb Major', 'F7', 'Bb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (F7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(14601, 0.00, 4.00, 'Bb7', 'Bb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(14602, 0.00, 4.00, 'Eb7', 'Eb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(14603, 0.00, 4.00, 'Bb7', 'Bb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(14604, 0.00, 4.00, 'Bb7', 'Bb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(14605, 0.00, 4.00, 'Eb7', 'Eb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(14606, 0.00, 4.00, 'Eb7', 'Eb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(14607, 0.00, 4.00, 'Bb7', 'Bb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(14608, 0.00, 4.00, 'Bb7', 'Bb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(14609, 0.00, 4.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(14610, 0.00, 4.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(14611, 0.00, 4.00, 'Bb7', 'Bb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(14612, 0.00, 4.00, 'F7', 'F', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb');

-- ---------------------------------------------------------------------
-- Mr. P.C. (mr-pc)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(147, 'mr-pc', 'Mr. P.C.', 'John Coltrane', '', 'C Minor', 200, '4/4', '12마디 단조 블루스', '고급', 'jazz standard, minor blues, Coltrane, C minor', '1959년 John Coltrane이 베이시스트 Paul Chambers에게 바친 12마디 단조 블루스. Cm7–Fm7–Ab7–G7b13으로 도는 단순한 골격 위에서 텐션을 마음껏 쓸 수 있습니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(147, 'A', 'A', 1, 12, 'C Minor', 'Cm7 4마디 → Fm7 2마디 → Cm7 2마디 → Ab7–G7b13–Cm7–Cm7. 9마디째 Ab7이 단조 블루스의 표식.', 1);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(14701, 147, 1, 'A', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(14702, 147, 2, 'A', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(14703, 147, 3, 'A', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(14704, 147, 4, 'A', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(14705, 147, 5, 'A', 'C Minor', 'Fm7', 'C Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(14706, 147, 6, 'A', 'C Minor', 'Fm7', 'C Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(14707, 147, 7, 'A', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(14708, 147, 8, 'A', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(14709, 147, 9, 'A', 'C Minor', 'Ab7', 'C Minor의 bVI7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Ab7)'),
(14710, 147, 10, 'A', 'C Minor', 'G7b13', 'C Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (G7b13)'),
(14711, 147, 11, 'A', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(14712, 147, 12, 'A', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(14701, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(14702, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(14703, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(14704, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(14705, 0.00, 4.00, 'Fm7', 'F', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(14706, 0.00, 4.00, 'Fm7', 'F', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(14707, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(14708, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(14709, 0.00, 4.00, 'Ab7', 'Ab', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(14710, 0.00, 4.00, 'G7b13', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(14711, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(14712, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb');

-- ---------------------------------------------------------------------
-- Equinox (equinox)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(148, 'equinox', 'Equinox', 'John Coltrane', '', 'C# Minor', 96, '4/4', '12마디 단조 블루스', '중급', 'jazz standard, minor blues, Coltrane, ballad, C# minor', '1960년 Coltrane의 느린 단조 블루스. C#m7–F#m7–A7#11–G#7으로 도는 12마디로, 9마디의 A7#11(반음 위 도미넌트)이 만들어내는 어두운 긴장이 곡의 표정입니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(148, 'A', 'A', 1, 12, 'C# Minor', 'C#m7 4마디 → F#m7 2마디 → C#m7 2마디 → A7#11–G#7–C#m7–C#m7.', 1);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(14801, 148, 1, 'A', 'C# Minor', 'C#m7', 'C# Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (C#m7)'),
(14802, 148, 2, 'A', 'C# Minor', 'C#m7', 'C# Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (C#m7)'),
(14803, 148, 3, 'A', 'C# Minor', 'C#m7', 'C# Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (C#m7)'),
(14804, 148, 4, 'A', 'C# Minor', 'C#m7', 'C# Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (C#m7)'),
(14805, 148, 5, 'A', 'C# Minor', 'F#m7', 'C# Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (F#m7)'),
(14806, 148, 6, 'A', 'C# Minor', 'F#m7', 'C# Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (F#m7)'),
(14807, 148, 7, 'A', 'C# Minor', 'C#m7', 'C# Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (C#m7)'),
(14808, 148, 8, 'A', 'C# Minor', 'C#m7', 'C# Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (C#m7)'),
(14809, 148, 9, 'A', 'C# Minor', 'A7#11', 'C# Minor의 bVI7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (A7#11)'),
(14810, 148, 10, 'A', 'C# Minor', 'G#7', 'C# Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (G#7)'),
(14811, 148, 11, 'A', 'C# Minor', 'C#m7', 'C# Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (C#m7)'),
(14812, 148, 12, 'A', 'C# Minor', 'C#m7', 'C# Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (C#m7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(14801, 0.00, 4.00, 'C#m7', 'C#', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'E / B', 'C#, D#, E, F#, G#, A#, B'),
(14802, 0.00, 4.00, 'C#m7', 'C#', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'E / B', 'C#, D#, E, F#, G#, A#, B'),
(14803, 0.00, 4.00, 'C#m7', 'C#', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'E / B', 'C#, D#, E, F#, G#, A#, B'),
(14804, 0.00, 4.00, 'C#m7', 'C#', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'E / B', 'C#, D#, E, F#, G#, A#, B'),
(14805, 0.00, 4.00, 'F#m7', 'F#', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'A / E', 'F#, G#, A, B, C#, D#, E'),
(14806, 0.00, 4.00, 'F#m7', 'F#', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'A / E', 'F#, G#, A, B, C#, D#, E'),
(14807, 0.00, 4.00, 'C#m7', 'C#', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'E / B', 'C#, D#, E, F#, G#, A#, B'),
(14808, 0.00, 4.00, 'C#m7', 'C#', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'E / B', 'C#, D#, E, F#, G#, A#, B'),
(14809, 0.00, 4.00, 'A7#11', 'A', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(14810, 0.00, 4.00, 'G#7', 'G#', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B# / F#', 'G#, A#, B#, C#, D#, E#, F#'),
(14811, 0.00, 4.00, 'C#m7', 'C#', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'E / B', 'C#, D#, E, F#, G#, A#, B'),
(14812, 0.00, 4.00, 'C#m7', 'C#', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'E / B', 'C#, D#, E, F#, G#, A#, B');

-- ---------------------------------------------------------------------
-- Birk's Works (birks-works)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(149, 'birks-works', 'Birk''s Works', 'Dizzy Gillespie', '', 'F Minor', 200, '4/4', '12마디 단조 블루스', '중급', 'jazz standard, bebop, minor blues, F minor', '1951년 Dizzy Gillespie의 단조 블루스. Fm6–Gm7b5–C7b9–Cm7b5–F7b9–Bbm7–Abm7–Db7의 반음과 5도권이 섞인 12마디로, 단조 블루스 중에서도 색이 진합니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(149, 'A', 'A', 1, 12, 'F Minor', 'Fm6–Gm7b5 C7b9–Fm6–Cm7b5 F7b9–Bbm7–Bbm7–Fm6–Fm6–Abm7 Db7–Gm7b5 C7b9–Fm6–Fm6.', 1);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(14901, 149, 1, 'A', 'F Minor', 'Fm6', 'F Minor의 i6(마이너 6th).', '4번줄 루트 (Fm6)'),
(14902, 149, 2, 'A', 'F Minor', 'Gm7b5 / C7b9', 'F Minor의 ii7b5→V7. F를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Gm7b5)'),
(14903, 149, 3, 'A', 'F Minor', 'Fm6', 'F Minor의 i6(마이너 6th).', '4번줄 루트 (Fm6)'),
(14904, 149, 4, 'A', 'F Minor', 'Cm7b5 / F7b9', 'F Minor의 v7b5→I7. Bb를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Cm7b5)'),
(14905, 149, 5, 'A', 'F Minor', 'Bbm7', 'F Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Bbm7)'),
(14906, 149, 6, 'A', 'F Minor', 'Bbm7', 'F Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Bbm7)'),
(14907, 149, 7, 'A', 'F Minor', 'Fm6', 'F Minor의 i6(마이너 6th).', '4번줄 루트 (Fm6)'),
(14908, 149, 8, 'A', 'F Minor', 'Fm6', 'F Minor의 i6(마이너 6th).', '4번줄 루트 (Fm6)'),
(14909, 149, 9, 'A', 'F Minor', 'Abm7 / Db7', 'F Minor의 biii7→bVI7, ii–V(2-5) 진행. Gb 코드를 향하는 흐름으로, Db7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Abm7)'),
(14910, 149, 10, 'A', 'F Minor', 'Gm7b5 / C7b9', 'F Minor의 ii7b5→V7. F를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Gm7b5)'),
(14911, 149, 11, 'A', 'F Minor', 'Fm6', 'F Minor의 i6(마이너 6th).', '4번줄 루트 (Fm6)'),
(14912, 149, 12, 'A', 'F Minor', 'Fm6', 'F Minor의 i6(마이너 6th).', '4번줄 루트 (Fm6)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(14901, 0.00, 4.00, 'Fm6', 'F', 'm6', 'i6', '토닉', 'Dorian', 'Dorian / Melodic Minor', 'Ab / D', 'F, G, Ab, Bb, C, D, Eb'),
(14902, 0.00, 2.00, 'Gm7b5', 'G', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'Bb / F', 'G, Ab, Bb, C, Db, Eb, F'),
(14902, 2.00, 2.00, 'C7b9', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(14903, 0.00, 4.00, 'Fm6', 'F', 'm6', 'i6', '토닉', 'Dorian', 'Dorian / Melodic Minor', 'Ab / D', 'F, G, Ab, Bb, C, D, Eb'),
(14904, 0.00, 2.00, 'Cm7b5', 'C', 'm7b5', 'v7b5', '도미넌트', 'Locrian', 'Locrian #2', 'Eb / Bb', 'C, Db, Eb, F, Gb, Ab, Bb'),
(14904, 2.00, 2.00, 'F7b9', 'F', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(14905, 0.00, 4.00, 'Bbm7', 'Bb', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(14906, 0.00, 4.00, 'Bbm7', 'Bb', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(14907, 0.00, 4.00, 'Fm6', 'F', 'm6', 'i6', '토닉', 'Dorian', 'Dorian / Melodic Minor', 'Ab / D', 'F, G, Ab, Bb, C, D, Eb'),
(14908, 0.00, 4.00, 'Fm6', 'F', 'm6', 'i6', '토닉', 'Dorian', 'Dorian / Melodic Minor', 'Ab / D', 'F, G, Ab, Bb, C, D, Eb'),
(14909, 0.00, 2.00, 'Abm7', 'Ab', 'm7', 'biii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(14909, 2.00, 2.00, 'Db7', 'Db', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(14910, 0.00, 2.00, 'Gm7b5', 'G', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'Bb / F', 'G, Ab, Bb, C, Db, Eb, F'),
(14910, 2.00, 2.00, 'C7b9', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(14911, 0.00, 4.00, 'Fm6', 'F', 'm6', 'i6', '토닉', 'Dorian', 'Dorian / Melodic Minor', 'Ab / D', 'F, G, Ab, Bb, C, D, Eb'),
(14912, 0.00, 4.00, 'Fm6', 'F', 'm6', 'i6', '토닉', 'Dorian', 'Dorian / Melodic Minor', 'Ab / D', 'F, G, Ab, Bb, C, D, Eb');

-- ---------------------------------------------------------------------
-- Body and Soul (body-and-soul)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(150, 'body-and-soul', 'Body and Soul', 'Johnny Green', '', 'Db Major', 66, '4/4', '32마디 A–A–B–A', '중급', 'jazz standard, ballad, Db major', '1930년 Johnny Green의 발라드. Ebm7–Bb7b13–Ebm7–Ab7–Dbmaj7–Gb7–Fm7–Eo7으로 이어지는 8마디가 두 번, 브리지는 Dmaj7로 반음 위에 올라섰다가 Dm7–G7로 내려오는 8마디입니다. 재즈 발라드의 화성 교과서로 꼽힙니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(150, 'A1', 'A1', 1, 8, 'Db Major', 'Ebm7–Bb7b13–Ebm7–Ab7–Dbmaj7–Gb7–Fm7–Eo7. iv–bVII7–I의 반음 이동이 계속됩니다.', 1),
(150, 'A2', 'A2', 9, 16, 'Db Major', '', 2),
(150, 'B', 'B', 17, 24, 'D Major', 'Dmaj7로 반음 위에 올라섰다가 Dm7–G7–Cmaj7–Ebo7로 내려오는 8마디 브리지.', 3),
(150, 'A3', 'A3', 25, 32, 'Db Major', 'A를 다시 가고 Db6–Gb7–Fm7b5–Bb7로 착지하는 마지막 8마디.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(15001, 150, 1, 'A1', 'Db Major', 'Ebm7 / Bb7b13', 'Db Major의 ii7(서브도미넌트) → VI7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Ebm7)'),
(15002, 150, 2, 'A1', 'Db Major', 'Ebm7 / Ab7', 'Db Major의 ii7→V7, 기본 ii–V. 다음 Db 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Ebm7)'),
(15003, 150, 3, 'A1', 'Db Major', 'Dbmaj7 / Gb7', 'Db Major의 Imaj7(토닉) → IV7(서브도미넌트). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (Dbmaj7)'),
(15004, 150, 4, 'A1', 'Db Major', 'Fm7 / Edim7', 'Db Major의 iii7(토닉 대리) → biii°7(컬러 코드). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Fm7)'),
(15005, 150, 5, 'A1', 'Db Major', 'Ebm7 / Ebm7/Db', 'Db Major의 ii7(서브도미넌트) → ii7(서브도미넌트). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Ebm7)'),
(15006, 150, 6, 'A1', 'Db Major', 'Cm7b5 / F7b9', 'Db Major의 vii7b5→III7. Bb를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Cm7b5)'),
(15007, 150, 7, 'A1', 'Db Major', 'Bbm7 / Ebm7 / Ab7', 'Db Major의 vi7. 토닉 대리 컬러로, 같은 조의 3도·5도를 공통음으로 쓸 수 있습니다.', '5번줄 루트 Shell (Bbm7)'),
(15008, 150, 8, 'A1', 'Db Major', 'Db6 / Gb7 / Fm7b5 / Bb7', 'Db Major의 I6(식스th (6)).', '4번줄 루트 (Db6)'),
(15009, 150, 9, 'A2', 'Db Major', 'Ebm7 / Bb7b13', 'Db Major의 ii7(서브도미넌트) → VI7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Ebm7)'),
(15010, 150, 10, 'A2', 'Db Major', 'Ebm7 / Ab7', 'Db Major의 ii7→V7, 기본 ii–V. 다음 Db 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Ebm7)'),
(15011, 150, 11, 'A2', 'Db Major', 'Dbmaj7 / Gb7', 'Db Major의 Imaj7(토닉) → IV7(서브도미넌트). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (Dbmaj7)'),
(15012, 150, 12, 'A2', 'Db Major', 'Fm7 / Edim7', 'Db Major의 iii7(토닉 대리) → biii°7(컬러 코드). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Fm7)'),
(15013, 150, 13, 'A2', 'Db Major', 'Ebm7 / Ebm7/Db', 'Db Major의 ii7(서브도미넌트) → ii7(서브도미넌트). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Ebm7)'),
(15014, 150, 14, 'A2', 'Db Major', 'Cm7b5 / F7b9', 'Db Major의 vii7b5→III7. Bb를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Cm7b5)'),
(15015, 150, 15, 'A2', 'Db Major', 'Bbm7 / Ebm7 / Ab7', 'Db Major의 vi7. 토닉 대리 컬러로, 같은 조의 3도·5도를 공통음으로 쓸 수 있습니다.', '5번줄 루트 Shell (Bbm7)'),
(15016, 150, 16, 'A2', 'Db Major', 'Db6 / Em7 / A7', 'Db Major의 I6(식스th (6)).', '4번줄 루트 (Db6)'),
(15017, 150, 17, 'B', 'D Major', 'Dmaj7 / Em7', 'D Major의 Imaj7(토닉) → ii7(서브도미넌트). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (Dmaj7)'),
(15018, 150, 18, 'B', 'D Major', 'Dmaj7/F# / Gm7 / C7', 'D Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Dmaj7/F#)'),
(15019, 150, 19, 'B', 'D Major', 'F#m7 / Bm7 / Em7 / A7', 'D Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (F#m7)'),
(15020, 150, 20, 'B', 'D Major', 'Dmaj7', 'D Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Dmaj7)'),
(15021, 150, 21, 'B', 'D Major', 'Dm7 / G7', 'D Major의 i7→IV7, ii–V(2-5) 진행. C 코드를 향하는 흐름으로, G7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Dm7)'),
(15022, 150, 22, 'B', 'D Major', 'Em7 / Ebdim7', 'D Major의 ii7(서브도미넌트) → bii°7(컬러 코드). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Em7)'),
(15023, 150, 23, 'B', 'D Major', 'Dm7 / G7', 'D Major의 i7→IV7, ii–V(2-5) 진행. 다음 C 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Dm7)'),
(15024, 150, 24, 'B', 'D Major', 'C7 / B7 / Bb7', 'D Major의 bVII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (C7)'),
(15025, 150, 25, 'A3', 'Db Major', 'Ebm7 / Bb7b13', 'Db Major의 ii7(서브도미넌트) → VI7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Ebm7)'),
(15026, 150, 26, 'A3', 'Db Major', 'Ebm7 / Ab7', 'Db Major의 ii7→V7, 기본 ii–V. 다음 Db 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Ebm7)'),
(15027, 150, 27, 'A3', 'Db Major', 'Dbmaj7 / Gb7', 'Db Major의 Imaj7(토닉) → IV7(서브도미넌트). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (Dbmaj7)'),
(15028, 150, 28, 'A3', 'Db Major', 'Fm7 / Edim7', 'Db Major의 iii7(토닉 대리) → biii°7(컬러 코드). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Fm7)'),
(15029, 150, 29, 'A3', 'Db Major', 'Ebm7 / Ebm7/Db', 'Db Major의 ii7(서브도미넌트) → ii7(서브도미넌트). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Ebm7)'),
(15030, 150, 30, 'A3', 'Db Major', 'Cm7b5 / F7b9', 'Db Major의 vii7b5→III7. Bb를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Cm7b5)'),
(15031, 150, 31, 'A3', 'Db Major', 'Bbm7 / Ebm7 / Ab7', 'Db Major의 vi7. 토닉 대리 컬러로, 같은 조의 3도·5도를 공통음으로 쓸 수 있습니다.', '5번줄 루트 Shell (Bbm7)'),
(15032, 150, 32, 'A3', 'Db Major', 'Db6 / Gb7 / Fm7b5 / Bb7', 'Db Major의 I6(식스th (6)).', '4번줄 루트 (Db6)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(15001, 0.00, 2.00, 'Ebm7', 'Eb', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(15001, 2.00, 2.00, 'Bb7b13', 'Bb', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(15002, 0.00, 2.00, 'Ebm7', 'Eb', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(15002, 2.00, 2.00, 'Ab7', 'Ab', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(15003, 0.00, 2.00, 'Dbmaj7', 'Db', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F / C', 'Db, Eb, F, Gb, Ab, Bb, C'),
(15003, 2.00, 2.00, 'Gb7', 'Gb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'Bb / Fb', 'Gb, Ab, Bb, Cb, Db, Eb, Fb'),
(15004, 0.00, 2.00, 'Fm7', 'F', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(15004, 2.00, 2.00, 'Edim7', 'E', 'dim7', 'biii°7', '컬러 코드', 'Whole-Half Diminished', 'Half-Whole Diminished', 'G / Db', 'E, F#, G, A, Bb, C, C#, D#'),
(15005, 0.00, 2.00, 'Ebm7', 'Eb', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(15005, 2.00, 2.00, 'Ebm7/Db', 'Eb', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(15006, 0.00, 2.00, 'Cm7b5', 'C', 'm7b5', 'vii7b5', '컬러 코드', 'Locrian', 'Locrian #2', 'Eb / Bb', 'C, Db, Eb, F, Gb, Ab, Bb'),
(15006, 2.00, 2.00, 'F7b9', 'F', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(15007, 0.00, 1.33, 'Bbm7', 'Bb', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(15007, 1.33, 1.33, 'Ebm7', 'Eb', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(15007, 2.67, 1.33, 'Ab7', 'Ab', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(15008, 0.00, 1.00, 'Db6', 'Db', '6', 'I6', '토닉', 'Ionian', 'Major Pentatonic / 6th', 'F / Bb', 'Db, Eb, F, Gb, Ab, Bb, C'),
(15008, 1.00, 1.00, 'Gb7', 'Gb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'Bb / Fb', 'Gb, Ab, Bb, Cb, Db, Eb, Fb'),
(15008, 2.00, 1.00, 'Fm7b5', 'F', 'm7b5', 'iii7b5', '토닉 대리', 'Locrian', 'Locrian #2', 'Ab / Eb', 'F, Gb, Ab, Bb, Cb, Db, Eb'),
(15008, 3.00, 1.00, 'Bb7', 'Bb', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(15009, 0.00, 2.00, 'Ebm7', 'Eb', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(15009, 2.00, 2.00, 'Bb7b13', 'Bb', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(15010, 0.00, 2.00, 'Ebm7', 'Eb', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(15010, 2.00, 2.00, 'Ab7', 'Ab', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(15011, 0.00, 2.00, 'Dbmaj7', 'Db', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F / C', 'Db, Eb, F, Gb, Ab, Bb, C'),
(15011, 2.00, 2.00, 'Gb7', 'Gb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'Bb / Fb', 'Gb, Ab, Bb, Cb, Db, Eb, Fb'),
(15012, 0.00, 2.00, 'Fm7', 'F', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(15012, 2.00, 2.00, 'Edim7', 'E', 'dim7', 'biii°7', '컬러 코드', 'Whole-Half Diminished', 'Half-Whole Diminished', 'G / Db', 'E, F#, G, A, Bb, C, C#, D#'),
(15013, 0.00, 2.00, 'Ebm7', 'Eb', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(15013, 2.00, 2.00, 'Ebm7/Db', 'Eb', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(15014, 0.00, 2.00, 'Cm7b5', 'C', 'm7b5', 'vii7b5', '컬러 코드', 'Locrian', 'Locrian #2', 'Eb / Bb', 'C, Db, Eb, F, Gb, Ab, Bb'),
(15014, 2.00, 2.00, 'F7b9', 'F', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(15015, 0.00, 1.33, 'Bbm7', 'Bb', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(15015, 1.33, 1.33, 'Ebm7', 'Eb', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(15015, 2.67, 1.33, 'Ab7', 'Ab', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(15016, 0.00, 1.33, 'Db6', 'Db', '6', 'I6', '토닉', 'Ionian', 'Major Pentatonic / 6th', 'F / Bb', 'Db, Eb, F, Gb, Ab, Bb, C'),
(15016, 1.33, 1.33, 'Em7', 'E', 'm7', 'biii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(15016, 2.67, 1.33, 'A7', 'A', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(15017, 0.00, 2.00, 'Dmaj7', 'D', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F# / C#', 'D, E, F#, G, A, B, C#'),
(15017, 2.00, 2.00, 'Em7', 'E', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(15018, 0.00, 1.33, 'Dmaj7/F#', 'D', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F# / C#', 'D, E, F#, G, A, B, C#'),
(15018, 1.33, 1.33, 'Gm7', 'G', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(15018, 2.67, 1.33, 'C7', 'C', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(15019, 0.00, 1.00, 'F#m7', 'F#', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'A / E', 'F#, G#, A, B, C#, D#, E'),
(15019, 1.00, 1.00, 'Bm7', 'B', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(15019, 2.00, 1.00, 'Em7', 'E', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(15019, 3.00, 1.00, 'A7', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(15020, 0.00, 4.00, 'Dmaj7', 'D', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F# / C#', 'D, E, F#, G, A, B, C#'),
(15021, 0.00, 2.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(15021, 2.00, 2.00, 'G7', 'G', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(15022, 0.00, 2.00, 'Em7', 'E', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(15022, 2.00, 2.00, 'Ebdim7', 'Eb', 'dim7', 'bii°7', '컬러 코드', 'Whole-Half Diminished', 'Half-Whole Diminished', 'Gb / Dbb', 'Eb, F, Gb, Ab, Bbb, Cb, C, D'),
(15023, 0.00, 2.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(15023, 2.00, 2.00, 'G7', 'G', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(15024, 0.00, 1.33, 'C7', 'C', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(15024, 1.33, 1.33, 'B7', 'B', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D# / A', 'B, C#, D#, E, F#, G#, A'),
(15024, 2.67, 1.33, 'Bb7', 'Bb', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(15025, 0.00, 2.00, 'Ebm7', 'Eb', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(15025, 2.00, 2.00, 'Bb7b13', 'Bb', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(15026, 0.00, 2.00, 'Ebm7', 'Eb', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(15026, 2.00, 2.00, 'Ab7', 'Ab', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(15027, 0.00, 2.00, 'Dbmaj7', 'Db', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F / C', 'Db, Eb, F, Gb, Ab, Bb, C'),
(15027, 2.00, 2.00, 'Gb7', 'Gb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'Bb / Fb', 'Gb, Ab, Bb, Cb, Db, Eb, Fb'),
(15028, 0.00, 2.00, 'Fm7', 'F', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(15028, 2.00, 2.00, 'Edim7', 'E', 'dim7', 'biii°7', '컬러 코드', 'Whole-Half Diminished', 'Half-Whole Diminished', 'G / Db', 'E, F#, G, A, Bb, C, C#, D#'),
(15029, 0.00, 2.00, 'Ebm7', 'Eb', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(15029, 2.00, 2.00, 'Ebm7/Db', 'Eb', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(15030, 0.00, 2.00, 'Cm7b5', 'C', 'm7b5', 'vii7b5', '컬러 코드', 'Locrian', 'Locrian #2', 'Eb / Bb', 'C, Db, Eb, F, Gb, Ab, Bb'),
(15030, 2.00, 2.00, 'F7b9', 'F', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(15031, 0.00, 1.33, 'Bbm7', 'Bb', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(15031, 1.33, 1.33, 'Ebm7', 'Eb', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(15031, 2.67, 1.33, 'Ab7', 'Ab', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(15032, 0.00, 1.00, 'Db6', 'Db', '6', 'I6', '토닉', 'Ionian', 'Major Pentatonic / 6th', 'F / Bb', 'Db, Eb, F, Gb, Ab, Bb, C'),
(15032, 1.00, 1.00, 'Gb7', 'Gb', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'Bb / Fb', 'Gb, Ab, Bb, Cb, Db, Eb, Fb'),
(15032, 2.00, 1.00, 'Fm7b5', 'F', 'm7b5', 'iii7b5', '토닉 대리', 'Locrian', 'Locrian #2', 'Ab / Eb', 'F, Gb, Ab, Bb, Cb, Db, Eb'),
(15032, 3.00, 1.00, 'Bb7', 'Bb', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab');

-- ---------------------------------------------------------------------
-- 'Round Midnight (round-midnight)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(151, 'round-midnight', '''Round Midnight', 'Thelonious Monk', '', 'Eb Minor', 66, '4/4', '32마디 (인트로 8 + A–B–A + 코다)', '고급', 'jazz standard, ballad, Monk, Eb minor', '1944년 Thelonious Monk의 발라드. Ebm7–Ebm7/Db–Cm7b5–F7b9–Bbm7–Ebm7–Ab7로 반음씩 기어가는 A, Cm7b5–B7#11–Bb7#11로 반음 위아래를 오가는 B, 그리고 마지막에 Ebmaj7#11로 끝나는 코다가 있습니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(151, 'Intro', 'Intro', 1, 8, 'Eb Minor', 'Am7b5–D7#9–Gm7b5–C7#9–Fm7b5–Bb7#9–Ebm7–Ab7–Db7–Gb7–B7–Bb7#5. 반음씩 내려오는 인트로.', 1),
(151, 'A1', 'A1', 9, 16, 'Eb Minor', 'Ebm7–Ebm7/Db–Cm7b5–F7b9–Bbm7–Ebm7–Ab7. iv–iii–ii–V–i의 하행이 곡의 뼈대입니다.', 2),
(151, 'B', 'B', 17, 24, 'Eb Minor', 'Cm7b5–B7#11–Bb7#11이 두 번, Abm7–Fm7–Bb7로 이어지는 브리지.', 3),
(151, 'A2', 'A2', 25, 32, 'Eb Minor', '', 4),
(151, 'Coda', 'Coda', 33, 41, 'Eb Minor', 'Cm7b5–F7–F#m7–B7–Bm7–E7–Fm7–Bb7–Eb–Ab–Db–Gb–Bb7b5b9–Ebmaj7#11로 끝나는 코다.', 5);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(15101, 151, 1, 'Intro', 'Eb Minor', 'Am7b5', 'Eb Minor의 #iv7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Am7b5)'),
(15102, 151, 2, 'Intro', 'Eb Minor', 'D7#9', 'Eb Minor의 VII7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (D7#9)'),
(15103, 151, 3, 'Intro', 'Eb Minor', 'Gm7b5', 'Eb Minor의 iii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Gm7b5)'),
(15104, 151, 4, 'Intro', 'Eb Minor', 'C7#9', 'Eb Minor의 VI7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (C7#9)'),
(15105, 151, 5, 'Intro', 'Eb Minor', 'Fm7b5', 'Eb Minor의 ii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Fm7b5)'),
(15106, 151, 6, 'Intro', 'Eb Minor', 'Bb7#9', 'Eb Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Bb7#9)'),
(15107, 151, 7, 'Intro', 'Eb Minor', 'Ebm7 / Ab7 / Db7', 'Eb Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Ebm7)'),
(15108, 151, 8, 'Intro', 'Eb Minor', 'Gb7 / B7 / Bb7#5', 'Eb Minor의 bIII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Gb7)'),
(15109, 151, 9, 'A1', 'Eb Minor', 'Ebm7 / Ebm7/Db', 'Eb Minor의 i7(토닉) → i7(토닉). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Ebm7)'),
(15110, 151, 10, 'A1', 'Eb Minor', 'Cdim7 / Abm7 / Db7', 'Eb Minor의 vi°7(패싱 디미니시드). 근음 없는 도미넌트 7(b9)처럼 다음 코드로 해결됩니다.', '4번줄 루트 (Cdim7)'),
(15111, 151, 11, 'A1', 'Eb Minor', 'Ebm6', 'Eb Minor의 i6(마이너 6th).', '4번줄 루트 (Ebm6)'),
(15112, 151, 12, 'A1', 'Eb Minor', 'Bm7 / E7 / Bbm7 / Eb7', 'Eb Minor의 bvi7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Bm7)'),
(15113, 151, 13, 'A1', 'Eb Minor', 'Abm7 / Db7', 'Eb Minor의 iv7→bVII7, ii–V(2-5) 진행. Gb 코드를 향하는 흐름으로, Db7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Abm7)'),
(15114, 151, 14, 'A1', 'Eb Minor', 'Ebm7 / Ab7', 'Eb Minor의 i7→IV7, ii–V(2-5) 진행. Db 코드를 향하는 흐름으로, Ab7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Ebm7)'),
(15115, 151, 15, 'A1', 'Eb Minor', 'Cm7b5 / B7#11', 'Eb Minor의 vi7b5(토닉 대리) → bVI7(컬러 코드). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Drop 3 (Cm7b5)'),
(15116, 151, 16, 'A1', 'Eb Minor', 'Bb7', 'Eb Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Bb7)'),
(15117, 151, 17, 'B', 'Eb Minor', 'Cm7b5 / B7#11', 'Eb Minor의 vi7b5(토닉 대리) → bVI7(컬러 코드). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Drop 3 (Cm7b5)'),
(15118, 151, 18, 'B', 'Eb Minor', 'Bb7#11', 'Eb Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Bb7#11)'),
(15119, 151, 19, 'B', 'Eb Minor', 'Cm7b5 / B7#11', 'Eb Minor의 vi7b5(토닉 대리) → bVI7(컬러 코드). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Drop 3 (Cm7b5)'),
(15120, 151, 20, 'B', 'Eb Minor', 'Bb7#11', 'Eb Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Bb7#11)'),
(15121, 151, 21, 'B', 'Eb Minor', 'Abm7 / Fm7 / Bb7', 'Eb Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Abm7)'),
(15122, 151, 22, 'B', 'Eb Minor', 'Cm7b5 / F7', 'Eb Minor의 vi7b5→II7. Bb를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Cm7b5)'),
(15123, 151, 23, 'B', 'Eb Minor', 'Db9 / B9', 'Eb Minor의 bVII7(컬러 코드) → bVI7(컬러 코드). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Shell (Db9)'),
(15124, 151, 24, 'B', 'Eb Minor', 'Abm7 / Fm7 / Bb7', 'Eb Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Abm7)'),
(15125, 151, 25, 'A2', 'Eb Minor', 'Ebm7 / Ebm7/Db', 'Eb Minor의 i7(토닉) → i7(토닉). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Ebm7)'),
(15126, 151, 26, 'A2', 'Eb Minor', 'Cdim7 / Abm7 / Db7', 'Eb Minor의 vi°7(패싱 디미니시드). 근음 없는 도미넌트 7(b9)처럼 다음 코드로 해결됩니다.', '4번줄 루트 (Cdim7)'),
(15127, 151, 27, 'A2', 'Eb Minor', 'Ebm6', 'Eb Minor의 i6(마이너 6th).', '4번줄 루트 (Ebm6)'),
(15128, 151, 28, 'A2', 'Eb Minor', 'Bm7 / E7 / Bbm7 / Eb7', 'Eb Minor의 bvi7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Bm7)'),
(15129, 151, 29, 'A2', 'Eb Minor', 'Abm7 / Db7', 'Eb Minor의 iv7→bVII7, ii–V(2-5) 진행. Gb 코드를 향하는 흐름으로, Db7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Abm7)'),
(15130, 151, 30, 'A2', 'Eb Minor', 'Ebm7 / Ab7', 'Eb Minor의 i7→IV7, ii–V(2-5) 진행. Db 코드를 향하는 흐름으로, Ab7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Ebm7)'),
(15131, 151, 31, 'A2', 'Eb Minor', 'Cm7b5 / B7 / Bb7sus', 'Eb Minor의 vi7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Cm7b5)'),
(15132, 151, 32, 'A2', 'Eb Minor', 'Eb6', 'Eb Minor의 I6(식스th (6)).', '4번줄 루트 (Eb6)'),
(15133, 151, 33, 'Coda', 'Eb Minor', 'Cm7b5 / F7', 'Eb Minor의 vi7b5→II7. Bb를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Cm7b5)'),
(15134, 151, 34, 'Coda', 'Eb Minor', 'Cm7b5 / F7', 'Eb Minor의 vi7b5→II7. Bb를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Cm7b5)'),
(15135, 151, 35, 'Coda', 'Eb Minor', 'F#m7 / B7', 'Eb Minor의 biii7→bVI7, ii–V(2-5) 진행. E 코드를 향하는 흐름으로, B7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (F#m7)'),
(15136, 151, 36, 'Coda', 'Eb Minor', 'F#m7 / B7', 'Eb Minor의 biii7→bVI7, ii–V(2-5) 진행. E 코드를 향하는 흐름으로, B7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (F#m7)'),
(15137, 151, 37, 'Coda', 'Eb Minor', 'Bm7 / E7', 'Eb Minor의 bvi7→bII7, ii–V(2-5) 진행. A 코드를 향하는 흐름으로, E7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Bm7)'),
(15138, 151, 38, 'Coda', 'Eb Minor', 'Fm7 / Bb7', 'Eb Minor의 ii7→V7, 기본 ii–V. 다음 Eb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Fm7)'),
(15139, 151, 39, 'Coda', 'Eb Minor', 'Eb / Ab / Db / Gb', 'Eb Minor의 I(메이저 트라이어드).', '4번줄 루트 (Eb)'),
(15140, 151, 40, 'Coda', 'Eb Minor', 'Bb7b5b9', 'Eb Minor의 V7b5(b5 도미넌트).', '4번줄 루트 (Bb7b5b9)'),
(15141, 151, 41, 'Coda', 'Eb Minor', 'Ebmaj7#11', 'Eb Minor의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7#11)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(15101, 0.00, 4.00, 'Am7b5', 'A', 'm7b5', '#iv7b5', '컬러 코드', 'Locrian', 'Locrian #2', 'C / G', 'A, Bb, C, D, Eb, F, G'),
(15102, 0.00, 4.00, 'D7#9', 'D', '7', 'VII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(15103, 0.00, 4.00, 'Gm7b5', 'G', 'm7b5', 'iii7b5', '토닉 대리', 'Locrian', 'Locrian #2', 'Bb / F', 'G, Ab, Bb, C, Db, Eb, F'),
(15104, 0.00, 4.00, 'C7#9', 'C', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(15105, 0.00, 4.00, 'Fm7b5', 'F', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'Ab / Eb', 'F, Gb, Ab, Bb, Cb, Db, Eb'),
(15106, 0.00, 4.00, 'Bb7#9', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(15107, 0.00, 1.33, 'Ebm7', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(15107, 1.33, 1.33, 'Ab7', 'Ab', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(15107, 2.67, 1.33, 'Db7', 'Db', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(15108, 0.00, 1.33, 'Gb7', 'Gb', '7', 'bIII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'Bb / Fb', 'Gb, Ab, Bb, Cb, Db, Eb, Fb'),
(15108, 1.33, 1.33, 'B7', 'B', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D# / A', 'B, C#, D#, E, F#, G#, A'),
(15108, 2.67, 1.33, 'Bb7#5', 'Bb', '7#5', 'V7#5', '도미넌트', 'Altered', 'Whole Tone', 'D / Ab', 'Bb, Cb, Db, Ebb, Fb, Gb, Ab'),
(15109, 0.00, 2.00, 'Ebm7', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(15109, 2.00, 2.00, 'Ebm7/Db', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(15110, 0.00, 1.33, 'Cdim7', 'C', 'dim7', 'vi°7', '토닉 대리', 'Whole-Half Diminished', 'Half-Whole Diminished', 'Eb / Bbb', 'C, D, Eb, F, Gb, Ab, A, B'),
(15110, 1.33, 1.33, 'Abm7', 'Ab', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(15110, 2.67, 1.33, 'Db7', 'Db', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(15111, 0.00, 4.00, 'Ebm6', 'Eb', 'm6', 'i6', '토닉', 'Dorian', 'Dorian / Melodic Minor', 'Gb / C', 'Eb, F, Gb, Ab, Bb, C, Db'),
(15112, 0.00, 1.00, 'Bm7', 'B', 'm7', 'bvi7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(15112, 1.00, 1.00, 'E7', 'E', '7', 'bII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(15112, 2.00, 1.00, 'Bbm7', 'Bb', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(15112, 3.00, 1.00, 'Eb7', 'Eb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(15113, 0.00, 2.00, 'Abm7', 'Ab', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(15113, 2.00, 2.00, 'Db7', 'Db', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(15114, 0.00, 2.00, 'Ebm7', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(15114, 2.00, 2.00, 'Ab7', 'Ab', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(15115, 0.00, 2.00, 'Cm7b5', 'C', 'm7b5', 'vi7b5', '토닉 대리', 'Locrian', 'Locrian #2', 'Eb / Bb', 'C, Db, Eb, F, Gb, Ab, Bb'),
(15115, 2.00, 2.00, 'B7#11', 'B', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D# / A', 'B, C#, D#, E, F#, G#, A'),
(15116, 0.00, 4.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(15117, 0.00, 2.00, 'Cm7b5', 'C', 'm7b5', 'vi7b5', '토닉 대리', 'Locrian', 'Locrian #2', 'Eb / Bb', 'C, Db, Eb, F, Gb, Ab, Bb'),
(15117, 2.00, 2.00, 'B7#11', 'B', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D# / A', 'B, C#, D#, E, F#, G#, A'),
(15118, 0.00, 4.00, 'Bb7#11', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(15119, 0.00, 2.00, 'Cm7b5', 'C', 'm7b5', 'vi7b5', '토닉 대리', 'Locrian', 'Locrian #2', 'Eb / Bb', 'C, Db, Eb, F, Gb, Ab, Bb'),
(15119, 2.00, 2.00, 'B7#11', 'B', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D# / A', 'B, C#, D#, E, F#, G#, A'),
(15120, 0.00, 4.00, 'Bb7#11', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(15121, 0.00, 1.33, 'Abm7', 'Ab', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(15121, 1.33, 1.33, 'Fm7', 'F', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(15121, 2.67, 1.33, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(15122, 0.00, 2.00, 'Cm7b5', 'C', 'm7b5', 'vi7b5', '토닉 대리', 'Locrian', 'Locrian #2', 'Eb / Bb', 'C, Db, Eb, F, Gb, Ab, Bb'),
(15122, 2.00, 2.00, 'F7', 'F', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(15123, 0.00, 2.00, 'Db9', 'Db', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(15123, 2.00, 2.00, 'B9', 'B', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D# / A', 'B, C#, D#, E, F#, G#, A'),
(15124, 0.00, 1.33, 'Abm7', 'Ab', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(15124, 1.33, 1.33, 'Fm7', 'F', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(15124, 2.67, 1.33, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(15125, 0.00, 2.00, 'Ebm7', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(15125, 2.00, 2.00, 'Ebm7/Db', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(15126, 0.00, 1.33, 'Cdim7', 'C', 'dim7', 'vi°7', '토닉 대리', 'Whole-Half Diminished', 'Half-Whole Diminished', 'Eb / Bbb', 'C, D, Eb, F, Gb, Ab, A, B'),
(15126, 1.33, 1.33, 'Abm7', 'Ab', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(15126, 2.67, 1.33, 'Db7', 'Db', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(15127, 0.00, 4.00, 'Ebm6', 'Eb', 'm6', 'i6', '토닉', 'Dorian', 'Dorian / Melodic Minor', 'Gb / C', 'Eb, F, Gb, Ab, Bb, C, Db'),
(15128, 0.00, 1.00, 'Bm7', 'B', 'm7', 'bvi7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(15128, 1.00, 1.00, 'E7', 'E', '7', 'bII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(15128, 2.00, 1.00, 'Bbm7', 'Bb', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(15128, 3.00, 1.00, 'Eb7', 'Eb', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(15129, 0.00, 2.00, 'Abm7', 'Ab', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(15129, 2.00, 2.00, 'Db7', 'Db', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(15130, 0.00, 2.00, 'Ebm7', 'Eb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(15130, 2.00, 2.00, 'Ab7', 'Ab', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(15131, 0.00, 1.33, 'Cm7b5', 'C', 'm7b5', 'vi7b5', '토닉 대리', 'Locrian', 'Locrian #2', 'Eb / Bb', 'C, Db, Eb, F, Gb, Ab, Bb'),
(15131, 1.33, 1.33, 'B7', 'B', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D# / A', 'B, C#, D#, E, F#, G#, A'),
(15131, 2.67, 1.33, 'Bb7sus', 'Bb', '7sus', 'V7sus', '도미넌트', 'Mixolydian', 'Mixolydian (sus)', 'Eb / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(15132, 0.00, 4.00, 'Eb6', 'Eb', '6', 'I6', '토닉', 'Ionian', 'Major Pentatonic / 6th', 'G / C', 'Eb, F, G, Ab, Bb, C, D'),
(15133, 0.00, 2.00, 'Cm7b5', 'C', 'm7b5', 'vi7b5', '토닉 대리', 'Locrian', 'Locrian #2', 'Eb / Bb', 'C, Db, Eb, F, Gb, Ab, Bb'),
(15133, 2.00, 2.00, 'F7', 'F', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(15134, 0.00, 2.00, 'Cm7b5', 'C', 'm7b5', 'vi7b5', '토닉 대리', 'Locrian', 'Locrian #2', 'Eb / Bb', 'C, Db, Eb, F, Gb, Ab, Bb'),
(15134, 2.00, 2.00, 'F7', 'F', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(15135, 0.00, 2.00, 'F#m7', 'F#', 'm7', 'biii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'A / E', 'F#, G#, A, B, C#, D#, E'),
(15135, 2.00, 2.00, 'B7', 'B', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D# / A', 'B, C#, D#, E, F#, G#, A'),
(15136, 0.00, 2.00, 'F#m7', 'F#', 'm7', 'biii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'A / E', 'F#, G#, A, B, C#, D#, E'),
(15136, 2.00, 2.00, 'B7', 'B', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D# / A', 'B, C#, D#, E, F#, G#, A'),
(15137, 0.00, 2.00, 'Bm7', 'B', 'm7', 'bvi7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(15137, 2.00, 2.00, 'E7', 'E', '7', 'bII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(15138, 0.00, 2.00, 'Fm7', 'F', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(15138, 2.00, 2.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(15139, 0.00, 1.00, 'Eb', 'Eb', 'maj', 'I', '토닉', 'Ionian', 'Major Pentatonic', 'G / Bb', 'Eb, F, G, Ab, Bb, C, D'),
(15139, 1.00, 1.00, 'Ab', 'Ab', 'maj', 'IV', '서브도미넌트', 'Ionian', 'Major Pentatonic', 'C / Eb', 'Ab, Bb, C, Db, Eb, F, G'),
(15139, 2.00, 1.00, 'Db', 'Db', 'maj', 'bVII', '컬러 코드', 'Ionian', 'Major Pentatonic', 'F / Ab', 'Db, Eb, F, Gb, Ab, Bb, C'),
(15139, 3.00, 1.00, 'Gb', 'Gb', 'maj', 'bIII', '컬러 코드', 'Ionian', 'Major Pentatonic', 'Bb / Db', 'Gb, Ab, Bb, Cb, Db, Eb, F'),
(15140, 0.00, 4.00, 'Bb7b5b9', 'Bb', '7b5', 'V7b5', '도미넌트', 'Whole Tone', 'Whole Tone / Lydian Dominant', 'D / Ab', 'Bb, C, D, E, F#, G#'),
(15141, 0.00, 4.00, 'Ebmaj7#11', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D');

-- ---------------------------------------------------------------------
-- In a Sentimental Mood (in-a-sentimental-mood)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(152, 'in-a-sentimental-mood', 'In a Sentimental Mood', 'Duke Ellington', '', 'D Minor', 66, '4/4', '32마디 A–A–B–A', '중급', 'jazz standard, ballad, Ellington, D minor', '1935년 Duke Ellington의 발라드. Dm–Dm(maj7)–Dm7–Dm6로 반음씩 내려가는 4마디가 곡의 표식이고, 브리지는 Dbmaj7로 반음 위 장조로 확 밝아집니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(152, 'A1', 'A1', 1, 8, 'D Minor', 'Dm–Dm(maj7)–Dm7–Dm6로 7도가 반음씩 내려가고 Gm–Gm(maj7)–Gm7–Em7b5 A7로 이어집니다.', 1),
(152, 'A2', 'A2', 9, 16, 'D Minor', '', 2),
(152, 'B', 'B', 17, 24, 'Db Major', 'Dbmaj7–Bbm7–Ebm7–Ab7로 반음 위 장조. A의 단조와 대비되는 밝은 8마디.', 3),
(152, 'A3', 'A3', 25, 32, 'D Minor', 'A를 다시 가고 Gm7–C7b9–F6–Em7b5 A7로 끝나는 마지막 8마디.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(15201, 152, 1, 'A1', 'D Minor', 'Dm / Dm7', 'D Minor의 i(토닉) → i7(토닉). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '4번줄 루트 (Dm)'),
(15202, 152, 2, 'A1', 'D Minor', 'Dm7 / Dm6', 'D Minor의 i7(토닉) → i6(토닉). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Dm7)'),
(15203, 152, 3, 'A1', 'D Minor', 'Gm / Gm7', 'D Minor의 iv(서브도미넌트) → iv7(서브도미넌트). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '4번줄 루트 (Gm)'),
(15204, 152, 4, 'A1', 'D Minor', 'Gm7 / Em7b5 / A7', 'D Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(15205, 152, 5, 'A1', 'D Minor', 'Dm', 'D Minor의 i(마이너 트라이어드).', '4번줄 루트 (Dm)'),
(15206, 152, 6, 'A1', 'D Minor', 'D7', 'D Minor의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (D7)'),
(15207, 152, 7, 'A1', 'D Minor', 'Gm7 / C7b9', 'D Minor의 iv7→bVII7, ii–V(2-5) 진행. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(15208, 152, 8, 'A1', 'D Minor', 'Fmaj7 / Em7b5 / A7', 'D Minor의 bIIImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(15209, 152, 9, 'A2', 'D Minor', 'Dm / Dm7', 'D Minor의 i(토닉) → i7(토닉). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '4번줄 루트 (Dm)'),
(15210, 152, 10, 'A2', 'D Minor', 'Dm7 / Dm6', 'D Minor의 i7(토닉) → i6(토닉). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Dm7)'),
(15211, 152, 11, 'A2', 'D Minor', 'Gm / Gm7', 'D Minor의 iv(서브도미넌트) → iv7(서브도미넌트). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '4번줄 루트 (Gm)'),
(15212, 152, 12, 'A2', 'D Minor', 'Gm7 / Em7b5 / A7', 'D Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(15213, 152, 13, 'A2', 'D Minor', 'Dm', 'D Minor의 i(마이너 트라이어드).', '4번줄 루트 (Dm)'),
(15214, 152, 14, 'A2', 'D Minor', 'D7', 'D Minor의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (D7)'),
(15215, 152, 15, 'A2', 'D Minor', 'Gm7 / C7b9', 'D Minor의 iv7→bVII7, ii–V(2-5) 진행. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(15216, 152, 16, 'A2', 'D Minor', 'F6 / Ebm7 / Ab7', 'D Minor의 bIII6(식스th (6)).', '4번줄 루트 (F6)'),
(15217, 152, 17, 'B', 'Db Major', 'Dbmaj7 / Bbm7', 'Db Major의 Imaj7(토닉) → vi7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (Dbmaj7)'),
(15218, 152, 18, 'B', 'Db Major', 'Ebm7 / Ab7', 'Db Major의 ii7→V7, 기본 ii–V. 다음 Db 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Ebm7)'),
(15219, 152, 19, 'B', 'Db Major', 'Db6 / Bb7#5', 'Db Major의 I6(토닉) → VI7#5(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '4번줄 루트 (Db6)'),
(15220, 152, 20, 'B', 'Db Major', 'Eb7 / Ab7', 'Db Major의 II7(서브도미넌트) → V7(도미넌트). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Shell (Eb7)'),
(15221, 152, 21, 'B', 'Db Major', 'Dbmaj7 / Bbm7', 'Db Major의 Imaj7(토닉) → vi7(토닉 대리). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (Dbmaj7)'),
(15222, 152, 22, 'B', 'Db Major', 'Ebm7 / Ab7', 'Db Major의 ii7→V7, 기본 ii–V. Db 코드를 향하는 흐름으로, Ab7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Ebm7)'),
(15223, 152, 23, 'B', 'Db Major', 'Gm7', 'Db Major의 #iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(15224, 152, 24, 'B', 'Db Major', 'C7', 'Db Major의 VII7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (C7)'),
(15225, 152, 25, 'A3', 'D Minor', 'Dm / Dm7', 'D Minor의 i(토닉) → i7(토닉). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '4번줄 루트 (Dm)'),
(15226, 152, 26, 'A3', 'D Minor', 'Dm7 / Dm6', 'D Minor의 i7(토닉) → i6(토닉). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Dm7)'),
(15227, 152, 27, 'A3', 'D Minor', 'Gm / Gm7', 'D Minor의 iv(서브도미넌트) → iv7(서브도미넌트). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '4번줄 루트 (Gm)'),
(15228, 152, 28, 'A3', 'D Minor', 'Gm7 / Em7b5 / A7', 'D Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(15229, 152, 29, 'A3', 'D Minor', 'Dm', 'D Minor의 i(마이너 트라이어드).', '4번줄 루트 (Dm)'),
(15230, 152, 30, 'A3', 'D Minor', 'D7', 'D Minor의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (D7)'),
(15231, 152, 31, 'A3', 'D Minor', 'Gm7 / C7b9', 'D Minor의 iv7→bVII7, ii–V(2-5) 진행. 다음 F 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Gm7)'),
(15232, 152, 32, 'A3', 'D Minor', 'F6 / Em7b5 / A7', 'D Minor의 bIII6(식스th (6)).', '4번줄 루트 (F6)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(15201, 0.00, 2.00, 'Dm', 'D', 'm', 'i', '토닉', 'Aeolian', 'Aeolian / Minor Pentatonic', 'F / A', 'D, E, F, G, A, Bb, C'),
(15201, 2.00, 2.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(15202, 0.00, 2.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(15202, 2.00, 2.00, 'Dm6', 'D', 'm6', 'i6', '토닉', 'Dorian', 'Dorian / Melodic Minor', 'F / B', 'D, E, F, G, A, B, C'),
(15203, 0.00, 2.00, 'Gm', 'G', 'm', 'iv', '서브도미넌트', 'Aeolian', 'Aeolian / Minor Pentatonic', 'Bb / D', 'G, A, Bb, C, D, Eb, F'),
(15203, 2.00, 2.00, 'Gm7', 'G', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(15204, 0.00, 1.33, 'Gm7', 'G', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(15204, 1.33, 1.33, 'Em7b5', 'E', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(15204, 2.67, 1.33, 'A7', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(15205, 0.00, 4.00, 'Dm', 'D', 'm', 'i', '토닉', 'Aeolian', 'Aeolian / Minor Pentatonic', 'F / A', 'D, E, F, G, A, Bb, C'),
(15206, 0.00, 4.00, 'D7', 'D', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(15207, 0.00, 2.00, 'Gm7', 'G', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(15207, 2.00, 2.00, 'C7b9', 'C', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(15208, 0.00, 1.33, 'Fmaj7', 'F', 'maj7', 'bIIImaj7', '컬러 코드', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(15208, 1.33, 1.33, 'Em7b5', 'E', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(15208, 2.67, 1.33, 'A7', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(15209, 0.00, 2.00, 'Dm', 'D', 'm', 'i', '토닉', 'Aeolian', 'Aeolian / Minor Pentatonic', 'F / A', 'D, E, F, G, A, Bb, C'),
(15209, 2.00, 2.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(15210, 0.00, 2.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(15210, 2.00, 2.00, 'Dm6', 'D', 'm6', 'i6', '토닉', 'Dorian', 'Dorian / Melodic Minor', 'F / B', 'D, E, F, G, A, B, C'),
(15211, 0.00, 2.00, 'Gm', 'G', 'm', 'iv', '서브도미넌트', 'Aeolian', 'Aeolian / Minor Pentatonic', 'Bb / D', 'G, A, Bb, C, D, Eb, F'),
(15211, 2.00, 2.00, 'Gm7', 'G', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(15212, 0.00, 1.33, 'Gm7', 'G', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(15212, 1.33, 1.33, 'Em7b5', 'E', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(15212, 2.67, 1.33, 'A7', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(15213, 0.00, 4.00, 'Dm', 'D', 'm', 'i', '토닉', 'Aeolian', 'Aeolian / Minor Pentatonic', 'F / A', 'D, E, F, G, A, Bb, C'),
(15214, 0.00, 4.00, 'D7', 'D', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(15215, 0.00, 2.00, 'Gm7', 'G', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(15215, 2.00, 2.00, 'C7b9', 'C', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(15216, 0.00, 1.33, 'F6', 'F', '6', 'bIII6', '컬러 코드', 'Ionian', 'Major Pentatonic / 6th', 'A / D', 'F, G, A, Bb, C, D, E'),
(15216, 1.33, 1.33, 'Ebm7', 'Eb', 'm7', 'bii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(15216, 2.67, 1.33, 'Ab7', 'Ab', '7', '#IV7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(15217, 0.00, 2.00, 'Dbmaj7', 'Db', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F / C', 'Db, Eb, F, Gb, Ab, Bb, C'),
(15217, 2.00, 2.00, 'Bbm7', 'Bb', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(15218, 0.00, 2.00, 'Ebm7', 'Eb', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(15218, 2.00, 2.00, 'Ab7', 'Ab', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(15219, 0.00, 2.00, 'Db6', 'Db', '6', 'I6', '토닉', 'Ionian', 'Major Pentatonic / 6th', 'F / Bb', 'Db, Eb, F, Gb, Ab, Bb, C'),
(15219, 2.00, 2.00, 'Bb7#5', 'Bb', '7#5', 'VI7#5', '토닉 대리', 'Altered', 'Whole Tone', 'D / Ab', 'Bb, Cb, Db, Ebb, Fb, Gb, Ab'),
(15220, 0.00, 2.00, 'Eb7', 'Eb', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(15220, 2.00, 2.00, 'Ab7', 'Ab', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(15221, 0.00, 2.00, 'Dbmaj7', 'Db', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F / C', 'Db, Eb, F, Gb, Ab, Bb, C'),
(15221, 2.00, 2.00, 'Bbm7', 'Bb', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(15222, 0.00, 2.00, 'Ebm7', 'Eb', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(15222, 2.00, 2.00, 'Ab7', 'Ab', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(15223, 0.00, 4.00, 'Gm7', 'G', 'm7', '#iv7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(15224, 0.00, 4.00, 'C7', 'C', '7', 'VII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(15225, 0.00, 2.00, 'Dm', 'D', 'm', 'i', '토닉', 'Aeolian', 'Aeolian / Minor Pentatonic', 'F / A', 'D, E, F, G, A, Bb, C'),
(15225, 2.00, 2.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(15226, 0.00, 2.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(15226, 2.00, 2.00, 'Dm6', 'D', 'm6', 'i6', '토닉', 'Dorian', 'Dorian / Melodic Minor', 'F / B', 'D, E, F, G, A, B, C'),
(15227, 0.00, 2.00, 'Gm', 'G', 'm', 'iv', '서브도미넌트', 'Aeolian', 'Aeolian / Minor Pentatonic', 'Bb / D', 'G, A, Bb, C, D, Eb, F'),
(15227, 2.00, 2.00, 'Gm7', 'G', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(15228, 0.00, 1.33, 'Gm7', 'G', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(15228, 1.33, 1.33, 'Em7b5', 'E', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(15228, 2.67, 1.33, 'A7', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(15229, 0.00, 4.00, 'Dm', 'D', 'm', 'i', '토닉', 'Aeolian', 'Aeolian / Minor Pentatonic', 'F / A', 'D, E, F, G, A, Bb, C'),
(15230, 0.00, 4.00, 'D7', 'D', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(15231, 0.00, 2.00, 'Gm7', 'G', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(15231, 2.00, 2.00, 'C7b9', 'C', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(15232, 0.00, 1.33, 'F6', 'F', '6', 'bIII6', '컬러 코드', 'Ionian', 'Major Pentatonic / 6th', 'A / D', 'F, G, A, Bb, C, D, E'),
(15232, 1.33, 1.33, 'Em7b5', 'E', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(15232, 2.67, 1.33, 'A7', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G');

-- ---------------------------------------------------------------------
-- Yesterdays (yesterdays)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(153, 'yesterdays', 'Yesterdays', 'Jerome Kern', '', 'D Minor', 132, '4/4', '16마디', '중급', 'jazz standard, swing, Jerome Kern, D minor', '1933년 Jerome Kern의 곡. Dm–Em7b5–A7b9로 시작해 Dm–Dm(maj7)–Dm7–Dm6의 반음 하행을 지나 A7#5–D9–G13–C9–F13–Bbmaj7–Em7b5–A7b9로 5도권을 타고 내려오는 16마디입니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(153, 'A', 'A', 1, 16, 'D Minor', 'Dm–Em7b5 A7b9가 두 번, Dm(maj7)–Dm7–Dm6로 7도 하행, 그리고 A7#5부터 5도권으로 내려오는 후반부.', 1);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(15301, 153, 1, 'A', 'D Minor', 'Dm', 'D Minor의 i(마이너 트라이어드).', '4번줄 루트 (Dm)'),
(15302, 153, 2, 'A', 'D Minor', 'Em7b5 / A7b9', 'D Minor의 ii7b5→V7. D를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Em7b5)'),
(15303, 153, 3, 'A', 'D Minor', 'Dm', 'D Minor의 i(마이너 트라이어드).', '4번줄 루트 (Dm)'),
(15304, 153, 4, 'A', 'D Minor', 'Em7b5 / A7b9', 'D Minor의 ii7b5→V7. D를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Em7b5)'),
(15305, 153, 5, 'A', 'D Minor', 'Dm / Dm7/C#', 'D Minor의 i(토닉) → i7(토닉). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '4번줄 루트 (Dm)'),
(15306, 153, 6, 'A', 'D Minor', 'Dm7/C', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7/C)'),
(15307, 153, 7, 'A', 'D Minor', 'Bm7b5', 'D Minor의 vi7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Bm7b5)'),
(15308, 153, 8, 'A', 'D Minor', 'E7', 'D Minor의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (E7)'),
(15309, 153, 9, 'A', 'D Minor', 'A7#5', 'D Minor의 V7#5. b9·#9·b13 얼터드 텐션으로 반음 해결하는 긴장감을 만듭니다.', '6번줄 루트 Shell (A7#5)'),
(15310, 153, 10, 'A', 'D Minor', 'D9', 'D Minor의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (D9)'),
(15311, 153, 11, 'A', 'D Minor', 'G13', 'D Minor의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (G13)'),
(15312, 153, 12, 'A', 'D Minor', 'C9', 'D Minor의 bVII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (C9)'),
(15313, 153, 13, 'A', 'D Minor', 'F13', 'D Minor의 bIII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (F13)'),
(15314, 153, 14, 'A', 'D Minor', 'Bbmaj7', 'D Minor의 bVImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Bbmaj7)'),
(15315, 153, 15, 'A', 'D Minor', 'Em7b5', 'D Minor의 ii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Em7b5)'),
(15316, 153, 16, 'A', 'D Minor', 'A7b9', 'D Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (A7b9)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(15301, 0.00, 4.00, 'Dm', 'D', 'm', 'i', '토닉', 'Aeolian', 'Aeolian / Minor Pentatonic', 'F / A', 'D, E, F, G, A, Bb, C'),
(15302, 0.00, 2.00, 'Em7b5', 'E', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(15302, 2.00, 2.00, 'A7b9', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(15303, 0.00, 4.00, 'Dm', 'D', 'm', 'i', '토닉', 'Aeolian', 'Aeolian / Minor Pentatonic', 'F / A', 'D, E, F, G, A, Bb, C'),
(15304, 0.00, 2.00, 'Em7b5', 'E', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(15304, 2.00, 2.00, 'A7b9', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(15305, 0.00, 2.00, 'Dm', 'D', 'm', 'i', '토닉', 'Aeolian', 'Aeolian / Minor Pentatonic', 'F / A', 'D, E, F, G, A, Bb, C'),
(15305, 2.00, 2.00, 'Dm7/C#', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(15306, 0.00, 4.00, 'Dm7/C', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(15307, 0.00, 4.00, 'Bm7b5', 'B', 'm7b5', 'vi7b5', '토닉 대리', 'Locrian', 'Locrian #2', 'D / A', 'B, C, D, E, F, G, A'),
(15308, 0.00, 4.00, 'E7', 'E', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(15309, 0.00, 4.00, 'A7#5', 'A', '7#5', 'V7#5', '도미넌트', 'Altered', 'Whole Tone', 'C# / G', 'A, Bb, C, Db, Eb, F, G'),
(15310, 0.00, 4.00, 'D9', 'D', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(15311, 0.00, 4.00, 'G13', 'G', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(15312, 0.00, 4.00, 'C9', 'C', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(15313, 0.00, 4.00, 'F13', 'F', '7', 'bIII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(15314, 0.00, 4.00, 'Bbmaj7', 'Bb', 'maj7', 'bVImaj7', '컬러 코드', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(15315, 0.00, 4.00, 'Em7b5', 'E', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(15316, 0.00, 4.00, 'A7b9', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G');

-- ---------------------------------------------------------------------
-- Softly, as in a Morning Sunrise (softly-as-in-a-morning-sunrise)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(154, 'softly-as-in-a-morning-sunrise', 'Softly, as in a Morning Sunrise', 'Sigmund Romberg', '', 'C Minor', 132, '4/4', '32마디 A–A–B–A', '중급', 'jazz standard, minor swing, C minor', '1928년 오페레타 《The New Moon》의 곡. Cm7–Dm7b5–G7b9로 도는 단조 ii–V가 계속되고, 브리지는 Ebmaj7–C7b9–Fm7–F#o7–Dm7b5–G7b9로 장조와 단조를 오갑니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(154, 'A1', 'A1', 1, 8, 'C Minor', 'Cm7–Dm7b5 G7b9를 세 번 반복하고 마지막 두 마디로 도는 8마디.', 1),
(154, 'A2', 'A2', 9, 16, 'C Minor', '', 2),
(154, 'B', 'B', 17, 24, 'Eb Major', 'Ebmaj7 두 마디 뒤 C7b9–Fm7–F#o7–Dm7b5–G7b9로 Cm에 돌아오는 브리지.', 3),
(154, 'A3', 'A3', 25, 32, 'C Minor', '', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(15401, 154, 1, 'A1', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(15402, 154, 2, 'A1', 'C Minor', 'Dm7b5 / G7b9', 'C Minor의 ii7b5→V7. C를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Dm7b5)'),
(15403, 154, 3, 'A1', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(15404, 154, 4, 'A1', 'C Minor', 'Dm7b5 / G7b9', 'C Minor의 ii7b5→V7. C를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Dm7b5)'),
(15405, 154, 5, 'A1', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(15406, 154, 6, 'A1', 'C Minor', 'Dm7b5 / G7b9', 'C Minor의 ii7b5→V7. C를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Dm7b5)'),
(15407, 154, 7, 'A1', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(15408, 154, 8, 'A1', 'C Minor', 'Dm7b5 / G7b9', 'C Minor의 ii7b5→V7. C를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Dm7b5)'),
(15409, 154, 9, 'A2', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(15410, 154, 10, 'A2', 'C Minor', 'Dm7b5 / G7b9', 'C Minor의 ii7b5→V7. C를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Dm7b5)'),
(15411, 154, 11, 'A2', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(15412, 154, 12, 'A2', 'C Minor', 'Dm7b5 / G7b9', 'C Minor의 ii7b5→V7. C를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Dm7b5)'),
(15413, 154, 13, 'A2', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(15414, 154, 14, 'A2', 'C Minor', 'Dm7b5 / G7b9', 'C Minor의 ii7b5→V7. C를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Dm7b5)'),
(15415, 154, 15, 'A2', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(15416, 154, 16, 'A2', 'C Minor', 'Fm7 / Bb7', 'C Minor의 iv7→bVII7, ii–V(2-5) 진행. 다음 Eb 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Fm7)'),
(15417, 154, 17, 'B', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(15418, 154, 18, 'B', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(15419, 154, 19, 'B', 'Eb Major', 'C7b9', 'Eb Major의 VI7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (C7b9)'),
(15420, 154, 20, 'B', 'Eb Major', 'C7b9', 'Eb Major의 VI7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (C7b9)'),
(15421, 154, 21, 'B', 'Eb Major', 'Fm7', 'Eb Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Fm7)'),
(15422, 154, 22, 'B', 'Eb Major', 'F#dim7', 'Eb Major의 biii°7(패싱 디미니시드). 근음 없는 도미넌트 7(b9)처럼 다음 코드로 해결됩니다.', '4번줄 루트 (F#dim7)'),
(15423, 154, 23, 'B', 'Eb Major', 'Dm7b5', 'Eb Major의 vii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Dm7b5)'),
(15424, 154, 24, 'B', 'Eb Major', 'G7b9', 'Eb Major의 III7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (G7b9)'),
(15425, 154, 25, 'A3', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(15426, 154, 26, 'A3', 'C Minor', 'Dm7b5 / G7b9', 'C Minor의 ii7b5→V7. C를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Dm7b5)'),
(15427, 154, 27, 'A3', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(15428, 154, 28, 'A3', 'C Minor', 'Dm7b5 / G7b9', 'C Minor의 ii7b5→V7. C를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Dm7b5)'),
(15429, 154, 29, 'A3', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(15430, 154, 30, 'A3', 'C Minor', 'Dm7b5 / G7b9', 'C Minor의 ii7b5→V7. C를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Dm7b5)'),
(15431, 154, 31, 'A3', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(15432, 154, 32, 'A3', 'C Minor', 'Dm7b5 / G7b9', 'C Minor의 ii7b5→V7. C를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Dm7b5)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(15401, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(15402, 0.00, 2.00, 'Dm7b5', 'D', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'F / C', 'D, Eb, F, G, Ab, Bb, C'),
(15402, 2.00, 2.00, 'G7b9', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(15403, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(15404, 0.00, 2.00, 'Dm7b5', 'D', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'F / C', 'D, Eb, F, G, Ab, Bb, C'),
(15404, 2.00, 2.00, 'G7b9', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(15405, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(15406, 0.00, 2.00, 'Dm7b5', 'D', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'F / C', 'D, Eb, F, G, Ab, Bb, C'),
(15406, 2.00, 2.00, 'G7b9', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(15407, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(15408, 0.00, 2.00, 'Dm7b5', 'D', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'F / C', 'D, Eb, F, G, Ab, Bb, C'),
(15408, 2.00, 2.00, 'G7b9', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(15409, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(15410, 0.00, 2.00, 'Dm7b5', 'D', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'F / C', 'D, Eb, F, G, Ab, Bb, C'),
(15410, 2.00, 2.00, 'G7b9', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(15411, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(15412, 0.00, 2.00, 'Dm7b5', 'D', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'F / C', 'D, Eb, F, G, Ab, Bb, C'),
(15412, 2.00, 2.00, 'G7b9', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(15413, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(15414, 0.00, 2.00, 'Dm7b5', 'D', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'F / C', 'D, Eb, F, G, Ab, Bb, C'),
(15414, 2.00, 2.00, 'G7b9', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(15415, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(15416, 0.00, 2.00, 'Fm7', 'F', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(15416, 2.00, 2.00, 'Bb7', 'Bb', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(15417, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(15418, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(15419, 0.00, 4.00, 'C7b9', 'C', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(15420, 0.00, 4.00, 'C7b9', 'C', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(15421, 0.00, 4.00, 'Fm7', 'F', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(15422, 0.00, 4.00, 'F#dim7', 'F#', 'dim7', 'biii°7', '컬러 코드', 'Whole-Half Diminished', 'Half-Whole Diminished', 'A / Eb', 'F#, G#, A, B, C, D, D#, E#'),
(15423, 0.00, 4.00, 'Dm7b5', 'D', 'm7b5', 'vii7b5', '컬러 코드', 'Locrian', 'Locrian #2', 'F / C', 'D, Eb, F, G, Ab, Bb, C'),
(15424, 0.00, 4.00, 'G7b9', 'G', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(15425, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(15426, 0.00, 2.00, 'Dm7b5', 'D', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'F / C', 'D, Eb, F, G, Ab, Bb, C'),
(15426, 2.00, 2.00, 'G7b9', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(15427, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(15428, 0.00, 2.00, 'Dm7b5', 'D', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'F / C', 'D, Eb, F, G, Ab, Bb, C'),
(15428, 2.00, 2.00, 'G7b9', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(15429, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(15430, 0.00, 2.00, 'Dm7b5', 'D', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'F / C', 'D, Eb, F, G, Ab, Bb, C'),
(15430, 2.00, 2.00, 'G7b9', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(15431, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(15432, 0.00, 2.00, 'Dm7b5', 'D', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'F / C', 'D, Eb, F, G, Ab, Bb, C'),
(15432, 2.00, 2.00, 'G7b9', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F');

-- ---------------------------------------------------------------------
-- Song for My Father (song-for-my-father)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(155, 'song-for-my-father', 'Song for My Father', 'Horace Silver', '', 'F Minor', 130, '4/4', '24마디 A–B–A', '중급', 'jazz standard, latin, hard bop, F minor', '1964년 Horace Silver가 아버지에게 바친 곡. Fm7–Eb7–Db7–C7sus로 도는 8마디가 A, Eb7–Fm7–Db7–C7로 도는 8마디가 B이며, 보사노바/라틴 그루브로 연주됩니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(155, 'A1', 'A1', 1, 8, 'F Minor', 'Fm7–Eb7–Db7–C7sus. 단조 i–bVII–bVI–V의 하행이 리프처럼 반복됩니다.', 1),
(155, 'B', 'B', 9, 16, 'F Minor', 'Eb7–Fm7–Db7–C7로 4도 위에서 시작해 다시 Fm으로 돌아오는 8마디.', 2),
(155, 'A2', 'A2', 17, 24, 'F Minor', '', 3);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(15501, 155, 1, 'A1', 'F Minor', 'Fm7', 'F Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(15502, 155, 2, 'A1', 'F Minor', 'Fm7', 'F Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(15503, 155, 3, 'A1', 'F Minor', 'Eb7', 'F Minor의 bVII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Eb7)'),
(15504, 155, 4, 'A1', 'F Minor', 'Eb7', 'F Minor의 bVII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Eb7)'),
(15505, 155, 5, 'A1', 'F Minor', 'Db7', 'F Minor의 bVI7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Db7)'),
(15506, 155, 6, 'A1', 'F Minor', 'C7sus', 'F Minor의 V7sus(서스 도미넌트).', '4번줄 루트 (C7sus)'),
(15507, 155, 7, 'A1', 'F Minor', 'Fm7', 'F Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(15508, 155, 8, 'A1', 'F Minor', 'Fm7', 'F Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(15509, 155, 9, 'B', 'F Minor', 'Eb7', 'F Minor의 bVII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Eb7)'),
(15510, 155, 10, 'B', 'F Minor', 'Eb7', 'F Minor의 bVII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Eb7)'),
(15511, 155, 11, 'B', 'F Minor', 'Fm7', 'F Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(15512, 155, 12, 'B', 'F Minor', 'Fm7', 'F Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(15513, 155, 13, 'B', 'F Minor', 'Eb7 / Db7', 'F Minor의 bVII7(컬러 코드) → bVI7(컬러 코드). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Shell (Eb7)'),
(15514, 155, 14, 'B', 'F Minor', 'C7', 'F Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (C7)'),
(15515, 155, 15, 'B', 'F Minor', 'Fm7', 'F Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(15516, 155, 16, 'B', 'F Minor', 'Fm7', 'F Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(15517, 155, 17, 'A2', 'F Minor', 'Fm7', 'F Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(15518, 155, 18, 'A2', 'F Minor', 'Fm7', 'F Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(15519, 155, 19, 'A2', 'F Minor', 'Eb7', 'F Minor의 bVII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Eb7)'),
(15520, 155, 20, 'A2', 'F Minor', 'Eb7', 'F Minor의 bVII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Eb7)'),
(15521, 155, 21, 'A2', 'F Minor', 'Db7', 'F Minor의 bVI7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Db7)'),
(15522, 155, 22, 'A2', 'F Minor', 'C7sus', 'F Minor의 V7sus(서스 도미넌트).', '4번줄 루트 (C7sus)'),
(15523, 155, 23, 'A2', 'F Minor', 'Fm7', 'F Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(15524, 155, 24, 'A2', 'F Minor', 'Fm7', 'F Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(15501, 0.00, 4.00, 'Fm7', 'F', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(15502, 0.00, 4.00, 'Fm7', 'F', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(15503, 0.00, 4.00, 'Eb7', 'Eb', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(15504, 0.00, 4.00, 'Eb7', 'Eb', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(15505, 0.00, 4.00, 'Db7', 'Db', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(15506, 0.00, 4.00, 'C7sus', 'C', '7sus', 'V7sus', '도미넌트', 'Mixolydian', 'Mixolydian (sus)', 'F / Bb', 'C, D, E, F, G, A, Bb'),
(15507, 0.00, 4.00, 'Fm7', 'F', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(15508, 0.00, 4.00, 'Fm7', 'F', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(15509, 0.00, 4.00, 'Eb7', 'Eb', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(15510, 0.00, 4.00, 'Eb7', 'Eb', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(15511, 0.00, 4.00, 'Fm7', 'F', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(15512, 0.00, 4.00, 'Fm7', 'F', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(15513, 0.00, 2.00, 'Eb7', 'Eb', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(15513, 2.00, 2.00, 'Db7', 'Db', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(15514, 0.00, 4.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(15515, 0.00, 4.00, 'Fm7', 'F', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(15516, 0.00, 4.00, 'Fm7', 'F', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(15517, 0.00, 4.00, 'Fm7', 'F', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(15518, 0.00, 4.00, 'Fm7', 'F', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(15519, 0.00, 4.00, 'Eb7', 'Eb', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(15520, 0.00, 4.00, 'Eb7', 'Eb', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(15521, 0.00, 4.00, 'Db7', 'Db', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(15522, 0.00, 4.00, 'C7sus', 'C', '7sus', 'V7sus', '도미넌트', 'Mixolydian', 'Mixolydian (sus)', 'F / Bb', 'C, D, E, F, G, A, Bb'),
(15523, 0.00, 4.00, 'Fm7', 'F', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(15524, 0.00, 4.00, 'Fm7', 'F', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb');

-- ---------------------------------------------------------------------
-- Nica's Dream (nicas-dream)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(156, 'nicas-dream', 'Nica''s Dream', 'Horace Silver', '', 'Bb Minor', 168, '4/4', '32마디 A–B', '고급', 'jazz standard, latin, hard bop, Bb minor', '1956년 Horace Silver의 라틴 재즈곡. Bbm(maj7)–Abm(maj7)–Abm7–Db7–Gbmaj7–C7#5#9–F7#5로 장7도 화음이 반음씩 내려가는 A와, Ab7sus–Fm7b5–Bb7#5로 도는 B가 대비됩니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(156, 'A1', 'A1', 1, 16, 'Bb Minor', 'Bbm(maj7)–Abm(maj7)–Abm7–Db7–Gbmaj7–C7#5#9–F7#5. 메이저 7도 화음의 반음 하행이 인상적입니다.', 1),
(156, 'B', 'B', 17, 32, 'Ab Major', 'Ab7sus–Fm7b5–Bb7#5–Eb7–Ab7–Dbmaj7–Em7 A7로 이어지는 16마디.', 2);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(15601, 156, 1, 'A1', 'Bb Minor', 'Bbm7', 'Bb Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Bbm7)'),
(15602, 156, 2, 'A1', 'Bb Minor', 'Bbm7', 'Bb Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Bbm7)'),
(15603, 156, 3, 'A1', 'Bb Minor', 'Abm7', 'Bb Minor의 bvii7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Abm7)'),
(15604, 156, 4, 'A1', 'Bb Minor', 'Abm7', 'Bb Minor의 bvii7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Abm7)'),
(15605, 156, 5, 'A1', 'Bb Minor', 'Bbm7', 'Bb Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Bbm7)'),
(15606, 156, 6, 'A1', 'Bb Minor', 'Bbm7', 'Bb Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Bbm7)'),
(15607, 156, 7, 'A1', 'Bb Minor', 'Abm7', 'Bb Minor의 bvii7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Abm7)'),
(15608, 156, 8, 'A1', 'Bb Minor', 'Db7', 'Bb Minor의 bIII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Db7)'),
(15609, 156, 9, 'A1', 'Bb Minor', 'Abm7', 'Bb Minor의 bvii7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Abm7)'),
(15610, 156, 10, 'A1', 'Bb Minor', 'Db7', 'Bb Minor의 bIII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Db7)'),
(15611, 156, 11, 'A1', 'Bb Minor', 'Gbmaj7', 'Bb Minor의 bVImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Gbmaj7)'),
(15612, 156, 12, 'A1', 'Bb Minor', 'C7#5#9', 'Bb Minor의 II7#5. b9·#9·b13 얼터드 텐션으로 반음 해결하는 긴장감을 만듭니다.', '6번줄 루트 Shell (C7#5#9)'),
(15613, 156, 13, 'A1', 'Bb Minor', 'F7#5', 'Bb Minor의 V7#5. b9·#9·b13 얼터드 텐션으로 반음 해결하는 긴장감을 만듭니다.', '6번줄 루트 Shell (F7#5)'),
(15614, 156, 14, 'A1', 'Bb Minor', 'F7#5', 'Bb Minor의 V7#5. b9·#9·b13 얼터드 텐션으로 반음 해결하는 긴장감을 만듭니다.', '6번줄 루트 Shell (F7#5)'),
(15615, 156, 15, 'A1', 'Bb Minor', 'Bbm7', 'Bb Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Bbm7)'),
(15616, 156, 16, 'A1', 'Bb Minor', 'Bbm7', 'Bb Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Bbm7)'),
(15617, 156, 17, 'B', 'Ab Major', 'Ab7sus', 'Ab Major의 I7sus(서스 도미넌트).', '4번줄 루트 (Ab7sus)'),
(15618, 156, 18, 'B', 'Ab Major', 'Ab7sus', 'Ab Major의 I7sus(서스 도미넌트).', '4번줄 루트 (Ab7sus)'),
(15619, 156, 19, 'B', 'Ab Major', 'Fm7b5', 'Ab Major의 vi7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Fm7b5)'),
(15620, 156, 20, 'B', 'Ab Major', 'Bb7#5', 'Ab Major의 II7#5. b9·#9·b13 얼터드 텐션으로 반음 해결하는 긴장감을 만듭니다.', '6번줄 루트 Shell (Bb7#5)'),
(15621, 156, 21, 'B', 'Ab Major', 'Eb7', 'Ab Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Eb7)'),
(15622, 156, 22, 'B', 'Ab Major', 'Ab7', 'Ab Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Ab7)'),
(15623, 156, 23, 'B', 'Ab Major', 'Dbmaj7', 'Ab Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Dbmaj7)'),
(15624, 156, 24, 'B', 'Ab Major', 'Em7 / A7', 'Ab Major의 bvi7→bII7, ii–V(2-5) 진행. D 코드를 향하는 흐름으로, A7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Em7)'),
(15625, 156, 25, 'B', 'Ab Major', 'Ab7sus', 'Ab Major의 I7sus(서스 도미넌트).', '4번줄 루트 (Ab7sus)'),
(15626, 156, 26, 'B', 'Ab Major', 'Ab7sus', 'Ab Major의 I7sus(서스 도미넌트).', '4번줄 루트 (Ab7sus)'),
(15627, 156, 27, 'B', 'Ab Major', 'Fm7b5', 'Ab Major의 vi7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Fm7b5)'),
(15628, 156, 28, 'B', 'Ab Major', 'Bb7#5', 'Ab Major의 II7#5. b9·#9·b13 얼터드 텐션으로 반음 해결하는 긴장감을 만듭니다.', '6번줄 루트 Shell (Bb7#5)'),
(15629, 156, 29, 'B', 'Ab Major', 'Eb7', 'Ab Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Eb7)'),
(15630, 156, 30, 'B', 'Ab Major', 'Ab7', 'Ab Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Ab7)'),
(15631, 156, 31, 'B', 'Ab Major', 'Dbmaj7', 'Ab Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Dbmaj7)'),
(15632, 156, 32, 'B', 'Ab Major', 'Cm7b5 / F7b9', 'Ab Major의 iii7b5→VI7. Bb를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Cm7b5)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(15601, 0.00, 4.00, 'Bbm7', 'Bb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(15602, 0.00, 4.00, 'Bbm7', 'Bb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(15603, 0.00, 4.00, 'Abm7', 'Ab', 'm7', 'bvii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(15604, 0.00, 4.00, 'Abm7', 'Ab', 'm7', 'bvii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(15605, 0.00, 4.00, 'Bbm7', 'Bb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(15606, 0.00, 4.00, 'Bbm7', 'Bb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(15607, 0.00, 4.00, 'Abm7', 'Ab', 'm7', 'bvii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(15608, 0.00, 4.00, 'Db7', 'Db', '7', 'bIII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(15609, 0.00, 4.00, 'Abm7', 'Ab', 'm7', 'bvii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Cb / Gb', 'Ab, Bb, Cb, Db, Eb, F, Gb'),
(15610, 0.00, 4.00, 'Db7', 'Db', '7', 'bIII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(15611, 0.00, 4.00, 'Gbmaj7', 'Gb', 'maj7', 'bVImaj7', '컬러 코드', 'Ionian', 'Lydian', 'Bb / F', 'Gb, Ab, Bb, Cb, Db, Eb, F'),
(15612, 0.00, 4.00, 'C7#5#9', 'C', '7#5', 'II7#5', '서브도미넌트', 'Altered', 'Whole Tone', 'E / Bb', 'C, Db, Eb, Fb, Gb, Ab, Bb'),
(15613, 0.00, 4.00, 'F7#5', 'F', '7#5', 'V7#5', '도미넌트', 'Altered', 'Whole Tone', 'A / Eb', 'F, Gb, Ab, Bbb, Cb, Db, Eb'),
(15614, 0.00, 4.00, 'F7#5', 'F', '7#5', 'V7#5', '도미넌트', 'Altered', 'Whole Tone', 'A / Eb', 'F, Gb, Ab, Bbb, Cb, Db, Eb'),
(15615, 0.00, 4.00, 'Bbm7', 'Bb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(15616, 0.00, 4.00, 'Bbm7', 'Bb', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(15617, 0.00, 4.00, 'Ab7sus', 'Ab', '7sus', 'I7sus', '토닉', 'Mixolydian', 'Mixolydian (sus)', 'Db / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(15618, 0.00, 4.00, 'Ab7sus', 'Ab', '7sus', 'I7sus', '토닉', 'Mixolydian', 'Mixolydian (sus)', 'Db / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(15619, 0.00, 4.00, 'Fm7b5', 'F', 'm7b5', 'vi7b5', '토닉 대리', 'Locrian', 'Locrian #2', 'Ab / Eb', 'F, Gb, Ab, Bb, Cb, Db, Eb'),
(15620, 0.00, 4.00, 'Bb7#5', 'Bb', '7#5', 'II7#5', '서브도미넌트', 'Altered', 'Whole Tone', 'D / Ab', 'Bb, Cb, Db, Ebb, Fb, Gb, Ab'),
(15621, 0.00, 4.00, 'Eb7', 'Eb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(15622, 0.00, 4.00, 'Ab7', 'Ab', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(15623, 0.00, 4.00, 'Dbmaj7', 'Db', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'F / C', 'Db, Eb, F, Gb, Ab, Bb, C'),
(15624, 0.00, 2.00, 'Em7', 'E', 'm7', 'bvi7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(15624, 2.00, 2.00, 'A7', 'A', '7', 'bII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(15625, 0.00, 4.00, 'Ab7sus', 'Ab', '7sus', 'I7sus', '토닉', 'Mixolydian', 'Mixolydian (sus)', 'Db / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(15626, 0.00, 4.00, 'Ab7sus', 'Ab', '7sus', 'I7sus', '토닉', 'Mixolydian', 'Mixolydian (sus)', 'Db / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(15627, 0.00, 4.00, 'Fm7b5', 'F', 'm7b5', 'vi7b5', '토닉 대리', 'Locrian', 'Locrian #2', 'Ab / Eb', 'F, Gb, Ab, Bb, Cb, Db, Eb'),
(15628, 0.00, 4.00, 'Bb7#5', 'Bb', '7#5', 'II7#5', '서브도미넌트', 'Altered', 'Whole Tone', 'D / Ab', 'Bb, Cb, Db, Ebb, Fb, Gb, Ab'),
(15629, 0.00, 4.00, 'Eb7', 'Eb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(15630, 0.00, 4.00, 'Ab7', 'Ab', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(15631, 0.00, 4.00, 'Dbmaj7', 'Db', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'F / C', 'Db, Eb, F, Gb, Ab, Bb, C'),
(15632, 0.00, 2.00, 'Cm7b5', 'C', 'm7b5', 'iii7b5', '토닉 대리', 'Locrian', 'Locrian #2', 'Eb / Bb', 'C, Db, Eb, F, Gb, Ab, Bb'),
(15632, 2.00, 2.00, 'F7b9', 'F', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb');

-- ---------------------------------------------------------------------
-- Footprints (footprints)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(157, 'footprints', 'Footprints', 'Wayne Shorter', '', 'C Minor', 132, '3/4', '24마디 (3/4)', '중급', 'jazz standard, modal, waltz, Wayne Shorter, C minor', '1966년 Wayne Shorter의 3/4 모달 곡. Cm11이 8마디, Fm11이 4마디, Cm11이 4마디 이어지고 후반 8마디는 F#m7b5–F7#11–E7alt–A7alt로 반음씩 움직이는 브리지입니다. 앱에서는 3/4 박자로 재생됩니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(157, 'A', 'A', 1, 24, 'C Minor', 'Cm11 8마디 → Fm11 4마디 → Cm11 4마디 → F#m7b5–F7#11–E7alt–A7alt 4마디 → Cm11 4마디.', 1);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(15701, 157, 1, 'A', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(15702, 157, 2, 'A', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(15703, 157, 3, 'A', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(15704, 157, 4, 'A', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(15705, 157, 5, 'A', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(15706, 157, 6, 'A', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(15707, 157, 7, 'A', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(15708, 157, 8, 'A', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(15709, 157, 9, 'A', 'C Minor', 'Fm7', 'C Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(15710, 157, 10, 'A', 'C Minor', 'Fm7', 'C Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(15711, 157, 11, 'A', 'C Minor', 'Fm7', 'C Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(15712, 157, 12, 'A', 'C Minor', 'Fm7', 'C Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(15713, 157, 13, 'A', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(15714, 157, 14, 'A', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(15715, 157, 15, 'A', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(15716, 157, 16, 'A', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(15717, 157, 17, 'A', 'C Minor', 'F#m7b5', 'C Minor의 #iv7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (F#m7b5)'),
(15718, 157, 18, 'A', 'C Minor', 'F7#11', 'C Minor의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (F7#11)'),
(15719, 157, 19, 'A', 'C Minor', 'E7alt', 'C Minor의 III7alt. b9·#9·b13 얼터드 텐션으로 반음 해결하는 긴장감을 만듭니다.', '6번줄 루트 Shell (E7alt)'),
(15720, 157, 20, 'A', 'C Minor', 'A7alt', 'C Minor의 VI7alt. b9·#9·b13 얼터드 텐션으로 반음 해결하는 긴장감을 만듭니다.', '6번줄 루트 Shell (A7alt)'),
(15721, 157, 21, 'A', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(15722, 157, 22, 'A', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(15723, 157, 23, 'A', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(15724, 157, 24, 'A', 'C Minor', 'Cm7', 'C Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(15701, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(15702, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(15703, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(15704, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(15705, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(15706, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(15707, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(15708, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(15709, 0.00, 4.00, 'Fm7', 'F', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(15710, 0.00, 4.00, 'Fm7', 'F', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(15711, 0.00, 4.00, 'Fm7', 'F', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(15712, 0.00, 4.00, 'Fm7', 'F', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(15713, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(15714, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(15715, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(15716, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(15717, 0.00, 4.00, 'F#m7b5', 'F#', 'm7b5', '#iv7b5', '컬러 코드', 'Locrian', 'Locrian #2', 'A / E', 'F#, G, A, B, C, D, E'),
(15718, 0.00, 4.00, 'F7#11', 'F', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(15719, 0.00, 4.00, 'E7alt', 'E', '7alt', 'III7alt', '토닉 대리', 'Altered', 'Half-Whole Diminished', 'G# / D', 'E, F, G, Ab, Bb, C, D'),
(15720, 0.00, 4.00, 'A7alt', 'A', '7alt', 'VI7alt', '토닉 대리', 'Altered', 'Half-Whole Diminished', 'C# / G', 'A, Bb, C, Db, Eb, F, G'),
(15721, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(15722, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(15723, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(15724, 0.00, 4.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb');

-- ---------------------------------------------------------------------
-- Maiden Voyage (maiden-voyage)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(158, 'maiden-voyage', 'Maiden Voyage', 'Herbie Hancock', '', 'D Major', 120, '4/4', '32마디 A–B–A–B', '중급', 'jazz standard, modal, Herbie Hancock, D major', '1965년 Herbie Hancock의 모달 곡. D9sus와 F9sus가 4마디씩 번갈아 나오고, B 섹션은 Eb9sus–C#m9로 반음 위아래를 오갑니다. sus 화음만으로 만드는 떠 있는 느낌이 핵심입니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(158, 'A1', 'A1', 1, 8, 'D Major', 'D9sus 4마디 → F9sus 4마디. 근음만 옮겨 다니며 같은 sus 색을 유지합니다.', 1),
(158, 'B1', 'B1', 9, 16, 'Eb Major', 'Eb9sus 4마디 → C#m9 4마디. 반음 위아래로 흔들리는 모달 브리지.', 2),
(158, 'A2', 'A2', 17, 24, 'D Major', '', 3),
(158, 'B2', 'B2', 25, 32, 'Eb Major', '', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(15801, 158, 1, 'A1', 'D Major', 'D7sus', 'D Major의 I7sus(서스 도미넌트).', '4번줄 루트 (D7sus)'),
(15802, 158, 2, 'A1', 'D Major', 'D7sus', 'D Major의 I7sus(서스 도미넌트).', '4번줄 루트 (D7sus)'),
(15803, 158, 3, 'A1', 'D Major', 'D7sus', 'D Major의 I7sus(서스 도미넌트).', '4번줄 루트 (D7sus)'),
(15804, 158, 4, 'A1', 'D Major', 'D7sus', 'D Major의 I7sus(서스 도미넌트).', '4번줄 루트 (D7sus)'),
(15805, 158, 5, 'A1', 'D Major', 'F7sus', 'D Major의 bIII7sus(서스 도미넌트).', '4번줄 루트 (F7sus)'),
(15806, 158, 6, 'A1', 'D Major', 'F7sus', 'D Major의 bIII7sus(서스 도미넌트).', '4번줄 루트 (F7sus)'),
(15807, 158, 7, 'A1', 'D Major', 'F7sus', 'D Major의 bIII7sus(서스 도미넌트).', '4번줄 루트 (F7sus)'),
(15808, 158, 8, 'A1', 'D Major', 'F7sus', 'D Major의 bIII7sus(서스 도미넌트).', '4번줄 루트 (F7sus)'),
(15809, 158, 9, 'B1', 'Eb Major', 'Eb7sus', 'Eb Major의 I7sus(서스 도미넌트).', '4번줄 루트 (Eb7sus)'),
(15810, 158, 10, 'B1', 'Eb Major', 'Eb7sus', 'Eb Major의 I7sus(서스 도미넌트).', '4번줄 루트 (Eb7sus)'),
(15811, 158, 11, 'B1', 'Eb Major', 'Eb7sus', 'Eb Major의 I7sus(서스 도미넌트).', '4번줄 루트 (Eb7sus)'),
(15812, 158, 12, 'B1', 'Eb Major', 'Eb7sus', 'Eb Major의 I7sus(서스 도미넌트).', '4번줄 루트 (Eb7sus)'),
(15813, 158, 13, 'B1', 'Eb Major', 'C#m9', 'Eb Major의 bvii7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (C#m9)'),
(15814, 158, 14, 'B1', 'Eb Major', 'C#m9', 'Eb Major의 bvii7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (C#m9)'),
(15815, 158, 15, 'B1', 'Eb Major', 'C#m9', 'Eb Major의 bvii7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (C#m9)'),
(15816, 158, 16, 'B1', 'Eb Major', 'C#m9', 'Eb Major의 bvii7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (C#m9)'),
(15817, 158, 17, 'A2', 'D Major', 'D7sus', 'D Major의 I7sus(서스 도미넌트).', '4번줄 루트 (D7sus)'),
(15818, 158, 18, 'A2', 'D Major', 'D7sus', 'D Major의 I7sus(서스 도미넌트).', '4번줄 루트 (D7sus)'),
(15819, 158, 19, 'A2', 'D Major', 'D7sus', 'D Major의 I7sus(서스 도미넌트).', '4번줄 루트 (D7sus)'),
(15820, 158, 20, 'A2', 'D Major', 'D7sus', 'D Major의 I7sus(서스 도미넌트).', '4번줄 루트 (D7sus)'),
(15821, 158, 21, 'A2', 'D Major', 'F7sus', 'D Major의 bIII7sus(서스 도미넌트).', '4번줄 루트 (F7sus)'),
(15822, 158, 22, 'A2', 'D Major', 'F7sus', 'D Major의 bIII7sus(서스 도미넌트).', '4번줄 루트 (F7sus)'),
(15823, 158, 23, 'A2', 'D Major', 'F7sus', 'D Major의 bIII7sus(서스 도미넌트).', '4번줄 루트 (F7sus)'),
(15824, 158, 24, 'A2', 'D Major', 'F7sus', 'D Major의 bIII7sus(서스 도미넌트).', '4번줄 루트 (F7sus)'),
(15825, 158, 25, 'B2', 'Eb Major', 'Eb7sus', 'Eb Major의 I7sus(서스 도미넌트).', '4번줄 루트 (Eb7sus)'),
(15826, 158, 26, 'B2', 'Eb Major', 'Eb7sus', 'Eb Major의 I7sus(서스 도미넌트).', '4번줄 루트 (Eb7sus)'),
(15827, 158, 27, 'B2', 'Eb Major', 'Eb7sus', 'Eb Major의 I7sus(서스 도미넌트).', '4번줄 루트 (Eb7sus)'),
(15828, 158, 28, 'B2', 'Eb Major', 'Eb7sus', 'Eb Major의 I7sus(서스 도미넌트).', '4번줄 루트 (Eb7sus)'),
(15829, 158, 29, 'B2', 'Eb Major', 'C#m9', 'Eb Major의 bvii7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (C#m9)'),
(15830, 158, 30, 'B2', 'Eb Major', 'C#m9', 'Eb Major의 bvii7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (C#m9)'),
(15831, 158, 31, 'B2', 'Eb Major', 'C#m9', 'Eb Major의 bvii7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (C#m9)'),
(15832, 158, 32, 'B2', 'Eb Major', 'C#m9', 'Eb Major의 bvii7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (C#m9)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(15801, 0.00, 4.00, 'D7sus', 'D', '7sus', 'I7sus', '토닉', 'Mixolydian', 'Mixolydian (sus)', 'G / C', 'D, E, F#, G, A, B, C'),
(15802, 0.00, 4.00, 'D7sus', 'D', '7sus', 'I7sus', '토닉', 'Mixolydian', 'Mixolydian (sus)', 'G / C', 'D, E, F#, G, A, B, C'),
(15803, 0.00, 4.00, 'D7sus', 'D', '7sus', 'I7sus', '토닉', 'Mixolydian', 'Mixolydian (sus)', 'G / C', 'D, E, F#, G, A, B, C'),
(15804, 0.00, 4.00, 'D7sus', 'D', '7sus', 'I7sus', '토닉', 'Mixolydian', 'Mixolydian (sus)', 'G / C', 'D, E, F#, G, A, B, C'),
(15805, 0.00, 4.00, 'F7sus', 'F', '7sus', 'bIII7sus', '컬러 코드', 'Mixolydian', 'Mixolydian (sus)', 'Bb / Eb', 'F, G, A, Bb, C, D, Eb'),
(15806, 0.00, 4.00, 'F7sus', 'F', '7sus', 'bIII7sus', '컬러 코드', 'Mixolydian', 'Mixolydian (sus)', 'Bb / Eb', 'F, G, A, Bb, C, D, Eb'),
(15807, 0.00, 4.00, 'F7sus', 'F', '7sus', 'bIII7sus', '컬러 코드', 'Mixolydian', 'Mixolydian (sus)', 'Bb / Eb', 'F, G, A, Bb, C, D, Eb'),
(15808, 0.00, 4.00, 'F7sus', 'F', '7sus', 'bIII7sus', '컬러 코드', 'Mixolydian', 'Mixolydian (sus)', 'Bb / Eb', 'F, G, A, Bb, C, D, Eb'),
(15809, 0.00, 4.00, 'Eb7sus', 'Eb', '7sus', 'I7sus', '토닉', 'Mixolydian', 'Mixolydian (sus)', 'Ab / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(15810, 0.00, 4.00, 'Eb7sus', 'Eb', '7sus', 'I7sus', '토닉', 'Mixolydian', 'Mixolydian (sus)', 'Ab / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(15811, 0.00, 4.00, 'Eb7sus', 'Eb', '7sus', 'I7sus', '토닉', 'Mixolydian', 'Mixolydian (sus)', 'Ab / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(15812, 0.00, 4.00, 'Eb7sus', 'Eb', '7sus', 'I7sus', '토닉', 'Mixolydian', 'Mixolydian (sus)', 'Ab / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(15813, 0.00, 4.00, 'C#m9', 'C#', 'm7', 'bvii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'E / B', 'C#, D#, E, F#, G#, A#, B'),
(15814, 0.00, 4.00, 'C#m9', 'C#', 'm7', 'bvii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'E / B', 'C#, D#, E, F#, G#, A#, B'),
(15815, 0.00, 4.00, 'C#m9', 'C#', 'm7', 'bvii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'E / B', 'C#, D#, E, F#, G#, A#, B'),
(15816, 0.00, 4.00, 'C#m9', 'C#', 'm7', 'bvii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'E / B', 'C#, D#, E, F#, G#, A#, B'),
(15817, 0.00, 4.00, 'D7sus', 'D', '7sus', 'I7sus', '토닉', 'Mixolydian', 'Mixolydian (sus)', 'G / C', 'D, E, F#, G, A, B, C'),
(15818, 0.00, 4.00, 'D7sus', 'D', '7sus', 'I7sus', '토닉', 'Mixolydian', 'Mixolydian (sus)', 'G / C', 'D, E, F#, G, A, B, C'),
(15819, 0.00, 4.00, 'D7sus', 'D', '7sus', 'I7sus', '토닉', 'Mixolydian', 'Mixolydian (sus)', 'G / C', 'D, E, F#, G, A, B, C'),
(15820, 0.00, 4.00, 'D7sus', 'D', '7sus', 'I7sus', '토닉', 'Mixolydian', 'Mixolydian (sus)', 'G / C', 'D, E, F#, G, A, B, C'),
(15821, 0.00, 4.00, 'F7sus', 'F', '7sus', 'bIII7sus', '컬러 코드', 'Mixolydian', 'Mixolydian (sus)', 'Bb / Eb', 'F, G, A, Bb, C, D, Eb'),
(15822, 0.00, 4.00, 'F7sus', 'F', '7sus', 'bIII7sus', '컬러 코드', 'Mixolydian', 'Mixolydian (sus)', 'Bb / Eb', 'F, G, A, Bb, C, D, Eb'),
(15823, 0.00, 4.00, 'F7sus', 'F', '7sus', 'bIII7sus', '컬러 코드', 'Mixolydian', 'Mixolydian (sus)', 'Bb / Eb', 'F, G, A, Bb, C, D, Eb'),
(15824, 0.00, 4.00, 'F7sus', 'F', '7sus', 'bIII7sus', '컬러 코드', 'Mixolydian', 'Mixolydian (sus)', 'Bb / Eb', 'F, G, A, Bb, C, D, Eb'),
(15825, 0.00, 4.00, 'Eb7sus', 'Eb', '7sus', 'I7sus', '토닉', 'Mixolydian', 'Mixolydian (sus)', 'Ab / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(15826, 0.00, 4.00, 'Eb7sus', 'Eb', '7sus', 'I7sus', '토닉', 'Mixolydian', 'Mixolydian (sus)', 'Ab / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(15827, 0.00, 4.00, 'Eb7sus', 'Eb', '7sus', 'I7sus', '토닉', 'Mixolydian', 'Mixolydian (sus)', 'Ab / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(15828, 0.00, 4.00, 'Eb7sus', 'Eb', '7sus', 'I7sus', '토닉', 'Mixolydian', 'Mixolydian (sus)', 'Ab / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(15829, 0.00, 4.00, 'C#m9', 'C#', 'm7', 'bvii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'E / B', 'C#, D#, E, F#, G#, A#, B'),
(15830, 0.00, 4.00, 'C#m9', 'C#', 'm7', 'bvii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'E / B', 'C#, D#, E, F#, G#, A#, B'),
(15831, 0.00, 4.00, 'C#m9', 'C#', 'm7', 'bvii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'E / B', 'C#, D#, E, F#, G#, A#, B'),
(15832, 0.00, 4.00, 'C#m9', 'C#', 'm7', 'bvii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'E / B', 'C#, D#, E, F#, G#, A#, B');

-- ---------------------------------------------------------------------
-- Cantaloupe Island (cantaloupe-island)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(159, 'cantaloupe-island', 'Cantaloupe Island', 'Herbie Hancock', '', 'F Minor', 110, '4/4', '16마디', '초중급', 'jazz standard, modal, funk, Herbie Hancock, F minor', '1964년 Herbie Hancock의 펑크 재즈곡. Fm11 4마디, Db7#11 4마디, Dm11 4마디, Fm11 4마디로 단 네 개의 화음만 16마디를 돕니다. 리프와 컴핑의 그루브가 전부인 곡입니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(159, 'A', 'A', 1, 16, 'F Minor', 'Fm11 → Db7#11 → Dm11 → Fm11. 화음은 네 개뿐이고 리듬이 곡을 만듭니다.', 1);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(15901, 159, 1, 'A', 'F Minor', 'Fm7', 'F Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(15902, 159, 2, 'A', 'F Minor', 'Fm7', 'F Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(15903, 159, 3, 'A', 'F Minor', 'Fm7', 'F Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(15904, 159, 4, 'A', 'F Minor', 'Fm7', 'F Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(15905, 159, 5, 'A', 'Db Major', 'Db7#11', 'Db Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Db7#11)'),
(15906, 159, 6, 'A', 'Db Major', 'Db7#11', 'Db Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Db7#11)'),
(15907, 159, 7, 'A', 'Db Major', 'Db7#11', 'Db Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Db7#11)'),
(15908, 159, 8, 'A', 'Db Major', 'Db7#11', 'Db Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Db7#11)'),
(15909, 159, 9, 'A', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(15910, 159, 10, 'A', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(15911, 159, 11, 'A', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(15912, 159, 12, 'A', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(15913, 159, 13, 'A', 'F Minor', 'Fm7', 'F Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(15914, 159, 14, 'A', 'F Minor', 'Fm7', 'F Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(15915, 159, 15, 'A', 'F Minor', 'Fm7', 'F Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(15916, 159, 16, 'A', 'F Minor', 'Fm7', 'F Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(15901, 0.00, 4.00, 'Fm7', 'F', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(15902, 0.00, 4.00, 'Fm7', 'F', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(15903, 0.00, 4.00, 'Fm7', 'F', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(15904, 0.00, 4.00, 'Fm7', 'F', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(15905, 0.00, 4.00, 'Db7#11', 'Db', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(15906, 0.00, 4.00, 'Db7#11', 'Db', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(15907, 0.00, 4.00, 'Db7#11', 'Db', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(15908, 0.00, 4.00, 'Db7#11', 'Db', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(15909, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(15910, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(15911, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(15912, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(15913, 0.00, 4.00, 'Fm7', 'F', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(15914, 0.00, 4.00, 'Fm7', 'F', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(15915, 0.00, 4.00, 'Fm7', 'F', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(15916, 0.00, 4.00, 'Fm7', 'F', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb');

-- ---------------------------------------------------------------------
-- Corcovado (corcovado)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(160, 'corcovado', 'Corcovado', 'Antonio Carlos Jobim', '', 'C Major', 128, '4/4', '32마디 A–B–A–C', '중급', 'bossa nova, Jobim, C major', '1960년 Jobim의 보사노바. D7/A–Abo7–Gm7–C7–Fo7–Fmaj7로 반음씩 내려가는 A와 Fm7–Bb7–Em7–A7b13로 단조를 스치는 B가 조용히 이어집니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(160, 'A1', 'A1', 1, 8, 'G Major', 'D7/A–Abo7–Gm7–C7–Fo7–Fmaj7. 반음 하행 베이스가 곡의 표정입니다.', 1),
(160, 'B', 'B', 9, 16, 'D Minor', 'Fm7–Bb7–Em7–A7b13–D7–Dm7–Abo7로 도는 8마디 브리지.', 2),
(160, 'A2', 'A2', 17, 24, 'G Major', '', 3),
(160, 'C', 'C', 25, 32, 'A Minor', 'Fm7–Bb7#11–Em7–Am7–Dm7–G7–Em7–A7b13으로 마무리하는 8마디.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(16001, 160, 1, 'A1', 'G Major', 'D7/A', 'G Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (D7/A)'),
(16002, 160, 2, 'A1', 'G Major', 'D7/A', 'G Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (D7/A)'),
(16003, 160, 3, 'A1', 'G Major', 'Abdim7', 'G Major의 bii°7(패싱 디미니시드). 근음 없는 도미넌트 7(b9)처럼 다음 코드로 해결됩니다.', '4번줄 루트 (Abdim7)'),
(16004, 160, 4, 'A1', 'G Major', 'Abdim7', 'G Major의 bii°7(패싱 디미니시드). 근음 없는 도미넌트 7(b9)처럼 다음 코드로 해결됩니다.', '4번줄 루트 (Abdim7)'),
(16005, 160, 5, 'A1', 'F Major', 'Gm7', 'F Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Gm7)'),
(16006, 160, 6, 'A1', 'F Major', 'C7', 'F Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (C7)'),
(16007, 160, 7, 'A1', 'F Major', 'Fdim7 / Fmaj7', 'F Major의 i°7(토닉) → Imaj7(토닉). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '4번줄 루트 (Fdim7)'),
(16008, 160, 8, 'A1', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(16009, 160, 9, 'B', 'D Minor', 'Fm7', 'D Minor의 biii7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(16010, 160, 10, 'B', 'D Minor', 'Bb7', 'D Minor의 bVI7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7)'),
(16011, 160, 11, 'B', 'D Minor', 'Em7', 'D Minor의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Em7)'),
(16012, 160, 12, 'B', 'D Minor', 'A7b13', 'D Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (A7b13)'),
(16013, 160, 13, 'B', 'G Major', 'D7', 'G Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (D7)'),
(16014, 160, 14, 'B', 'G Major', 'D7', 'G Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (D7)'),
(16015, 160, 15, 'B', 'G Major', 'Dm7', 'G Major의 v7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(16016, 160, 16, 'B', 'G Major', 'Abdim7', 'G Major의 bii°7(패싱 디미니시드). 근음 없는 도미넌트 7(b9)처럼 다음 코드로 해결됩니다.', '4번줄 루트 (Abdim7)'),
(16017, 160, 17, 'A2', 'G Major', 'D7/A', 'G Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (D7/A)'),
(16018, 160, 18, 'A2', 'G Major', 'D7/A', 'G Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (D7/A)'),
(16019, 160, 19, 'A2', 'G Major', 'Abdim7', 'G Major의 bii°7(패싱 디미니시드). 근음 없는 도미넌트 7(b9)처럼 다음 코드로 해결됩니다.', '4번줄 루트 (Abdim7)'),
(16020, 160, 20, 'A2', 'G Major', 'Abdim7', 'G Major의 bii°7(패싱 디미니시드). 근음 없는 도미넌트 7(b9)처럼 다음 코드로 해결됩니다.', '4번줄 루트 (Abdim7)'),
(16021, 160, 21, 'A2', 'F Major', 'Gm7', 'F Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Gm7)'),
(16022, 160, 22, 'A2', 'F Major', 'C7', 'F Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (C7)'),
(16023, 160, 23, 'A2', 'F Major', 'Fdim7 / Fmaj7', 'F Major의 i°7(토닉) → Imaj7(토닉). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '4번줄 루트 (Fdim7)'),
(16024, 160, 24, 'A2', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(16025, 160, 25, 'C', 'A Minor', 'Fm7', 'A Minor의 bvi7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Fm7)'),
(16026, 160, 26, 'C', 'A Minor', 'Bb7#11', 'A Minor의 bII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Bb7#11)'),
(16027, 160, 27, 'C', 'A Minor', 'Em7', 'A Minor의 v7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Em7)'),
(16028, 160, 28, 'C', 'A Minor', 'Am7', 'A Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(16029, 160, 29, 'C', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(16030, 160, 30, 'C', 'D Minor', 'G7', 'D Minor의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (G7)'),
(16031, 160, 31, 'C', 'D Minor', 'Em7', 'D Minor의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Em7)'),
(16032, 160, 32, 'C', 'D Minor', 'A7b13', 'D Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (A7b13)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(16001, 0.00, 4.00, 'D7/A', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(16002, 0.00, 4.00, 'D7/A', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(16003, 0.00, 4.00, 'Abdim7', 'Ab', 'dim7', 'bii°7', '컬러 코드', 'Whole-Half Diminished', 'Half-Whole Diminished', 'Cb / Gbb', 'Ab, Bb, Cb, Db, Ebb, Fb, F, G'),
(16004, 0.00, 4.00, 'Abdim7', 'Ab', 'dim7', 'bii°7', '컬러 코드', 'Whole-Half Diminished', 'Half-Whole Diminished', 'Cb / Gbb', 'Ab, Bb, Cb, Db, Ebb, Fb, F, G'),
(16005, 0.00, 4.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(16006, 0.00, 4.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(16007, 0.00, 2.00, 'Fdim7', 'F', 'dim7', 'i°7', '토닉', 'Whole-Half Diminished', 'Half-Whole Diminished', 'Ab / Ebb', 'F, G, Ab, Bb, Cb, Db, D, E'),
(16007, 2.00, 2.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(16008, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(16009, 0.00, 4.00, 'Fm7', 'F', 'm7', 'biii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(16010, 0.00, 4.00, 'Bb7', 'Bb', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(16011, 0.00, 4.00, 'Em7', 'E', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(16012, 0.00, 4.00, 'A7b13', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(16013, 0.00, 4.00, 'D7', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(16014, 0.00, 4.00, 'D7', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(16015, 0.00, 4.00, 'Dm7', 'D', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(16016, 0.00, 4.00, 'Abdim7', 'Ab', 'dim7', 'bii°7', '컬러 코드', 'Whole-Half Diminished', 'Half-Whole Diminished', 'Cb / Gbb', 'Ab, Bb, Cb, Db, Ebb, Fb, F, G'),
(16017, 0.00, 4.00, 'D7/A', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(16018, 0.00, 4.00, 'D7/A', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(16019, 0.00, 4.00, 'Abdim7', 'Ab', 'dim7', 'bii°7', '컬러 코드', 'Whole-Half Diminished', 'Half-Whole Diminished', 'Cb / Gbb', 'Ab, Bb, Cb, Db, Ebb, Fb, F, G'),
(16020, 0.00, 4.00, 'Abdim7', 'Ab', 'dim7', 'bii°7', '컬러 코드', 'Whole-Half Diminished', 'Half-Whole Diminished', 'Cb / Gbb', 'Ab, Bb, Cb, Db, Ebb, Fb, F, G'),
(16021, 0.00, 4.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(16022, 0.00, 4.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(16023, 0.00, 2.00, 'Fdim7', 'F', 'dim7', 'i°7', '토닉', 'Whole-Half Diminished', 'Half-Whole Diminished', 'Ab / Ebb', 'F, G, Ab, Bb, Cb, Db, D, E'),
(16023, 2.00, 2.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(16024, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(16025, 0.00, 4.00, 'Fm7', 'F', 'm7', 'bvi7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(16026, 0.00, 4.00, 'Bb7#11', 'Bb', '7', 'bII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(16027, 0.00, 4.00, 'Em7', 'E', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(16028, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(16029, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(16030, 0.00, 4.00, 'G7', 'G', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(16031, 0.00, 4.00, 'Em7', 'E', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(16032, 0.00, 4.00, 'A7b13', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G');

-- ---------------------------------------------------------------------
-- Desafinado (desafinado)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(161, 'desafinado', 'Desafinado', 'Antonio Carlos Jobim', '', 'F Major', 128, '4/4', '64마디 A–A–B–A', '중급', 'bossa nova, Jobim, F major', '1959년 Jobim의 보사노바. Fmaj7–G7#11–Gm7–C7–Am7b5–D7b9로 반음과 4도를 오가는 A가 두 번, B는 Amaj7–Bbo7–Bm7–E7로 3도 위에 올라섰다 내려옵니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(161, 'A1', 'A1', 1, 16, 'G Minor', 'Fmaj7–G7#11–Gm7–C7–Am7b5–D7b9–Gm7–A7b9–D7–D7b9–G7b9–Gbmaj7. 반음 이동이 잦은 16마디.', 1),
(161, 'A2', 'A2', 17, 32, 'F Major', '', 2),
(161, 'B', 'B', 33, 48, 'A Major', 'Amaj7–Bbo7–Bm7–E7로 3도 위 A에 올라섰다가 Cmaj7–C#o7–Dm7–G7로 내려오는 16마디.', 3),
(161, 'A3', 'A3', 49, 64, 'F Major', 'A를 다시 가고 Gm7–Bbm6–Fmaj7–Dm7–G7–Eb7–G7–Gm7 C7–F6으로 끝나는 마지막 16마디.', 4);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(16101, 161, 1, 'A1', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(16102, 161, 2, 'A1', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(16103, 161, 3, 'A1', 'F Major', 'G7#11', 'F Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (G7#11)'),
(16104, 161, 4, 'A1', 'F Major', 'G7#11', 'F Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (G7#11)'),
(16105, 161, 5, 'A1', 'G Minor', 'Gm7', 'G Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(16106, 161, 6, 'A1', 'G Minor', 'C7', 'G Minor의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (C7)'),
(16107, 161, 7, 'A1', 'G Minor', 'Am7b5', 'G Minor의 ii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Am7b5)'),
(16108, 161, 8, 'A1', 'G Minor', 'D7b9', 'G Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (D7b9)'),
(16109, 161, 9, 'A1', 'G Minor', 'Gm7', 'G Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(16110, 161, 10, 'A1', 'G Minor', 'A7b9', 'G Minor의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (A7b9)'),
(16111, 161, 11, 'A1', 'G Minor', 'D7', 'G Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (D7)'),
(16112, 161, 12, 'A1', 'G Minor', 'D7b9', 'G Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (D7b9)'),
(16113, 161, 13, 'A1', 'Gb Major', 'G7b9', 'Gb Major의 bII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (G7b9)'),
(16114, 161, 14, 'A1', 'Gb Major', 'G7b9', 'Gb Major의 bII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (G7b9)'),
(16115, 161, 15, 'A1', 'Gb Major', 'Gbmaj7', 'Gb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gbmaj7)'),
(16116, 161, 16, 'A1', 'Gb Major', 'Gbmaj7', 'Gb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gbmaj7)'),
(16117, 161, 17, 'A2', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(16118, 161, 18, 'A2', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(16119, 161, 19, 'A2', 'F Major', 'G7#11', 'F Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (G7#11)'),
(16120, 161, 20, 'A2', 'F Major', 'G7#11', 'F Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (G7#11)'),
(16121, 161, 21, 'A2', 'G Minor', 'Gm7', 'G Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(16122, 161, 22, 'A2', 'G Minor', 'C7', 'G Minor의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (C7)'),
(16123, 161, 23, 'A2', 'G Minor', 'Am7b5', 'G Minor의 ii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Am7b5)'),
(16124, 161, 24, 'A2', 'G Minor', 'D7b9', 'G Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (D7b9)'),
(16125, 161, 25, 'A2', 'F Major', 'Gm7', 'F Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Gm7)'),
(16126, 161, 26, 'A2', 'F Major', 'Bbm6', 'F Major의 iv6(마이너 6th).', '4번줄 루트 (Bbm6)'),
(16127, 161, 27, 'A2', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(16128, 161, 28, 'A2', 'F Major', 'E7#9', 'F Major의 VII7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (E7#9)'),
(16129, 161, 29, 'A2', 'A Major', 'Amaj7', 'A Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Amaj7)'),
(16130, 161, 30, 'A2', 'A Major', 'Bbdim7', 'A Major의 bii°7(패싱 디미니시드). 근음 없는 도미넌트 7(b9)처럼 다음 코드로 해결됩니다.', '4번줄 루트 (Bbdim7)'),
(16131, 161, 31, 'A2', 'A Major', 'Bm7', 'A Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Bm7)'),
(16132, 161, 32, 'A2', 'A Major', 'E7', 'A Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (E7)'),
(16133, 161, 33, 'B', 'A Major', 'Amaj7', 'A Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Amaj7)'),
(16134, 161, 34, 'B', 'A Major', 'Bbdim7', 'A Major의 bii°7(패싱 디미니시드). 근음 없는 도미넌트 7(b9)처럼 다음 코드로 해결됩니다.', '4번줄 루트 (Bbdim7)'),
(16135, 161, 35, 'B', 'A Major', 'Bm7', 'A Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Bm7)'),
(16136, 161, 36, 'B', 'A Major', 'E7', 'A Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (E7)'),
(16137, 161, 37, 'B', 'A Major', 'Amaj7', 'A Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Amaj7)'),
(16138, 161, 38, 'B', 'A Major', 'F#m7', 'A Major의 vi7. 토닉 대리 컬러로, 같은 조의 3도·5도를 공통음으로 쓸 수 있습니다.', '5번줄 루트 Shell (F#m7)'),
(16139, 161, 39, 'B', 'A Major', 'Bm7', 'A Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Bm7)'),
(16140, 161, 40, 'B', 'A Major', 'E7', 'A Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (E7)'),
(16141, 161, 41, 'B', 'C Major', 'Cmaj7', 'C Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Cmaj7)'),
(16142, 161, 42, 'B', 'C Major', 'C#dim7', 'C Major의 bii°7(패싱 디미니시드). 근음 없는 도미넌트 7(b9)처럼 다음 코드로 해결됩니다.', '4번줄 루트 (C#dim7)'),
(16143, 161, 43, 'B', 'C Major', 'Dm7', 'C Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Dm7)'),
(16144, 161, 44, 'B', 'C Major', 'G7', 'C Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (G7)'),
(16145, 161, 45, 'B', 'G Minor', 'Gm7', 'G Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(16146, 161, 46, 'B', 'G Minor', 'Ebm6', 'G Minor의 bvi6(마이너 6th).', '4번줄 루트 (Ebm6)'),
(16147, 161, 47, 'B', 'G Minor', 'G7', 'G Minor의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (G7)'),
(16148, 161, 48, 'B', 'G Minor', 'C7b9', 'G Minor의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (C7b9)'),
(16149, 161, 49, 'A3', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(16150, 161, 50, 'A3', 'F Major', 'Fmaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(16151, 161, 51, 'A3', 'F Major', 'G7#11', 'F Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (G7#11)'),
(16152, 161, 52, 'A3', 'F Major', 'G7#11', 'F Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (G7#11)'),
(16153, 161, 53, 'A3', 'G Minor', 'Gm7', 'G Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(16154, 161, 54, 'A3', 'G Minor', 'C7', 'G Minor의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (C7)'),
(16155, 161, 55, 'A3', 'G Minor', 'Am7b5', 'G Minor의 ii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Am7b5)'),
(16156, 161, 56, 'A3', 'G Minor', 'D7b9', 'G Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (D7b9)'),
(16157, 161, 57, 'A3', 'D Minor', 'Gm7', 'D Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(16158, 161, 58, 'A3', 'D Minor', 'Bbm6', 'D Minor의 bvi6(마이너 6th).', '4번줄 루트 (Bbm6)'),
(16159, 161, 59, 'A3', 'D Minor', 'Fmaj7', 'D Minor의 bIIImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Fmaj7)'),
(16160, 161, 60, 'A3', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(16161, 161, 61, 'A3', 'C Minor', 'G7', 'C Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (G7)'),
(16162, 161, 62, 'A3', 'C Minor', 'G7', 'C Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (G7)'),
(16163, 161, 63, 'A3', 'C Minor', 'Eb7', 'C Minor의 bIII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Eb7)'),
(16164, 161, 64, 'A3', 'C Minor', 'Eb7', 'C Minor의 bIII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Eb7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(16101, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(16102, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(16103, 0.00, 4.00, 'G7#11', 'G', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(16104, 0.00, 4.00, 'G7#11', 'G', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(16105, 0.00, 4.00, 'Gm7', 'G', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(16106, 0.00, 4.00, 'C7', 'C', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(16107, 0.00, 4.00, 'Am7b5', 'A', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'C / G', 'A, Bb, C, D, Eb, F, G'),
(16108, 0.00, 4.00, 'D7b9', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(16109, 0.00, 4.00, 'Gm7', 'G', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(16110, 0.00, 4.00, 'A7b9', 'A', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(16111, 0.00, 4.00, 'D7', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(16112, 0.00, 4.00, 'D7b9', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(16113, 0.00, 4.00, 'G7b9', 'G', '7', 'bII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(16114, 0.00, 4.00, 'G7b9', 'G', '7', 'bII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(16115, 0.00, 4.00, 'Gbmaj7', 'Gb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'Bb / F', 'Gb, Ab, Bb, Cb, Db, Eb, F'),
(16116, 0.00, 4.00, 'Gbmaj7', 'Gb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'Bb / F', 'Gb, Ab, Bb, Cb, Db, Eb, F'),
(16117, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(16118, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(16119, 0.00, 4.00, 'G7#11', 'G', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(16120, 0.00, 4.00, 'G7#11', 'G', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(16121, 0.00, 4.00, 'Gm7', 'G', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(16122, 0.00, 4.00, 'C7', 'C', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(16123, 0.00, 4.00, 'Am7b5', 'A', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'C / G', 'A, Bb, C, D, Eb, F, G'),
(16124, 0.00, 4.00, 'D7b9', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(16125, 0.00, 4.00, 'Gm7', 'G', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(16126, 0.00, 4.00, 'Bbm6', 'Bb', 'm6', 'iv6', '서브도미넌트', 'Dorian', 'Dorian / Melodic Minor', 'Db / G', 'Bb, C, Db, Eb, F, G, Ab'),
(16127, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(16128, 0.00, 4.00, 'E7#9', 'E', '7', 'VII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(16129, 0.00, 4.00, 'Amaj7', 'A', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'C# / G#', 'A, B, C#, D, E, F#, G#'),
(16130, 0.00, 4.00, 'Bbdim7', 'Bb', 'dim7', 'bii°7', '컬러 코드', 'Whole-Half Diminished', 'Half-Whole Diminished', 'Db / Abb', 'Bb, C, Db, Eb, Fb, Gb, G, A'),
(16131, 0.00, 4.00, 'Bm7', 'B', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(16132, 0.00, 4.00, 'E7', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(16133, 0.00, 4.00, 'Amaj7', 'A', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'C# / G#', 'A, B, C#, D, E, F#, G#'),
(16134, 0.00, 4.00, 'Bbdim7', 'Bb', 'dim7', 'bii°7', '컬러 코드', 'Whole-Half Diminished', 'Half-Whole Diminished', 'Db / Abb', 'Bb, C, Db, Eb, Fb, Gb, G, A'),
(16135, 0.00, 4.00, 'Bm7', 'B', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(16136, 0.00, 4.00, 'E7', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(16137, 0.00, 4.00, 'Amaj7', 'A', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'C# / G#', 'A, B, C#, D, E, F#, G#'),
(16138, 0.00, 4.00, 'F#m7', 'F#', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'A / E', 'F#, G#, A, B, C#, D#, E'),
(16139, 0.00, 4.00, 'Bm7', 'B', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(16140, 0.00, 4.00, 'E7', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(16141, 0.00, 4.00, 'Cmaj7', 'C', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E / B', 'C, D, E, F, G, A, B'),
(16142, 0.00, 4.00, 'C#dim7', 'C#', 'dim7', 'bii°7', '컬러 코드', 'Whole-Half Diminished', 'Half-Whole Diminished', 'E / Bb', 'C#, D#, E, F#, G, A, A#, B#'),
(16143, 0.00, 4.00, 'Dm7', 'D', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(16144, 0.00, 4.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(16145, 0.00, 4.00, 'Gm7', 'G', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(16146, 0.00, 4.00, 'Ebm6', 'Eb', 'm6', 'bvi6', '컬러 코드', 'Dorian', 'Dorian / Melodic Minor', 'Gb / C', 'Eb, F, Gb, Ab, Bb, C, Db'),
(16147, 0.00, 4.00, 'G7', 'G', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(16148, 0.00, 4.00, 'C7b9', 'C', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(16149, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(16150, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(16151, 0.00, 4.00, 'G7#11', 'G', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(16152, 0.00, 4.00, 'G7#11', 'G', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(16153, 0.00, 4.00, 'Gm7', 'G', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(16154, 0.00, 4.00, 'C7', 'C', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(16155, 0.00, 4.00, 'Am7b5', 'A', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'C / G', 'A, Bb, C, D, Eb, F, G'),
(16156, 0.00, 4.00, 'D7b9', 'D', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(16157, 0.00, 4.00, 'Gm7', 'G', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(16158, 0.00, 4.00, 'Bbm6', 'Bb', 'm6', 'bvi6', '컬러 코드', 'Dorian', 'Dorian / Melodic Minor', 'Db / G', 'Bb, C, Db, Eb, F, G, Ab'),
(16159, 0.00, 4.00, 'Fmaj7', 'F', 'maj7', 'bIIImaj7', '컬러 코드', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(16160, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(16161, 0.00, 4.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(16162, 0.00, 4.00, 'G7', 'G', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(16163, 0.00, 4.00, 'Eb7', 'Eb', '7', 'bIII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db'),
(16164, 0.00, 4.00, 'Eb7', 'Eb', '7', 'bIII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G / Db', 'Eb, F, G, Ab, Bb, C, Db');

-- ---------------------------------------------------------------------
-- Chega de Saudade (chega-de-saudade)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(162, 'chega-de-saudade', 'Chega de Saudade', 'Antonio Carlos Jobim', '', 'D Minor', 130, '4/4', '76마디 (인트로 8 + A–B–C–D)', '고급', 'bossa nova, Jobim, No More Blues, D minor', '1958년 Jobim과 Vinicius de Moraes의 곡으로 보사노바의 출발점이 된 작품. Dm–Dm7/C–E7b9/B–Em7b5/Bb–A7b9로 반음씩 내려가는 A, Dmaj7로 밝아지는 C가 대비됩니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(162, 'Intro', 'Intro', 1, 8, 'D Minor', '', 1),
(162, 'A', 'A', 9, 24, 'D Minor', 'Dm–Dm7/C–E7b9/B–Em7b5/Bb–A7b9. 베이스가 반음씩 내려가는 보사노바의 교과서적 진행.', 2),
(162, 'B', 'B', 25, 40, 'D Minor', '', 3),
(162, 'C', 'C', 41, 56, 'D Major', 'Dmaj7–B7/D#–Em7–A7sus–A7–Do7로 장조로 밝아지는 구간.', 4),
(162, 'D', 'D', 57, 76, 'D Major', 'Dmaj7–Bm7–E7–F#7–Bm7–Am7 D7–Gmaj7–Gm7–F#m7–B7–E7–A7로 5도권을 도는 마지막 구간.', 5);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(16201, 162, 1, 'Intro', 'D Minor', 'Gm9', 'D Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm9)'),
(16202, 162, 2, 'Intro', 'D Minor', 'C7', 'D Minor의 bVII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (C7)'),
(16203, 162, 3, 'Intro', 'D Minor', 'Fmaj9', 'D Minor의 bIIImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Fmaj9)'),
(16204, 162, 4, 'Intro', 'D Minor', 'Bbmaj7', 'D Minor의 bVImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Bbmaj7)'),
(16205, 162, 5, 'Intro', 'D Minor', 'Bdim7', 'D Minor의 vi°7(패싱 디미니시드). 근음 없는 도미넌트 7(b9)처럼 다음 코드로 해결됩니다.', '4번줄 루트 (Bdim7)'),
(16206, 162, 6, 'Intro', 'D Minor', 'Em / A7', 'D Minor의 ii(서브도미넌트) → V7(도미넌트). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '4번줄 루트 (Em)'),
(16207, 162, 7, 'Intro', 'D Minor', 'Dm7', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(16208, 162, 8, 'Intro', 'D Minor', 'A7', 'D Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (A7)'),
(16209, 162, 9, 'A', 'D Minor', 'Dm', 'D Minor의 i(마이너 트라이어드).', '4번줄 루트 (Dm)'),
(16210, 162, 10, 'A', 'D Minor', 'Dm7/C', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7/C)'),
(16211, 162, 11, 'A', 'D Minor', 'E7b9/B', 'D Minor의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (E7b9/B)'),
(16212, 162, 12, 'A', 'D Minor', 'E7b9/B', 'D Minor의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (E7b9/B)'),
(16213, 162, 13, 'A', 'D Minor', 'Em7b5/Bb', 'D Minor의 ii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Em7b5/Bb)'),
(16214, 162, 14, 'A', 'D Minor', 'A7b9', 'D Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (A7b9)'),
(16215, 162, 15, 'A', 'D Minor', 'Dm', 'D Minor의 i(마이너 트라이어드).', '4번줄 루트 (Dm)'),
(16216, 162, 16, 'A', 'D Minor', 'Em7b5 / A7', 'D Minor의 ii7b5→V7. D를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Em7b5)'),
(16217, 162, 17, 'A', 'D Minor', 'Dm', 'D Minor의 i(마이너 트라이어드).', '4번줄 루트 (Dm)'),
(16218, 162, 18, 'A', 'D Minor', 'Bm7b5 / E7', 'D Minor의 vi7b5→II7. A를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Bm7b5)'),
(16219, 162, 19, 'A', 'D Minor', 'Am', 'D Minor의 v(마이너 트라이어드).', '4번줄 루트 (Am)'),
(16220, 162, 20, 'A', 'D Minor', 'Am', 'D Minor의 v(마이너 트라이어드).', '4번줄 루트 (Am)'),
(16221, 162, 21, 'A', 'D Minor', 'Bbmaj7', 'D Minor의 bVImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Bbmaj7)'),
(16222, 162, 22, 'A', 'D Minor', 'Bbmaj7', 'D Minor의 bVImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Bbmaj7)'),
(16223, 162, 23, 'A', 'D Minor', 'Em7b5', 'D Minor의 ii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Em7b5)'),
(16224, 162, 24, 'A', 'D Minor', 'A7b9', 'D Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (A7b9)'),
(16225, 162, 25, 'B', 'D Minor', 'Dm', 'D Minor의 i(마이너 트라이어드).', '4번줄 루트 (Dm)'),
(16226, 162, 26, 'B', 'D Minor', 'Dm7/C', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7/C)'),
(16227, 162, 27, 'B', 'D Minor', 'E7b9/B', 'D Minor의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (E7b9/B)'),
(16228, 162, 28, 'B', 'D Minor', 'E7b9/B', 'D Minor의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (E7b9/B)'),
(16229, 162, 29, 'B', 'D Minor', 'Em7b5/Bb', 'D Minor의 ii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Em7b5/Bb)'),
(16230, 162, 30, 'B', 'D Minor', 'A7b9', 'D Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (A7b9)'),
(16231, 162, 31, 'B', 'D Minor', 'Dm', 'D Minor의 i(마이너 트라이어드).', '4번줄 루트 (Dm)'),
(16232, 162, 32, 'B', 'D Minor', 'D7b9', 'D Minor의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (D7b9)'),
(16233, 162, 33, 'B', 'D Minor', 'Gm', 'D Minor의 iv(마이너 트라이어드).', '4번줄 루트 (Gm)'),
(16234, 162, 34, 'B', 'D Minor', 'A7b9', 'D Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (A7b9)'),
(16235, 162, 35, 'B', 'D Minor', 'Dm', 'D Minor의 i(마이너 트라이어드).', '4번줄 루트 (Dm)'),
(16236, 162, 36, 'B', 'D Minor', 'Dm7/C', 'D Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7/C)'),
(16237, 162, 37, 'B', 'D Minor', 'E7b9/B', 'D Minor의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (E7b9/B)'),
(16238, 162, 38, 'B', 'D Minor', 'A7b9', 'D Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (A7b9)'),
(16239, 162, 39, 'B', 'D Minor', 'Dm', 'D Minor의 i(마이너 트라이어드).', '4번줄 루트 (Dm)'),
(16240, 162, 40, 'B', 'D Minor', 'Em7 / A7', 'D Minor의 ii7→V7, 기본 ii–V. 다음 D 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Em7)'),
(16241, 162, 41, 'C', 'D Major', 'Dmaj7', 'D Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Dmaj7)'),
(16242, 162, 42, 'C', 'D Major', 'B7/D#', 'D Major의 VI7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (B7/D#)'),
(16243, 162, 43, 'C', 'D Major', 'Em7', 'D Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Em7)'),
(16244, 162, 44, 'C', 'D Major', 'Em7', 'D Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Em7)'),
(16245, 162, 45, 'C', 'D Major', 'A7sus', 'D Major의 V7sus(서스 도미넌트).', '4번줄 루트 (A7sus)'),
(16246, 162, 46, 'C', 'D Major', 'A7', 'D Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (A7)'),
(16247, 162, 47, 'C', 'D Major', 'Ddim7', 'D Major의 i°7(패싱 디미니시드). 근음 없는 도미넌트 7(b9)처럼 다음 코드로 해결됩니다.', '4번줄 루트 (Ddim7)'),
(16248, 162, 48, 'C', 'D Major', 'Dmaj7', 'D Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Dmaj7)'),
(16249, 162, 49, 'C', 'D Major', 'F#m7', 'D Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (F#m7)'),
(16250, 162, 50, 'C', 'D Major', 'Fdim7', 'D Major의 biii°7(패싱 디미니시드). 근음 없는 도미넌트 7(b9)처럼 다음 코드로 해결됩니다.', '4번줄 루트 (Fdim7)'),
(16251, 162, 51, 'C', 'D Major', 'Em7', 'D Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Em7)'),
(16252, 162, 52, 'C', 'D Major', 'Em7', 'D Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Em7)'),
(16253, 162, 53, 'C', 'D Major', 'E7', 'D Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (E7)'),
(16254, 162, 54, 'C', 'D Major', 'E7', 'D Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (E7)'),
(16255, 162, 55, 'C', 'D Major', 'Em7b5', 'D Major의 ii7b5(하프 디미니시드). 단조 ii–V의 ii로, b5가 다음 V7의 3도로 반음 해결됩니다.', '5번줄 루트 Drop 3 (Em7b5)'),
(16256, 162, 56, 'C', 'D Major', 'A7', 'D Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (A7)'),
(16257, 162, 57, 'D', 'D Major', 'Dmaj7', 'D Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Dmaj7)'),
(16258, 162, 58, 'D', 'D Major', 'Bm7', 'D Major의 vi7. 토닉 대리 컬러로, 같은 조의 3도·5도를 공통음으로 쓸 수 있습니다.', '5번줄 루트 Shell (Bm7)'),
(16259, 162, 59, 'D', 'D Major', 'E7', 'D Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (E7)'),
(16260, 162, 60, 'D', 'D Major', 'E7', 'D Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (E7)'),
(16261, 162, 61, 'D', 'D Major', 'F#7', 'D Major의 III7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (F#7)'),
(16262, 162, 62, 'D', 'D Major', 'F#7', 'D Major의 III7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (F#7)'),
(16263, 162, 63, 'D', 'D Major', 'Bm7 / Bbm7', 'D Major의 vi7(토닉 대리) → bvi7(컬러 코드). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Bm7)'),
(16264, 162, 64, 'D', 'D Major', 'Am7 / D7', 'D Major의 v7→I7, ii–V(2-5) 진행. 다음 G 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)'),
(16265, 162, 65, 'D', 'D Major', 'Gmaj7', 'D Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Gmaj7)'),
(16266, 162, 66, 'D', 'D Major', 'Gm7', 'D Major의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Gm7)'),
(16267, 162, 67, 'D', 'D Major', 'F#m7', 'D Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (F#m7)'),
(16268, 162, 68, 'D', 'D Major', 'B7', 'D Major의 VI7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (B7)'),
(16269, 162, 69, 'D', 'D Major', 'E7', 'D Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (E7)'),
(16270, 162, 70, 'D', 'D Major', 'A7', 'D Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (A7)'),
(16271, 162, 71, 'D', 'D Major', 'F#m7', 'D Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (F#m7)'),
(16272, 162, 72, 'D', 'D Major', 'B7', 'D Major의 VI7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (B7)'),
(16273, 162, 73, 'D', 'D Major', 'E7', 'D Major의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (E7)'),
(16274, 162, 74, 'D', 'D Major', 'A7', 'D Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (A7)'),
(16275, 162, 75, 'D', 'D Major', 'D6', 'D Major의 I6(식스th (6)).', '4번줄 루트 (D6)'),
(16276, 162, 76, 'D', 'D Major', 'A7', 'D Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (A7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(16201, 0.00, 4.00, 'Gm9', 'G', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(16202, 0.00, 4.00, 'C7', 'C', '7', 'bVII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(16203, 0.00, 4.00, 'Fmaj9', 'F', 'maj7', 'bIIImaj7', '컬러 코드', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(16204, 0.00, 4.00, 'Bbmaj7', 'Bb', 'maj7', 'bVImaj7', '컬러 코드', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(16205, 0.00, 4.00, 'Bdim7', 'B', 'dim7', 'vi°7', '토닉 대리', 'Whole-Half Diminished', 'Half-Whole Diminished', 'D / Ab', 'B, C#, D, E, F, G, G#, A#'),
(16206, 0.00, 2.00, 'Em', 'E', 'm', 'ii', '서브도미넌트', 'Aeolian', 'Aeolian / Minor Pentatonic', 'G / B', 'E, F#, G, A, B, C, D'),
(16206, 2.00, 2.00, 'A7', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(16207, 0.00, 4.00, 'Dm7', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(16208, 0.00, 4.00, 'A7', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(16209, 0.00, 4.00, 'Dm', 'D', 'm', 'i', '토닉', 'Aeolian', 'Aeolian / Minor Pentatonic', 'F / A', 'D, E, F, G, A, Bb, C'),
(16210, 0.00, 4.00, 'Dm7/C', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(16211, 0.00, 4.00, 'E7b9/B', 'E', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(16212, 0.00, 4.00, 'E7b9/B', 'E', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(16213, 0.00, 4.00, 'Em7b5/Bb', 'E', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(16214, 0.00, 4.00, 'A7b9', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(16215, 0.00, 4.00, 'Dm', 'D', 'm', 'i', '토닉', 'Aeolian', 'Aeolian / Minor Pentatonic', 'F / A', 'D, E, F, G, A, Bb, C'),
(16216, 0.00, 2.00, 'Em7b5', 'E', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(16216, 2.00, 2.00, 'A7', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(16217, 0.00, 4.00, 'Dm', 'D', 'm', 'i', '토닉', 'Aeolian', 'Aeolian / Minor Pentatonic', 'F / A', 'D, E, F, G, A, Bb, C'),
(16218, 0.00, 2.00, 'Bm7b5', 'B', 'm7b5', 'vi7b5', '토닉 대리', 'Locrian', 'Locrian #2', 'D / A', 'B, C, D, E, F, G, A'),
(16218, 2.00, 2.00, 'E7', 'E', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(16219, 0.00, 4.00, 'Am', 'A', 'm', 'v', '도미넌트', 'Aeolian', 'Aeolian / Minor Pentatonic', 'C / E', 'A, B, C, D, E, F, G'),
(16220, 0.00, 4.00, 'Am', 'A', 'm', 'v', '도미넌트', 'Aeolian', 'Aeolian / Minor Pentatonic', 'C / E', 'A, B, C, D, E, F, G'),
(16221, 0.00, 4.00, 'Bbmaj7', 'Bb', 'maj7', 'bVImaj7', '컬러 코드', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(16222, 0.00, 4.00, 'Bbmaj7', 'Bb', 'maj7', 'bVImaj7', '컬러 코드', 'Ionian', 'Lydian', 'D / A', 'Bb, C, D, Eb, F, G, A'),
(16223, 0.00, 4.00, 'Em7b5', 'E', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(16224, 0.00, 4.00, 'A7b9', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(16225, 0.00, 4.00, 'Dm', 'D', 'm', 'i', '토닉', 'Aeolian', 'Aeolian / Minor Pentatonic', 'F / A', 'D, E, F, G, A, Bb, C'),
(16226, 0.00, 4.00, 'Dm7/C', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(16227, 0.00, 4.00, 'E7b9/B', 'E', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(16228, 0.00, 4.00, 'E7b9/B', 'E', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(16229, 0.00, 4.00, 'Em7b5/Bb', 'E', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(16230, 0.00, 4.00, 'A7b9', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(16231, 0.00, 4.00, 'Dm', 'D', 'm', 'i', '토닉', 'Aeolian', 'Aeolian / Minor Pentatonic', 'F / A', 'D, E, F, G, A, Bb, C'),
(16232, 0.00, 4.00, 'D7b9', 'D', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(16233, 0.00, 4.00, 'Gm', 'G', 'm', 'iv', '서브도미넌트', 'Aeolian', 'Aeolian / Minor Pentatonic', 'Bb / D', 'G, A, Bb, C, D, Eb, F'),
(16234, 0.00, 4.00, 'A7b9', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(16235, 0.00, 4.00, 'Dm', 'D', 'm', 'i', '토닉', 'Aeolian', 'Aeolian / Minor Pentatonic', 'F / A', 'D, E, F, G, A, Bb, C'),
(16236, 0.00, 4.00, 'Dm7/C', 'D', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(16237, 0.00, 4.00, 'E7b9/B', 'E', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(16238, 0.00, 4.00, 'A7b9', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(16239, 0.00, 4.00, 'Dm', 'D', 'm', 'i', '토닉', 'Aeolian', 'Aeolian / Minor Pentatonic', 'F / A', 'D, E, F, G, A, Bb, C'),
(16240, 0.00, 2.00, 'Em7', 'E', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(16240, 2.00, 2.00, 'A7', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(16241, 0.00, 4.00, 'Dmaj7', 'D', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F# / C#', 'D, E, F#, G, A, B, C#'),
(16242, 0.00, 4.00, 'B7/D#', 'B', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D# / A', 'B, C#, D#, E, F#, G#, A'),
(16243, 0.00, 4.00, 'Em7', 'E', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(16244, 0.00, 4.00, 'Em7', 'E', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(16245, 0.00, 4.00, 'A7sus', 'A', '7sus', 'V7sus', '도미넌트', 'Mixolydian', 'Mixolydian (sus)', 'D / G', 'A, B, C#, D, E, F#, G'),
(16246, 0.00, 4.00, 'A7', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(16247, 0.00, 4.00, 'Ddim7', 'D', 'dim7', 'i°7', '토닉', 'Whole-Half Diminished', 'Half-Whole Diminished', 'F / Cb', 'D, E, F, G, Ab, Bb, B, C#'),
(16248, 0.00, 4.00, 'Dmaj7', 'D', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F# / C#', 'D, E, F#, G, A, B, C#'),
(16249, 0.00, 4.00, 'F#m7', 'F#', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'A / E', 'F#, G#, A, B, C#, D#, E'),
(16250, 0.00, 4.00, 'Fdim7', 'F', 'dim7', 'biii°7', '컬러 코드', 'Whole-Half Diminished', 'Half-Whole Diminished', 'Ab / Ebb', 'F, G, Ab, Bb, Cb, Db, D, E'),
(16251, 0.00, 4.00, 'Em7', 'E', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(16252, 0.00, 4.00, 'Em7', 'E', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(16253, 0.00, 4.00, 'E7', 'E', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(16254, 0.00, 4.00, 'E7', 'E', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(16255, 0.00, 4.00, 'Em7b5', 'E', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'G / D', 'E, F, G, A, Bb, C, D'),
(16256, 0.00, 4.00, 'A7', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(16257, 0.00, 4.00, 'Dmaj7', 'D', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F# / C#', 'D, E, F#, G, A, B, C#'),
(16258, 0.00, 4.00, 'Bm7', 'B', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(16259, 0.00, 4.00, 'E7', 'E', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(16260, 0.00, 4.00, 'E7', 'E', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(16261, 0.00, 4.00, 'F#7', 'F#', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A# / E', 'F#, G#, A#, B, C#, D#, E'),
(16262, 0.00, 4.00, 'F#7', 'F#', '7', 'III7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A# / E', 'F#, G#, A#, B, C#, D#, E'),
(16263, 0.00, 2.00, 'Bm7', 'B', 'm7', 'vi7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(16263, 2.00, 2.00, 'Bbm7', 'Bb', 'm7', 'bvi7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Db / Ab', 'Bb, C, Db, Eb, F, G, Ab'),
(16264, 0.00, 2.00, 'Am7', 'A', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(16264, 2.00, 2.00, 'D7', 'D', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(16265, 0.00, 4.00, 'Gmaj7', 'G', 'maj7', 'IVmaj7', '서브도미넌트', 'Ionian', 'Lydian', 'B / F#', 'G, A, B, C, D, E, F#'),
(16266, 0.00, 4.00, 'Gm7', 'G', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Bb / F', 'G, A, Bb, C, D, E, F'),
(16267, 0.00, 4.00, 'F#m7', 'F#', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'A / E', 'F#, G#, A, B, C#, D#, E'),
(16268, 0.00, 4.00, 'B7', 'B', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D# / A', 'B, C#, D#, E, F#, G#, A'),
(16269, 0.00, 4.00, 'E7', 'E', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(16270, 0.00, 4.00, 'A7', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(16271, 0.00, 4.00, 'F#m7', 'F#', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'A / E', 'F#, G#, A, B, C#, D#, E'),
(16272, 0.00, 4.00, 'B7', 'B', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D# / A', 'B, C#, D#, E, F#, G#, A'),
(16273, 0.00, 4.00, 'E7', 'E', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(16274, 0.00, 4.00, 'A7', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(16275, 0.00, 4.00, 'D6', 'D', '6', 'I6', '토닉', 'Ionian', 'Major Pentatonic / 6th', 'F# / B', 'D, E, F#, G, A, B, C#'),
(16276, 0.00, 4.00, 'A7', 'A', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G');

-- ---------------------------------------------------------------------
-- One Note Samba (one-note-samba)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(163, 'one-note-samba', 'One Note Samba', 'Antonio Carlos Jobim', '', 'Bb Major', 140, '4/4', '40마디 A–B–A', '중급', 'bossa nova, Jobim, Bb major', '1960년 Jobim의 보사노바. Dm7–Db7–Cm7–B7#11로 반음씩 내려가는 4마디 리프가 곡의 전부이고, B 섹션에서 Ebm7–Ab7–Dbmaj7로 반음 위에 다녀옵니다. 멜로디가 거의 한 음만 쓰는 것으로 유명합니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(163, 'A1', 'A1', 1, 16, 'Gb Major', 'Dm7–Db7–Cm7–B7#11이 두 번, Fm7–Bb7–Ebmaj7–Ab7–Dm7–Db7–Cm7–B7#11–Bb6.', 1),
(163, 'B', 'B', 17, 24, 'Db Major', 'Ebm7–Ab7–Dbmaj7–C#m7–F#7–Bmaj7–Cm7b5 F7로 반음 위에 다녀오는 8마디.', 2),
(163, 'A2', 'A2', 25, 40, 'Gb Major', '', 3);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(16301, 163, 1, 'A1', 'Gb Major', 'Dm7', 'Gb Major의 bvi7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(16302, 163, 2, 'A1', 'Gb Major', 'Db7', 'Gb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Db7)'),
(16303, 163, 3, 'A1', 'Gb Major', 'Cm7', 'Gb Major의 #iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(16304, 163, 4, 'A1', 'Gb Major', 'B7#11', 'Gb Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (B7#11)'),
(16305, 163, 5, 'A1', 'Gb Major', 'Dm7', 'Gb Major의 bvi7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(16306, 163, 6, 'A1', 'Gb Major', 'Db7', 'Gb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Db7)'),
(16307, 163, 7, 'A1', 'Gb Major', 'Cm7', 'Gb Major의 #iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(16308, 163, 8, 'A1', 'Gb Major', 'B7#11', 'Gb Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (B7#11)'),
(16309, 163, 9, 'A1', 'Eb Major', 'Fm7', 'Eb Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Fm7)'),
(16310, 163, 10, 'A1', 'Eb Major', 'Bb7', 'Eb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Bb7)'),
(16311, 163, 11, 'A1', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(16312, 163, 12, 'A1', 'Eb Major', 'Ab7', 'Eb Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Ab7)'),
(16313, 163, 13, 'A1', 'C Minor', 'Dm7', 'C Minor의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Dm7)'),
(16314, 163, 14, 'A1', 'C Minor', 'Db7', 'C Minor의 bII7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Db7)'),
(16315, 163, 15, 'A1', 'C Minor', 'Cm7 / B7#11', 'C Minor의 i7(토닉) → VII7(컬러 코드). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '5번줄 루트 Shell (Cm7)'),
(16316, 163, 16, 'A1', 'C Minor', 'Bb6', 'C Minor의 bVII6(식스th (6)).', '4번줄 루트 (Bb6)'),
(16317, 163, 17, 'B', 'Db Major', 'Ebm7', 'Db Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Ebm7)'),
(16318, 163, 18, 'B', 'Db Major', 'Ab7', 'Db Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Ab7)'),
(16319, 163, 19, 'B', 'Db Major', 'Dbmaj7', 'Db Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Dbmaj7)'),
(16320, 163, 20, 'B', 'Db Major', 'Dbmaj7', 'Db Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Dbmaj7)'),
(16321, 163, 21, 'B', 'B Major', 'C#m7', 'B Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (C#m7)'),
(16322, 163, 22, 'B', 'B Major', 'F#7', 'B Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (F#7)'),
(16323, 163, 23, 'B', 'B Major', 'Bmaj7', 'B Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Bmaj7)'),
(16324, 163, 24, 'B', 'B Major', 'Cm7b5 / F7', 'B Major의 bii7b5→#IV7. Bb를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (Cm7b5)'),
(16325, 163, 25, 'A2', 'Gb Major', 'Dm7', 'Gb Major의 bvi7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(16326, 163, 26, 'A2', 'Gb Major', 'Db7', 'Gb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Db7)'),
(16327, 163, 27, 'A2', 'Gb Major', 'Cm7', 'Gb Major의 #iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(16328, 163, 28, 'A2', 'Gb Major', 'B7#11', 'Gb Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (B7#11)'),
(16329, 163, 29, 'A2', 'Gb Major', 'Dm7', 'Gb Major의 bvi7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Dm7)'),
(16330, 163, 30, 'A2', 'Gb Major', 'Db7', 'Gb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Db7)'),
(16331, 163, 31, 'A2', 'Gb Major', 'Cm7', 'Gb Major의 #iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Cm7)'),
(16332, 163, 32, 'A2', 'Gb Major', 'B7#11', 'Gb Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (B7#11)'),
(16333, 163, 33, 'A2', 'Eb Major', 'Fm7', 'Eb Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Fm7)'),
(16334, 163, 34, 'A2', 'Eb Major', 'Bb7', 'Eb Major의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (Bb7)'),
(16335, 163, 35, 'A2', 'Eb Major', 'Ebmaj7', 'Eb Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Ebmaj7)'),
(16336, 163, 36, 'A2', 'Eb Major', 'Ab7', 'Eb Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (Ab7)'),
(16337, 163, 37, 'A2', 'F Minor', 'Db6', 'F Minor의 bVI6(식스th (6)).', '4번줄 루트 (Db6)'),
(16338, 163, 38, 'A2', 'F Minor', 'C7', 'F Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (C7)'),
(16339, 163, 39, 'A2', 'F Minor', 'Bmaj7', 'F Minor의 #IVmaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Bmaj7)'),
(16340, 163, 40, 'A2', 'F Minor', 'Bb6', 'F Minor의 IV6(식스th (6)).', '4번줄 루트 (Bb6)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(16301, 0.00, 4.00, 'Dm7', 'D', 'm7', 'bvi7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(16302, 0.00, 4.00, 'Db7', 'Db', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(16303, 0.00, 4.00, 'Cm7', 'C', 'm7', '#iv7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(16304, 0.00, 4.00, 'B7#11', 'B', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D# / A', 'B, C#, D#, E, F#, G#, A'),
(16305, 0.00, 4.00, 'Dm7', 'D', 'm7', 'bvi7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(16306, 0.00, 4.00, 'Db7', 'Db', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(16307, 0.00, 4.00, 'Cm7', 'C', 'm7', '#iv7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(16308, 0.00, 4.00, 'B7#11', 'B', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D# / A', 'B, C#, D#, E, F#, G#, A'),
(16309, 0.00, 4.00, 'Fm7', 'F', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(16310, 0.00, 4.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(16311, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(16312, 0.00, 4.00, 'Ab7', 'Ab', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(16313, 0.00, 4.00, 'Dm7', 'D', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(16314, 0.00, 4.00, 'Db7', 'Db', '7', 'bII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(16315, 0.00, 2.00, 'Cm7', 'C', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(16315, 2.00, 2.00, 'B7#11', 'B', '7', 'VII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D# / A', 'B, C#, D#, E, F#, G#, A'),
(16316, 0.00, 4.00, 'Bb6', 'Bb', '6', 'bVII6', '컬러 코드', 'Ionian', 'Major Pentatonic / 6th', 'D / G', 'Bb, C, D, Eb, F, G, A'),
(16317, 0.00, 4.00, 'Ebm7', 'Eb', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Gb / Db', 'Eb, F, Gb, Ab, Bb, C, Db'),
(16318, 0.00, 4.00, 'Ab7', 'Ab', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(16319, 0.00, 4.00, 'Dbmaj7', 'Db', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F / C', 'Db, Eb, F, Gb, Ab, Bb, C'),
(16320, 0.00, 4.00, 'Dbmaj7', 'Db', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'F / C', 'Db, Eb, F, Gb, Ab, Bb, C'),
(16321, 0.00, 4.00, 'C#m7', 'C#', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'E / B', 'C#, D#, E, F#, G#, A#, B'),
(16322, 0.00, 4.00, 'F#7', 'F#', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A# / E', 'F#, G#, A#, B, C#, D#, E'),
(16323, 0.00, 4.00, 'Bmaj7', 'B', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'D# / A#', 'B, C#, D#, E, F#, G#, A#'),
(16324, 0.00, 2.00, 'Cm7b5', 'C', 'm7b5', 'bii7b5', '컬러 코드', 'Locrian', 'Locrian #2', 'Eb / Bb', 'C, Db, Eb, F, Gb, Ab, Bb'),
(16324, 2.00, 2.00, 'F7', 'F', '7', '#IV7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A / Eb', 'F, G, A, Bb, C, D, Eb'),
(16325, 0.00, 4.00, 'Dm7', 'D', 'm7', 'bvi7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(16326, 0.00, 4.00, 'Db7', 'Db', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(16327, 0.00, 4.00, 'Cm7', 'C', 'm7', '#iv7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(16328, 0.00, 4.00, 'B7#11', 'B', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D# / A', 'B, C#, D#, E, F#, G#, A'),
(16329, 0.00, 4.00, 'Dm7', 'D', 'm7', 'bvi7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F / C', 'D, E, F, G, A, B, C'),
(16330, 0.00, 4.00, 'Db7', 'Db', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F / Cb', 'Db, Eb, F, Gb, Ab, Bb, Cb'),
(16331, 0.00, 4.00, 'Cm7', 'C', 'm7', '#iv7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Eb / Bb', 'C, D, Eb, F, G, A, Bb'),
(16332, 0.00, 4.00, 'B7#11', 'B', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D# / A', 'B, C#, D#, E, F#, G#, A'),
(16333, 0.00, 4.00, 'Fm7', 'F', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'Ab / Eb', 'F, G, Ab, Bb, C, D, Eb'),
(16334, 0.00, 4.00, 'Bb7', 'Bb', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D / Ab', 'Bb, C, D, Eb, F, G, Ab'),
(16335, 0.00, 4.00, 'Ebmaj7', 'Eb', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'G / D', 'Eb, F, G, Ab, Bb, C, D'),
(16336, 0.00, 4.00, 'Ab7', 'Ab', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C / Gb', 'Ab, Bb, C, Db, Eb, F, Gb'),
(16337, 0.00, 4.00, 'Db6', 'Db', '6', 'bVI6', '컬러 코드', 'Ionian', 'Major Pentatonic / 6th', 'F / Bb', 'Db, Eb, F, Gb, Ab, Bb, C'),
(16338, 0.00, 4.00, 'C7', 'C', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E / Bb', 'C, D, E, F, G, A, Bb'),
(16339, 0.00, 4.00, 'Bmaj7', 'B', 'maj7', '#IVmaj7', '컬러 코드', 'Ionian', 'Lydian', 'D# / A#', 'B, C#, D#, E, F#, G#, A#'),
(16340, 0.00, 4.00, 'Bb6', 'Bb', '6', 'IV6', '서브도미넌트', 'Ionian', 'Major Pentatonic / 6th', 'D / G', 'Bb, C, D, Eb, F, G, A');

-- ---------------------------------------------------------------------
-- Triste (triste)
-- ---------------------------------------------------------------------
INSERT INTO songs (id, slug, title, composer, lyricist, original_key, tempo_bpm, meter, song_form, difficulty, tags, description, is_seed) VALUES
(164, 'triste', 'Triste', 'Antonio Carlos Jobim', '', 'A Major', 132, '4/4', '32마디 A–B', '중급', 'bossa nova, Jobim, A major', '1967년 Jobim의 보사노바. Amaj7–Fmaj7#11–C#m7–F#7b9–Bm7–G#m7b5–C#7b9로 도는 A와 Amaj7–Am7–D7으로 장조에서 단조로 흐려지는 B가 있습니다.', 1);

INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES
(164, 'A', 'A', 1, 16, 'F Major', 'Amaj7–Fmaj7#11–C#m7–F#7b9–Bm7–G#m7b5 C#7b9–F#m7–G#7#9–C#maj7–D#m7 G#7–Bm7 E7.', 1),
(164, 'B', 'B', 17, 32, 'A Major', 'Amaj7–Am7–D7로 같은 근음에서 장조와 단조를 오가는 16마디.', 2);

INSERT INTO measures (id, song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES
(16401, 164, 1, 'A', 'F Major', 'Amaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Amaj7)'),
(16402, 164, 2, 'A', 'F Major', 'Amaj7', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Amaj7)'),
(16403, 164, 3, 'A', 'F Major', 'Fmaj7#11', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7#11)'),
(16404, 164, 4, 'A', 'F Major', 'Fmaj7#11', 'F Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Fmaj7#11)'),
(16405, 164, 5, 'A', 'A Major', 'Amaj7', 'A Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Amaj7)'),
(16406, 164, 6, 'A', 'A Major', 'Amaj7', 'A Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Amaj7)'),
(16407, 164, 7, 'A', 'A Major', 'C#m7', 'A Major의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (C#m7)'),
(16408, 164, 8, 'A', 'A Major', 'F#7b9', 'A Major의 VI7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (F#7b9)'),
(16409, 164, 9, 'A', 'Gb Minor', 'Bm7', 'Gb Minor의 iv7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Bm7)'),
(16410, 164, 10, 'A', 'Gb Minor', 'G#m7b5 / C#7b9', 'Gb Minor의 ii7b5→V7. Gb를 향하는 단조 ii–V. b5가 V7의 3도로 반음 해결되는 소리를 확인하세요.', '5번줄 루트 Drop 3 (G#m7b5)'),
(16411, 164, 11, 'A', 'Gb Minor', 'F#m7', 'Gb Minor의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (F#m7)'),
(16412, 164, 12, 'A', 'Gb Minor', 'G#7#9', 'Gb Minor의 II7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (G#7#9)'),
(16413, 164, 13, 'A', 'Db Major', 'C#maj7', 'Db Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (C#maj7)'),
(16414, 164, 14, 'A', 'Db Major', 'D#m7 / G#7', 'Db Major의 ii7→V7, 기본 ii–V. 다음 Db 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (D#m7)'),
(16415, 164, 15, 'A', 'Db Major', 'C#maj7 / F#7', 'Db Major의 Imaj7(토닉) → IV7(서브도미넌트). 두 코드의 가이드톤을 이어서 라인을 만들어 보세요.', '6번줄 루트 Drop 3 (C#maj7)'),
(16416, 164, 16, 'A', 'Db Major', 'Bm7 / E7', 'Db Major의 bvii7→bIII7, ii–V(2-5) 진행. 다음 A 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Bm7)'),
(16417, 164, 17, 'B', 'A Major', 'Amaj7', 'A Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Amaj7)'),
(16418, 164, 18, 'B', 'A Major', 'Amaj7', 'A Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Amaj7)'),
(16419, 164, 19, 'B', 'A Major', 'Am7', 'A Major의 i7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Am7)'),
(16420, 164, 20, 'B', 'A Major', 'D7', 'A Major의 IV7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (D7)'),
(16421, 164, 21, 'B', 'A Major', 'Amaj7', 'A Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Amaj7)'),
(16422, 164, 22, 'B', 'A Major', 'Amaj7', 'A Major의 Imaj7, 토닉. 3도·7도를 축으로 멜로디를 얹고 필요하면 9도·#11을 더하세요.', '6번줄 루트 Drop 3 (Amaj7)'),
(16423, 164, 23, 'B', 'A Major', 'Em7', 'A Major의 v7. 마이너 계열 코드로, 도리안 스케일의 9도·13도를 텐션으로 쓸 수 있습니다.', '5번줄 루트 Shell (Em7)'),
(16424, 164, 24, 'B', 'A Major', 'A7', 'A Major의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (A7)'),
(16425, 164, 25, 'B', 'B Minor', 'Dmaj7', 'B Minor의 bIIImaj7. 메이저 7th의 밝은 사운드. 7도가 다음 코드의 3도로 이어지는지 확인하세요.', '6번줄 루트 Drop 3 (Dmaj7)'),
(16426, 164, 26, 'B', 'B Minor', 'G7', 'B Minor의 bVI7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (G7)'),
(16427, 164, 27, 'B', 'B Minor', 'C#m7 / F#7', 'B Minor의 ii7→V7, 기본 ii–V. 다음 B 코드의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (C#m7)'),
(16428, 164, 28, 'B', 'B Minor', 'B7', 'B Minor의 I7. 도미넌트 7th. 반음 위/아래 코드로 해결되는 방향을 확인하세요.', '6번줄 루트 Shell (B7)'),
(16429, 164, 29, 'B', 'A Minor', 'Bm7', 'A Minor의 ii7. 다음 도미넌트로 가는 서브도미넌트. 3도·7도 가이드톤을 기억하세요.', '5번줄 루트 Shell (Bm7)'),
(16430, 164, 30, 'B', 'A Minor', 'E7', 'A Minor의 V7. b9·#9·b13 텐션으로 다음 토닉의 3도를 반음으로 노려보세요.', '6번줄 루트 Shell (E7)'),
(16431, 164, 31, 'B', 'A Minor', 'Am7 / D7', 'A Minor의 i7→IV7, ii–V(2-5) 진행. G 코드를 향하는 흐름으로, D7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)'),
(16432, 164, 32, 'B', 'A Minor', 'Am7 / D7', 'A Minor의 i7→IV7, ii–V(2-5) 진행. G 코드를 향하는 흐름으로, D7의 3도·7도를 목표로 잡으세요.', '5번줄 루트 Shell (Am7)');

INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES
(16401, 0.00, 4.00, 'Amaj7', 'A', 'maj7', 'IIImaj7', '토닉 대리', 'Ionian', 'Lydian', 'C# / G#', 'A, B, C#, D, E, F#, G#'),
(16402, 0.00, 4.00, 'Amaj7', 'A', 'maj7', 'IIImaj7', '토닉 대리', 'Ionian', 'Lydian', 'C# / G#', 'A, B, C#, D, E, F#, G#'),
(16403, 0.00, 4.00, 'Fmaj7#11', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(16404, 0.00, 4.00, 'Fmaj7#11', 'F', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'A / E', 'F, G, A, Bb, C, D, E'),
(16405, 0.00, 4.00, 'Amaj7', 'A', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'C# / G#', 'A, B, C#, D, E, F#, G#'),
(16406, 0.00, 4.00, 'Amaj7', 'A', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'C# / G#', 'A, B, C#, D, E, F#, G#'),
(16407, 0.00, 4.00, 'C#m7', 'C#', 'm7', 'iii7', '토닉 대리', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'E / B', 'C#, D#, E, F#, G#, A#, B'),
(16408, 0.00, 4.00, 'F#7b9', 'F#', '7', 'VI7', '토닉 대리', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A# / E', 'F#, G#, A#, B, C#, D#, E'),
(16409, 0.00, 4.00, 'Bm7', 'B', 'm7', 'iv7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(16410, 0.00, 2.00, 'G#m7b5', 'G#', 'm7b5', 'ii7b5', '서브도미넌트', 'Locrian', 'Locrian #2', 'B / F#', 'G#, A, B, C#, D, E, F#'),
(16410, 2.00, 2.00, 'C#7b9', 'C#', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'E# / B', 'C#, D#, E#, F#, G#, A#, B'),
(16411, 0.00, 4.00, 'F#m7', 'F#', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'A / E', 'F#, G#, A, B, C#, D#, E'),
(16412, 0.00, 4.00, 'G#7#9', 'G#', '7', 'II7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B# / F#', 'G#, A#, B#, C#, D#, E#, F#'),
(16413, 0.00, 4.00, 'C#maj7', 'C#', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E# / B#', 'C#, D#, E#, F#, G#, A#, B#'),
(16414, 0.00, 2.00, 'D#m7', 'D#', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'F# / C#', 'D#, E#, F#, G#, A#, B#, C#'),
(16414, 2.00, 2.00, 'G#7', 'G#', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B# / F#', 'G#, A#, B#, C#, D#, E#, F#'),
(16415, 0.00, 2.00, 'C#maj7', 'C#', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'E# / B#', 'C#, D#, E#, F#, G#, A#, B#'),
(16415, 2.00, 2.00, 'F#7', 'F#', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A# / E', 'F#, G#, A#, B, C#, D#, E'),
(16416, 0.00, 2.00, 'Bm7', 'B', 'm7', 'bvii7', '컬러 코드', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(16416, 2.00, 2.00, 'E7', 'E', '7', 'bIII7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(16417, 0.00, 4.00, 'Amaj7', 'A', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'C# / G#', 'A, B, C#, D, E, F#, G#'),
(16418, 0.00, 4.00, 'Amaj7', 'A', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'C# / G#', 'A, B, C#, D, E, F#, G#'),
(16419, 0.00, 4.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(16420, 0.00, 4.00, 'D7', 'D', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(16421, 0.00, 4.00, 'Amaj7', 'A', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'C# / G#', 'A, B, C#, D, E, F#, G#'),
(16422, 0.00, 4.00, 'Amaj7', 'A', 'maj7', 'Imaj7', '토닉', 'Ionian', 'Lydian', 'C# / G#', 'A, B, C#, D, E, F#, G#'),
(16423, 0.00, 4.00, 'Em7', 'E', 'm7', 'v7', '도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'G / D', 'E, F#, G, A, B, C#, D'),
(16424, 0.00, 4.00, 'A7', 'A', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'C# / G', 'A, B, C#, D, E, F#, G'),
(16425, 0.00, 4.00, 'Dmaj7', 'D', 'maj7', 'bIIImaj7', '컬러 코드', 'Ionian', 'Lydian', 'F# / C#', 'D, E, F#, G, A, B, C#'),
(16426, 0.00, 4.00, 'G7', 'G', '7', 'bVI7', '컬러 코드', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'B / F', 'G, A, B, C, D, E, F'),
(16427, 0.00, 2.00, 'C#m7', 'C#', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'E / B', 'C#, D#, E, F#, G#, A#, B'),
(16427, 2.00, 2.00, 'F#7', 'F#', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'A# / E', 'F#, G#, A#, B, C#, D#, E'),
(16428, 0.00, 4.00, 'B7', 'B', '7', 'I7', '토닉', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'D# / A', 'B, C#, D#, E, F#, G#, A'),
(16429, 0.00, 4.00, 'Bm7', 'B', 'm7', 'ii7', '서브도미넌트', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'D / A', 'B, C#, D, E, F#, G#, A'),
(16430, 0.00, 4.00, 'E7', 'E', '7', 'V7', '도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'G# / D', 'E, F#, G#, A, B, C#, D'),
(16431, 0.00, 2.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(16431, 2.00, 2.00, 'D7', 'D', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C'),
(16432, 0.00, 2.00, 'Am7', 'A', 'm7', 'i7', '토닉', 'Dorian', 'Aeolian / Minor Pentatonic + 9', 'C / G', 'A, B, C, D, E, F#, G'),
(16432, 2.00, 2.00, 'D7', 'D', '7', 'IV7', '서브도미넌트', 'Mixolydian', 'Lydian Dominant / Bebop Dominant', 'F# / C', 'D, E, F#, G, A, B, C');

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
SELECT 11002, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11003, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11003, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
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
SELECT 11010, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11011, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11012, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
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
SELECT 11020, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11021, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11022, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11023, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11024, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11025, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11026, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11027, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11028, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11029, 13, 'Turnaround (G7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 13);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11030, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11031, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11032, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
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
SELECT 11131, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11132, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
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
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11501, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11501, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11502, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11502, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11503, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11503, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11504, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11504, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11505, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11505, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11506, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11506, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11507, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11507, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11508, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11508, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11509, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11509, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11510, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11510, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11511, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11512, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11512, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11513, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11513, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11514, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11515, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11516, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11516, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11517, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11518, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11518, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11519, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11519, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11520, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11521, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11522, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11523, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11523, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11524, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11524, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11525, 29, 'Whole Tone Dominant 7#5' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 29);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11526, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11526, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11527, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11528, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11529, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11530, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11531, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11532, 29, 'Whole Tone Dominant 7#5' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 29);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11601, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11601, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11602, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11602, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11603, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11603, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11604, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11604, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11605, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11605, 29, 'Whole Tone Dominant 7#5' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 29);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11606, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11606, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11607, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11607, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11608, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11608, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11609, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11610, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11611, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11612, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11612, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11613, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11614, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11614, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11615, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11615, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11616, 29, 'Whole Tone Dominant 7#5' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 29);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11616, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11617, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11618, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11619, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11619, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11620, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11620, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11621, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11621, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11622, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11622, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11623, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11624, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11625, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11626, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11627, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11628, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11629, 17, 'Tritone Substitution' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 17);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11630, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11630, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11631, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11631, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11632, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11701, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11701, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11702, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11703, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11704, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11705, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11706, 30, 'Mixolydian Bebop Dominant' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 30);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11707, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11708, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11708, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11709, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11710, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11711, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11712, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11801, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11801, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11802, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11802, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11803, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11803, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11804, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11804, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11805, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11806, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11806, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11807, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11807, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11808, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11808, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11809, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11810, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11811, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11812, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11901, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11901, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11902, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11902, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11903, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11903, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11904, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11904, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11905, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11906, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11906, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11907, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11907, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11908, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11908, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11909, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11910, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11911, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 11912, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12001, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12001, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12002, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12002, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12003, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12003, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12004, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12004, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12005, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12005, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12006, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12006, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12007, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12007, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12008, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12008, 29, 'Whole Tone Dominant 7#5' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 29);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12009, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12009, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12010, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12010, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12011, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12012, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12012, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12013, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12013, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12014, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12014, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12015, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12016, 29, 'Whole Tone Dominant 7#5' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 29);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12016, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12017, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12018, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12019, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12020, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12021, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12022, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12023, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12023, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12024, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12024, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12025, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12026, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12027, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12028, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12029, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12029, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12030, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12031, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12032, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12101, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12101, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12102, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12102, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12103, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12103, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12104, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12104, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12105, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12106, 30, 'Mixolydian Bebop Dominant' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 30);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12107, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12108, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12109, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12110, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12111, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12112, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12113, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12114, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12115, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12116, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12117, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12117, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12118, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12119, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12120, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12121, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12122, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12123, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12124, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12125, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12126, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12127, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12128, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12129, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12130, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12131, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12132, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12201, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12202, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12202, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12203, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12203, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12204, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12205, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12206, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12207, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12208, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12209, 13, 'Turnaround (G7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 13);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12210, 14, 'ii-V-I Major with b9 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 14);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12211, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12212, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12213, 17, 'Tritone Substitution' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 17);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12214, 30, 'Mixolydian Bebop Dominant' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 30);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12215, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12216, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12301, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12302, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12303, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12304, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12305, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12306, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12307, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12308, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12309, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12310, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12311, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12312, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12313, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12314, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12315, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12316, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12317, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12318, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12319, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12320, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12321, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12322, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12323, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12324, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12325, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12326, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12327, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12328, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12329, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12330, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12331, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12332, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12401, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12402, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12403, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12404, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12405, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12406, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12407, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12408, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12409, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12410, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12411, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12412, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12413, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12414, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12415, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12416, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12417, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12418, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12419, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12420, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12421, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12422, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12423, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12424, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12425, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12426, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12427, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12428, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12429, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12430, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12431, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12432, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12501, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12502, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12502, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12503, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12503, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12504, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12504, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12505, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12505, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12506, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12506, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12507, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12508, 9, 'ii-V-I Major in E' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 9);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12508, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12509, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12510, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12511, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12512, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12513, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12513, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12514, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12514, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12515, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12516, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12601, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12602, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12603, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12604, 9, 'ii-V-I Major in E' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 9);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12605, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12606, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12607, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12608, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12609, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12610, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12611, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12612, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12613, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12614, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12615, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12616, 9, 'ii-V-I Major in E' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 9);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12701, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12702, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12703, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12703, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12704, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12705, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12706, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12707, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12707, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12708, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12709, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12710, 13, 'Turnaround (G7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 13);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12711, 14, 'ii-V-I Major with b9 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 14);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12712, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12713, 17, 'Tritone Substitution' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 17);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12714, 30, 'Mixolydian Bebop Dominant' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 30);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12715, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12716, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12717, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12718, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12719, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12720, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12721, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12722, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12723, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12724, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12725, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12726, 13, 'Turnaround (G7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 13);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12727, 14, 'ii-V-I Major with b9 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 14);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12728, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12729, 17, 'Tritone Substitution' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 17);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12730, 30, 'Mixolydian Bebop Dominant' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 30);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12731, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12732, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12801, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12801, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12802, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12802, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12803, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12803, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12804, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12804, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12805, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12806, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12807, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12808, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12808, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12809, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12809, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12810, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12810, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12811, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12812, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12813, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12814, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12815, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12816, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12817, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12818, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12819, 9, 'ii-V-I Major in E' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 9);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12820, 9, 'ii-V-I Major in E' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 9);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12821, 29, 'Whole Tone Dominant 7#5' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 29);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12822, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12823, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12823, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12824, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12825, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12826, 29, 'Whole Tone Dominant 7#5' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 29);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12827, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12828, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12829, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12830, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12831, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12832, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12901, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12902, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12902, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12903, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12903, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12904, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12904, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12905, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12905, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12906, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12907, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12907, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12908, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12908, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12909, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12910, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12911, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12911, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12912, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12913, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12913, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12914, 29, 'Whole Tone Dominant 7#5' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 29);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12915, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12916, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12916, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12917, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12917, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12918, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12918, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12919, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12919, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12920, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12920, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12921, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12921, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12922, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12922, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12923, 9, 'ii-V-I Major in E' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 9);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12924, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12925, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12926, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12927, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12927, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12928, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12929, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12929, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12930, 29, 'Whole Tone Dominant 7#5' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 29);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12931, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 12932, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13001, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13002, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13003, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13004, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13005, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13006, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13007, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13008, 13, 'Turnaround (G7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 13);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13009, 14, 'ii-V-I Major with b9 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 14);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13010, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13011, 17, 'Tritone Substitution' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 17);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13012, 30, 'Mixolydian Bebop Dominant' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 30);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13013, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13014, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13015, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13016, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13017, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13017, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13018, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13019, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13020, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13021, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13022, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13023, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13024, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13025, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13026, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13027, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13028, 13, 'Turnaround (G7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 13);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13029, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13030, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13031, 14, 'ii-V-I Major with b9 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 14);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13032, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13101, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13102, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13103, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13104, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13105, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13106, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13106, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13107, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13107, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13108, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13109, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13110, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13111, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13112, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13113, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13114, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13115, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13116, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13117, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13117, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13118, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13118, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13119, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13119, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13120, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13120, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13121, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13122, 29, 'Whole Tone Dominant 7#5' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 29);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13123, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13124, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13125, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13126, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13127, 14, 'ii-V-I Major with b9 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 14);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13128, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13129, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13130, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13131, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13132, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13201, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13201, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13202, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13202, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13203, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13203, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13204, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13204, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13205, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13205, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13206, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13206, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13207, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13207, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13208, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13209, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13210, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13210, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13211, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13212, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13212, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13213, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13214, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13214, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13215, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13215, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13216, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13216, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13217, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13217, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13218, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13218, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13219, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13219, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13220, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13221, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13221, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13222, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13223, 14, 'ii-V-I Major with b9 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 14);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13224, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13225, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13226, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13227, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13227, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13228, 29, 'Whole Tone Dominant 7#5' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 29);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13229, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13230, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13231, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13231, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13232, 29, 'Whole Tone Dominant 7#5' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 29);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13301, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13301, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13302, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13302, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13303, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13304, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13305, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13305, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13306, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13306, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13307, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13307, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13308, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13309, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13309, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13310, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13310, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13311, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13312, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13313, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13313, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13314, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13315, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13316, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13317, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13318, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13319, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13320, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13321, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13321, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13322, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13323, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13324, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13325, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13326, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13327, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13328, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13329, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13330, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13331, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13332, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13401, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13401, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13402, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13402, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13403, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13404, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13405, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13406, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13406, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13407, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13407, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13408, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13409, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13410, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13411, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13412, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13413, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13414, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13414, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13415, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13415, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13416, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13417, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13417, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13418, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13418, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13419, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13419, 30, 'Mixolydian Bebop Dominant' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 30);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13420, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13421, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13421, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13422, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13423, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13424, 29, 'Whole Tone Dominant 7#5' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 29);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13425, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13426, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13427, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13428, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13429, 14, 'ii-V-I Major with b9 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 14);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13430, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13430, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13431, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13431, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13432, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13501, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13501, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13502, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13502, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13503, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13504, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13504, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13505, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13506, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13507, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13508, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13509, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13509, 9, 'ii-V-I Major in E' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 9);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13510, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13510, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13511, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13511, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13512, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13513, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13514, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13515, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13515, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13516, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13517, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13518, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13519, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13520, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13521, 13, 'Turnaround (G7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 13);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13522, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13523, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13524, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13525, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13526, 9, 'ii-V-I Major in E' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 9);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13527, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13528, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13529, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13530, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13530, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13531, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13532, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13601, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13601, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13602, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13602, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13603, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13603, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13604, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13605, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13605, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13606, 30, 'Mixolydian Bebop Dominant' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 30);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13606, 14, 'ii-V-I Major with b9 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 14);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13607, 30, 'Mixolydian Bebop Dominant' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 30);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13607, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13608, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13608, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13609, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13610, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13611, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13611, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13612, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13613, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13613, 13, 'Turnaround (G7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 13);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13614, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13614, 14, 'ii-V-I Major with b9 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 14);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13615, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13615, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13616, 17, 'Tritone Substitution' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 17);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13616, 30, 'Mixolydian Bebop Dominant' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 30);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13617, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13618, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13618, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13619, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13620, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13621, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13621, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13622, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13623, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13624, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13625, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13626, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13627, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13628, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13629, 14, 'ii-V-I Major with b9 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 14);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13629, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13630, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13630, 14, 'ii-V-I Major with b9 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 14);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13631, 30, 'Mixolydian Bebop Dominant' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 30);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13631, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13632, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13701, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13701, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13702, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13702, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13703, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13703, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13704, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13705, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13705, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13706, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13706, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13707, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13707, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13708, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13708, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13709, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13709, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13710, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13710, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13711, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13711, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13712, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13713, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13714, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13715, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13715, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13716, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13717, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13718, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13719, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13720, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13721, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13721, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13722, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13723, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13723, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13724, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13725, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13726, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13727, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13727, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13728, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13729, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13730, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13731, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13732, 13, 'Turnaround (G7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 13);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13801, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13801, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13802, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13802, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13803, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13803, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13804, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13804, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13805, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13806, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13806, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13807, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13807, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13808, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13808, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13809, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13809, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13810, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13811, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13811, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13812, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13812, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13813, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13813, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13814, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13814, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13815, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13815, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13816, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13817, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13817, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13818, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13819, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13820, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13821, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13821, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13822, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13822, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13823, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13823, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13824, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13824, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13825, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13826, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13827, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13827, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13828, 29, 'Whole Tone Dominant 7#5' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 29);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13829, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13829, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13830, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13831, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13832, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13901, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13901, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13902, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13902, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13903, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13903, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13904, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13905, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13905, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13906, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13906, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13907, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13907, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13908, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13908, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13909, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13909, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13910, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13910, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13911, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13911, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13912, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13912, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13913, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13913, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13914, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13914, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13915, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13915, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13916, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13916, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13917, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13918, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13919, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13920, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13921, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13921, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13922, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13923, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13923, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13924, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13924, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13925, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13926, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13927, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13927, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13928, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13929, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13930, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13931, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 13932, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14001, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14001, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14002, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14003, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14004, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14004, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14005, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14005, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14006, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14006, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14007, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14007, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14008, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14008, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14009, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14009, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14010, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14010, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14011, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14012, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14013, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14014, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14015, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14016, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14017, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14018, 17, 'Tritone Substitution' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 17);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14019, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14020, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14021, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14021, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14022, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14022, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14023, 29, 'Whole Tone Dominant 7#5' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 29);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14023, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14024, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14025, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14026, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14027, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14028, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14029, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14030, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14031, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14032, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14101, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14101, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14102, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14102, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14103, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14103, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14104, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14105, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14105, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14106, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14106, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14107, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14107, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14108, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14108, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14109, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14110, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14110, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14111, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14112, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14113, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14113, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14114, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14114, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14115, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14116, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14201, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14201, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14202, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14202, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14203, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14203, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14204, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14204, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14205, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14205, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14206, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14206, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14207, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14207, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14208, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14208, 14, 'ii-V-I Major with b9 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 14);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14209, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14210, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14211, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14212, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14212, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14213, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14214, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14215, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14216, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14216, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14217, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14217, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14218, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14218, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14219, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14219, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14220, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14220, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14221, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14221, 30, 'Mixolydian Bebop Dominant' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 30);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14222, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14223, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14224, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14224, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14225, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14225, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14226, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14226, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14227, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14228, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14229, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14230, 13, 'Turnaround (G7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 13);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14230, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14231, 29, 'Whole Tone Dominant 7#5' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 29);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14232, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14301, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14301, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14302, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14302, 14, 'ii-V-I Major with b9 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 14);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14303, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14303, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14304, 13, 'Turnaround (G7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 13);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14304, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14305, 30, 'Mixolydian Bebop Dominant' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 30);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14305, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14306, 17, 'Tritone Substitution' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 17);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14306, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14307, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14307, 30, 'Mixolydian Bebop Dominant' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 30);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14308, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14309, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14309, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14310, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14310, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14311, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14312, 13, 'Turnaround (G7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 13);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14312, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14313, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14314, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14314, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14315, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14315, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14316, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14317, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14317, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14318, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14318, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14319, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14319, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14320, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14321, 14, 'ii-V-I Major with b9 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 14);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14322, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14323, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14323, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14324, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14325, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14326, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14327, 17, 'Tritone Substitution' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 17);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14328, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14329, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14330, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14331, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14332, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14401, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14401, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14402, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14402, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14403, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14403, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14404, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14405, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14405, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14406, 14, 'ii-V-I Major with b9 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 14);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14406, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14407, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14407, 17, 'Tritone Substitution' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 17);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14408, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14408, 13, 'Turnaround (G7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 13);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14409, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14409, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14410, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14410, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14411, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14411, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14412, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14412, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14501, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14501, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14502, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14502, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14503, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14503, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14504, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14504, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14505, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14506, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14507, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14508, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14508, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14509, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14510, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14511, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14512, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14601, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14601, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14602, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14603, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14604, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14605, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14606, 30, 'Mixolydian Bebop Dominant' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 30);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14607, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14608, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14608, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14609, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14610, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14611, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14612, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14701, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14701, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14702, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14702, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14703, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14703, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14704, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14704, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14705, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14706, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14706, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14707, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14708, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14709, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14710, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14710, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14711, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14712, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14801, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14802, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14803, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14804, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14805, 9, 'ii-V-I Major in E' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 9);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14806, 9, 'ii-V-I Major in E' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 9);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14807, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14808, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14809, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14810, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14811, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14812, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14901, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14901, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14902, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14902, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14903, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14903, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14904, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14905, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14906, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14907, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14908, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14909, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14909, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14910, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14911, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 14912, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15001, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15002, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15002, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15003, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15004, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15005, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15005, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15006, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15006, 14, 'ii-V-I Major with b9 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 14);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15007, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15007, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15008, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15008, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15009, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15010, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15010, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15011, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15012, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15013, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15013, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15014, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15015, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15015, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15016, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15016, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15017, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15017, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15018, 9, 'ii-V-I Major in E' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 9);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15018, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15019, 9, 'ii-V-I Major in E' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 9);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15019, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15020, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15020, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15021, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15022, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15023, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15024, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15025, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15026, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15027, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15028, 13, 'Turnaround (G7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 13);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15029, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15030, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15031, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15032, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15101, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15101, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15102, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15103, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15103, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15104, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15105, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15106, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15107, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15108, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15109, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15110, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15111, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15112, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15112, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15113, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15114, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15115, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15116, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15117, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15118, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15119, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15120, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15121, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15122, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15123, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15124, 14, 'ii-V-I Major with b9 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 14);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15125, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15126, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15127, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15128, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15129, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15130, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15131, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15132, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15133, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15134, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15135, 9, 'ii-V-I Major in E' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 9);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15136, 9, 'ii-V-I Major in E' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 9);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15137, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15138, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15139, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15140, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15141, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15201, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15202, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15203, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15203, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15204, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15204, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15205, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15206, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15207, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15207, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15208, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15209, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15210, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15211, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15212, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15212, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15213, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15214, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15215, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15216, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15216, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15217, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15217, 14, 'ii-V-I Major with b9 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 14);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15218, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15219, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15220, 30, 'Mixolydian Bebop Dominant' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 30);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15221, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15222, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15223, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15223, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15224, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15225, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15226, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15227, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15228, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15229, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15230, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15231, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15232, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15301, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15301, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15302, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15302, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15303, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15304, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15305, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15306, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15307, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15308, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15309, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15310, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15311, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15312, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15313, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15314, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15315, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15316, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15401, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15401, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15402, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15402, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15403, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15403, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15404, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15404, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15405, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15405, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15406, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15406, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15407, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15407, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15408, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15408, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15409, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15409, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15410, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15410, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15411, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15411, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15412, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15412, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15413, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15414, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15415, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15416, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15416, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15417, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15417, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15418, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15418, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15419, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15420, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15420, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15421, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15422, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15423, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15424, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15425, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15426, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15427, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15428, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15429, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15430, 29, 'Whole Tone Dominant 7#5' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 29);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15431, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15432, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15501, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15502, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15503, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15504, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15505, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15506, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15507, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15508, 13, 'Turnaround (G7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 13);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15509, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15510, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15511, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15512, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15513, 30, 'Mixolydian Bebop Dominant' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 30);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15514, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15515, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15516, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15517, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15518, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15519, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15520, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15521, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15522, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15523, 13, 'Turnaround (G7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 13);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15524, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15601, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15602, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15603, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15604, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15605, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15606, 14, 'ii-V-I Major with b9 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 14);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15607, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15608, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15609, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15610, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15611, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15612, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15612, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15613, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15614, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15615, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15616, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15617, 17, 'Tritone Substitution' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 17);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15617, 30, 'Mixolydian Bebop Dominant' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 30);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15618, 13, 'Turnaround (G7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 13);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15618, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15619, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15619, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15620, 14, 'ii-V-I Major with b9 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 14);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15620, 30, 'Mixolydian Bebop Dominant' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 30);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15621, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15621, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15622, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15622, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15623, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15623, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15624, 17, 'Tritone Substitution' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 17);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15624, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15625, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15626, 13, 'Turnaround (G7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 13);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15627, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15628, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15629, 30, 'Mixolydian Bebop Dominant' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 30);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15630, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15631, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15631, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15632, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15632, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15701, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15701, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15702, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15702, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15703, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15703, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15704, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15704, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15705, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15706, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15707, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15708, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15709, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15710, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15711, 13, 'Turnaround (G7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 13);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15712, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15713, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15714, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15715, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15716, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15717, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15718, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15719, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15720, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15721, 29, 'Whole Tone Dominant 7#5' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 29);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15722, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15723, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15724, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15801, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15802, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15803, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15804, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15805, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15806, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15807, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15808, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15809, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15809, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15810, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15810, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15811, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15812, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15813, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15814, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15815, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15816, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15817, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15818, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15819, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15820, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15821, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15822, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15823, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15824, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15825, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15826, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15827, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15828, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15829, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15830, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15831, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15832, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15901, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15902, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15903, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15904, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15905, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15906, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15907, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15908, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15909, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15910, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15911, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15912, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15913, 13, 'Turnaround (G7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 13);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15914, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15915, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 15916, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16001, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16001, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16002, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16003, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16004, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16004, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16005, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16005, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16006, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16006, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16007, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16007, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16008, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16008, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16009, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16010, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16011, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16012, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16013, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16014, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16015, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16016, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16017, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16018, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16019, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16020, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16021, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16021, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16022, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16022, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16023, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16024, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16025, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16026, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16027, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16028, 13, 'Turnaround (G7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 13);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16029, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16029, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16030, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16031, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16032, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16101, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16101, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16102, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16102, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16103, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16103, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16104, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16104, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16105, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16106, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16107, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16107, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16108, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16109, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16110, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16111, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16112, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16113, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16114, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16115, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16116, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16117, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16117, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16118, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16118, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16119, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16120, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16121, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16122, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16123, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16124, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16125, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16126, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16126, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16127, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16128, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16129, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16130, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16131, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16132, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16133, 13, 'Turnaround (G7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 13);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16134, 14, 'ii-V-I Major with b9 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 14);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16135, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16136, 17, 'Tritone Substitution' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 17);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16137, 30, 'Mixolydian Bebop Dominant' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 30);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16138, 9, 'ii-V-I Major in E' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 9);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16139, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16140, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16141, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16141, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16142, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16142, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16143, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16143, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16144, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16144, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16145, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16146, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16147, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16148, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16149, 29, 'Whole Tone Dominant 7#5' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 29);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16150, 29, 'Whole Tone Dominant 7#5' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 29);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16151, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16152, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16153, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16154, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16155, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16156, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16157, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16158, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16159, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16160, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16161, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16161, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16162, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16163, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16164, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16201, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16202, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16203, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16204, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16205, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16206, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16207, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16208, 17, 'Tritone Substitution' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 17);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16209, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16210, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16211, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16212, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16213, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16213, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16214, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16215, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16215, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16216, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16217, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16218, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16219, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16220, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16221, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16222, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16223, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16224, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16225, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16226, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16227, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16228, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16229, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16230, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16231, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16232, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16233, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16234, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16235, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16236, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16237, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16238, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16239, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16240, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16241, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16242, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16243, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16244, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16245, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16246, 17, 'Tritone Substitution' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 17);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16247, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16248, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16249, 9, 'ii-V-I Major in E' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 9);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16250, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16251, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16252, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16253, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16254, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16255, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16256, 17, 'Tritone Substitution' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 17);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16257, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16258, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16259, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16260, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16261, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16262, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16263, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16264, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16264, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16265, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16266, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16267, 9, 'ii-V-I Major in E' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 9);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16268, 9, 'ii-V-I Major in E' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 9);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16269, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16270, 17, 'Tritone Substitution' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 17);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16271, 9, 'ii-V-I Major in E' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 9);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16272, 9, 'ii-V-I Major in E' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 9);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16273, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16274, 17, 'Tritone Substitution' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 17);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16275, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16276, 17, 'Tritone Substitution' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 17);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16301, 37, 'Dorian Vamp' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 37);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16302, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16303, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16304, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16305, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16306, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16307, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16308, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16309, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16309, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16310, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16310, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16311, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16311, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16312, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16313, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16313, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16314, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16314, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 34);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16315, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16315, 26, 'Minor ii-V-i Diminished' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 26);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16316, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16317, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16318, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16319, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16320, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16321, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16322, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16323, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16323, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16324, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16324, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16325, 18, 'ii-V Enclosure' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 18);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16326, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16327, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16328, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16329, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 19);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16330, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16331, 27, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 27);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16332, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16333, 6, 'ii-V-I Major in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 6);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16333, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16334, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 23);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16334, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16335, 28, 'Lydian Dominant 7#11' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 28);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16335, 30, 'Mixolydian Bebop Dominant' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 30);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16336, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16337, 10, 'Dominant 7th Altered (Emaj7 → C7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 10);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16338, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16339, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16340, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16401, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16401, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 22);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16402, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16402, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16403, 40, 'Blues Scale b3 to 3' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 40);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16403, 21, 'Octave Line Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 21);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16404, 33, 'Jazz Blues in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 33);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16404, 35, 'Maj7 Solo Line in F' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 35);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16405, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16406, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16407, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16408, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16409, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16409, 16, 'Minor ii-V-i' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 16);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16410, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 24);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16410, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 25);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16411, 9, 'ii-V-I Major in E' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 9);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16412, 11, 'Dominant 7th Altered' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 11);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16413, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16414, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 32);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16415, 5, 'Major Bebop in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 5);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16416, 8, 'ii-V-I Major in G' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 8);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16416, 31, 'Tritone Substitution ii-V-I' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 31);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16417, 12, 'Diminished Passing (B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 12);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16418, 13, 'Turnaround (G7alt)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 13);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16419, 38, 'Secondary ii-V (A7b9)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 38);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16419, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16420, 14, 'ii-V-I Major with b9 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 14);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16421, 15, 'Chromatic Line (Dbmaj7-Dbm7-Cm7-B°7)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 15);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16422, 17, 'Tritone Substitution' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 17);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16423, 39, 'ii-V Sequence' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 39);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16424, 30, 'Mixolydian Bebop Dominant' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 30);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16425, 20, 'ii-V-I Zone Run in Bb' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 20);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16426, 4, 'ii-V-I Major in C' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 4);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16427, 36, 'm7 Solo Line (Dorian)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 36);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16428, 9, 'ii-V-I Major in E' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 9);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16429, 1, 'ii-V-I Major in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 1);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16430, 2, 'ii-V-I Major in Ab (Guide Tone)' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 2);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16431, 3, 'Lydian IVmaj7 in Ab' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 3);
INSERT INTO measure_licks (measure_id, lick_id, note)
SELECT 16432, 7, 'Minor Line (Dorian) in Cm' FROM DUAL WHERE EXISTS (SELECT 1 FROM licks WHERE id = 7);

SET FOREIGN_KEY_CHECKS = 1;

SELECT CONCAT('재즈 스탠다드 ', COUNT(*), '곡 준비 완료') AS message FROM songs WHERE is_seed = 1;
