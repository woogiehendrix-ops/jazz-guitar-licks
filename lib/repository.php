<?php
/**
 * DB 접근 계층 (PDO / MySQL)
 */

declare(strict_types=1);

require_once __DIR__ . '/theory.php';
require_once __DIR__ . '/../config/db.php';

/* ---------------------------------------------------------------------
 * 곡 (songs)
 * ------------------------------------------------------------------- */
function jga_songs_list(): array
{
    $sql = 'SELECT s.*, (SELECT COUNT(*) FROM measures m WHERE m.song_id = s.id) AS measure_count,
                   (SELECT COUNT(*) FROM sections c WHERE c.song_id = s.id) AS section_count
            FROM songs s ORDER BY s.is_seed DESC, s.id ASC';
    return jga_db()->query($sql)->fetchAll();
}

function jga_song_get(int $id): ?array
{
    $st = jga_db()->prepare('SELECT * FROM songs WHERE id = ?');
    $st->execute([$id]);
    $row = $st->fetch();
    return $row ?: null;
}

function jga_song_full(int $id): ?array
{
    $song = jga_song_get($id);
    if (!$song) {
        return null;
    }
    $st = jga_db()->prepare('SELECT * FROM sections WHERE song_id = ? ORDER BY sort_order ASC, start_measure ASC');
    $st->execute([$id]);
    $sections = $st->fetchAll();

    $st = jga_db()->prepare('SELECT * FROM measures WHERE song_id = ? ORDER BY measure_no ASC');
    $st->execute([$id]);
    $measures = $st->fetchAll();

    $chordSt = jga_db()->prepare('SELECT * FROM chords WHERE measure_id = ? ORDER BY beat ASC, id ASC');
    $lickSt = jga_db()->prepare('SELECT l.id, l.title, l.pattern, l.difficulty, ml.note
                                 FROM measure_licks ml JOIN licks l ON l.id = ml.lick_id
                                 WHERE ml.measure_id = ? ORDER BY l.id ASC');
    foreach ($measures as &$m) {
        $chordSt->execute([$m['id']]);
        $rows = $chordSt->fetchAll();
        foreach ($rows as &$c) {
            $c['beat'] = (float) $c['beat'];
            $c['beats'] = (float) $c['beats'];
            $c['guide_tones'] = $c['guide_tones'] ? array_map('trim', explode('/', $c['guide_tones'])) : [];
            $c['scale_notes'] = $c['scale_notes'] ? array_map('trim', explode(',', $c['scale_notes'])) : [];
        }
        unset($c);
        $m['chords'] = $rows;
        $m['number'] = (int) $m['measure_no'];
        $lickSt->execute([$m['id']]);
        $m['licks'] = $lickSt->fetchAll();
    }
    unset($m);

    foreach ($sections as &$s) {
        $s['start_measure'] = (int) $s['start_measure'];
        $s['end_measure'] = (int) $s['end_measure'];
    }
    unset($s);

    return ['song' => $song, 'sections' => $sections, 'measures' => $measures];
}

function jga_slugify(string $text, string $fallback = 'item'): string
{
    $slug = strtolower(trim(preg_replace('/[^a-zA-Z0-9가-힣]+/u', '-', $text), '-'));
    if ($slug === '') {
        $slug = $fallback . '-' . time();
    }
    return mb_substr($slug, 0, 96);
}

function jga_song_save(array $data, ?int $id = null): int
{
    $pdo = jga_db();
    $fields = ['slug', 'title', 'composer', 'lyricist', 'original_key', 'tempo_bpm', 'meter', 'song_form', 'difficulty', 'tags', 'description'];

    /* 수정에서는 보내지 않은 항목(작곡자·곡 형식·설명 등)을 지우지 않고 기존 값을 유지한다 */
    $existing = $id !== null ? jga_song_get($id) : null;
    $data['title'] = trim((string) ($data['title'] ?? ($existing['title'] ?? ''))) ?: '새 재즈 스탠다드';
    $data['slug'] = trim((string) ($data['slug'] ?? '')) ?: ($existing['slug'] ?? jga_slugify($data['title'], 'song'));
    $data['tempo_bpm'] = (int) ($data['tempo_bpm'] ?? ($existing['tempo_bpm'] ?? 120)) ?: 120;
    $data['meter'] = trim((string) ($data['meter'] ?? ($existing['meter'] ?? ''))) ?: '4/4';
    $data['difficulty'] = trim((string) ($data['difficulty'] ?? ($existing['difficulty'] ?? ''))) ?: '중급';

    $row = [];
    foreach ($fields as $f) {
        $row[$f] = $data[$f] ?? ($existing[$f] ?? null);
    }

    if ($id === null) {
        $cols = implode(', ', $fields);
        $marks = implode(', ', array_fill(0, count($fields), '?'));
        $st = $pdo->prepare("INSERT INTO songs ($cols, is_seed) VALUES ($marks, 0)");
        $st->execute(array_values($row));
        $id = (int) $pdo->lastInsertId();
    } else {
        $sets = implode(', ', array_map(fn($f) => "$f = ?", $fields));
        $st = $pdo->prepare("UPDATE songs SET $sets WHERE id = ?");
        $st->execute(array_merge(array_values($row), [$id]));
    }

    if (!empty($data['chart_text'])) {
        jga_song_replace_chart($id, (string) $data['chart_text']);
    }
    return $id;
}

/** 리드시트 텍스트로 마디/코드를 다시 채운다 */
function jga_song_replace_chart(int $songId, string $chartText): array
{
    $pdo = jga_db();
    $parsed = jga_parse_chart($chartText);
    $pdo->beginTransaction();
    try {
        $pdo->prepare('DELETE FROM chords WHERE measure_id IN (SELECT id FROM measures WHERE song_id = ?)')->execute([$songId]);
        $pdo->prepare('DELETE FROM measure_licks WHERE measure_id IN (SELECT id FROM measures WHERE song_id = ?)')->execute([$songId]);
        $pdo->prepare('DELETE FROM measures WHERE song_id = ?')->execute([$songId]);
        $pdo->prepare('DELETE FROM sections WHERE song_id = ?')->execute([$songId]);

        $secSt = $pdo->prepare('INSERT INTO sections (song_id, code, label, start_measure, end_measure, key_center, note, sort_order) VALUES (?,?,?,?,?,?,?,?)');
        $mSt = $pdo->prepare('INSERT INTO measures (song_id, measure_no, section_code, key_center, chords_text, analysis, voicing_hint) VALUES (?,?,?,?,?,?,?)');
        $cSt = $pdo->prepare('INSERT INTO chords (measure_id, beat, beats, symbol, root, quality, bass, roman, function_label, scale_name, scale_alt, guide_tones, scale_notes) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?)');

        $order = 1;
        foreach ($parsed as $sec) {
            $secSt->execute([$songId, $sec['code'], $sec['label'], $sec['start'], $sec['end'], $sec['key_center'], null, $order++]);
            foreach ($sec['measures'] as $m) {
                $mSt->execute([$songId, $m['number'], $m['section'], $m['key_center'], $m['chords_text'], $m['analysis'] ?? '', $m['voicing_hint'] ?? '']);
                $mid = (int) $pdo->lastInsertId();
                foreach ($m['chords'] as $c) {
                    $cSt->execute([
                        $mid, $c['beat'], $c['beats'], $c['symbol'], $c['root'], $c['quality'], $c['bass'] ?? null,
                        $c['roman'] ?? '', $c['function_label'] ?? '', $c['scale'] ?? '', $c['scale_alt'] ?? '',
                        implode(' / ', $c['guide_tones'] ?? []), implode(', ', $c['scale_notes'] ?? []),
                    ]);
                }
            }
        }
        $pdo->commit();
    } catch (Throwable $e) {
        $pdo->rollBack();
        throw $e;
    }
    return $parsed;
}

function jga_song_delete(int $id): bool
{
    $st = jga_db()->prepare('DELETE FROM songs WHERE id = ?');
    return $st->execute([$id]);
}

/* ---------------------------------------------------------------------
 * 마디 (measures)
 * ------------------------------------------------------------------- */
function jga_measures_by_song(int $songId): array
{
    $st = jga_db()->prepare('SELECT * FROM measures WHERE song_id = ? ORDER BY measure_no ASC');
    $st->execute([$songId]);
    $measures = $st->fetchAll();
    $chordSt = jga_db()->prepare('SELECT * FROM chords WHERE measure_id = ? ORDER BY beat ASC, id ASC');
    $lickSt = jga_db()->prepare('SELECT l.id, l.title, l.pattern, l.difficulty, ml.note FROM measure_licks ml JOIN licks l ON l.id = ml.lick_id WHERE ml.measure_id = ? ORDER BY l.id');
    foreach ($measures as &$m) {
        $chordSt->execute([$m['id']]);
        $rows = $chordSt->fetchAll();
        foreach ($rows as &$c) {
            $c['beat'] = (float) $c['beat'];
            $c['beats'] = (float) $c['beats'];
            $c['guide_tones'] = $c['guide_tones'] ? array_map('trim', explode('/', $c['guide_tones'])) : [];
            $c['scale_notes'] = $c['scale_notes'] ? array_map('trim', explode(',', $c['scale_notes'])) : [];
        }
        unset($c);
        $m['chords'] = $rows;
        $m['number'] = (int) $m['measure_no'];
        $lickSt->execute([$m['id']]);
        $m['licks'] = $lickSt->fetchAll();
    }
    unset($m);
    return $measures;
}

function jga_measure_get(int $measureId): ?array
{
    $st = jga_db()->prepare('SELECT * FROM measures WHERE id = ?');
    $st->execute([$measureId]);
    $m = $st->fetch();
    if (!$m) {
        return null;
    }
    $chordSt = jga_db()->prepare('SELECT * FROM chords WHERE measure_id = ? ORDER BY beat ASC, id ASC');
    $chordSt->execute([$measureId]);
    $m['chords'] = $chordSt->fetchAll();
    $lickSt = jga_db()->prepare('SELECT l.* FROM measure_licks ml JOIN licks l ON l.id = ml.lick_id WHERE ml.measure_id = ?');
    $lickSt->execute([$measureId]);
    $m['licks'] = $lickSt->fetchAll();
    return $m;
}

/* ---------------------------------------------------------------------
 * 릭 (licks)
 * ------------------------------------------------------------------- */
function jga_licks_list(?string $q = null, ?string $pattern = null, ?string $difficulty = null): array
{
    $sql = 'SELECT id, slug, title, pattern, progression, key_center, difficulty, position_desc, tempo_bpm, beats, description, tips, is_seed, tab_text FROM licks WHERE 1=1';
    $args = [];
    if ($q) {
        $sql .= ' AND (title LIKE ? OR pattern LIKE ? OR progression LIKE ? OR key_center LIKE ?)';
        $like = '%' . $q . '%';
        array_push($args, $like, $like, $like, $like);
    }
    if ($pattern) {
        $sql .= ' AND pattern LIKE ?';
        $args[] = '%' . $pattern . '%';
    }
    if ($difficulty) {
        $sql .= ' AND difficulty = ?';
        $args[] = $difficulty;
    }
    $sql .= ' ORDER BY is_seed DESC, id ASC';
    $st = jga_db()->prepare($sql);
    $st->execute($args);
    return $st->fetchAll();
}

function jga_lick_get(int $id): ?array
{
    $st = jga_db()->prepare('SELECT * FROM licks WHERE id = ?');
    $st->execute([$id]);
    $row = $st->fetch();
    if (!$row) {
        return null;
    }
    $row['notes'] = $row['notes_json'] ? json_decode($row['notes_json'], true) : [];
    $row['measures'] = jga_lick_measures($id);
    unset($row['notes_json']);
    return $row;
}

function jga_lick_measures(int $lickId): array
{
    $st = jga_db()->prepare('SELECT m.measure_no, m.song_id, s.title FROM measure_licks ml JOIN measures m ON m.id = ml.measure_id JOIN songs s ON s.id = m.song_id WHERE ml.lick_id = ? ORDER BY m.song_id, m.measure_no');
    $st->execute([$lickId]);
    return $st->fetchAll();
}

function jga_lick_save(array $data, ?int $id = null): int
{
    $pdo = jga_db();
    $data['title'] = trim((string) ($data['title'] ?? '')) ?: '새 릭';
    $data['difficulty'] = trim((string) ($data['difficulty'] ?? '')) ?: '중급';
    $notes = $data['notes'] ?? [];
    if (is_string($notes)) {
        $decoded = json_decode($notes, true);
        $notes = is_array($decoded) ? $decoded : [];
    }
    $notesJson = json_encode($notes, JSON_UNESCAPED_UNICODE);
    $slug = $data['slug'] ?? jga_slugify($data['title'], 'lick');

    $fields = ['slug', 'title', 'pattern', 'progression', 'key_center', 'difficulty', 'position_desc', 'tempo_bpm', 'beats', 'tab_text', 'notes_json', 'description', 'tips'];
    $values = [
        $slug,
        $data['title'],
        $data['pattern'] ?? '',
        $data['progression'] ?? '',
        $data['key_center'] ?? '',
        $data['difficulty'] ?? '중급',
        $data['position_desc'] ?? (isset($data['position']) ? $data['position'] : ''),
        (int) ($data['tempo_bpm'] ?? 120),
        (float) ($data['beats'] ?? 8),
        $data['tab_text'] ?? ($data['tab'] ?? ''),
        $notesJson,
        $data['description'] ?? '',
        $data['tips'] ?? '',
    ];

    if ($id === null) {
        $cols = implode(', ', $fields);
        $marks = implode(', ', array_fill(0, count($fields), '?'));
        $st = $pdo->prepare("INSERT INTO licks ($cols, is_seed) VALUES ($marks, 0)");
        $st->execute($values);
        $id = (int) $pdo->lastInsertId();
    } else {
        $sets = implode(', ', array_map(fn($f) => "$f = ?", $fields));
        $st = $pdo->prepare("UPDATE licks SET $sets WHERE id = ?");
        $st->execute(array_merge($values, [$id]));
    }

    if (isset($data['measures']) && is_array($data['measures'])) {
        $pdo->prepare('DELETE FROM measure_licks WHERE lick_id = ?')->execute([$id]);
        $st = $pdo->prepare('INSERT IGNORE INTO measure_licks (measure_id, lick_id, note)
                             SELECT m.id, ?, ? FROM measures m JOIN songs s ON s.id = m.song_id
                             WHERE m.song_id = ? AND m.measure_no = ?');
        foreach ($data['measures'] as $ref) {
            if (is_array($ref)) {
                $songId = (int) ($ref['song_id'] ?? 0);
                $no = (int) ($ref['measure_no'] ?? $ref['number'] ?? 0);
            } else {
                $songId = (int) ($data['song_id'] ?? 0);
                $no = (int) $ref;
            }
            if ($songId && $no) {
                $st->execute([$id, $data['pattern'] ?? '', $songId, $no]);
            }
        }
    }
    return $id;
}

function jga_lick_delete(int $id): bool
{
    $st = jga_db()->prepare('DELETE FROM licks WHERE id = ?');
    return $st->execute([$id]);
}

/** 분석 결과(진행 패턴/키)에 맞는 릭 찾기 */
function jga_licks_match(array $analysis, int $limit = 6): array
{
    $all = jga_licks_list();
    if (!$analysis['ok']) {
        return [];
    }
    $keys = [];
    $k = $analysis['key']['center'] ?? '';
    if ($k !== '') {
        $keys[] = trim(str_replace(['Major', 'Minor'], '', $k)); // 'Ab'
    }
    $types = array_column($analysis['patterns'], 'type');
    $scored = [];
    foreach ($all as $l) {
        $score = 0;
        foreach ($types as $t) {
            $map = [
                'ii-V-I' => ['ii-V-I', 'ii-V'],
                'ii-V' => ['ii-V'],
                'secondary-dominant' => ['ii-v', 'altered', 'turnaround'],
                'tritone-sub' => ['tritone', 'substitution'],
                'diminished-passing' => ['diminished'],
            ][$t] ?? [];
            foreach ($map as $kw) {
                if (stripos($l['pattern'], $kw) !== false) {
                    $score += 3;
                }
            }
        }
        if (!empty($keys)) {
            foreach ($keys as $keyName) {
                if ($keyName !== '' && stripos($l['key_center'], $keyName) !== false) {
                    $score += 2;
                }
            }
        }
        if ($score > 0) {
            $l['match_score'] = $score;
            $l['match_reason'] = $l['pattern'];
            $scored[] = $l;
        }
    }
    usort($scored, fn($a, $b) => $b['match_score'] <=> $a['match_score']);
    return array_slice($scored, 0, $limit);
}
