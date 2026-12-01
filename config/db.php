<?php
/**
 * 데이터베이스 접속 설정 (XAMPP 기본값)
 * ---------------------------------------------------------------
 * XAMPP를 기본 설정으로 설치했다면 아래 값 그대로 동작합니다.
 *   host: localhost / user: root / password: (빈 값) / db: jazz_guitar_db
 *
 * 다른 MySQL을 쓰거나 비밀번호를 걸었다면 아래 상수를 고치세요.
 * (환경 변수 JGA_DB_* 가 있으면 그 값이 우선합니다.)
 */

declare(strict_types=1);

if (!defined('JGA_DB_HOST')) {
    define('JGA_DB_HOST', getenv('JGA_DB_HOST') ?: 'localhost');
    define('JGA_DB_PORT', getenv('JGA_DB_PORT') ?: '3306');
    define('JGA_DB_NAME', getenv('JGA_DB_NAME') ?: 'jazz_guitar_db');
    define('JGA_DB_USER', getenv('JGA_DB_USER') ?: 'root');
    define('JGA_DB_PASS', getenv('JGA_DB_PASS') !== false ? getenv('JGA_DB_PASS') : '');
    define('JGA_DB_CHARSET', 'utf8mb4');
}

/**
 * PDO 연결을 반환합니다. 실패하면 RuntimeException을 던집니다.
 */
function jga_db(): PDO
{
    static $pdo = null;
    if ($pdo instanceof PDO) {
        return $pdo;
    }
    if (!extension_loaded('pdo_mysql')) {
        throw new RuntimeException('PHP의 pdo_mysql 확장이 없습니다. XAMPP의 php.ini에서 extension=pdo_mysql 주석을 해제하고 Apache를 재시작하세요.');
    }
    $dsn = sprintf('mysql:host=%s;port=%s;dbname=%s;charset=%s', JGA_DB_HOST, JGA_DB_PORT, JGA_DB_NAME, JGA_DB_CHARSET);
    try {
        $pdo = new PDO($dsn, JGA_DB_USER, JGA_DB_PASS, [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
            PDO::ATTR_EMULATE_PREPARES => false,
        ]);
    } catch (PDOException $e) {
        throw new RuntimeException($e->getMessage(), (int) $e->getCode(), $e);
    }
    return $pdo;
}

/**
 * DB를 쓸 수 없을 때 화면/API에 돌려줄 안내 정보
 */
function jga_db_help(): array
{
    $err = null;
    try {
        jga_db();
        return ['connected' => true];
    } catch (Throwable $e) {
        $err = $e->getMessage();
    }
    $reason = $err ?? '';
    $hint = [];
    if (stripos($reason, 'Unknown database') !== false) {
        $hint[] = 'phpMyAdmin(http://localhost/phpmyadmin)에서 sql/schema.sql 을 먼저 가져오기 하세요.';
        $hint[] = '그다음 sql/seed_attya.sql 을 가져오면 All The Things You Are 데이터가 채워집니다.';
    } elseif (stripos($reason, 'Connection refused') !== false || stripos($reason, '2002') !== false) {
        $hint[] = 'XAMPP Control Panel에서 MySQL이 실행 중인지 확인하세요.';
        $hint[] = 'config/db.php 의 host/port 가 실제 MySQL과 같은지 확인하세요.';
    } elseif (stripos($reason, 'Access denied') !== false || stripos($reason, '1045') !== false) {
        $hint[] = 'config/db.php 의 DB_USER / DB_PASS 를 XAMPP MySQL 계정 정보로 바꾸세요. (기본: root / 빈 비밀번호)';
    } elseif (stripos($reason, 'pdo_mysql') !== false) {
        $hint[] = 'php.ini 에서 extension=pdo_mysql 을 활성화하고 Apache를 재시작하세요.';
    } else {
        $hint[] = 'config/db.php 의 접속 정보와 MySQL 실행 상태를 확인하세요.';
    }
    $hint[] = 'DB 없이도 화면은 열립니다. 상단의 초기 데이터(All The Things You Are)를 JSON으로 불러와 보기 모드로 연습할 수 있습니다.';
    return [
        'connected' => false,
        'error' => $reason,
        'hints' => $hint,
        'config' => [
            'host' => JGA_DB_HOST,
            'port' => JGA_DB_PORT,
            'database' => JGA_DB_NAME,
            'user' => JGA_DB_USER,
            'password_set' => JGA_DB_PASS !== '',
        ],
        'url' => 'http://localhost/jazz-guitar-apm/',
    ];
}
