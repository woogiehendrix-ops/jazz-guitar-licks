<?php
/**
 * /api/licks.php
 *   GET                       : 릭 목록 (q, pattern, difficulty)
 *   GET ?id=1                 : 릭 상세 (탭/음표/음별 해설)
 *   POST                      : 릭 추가 (tab_text 또는 notes 배열)
 *   PUT  ?id=1                : 릭 수정
 *   DELETE ?id=1              : 릭 삭제
 *
 * PUT·DELETE 가 막히는 호스팅에서는 POST + `_method` 오버라이드로 같은 동작을 한다.
 */

declare(strict_types=1);

require_once __DIR__ . '/../lib/http.php';
require_once __DIR__ . '/../lib/repository.php';

jga_require_db();
$method = jga_method();
$input = jga_input();

try {
    switch ($method) {
        case 'GET':
            if (!empty($input['id'])) {
                $lick = jga_lick_get((int) $input['id']);
                if (!$lick) {
                    jga_error('릭을 찾을 수 없습니다.', 404);
                }
                jga_json(['ok' => true, 'lick' => $lick]);
            }
            $licks = jga_licks_list(
                isset($input['q']) ? (string) $input['q'] : null,
                isset($input['pattern']) ? (string) $input['pattern'] : null,
                isset($input['difficulty']) ? (string) $input['difficulty'] : null
            );
            jga_json(['ok' => true, 'licks' => $licks]);
            break;

        case 'POST':
            $title = trim((string) ($input['title'] ?? ''));
            if ($title === '') {
                jga_error('릭 제목은 필수입니다.');
            }
            if (empty($input['notes']) && empty($input['tab_text']) && empty($input['tab'])) {
                jga_error('탭(tab_text) 또는 음표(notes) 데이터가 필요합니다.');
            }
            $id = jga_lick_save($input);
            jga_json(['ok' => true, 'id' => $id, 'lick' => jga_lick_get($id)]);
            break;

        case 'PUT':
        case 'PATCH':
            $id = isset($input['id']) ? (int) $input['id'] : 0;
            if ($id <= 0) {
                jga_error('릭 id가 필요합니다.');
            }
            if (!jga_lick_get($id)) {
                jga_error('릭을 찾을 수 없습니다.', 404);
            }
            jga_lick_save($input, $id);
            jga_json(['ok' => true, 'id' => $id, 'lick' => jga_lick_get($id)]);
            break;

        case 'DELETE':
            $id = isset($input['id']) ? (int) $input['id'] : 0;
            if ($id <= 0) {
                jga_error('릭 id가 필요합니다.');
            }
            $lick = jga_lick_get($id);
            if (!$lick) {
                jga_error('릭을 찾을 수 없습니다.', 404);
            }
            jga_lick_delete($id);
            jga_json(['ok' => true, 'deleted' => $id, 'title' => $lick['title']]);
            break;

        default:
            jga_error('지원하지 않는 메서드입니다.', 405);
    }
} catch (Throwable $e) {
    jga_error('처리 중 오류: ' . $e->getMessage(), 500);
}
