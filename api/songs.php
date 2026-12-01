<?php
/**
 * /api/songs.php
 *   GET                 : 곡 목록
 *   GET ?id=1           : 곡 전체 (섹션/마디/코드/릭 포함)
 *   POST                : 곡 추가 (chart_text 로 마디/코드 자동 분석)
 *   PUT  ?id=1          : 곡 수정
 *   DELETE ?id=1        : 곡 삭제
 *
 * InfinityFree 등 PUT·DELETE 가 막히는 호스팅에서는 POST + `_method` 오버라이드로 같은 동작을 한다.
 *   POST ?id=1&_method=PUT      /  POST ?id=1&_method=DELETE
 *   POST (JSON body: {"id":1,"_method":"DELETE"})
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
            $id = isset($input['id']) ? (int) $input['id'] : 0;
            if ($id > 0) {
                $song = jga_song_full($id);
                if (!$song) {
                    jga_error('곡을 찾을 수 없습니다.', 404);
                }
                jga_json(['ok' => true] + $song);
            }
            $slug = isset($input['slug']) ? (string) $input['slug'] : '';
            if ($slug !== '') {
                foreach (jga_songs_list() as $s) {
                    if ($s['slug'] === $slug) {
                        jga_json(['ok' => true] + jga_song_full((int) $s['id']));
                    }
                }
                jga_error('곡을 찾을 수 없습니다.', 404);
            }
            jga_json(['ok' => true, 'songs' => jga_songs_list()]);
            break;

        case 'POST':
            $title = trim((string) ($input['title'] ?? ''));
            if ($title === '') {
                jga_error('곡 제목은 필수입니다.');
            }
            $id = jga_song_save($input);
            jga_json(['ok' => true, 'id' => $id, 'song' => jga_song_full($id)]);
            break;

        case 'PUT':
        case 'PATCH':
            $id = isset($input['id']) ? (int) $input['id'] : 0;
            if ($id <= 0) {
                jga_error('곡 id가 필요합니다.');
            }
            if (!jga_song_get($id)) {
                jga_error('곡을 찾을 수 없습니다.', 404);
            }
            jga_song_save($input, $id);
            jga_json(['ok' => true, 'id' => $id, 'song' => jga_song_full($id)]);
            break;

        case 'DELETE':
            $id = isset($input['id']) ? (int) $input['id'] : 0;
            if ($id <= 0) {
                jga_error('곡 id가 필요합니다.');
            }
            $song = jga_song_get($id);
            if (!$song) {
                jga_error('곡을 찾을 수 없습니다.', 404);
            }
            jga_song_delete($id);
            jga_json(['ok' => true, 'deleted' => $id, 'title' => $song['title']]);
            break;

        default:
            jga_error('지원하지 않는 메서드입니다.', 405);
    }
} catch (Throwable $e) {
    jga_error('처리 중 오류: ' . $e->getMessage(), 500);
}
