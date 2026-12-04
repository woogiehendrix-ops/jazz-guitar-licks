<?php
/**
 * 재즈 기타 스탠다드 65곡 — 코드·릭 스터디
 * XAMPP(Apache + PHP + MySQL) 진입 페이지
 *
 * 접속: http://localhost/jazz-guitar-apm/
 */

declare(strict_types=1);

require_once __DIR__ . '/config/db.php';

$dbHelp = jga_db_help();
$dbOk = !empty($dbHelp['connected']);

// 초기 데이터(JSON)도 함께 실어 둔다: DB가 비어 있어도 화면이 비지 않도록
$pack = ['songs' => [], 'licks' => [], 'voicings' => new stdClass()];
$base = __DIR__ . '/data/';
if (is_file($base . 'standards.json')) {
    $seed = json_decode((string) file_get_contents($base . 'standards.json'), true) ?: [];
    $pack['songs'] = $seed['songs'] ?? [];
}
// 예전 단일 곡 데이터만 있는 경우 호환
if (!$pack['songs'] && is_file($base . 'attya.json')) {
    $seed = json_decode((string) file_get_contents($base . 'attya.json'), true) ?: [];
    $pack['songs'] = [[
        'song' => $seed['song'] ?? null,
        'sections' => $seed['sections'] ?? [],
        'measures' => $seed['measures'] ?? [],
    ]];
}
if (is_file($base . 'licks.json')) {
    $licks = json_decode((string) file_get_contents($base . 'licks.json'), true) ?: [];
    $pack['licks'] = $licks['licks'] ?? [];
}
if (is_file($base . 'voicings.json')) {
    $voicings = json_decode((string) file_get_contents($base . 'voicings.json'), true) ?: [];
    $pack['voicings'] = $voicings['voicings'] ?? new stdClass();
}
// 락 앱 경로: XAMPP(형제 폴더) → InfinityFree/Pages(htdocs/rock, docs/rock)
$rockUrl = 'rock/';
foreach (['../rock-guitar-midi-tab/', 'rock/'] as $cand) {
    if (is_dir(__DIR__ . '/' . $cand)) { $rockUrl = $cand; break; }
}
$seedJson = json_encode($pack, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);

/* 에셋 캐시 무효화: 파일이 바뀔 때마다 다른 버전 값을 붙인다 (브라우저가 옛 app.js/css 를 계속 쓰지 않도록) */
$assetVer = 0;
foreach (['assets/css/style.css', 'assets/css/studio.css', 'assets/shell.html', 'assets/js/midi.js', 'assets/js/soundfont.js',
          'assets/js/instruments.js', 'assets/js/engine.js', 'assets/js/studio.js', 'assets/js/chord-detect.js', 'assets/js/jazz-midi.js',
          'assets/js/theory.js', 'assets/js/fretboard.js',
          'assets/js/audio.js', 'assets/js/melody-data.js', 'assets/js/melody.js', 'assets/js/backing.js', 'assets/js/tuner.js', 'assets/js/app.js'] as $rel) {
    $mtime = @filemtime(__DIR__ . '/' . $rel);
    if ($mtime && $mtime > $assetVer) {
        $assetVer = (int) $mtime;
    }
}
$shell = str_replace('__ASSET_VER__', (string) $assetVer, (string) file_get_contents(__DIR__ . '/assets/shell.html'));
?><!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>재즈 기타 스탠다드 65곡 — 코드·릭 스터디</title>
<meta name="description" content="재즈 스탠다드 65곡(All The Things You Are, Autumn Leaves, Blue Bossa, Misty, Oleo, Giant Steps, So What, My Funny Valentine …)의 화성 분석·기타 보이싱·릭 40종, 지판을 눌러 만드는 릭 악보 에디터. XAMPP(PHP+MySQL) 버전.">
<link rel="stylesheet" href="assets/css/style.css?v=<?= $assetVer ?>">
<link rel="stylesheet" href="assets/css/studio.css?v=<?= $assetVer ?>">
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'><text y='.9em' font-size='90'>🎸</text></svg>">
<script>
window.JGA_CONFIG = {
  mode: 'api',
  apiBase: 'api/',
  rockUrl: <?= json_encode($rockUrl) ?>,
  dbConnected: <?= $dbOk ? 'true' : 'false' ?>
};
window.JGA_DATA = <?= $seedJson ?>;
</script>
</head>
<body>
<?php echo $shell; ?>
</body>
</html>
