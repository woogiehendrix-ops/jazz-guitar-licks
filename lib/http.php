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
    $m = strtoupper($_SERVER['REQUEST_METHOD'] ?? 'GET');
    if ($m === 'POST' && isset($_POST['_method'])) {
        $m = strtoupper((string) $_POST['_method']);
    }
    if ($m === 'POST' && isset($_GET['_method'])) {
        $m = strtoupper((string) $_GET['_method']);
    }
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
