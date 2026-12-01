<?php
/**
 * /api/analyze.php
 *   POST { "chords": "Dm7 G7 Cmaj7 A7alt", "key": "Ab Major"(선택) }
 *   GET  ?chords=Dm7 G7 Cmaj7
 *
 * 반환: 조성 추정, 코드별 로마 숫자/스케일/가이드톤, 진행 패턴,
 *       그리고 DB에서 매칭한 추천 릭 목록.
 */

declare(strict_types=1);

require_once __DIR__ . '/../lib/http.php';
require_once __DIR__ . '/../lib/repository.php';

$input = jga_input();
$method = jga_method();
if (!in_array($method, ['GET', 'POST'], true)) {
    jga_error('GET 또는 POST만 지원합니다.', 405);
}

$raw = $input['chords'] ?? $input['progression'] ?? '';
if (is_array($raw)) {
    $symbols = $raw;
} else {
    $raw = trim((string) $raw);
    $raw = str_replace(['|', ',', '/', ';'], ' ', $raw);
    $symbols = preg_split('/\s+/', $raw) ?: [];
}
$symbols = array_values(array_filter(array_map('trim', $symbols), fn($s) => $s !== ''));

if (!$symbols) {
    jga_error('분석할 코드를 입력하세요. 예: Dm7 G7 Cmaj7 A7alt');
}
if (count($symbols) > 64) {
    jga_error('코드는 한 번에 64개까지 분석할 수 있습니다.');
}

try {
    $keyHint = isset($input['key']) && $input['key'] !== '' ? (string) $input['key'] : null;
    $result = jga_analyze($symbols, $keyHint);

    // 릭 추천 (DB가 없어도 분석 자체는 동작)
    $licks = [];
    try {
        $licks = jga_licks_match($result, 6);
    } catch (Throwable $e) {
        $licks = [];
    }
    $result['licks'] = array_map(function ($l) {
        return [
            'id' => (int) $l['id'],
            'title' => $l['title'],
            'pattern' => $l['pattern'],
            'progression' => $l['progression'],
            'key_center' => $l['key_center'],
            'difficulty' => $l['difficulty'],
            'position' => $l['position_desc'],
            'tempo_bpm' => (int) $l['tempo_bpm'],
            'match_score' => $l['match_score'] ?? 0,
            'reason' => $l['match_reason'] ?? '',
        ];
    }, $licks);

    jga_json(['ok' => true] + $result);
} catch (Throwable $e) {
    jga_error('분석 중 오류: ' . $e->getMessage(), 500);
}
