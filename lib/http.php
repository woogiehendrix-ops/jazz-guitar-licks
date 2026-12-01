<?php
/** API 공통 유틸 (JSON 응답/입력 파싱) */

declare(strict_types=1);

function jga_json($data, int $code = 200): void
{
    if (!headers_sent()) {
        http_response_code($code);
        header('Content-Type: application/json; charset=utf-8');
        header('Cache-Control: no-store');
    }
    echo json_encode($data, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
    exit;
}

function jga_error(string $message, int $code = 400, array $extra = []): void
{
    jga_json(array_merge(['ok' => false, 'error' => $message], $extra), $code);
}

function jga_method(): string
{
    static $resolved = null;
    if ($resolved !== null) {
        return $resolved;
    }

    $m = strtoupper($_SERVER['REQUEST_METHOD'] ?? 'GET');

    /*
     * 무료 호스팅(InfinityFree 등)은 Apache/mod_security 단계에서 PUT·DELETE 를 막는 경우가 있다.
     * 그래서 실제 요청은 POST 로 보내고 처리 방식만 바꾸는 오버라이드를 지원한다.
     *   ① 쿼리스트링  POST api/songs.php?id=1&_method=PUT
     *   ② 폼 본문     _method=DELETE
     *   ③ JSON 본문   {"id":1,"_method":"PUT"}
     *   ④ 헤더        X-HTTP-Method-Override: DELETE
     */
    if ($m === 'POST' || $m === 'HEAD') {
        $override = '';
        if (isset($_POST['_method']) && $_POST['_method'] !== '') {
            $override = (string) $_POST['_method'];
        } elseif (isset($_GET['_method']) && $_GET['_method'] !== '') {
            $override = (string) $_GET['_method'];
        } elseif (!empty($_SERVER['HTTP_X_HTTP_METHOD_OVERRIDE'])) {
            $override = (string) $_SERVER['HTTP_X_HTTP_METHOD_OVERRIDE'];
        } else {
            $input = jga_input();
            if (isset($input['_method']) && $input['_method'] !== '') {
                $override = (string) $input['_method'];
            }
        }
        $override = strtoupper(preg_replace('/[^A-Za-z]/', '', $override));
        if (in_array($override, ['PUT', 'PATCH', 'DELETE', 'GET'], true)) {
            $m = $override;
        }
    }

    $resolved = $m;
    return $m;
}

function jga_input(): array
{
    static $data = null;
    if ($data !== null) {
        return $data;
    }
    $raw = file_get_contents('php://input');
    $parsed = [];
    if ($raw !== '' && $raw !== false) {
        $json = json_decode($raw, true);
        if (is_array($json)) {
            $parsed = $json;
        } else {
            parse_str($raw, $form);
            $parsed = $form;
        }
    }
    $data = array_merge($_GET, $_POST, $parsed);
    return $data;
}

/** DB 접속 실패 시 친절한 안내 JSON 반환 */
function jga_require_db(): void
{
    $help = jga_db_help();
    if (empty($help['connected'])) {
        jga_json([
            'ok' => false,
            'error' => '데이터베이스에 연결할 수 없습니다.',
            'db' => $help,
        ], 503);
    }
}
