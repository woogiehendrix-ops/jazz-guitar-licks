-- =====================================================================
-- 릭 라이브러리 확충분 (id 19~40) — 자동 생성: tools/build_licks_v2_sql.py
-- 이미 jazz_guitar_db 를 만들어 쓰고 있는 경우, 이 파일만 가져오면
-- 기존 곡/마디/내 릭을 그대로 둔 채 릭 40종과 마디 연결이 추가됩니다.
--
-- 사용법: phpMyAdmin > jazz_guitar_db 선택 > 가져오기(Import) > 이 파일
--   · 여러 번 실행해도 안전합니다 (릭은 id 기준 갱신, 연결은 INSERT IGNORE).
--   · 새로 설치하는 경우에는 schema.sql → seed_attya.sql → seed_standards.sql
--     순서로 가져오면 이 파일 없이도 릭 40종이 모두 들어갑니다.
-- =====================================================================
SET NAMES utf8mb4;
USE jazz_guitar_db;

-- 릭 19~40 추가/갱신 ------------------------------------------------
INSERT INTO licks (id, slug, title, pattern, progression, key_center, difficulty, position_desc, tempo_bpm, beats, tab_text, notes_json, description, tips, is_seed) VALUES
(19, 'c-ii-v-i-enclosure', 'C ii–V–I 비밥 인클로저', 'ii-V-I Bebop Enclosure in C', 'Dm7 | G7 | Cmaj7', 'C Major', '중급', '7–10프렛', 132, 12.0, 'e|---------8--------------------------------------------7--8--7-----8------|
B|------10----10-------------------9--8--------------8-----------8---------|
G|7--10----------10-7--------7--10-------10-7--8--9------------------------|
D|---------------------10-9------------------------------------------------|
A|-------------------------------------------------------------------------|
E|-------------------------------------------------------------------------|', '[{"index": 1, "string": 3, "fret": 7, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 0.0, "dur": 0.5, "chord": "Dm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Dm7의 루트.", "finger": 1}, {"index": 2, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 0.5, "dur": 0.5, "chord": "Dm7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Dm7의 b3.", "finger": 4}, {"index": 3, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 1.0, "dur": 0.5, "chord": "Dm7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Dm7의 5.", "finger": 4}, {"index": 4, "string": 1, "fret": 8, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 1.5, "dur": 0.5, "chord": "Dm7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Dm7의 b7(C). 다음 마디 G7의 3도 B로 반음 내려가는 준비.", "finger": 2}, {"index": 5, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 2.0, "dur": 0.5, "chord": "Dm7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Dm7의 5.", "finger": 4}, {"index": 6, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 2.5, "dur": 0.5, "chord": "Dm7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Dm7의 b3.", "finger": 4}, {"index": 7, "string": 3, "fret": 7, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 3.0, "dur": 0.5, "chord": "Dm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Dm7의 루트.", "finger": 1}, {"index": 8, "string": 4, "fret": 10, "note": "C4", "note_name": "C", "octave": 4, "midi": 60, "freq": 261.63, "beat": 3.5, "dur": 0.5, "chord": "Dm7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Dm7의 7도 가이드톤.", "finger": 4}, {"index": 9, "string": 4, "fret": 9, "note": "B3", "note_name": "B", "octave": 3, "midi": 59, "freq": 246.94, "beat": 4.0, "dur": 0.5, "chord": "G7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "G7의 3도 가이드톤. 반음 하행.", "finger": 3}, {"index": 10, "string": 3, "fret": 7, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 4.5, "dur": 0.5, "chord": "G7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "G7의 5.", "finger": 1}, {"index": 11, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 5.0, "dur": 0.5, "chord": "G7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "G7의 7도 가이드톤.", "finger": 4}, {"index": 12, "string": 2, "fret": 9, "note": "Ab4", "note_name": "Ab", "octave": 4, "midi": 68, "freq": 415.3, "beat": 5.5, "dur": 0.5, "chord": "G7", "interval": "b9", "interval_kr": "b9 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "G7의 b9(Ab). 목표음 G를 위에서 감싸는 인클로저의 시작.", "finger": 3}, {"index": 13, "string": 2, "fret": 8, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 6.0, "dur": 0.5, "chord": "G7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "G7의 루트. 반음 하행.", "finger": 2}, {"index": 14, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 6.5, "dur": 0.5, "chord": "G7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "G7의 7도 가이드톤.", "finger": 4}, {"index": 15, "string": 3, "fret": 7, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 7.0, "dur": 0.5, "chord": "G7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "G7의 5.", "finger": 1}, {"index": 16, "string": 3, "fret": 8, "note": "D#4", "note_name": "D#", "octave": 4, "midi": 63, "freq": 311.13, "beat": 7.5, "dur": 0.5, "chord": "G7", "interval": "b13", "interval_kr": "b13 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "E의 반음 아래 D#. Cmaj7의 3도 E로 반음 상행하는 크로매틱 어프로치.", "finger": 2}, {"index": 17, "string": 3, "fret": 9, "note": "E4", "note_name": "E", "octave": 4, "midi": 64, "freq": 329.63, "beat": 8.0, "dur": 0.5, "chord": "Cmaj7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Cmaj7의 3도 E에 착지. ii-V-I 해결.", "finger": 3}, {"index": 18, "string": 2, "fret": 8, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 8.5, "dur": 0.5, "chord": "Cmaj7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Cmaj7의 5.", "finger": 2}, {"index": 19, "string": 1, "fret": 7, "note": "B4", "note_name": "B", "octave": 4, "midi": 71, "freq": 493.88, "beat": 9.0, "dur": 0.5, "chord": "Cmaj7", "interval": "7", "interval_kr": "장7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Cmaj7의 7도 가이드톤.", "finger": 1}, {"index": 20, "string": 1, "fret": 8, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 9.5, "dur": 0.5, "chord": "Cmaj7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Cmaj7의 루트. 반음 상행.", "finger": 2}, {"index": 21, "string": 1, "fret": 7, "note": "B4", "note_name": "B", "octave": 4, "midi": 71, "freq": 493.88, "beat": 10.0, "dur": 0.5, "chord": "Cmaj7", "interval": "7", "interval_kr": "장7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Cmaj7의 7도 가이드톤. 반음 하행.", "finger": 1}, {"index": 22, "string": 2, "fret": 8, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 10.5, "dur": 0.5, "chord": "Cmaj7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Cmaj7의 5.", "finger": 2}, {"index": 23, "string": 1, "fret": 8, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 11.0, "dur": 1.0, "chord": "Cmaj7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Cmaj7의 루트.", "finger": 2}]', 'Dm7 아르페지오로 출발해 G7에서 b9(Ab)으로 감싸고, D#(E의 반음 아래)로 Cmaj7의 3도 E에 착지하는 인클로저 라인.', 'D#은 목표음 E를 아래에서 감싸는 크로매틱 어프로치다. G7의 3도 B를 강박에 두고, Ab→G로 되돌아오는 소리를 살릴 것.', 1),
(20, 'bb-ii-v-i-zone-16ths', 'Bb ii–V–I 조 패스(존) 16분음표 런', 'ii-V-I Zone Run in Bb', 'Cm7 | F7 | Bbmaj7', 'Bb Major', '고급', '10–13프렛', 108, 12.0, 'e|---------------------------------10-10-------------10----10--------------|
B|------10-11-10----------------13----13-11-10----11----------11-----------|
G|------12-------12-10----10-12-------------10----10----10-------10--------|
D|12-13-------------12-10-13-------------------13-------------------12-----|
A|---------------------------------------------------------------------13--|
E|-------------------------------------------------------------------------|', '[{"index": 1, "string": 4, "fret": 10, "note": "C4", "note_name": "C", "octave": 4, "midi": 60, "freq": 261.63, "beat": 0.0, "dur": 0.25, "chord": "Cm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Cm7의 루트.", "finger": 1}, {"index": 2, "string": 4, "fret": 12, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 0.25, "dur": 0.25, "chord": "Cm7", "interval": "9", "interval_kr": "9도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Cm7의 9 텐션.", "finger": 3}, {"index": 3, "string": 4, "fret": 13, "note": "Eb4", "note_name": "Eb", "octave": 4, "midi": 63, "freq": 311.13, "beat": 0.5, "dur": 0.25, "chord": "Cm7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Cm7의 b3. 반음 상행.", "finger": 4}, {"index": 4, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 0.75, "dur": 0.25, "chord": "Cm7", "interval": "11", "interval_kr": "11도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Cm7의 11 텐션.", "finger": 1}, {"index": 5, "string": 3, "fret": 12, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 1.0, "dur": 0.25, "chord": "Cm7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Cm7의 5.", "finger": 3}, {"index": 6, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 1.25, "dur": 0.25, "chord": "Cm7", "interval": "13", "interval_kr": "13도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Cm7의 13 텐션.", "finger": 1}, {"index": 7, "string": 2, "fret": 11, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 1.5, "dur": 0.25, "chord": "Cm7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Cm7의 b7(Bb). 16분음표 런의 꼭대기.", "finger": 2}, {"index": 8, "string": 2, "fret": 13, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 1.75, "dur": 0.25, "chord": "Cm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Cm7의 루트.", "finger": 4}, {"index": 9, "string": 2, "fret": 11, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 2.0, "dur": 0.25, "chord": "Cm7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Cm7의 7도 가이드톤.", "finger": 2}, {"index": 10, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 2.25, "dur": 0.25, "chord": "Cm7", "interval": "13", "interval_kr": "13도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Cm7의 13 텐션. 반음 하행.", "finger": 1}, {"index": 11, "string": 3, "fret": 12, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 2.5, "dur": 0.25, "chord": "Cm7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Cm7의 5.", "finger": 3}, {"index": 12, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 2.75, "dur": 0.25, "chord": "Cm7", "interval": "11", "interval_kr": "11도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Cm7의 11 텐션.", "finger": 1}, {"index": 13, "string": 4, "fret": 13, "note": "Eb4", "note_name": "Eb", "octave": 4, "midi": 63, "freq": 311.13, "beat": 3.0, "dur": 0.25, "chord": "Cm7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Cm7의 b3.", "finger": 4}, {"index": 14, "string": 4, "fret": 12, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 3.25, "dur": 0.25, "chord": "Cm7", "interval": "9", "interval_kr": "9도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Cm7의 9 텐션. 반음 하행.", "finger": 3}, {"index": 15, "string": 4, "fret": 10, "note": "C4", "note_name": "C", "octave": 4, "midi": 60, "freq": 261.63, "beat": 3.5, "dur": 0.25, "chord": "Cm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Cm7의 루트.", "finger": 1}, {"index": 16, "string": 4, "fret": 12, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 3.75, "dur": 0.25, "chord": "Cm7", "interval": "9", "interval_kr": "9도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Cm7의 9 텐션.", "finger": 3}, {"index": 17, "string": 4, "fret": 13, "note": "Eb4", "note_name": "Eb", "octave": 4, "midi": 63, "freq": 311.13, "beat": 4.0, "dur": 0.25, "chord": "F7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "F7의 7도 가이드톤. 반음 상행.", "finger": 4}, {"index": 18, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 4.25, "dur": 0.25, "chord": "F7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "F7의 루트.", "finger": 1}, {"index": 19, "string": 3, "fret": 12, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 4.5, "dur": 0.25, "chord": "F7", "interval": "9", "interval_kr": "9도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "F7의 9 텐션.", "finger": 3}, {"index": 20, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 4.75, "dur": 0.25, "chord": "F7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "F7의 3도 가이드톤.", "finger": 1}, {"index": 21, "string": 2, "fret": 11, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 5.0, "dur": 0.25, "chord": "F7", "interval": "11", "interval_kr": "11도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "F7의 11 텐션. 반음 상행.", "finger": 2}, {"index": 22, "string": 2, "fret": 13, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 5.25, "dur": 0.25, "chord": "F7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "F7의 5.", "finger": 4}, {"index": 23, "string": 1, "fret": 10, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 5.5, "dur": 0.25, "chord": "F7", "interval": "13", "interval_kr": "13도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "F7의 13 텐션.", "finger": 1}, {"index": 24, "string": 1, "fret": 11, "note": "Eb5", "note_name": "Eb", "octave": 5, "midi": 75, "freq": 622.25, "beat": 5.75, "dur": 0.25, "chord": "F7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "F7의 b7(Eb). 여기서부터 하행으로 전환.", "finger": 2}, {"index": 25, "string": 1, "fret": 10, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 6.0, "dur": 0.25, "chord": "F7", "interval": "13", "interval_kr": "13도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "F7의 13 텐션. 반음 하행.", "finger": 1}, {"index": 26, "string": 2, "fret": 13, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 6.25, "dur": 0.25, "chord": "F7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "F7의 5.", "finger": 4}, {"index": 27, "string": 2, "fret": 11, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 6.5, "dur": 0.25, "chord": "F7", "interval": "11", "interval_kr": "11도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "F7의 11 텐션.", "finger": 2}, {"index": 28, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 6.75, "dur": 0.25, "chord": "F7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "F7의 3도 가이드톤. 반음 하행.", "finger": 1}, {"index": 29, "string": 3, "fret": 12, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 7.0, "dur": 0.25, "chord": "F7", "interval": "9", "interval_kr": "9도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "F7의 9 텐션.", "finger": 3}, {"index": 30, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 7.25, "dur": 0.25, "chord": "F7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "F7의 루트.", "finger": 1}, {"index": 31, "string": 4, "fret": 13, "note": "Eb4", "note_name": "Eb", "octave": 4, "midi": 63, "freq": 311.13, "beat": 7.5, "dur": 0.25, "chord": "F7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "F7의 7도 가이드톤.", "finger": 4}, {"index": 32, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 7.75, "dur": 0.25, "chord": "F7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "F7의 루트.", "finger": 1}, {"index": 33, "string": 2, "fret": 11, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 8.0, "dur": 0.5, "chord": "Bbmaj7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Bbmaj7의 루트.", "finger": 2}, {"index": 34, "string": 1, "fret": 10, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 8.5, "dur": 0.5, "chord": "Bbmaj7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Bbmaj7의 3도 D. 토닉 컬러가 확실해지는 지점.", "finger": 1}, {"index": 35, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 9.0, "dur": 0.5, "chord": "Bbmaj7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Bbmaj7의 5.", "finger": 1}, {"index": 36, "string": 1, "fret": 10, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 9.5, "dur": 0.5, "chord": "Bbmaj7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Bbmaj7의 3도 가이드톤.", "finger": 1}, {"index": 37, "string": 2, "fret": 11, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 10.0, "dur": 0.5, "chord": "Bbmaj7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Bbmaj7의 루트.", "finger": 2}, {"index": 38, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 10.5, "dur": 0.5, "chord": "Bbmaj7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Bbmaj7의 5.", "finger": 1}, {"index": 39, "string": 4, "fret": 12, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 11.0, "dur": 0.5, "chord": "Bbmaj7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Bbmaj7의 3도 가이드톤.", "finger": 3}, {"index": 40, "string": 5, "fret": 13, "note": "Bb3", "note_name": "Bb", "octave": 3, "midi": 58, "freq": 233.08, "beat": 11.5, "dur": 0.5, "chord": "Bbmaj7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Bbmaj7의 루트.", "finger": 4}]', '같은 포지션(존) 안에서 코드 스케일을 16분음표로 촘촘히 오르내리는 ''존 패스'' 스타일 런. Cm7 도리안 → F7 믹솔리디안 → Bbmaj7 아이오니안.', '16분음표라 108 BPM에서도 빠르게 들린다. 손목을 고정하고 프렛 위에서만 손가락이 움직이게(포지션 이동 없이) 연습할 것.', 1),
(21, 'f-blues-wes-octaves', '웨스 몽고메리 스타일 옥타브 라인 — F 블루스', 'Octave Line Blues in F', 'F7 | Bb7 | F7', 'F Major', '중급', '0–4프렛', 100, 12.0, 'e|---------------------------------------1---------------------------------|
B|---------------------1-----------3-----------4-----1---------------------|
G|---------1-----3-----------3-----------------------------2-----0---------|
D|---3--------------------------0-----3-----1--------------------------3---|
A|------------1-----3-----1-----------------------3-----0------------------|
E|1-----4-----------------------------------------------------3-----1------|', '[{"index": 1, "string": 6, "fret": 1, "note": "F2", "note_name": "F", "octave": 2, "midi": 41, "freq": 87.31, "beat": 0.0, "dur": 0.5, "chord": "F7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "F7의 루트.", "finger": 2}, {"index": 2, "string": 4, "fret": 3, "note": "F3", "note_name": "F", "octave": 3, "midi": 53, "freq": 174.61, "beat": 0.5, "dur": 0.5, "chord": "F7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "F7의 루트.", "finger": 4}, {"index": 3, "string": 6, "fret": 4, "note": "Ab2", "note_name": "Ab", "octave": 2, "midi": 44, "freq": 103.83, "beat": 1.0, "dur": 0.5, "chord": "F7", "interval": "#9", "interval_kr": "#9 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "블루 노트 Ab. 옥타브로 굵게 울리면 블루스 색이 진해진다.", "finger": 4}, {"index": 4, "string": 3, "fret": 1, "note": "Ab3", "note_name": "Ab", "octave": 3, "midi": 56, "freq": 207.65, "beat": 1.5, "dur": 0.5, "chord": "F7", "interval": "#9", "interval_kr": "#9 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "F7의 #9 얼터드 텐션.", "finger": 2}, {"index": 5, "string": 5, "fret": 1, "note": "Bb2", "note_name": "Bb", "octave": 2, "midi": 46, "freq": 116.54, "beat": 2.0, "dur": 0.5, "chord": "F7", "interval": "11", "interval_kr": "11도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "F7의 11 텐션.", "finger": 2}, {"index": 6, "string": 3, "fret": 3, "note": "Bb3", "note_name": "Bb", "octave": 3, "midi": 58, "freq": 233.08, "beat": 2.5, "dur": 0.5, "chord": "F7", "interval": "11", "interval_kr": "11도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "F7의 11 텐션.", "finger": 4}, {"index": 7, "string": 5, "fret": 3, "note": "C3", "note_name": "C", "octave": 3, "midi": 48, "freq": 130.81, "beat": 3.0, "dur": 0.5, "chord": "F7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "F7의 5.", "finger": 4}, {"index": 8, "string": 2, "fret": 1, "note": "C4", "note_name": "C", "octave": 4, "midi": 60, "freq": 261.63, "beat": 3.5, "dur": 0.5, "chord": "F7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "F7의 5.", "finger": 2}, {"index": 9, "string": 5, "fret": 1, "note": "Bb2", "note_name": "Bb", "octave": 2, "midi": 46, "freq": 116.54, "beat": 4.0, "dur": 0.5, "chord": "Bb7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Bb7의 루트.", "finger": 2}, {"index": 10, "string": 3, "fret": 3, "note": "Bb3", "note_name": "Bb", "octave": 3, "midi": 58, "freq": 233.08, "beat": 4.5, "dur": 0.5, "chord": "Bb7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Bb7의 루트.", "finger": 4}, {"index": 11, "string": 4, "fret": 0, "note": "D3", "note_name": "D", "octave": 3, "midi": 50, "freq": 146.83, "beat": 5.0, "dur": 0.5, "chord": "Bb7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Bb7의 3도 D. 옥타브 라인에서도 3도는 또렷하게.", "finger": 1}, {"index": 12, "string": 2, "fret": 3, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 5.5, "dur": 0.5, "chord": "Bb7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Bb7의 3도 가이드톤.", "finger": 4}, {"index": 13, "string": 4, "fret": 3, "note": "F3", "note_name": "F", "octave": 3, "midi": 53, "freq": 174.61, "beat": 6.0, "dur": 0.5, "chord": "Bb7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Bb7의 5.", "finger": 4}, {"index": 14, "string": 1, "fret": 1, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 6.5, "dur": 0.5, "chord": "Bb7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Bb7의 5.", "finger": 2}, {"index": 15, "string": 4, "fret": 1, "note": "Eb3", "note_name": "Eb", "octave": 3, "midi": 51, "freq": 155.56, "beat": 7.0, "dur": 0.5, "chord": "Bb7", "interval": "11", "interval_kr": "11도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Bb7의 11 텐션.", "finger": 2}, {"index": 16, "string": 2, "fret": 4, "note": "Eb4", "note_name": "Eb", "octave": 4, "midi": 63, "freq": 311.13, "beat": 7.5, "dur": 0.5, "chord": "Bb7", "interval": "11", "interval_kr": "11도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Bb7의 11 텐션.", "finger": 4}, {"index": 17, "string": 5, "fret": 3, "note": "C3", "note_name": "C", "octave": 3, "midi": 48, "freq": 130.81, "beat": 8.0, "dur": 0.5, "chord": "F7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "F7의 5.", "finger": 4}, {"index": 18, "string": 2, "fret": 1, "note": "C4", "note_name": "C", "octave": 4, "midi": 60, "freq": 261.63, "beat": 8.5, "dur": 0.5, "chord": "F7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "F7의 5.", "finger": 2}, {"index": 19, "string": 5, "fret": 0, "note": "A2", "note_name": "A", "octave": 2, "midi": 45, "freq": 110.0, "beat": 9.0, "dur": 0.5, "chord": "F7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "F7의 3도 가이드톤.", "finger": 1}, {"index": 20, "string": 3, "fret": 2, "note": "A3", "note_name": "A", "octave": 3, "midi": 57, "freq": 220.0, "beat": 9.5, "dur": 0.5, "chord": "F7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "F7의 3도 가이드톤.", "finger": 3}, {"index": 21, "string": 6, "fret": 3, "note": "G2", "note_name": "G", "octave": 2, "midi": 43, "freq": 98.0, "beat": 10.0, "dur": 0.5, "chord": "F7", "interval": "9", "interval_kr": "9도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "F7의 9 텐션.", "finger": 4}, {"index": 22, "string": 3, "fret": 0, "note": "G3", "note_name": "G", "octave": 3, "midi": 55, "freq": 196.0, "beat": 10.5, "dur": 0.5, "chord": "F7", "interval": "9", "interval_kr": "9도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "F7의 9 텐션.", "finger": 1}, {"index": 23, "string": 6, "fret": 1, "note": "F2", "note_name": "F", "octave": 2, "midi": 41, "freq": 87.31, "beat": 11.0, "dur": 0.5, "chord": "F7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "F7의 루트로 돌아와 마무리. 다음 코러스를 준비.", "finger": 2}, {"index": 24, "string": 4, "fret": 3, "note": "F3", "note_name": "F", "octave": 3, "midi": 53, "freq": 174.61, "beat": 11.5, "dur": 0.5, "chord": "F7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "F7의 루트.", "finger": 4}]', '웨스 몽고메리가 즐겨 쓰던 옥타브(1·6번줄, 2·4번줄) 라인. 낮은 음과 옥타브 위 음을 번갈아 적었으니, 실제로는 두 음을 동시에(엄지+검지) 잡고 리듬만 굴리면 된다.', '엄지로 6·5번줄을, 검지로 4·3번줄을 잡는 옥타브 운지. 두 음이 동시에 울리도록 오른손을 넓게 훑고, 왼손은 옥타브 모양을 유지한 채 이동한다.', 1),
(22, 'f-guide-tone-arpeggio', '3도→7도 가이드톤 아르페지오 (Gm7–C7–Fmaj7)', 'ii-V-I Guide Tone Arpeggio in F', 'Gm7 | C7 | Fmaj7', 'F Major', '초중급', '12–15프렛', 108, 12.0, 'e|-------------------------------------------------------------------------|
B|---------------------------------15-------------------------------13-----|
G|---------14----------------12-15----15-12-------14-12----------14--------|
D|---12-15----15-12-------14----------------14-12-------15-14-15-----------|
A|13----------------13-12--------------------------------------------------|
E|-------------------------------------------------------------------------|', '[{"index": 1, "string": 5, "fret": 13, "note": "Bb3", "note_name": "Bb", "octave": 3, "midi": 58, "freq": 233.08, "beat": 0.0, "dur": 0.5, "chord": "Gm7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Gm7의 3도 Bb. ii-V-I 가이드톤 라인의 출발점.", "finger": 2}, {"index": 2, "string": 4, "fret": 12, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 0.5, "dur": 0.5, "chord": "Gm7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Gm7의 5.", "finger": 1}, {"index": 3, "string": 4, "fret": 15, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 1.0, "dur": 0.5, "chord": "Gm7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Gm7의 7도 가이드톤.", "finger": 4}, {"index": 4, "string": 3, "fret": 14, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 1.5, "dur": 0.5, "chord": "Gm7", "interval": "9", "interval_kr": "9도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Gm7의 9 텐션.", "finger": 3}, {"index": 5, "string": 4, "fret": 15, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 2.0, "dur": 0.5, "chord": "Gm7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Gm7의 7도 가이드톤.", "finger": 4}, {"index": 6, "string": 4, "fret": 12, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 2.5, "dur": 0.5, "chord": "Gm7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Gm7의 5.", "finger": 1}, {"index": 7, "string": 5, "fret": 13, "note": "Bb3", "note_name": "Bb", "octave": 3, "midi": 58, "freq": 233.08, "beat": 3.0, "dur": 0.5, "chord": "Gm7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Gm7의 b3.", "finger": 2}, {"index": 8, "string": 5, "fret": 12, "note": "A3", "note_name": "A", "octave": 3, "midi": 57, "freq": 220.0, "beat": 3.5, "dur": 0.5, "chord": "Gm7", "interval": "9", "interval_kr": "9도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Gm7의 9 텐션. 반음 하행.", "finger": 1}, {"index": 9, "string": 4, "fret": 14, "note": "E4", "note_name": "E", "octave": 4, "midi": 64, "freq": 329.63, "beat": 4.0, "dur": 0.5, "chord": "C7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "C7의 3도 E. V7의 성질을 결정하는 음.", "finger": 3}, {"index": 10, "string": 3, "fret": 12, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 4.5, "dur": 0.5, "chord": "C7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "C7의 5.", "finger": 1}, {"index": 11, "string": 3, "fret": 15, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 5.0, "dur": 0.5, "chord": "C7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "C7의 7도 가이드톤.", "finger": 4}, {"index": 12, "string": 2, "fret": 15, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 5.5, "dur": 0.5, "chord": "C7", "interval": "9", "interval_kr": "9도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "C7의 9 텐션.", "finger": 4}, {"index": 13, "string": 3, "fret": 15, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 6.0, "dur": 0.5, "chord": "C7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "C7의 7도 가이드톤.", "finger": 4}, {"index": 14, "string": 3, "fret": 12, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 6.5, "dur": 0.5, "chord": "C7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "C7의 5.", "finger": 1}, {"index": 15, "string": 4, "fret": 14, "note": "E4", "note_name": "E", "octave": 4, "midi": 64, "freq": 329.63, "beat": 7.0, "dur": 0.5, "chord": "C7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "C7의 3도 가이드톤.", "finger": 3}, {"index": 16, "string": 4, "fret": 12, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 7.5, "dur": 0.5, "chord": "C7", "interval": "9", "interval_kr": "9도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "C7의 9 텐션.", "finger": 1}, {"index": 17, "string": 3, "fret": 14, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 8.0, "dur": 0.5, "chord": "Fmaj7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Fmaj7의 3도 A. 토닉에 착지.", "finger": 3}, {"index": 18, "string": 3, "fret": 12, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 8.5, "dur": 0.5, "chord": "Fmaj7", "interval": "9", "interval_kr": "9도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Fmaj7의 9 텐션.", "finger": 1}, {"index": 19, "string": 4, "fret": 15, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 9.0, "dur": 0.5, "chord": "Fmaj7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Fmaj7의 루트.", "finger": 4}, {"index": 20, "string": 4, "fret": 14, "note": "E4", "note_name": "E", "octave": 4, "midi": 64, "freq": 329.63, "beat": 9.5, "dur": 0.5, "chord": "Fmaj7", "interval": "7", "interval_kr": "장7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Fmaj7의 7도 가이드톤. 반음 하행.", "finger": 3}, {"index": 21, "string": 4, "fret": 15, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 10.0, "dur": 0.5, "chord": "Fmaj7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Fmaj7의 루트. 반음 상행.", "finger": 4}, {"index": 22, "string": 3, "fret": 14, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 10.5, "dur": 0.5, "chord": "Fmaj7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Fmaj7의 3도 가이드톤.", "finger": 3}, {"index": 23, "string": 2, "fret": 13, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 11.0, "dur": 1.0, "chord": "Fmaj7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Fmaj7의 5.", "finger": 2}]', '각 코드의 3도에서 시작해 5도·7도·9도로 쌓는 아르페지오. Gm7의 3도 Bb → C7의 3도 E → Fmaj7의 3도 A로 3도만 따라가도 진행이 들린다.', '3도(Bb-E-A)만 이어 들어도 ii-V-I이 완성된다. 7도(7음)를 강박에 두면 코드 체인지가 더 선명해진다.', 1),
(23, 'eb-ii-v-i-chromatic-approach', 'Eb ii–V–I 크로매틱 어프로치', 'ii-V-I Chromatic Approach in Eb', 'Fm7 | Bb7 | Ebmaj7', 'Eb Major', '중급', '7–11프렛', 120, 12.0, 'e|8--7--8-----------8--11-10-9--10-------------10-11-10-8-----------11-----|
B|---------9-----9-----------------9-----9--11-------------11-8--11--------|
G|------------10----------------------10-----------------------------------|
D|-------------------------------------------------------------------------|
A|-------------------------------------------------------------------------|
E|-------------------------------------------------------------------------|', '[{"index": 1, "string": 1, "fret": 8, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 0.0, "dur": 0.5, "chord": "Fm7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Fm7의 5.", "finger": 2}, {"index": 2, "string": 1, "fret": 7, "note": "B4", "note_name": "B", "octave": 4, "midi": 71, "freq": 493.88, "beat": 0.5, "dur": 0.5, "chord": "Fm7", "interval": "chromatic", "interval_kr": "크로매틱 어프로치", "role": "chromatic", "intentional_chromatic": true, "comment": "Fm7의 3도 Ab로 가는 반음 아래 B. 크로매틱 어프로치.", "finger": 1}, {"index": 3, "string": 1, "fret": 8, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 1.0, "dur": 0.5, "chord": "Fm7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Fm7의 5. 반음 상행.", "finger": 2}, {"index": 4, "string": 2, "fret": 9, "note": "Ab4", "note_name": "Ab", "octave": 4, "midi": 68, "freq": 415.3, "beat": 1.5, "dur": 0.5, "chord": "Fm7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Fm7의 b3.", "finger": 3}, {"index": 5, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 2.0, "dur": 0.5, "chord": "Fm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Fm7의 루트.", "finger": 4}, {"index": 6, "string": 2, "fret": 9, "note": "Ab4", "note_name": "Ab", "octave": 4, "midi": 68, "freq": 415.3, "beat": 2.5, "dur": 0.5, "chord": "Fm7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Fm7의 b3.", "finger": 3}, {"index": 7, "string": 1, "fret": 8, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 3.0, "dur": 0.5, "chord": "Fm7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Fm7의 5.", "finger": 2}, {"index": 8, "string": 1, "fret": 11, "note": "Eb5", "note_name": "Eb", "octave": 5, "midi": 75, "freq": 622.25, "beat": 3.5, "dur": 0.5, "chord": "Fm7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Fm7의 7도 가이드톤.", "finger": 4}, {"index": 9, "string": 1, "fret": 10, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 4.0, "dur": 0.5, "chord": "Bb7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Bb7의 3도 가이드톤. 반음 하행.", "finger": 4}, {"index": 10, "string": 1, "fret": 9, "note": "Db5", "note_name": "Db", "octave": 5, "midi": 73, "freq": 554.37, "beat": 4.5, "dur": 0.5, "chord": "Bb7", "interval": "#9", "interval_kr": "#9 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "Bb7의 3도 D를 아래에서 감싸는 Db.", "finger": 3}, {"index": 11, "string": 1, "fret": 10, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 5.0, "dur": 0.5, "chord": "Bb7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Bb7의 3도 가이드톤. 반음 상행.", "finger": 4}, {"index": 12, "string": 2, "fret": 9, "note": "Ab4", "note_name": "Ab", "octave": 4, "midi": 68, "freq": 415.3, "beat": 5.5, "dur": 0.5, "chord": "Bb7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Bb7의 7도 가이드톤.", "finger": 3}, {"index": 13, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 6.0, "dur": 0.5, "chord": "Bb7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Bb7의 5.", "finger": 4}, {"index": 14, "string": 2, "fret": 9, "note": "Ab4", "note_name": "Ab", "octave": 4, "midi": 68, "freq": 415.3, "beat": 6.5, "dur": 0.5, "chord": "Bb7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Bb7의 7도 가이드톤.", "finger": 3}, {"index": 15, "string": 2, "fret": 11, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 7.0, "dur": 0.5, "chord": "Bb7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Bb7의 루트.", "finger": 4}, {"index": 16, "string": 1, "fret": 10, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 7.5, "dur": 0.5, "chord": "Bb7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Bb7의 3도 가이드톤.", "finger": 4}, {"index": 17, "string": 1, "fret": 11, "note": "Eb5", "note_name": "Eb", "octave": 5, "midi": 75, "freq": 622.25, "beat": 8.0, "dur": 0.5, "chord": "Ebmaj7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Ebmaj7의 루트 Eb. ii-V-I 해결.", "finger": 4}, {"index": 18, "string": 1, "fret": 10, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 8.5, "dur": 0.5, "chord": "Ebmaj7", "interval": "7", "interval_kr": "장7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Ebmaj7의 7도 가이드톤. 반음 하행.", "finger": 4}, {"index": 19, "string": 1, "fret": 8, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 9.0, "dur": 0.5, "chord": "Ebmaj7", "interval": "13", "interval_kr": "13도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Ebmaj7의 13 텐션.", "finger": 2}, {"index": 20, "string": 2, "fret": 11, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 9.5, "dur": 0.5, "chord": "Ebmaj7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Ebmaj7의 5.", "finger": 4}, {"index": 21, "string": 2, "fret": 8, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 10.0, "dur": 0.5, "chord": "Ebmaj7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Ebmaj7의 3도 가이드톤.", "finger": 2}, {"index": 22, "string": 2, "fret": 11, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 10.5, "dur": 0.5, "chord": "Ebmaj7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Ebmaj7의 5.", "finger": 4}, {"index": 23, "string": 1, "fret": 11, "note": "Eb5", "note_name": "Eb", "octave": 5, "midi": 75, "freq": 622.25, "beat": 11.0, "dur": 1.0, "chord": "Ebmaj7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Ebmaj7의 루트.", "finger": 4}]', 'Bb7의 3도 D를 위(Db)·아래에서 반음으로 감싸고, Ebmaj7의 3도 G로 해결하는 크로매틱 어프로치 라인.', '크로매틱 음은 반드시 다음 코드톤으로 반음 진행한다. B→C, Db→D처럼 ''어디로 가는지''를 먼저 귀로 익힐 것.', 1),
(24, 'gm-minor-ii-v-i-harmonic-minor', 'G단조 ii–V–i 하모닉 마이너 라인', 'Minor ii-V-i Harmonic Minor', 'Am7b5 | D7 | Gm7', 'G Minor', '고급', '10–13프렛', 108, 12.0, 'e|---------------------------------11-10----------------10-----------------|
B|---------------------------10-13-------13-10-------11----11--------------|
G|---------12-------------11-------------------11-12----------12-10--------|
D|---10-13----13-10-------------------------------------------------12-----|
A|12----------------12-10----------------------------------------------13--|
E|-------------------------------------------------------------------------|', '[{"index": 1, "string": 5, "fret": 12, "note": "A3", "note_name": "A", "octave": 3, "midi": 57, "freq": 220.0, "beat": 0.0, "dur": 0.5, "chord": "Am7b5", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Am7b5의 루트.", "finger": 3}, {"index": 2, "string": 4, "fret": 10, "note": "C4", "note_name": "C", "octave": 4, "midi": 60, "freq": 261.63, "beat": 0.5, "dur": 0.5, "chord": "Am7b5", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Am7b5의 b3.", "finger": 1}, {"index": 3, "string": 4, "fret": 13, "note": "Eb4", "note_name": "Eb", "octave": 4, "midi": 63, "freq": 311.13, "beat": 1.0, "dur": 0.5, "chord": "Am7b5", "interval": "b5", "interval_kr": "b5 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "Am7b5의 b5(Eb). D7에서는 b9으로 그대로 이어진다.", "finger": 4}, {"index": 4, "string": 3, "fret": 12, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 1.5, "dur": 0.5, "chord": "Am7b5", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Am7b5의 7도 가이드톤.", "finger": 3}, {"index": 5, "string": 4, "fret": 13, "note": "Eb4", "note_name": "Eb", "octave": 4, "midi": 63, "freq": 311.13, "beat": 2.0, "dur": 0.5, "chord": "Am7b5", "interval": "b5", "interval_kr": "b5 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "Am7b5의 b5 얼터드 텐션.", "finger": 4}, {"index": 6, "string": 4, "fret": 10, "note": "C4", "note_name": "C", "octave": 4, "midi": 60, "freq": 261.63, "beat": 2.5, "dur": 0.5, "chord": "Am7b5", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Am7b5의 b3.", "finger": 1}, {"index": 7, "string": 5, "fret": 12, "note": "A3", "note_name": "A", "octave": 3, "midi": 57, "freq": 220.0, "beat": 3.0, "dur": 0.5, "chord": "Am7b5", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Am7b5의 루트.", "finger": 3}, {"index": 8, "string": 5, "fret": 10, "note": "G3", "note_name": "G", "octave": 3, "midi": 55, "freq": 196.0, "beat": 3.5, "dur": 0.5, "chord": "Am7b5", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Am7b5의 7도 가이드톤.", "finger": 1}, {"index": 9, "string": 3, "fret": 11, "note": "F#4", "note_name": "F#", "octave": 4, "midi": 66, "freq": 369.99, "beat": 4.0, "dur": 0.5, "chord": "D7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "D7의 3도 F#. Gm7의 루트 G로 반음 상행 해결.", "finger": 2}, {"index": 10, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 4.5, "dur": 0.5, "chord": "D7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "D7의 5.", "finger": 1}, {"index": 11, "string": 2, "fret": 13, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 5.0, "dur": 0.5, "chord": "D7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "D7의 7도 가이드톤.", "finger": 4}, {"index": 12, "string": 1, "fret": 11, "note": "Eb5", "note_name": "Eb", "octave": 5, "midi": 75, "freq": 622.25, "beat": 5.5, "dur": 0.5, "chord": "D7", "interval": "b9", "interval_kr": "b9 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "D7의 b9(Eb). 단조 ii-V의 핵심 텐션.", "finger": 2}, {"index": 13, "string": 1, "fret": 10, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 6.0, "dur": 0.5, "chord": "D7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "D7의 루트. 반음 하행.", "finger": 1}, {"index": 14, "string": 2, "fret": 13, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 6.5, "dur": 0.5, "chord": "D7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "D7의 7도 가이드톤.", "finger": 4}, {"index": 15, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 7.0, "dur": 0.5, "chord": "D7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "D7의 5.", "finger": 1}, {"index": 16, "string": 3, "fret": 11, "note": "F#4", "note_name": "F#", "octave": 4, "midi": 66, "freq": 369.99, "beat": 7.5, "dur": 0.5, "chord": "D7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "D7의 3도 가이드톤.", "finger": 2}, {"index": 17, "string": 3, "fret": 12, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 8.0, "dur": 0.5, "chord": "Gm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Gm7의 루트로 해결.", "finger": 3}, {"index": 18, "string": 2, "fret": 11, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 8.5, "dur": 0.5, "chord": "Gm7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Gm7의 b3.", "finger": 2}, {"index": 19, "string": 1, "fret": 10, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 9.0, "dur": 0.5, "chord": "Gm7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Gm7의 5.", "finger": 1}, {"index": 20, "string": 2, "fret": 11, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 9.5, "dur": 0.5, "chord": "Gm7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Gm7의 b3.", "finger": 2}, {"index": 21, "string": 3, "fret": 12, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 10.0, "dur": 0.5, "chord": "Gm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Gm7의 루트.", "finger": 3}, {"index": 22, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 10.5, "dur": 0.5, "chord": "Gm7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Gm7의 7도 가이드톤.", "finger": 1}, {"index": 23, "string": 4, "fret": 12, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 11.0, "dur": 0.5, "chord": "Gm7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Gm7의 5.", "finger": 3}, {"index": 24, "string": 5, "fret": 13, "note": "Bb3", "note_name": "Bb", "octave": 3, "midi": 58, "freq": 233.08, "beat": 11.5, "dur": 0.5, "chord": "Gm7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Gm7의 b3.", "finger": 4}]', 'G 하모닉 마이너(G A Bb C D Eb F#)를 D7 위에 그대로 쓰는 단조 ii-V-i. b9(Eb)과 b13(Bb)이 D7의 얼터드 사운드를 만들고, F#→G로 반음 해결한다.', 'D7에서 Bb(단6도)를 길게 잡으면 ''하모닉 마이너 도미넌트'' 특유의 동양적 색이 난다. F#→G 반음 해결을 놓치지 말 것.', 1),
(25, 'cm-minor-ii-v-i-melodic-minor', 'C단조 ii–V–i 멜로딕 마이너(얼터드) 라인', 'Minor ii-V-i Melodic Minor', 'Dm7b5 | G7alt | Cm7', 'C Minor', '고급', '7–11프렛', 112, 12.0, 'e|---------8--------------11-9--7-----------------------------10-8---------|
B|------9-----11-9-----------------11-9--8--------------8--11--------------|
G|7--10-------------10-7--------------------10-8-----8---------------------|
D|------------------------------------------------10-----------------------|
A|-------------------------------------------------------------------------|
E|-------------------------------------------------------------------------|', '[{"index": 1, "string": 3, "fret": 7, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 0.0, "dur": 0.5, "chord": "Dm7b5", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Dm7b5의 루트.", "finger": 1}, {"index": 2, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 0.5, "dur": 0.5, "chord": "Dm7b5", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Dm7b5의 b3.", "finger": 4}, {"index": 3, "string": 2, "fret": 9, "note": "Ab4", "note_name": "Ab", "octave": 4, "midi": 68, "freq": 415.3, "beat": 1.0, "dur": 0.5, "chord": "Dm7b5", "interval": "b5", "interval_kr": "b5 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "Dm7b5의 b5(Ab). G7alt의 b9과 같은 음이라 자연스럽게 넘어간다.", "finger": 3}, {"index": 4, "string": 1, "fret": 8, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 1.5, "dur": 0.5, "chord": "Dm7b5", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Dm7b5의 7도 가이드톤.", "finger": 2}, {"index": 5, "string": 2, "fret": 11, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 2.0, "dur": 0.5, "chord": "Dm7b5", "interval": "b13", "interval_kr": "b13 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "Dm7b5의 b13 얼터드 텐션.", "finger": 4}, {"index": 6, "string": 2, "fret": 9, "note": "Ab4", "note_name": "Ab", "octave": 4, "midi": 68, "freq": 415.3, "beat": 2.5, "dur": 0.5, "chord": "Dm7b5", "interval": "b5", "interval_kr": "b5 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "Dm7b5의 b5 얼터드 텐션.", "finger": 3}, {"index": 7, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 3.0, "dur": 0.5, "chord": "Dm7b5", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Dm7b5의 b3.", "finger": 4}, {"index": 8, "string": 3, "fret": 7, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 3.5, "dur": 0.5, "chord": "Dm7b5", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Dm7b5의 루트.", "finger": 1}, {"index": 9, "string": 1, "fret": 11, "note": "Eb5", "note_name": "Eb", "octave": 5, "midi": 75, "freq": 622.25, "beat": 4.0, "dur": 0.5, "chord": "G7alt", "interval": "b13", "interval_kr": "b13 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "G7alt의 b13(Eb). 얼터드 사운드의 정점.", "finger": 4}, {"index": 10, "string": 1, "fret": 9, "note": "Db5", "note_name": "Db", "octave": 5, "midi": 73, "freq": 554.37, "beat": 4.5, "dur": 0.5, "chord": "G7alt", "interval": "#11", "interval_kr": "#11 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "G7alt의 #11 텐션.", "finger": 3}, {"index": 11, "string": 1, "fret": 7, "note": "B4", "note_name": "B", "octave": 4, "midi": 71, "freq": 493.88, "beat": 5.0, "dur": 0.5, "chord": "G7alt", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "G7alt의 3도 B. Cm7의 루트로 반음 상행하는 축.", "finger": 1}, {"index": 12, "string": 2, "fret": 11, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 5.5, "dur": 0.5, "chord": "G7alt", "interval": "#9", "interval_kr": "#9 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "G7alt의 #9 얼터드 텐션. 반음 하행.", "finger": 4}, {"index": 13, "string": 2, "fret": 9, "note": "Ab4", "note_name": "Ab", "octave": 4, "midi": 68, "freq": 415.3, "beat": 6.0, "dur": 0.5, "chord": "G7alt", "interval": "b9", "interval_kr": "b9 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "G7alt의 b9 얼터드 텐션.", "finger": 3}, {"index": 14, "string": 2, "fret": 8, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 6.5, "dur": 0.5, "chord": "G7alt", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "G7alt의 루트. 반음 하행.", "finger": 2}, {"index": 15, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 7.0, "dur": 0.5, "chord": "G7alt", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "G7alt의 7도 가이드톤.", "finger": 4}, {"index": 16, "string": 3, "fret": 8, "note": "Eb4", "note_name": "Eb", "octave": 4, "midi": 63, "freq": 311.13, "beat": 7.5, "dur": 0.5, "chord": "G7alt", "interval": "b13", "interval_kr": "b13 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "G7alt의 b13 얼터드 텐션.", "finger": 2}, {"index": 17, "string": 4, "fret": 10, "note": "C4", "note_name": "C", "octave": 4, "midi": 60, "freq": 261.63, "beat": 8.0, "dur": 0.5, "chord": "Cm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Cm7의 루트.", "finger": 4}, {"index": 18, "string": 3, "fret": 8, "note": "Eb4", "note_name": "Eb", "octave": 4, "midi": 63, "freq": 311.13, "beat": 8.5, "dur": 0.5, "chord": "Cm7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Cm7의 b3.", "finger": 2}, {"index": 19, "string": 2, "fret": 8, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 9.0, "dur": 0.5, "chord": "Cm7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Cm7의 5.", "finger": 2}, {"index": 20, "string": 2, "fret": 11, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 9.5, "dur": 0.5, "chord": "Cm7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Cm7의 7도 가이드톤.", "finger": 4}, {"index": 21, "string": 1, "fret": 10, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 10.0, "dur": 0.5, "chord": "Cm7", "interval": "9", "interval_kr": "9도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Cm7의 9 텐션.", "finger": 4}, {"index": 22, "string": 1, "fret": 8, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 10.5, "dur": 1.0, "chord": "Cm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Cm7의 루트.", "finger": 2}]', 'G7alt 위에 Ab 멜로딕 마이너(= G 얼터드)를 그대로 흘려보내는 라인. b9(Ab) · #9(Bb) · b5(Db) · b13(Eb)이 모두 들어 있어 현대 재즈의 ''긴장 → 해결''이 압축되어 있다.', '얼터드 스케일은 8음이 아니라 7음(Ab Bb B Db Eb F G)이다. 3도 B를 중심에 두고 나머지가 반음으로 감싸는 구조를 느낄 것.', 1),
(26, 'cm-minor-ii-v-i-diminished', 'C단조 ii–V–i 디미니시드 상·하행', 'Minor ii-V-i Diminished', 'Dm7b5 | G7b9 | Cm7', 'C Minor', '고급', '12–15프렛', 116, 12.0, 'e|-------------------------------------------------------------------------|
B|---------13-------------------------------------------------13----13-----|
G|------13----15-13----------------13-12----------------12-15----15--------|
D|12-15-------------15-12----12-15-------15-12-------13--------------------|
A|------------------------14-------------------14-15-----------------------|
E|-------------------------------------------------------------------------|', '[{"index": 1, "string": 4, "fret": 12, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 0.0, "dur": 0.5, "chord": "Dm7b5", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Dm7b5의 루트.", "finger": 1}, {"index": 2, "string": 4, "fret": 15, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 0.5, "dur": 0.5, "chord": "Dm7b5", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Dm7b5의 b3.", "finger": 4}, {"index": 3, "string": 3, "fret": 13, "note": "Ab4", "note_name": "Ab", "octave": 4, "midi": 68, "freq": 415.3, "beat": 1.0, "dur": 0.5, "chord": "Dm7b5", "interval": "b5", "interval_kr": "b5 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "Dm7b5의 b5 얼터드 텐션.", "finger": 2}, {"index": 4, "string": 2, "fret": 13, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 1.5, "dur": 0.5, "chord": "Dm7b5", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Dm7b5의 7도 가이드톤.", "finger": 2}, {"index": 5, "string": 3, "fret": 15, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 2.0, "dur": 0.5, "chord": "Dm7b5", "interval": "b13", "interval_kr": "b13 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "Dm7b5의 b13 얼터드 텐션.", "finger": 4}, {"index": 6, "string": 3, "fret": 13, "note": "Ab4", "note_name": "Ab", "octave": 4, "midi": 68, "freq": 415.3, "beat": 2.5, "dur": 0.5, "chord": "Dm7b5", "interval": "b5", "interval_kr": "b5 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "Dm7b5의 b5 얼터드 텐션.", "finger": 2}, {"index": 7, "string": 4, "fret": 15, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 3.0, "dur": 0.5, "chord": "Dm7b5", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Dm7b5의 b3.", "finger": 4}, {"index": 8, "string": 4, "fret": 12, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 3.5, "dur": 0.5, "chord": "Dm7b5", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Dm7b5의 루트.", "finger": 1}, {"index": 9, "string": 5, "fret": 14, "note": "B3", "note_name": "B", "octave": 3, "midi": 59, "freq": 246.94, "beat": 4.0, "dur": 0.5, "chord": "G7b9", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "G7b9의 3도 B. 디미니시드 상행의 시작.", "finger": 3}, {"index": 10, "string": 4, "fret": 12, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 4.5, "dur": 0.5, "chord": "G7b9", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "G7b9의 5.", "finger": 1}, {"index": 11, "string": 4, "fret": 15, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 5.0, "dur": 0.5, "chord": "G7b9", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "G7b9의 7도 가이드톤.", "finger": 4}, {"index": 12, "string": 3, "fret": 13, "note": "Ab4", "note_name": "Ab", "octave": 4, "midi": 68, "freq": 415.3, "beat": 5.5, "dur": 0.5, "chord": "G7b9", "interval": "b9", "interval_kr": "b9 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "G7b9의 b9 얼터드 텐션.", "finger": 2}, {"index": 13, "string": 3, "fret": 12, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 6.0, "dur": 0.5, "chord": "G7b9", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "G7b9의 b9(Ab). 디미니시드의 대표 텐션.", "finger": 1}, {"index": 14, "string": 4, "fret": 15, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 6.5, "dur": 0.5, "chord": "G7b9", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "G7b9의 7도 가이드톤.", "finger": 4}, {"index": 15, "string": 4, "fret": 12, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 7.0, "dur": 0.5, "chord": "G7b9", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "G7b9의 5.", "finger": 1}, {"index": 16, "string": 5, "fret": 14, "note": "B3", "note_name": "B", "octave": 3, "midi": 59, "freq": 246.94, "beat": 7.5, "dur": 0.5, "chord": "G7b9", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "G7b9의 3도 가이드톤.", "finger": 3}, {"index": 17, "string": 5, "fret": 15, "note": "C4", "note_name": "C", "octave": 4, "midi": 60, "freq": 261.63, "beat": 8.0, "dur": 0.5, "chord": "Cm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Cm7의 루트 C. 단조 해결.", "finger": 4}, {"index": 18, "string": 4, "fret": 13, "note": "Eb4", "note_name": "Eb", "octave": 4, "midi": 63, "freq": 311.13, "beat": 8.5, "dur": 0.5, "chord": "Cm7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Cm7의 b3.", "finger": 2}, {"index": 19, "string": 3, "fret": 12, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 9.0, "dur": 0.5, "chord": "Cm7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Cm7의 5.", "finger": 1}, {"index": 20, "string": 3, "fret": 15, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 9.5, "dur": 0.5, "chord": "Cm7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Cm7의 7도 가이드톤.", "finger": 4}, {"index": 21, "string": 2, "fret": 13, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 10.0, "dur": 0.5, "chord": "Cm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Cm7의 루트.", "finger": 2}, {"index": 22, "string": 3, "fret": 15, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 10.5, "dur": 0.5, "chord": "Cm7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Cm7의 7도 가이드톤.", "finger": 4}, {"index": 23, "string": 2, "fret": 13, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 11.0, "dur": 1.0, "chord": "Cm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Cm7의 루트.", "finger": 2}]', 'G7b9 위에 하프-홀 디미니시드(G Ab Bb B Db D E F)를 상행·하행하는 라인. 4개 음 간격이 같은 대칭 구조라 손 모양만 바꿔 어디로든 이동할 수 있다.', '디미니시드 스케일은 8음이 4개씩 두 그룹(3프렛 간격)이다. 같은 운지를 3프렛 위/아래로 옮기면 같은 소리가 나는 것을 확인할 것.', 1),
(27, 'g7alt-b9-sharp9-b5-line', 'G7alt b9·#9·b5 확장 라인', 'Dominant 7th Altered', 'G7alt | Cm7', 'C Minor', '고급', '8–11프렛', 120, 8.0, 'e|------------------------------------8--------8------|
B|9--8--------------------------8--11----11-8---------|
G|------10-8-----------------8------------------------|
D|------------11-9--8-----10--------------------------|
A|---------------------11-----------------------------|
E|----------------------------------------------------|', '[{"index": 1, "string": 2, "fret": 9, "note": "Ab4", "note_name": "Ab", "octave": 4, "midi": 68, "freq": 415.3, "beat": 0.0, "dur": 0.5, "chord": "G7alt", "interval": "b9", "interval_kr": "b9 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "G7alt의 b9(Ab). 얼터드 라인의 입구.", "finger": 2}, {"index": 2, "string": 2, "fret": 8, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 0.5, "dur": 0.5, "chord": "G7alt", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "G7alt의 루트. 반음 하행.", "finger": 1}, {"index": 3, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 1.0, "dur": 0.5, "chord": "G7alt", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "G7alt의 7도 가이드톤.", "finger": 3}, {"index": 4, "string": 3, "fret": 8, "note": "Eb4", "note_name": "Eb", "octave": 4, "midi": 63, "freq": 311.13, "beat": 1.5, "dur": 0.5, "chord": "G7alt", "interval": "b13", "interval_kr": "b13 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "G7alt의 b13(Eb). #9와 함께 긴장을 최대로.", "finger": 1}, {"index": 5, "string": 4, "fret": 11, "note": "Db4", "note_name": "Db", "octave": 4, "midi": 61, "freq": 277.18, "beat": 2.0, "dur": 0.5, "chord": "G7alt", "interval": "#11", "interval_kr": "#11 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "G7alt의 #11 텐션.", "finger": 4}, {"index": 6, "string": 4, "fret": 9, "note": "B3", "note_name": "B", "octave": 3, "midi": 59, "freq": 246.94, "beat": 2.5, "dur": 0.5, "chord": "G7alt", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "G7alt의 3도 가이드톤.", "finger": 2}, {"index": 7, "string": 4, "fret": 8, "note": "Bb3", "note_name": "Bb", "octave": 3, "midi": 58, "freq": 233.08, "beat": 3.0, "dur": 0.5, "chord": "G7alt", "interval": "#9", "interval_kr": "#9 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "G7alt의 #9 얼터드 텐션. 반음 하행.", "finger": 1}, {"index": 8, "string": 5, "fret": 11, "note": "Ab3", "note_name": "Ab", "octave": 3, "midi": 56, "freq": 207.65, "beat": 3.5, "dur": 0.5, "chord": "G7alt", "interval": "b9", "interval_kr": "b9 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "G7alt의 #9(Bb). Cm7에서는 b7으로 남는다.", "finger": 4}, {"index": 9, "string": 4, "fret": 10, "note": "C4", "note_name": "C", "octave": 4, "midi": 60, "freq": 261.63, "beat": 4.0, "dur": 0.5, "chord": "Cm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Cm7의 루트.", "finger": 3}, {"index": 10, "string": 3, "fret": 8, "note": "Eb4", "note_name": "Eb", "octave": 4, "midi": 63, "freq": 311.13, "beat": 4.5, "dur": 0.5, "chord": "Cm7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Cm7의 b3.", "finger": 1}, {"index": 11, "string": 2, "fret": 8, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 5.0, "dur": 0.5, "chord": "Cm7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Cm7의 5.", "finger": 1}, {"index": 12, "string": 2, "fret": 11, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 5.5, "dur": 0.5, "chord": "Cm7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Cm7의 7도 가이드톤.", "finger": 4}, {"index": 13, "string": 1, "fret": 8, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 6.0, "dur": 0.5, "chord": "Cm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Cm7의 루트.", "finger": 1}, {"index": 14, "string": 2, "fret": 11, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 6.5, "dur": 0.5, "chord": "Cm7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Cm7의 7도 가이드톤.", "finger": 4}, {"index": 15, "string": 2, "fret": 8, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 7.0, "dur": 0.5, "chord": "Cm7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Cm7의 5.", "finger": 1}, {"index": 16, "string": 1, "fret": 8, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 7.5, "dur": 1.0, "chord": "Cm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Cm7의 루트.", "finger": 1}]', 'G 얼터드 스케일을 위에서 아래로 쓸어내리며 b9(Ab)·#9(Bb)·b5(Db)·b13(Eb)을 차례로 통과하는 라인. 마지막 Ab가 Cm7의 13도로 남아 부드럽게 해결된다.', 'b9→루트, b5→5도처럼 반음/온음 해결 방향을 정해두면 얼터드가 지저분해지지 않는다.', 1),
(28, 'bb7-lydian-dominant-sharp11', 'Bb7#11 리디안 도미넌트 라인', 'Lydian Dominant 7#11', 'Bb7#11 | Ebmaj7', 'Eb Major', '고급', '10–13프렛', 116, 8.0, 'e|12-10----------------------------10-------11-----|
B|------13-11-------------------11----13-11--------|
G|------------13-12-10-------12--------------------|
D|---------------------12-13-----------------------|
A|-------------------------------------------------|
E|-------------------------------------------------|', '[{"index": 1, "string": 1, "fret": 12, "note": "E5", "note_name": "E", "octave": 5, "midi": 76, "freq": 659.26, "beat": 0.0, "dur": 0.5, "chord": "Bb7#11", "interval": "#11", "interval_kr": "#11 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Bb7#11의 #11(E). 리디안 도미넌트의 핵심 컬러.", "finger": 3}, {"index": 2, "string": 1, "fret": 10, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 0.5, "dur": 0.5, "chord": "Bb7#11", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Bb7#11의 3도 가이드톤.", "finger": 1}, {"index": 3, "string": 2, "fret": 13, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 1.0, "dur": 0.5, "chord": "Bb7#11", "interval": "9", "interval_kr": "9도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Bb7#11의 9 텐션.", "finger": 4}, {"index": 4, "string": 2, "fret": 11, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 1.5, "dur": 0.5, "chord": "Bb7#11", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Bb7#11의 루트.", "finger": 2}, {"index": 5, "string": 3, "fret": 13, "note": "Ab4", "note_name": "Ab", "octave": 4, "midi": 68, "freq": 415.3, "beat": 2.0, "dur": 0.5, "chord": "Bb7#11", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Bb7#11의 b7(Ab). Ebmaj7의 3도 G로 반음 하행.", "finger": 4}, {"index": 6, "string": 3, "fret": 12, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 2.5, "dur": 0.5, "chord": "Bb7#11", "interval": "13", "interval_kr": "13도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Bb7#11의 13 텐션. 반음 하행.", "finger": 3}, {"index": 7, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 3.0, "dur": 0.5, "chord": "Bb7#11", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Bb7#11의 5.", "finger": 1}, {"index": 8, "string": 4, "fret": 12, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 3.5, "dur": 0.5, "chord": "Bb7#11", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Bb7#11의 3도 가이드톤.", "finger": 3}, {"index": 9, "string": 4, "fret": 13, "note": "Eb4", "note_name": "Eb", "octave": 4, "midi": 63, "freq": 311.13, "beat": 4.0, "dur": 0.5, "chord": "Ebmaj7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Ebmaj7의 루트. 반음 상행.", "finger": 4}, {"index": 10, "string": 3, "fret": 12, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 4.5, "dur": 0.5, "chord": "Ebmaj7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Ebmaj7의 3도 가이드톤.", "finger": 3}, {"index": 11, "string": 2, "fret": 11, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 5.0, "dur": 0.5, "chord": "Ebmaj7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Ebmaj7의 5.", "finger": 2}, {"index": 12, "string": 1, "fret": 10, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 5.5, "dur": 0.5, "chord": "Ebmaj7", "interval": "7", "interval_kr": "장7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Ebmaj7의 7도 가이드톤.", "finger": 1}, {"index": 13, "string": 2, "fret": 13, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 6.0, "dur": 0.5, "chord": "Ebmaj7", "interval": "13", "interval_kr": "13도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Ebmaj7의 13 텐션.", "finger": 4}, {"index": 14, "string": 2, "fret": 11, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 6.5, "dur": 0.5, "chord": "Ebmaj7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Ebmaj7의 5.", "finger": 2}, {"index": 15, "string": 1, "fret": 11, "note": "Eb5", "note_name": "Eb", "octave": 5, "midi": 75, "freq": 622.25, "beat": 7.0, "dur": 1.0, "chord": "Ebmaj7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Ebmaj7의 루트 Eb로 해결.", "finger": 2}]', 'E(#11)을 중심으로 만든 리디안 도미넌트 라인. 3도(D)와 #11(E), b7(Ab)이 함께 울리면 ''밝은 도미넌트'' 특유의 공중에 뜬 느낌이 난다.', '#11(E)은 길게 잡지 말고 3도(D)나 b7(Ab)으로 흘려보낸다. 트라이톤 대리(V7#11)에서 특히 잘 어울린다.', 1),
(29, 'c7sharp5-whole-tone-line', 'C7#5 홀 톤 라인', 'Whole Tone Dominant 7#5', 'C7#5 | Fmaj7', 'C Major', '중급', '10–13프렛', 120, 8.0, 'e|---------10-12-10--------------------------------|
B|---11-13----------13-11-10-13-10-------10-13-----|
G|13-------------------------------10-12-----------|
D|-------------------------------------------------|
A|-------------------------------------------------|
E|-------------------------------------------------|', '[{"index": 1, "string": 3, "fret": 13, "note": "G#4", "note_name": "G#", "octave": 4, "midi": 68, "freq": 415.3, "beat": 0.0, "dur": 0.5, "chord": "C7#5", "interval": "#5", "interval_kr": "#5 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "C7#5의 #5(G#). 홀 톤 사운드의 상징.", "finger": 4}, {"index": 2, "string": 2, "fret": 11, "note": "A#4", "note_name": "A#", "octave": 4, "midi": 70, "freq": 466.16, "beat": 0.5, "dur": 0.5, "chord": "C7#5", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "C7#5의 7도 가이드톤.", "finger": 2}, {"index": 3, "string": 2, "fret": 13, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 1.0, "dur": 0.5, "chord": "C7#5", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "C7#5의 루트.", "finger": 4}, {"index": 4, "string": 1, "fret": 10, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 1.5, "dur": 0.5, "chord": "C7#5", "interval": "9", "interval_kr": "9도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "홀 톤의 9도(D). 어디로도 갈 수 있는 대칭 구조.", "finger": 1}, {"index": 5, "string": 1, "fret": 12, "note": "E5", "note_name": "E", "octave": 5, "midi": 76, "freq": 659.26, "beat": 2.0, "dur": 0.5, "chord": "C7#5", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "C7#5의 3도 가이드톤.", "finger": 3}, {"index": 6, "string": 1, "fret": 10, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 2.5, "dur": 0.5, "chord": "C7#5", "interval": "9", "interval_kr": "9도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "C7#5의 9 텐션.", "finger": 1}, {"index": 7, "string": 2, "fret": 13, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 3.0, "dur": 0.5, "chord": "C7#5", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "C7#5의 루트.", "finger": 4}, {"index": 8, "string": 2, "fret": 11, "note": "A#4", "note_name": "A#", "octave": 4, "midi": 70, "freq": 466.16, "beat": 3.5, "dur": 0.5, "chord": "C7#5", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "C7#5의 7도 가이드톤.", "finger": 2}, {"index": 9, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 4.0, "dur": 0.5, "chord": "Fmaj7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Fmaj7의 3도 A. 홀 톤에서 반음 상행해 해결.", "finger": 1}, {"index": 10, "string": 2, "fret": 13, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 4.5, "dur": 0.5, "chord": "Fmaj7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Fmaj7의 5.", "finger": 4}, {"index": 11, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 5.0, "dur": 0.5, "chord": "Fmaj7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Fmaj7의 3도 가이드톤.", "finger": 1}, {"index": 12, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 5.5, "dur": 0.5, "chord": "Fmaj7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Fmaj7의 루트.", "finger": 1}, {"index": 13, "string": 3, "fret": 12, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 6.0, "dur": 0.5, "chord": "Fmaj7", "interval": "9", "interval_kr": "9도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Fmaj7의 9 텐션.", "finger": 3}, {"index": 14, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 6.5, "dur": 0.5, "chord": "Fmaj7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Fmaj7의 3도 가이드톤.", "finger": 1}, {"index": 15, "string": 2, "fret": 13, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 7.0, "dur": 1.0, "chord": "Fmaj7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Fmaj7의 5.", "finger": 4}]', '온음 6음(C D E F# G# A#)으로 만든 홀 톤 라인. 모든 음이 온음 간격이라 방향감이 사라지고, Fmaj7의 A로 반음 상행 해결할 때 긴장이 풀린다.', '홀 톤은 4도 상행(예: C7#5 → F)처럼 ''반음이 아닌'' 해결에서 효과적이다. A#(Bb)이 Fmaj7에서는 11도로 남는 소리를 확인.', 1),
(30, 'eb7-bebop-dominant', 'Eb7 비밥 도미넌트 라인', 'Mixolydian Bebop Dominant', 'Eb7 | Abmaj7', 'Ab Major', '중급', '8–11프렛', 126, 8.0, 'e|---------------8--9--10-11-8---------------------|
B|------8--9--11----------------9--8--------9------|
G|8--10-------------------------------10-8---------|
D|-------------------------------------------------|
A|-------------------------------------------------|
E|-------------------------------------------------|', '[{"index": 1, "string": 3, "fret": 8, "note": "Eb4", "note_name": "Eb", "octave": 4, "midi": 63, "freq": 311.13, "beat": 0.0, "dur": 0.5, "chord": "Eb7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Eb7의 루트.", "finger": 1}, {"index": 2, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 0.5, "dur": 0.5, "chord": "Eb7", "interval": "9", "interval_kr": "9도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Eb7의 9 텐션.", "finger": 3}, {"index": 3, "string": 2, "fret": 8, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 1.0, "dur": 0.5, "chord": "Eb7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Eb7의 3도 가이드톤.", "finger": 1}, {"index": 4, "string": 2, "fret": 9, "note": "Ab4", "note_name": "Ab", "octave": 4, "midi": 68, "freq": 415.3, "beat": 1.5, "dur": 0.5, "chord": "Eb7", "interval": "11", "interval_kr": "11도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Eb7의 11 텐션. 반음 상행.", "finger": 2}, {"index": 5, "string": 2, "fret": 11, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 2.0, "dur": 0.5, "chord": "Eb7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Eb7의 5.", "finger": 4}, {"index": 6, "string": 1, "fret": 8, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 2.5, "dur": 0.5, "chord": "Eb7", "interval": "13", "interval_kr": "13도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Eb7의 13 텐션.", "finger": 1}, {"index": 7, "string": 1, "fret": 9, "note": "Db5", "note_name": "Db", "octave": 5, "midi": 73, "freq": 554.37, "beat": 3.0, "dur": 0.5, "chord": "Eb7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Eb7의 b7(Db). 비밥 스케일의 중심.", "finger": 2}, {"index": 8, "string": 1, "fret": 10, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 3.5, "dur": 0.5, "chord": "Eb7", "interval": "chromatic", "interval_kr": "chromatic (스케일 패싱)", "role": "passing", "intentional_chromatic": false, "comment": "장7도 D. Db와 반음으로 붙여 쓰는 패싱 노트.", "finger": 3}, {"index": 9, "string": 1, "fret": 11, "note": "Eb5", "note_name": "Eb", "octave": 5, "midi": 75, "freq": 622.25, "beat": 4.0, "dur": 0.5, "chord": "Abmaj7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Abmaj7의 5. 반음 상행.", "finger": 4}, {"index": 10, "string": 1, "fret": 8, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 4.5, "dur": 0.5, "chord": "Abmaj7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Abmaj7의 3도 가이드톤.", "finger": 1}, {"index": 11, "string": 2, "fret": 9, "note": "Ab4", "note_name": "Ab", "octave": 4, "midi": 68, "freq": 415.3, "beat": 5.0, "dur": 0.5, "chord": "Abmaj7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Abmaj7의 루트.", "finger": 2}, {"index": 12, "string": 2, "fret": 8, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 5.5, "dur": 0.5, "chord": "Abmaj7", "interval": "7", "interval_kr": "장7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Abmaj7의 7도 가이드톤. 반음 하행.", "finger": 1}, {"index": 13, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 6.0, "dur": 0.5, "chord": "Abmaj7", "interval": "13", "interval_kr": "13도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Abmaj7의 13 텐션.", "finger": 3}, {"index": 14, "string": 3, "fret": 8, "note": "Eb4", "note_name": "Eb", "octave": 4, "midi": 63, "freq": 311.13, "beat": 6.5, "dur": 0.5, "chord": "Abmaj7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Abmaj7의 5.", "finger": 1}, {"index": 15, "string": 2, "fret": 9, "note": "Ab4", "note_name": "Ab", "octave": 4, "midi": 68, "freq": 415.3, "beat": 7.0, "dur": 1.0, "chord": "Abmaj7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Abmaj7의 루트로 해결.", "finger": 2}]', '믹솔리디안에 장7도(D)를 패싱으로 더한 비밥 도미넌트 스케일. 8분음표마다 코드톤이 강박에 오도록 만든 라인이다.', 'D(장7도)는 반드시 Eb(b7)와 반음으로 붙여 쓴다. 강박에 두면 도미넌트가 토닉처럼 들리니 주의.', 1),
(31, 'g-ii-tritone-sub', '트라이톤 대리 ii–V–I (Am7–Ab7–Gmaj7)', 'Tritone Substitution ii-V-I', 'Am7 | Ab7 | Gmaj7', 'G Major', '중급', '8–12프렛', 112, 12.0, 'e|---8--12-10-8-----------------------------------------10-----------------|
B|10-------------10-8--------------------------9-----12----12--------------|
G|---------------------9--11-10-8--------8--11----12----------12-11-12-----|
D|---------------------------------11-10-----------------------------------|
A|-------------------------------------------------------------------------|
E|-------------------------------------------------------------------------|', '[{"index": 1, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 0.0, "dur": 0.5, "chord": "Am7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Am7의 루트 A. ii-V-I의 출발.", "finger": 3}, {"index": 2, "string": 1, "fret": 8, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 0.5, "dur": 0.5, "chord": "Am7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Am7의 b3.", "finger": 1}, {"index": 3, "string": 1, "fret": 12, "note": "E5", "note_name": "E", "octave": 5, "midi": 76, "freq": 659.26, "beat": 1.0, "dur": 0.5, "chord": "Am7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Am7의 5.", "finger": 4}, {"index": 4, "string": 1, "fret": 10, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 1.5, "dur": 0.5, "chord": "Am7", "interval": "11", "interval_kr": "11도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Am7의 11 텐션.", "finger": 3}, {"index": 5, "string": 1, "fret": 8, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 2.0, "dur": 0.5, "chord": "Am7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Am7의 b3.", "finger": 1}, {"index": 6, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 2.5, "dur": 0.5, "chord": "Am7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Am7의 루트.", "finger": 3}, {"index": 7, "string": 2, "fret": 8, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 3.0, "dur": 0.5, "chord": "Am7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Am7의 7도 가이드톤.", "finger": 1}, {"index": 8, "string": 3, "fret": 9, "note": "E4", "note_name": "E", "octave": 4, "midi": 64, "freq": 329.63, "beat": 3.5, "dur": 0.5, "chord": "Am7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Am7의 5.", "finger": 2}, {"index": 9, "string": 3, "fret": 11, "note": "Gb4", "note_name": "Gb", "octave": 4, "midi": 66, "freq": 369.99, "beat": 4.0, "dur": 0.5, "chord": "Ab7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Ab7의 b7(Gb). Gmaj7의 3도 B로 증4도 하행하는 트라이톤 관계.", "finger": 4}, {"index": 10, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 4.5, "dur": 0.5, "chord": "Ab7", "interval": "13", "interval_kr": "13도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Ab7의 13 텐션. 반음 하행.", "finger": 3}, {"index": 11, "string": 3, "fret": 8, "note": "Eb4", "note_name": "Eb", "octave": 4, "midi": 63, "freq": 311.13, "beat": 5.0, "dur": 0.5, "chord": "Ab7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Ab7의 5.", "finger": 1}, {"index": 12, "string": 4, "fret": 11, "note": "Db4", "note_name": "Db", "octave": 4, "midi": 61, "freq": 277.18, "beat": 5.5, "dur": 0.5, "chord": "Ab7", "interval": "11", "interval_kr": "11도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Ab7의 11 텐션.", "finger": 4}, {"index": 13, "string": 4, "fret": 10, "note": "C4", "note_name": "C", "octave": 4, "midi": 60, "freq": 261.63, "beat": 6.0, "dur": 0.5, "chord": "Ab7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Ab7의 3도 C. Gmaj7의 7도 F#로 반음 하행.", "finger": 3}, {"index": 14, "string": 3, "fret": 8, "note": "Eb4", "note_name": "Eb", "octave": 4, "midi": 63, "freq": 311.13, "beat": 6.5, "dur": 0.5, "chord": "Ab7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Ab7의 5.", "finger": 1}, {"index": 15, "string": 3, "fret": 11, "note": "Gb4", "note_name": "Gb", "octave": 4, "midi": 66, "freq": 369.99, "beat": 7.0, "dur": 0.5, "chord": "Ab7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Ab7의 7도 가이드톤.", "finger": 4}, {"index": 16, "string": 2, "fret": 9, "note": "Ab4", "note_name": "Ab", "octave": 4, "midi": 68, "freq": 415.3, "beat": 7.5, "dur": 0.5, "chord": "Ab7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Ab7의 루트.", "finger": 2}, {"index": 17, "string": 3, "fret": 12, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 8.0, "dur": 0.5, "chord": "Gmaj7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Gmaj7의 루트. 반음 하행.", "finger": 4}, {"index": 18, "string": 2, "fret": 12, "note": "B4", "note_name": "B", "octave": 4, "midi": 71, "freq": 493.88, "beat": 8.5, "dur": 0.5, "chord": "Gmaj7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Gmaj7의 3도 가이드톤.", "finger": 4}, {"index": 19, "string": 1, "fret": 10, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 9.0, "dur": 0.5, "chord": "Gmaj7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Gmaj7의 5.", "finger": 3}, {"index": 20, "string": 2, "fret": 12, "note": "B4", "note_name": "B", "octave": 4, "midi": 71, "freq": 493.88, "beat": 9.5, "dur": 0.5, "chord": "Gmaj7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Gmaj7의 3도 가이드톤.", "finger": 4}, {"index": 21, "string": 3, "fret": 12, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 10.0, "dur": 0.5, "chord": "Gmaj7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Gmaj7의 루트.", "finger": 4}, {"index": 22, "string": 3, "fret": 11, "note": "F#4", "note_name": "F#", "octave": 4, "midi": 66, "freq": 369.99, "beat": 10.5, "dur": 0.5, "chord": "Gmaj7", "interval": "7", "interval_kr": "장7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Gmaj7의 7도 가이드톤. 반음 하행.", "finger": 4}, {"index": 23, "string": 3, "fret": 12, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 11.0, "dur": 1.0, "chord": "Gmaj7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Gmaj7의 루트. 반음 상행.", "finger": 4}]', 'G의 ii-V에서 D7 대신 트라이톤 대리 Ab7을 쓴 진행. Ab7의 b7(Gb)이 Gmaj7의 3도 B로, 3도(C)가 7도(F#)로 반음 해결되는 소리가 포인트.', 'Ab7과 D7은 3도·7도가 뒤집힌 같은 도미넌트. 베이스가 Ab→G로 반음 하행할 때 특히 잘 어울린다.', 1),
(32, 'c-turnaround-vi-ii-v', 'I–vi–ii–V 턴어라운드 (Cmaj7–Am7–Dm7–G7)', 'Turnaround I-vi-ii-V in C', 'Cmaj7 | Am7 | Dm7 | G7', 'C Major', '초중급', '7–10프렛', 126, 16.0, 'e|---------------------------------------------------------8---------------------------------------|
B|---8--10-8--------------------8--10-8-----------------10----10-------------------8---------------|
G|9-----------9--7-----------9-----------9--------7--10----------10-7--------7--10----10-7-----7---|
D|------------------10-7--10----------------10-7-----------------------10-9-----------------9------|
A|-------------------------------------------------------------------------------------------------|
E|-------------------------------------------------------------------------------------------------|', '[{"index": 1, "string": 3, "fret": 9, "note": "E4", "note_name": "E", "octave": 4, "midi": 64, "freq": 329.63, "beat": 0.0, "dur": 0.5, "chord": "Cmaj7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Cmaj7의 3도 E. 턴어라운드의 시작.", "finger": 3}, {"index": 2, "string": 2, "fret": 8, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 0.5, "dur": 0.5, "chord": "Cmaj7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Cmaj7의 5.", "finger": 2}, {"index": 3, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 1.0, "dur": 0.5, "chord": "Cmaj7", "interval": "13", "interval_kr": "13도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Cmaj7의 13 텐션.", "finger": 4}, {"index": 4, "string": 2, "fret": 8, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 1.5, "dur": 0.5, "chord": "Cmaj7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Cmaj7의 5.", "finger": 2}, {"index": 5, "string": 3, "fret": 9, "note": "E4", "note_name": "E", "octave": 4, "midi": 64, "freq": 329.63, "beat": 2.0, "dur": 0.5, "chord": "Cmaj7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Cmaj7의 3도 가이드톤.", "finger": 3}, {"index": 6, "string": 3, "fret": 7, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 2.5, "dur": 0.5, "chord": "Cmaj7", "interval": "9", "interval_kr": "9도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Cmaj7의 9 텐션.", "finger": 1}, {"index": 7, "string": 4, "fret": 10, "note": "C4", "note_name": "C", "octave": 4, "midi": 60, "freq": 261.63, "beat": 3.0, "dur": 0.5, "chord": "Cmaj7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Cmaj7의 루트.", "finger": 4}, {"index": 8, "string": 4, "fret": 7, "note": "A3", "note_name": "A", "octave": 3, "midi": 57, "freq": 220.0, "beat": 3.5, "dur": 0.5, "chord": "Cmaj7", "interval": "13", "interval_kr": "13도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Cmaj7의 13 텐션.", "finger": 1}, {"index": 9, "string": 4, "fret": 10, "note": "C4", "note_name": "C", "octave": 4, "midi": 60, "freq": 261.63, "beat": 4.0, "dur": 0.5, "chord": "Am7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Am7의 3도 C. 앞 마디 E에서 3도 하행.", "finger": 4}, {"index": 10, "string": 3, "fret": 9, "note": "E4", "note_name": "E", "octave": 4, "midi": 64, "freq": 329.63, "beat": 4.5, "dur": 0.5, "chord": "Am7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Am7의 5.", "finger": 3}, {"index": 11, "string": 2, "fret": 8, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 5.0, "dur": 0.5, "chord": "Am7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Am7의 7도 가이드톤.", "finger": 2}, {"index": 12, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 5.5, "dur": 0.5, "chord": "Am7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Am7의 루트.", "finger": 4}, {"index": 13, "string": 2, "fret": 8, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 6.0, "dur": 0.5, "chord": "Am7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Am7의 7도 가이드톤.", "finger": 2}, {"index": 14, "string": 3, "fret": 9, "note": "E4", "note_name": "E", "octave": 4, "midi": 64, "freq": 329.63, "beat": 6.5, "dur": 0.5, "chord": "Am7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Am7의 5.", "finger": 3}, {"index": 15, "string": 4, "fret": 10, "note": "C4", "note_name": "C", "octave": 4, "midi": 60, "freq": 261.63, "beat": 7.0, "dur": 0.5, "chord": "Am7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Am7의 b3.", "finger": 4}, {"index": 16, "string": 4, "fret": 7, "note": "A3", "note_name": "A", "octave": 3, "midi": 57, "freq": 220.0, "beat": 7.5, "dur": 0.5, "chord": "Am7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Am7의 루트.", "finger": 1}, {"index": 17, "string": 3, "fret": 7, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 8.0, "dur": 0.5, "chord": "Dm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Dm7의 3도 F. ii로 넘어가는 지점.", "finger": 1}, {"index": 18, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 8.5, "dur": 0.5, "chord": "Dm7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Dm7의 b3.", "finger": 4}, {"index": 19, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 9.0, "dur": 0.5, "chord": "Dm7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Dm7의 5.", "finger": 4}, {"index": 20, "string": 1, "fret": 8, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 9.5, "dur": 0.5, "chord": "Dm7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Dm7의 7도 가이드톤.", "finger": 2}, {"index": 21, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 10.0, "dur": 0.5, "chord": "Dm7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Dm7의 5.", "finger": 4}, {"index": 22, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 10.5, "dur": 0.5, "chord": "Dm7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Dm7의 b3.", "finger": 4}, {"index": 23, "string": 3, "fret": 7, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 11.0, "dur": 0.5, "chord": "Dm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Dm7의 루트.", "finger": 1}, {"index": 24, "string": 4, "fret": 10, "note": "C4", "note_name": "C", "octave": 4, "midi": 60, "freq": 261.63, "beat": 11.5, "dur": 0.5, "chord": "Dm7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Dm7의 7도 가이드톤.", "finger": 4}, {"index": 25, "string": 4, "fret": 9, "note": "B3", "note_name": "B", "octave": 3, "midi": 59, "freq": 246.94, "beat": 12.0, "dur": 0.5, "chord": "G7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "G7의 3도 B. 다음 Cmaj7의 7도로 남는다.", "finger": 3}, {"index": 26, "string": 3, "fret": 7, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 12.5, "dur": 0.5, "chord": "G7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "G7의 5.", "finger": 1}, {"index": 27, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 13.0, "dur": 0.5, "chord": "G7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "G7의 7도 가이드톤.", "finger": 4}, {"index": 28, "string": 2, "fret": 8, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 13.5, "dur": 0.5, "chord": "G7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "G7의 루트.", "finger": 2}, {"index": 29, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 14.0, "dur": 0.5, "chord": "G7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "G7의 7도 가이드톤.", "finger": 4}, {"index": 30, "string": 3, "fret": 7, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 14.5, "dur": 0.5, "chord": "G7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "G7의 5.", "finger": 1}, {"index": 31, "string": 4, "fret": 9, "note": "B3", "note_name": "B", "octave": 3, "midi": 59, "freq": 246.94, "beat": 15.0, "dur": 0.5, "chord": "G7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "G7의 3도 가이드톤.", "finger": 3}, {"index": 32, "string": 3, "fret": 7, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 15.5, "dur": 0.5, "chord": "G7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "G7의 5.", "finger": 1}]', '가장 흔한 4마디 턴어라운드. 각 마디의 3도(E-C-F-B)가 다음 코드의 7도/3도로 이어지며 처음 Cmaj7로 돌아간다.', '마지막 G7에서 B(3도)를 Cmaj7의 7도로 남기면 순환이 부드럽다. 4마디를 한 호흡으로.', 1),
(33, 'f-jazz-blues-line', 'F 재즈 블루스 4마디 라인', 'Jazz Blues in F', 'F7 | Bb7 | F7 | C7b9', 'F Major', '중급', '7–11프렛', 120, 16.0, 'e|------8--11-10-8-----------10----10-------------------8--10-11-10-8-----8------------------------|
B|---10-------------10----11----------11-9-----------10----------------10----11-9--8---------------|
G|10-------------------10-------10----------10-7--10----------------------------------10-9---------|
D|------------------------------------------------------------------------------------------10-----|
A|-------------------------------------------------------------------------------------------------|
E|-------------------------------------------------------------------------------------------------|', '[{"index": 1, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 0.0, "dur": 0.5, "chord": "F7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "F7의 루트.", "finger": 4}, {"index": 2, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 0.5, "dur": 0.5, "chord": "F7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "F7의 3도 가이드톤.", "finger": 4}, {"index": 3, "string": 1, "fret": 8, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 1.0, "dur": 0.5, "chord": "F7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "F7의 5.", "finger": 2}, {"index": 4, "string": 1, "fret": 11, "note": "Eb5", "note_name": "Eb", "octave": 5, "midi": 75, "freq": 622.25, "beat": 1.5, "dur": 0.5, "chord": "F7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "F7의 b7(Eb). 블루스 도미넌트의 중심음.", "finger": 4}, {"index": 5, "string": 1, "fret": 10, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 2.0, "dur": 0.5, "chord": "F7", "interval": "13", "interval_kr": "13도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "F7의 13 텐션. 반음 하행.", "finger": 4}, {"index": 6, "string": 1, "fret": 8, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 2.5, "dur": 0.5, "chord": "F7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "F7의 5.", "finger": 2}, {"index": 7, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 3.0, "dur": 0.5, "chord": "F7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "F7의 3도 가이드톤.", "finger": 4}, {"index": 8, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 3.5, "dur": 0.5, "chord": "F7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "F7의 루트.", "finger": 4}, {"index": 9, "string": 2, "fret": 11, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 4.0, "dur": 0.5, "chord": "Bb7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Bb7의 루트.", "finger": 4}, {"index": 10, "string": 1, "fret": 10, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 4.5, "dur": 0.5, "chord": "Bb7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Bb7의 3도 가이드톤.", "finger": 4}, {"index": 11, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 5.0, "dur": 0.5, "chord": "Bb7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Bb7의 5.", "finger": 4}, {"index": 12, "string": 1, "fret": 10, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 5.5, "dur": 0.5, "chord": "Bb7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Bb7의 3도 가이드톤.", "finger": 4}, {"index": 13, "string": 2, "fret": 11, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 6.0, "dur": 0.5, "chord": "Bb7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Bb7의 b7(Ab). F7의 3도 A로 반음 상행하는 블루 노트.", "finger": 4}, {"index": 14, "string": 2, "fret": 9, "note": "Ab4", "note_name": "Ab", "octave": 4, "midi": 68, "freq": 415.3, "beat": 6.5, "dur": 0.5, "chord": "Bb7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Bb7의 7도 가이드톤.", "finger": 3}, {"index": 15, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 7.0, "dur": 0.5, "chord": "Bb7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Bb7의 5.", "finger": 4}, {"index": 16, "string": 3, "fret": 7, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 7.5, "dur": 0.5, "chord": "Bb7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Bb7의 3도 가이드톤.", "finger": 1}, {"index": 17, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 8.0, "dur": 0.5, "chord": "F7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "F7의 루트.", "finger": 4}, {"index": 18, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 8.5, "dur": 0.5, "chord": "F7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "F7의 3도 가이드톤.", "finger": 4}, {"index": 19, "string": 1, "fret": 8, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 9.0, "dur": 0.5, "chord": "F7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "F7의 5.", "finger": 2}, {"index": 20, "string": 1, "fret": 10, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 9.5, "dur": 0.5, "chord": "F7", "interval": "13", "interval_kr": "13도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "F7의 13 텐션.", "finger": 4}, {"index": 21, "string": 1, "fret": 11, "note": "Eb5", "note_name": "Eb", "octave": 5, "midi": 75, "freq": 622.25, "beat": 10.0, "dur": 0.5, "chord": "F7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "F7의 7도 가이드톤. 반음 상행.", "finger": 4}, {"index": 22, "string": 1, "fret": 10, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 10.5, "dur": 0.5, "chord": "F7", "interval": "13", "interval_kr": "13도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "F7의 13 텐션. 반음 하행.", "finger": 4}, {"index": 23, "string": 1, "fret": 8, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 11.0, "dur": 0.5, "chord": "F7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "F7의 5.", "finger": 2}, {"index": 24, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 11.5, "dur": 0.5, "chord": "F7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "F7의 3도 가이드톤.", "finger": 4}, {"index": 25, "string": 1, "fret": 8, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 12.0, "dur": 0.5, "chord": "C7b9", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "C7b9의 루트.", "finger": 2}, {"index": 26, "string": 2, "fret": 11, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 12.5, "dur": 0.5, "chord": "C7b9", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "C7b9의 7도 가이드톤.", "finger": 4}, {"index": 27, "string": 2, "fret": 9, "note": "Ab4", "note_name": "Ab", "octave": 4, "midi": 68, "freq": 415.3, "beat": 13.0, "dur": 0.5, "chord": "C7b9", "interval": "b13", "interval_kr": "b13 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "C7b9의 b13 얼터드 텐션.", "finger": 3}, {"index": 28, "string": 2, "fret": 8, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 13.5, "dur": 0.5, "chord": "C7b9", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "C7b9의 5. 반음 하행.", "finger": 2}, {"index": 29, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 14.0, "dur": 0.5, "chord": "C7b9", "interval": "11", "interval_kr": "11도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "C7b9의 11 텐션.", "finger": 4}, {"index": 30, "string": 3, "fret": 9, "note": "E4", "note_name": "E", "octave": 4, "midi": 64, "freq": 329.63, "beat": 14.5, "dur": 0.5, "chord": "C7b9", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "C7b9의 3도 E. IV- I - V로 이어지는 블루스 흐름.", "finger": 3}, {"index": 31, "string": 4, "fret": 10, "note": "C4", "note_name": "C", "octave": 4, "midi": 60, "freq": 261.63, "beat": 15.0, "dur": 1.0, "chord": "C7b9", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "C7b9의 루트.", "finger": 4}]', 'F 블루스의 1–4마디에 쓸 수 있는 비밥 블루스 라인. IV(Bb7)로 올라갔다가 다시 F7로 내려오고, 마지막 C7b9가 다음 코러스를 준비한다.', '블루스에서는 b3(Ab)을 3도(A)로 반음 올리는 ''블루 노트'' 움직임이 핵심. 4마디째는 반드시 C7(턴어라운드)으로 향한다.', 1),
(34, 'cm-blues-pentatonic-b5', 'Cm 블루지 펜타토닉 (b5 포함) 라인', 'Blues Minor Pentatonic in Cm', 'Cm7 | Fm7', 'C Minor', '초중급', '8–11프렛', 108, 8.0, 'e|------------------8------------------------------|
B|------------8--11----11-9--8-----------------8---|
G|---8--10-11-------------------10-8-----8--10-----|
D|10----------------------------------10-----------|
A|-------------------------------------------------|
E|-------------------------------------------------|', '[{"index": 1, "string": 4, "fret": 10, "note": "C4", "note_name": "C", "octave": 4, "midi": 60, "freq": 261.63, "beat": 0.0, "dur": 0.5, "chord": "Cm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Cm7의 루트.", "finger": 3}, {"index": 2, "string": 3, "fret": 8, "note": "Eb4", "note_name": "Eb", "octave": 4, "midi": 63, "freq": 311.13, "beat": 0.5, "dur": 0.5, "chord": "Cm7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Cm7의 b3.", "finger": 1}, {"index": 3, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 1.0, "dur": 0.5, "chord": "Cm7", "interval": "11", "interval_kr": "11도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Cm7의 11 텐션.", "finger": 3}, {"index": 4, "string": 3, "fret": 11, "note": "Gb4", "note_name": "Gb", "octave": 4, "midi": 66, "freq": 369.99, "beat": 1.5, "dur": 0.5, "chord": "Cm7", "interval": "chromatic", "interval_kr": "크로매틱 어프로치", "role": "chromatic", "intentional_chromatic": true, "comment": "블루 노트 b5(Gb). G로 반음 상행하는 경과음.", "finger": 4}, {"index": 5, "string": 2, "fret": 8, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 2.0, "dur": 0.5, "chord": "Cm7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Cm7의 5. 반음 상행.", "finger": 1}, {"index": 6, "string": 2, "fret": 11, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 2.5, "dur": 0.5, "chord": "Cm7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Cm7의 7도 가이드톤.", "finger": 4}, {"index": 7, "string": 1, "fret": 8, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 3.0, "dur": 0.5, "chord": "Cm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "펜타토닉의 꼭대기 C. 여기서 방향을 바꾼다.", "finger": 1}, {"index": 8, "string": 2, "fret": 11, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 3.5, "dur": 0.5, "chord": "Cm7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Cm7의 7도 가이드톤.", "finger": 4}, {"index": 9, "string": 2, "fret": 9, "note": "Ab4", "note_name": "Ab", "octave": 4, "midi": 68, "freq": 415.3, "beat": 4.0, "dur": 0.5, "chord": "Fm7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Fm7의 b3.", "finger": 2}, {"index": 10, "string": 2, "fret": 8, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 4.5, "dur": 0.5, "chord": "Fm7", "interval": "9", "interval_kr": "9도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Fm7의 9 텐션. 반음 하행.", "finger": 1}, {"index": 11, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 5.0, "dur": 0.5, "chord": "Fm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Fm7의 루트.", "finger": 3}, {"index": 12, "string": 3, "fret": 8, "note": "Eb4", "note_name": "Eb", "octave": 4, "midi": 63, "freq": 311.13, "beat": 5.5, "dur": 0.5, "chord": "Fm7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Fm7의 7도 가이드톤.", "finger": 1}, {"index": 13, "string": 4, "fret": 10, "note": "C4", "note_name": "C", "octave": 4, "midi": 60, "freq": 261.63, "beat": 6.0, "dur": 0.5, "chord": "Fm7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Fm7의 5도 C. 다음 마디로 넘어가는 착지점.", "finger": 3}, {"index": 14, "string": 3, "fret": 8, "note": "Eb4", "note_name": "Eb", "octave": 4, "midi": 63, "freq": 311.13, "beat": 6.5, "dur": 0.5, "chord": "Fm7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Fm7의 7도 가이드톤.", "finger": 1}, {"index": 15, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 7.0, "dur": 0.5, "chord": "Fm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Fm7의 루트.", "finger": 3}, {"index": 16, "string": 2, "fret": 8, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 7.5, "dur": 0.5, "chord": "Fm7", "interval": "9", "interval_kr": "9도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Fm7의 9 텐션.", "finger": 1}]', 'C 마이너 펜타토닉(C Eb F G Bb)에 블루 노트 Gb(b5)을 더한 라인. b5를 스쳐 지나가며 G로 해결하는 것이 블루스의 기본 어법이다.', 'b5(Gb)은 길게 잡지 말고 G로 반음 상행하는 경과음으로. 펜타토닉만으로도 충분히 재즈적으로 들린다.', 1),
(35, 'fmaj7-solo-line', 'Fmaj7 코드 솔로 라인 (리디안 컬러)', 'Maj7 Solo Line in F', 'Fmaj7 | Fmaj7', 'F Major', '중급', '12–15프렛', 100, 8.0, 'e|---------12--------------------------------------|
B|---13-15----13----------------12-15-13-----------|
G|14-------------14-12-------12----------14--------|
D|---------------------15-14----------------15-----|
A|-------------------------------------------------|
E|-------------------------------------------------|', '[{"index": 1, "string": 3, "fret": 14, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 0.0, "dur": 0.5, "chord": "Fmaj7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Fmaj7의 3도 A. 메이저 7th 라인의 중심.", "finger": 3}, {"index": 2, "string": 2, "fret": 13, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 0.5, "dur": 0.5, "chord": "Fmaj7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Fmaj7의 5.", "finger": 2}, {"index": 3, "string": 2, "fret": 15, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 1.0, "dur": 0.5, "chord": "Fmaj7", "interval": "13", "interval_kr": "13도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "9도(D). 3도·7도 사이를 채우는 밝은 텐션.", "finger": 4}, {"index": 4, "string": 1, "fret": 12, "note": "E5", "note_name": "E", "octave": 5, "midi": 76, "freq": 659.26, "beat": 1.5, "dur": 0.5, "chord": "Fmaj7", "interval": "7", "interval_kr": "장7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Fmaj7의 7도 가이드톤.", "finger": 1}, {"index": 5, "string": 2, "fret": 13, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 2.0, "dur": 0.5, "chord": "Fmaj7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Fmaj7의 5.", "finger": 2}, {"index": 6, "string": 3, "fret": 14, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 2.5, "dur": 0.5, "chord": "Fmaj7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Fmaj7의 3도 가이드톤.", "finger": 3}, {"index": 7, "string": 3, "fret": 12, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 3.0, "dur": 0.5, "chord": "Fmaj7", "interval": "9", "interval_kr": "9도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Fmaj7의 9 텐션.", "finger": 1}, {"index": 8, "string": 4, "fret": 15, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 3.5, "dur": 0.5, "chord": "Fmaj7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Fmaj7의 루트.", "finger": 4}, {"index": 9, "string": 4, "fret": 14, "note": "E4", "note_name": "E", "octave": 4, "midi": 64, "freq": 329.63, "beat": 4.0, "dur": 0.5, "chord": "Fmaj7", "interval": "7", "interval_kr": "장7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Fmaj7의 7도 가이드톤. 반음 하행.", "finger": 3}, {"index": 10, "string": 3, "fret": 12, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 4.5, "dur": 0.5, "chord": "Fmaj7", "interval": "9", "interval_kr": "9도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Fmaj7의 9 텐션.", "finger": 1}, {"index": 11, "string": 2, "fret": 12, "note": "B4", "note_name": "B", "octave": 4, "midi": 71, "freq": 493.88, "beat": 5.0, "dur": 0.5, "chord": "Fmaj7", "interval": "#11", "interval_kr": "#11 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Fmaj7의 #11(B). 리디안 컬러를 만드는 음.", "finger": 1}, {"index": 12, "string": 2, "fret": 15, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 5.5, "dur": 0.5, "chord": "Fmaj7", "interval": "13", "interval_kr": "13도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Fmaj7의 13 텐션.", "finger": 4}, {"index": 13, "string": 2, "fret": 13, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 6.0, "dur": 0.5, "chord": "Fmaj7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Fmaj7의 5.", "finger": 2}, {"index": 14, "string": 3, "fret": 14, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 6.5, "dur": 0.5, "chord": "Fmaj7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Fmaj7의 3도 가이드톤.", "finger": 3}, {"index": 15, "string": 4, "fret": 15, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 7.0, "dur": 1.0, "chord": "Fmaj7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Fmaj7의 루트.", "finger": 4}]', 'Fmaj7 위에서 B(#11)을 컬러로 쓰는 리디안 라인. 3도(A)와 7도(E)를 축으로 두고 9도(G)·#11(B)이 장식처럼 얹힌다.', 'B(#11)은 F의 4도(Bb) 대신 쓰는 음. B→A로 반음 내려오면 ''리디안 → 아이오니안''으로 색이 바뀌는 것을 느낄 수 있다.', 1),
(36, 'gm7-dorian-solo-line', 'Gm7 도리안 솔로 라인', 'm7 Solo Line (Dorian)', 'Gm7 | Gm7', 'Bb Major', '초중급', '10–13프렛', 104, 8.0, 'e|------------10----------------10-12-10-----------|
B|---10-11-13----13-11-10----11----------11--------|
G|12----------------------12----------------12-----|
D|-------------------------------------------------|
A|-------------------------------------------------|
E|-------------------------------------------------|', '[{"index": 1, "string": 3, "fret": 12, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 0.0, "dur": 0.5, "chord": "Gm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Gm7의 루트. 도리안 라인의 출발.", "finger": 3}, {"index": 2, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 0.5, "dur": 0.5, "chord": "Gm7", "interval": "9", "interval_kr": "9도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Gm7의 9 텐션.", "finger": 1}, {"index": 3, "string": 2, "fret": 11, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 1.0, "dur": 0.5, "chord": "Gm7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Gm7의 b3. 반음 상행.", "finger": 2}, {"index": 4, "string": 2, "fret": 13, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 1.5, "dur": 0.5, "chord": "Gm7", "interval": "11", "interval_kr": "11도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Gm7의 11 텐션.", "finger": 4}, {"index": 5, "string": 1, "fret": 10, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 2.0, "dur": 0.5, "chord": "Gm7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Gm7의 5.", "finger": 1}, {"index": 6, "string": 2, "fret": 13, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 2.5, "dur": 0.5, "chord": "Gm7", "interval": "11", "interval_kr": "11도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Gm7의 11 텐션.", "finger": 4}, {"index": 7, "string": 2, "fret": 11, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 3.0, "dur": 0.5, "chord": "Gm7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Gm7의 b3.", "finger": 2}, {"index": 8, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 3.5, "dur": 0.5, "chord": "Gm7", "interval": "9", "interval_kr": "9도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Gm7의 9 텐션. 반음 하행.", "finger": 1}, {"index": 9, "string": 3, "fret": 12, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 4.0, "dur": 0.5, "chord": "Gm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Gm7의 루트.", "finger": 3}, {"index": 10, "string": 2, "fret": 11, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 4.5, "dur": 0.5, "chord": "Gm7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Gm7의 b3.", "finger": 2}, {"index": 11, "string": 1, "fret": 10, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 5.0, "dur": 0.5, "chord": "Gm7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Gm7의 5.", "finger": 1}, {"index": 12, "string": 1, "fret": 12, "note": "E5", "note_name": "E", "octave": 5, "midi": 76, "freq": 659.26, "beat": 5.5, "dur": 0.5, "chord": "Gm7", "interval": "13", "interval_kr": "13도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Gm7의 13도(E). 도리안 사운드의 핵심 컬러.", "finger": 3}, {"index": 13, "string": 1, "fret": 10, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 6.0, "dur": 0.5, "chord": "Gm7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Gm7의 5.", "finger": 1}, {"index": 14, "string": 2, "fret": 11, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 6.5, "dur": 0.5, "chord": "Gm7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Gm7의 b3.", "finger": 2}, {"index": 15, "string": 3, "fret": 12, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 7.0, "dur": 1.0, "chord": "Gm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "루트 G로 돌아와 마무리.", "finger": 3}]', 'Gm7에서 도리안 특유의 13도(E)를 살린 라인. b3(Bb)과 13도(E)가 함께 울리면 마이너인데도 밝은 색이 난다.', '마이너 코드에서 6도(13도)를 강조하는 것이 도리안의 핵심. 9도(A)도 함께 쓰면 더 열린 소리가 된다.', 1),
(37, 'dm7-dorian-vamp-line', 'Dm7 도리안 뱀파 라인', 'Dorian Vamp', 'Dm7 | Dm7', 'C Major', '중급', '5–8프렛', 96, 8.0, 'e|------------5--7--8--5--------------8--5---------|
B|---5--6--8--------------8--6--5------------------|
G|7--------------------------------7--------7------|
D|-------------------------------------------------|
A|-------------------------------------------------|
E|-------------------------------------------------|', '[{"index": 1, "string": 3, "fret": 7, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 0.0, "dur": 0.5, "chord": "Dm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Dm7의 루트.", "finger": 3}, {"index": 2, "string": 2, "fret": 5, "note": "E4", "note_name": "E", "octave": 4, "midi": 64, "freq": 329.63, "beat": 0.5, "dur": 0.5, "chord": "Dm7", "interval": "9", "interval_kr": "9도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Dm7의 9 텐션.", "finger": 1}, {"index": 3, "string": 2, "fret": 6, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 1.0, "dur": 0.5, "chord": "Dm7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Dm7의 b3. 반음 상행.", "finger": 2}, {"index": 4, "string": 2, "fret": 8, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 1.5, "dur": 0.5, "chord": "Dm7", "interval": "11", "interval_kr": "11도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Dm7의 11 텐션.", "finger": 4}, {"index": 5, "string": 1, "fret": 5, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 2.0, "dur": 0.5, "chord": "Dm7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Dm7의 5.", "finger": 1}, {"index": 6, "string": 1, "fret": 7, "note": "B4", "note_name": "B", "octave": 4, "midi": 71, "freq": 493.88, "beat": 2.5, "dur": 0.5, "chord": "Dm7", "interval": "13", "interval_kr": "13도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Dm7의 13도(B). 도리안 뱀파의 열린 소리.", "finger": 3}, {"index": 7, "string": 1, "fret": 8, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 3.0, "dur": 0.5, "chord": "Dm7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Dm7의 7도 가이드톤. 반음 상행.", "finger": 4}, {"index": 8, "string": 1, "fret": 5, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 3.5, "dur": 0.5, "chord": "Dm7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Dm7의 5.", "finger": 1}, {"index": 9, "string": 2, "fret": 8, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 4.0, "dur": 0.5, "chord": "Dm7", "interval": "11", "interval_kr": "11도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Dm7의 11 텐션.", "finger": 4}, {"index": 10, "string": 2, "fret": 6, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 4.5, "dur": 0.5, "chord": "Dm7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Dm7의 b3.", "finger": 2}, {"index": 11, "string": 2, "fret": 5, "note": "E4", "note_name": "E", "octave": 4, "midi": 64, "freq": 329.63, "beat": 5.0, "dur": 0.5, "chord": "Dm7", "interval": "9", "interval_kr": "9도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "Dm7의 9 텐션. 반음 하행.", "finger": 1}, {"index": 12, "string": 3, "fret": 7, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 5.5, "dur": 0.5, "chord": "Dm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "두 번째 마디를 준비하는 하행.", "finger": 3}, {"index": 13, "string": 1, "fret": 8, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 6.0, "dur": 0.5, "chord": "Dm7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Dm7의 7도 가이드톤.", "finger": 4}, {"index": 14, "string": 1, "fret": 5, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 6.5, "dur": 0.5, "chord": "Dm7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Dm7의 5.", "finger": 1}, {"index": 15, "string": 3, "fret": 7, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 7.0, "dur": 1.0, "chord": "Dm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Dm7의 루트.", "finger": 3}]', '''So What''처럼 Dm7이 길게 이어지는 뱀파에서 쓸 수 있는 라인. 9도(E)와 13도(B)를 오가며 두 마디를 한 호흡으로 만든다.', '뱀파에서는 같은 동기를 반복·변형하는 것이 효과적. 두 번째 마디에서 한 옥타브 위로 올려보는 것도 좋다.', 1),
(38, 'secondary-ii-v-a7b9-dm7', '세컨더리 ii–V (Em7b5–A7b9–Dm7)', 'Secondary ii-V (A7b9)', 'Em7b5 | A7b9 | Dm7', 'C Major', '고급', '6–10프렛', 116, 12.0, 'e|------6--10-6-----------9--6-----------------------------8---------------|
B|---8-----------8--------------10-8--------------------10----10-----------|
G|9-----------------9--7--------------9--6--------7--10----------10-7------|
D|------------------------------------------7--8---------------------------|
A|-------------------------------------------------------------------------|
E|-------------------------------------------------------------------------|', '[{"index": 1, "string": 3, "fret": 9, "note": "E4", "note_name": "E", "octave": 4, "midi": 64, "freq": 329.63, "beat": 0.0, "dur": 0.5, "chord": "Em7b5", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Em7b5의 루트. 세컨더리 ii-V의 ii.", "finger": 4}, {"index": 2, "string": 2, "fret": 8, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 0.5, "dur": 0.5, "chord": "Em7b5", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Em7b5의 b3.", "finger": 3}, {"index": 3, "string": 1, "fret": 6, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 1.0, "dur": 0.5, "chord": "Em7b5", "interval": "b5", "interval_kr": "b5 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "Em7b5의 b5 얼터드 텐션.", "finger": 1}, {"index": 4, "string": 1, "fret": 10, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 1.5, "dur": 0.5, "chord": "Em7b5", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Em7b5의 7도 가이드톤.", "finger": 4}, {"index": 5, "string": 1, "fret": 6, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 2.0, "dur": 0.5, "chord": "Em7b5", "interval": "b5", "interval_kr": "b5 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "Em7b5의 b5 얼터드 텐션.", "finger": 1}, {"index": 6, "string": 2, "fret": 8, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 2.5, "dur": 0.5, "chord": "Em7b5", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Em7b5의 b3.", "finger": 3}, {"index": 7, "string": 3, "fret": 9, "note": "E4", "note_name": "E", "octave": 4, "midi": 64, "freq": 329.63, "beat": 3.0, "dur": 0.5, "chord": "Em7b5", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Em7b5의 루트.", "finger": 4}, {"index": 8, "string": 3, "fret": 7, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 3.5, "dur": 0.5, "chord": "Em7b5", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Em7b5의 7도 가이드톤.", "finger": 2}, {"index": 9, "string": 1, "fret": 9, "note": "C#5", "note_name": "C#", "octave": 5, "midi": 73, "freq": 554.37, "beat": 4.0, "dur": 0.5, "chord": "A7b9", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "A7b9의 3도 C#. Dm7의 3도 F로 온음 하행하는 축.", "finger": 4}, {"index": 10, "string": 1, "fret": 6, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 4.5, "dur": 0.5, "chord": "A7b9", "interval": "b9", "interval_kr": "b9 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "A7b9의 b9(Bb). A로 반음 하행하는 세컨더리 도미넌트 텐션.", "finger": 1}, {"index": 11, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 5.0, "dur": 0.5, "chord": "A7b9", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "A7b9의 루트. 반음 하행.", "finger": 4}, {"index": 12, "string": 2, "fret": 8, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 5.5, "dur": 0.5, "chord": "A7b9", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "A7b9의 7도 가이드톤.", "finger": 3}, {"index": 13, "string": 3, "fret": 9, "note": "E4", "note_name": "E", "octave": 4, "midi": 64, "freq": 329.63, "beat": 6.0, "dur": 0.5, "chord": "A7b9", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "A7b9의 5.", "finger": 4}, {"index": 14, "string": 3, "fret": 6, "note": "C#4", "note_name": "C#", "octave": 4, "midi": 61, "freq": 277.18, "beat": 6.5, "dur": 0.5, "chord": "A7b9", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "A7b9의 3도 가이드톤.", "finger": 1}, {"index": 15, "string": 4, "fret": 7, "note": "A3", "note_name": "A", "octave": 3, "midi": 57, "freq": 220.0, "beat": 7.0, "dur": 0.5, "chord": "A7b9", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "A7b9의 루트.", "finger": 2}, {"index": 16, "string": 4, "fret": 8, "note": "Bb3", "note_name": "Bb", "octave": 3, "midi": 58, "freq": 233.08, "beat": 7.5, "dur": 0.5, "chord": "A7b9", "interval": "b9", "interval_kr": "b9 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "A7b9의 b9 얼터드 텐션. 반음 상행.", "finger": 3}, {"index": 17, "string": 3, "fret": 7, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 8.0, "dur": 0.5, "chord": "Dm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Dm7의 루트로 해결.", "finger": 2}, {"index": 18, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 8.5, "dur": 0.5, "chord": "Dm7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Dm7의 b3.", "finger": 4}, {"index": 19, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 9.0, "dur": 0.5, "chord": "Dm7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Dm7의 5.", "finger": 4}, {"index": 20, "string": 1, "fret": 8, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 9.5, "dur": 0.5, "chord": "Dm7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Dm7의 7도 가이드톤.", "finger": 3}, {"index": 21, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 10.0, "dur": 0.5, "chord": "Dm7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Dm7의 5.", "finger": 4}, {"index": 22, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 10.5, "dur": 0.5, "chord": "Dm7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Dm7의 b3.", "finger": 4}, {"index": 23, "string": 3, "fret": 7, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 11.0, "dur": 1.0, "chord": "Dm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Dm7의 루트.", "finger": 2}]', 'Dm7로 가는 세컨더리 ii-V. A7b9의 b9(Bb)과 3도(C#)가 Dm7의 5도(A)·3도(F)로 반음/온음 해결되는 라인.', '세컨더리 ii-V는 ''임시 토닉''으로 가는 진행. 목표 코드(Dm7)를 먼저 그리고 그 3도를 겨냥해 라인을 만들 것.', 1),
(39, 'ii-v-sequence-em7-a7-dm7-g7', 'ii–V 시퀀스 (Em7–A7 → Dm7–G7 → Cmaj7)', 'ii-V Sequence', 'Em7 A7 | Dm7 G7 | Cmaj7', 'C Major', '고급', '7–10프렛', 126, 10.0, 'e|------7--10-9--7--------------8--10-7-----------------8------|
B|---8--------------10-8-----10----------10-8--------8---------|
G|9-----------------------10-------------------10-9------------|
D|-------------------------------------------------------------|
A|-------------------------------------------------------------|
E|-------------------------------------------------------------|', '[{"index": 1, "string": 3, "fret": 9, "note": "E4", "note_name": "E", "octave": 4, "midi": 64, "freq": 329.63, "beat": 0.0, "dur": 0.5, "chord": "Em7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Em7의 루트.", "finger": 3}, {"index": 2, "string": 2, "fret": 8, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 0.5, "dur": 0.5, "chord": "Em7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Em7의 3도 G. 첫 번째 ii-V의 시작.", "finger": 2}, {"index": 3, "string": 1, "fret": 7, "note": "B4", "note_name": "B", "octave": 4, "midi": 71, "freq": 493.88, "beat": 1.0, "dur": 0.5, "chord": "Em7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Em7의 5.", "finger": 1}, {"index": 4, "string": 1, "fret": 10, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 1.5, "dur": 0.5, "chord": "Em7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Em7의 7도 가이드톤.", "finger": 4}, {"index": 5, "string": 1, "fret": 9, "note": "C#5", "note_name": "C#", "octave": 5, "midi": 73, "freq": 554.37, "beat": 2.0, "dur": 0.5, "chord": "A7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "A7의 3도 C#. Dm7의 7도 C로 반음 하행.", "finger": 3}, {"index": 6, "string": 1, "fret": 7, "note": "B4", "note_name": "B", "octave": 4, "midi": 71, "freq": 493.88, "beat": 2.5, "dur": 0.5, "chord": "A7", "interval": "9", "interval_kr": "9도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "A7의 9 텐션.", "finger": 1}, {"index": 7, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 3.0, "dur": 0.5, "chord": "A7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "A7의 루트.", "finger": 4}, {"index": 8, "string": 2, "fret": 8, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 3.5, "dur": 0.5, "chord": "A7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "A7의 7도 가이드톤.", "finger": 2}, {"index": 9, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 4.0, "dur": 0.5, "chord": "Dm7", "interval": "b3", "interval_kr": "단3도", "role": "chord", "intentional_chromatic": false, "comment": "Dm7의 b3.", "finger": 4}, {"index": 10, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 4.5, "dur": 0.5, "chord": "Dm7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Dm7의 5.", "finger": 4}, {"index": 11, "string": 1, "fret": 8, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 5.0, "dur": 0.5, "chord": "Dm7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Dm7의 7도 가이드톤.", "finger": 2}, {"index": 12, "string": 1, "fret": 10, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 5.5, "dur": 0.5, "chord": "Dm7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Dm7의 루트.", "finger": 4}, {"index": 13, "string": 1, "fret": 7, "note": "B4", "note_name": "B", "octave": 4, "midi": 71, "freq": 493.88, "beat": 6.0, "dur": 0.5, "chord": "G7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "G7의 3도 B. Cmaj7의 7도로 남아 해결.", "finger": 1}, {"index": 14, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 6.5, "dur": 0.5, "chord": "G7", "interval": "9", "interval_kr": "9도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "G7의 9 텐션.", "finger": 4}, {"index": 15, "string": 2, "fret": 8, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 7.0, "dur": 0.5, "chord": "G7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "G7의 루트.", "finger": 2}, {"index": 16, "string": 3, "fret": 10, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 7.5, "dur": 0.5, "chord": "G7", "interval": "b7", "interval_kr": "단7도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "G7의 7도 가이드톤.", "finger": 4}, {"index": 17, "string": 3, "fret": 9, "note": "E4", "note_name": "E", "octave": 4, "midi": 64, "freq": 329.63, "beat": 8.0, "dur": 0.5, "chord": "Cmaj7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Cmaj7의 3도 E에 착지.", "finger": 3}, {"index": 18, "string": 2, "fret": 8, "note": "G4", "note_name": "G", "octave": 4, "midi": 67, "freq": 392.0, "beat": 8.5, "dur": 0.5, "chord": "Cmaj7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Cmaj7의 5.", "finger": 2}, {"index": 19, "string": 1, "fret": 8, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 9.0, "dur": 1.0, "chord": "Cmaj7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Cmaj7의 루트.", "finger": 2}]', '두 마디 안에 ii-V를 두 번 굴리고 토닉으로 착지하는, 비밥에서 가장 흔한 2-5 시퀀스. 각 ii-V의 3도(E-C#-F-B)가 다음 코드로 이어진다.', '2박씩 빠르게 바뀌므로 3도(B·C#·F·B)만 쫓아가도 충분하다. 마지막 Cmaj7은 3도 E를 길게.', 1),
(40, 'f-blues-scale-b3-to-3', 'F 블루스 스케일 b3→3 크로매틱 라인', 'Blues Scale b3 to 3', 'F7 | Bb7', 'F Major', '초중급', '6–10프렛', 112, 8.0, 'e|---------8--6-----------6--9--10-----------------|
B|6--9--10-------10-9--6-----------6---------------|
G|------------------------------------7--6---------|
D|------------------------------------------8------|
A|---------------------------------------------8---|
E|-------------------------------------------------|', '[{"index": 1, "string": 2, "fret": 6, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 0.0, "dur": 0.5, "chord": "F7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "F7의 루트.", "finger": 1}, {"index": 2, "string": 2, "fret": 9, "note": "Ab4", "note_name": "Ab", "octave": 4, "midi": 68, "freq": 415.3, "beat": 0.5, "dur": 0.5, "chord": "F7", "interval": "#9", "interval_kr": "#9 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "블루스 스케일의 b3(Ab). 3도 A로 반음 상행하는 블루 노트.", "finger": 4}, {"index": 3, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 1.0, "dur": 0.5, "chord": "F7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "F7의 3도 A. b3에서 반음 올라와 착지.", "finger": 4}, {"index": 4, "string": 1, "fret": 8, "note": "C5", "note_name": "C", "octave": 5, "midi": 72, "freq": 523.25, "beat": 1.5, "dur": 0.5, "chord": "F7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "F7의 5.", "finger": 3}, {"index": 5, "string": 1, "fret": 6, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 2.0, "dur": 0.5, "chord": "F7", "interval": "11", "interval_kr": "11도 (텐션)", "role": "tension", "intentional_chromatic": false, "comment": "F7의 11 텐션.", "finger": 1}, {"index": 6, "string": 2, "fret": 10, "note": "A4", "note_name": "A", "octave": 4, "midi": 69, "freq": 440.0, "beat": 2.5, "dur": 0.5, "chord": "F7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "F7의 3도 가이드톤. 반음 하행.", "finger": 4}, {"index": 7, "string": 2, "fret": 9, "note": "Ab4", "note_name": "Ab", "octave": 4, "midi": 68, "freq": 415.3, "beat": 3.0, "dur": 0.5, "chord": "F7", "interval": "#9", "interval_kr": "#9 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "F7의 #9 얼터드 텐션. 반음 하행.", "finger": 4}, {"index": 8, "string": 2, "fret": 6, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 3.5, "dur": 0.5, "chord": "F7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "F7의 루트.", "finger": 1}, {"index": 9, "string": 1, "fret": 6, "note": "Bb4", "note_name": "Bb", "octave": 4, "midi": 70, "freq": 466.16, "beat": 4.0, "dur": 0.5, "chord": "Bb7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Bb7의 루트.", "finger": 1}, {"index": 10, "string": 1, "fret": 9, "note": "Db5", "note_name": "Db", "octave": 5, "midi": 73, "freq": 554.37, "beat": 4.5, "dur": 0.5, "chord": "Bb7", "interval": "#9", "interval_kr": "#9 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "Bb7의 b3(Db). D로 반음 상행하는 같은 어법.", "finger": 4}, {"index": 11, "string": 1, "fret": 10, "note": "D5", "note_name": "D", "octave": 5, "midi": 74, "freq": 587.33, "beat": 5.0, "dur": 0.5, "chord": "Bb7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Bb7의 3도 D. 다음 F7로 돌아가는 준비.", "finger": 4}, {"index": 12, "string": 2, "fret": 6, "note": "F4", "note_name": "F", "octave": 4, "midi": 65, "freq": 349.23, "beat": 5.5, "dur": 0.5, "chord": "Bb7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Bb7의 5.", "finger": 1}, {"index": 13, "string": 3, "fret": 7, "note": "D4", "note_name": "D", "octave": 4, "midi": 62, "freq": 293.66, "beat": 6.0, "dur": 0.5, "chord": "Bb7", "interval": "3", "interval_kr": "장3도 (가이드톤)", "role": "guide", "intentional_chromatic": false, "comment": "Bb7의 3도 가이드톤.", "finger": 2}, {"index": 14, "string": 3, "fret": 6, "note": "Db4", "note_name": "Db", "octave": 4, "midi": 61, "freq": 277.18, "beat": 6.5, "dur": 0.5, "chord": "Bb7", "interval": "#9", "interval_kr": "#9 (얼터드)", "role": "altered", "intentional_chromatic": false, "comment": "Bb7의 #9 얼터드 텐션. 반음 하행.", "finger": 1}, {"index": 15, "string": 4, "fret": 8, "note": "Bb3", "note_name": "Bb", "octave": 3, "midi": 58, "freq": 233.08, "beat": 7.0, "dur": 0.5, "chord": "Bb7", "interval": "R", "interval_kr": "루트", "role": "root", "intentional_chromatic": false, "comment": "Bb7의 루트.", "finger": 3}, {"index": 16, "string": 5, "fret": 8, "note": "F3", "note_name": "F", "octave": 3, "midi": 53, "freq": 174.61, "beat": 7.5, "dur": 0.5, "chord": "Bb7", "interval": "5", "interval_kr": "완전5도", "role": "chord", "intentional_chromatic": false, "comment": "Bb7의 5.", "finger": 3}]', 'F 블루스 스케일(F Ab A Bb C)의 b3(Ab)→3(A) 반음 움직임을 앞세운 라인. Bb7에서는 Db→D로 같은 어법을 옮긴다.', 'b3→3은 블루스의 ''웃는 소리''. 두 음을 붙여 빠르게 지나가되 3도(A)에 착지해 코드감을 유지할 것.', 1)
ON DUPLICATE KEY UPDATE
  slug = VALUES(slug), title = VALUES(title), pattern = VALUES(pattern),
  progression = VALUES(progression), key_center = VALUES(key_center),
  difficulty = VALUES(difficulty), position_desc = VALUES(position_desc),
  tempo_bpm = VALUES(tempo_bpm), beats = VALUES(beats), tab_text = VALUES(tab_text),
  notes_json = VALUES(notes_json), description = VALUES(description), tips = VALUES(tips),
  is_seed = 1;

-- 새 릭의 마디 연결만 다시 만든다 (기존 릭 1~18 연결은 그대로) ----------
DELETE FROM measure_licks WHERE lick_id >= 19;

INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 2, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 2);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 6, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 6);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 7, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 7);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 9, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 9);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 17, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 17);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 18, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 18);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 19, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 19);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 20, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 20);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 21, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 21);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 22, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 22);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 23, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 23);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 27, 30, 'Mixolydian Bebop Dominant' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 27);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 36, 27, 'Dominant 7th Altered' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 36);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10101, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10101);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10102, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10102);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10102, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10102);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10103, 28, 'Lydian Dominant 7#11' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10103);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10103, 36, 'm7 Solo Line (Dorian)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10103);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10105, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10105);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10105, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10105);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10106, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10106);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10108, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10108);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10109, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10109);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10109, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10109);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10110, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10110);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10113, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10113);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10113, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10113);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10114, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10114);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10115, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10115);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10117, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10117);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10120, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10120);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10122, 40, 'Blues Scale b3 to 3' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10122);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10123, 36, 'm7 Solo Line (Dorian)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10123);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10124, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10124);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10125, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10125);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10127, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10127);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10129, 27, 'Dominant 7th Altered' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10129);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10130, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10130);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10201, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10201);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10201, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10201);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10202, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10202);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10202, 27, 'Dominant 7th Altered' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10202);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10203, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10203);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10204, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10204);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10204, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10204);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10205, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10205);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10205, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10205);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10206, 27, 'Dominant 7th Altered' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10206);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10206, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10206);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10213, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10213);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10213, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10213);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10214, 27, 'Dominant 7th Altered' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10214);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10216, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10216);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10301, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10301);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10301, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10301);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10302, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10302);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10303, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10303);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10304, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10304);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10305, 29, 'Whole Tone Dominant 7#5' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10305);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10306, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10306);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10307, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10307);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10307, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10307);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10309, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10309);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10309, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10309);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10310, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10310);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10311, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10311);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10312, 29, 'Whole Tone Dominant 7#5' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10312);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10313, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10313);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10314, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10314);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10316, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10316);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10316, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10316);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10317, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10317);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10318, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10318);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10319, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10319);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10320, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10320);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10321, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10321);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10322, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10322);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10323, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10323);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10324, 29, 'Whole Tone Dominant 7#5' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10324);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10324, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10324);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10325, 27, 'Dominant 7th Altered' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10325);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10326, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10326);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10328, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10328);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10329, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10329);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10330, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10330);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10331, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10331);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10332, 27, 'Dominant 7th Altered' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10332);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10401, 28, 'Lydian Dominant 7#11' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10401);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10402, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10402);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10403, 28, 'Lydian Dominant 7#11' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10403);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10404, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10404);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10405, 28, 'Lydian Dominant 7#11' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10405);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10406, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10406);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10407, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10407);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10408, 28, 'Lydian Dominant 7#11' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10408);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10411, 30, 'Mixolydian Bebop Dominant' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10411);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10413, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10413);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10413, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10413);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10414, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10414);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10415, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10415);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10420, 28, 'Lydian Dominant 7#11' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10420);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10422, 40, 'Blues Scale b3 to 3' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10422);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10431, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10431);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10502, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10502);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10502, 36, 'm7 Solo Line (Dorian)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10502);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10503, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10503);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10503, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10503);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10504, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10504);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10505, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10505);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10507, 28, 'Lydian Dominant 7#11' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10507);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10507, 30, 'Mixolydian Bebop Dominant' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10507);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10508, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10508);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10509, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10509);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10509, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10509);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10510, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10510);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10510, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10510);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10512, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10512);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10515, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10515);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10516, 36, 'm7 Solo Line (Dorian)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10516);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10518, 27, 'Dominant 7th Altered' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10518);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10520, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10520);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10521, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10521);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10525, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10525);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10526, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10526);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10527, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10527);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10527, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10527);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10528, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10528);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10530, 36, 'm7 Solo Line (Dorian)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10530);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10532, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10532);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10601, 28, 'Lydian Dominant 7#11' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10601);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10602, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10602);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10603, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10603);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10604, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10604);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10605, 28, 'Lydian Dominant 7#11' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10605);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10605, 30, 'Mixolydian Bebop Dominant' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10605);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10607, 28, 'Lydian Dominant 7#11' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10607);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10609, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10609);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10610, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10610);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10611, 28, 'Lydian Dominant 7#11' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10611);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10611, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10611);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10612, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10612);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10613, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10613);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10615, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10615);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10618, 36, 'm7 Solo Line (Dorian)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10618);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10619, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10619);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10619, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10619);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10622, 40, 'Blues Scale b3 to 3' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10622);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10624, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10624);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10625, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10625);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10626, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10626);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10630, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10630);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10701, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10701);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10701, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10701);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10702, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10702);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10702, 27, 'Dominant 7th Altered' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10702);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10703, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10703);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10708, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10708);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10709, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10709);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10709, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10709);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10711, 27, 'Dominant 7th Altered' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10711);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10712, 29, 'Whole Tone Dominant 7#5' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10712);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10801, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10801);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10802, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10802);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10802, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10802);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10803, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10803);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10803, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10803);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10804, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10804);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10804, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10804);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10805, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10805);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10805, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10805);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10807, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10807);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10809, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10809);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10809, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10809);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10810, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10810);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10811, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10811);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10811, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10811);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10812, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10812);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10812, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10812);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10813, 29, 'Whole Tone Dominant 7#5' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10813);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10815, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10815);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10816, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10816);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10817, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10817);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10817, 36, 'm7 Solo Line (Dorian)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10817);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10818, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10818);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10819, 29, 'Whole Tone Dominant 7#5' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10819);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10819, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10819);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10820, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10820);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10822, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10822);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10823, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10823);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10824, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10824);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10825, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10825);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10826, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10826);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10827, 27, 'Dominant 7th Altered' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10827);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10828, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10828);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10829, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10829);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10832, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10832);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10901, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10901);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10902, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10902);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10903, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10903);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10903, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10903);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10904, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10904);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10904, 40, 'Blues Scale b3 to 3' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10904);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10905, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10905);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10905, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10905);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10906, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10906);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10907, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10907);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10907, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10907);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10908, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10908);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10908, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10908);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10910, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10910);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10910, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10910);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10911, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10911);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10912, 40, 'Blues Scale b3 to 3' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10912);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10912, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10912);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10914, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10914);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10914, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10914);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10915, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10915);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10915, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10915);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10916, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10916);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10916, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10916);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10917, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10917);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10917, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10917);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10920, 30, 'Mixolydian Bebop Dominant' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10920);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10920, 36, 'm7 Solo Line (Dorian)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10920);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10924, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10924);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10924, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10924);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10925, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10925);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10926, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10926);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10926, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10926);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10927, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10927);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10928, 40, 'Blues Scale b3 to 3' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10928);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10928, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10928);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 10930, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 10930);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11001, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11001);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11001, 36, 'm7 Solo Line (Dorian)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11001);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11002, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11002);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11003, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11003);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11003, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11003);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11004, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11004);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11005, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11005);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11006, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11006);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11007, 28, 'Lydian Dominant 7#11' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11007);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11008, 36, 'm7 Solo Line (Dorian)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11008);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11009, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11009);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11010, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11010);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11011, 36, 'm7 Solo Line (Dorian)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11011);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11016, 36, 'm7 Solo Line (Dorian)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11016);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11018, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11018);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11020, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11020);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11021, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11021);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11023, 40, 'Blues Scale b3 to 3' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11023);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11024, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11024);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11025, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11025);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11026, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11026);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11027, 36, 'm7 Solo Line (Dorian)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11027);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11028, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11028);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11032, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11032);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11101, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11101);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11101, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11101);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11102, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11102);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11102, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11102);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11103, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11103);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11103, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11103);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11104, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11104);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11104, 36, 'm7 Solo Line (Dorian)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11104);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11105, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11105);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11105, 40, 'Blues Scale b3 to 3' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11105);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11106, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11106);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11106, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11106);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11107, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11107);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11108, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11108);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11108, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11108);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11109, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11109);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11109, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11109);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11110, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11110);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11111, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11111);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11114, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11114);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11114, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11114);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11115, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11115);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11117, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11117);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11122, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11122);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11124, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11124);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11126, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11126);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11126, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11126);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11127, 29, 'Whole Tone Dominant 7#5' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11127);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11128, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11128);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11201, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11201);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11201, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11201);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11202, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11202);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11202, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11202);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11203, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11203);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11203, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11203);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11204, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11204);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11204, 36, 'm7 Solo Line (Dorian)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11204);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11205, 40, 'Blues Scale b3 to 3' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11205);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11209, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11209);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11212, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11212);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11213, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11213);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11214, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11214);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11215, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11215);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11216, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11216);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11216, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11216);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11217, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11217);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11217, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11217);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11223, 30, 'Mixolydian Bebop Dominant' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11223);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11225, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11225);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11226, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11226);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11228, 40, 'Blues Scale b3 to 3' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11228);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11229, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11229);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11230, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11230);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11230, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11230);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11231, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11231);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11231, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11231);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11232, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11232);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11306, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11306);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11307, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11307);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11308, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11308);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11308, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11308);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11311, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11311);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11312, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11312);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11313, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11313);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11315, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11315);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11316, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11316);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11317, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11317);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11319, 36, 'm7 Solo Line (Dorian)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11319);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11322, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11322);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11325, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11325);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11327, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11327);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11328, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11328);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11413, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11413);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11413, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11413);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11414, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11414);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11415, 30, 'Mixolydian Bebop Dominant' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11415);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11417, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11417);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11418, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11418);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11418, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11418);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11419, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11419);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11422, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11422);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11422, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11422);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11423, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11423);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11423, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11423);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11424, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11424);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11424, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11424);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11427, 29, 'Whole Tone Dominant 7#5' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11427);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11436, 30, 'Mixolydian Bebop Dominant' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11436);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11501, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11501);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11501, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11501);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11502, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11502);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11503, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11503);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11503, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11503);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11504, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11504);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11504, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11504);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11505, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11505);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11505, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11505);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11506, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11506);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11506, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11506);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11507, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11507);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11507, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11507);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11508, 40, 'Blues Scale b3 to 3' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11508);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11508, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11508);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11509, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11509);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11509, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11509);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11510, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11510);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11511, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11511);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11512, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11512);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11513, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11513);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11513, 36, 'm7 Solo Line (Dorian)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11513);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11514, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11514);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11516, 40, 'Blues Scale b3 to 3' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11516);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11516, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11516);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11518, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11518);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11519, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11519);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11522, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11522);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11523, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11523);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11524, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11524);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11524, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11524);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11525, 29, 'Whole Tone Dominant 7#5' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11525);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11530, 36, 'm7 Solo Line (Dorian)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11530);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11532, 29, 'Whole Tone Dominant 7#5' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11532);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11601, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11601);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11602, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11602);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11603, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11603);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11604, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11604);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11604, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11604);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11605, 29, 'Whole Tone Dominant 7#5' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11605);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11606, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11606);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11606, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11606);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11607, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11607);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11608, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11608);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11608, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11608);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11610, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11610);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11612, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11612);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11614, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11614);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11615, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11615);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11616, 29, 'Whole Tone Dominant 7#5' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11616);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11617, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11617);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11619, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11619);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11620, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11620);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11620, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11620);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11621, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11621);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11622, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11622);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11623, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11623);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11624, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11624);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11625, 27, 'Dominant 7th Altered' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11625);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11626, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11626);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11628, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11628);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11630, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11630);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11630, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11630);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11631, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11631);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11632, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11632);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11701, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11701);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11701, 36, 'm7 Solo Line (Dorian)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11701);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11706, 30, 'Mixolydian Bebop Dominant' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11706);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11707, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11707);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11708, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11708);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11708, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11708);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11709, 40, 'Blues Scale b3 to 3' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11709);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11711, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11711);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11801, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11801);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11801, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11801);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11802, 40, 'Blues Scale b3 to 3' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11802);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11802, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11802);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11803, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11803);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11803, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11803);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11804, 40, 'Blues Scale b3 to 3' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11804);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11804, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11804);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11805, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11805);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11806, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11806);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11806, 40, 'Blues Scale b3 to 3' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11806);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11807, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11807);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11807, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11807);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11808, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11808);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11808, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11808);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11810, 40, 'Blues Scale b3 to 3' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11810);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11811, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11811);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11901, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11901);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11901, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11901);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11902, 40, 'Blues Scale b3 to 3' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11902);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11902, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11902);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11903, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11903);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11903, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11903);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11904, 40, 'Blues Scale b3 to 3' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11904);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11904, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11904);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11905, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11905);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11906, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11906);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11906, 40, 'Blues Scale b3 to 3' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11906);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11907, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11907);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11907, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11907);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11908, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11908);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11908, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11908);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11910, 40, 'Blues Scale b3 to 3' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11910);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 11911, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 11911);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12001, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12001);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12002, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12002);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12003, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12003);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12004, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12004);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12004, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12004);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12005, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12005);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12006, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12006);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12007, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12007);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12008, 29, 'Whole Tone Dominant 7#5' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12008);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12009, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12009);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12010, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12010);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12010, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12010);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12012, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12012);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12012, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12012);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12013, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12013);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12014, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12014);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12015, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12015);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12016, 29, 'Whole Tone Dominant 7#5' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12016);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12016, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12016);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12017, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12017);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12018, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12018);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12019, 27, 'Dominant 7th Altered' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12019);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12020, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12020);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12022, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12022);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12023, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12023);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12024, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12024);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12025, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12025);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12026, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12026);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12027, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12027);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12029, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12029);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12029, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12029);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12031, 27, 'Dominant 7th Altered' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12031);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12032, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12032);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12101, 28, 'Lydian Dominant 7#11' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12101);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12102, 28, 'Lydian Dominant 7#11' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12102);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12102, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12102);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12104, 28, 'Lydian Dominant 7#11' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12104);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12104, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12104);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12105, 28, 'Lydian Dominant 7#11' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12105);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12106, 30, 'Mixolydian Bebop Dominant' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12106);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12113, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12113);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12116, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12116);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12117, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12117);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12123, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12123);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12124, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12124);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12125, 28, 'Lydian Dominant 7#11' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12125);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12129, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12129);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12130, 28, 'Lydian Dominant 7#11' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12130);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12202, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12202);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12203, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12203);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12206, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12206);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12214, 30, 'Mixolydian Bebop Dominant' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12214);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12216, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12216);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12304, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12304);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12305, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12305);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12306, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12306);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12307, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12307);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12308, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12308);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12312, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12312);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12313, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12313);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12314, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12314);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12315, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12315);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12316, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12316);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12318, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12318);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12319, 28, 'Lydian Dominant 7#11' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12319);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12321, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12321);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12322, 28, 'Lydian Dominant 7#11' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12322);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12327, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12327);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12328, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12328);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12329, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12329);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12330, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12330);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12331, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12331);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12404, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12404);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12405, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12405);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12406, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12406);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12407, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12407);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12408, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12408);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12412, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12412);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12413, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12413);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12414, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12414);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12415, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12415);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12416, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12416);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12418, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12418);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12419, 28, 'Lydian Dominant 7#11' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12419);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12421, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12421);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12422, 28, 'Lydian Dominant 7#11' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12422);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12427, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12427);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12428, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12428);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12429, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12429);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12430, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12430);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12431, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12431);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12502, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12502);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12503, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12503);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12504, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12504);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12505, 28, 'Lydian Dominant 7#11' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12505);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12506, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12506);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12507, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12507);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12508, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12508);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12509, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12509);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12512, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12512);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12513, 28, 'Lydian Dominant 7#11' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12513);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12513, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12513);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12514, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12514);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12515, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12515);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12606, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12606);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12607, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12607);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12608, 28, 'Lydian Dominant 7#11' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12608);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12610, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12610);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12614, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12614);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12703, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12703);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12707, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12707);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12707, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12707);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12714, 30, 'Mixolydian Bebop Dominant' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12714);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12719, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12719);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12720, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12720);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12730, 30, 'Mixolydian Bebop Dominant' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12730);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12801, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12801);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12801, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12801);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12802, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12802);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12802, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12802);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12803, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12803);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12803, 40, 'Blues Scale b3 to 3' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12803);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12804, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12804);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12804, 36, 'm7 Solo Line (Dorian)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12804);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12808, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12808);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12808, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12808);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12809, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12809);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12809, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12809);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12810, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12810);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12810, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12810);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12813, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12813);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12821, 29, 'Whole Tone Dominant 7#5' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12821);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12822, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12822);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12823, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12823);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12824, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12824);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12826, 29, 'Whole Tone Dominant 7#5' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12826);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12829, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12829);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12830, 36, 'm7 Solo Line (Dorian)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12830);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12831, 40, 'Blues Scale b3 to 3' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12831);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12902, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12902);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12903, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12903);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12903, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12903);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12904, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12904);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12904, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12904);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12905, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12905);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12906, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12906);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12907, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12907);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12907, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12907);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12908, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12908);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12911, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12911);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12912, 36, 'm7 Solo Line (Dorian)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12912);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12913, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12913);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12914, 29, 'Whole Tone Dominant 7#5' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12914);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12915, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12915);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12916, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12916);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12917, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12917);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12918, 28, 'Lydian Dominant 7#11' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12918);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12918, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12918);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12920, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12920);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12921, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12921);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12922, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12922);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12927, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12927);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12927, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12927);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12929, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12929);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12930, 29, 'Whole Tone Dominant 7#5' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12930);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 12931, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 12931);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13012, 30, 'Mixolydian Bebop Dominant' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13012);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13014, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13014);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13015, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13015);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13016, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13016);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13017, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13017);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13021, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13021);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13022, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13022);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13029, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13029);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13105, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13105);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13106, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13106);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13106, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13106);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13107, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13107);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13107, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13107);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13108, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13108);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13109, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13109);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13110, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13110);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13112, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13112);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13117, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13117);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13117, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13117);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13118, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13118);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13118, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13118);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13119, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13119);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13119, 40, 'Blues Scale b3 to 3' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13119);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13120, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13120);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13120, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13120);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13122, 29, 'Whole Tone Dominant 7#5' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13122);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13126, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13126);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13128, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13128);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13129, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13129);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13130, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13130);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13132, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13132);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13201, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13201);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13201, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13201);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13202, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13202);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13202, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13202);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13203, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13203);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13204, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13204);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13204, 40, 'Blues Scale b3 to 3' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13204);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13205, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13205);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13205, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13205);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13206, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13206);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13206, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13206);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13207, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13207);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13207, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13207);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13208, 35, 'Maj7 Solo Line in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13208);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13210, 40, 'Blues Scale b3 to 3' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13210);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13210, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13210);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13212, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13212);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13212, 40, 'Blues Scale b3 to 3' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13212);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13214, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13214);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13214, 36, 'm7 Solo Line (Dorian)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13214);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13215, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13215);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13216, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13216);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13217, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13217);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13218, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13218);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13219, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13219);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13220, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13220);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13226, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13226);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13227, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13227);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13228, 29, 'Whole Tone Dominant 7#5' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13228);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13231, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13231);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13231, 22, 'ii-V-I Guide Tone Arpeggio in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13231);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13232, 29, 'Whole Tone Dominant 7#5' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13232);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13301, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13301);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13302, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13302);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13303, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13303);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13304, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13304);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13305, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13305);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13306, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13306);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13307, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13307);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13308, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13308);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13309, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13309);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13310, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13310);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13310, 21, 'Octave Line Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13310);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13311, 36, 'm7 Solo Line (Dorian)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13311);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13313, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13313);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13315, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13315);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13318, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13318);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13319, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13319);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13320, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13320);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13321, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13321);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13323, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13323);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13325, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13325);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13325, 33, 'Jazz Blues in F' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13325);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13326, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13326);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13327, 36, 'm7 Solo Line (Dorian)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13327);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13328, 36, 'm7 Solo Line (Dorian)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13328);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13332, 31, 'Tritone Substitution ii-V-I' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13332);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13401, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13401);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13401, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13401);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13402, 27, 'Dominant 7th Altered' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13402);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13402, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13402);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13405, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13405);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13406, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13406);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13406, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13406);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13407, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13407);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13407, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13407);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13408, 27, 'Dominant 7th Altered' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13408);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13412, 19, 'ii-V-I Bebop Enclosure in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13412);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13414, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13414);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13414, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13414);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13415, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13415);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13415, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13415);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13416, 34, 'Blues Minor Pentatonic in Cm' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13416);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13417, 23, 'ii-V-I Chromatic Approach in Eb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13417);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13418, 28, 'Lydian Dominant 7#11' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13418);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13419, 28, 'Lydian Dominant 7#11' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13419);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13419, 30, 'Mixolydian Bebop Dominant' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13419);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13421, 24, 'Minor ii-V-i Harmonic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13421);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13421, 26, 'Minor ii-V-i Diminished' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13421);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13422, 27, 'Dominant 7th Altered' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13422);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13423, 20, 'ii-V-I Zone Run in Bb' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13423);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13424, 29, 'Whole Tone Dominant 7#5' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13424);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13425, 32, 'Turnaround I-vi-ii-V in C' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13425);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13426, 37, 'Dorian Vamp' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13426);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13427, 38, 'Secondary ii-V (A7b9)' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13427);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13428, 39, 'ii-V Sequence' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13428);
INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
SELECT 13431, 25, 'Minor ii-V-i Melodic Minor' FROM DUAL
WHERE EXISTS (SELECT 1 FROM measures WHERE id = 13431);

SELECT CONCAT('릭 ', COUNT(*), '종 준비 완료') AS message FROM licks WHERE is_seed = 1;
