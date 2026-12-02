<?php
require_once __DIR__ . '/../lib/theory.php';
$cases = [
  ['Dm7','G7','Cmaj7','A7alt'],
  ['Bbm7','Eb7','Abmaj7'],
  ['Gm7b5','C7alt','Fm7'],
  ['A7','Abmaj7'],
  ['Bdim7','Bbm7'],
  ['Fm7','Bbm7','Eb7','Abmaj7','Dbmaj7','Dm7','G7','Cmaj7'],
  ['Cm7','Fm7','Bb7','Ebmaj7'],
  ['Emaj7','C7alt','Fm7'],
  ['Am7','D7','Gmaj7','F#m7','B7','Emaj7'],
  ['Bb6','Eb9','Abmaj7'],          // 6도 화음
  ['Cm6','F7','Bbm7'],             // m6
  ['C7sus','Fmaj7','Am7'],         // sus
  ['Am','Dm','E7','Am'],           // 트라이어드
];
$out = [];
foreach ($cases as $c) {
  $r = jga_analyze($c);
  $out[] = [
    'input' => implode(' ', $c),
    'key' => $r['key']['center'],
    'conf' => $r['key']['confidence'],
    'chords' => array_map(fn($x)=>[$x['roman'],$x['scale'],implode('/',$x['guide_tones']),$x['function']],$r['chords']),
    'patterns' => array_map(fn($p)=>$p['type'].'|'.$p['label'],$r['patterns']),
  ];
}
echo json_encode($out, JSON_UNESCAPED_UNICODE|JSON_UNESCAPED_SLASHES), "\n";
