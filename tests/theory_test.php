<?php
/**
 * 화성 엔진 자체 점검 (개발용)
 * 실행:  php tests/theory_test.php
 */

declare(strict_types=1);

require_once __DIR__ . '/../lib/theory.php';

$cases = [
    ['Dm7', 'G7', 'Cmaj7', 'A7alt'],
    ['Bbm7', 'Eb7', 'Abmaj7'],
    ['Gm7b5', 'C7alt', 'Fm7'],
    ['A7', 'Abmaj7'],
    ['Bdim7', 'Bbm7'],
    ['Fm7', 'Bbm7', 'Eb7', 'Abmaj7', 'Dbmaj7', 'Dm7', 'G7', 'Cmaj7'],
    ['Cm7', 'Fm7', 'Bb7', 'Ebmaj7'],
];

$fail = 0;
foreach ($cases as $case) {
    $r = jga_analyze($case);
    echo str_pad(implode(' ', $case), 60) . ' -> ' . $r['key']['center'] . ' (' . $r['key']['confidence'] . ")\n";
    foreach ($r['chords'] as $c) {
        echo '    ' . str_pad($c['symbol'], 10) . str_pad($c['roman'], 14) . str_pad($c['scale'], 24)
            . 'guide: ' . implode('/', $c['guide_tones']) . '  fn: ' . $c['function'] . "\n";
    }
    foreach ($r['patterns'] as $p) {
        echo '    * ' . $p['type'] . ' : ' . $p['label'] . "\n";
    }
    echo "\n";
}

// 기대값 검증
$expect = [
    [['Dm7', 'G7', 'Cmaj7'], 'C Major'],
    [['Bbm7', 'Eb7', 'Abmaj7'], 'Ab Major'],
    [['Gm7b5', 'C7alt', 'Fm7'], 'F Minor'],
    [['Fm7', 'Bbm7', 'Eb7', 'Abmaj7'], 'Ab Major'],
];
foreach ($expect as [$chords, $key]) {
    $r = jga_analyze($chords);
    if ($r['key']['center'] !== $key) {
        echo "FAIL: " . implode(' ', $chords) . " => {$r['key']['center']} (기대: $key)\n";
        $fail++;
    }
}
echo $fail === 0 ? "OK: 조성 추정/분석 테스트 통과\n" : "실패 $fail 건\n";
exit($fail === 0 ? 0 : 1);
