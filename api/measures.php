<?php
/**
 * /api/measures.php
 *   GET ?song_id=1   : 곡의 마디 목록 (코드/릭 포함)
 *   GET ?id=12       : 마디 하나
 */

declare(strict_types=1);

require_once __DIR__ . '/../lib/http.php';
require_once __DIR__ . '/../lib/repository.php';

jga_require_db();
$input = jga_input();
$method = jga_method();

if ($method !== 'GET') {
    jga_error('이 엔드포인트는 조회 전용입니다. 마디는 곡의 리드시트(chart_text)로 수정하세요.', 405);
}

try {
    if (!empty($input['id'])) {
        $m = jga_measure_get((int) $input['id']);
        if (!$m) {
            jga_error('마디를 찾을 수 없습니다.', 404);
        }
        jga_json(['ok' => true, 'measure' => $m]);
    }
    $songId = isset($input['song_id']) ? (int) $input['song_id'] : 0;
    if ($songId <= 0) {
        jga_error('song_id가 필요합니다.');
    }
    jga_json(['ok' => true, 'song_id' => $songId, 'measures' => jga_measures_by_song($songId)]);
} catch (Throwable $e) {
    jga_error('처리 중 오류: ' . $e->getMessage(), 500);
}
