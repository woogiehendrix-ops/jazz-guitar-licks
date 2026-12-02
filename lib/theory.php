<?php
/**
 * 재즈 화성 이론 엔진 (PHP)
 * ---------------------------------------------------------------
 * 코드 심볼 파싱, 코드톤/가이드톤/스케일 계산, 조성 추정,
 * ii-V-I·세컨더리 도미넌트·트라이톤 대리·패싱 디미니시드 분석.
 *
 * assets/js/theory.js 와 같은 규칙으로 동작합니다. (두 구현의 결과가 같도록 유지)
 */

declare(strict_types=1);

const JGA_LETTERS = ['C', 'D', 'E', 'F', 'G', 'A', 'B'];
const JGA_LETTER_PC = ['C' => 0, 'D' => 2, 'E' => 4, 'F' => 5, 'G' => 7, 'A' => 9, 'B' => 11];
const JGA_PC_FLAT = ['C', 'Db', 'D', 'Eb', 'E', 'F', 'Gb', 'G', 'Ab', 'A', 'Bb', 'B'];
const JGA_PC_SHARP = ['C', 'C#', 'D', 'D#', 'E', 'F', 'F#', 'G', 'G#', 'A', 'A#', 'B'];

const JGA_QUALITIES = [
    'm7' => ['intervals' => [0, 3, 7, 10], 'labels' => ['R', 'b3', '5', 'b7'], 'guide' => [1, 3], 'scale' => 'Dorian', 'family' => 'minor', 'name' => '마이너 7th'],
    '7' => ['intervals' => [0, 4, 7, 10], 'labels' => ['R', '3', '5', 'b7'], 'guide' => [1, 3], 'scale' => 'Mixolydian', 'family' => 'dominant', 'name' => '도미넌트 7th'],
    'maj7' => ['intervals' => [0, 4, 7, 11], 'labels' => ['R', '3', '5', '7'], 'guide' => [1, 3], 'scale' => 'Ionian', 'family' => 'major', 'name' => '메이저 7th'],
    'dim7' => ['intervals' => [0, 3, 6, 9], 'labels' => ['R', 'b3', 'b5', 'bb7'], 'guide' => [1, 3], 'scale' => 'Whole-Half Diminished', 'family' => 'diminished', 'name' => '디미니시드 7th'],
    'm7b5' => ['intervals' => [0, 3, 6, 10], 'labels' => ['R', 'b3', 'b5', 'b7'], 'guide' => [1, 3], 'scale' => 'Locrian', 'family' => 'half-diminished', 'name' => '하프 디미니시드'],
    '7alt' => ['intervals' => [0, 4, 7, 10], 'labels' => ['R', '3', '5', 'b7'], 'guide' => [1, 3], 'scale' => 'Altered', 'family' => 'dominant', 'name' => '얼터드 도미넌트'],
    '7#5' => ['intervals' => [0, 4, 8, 10], 'labels' => ['R', '3', '#5', 'b7'], 'guide' => [1, 3], 'scale' => 'Altered', 'family' => 'dominant', 'name' => '어그먼트 도미넌트'],
    '6' => ['intervals' => [0, 4, 7, 9], 'labels' => ['R', '3', '5', '6'], 'guide' => [1, 3], 'scale' => 'Ionian', 'family' => 'major', 'name' => '식스th (6)'],
    'm6' => ['intervals' => [0, 3, 7, 9], 'labels' => ['R', 'b3', '5', '6'], 'guide' => [1, 3], 'scale' => 'Dorian', 'family' => 'minor', 'name' => '마이너 6th'],
    'm' => ['intervals' => [0, 3, 7], 'labels' => ['R', 'b3', '5'], 'guide' => [1, 2], 'scale' => 'Aeolian', 'family' => 'minor', 'name' => '마이너 트라이어드'],
    'maj' => ['intervals' => [0, 4, 7], 'labels' => ['R', '3', '5'], 'guide' => [1, 2], 'scale' => 'Ionian', 'family' => 'major', 'name' => '메이저 트라이어드'],
    'dim' => ['intervals' => [0, 3, 6], 'labels' => ['R', 'b3', 'b5'], 'guide' => [1, 2], 'scale' => 'Whole-Half Diminished', 'family' => 'diminished', 'name' => '디미니시드 트라이어드'],
    '7sus' => ['intervals' => [0, 5, 7, 10], 'labels' => ['R', '4', '5', 'b7'], 'guide' => [1, 3], 'scale' => 'Mixolydian', 'family' => 'dominant', 'name' => '서스 도미넌트'],
    '7b5' => ['intervals' => [0, 4, 6, 10], 'labels' => ['R', '3', 'b5', 'b7'], 'guide' => [1, 3], 'scale' => 'Whole Tone', 'family' => 'dominant', 'name' => 'b5 도미넌트'],
    'add9' => ['intervals' => [0, 4, 7, 2], 'labels' => ['R', '3', '5', '9'], 'guide' => [1, 2], 'scale' => 'Ionian', 'family' => 'major', 'name' => '애드9'],
];

const JGA_SCALES = [
    'Dorian' => [0, 2, 3, 5, 7, 9, 10],
    'Mixolydian' => [0, 2, 4, 5, 7, 9, 10],
    'Ionian' => [0, 2, 4, 5, 7, 9, 11],
    'Lydian' => [0, 2, 4, 6, 7, 9, 11],
    'Aeolian' => [0, 2, 3, 5, 7, 8, 10],
    'Altered' => [0, 1, 3, 4, 6, 8, 10],
    'Whole-Half Diminished' => [0, 2, 3, 5, 6, 8, 9, 11],
    'Half-Whole Diminished' => [0, 1, 3, 4, 6, 8, 9, 11],
    'Locrian' => [0, 1, 3, 5, 6, 8, 10],
    'Locrian #2' => [0, 2, 3, 5, 6, 8, 10],
    'Whole Tone' => [0, 2, 4, 6, 8, 10],
    'Major Bebop' => [0, 2, 4, 5, 7, 9, 10, 11],
];

const JGA_FAMILY_TENSIONS = [
    'dominant' => [1 => 'b9', 2 => '9', 3 => '#9', 5 => '11', 6 => '#11', 8 => 'b13', 9 => '13'],
    'major' => [2 => '9', 5 => '11', 6 => '#11', 9 => '13'],
    'minor' => [2 => '9', 5 => '11', 9 => '13'],
    'diminished' => [2 => '9', 5 => '11', 9 => '13'],
    'half-diminished' => [1 => 'b9', 2 => '9', 5 => '11', 8 => 'b13', 9 => '13'],
];

const JGA_ROMAN = ['I', 'bII', 'II', 'bIII', 'III', 'IV', 'bV', 'V', 'bVI', 'VI', 'bVII', 'VII'];

/* ---------------------------------------------------------------------
 * 기본 음이름 유틸
 * ------------------------------------------------------------------- */
function jga_pc(string $note): int
{
    $note = trim($note);
    if (!preg_match('/^([A-Ga-g])([#b]{0,2})/', $note, $m)) {
        return 0;
    }
    $v = JGA_LETTER_PC[strtoupper($m[1])];
    $v += substr_count($m[2], '#');
    $v -= substr_count($m[2], 'b');
    return (($v % 12) + 12) % 12;
}

function jga_pc_name(int $pc, bool $flat = true): string
{
    $pc = (($pc % 12) + 12) % 12;
    return $flat ? JGA_PC_FLAT[$pc] : JGA_PC_SHARP[$pc];
}

/** 루트 + 음정(반음) + 음계 도수 -> 올바른 철자의 음이름 */
function jga_spell(string $root, int $semis, int $degree): string
{
    if (!preg_match('/^([A-Ga-g])([#b]{0,2})/', $root, $m)) {
        return jga_pc_name(jga_pc($root) + $semis);
    }
    $letter = strtoupper($m[1]);
    $acc = $m[2] ?? '';
    $idx = array_search($letter, JGA_LETTERS, true);
    $targetIdx = ($idx + $degree - 1) % 7;
    $basePc = JGA_LETTER_PC[JGA_LETTERS[$targetIdx]];
    $rootPc = jga_pc($letter . $acc);
    $targetPc = (($rootPc + $semis) % 12 + 12) % 12;
    $diff = (($targetPc - $basePc) % 12 + 12) % 12;
    if ($diff > 6) {
        $diff -= 12;
    }
    $name = JGA_LETTERS[$targetIdx];
    if ($diff > 0) {
        $name .= str_repeat('#', $diff);
    } elseif ($diff < 0) {
        $name .= str_repeat('b', -$diff);
    }
    return $name;
}

/* ---------------------------------------------------------------------
 * 코드 파싱
 * ------------------------------------------------------------------- */
function jga_parse_chord(string $symbol): array
{
    $s = trim($symbol);
    $bass = null;
    if (strpos($s, '/') !== false) {
        [$s, $bass] = explode('/', $s, 2);
        $bass = trim($bass);
        $s = trim($s);
    }
    if (!preg_match('/^([A-G][#b]?)(.*)$/', $s . ' ', $m)) {
        return ['symbol' => $symbol, 'root' => 'C', 'quality' => 'maj7', 'bass' => $bass, 'rest' => '', 'alt' => [], 'ok' => false];
    }
    $root = $m[1];
    $rest = trim($m[2] ?? '');
    $restLower = strtolower($rest);

    // 긴 표기부터 검사 (PHP는 숫자 키가 int로 바뀌므로 쌍 목록으로 관리)
    $quality = 'maj7';
    $rules = [
        ['m7b5', 'm7b5'], ['ø', 'm7b5'], ['half-dim', 'm7b5'],
        ['dim7', 'dim7'], ['o7', 'dim7'], ['°7', 'dim7'],
        ['7alt', '7alt'], ['alt', '7alt'],
        ['7#5', '7#5'], ['7+5', '7#5'], ['aug7', '7#5'],
        ['maj9', 'maj7'], ['maj7', 'maj7'], ['ma7', 'maj7'], ['Δ7', 'maj7'], ['Δ', 'maj7'], ['M7', 'maj7'], ['maj', 'maj'],
        ['min7', 'm7'], ['m7', 'm7'], ['-7', 'm7'], ['m9', 'm7'],
        ['min6', 'm6'], ['m6', 'm6'],
        ['add9', 'add9'],
        ['7sus4', '7sus'], ['7sus', '7sus'], ['sus4', '7sus'], ['sus2', '7sus'], ['sus', '7sus'],
        ['7b5', '7b5'],
        ['dim', 'dim'], ['°', 'dim'],
        ['min', 'm'], ['m', 'm'], ['-', 'm'],
        ['13', '7'], ['11', '7'], ['9', '7'], ['7', '7'],
        ['6', '6'],
    ];
    foreach ($rules as [$needle, $q]) {
        if ($restLower === $needle || ($needle !== '' && str_starts_with($restLower, $needle))) {
            $quality = $q;
            break;
        }
    }
    if ($quality === 'maj7' && $restLower === '') {
        $quality = 'maj';   // 아무 표기 없는 기본 트라이어드
    }
    $alt = [];
    foreach (['alt', 'b9', '#9', '#11', 'b13', '#5', 'b5', '13', '9', '6'] as $t) {
        if (strpos($restLower, $t) !== false) {
            $alt[] = $t;
        }
    }
    if (in_array('alt', $alt, true) || in_array('b9', $alt, true) && in_array('#9', $alt, true)) {
        $quality = '7alt';
    }
    return [
        'symbol' => $symbol,
        'root' => $root,
        'quality' => $quality,
        'bass' => $bass,
        'rest' => $rest,
        'alt' => $alt,
        'ok' => true,
    ];
}

/** 도수 라벨('b3','5','6','b7','9','11','13')에서 음이름 계산용 도수를 얻는다 */
function jga_degree_of(string $label): int
{
    return preg_match('/(\d+)/', $label, $m) ? (int) $m[1] : 1;
}

function jga_chord_tones(string $symbol): array
{
    $p = jga_parse_chord($symbol);
    $q = JGA_QUALITIES[$p['quality']];
    $tones = [];
    foreach ($q['intervals'] as $i => $semis) {
        $tones[] = [
            'name' => jga_spell($p['root'], $semis, jga_degree_of($q['labels'][$i])),
            'interval' => $q['labels'][$i],
            'semis' => $semis,
            'pc' => (jga_pc($p['root']) + $semis) % 12,
        ];
    }
    return $tones;
}

const JGA_SCALE_DEGREES = [
    'Whole-Half Diminished' => [1, 2, 3, 4, 5, 6, 6, 7],
    'Half-Whole Diminished' => [1, 2, 3, 3, 4, 5, 6, 7],
    'Major Bebop' => [1, 2, 3, 4, 5, 6, 7, 7],
];

function jga_scale_notes(string $root, string $scale): array
{
    $ivs = JGA_SCALES[$scale] ?? JGA_SCALES['Ionian'];
    $degs = JGA_SCALE_DEGREES[$scale] ?? [1, 2, 3, 4, 5, 6, 7, 8];
    $out = [];
    foreach ($ivs as $i => $semis) {
        $out[] = jga_spell($root, $semis, $degs[$i] ?? ($i + 1));
    }
    return $out;
}

function jga_guide_tones(string $symbol): array
{
    $p = jga_parse_chord($symbol);
    $q = JGA_QUALITIES[$p['quality']];
    $g = $q['guide'] ?? [1, 3];
    return [
        jga_spell($p['root'], $q['intervals'][$g[0]], jga_degree_of($q['labels'][$g[0]])),
        jga_spell($p['root'], $q['intervals'][$g[1]], jga_degree_of($q['labels'][$g[1]])),
    ];
}

function jga_chord_info(string $symbol): array
{
    $p = jga_parse_chord($symbol);
    $q = JGA_QUALITIES[$p['quality']];
    return [
        'symbol' => $symbol,
        'root' => $p['root'],
        'quality' => $p['quality'],
        'quality_name' => $q['name'],
        'bass' => $p['bass'],
        'tones' => jga_chord_tones($symbol),
        'guide_tones' => jga_guide_tones($symbol),
        'scale' => $q['scale'],
        'scale_notes' => jga_scale_notes($p['root'], $q['scale']),
    ];
}

/* ---------------------------------------------------------------------
 * 조성 추정 + 로마 숫자
 * ------------------------------------------------------------------- */
function jga_roman(int $rootPc, string $quality, int $tonicPc): string
{
    $deg = (($rootPc - $tonicPc) % 12 + 12) % 12;
    $roman = JGA_ROMAN[$deg];
    switch ($quality) {
        case 'm7':
        case 'm7b5':
            $roman = strtolower($roman) . ($quality === 'm7b5' ? '7b5' : '7');
            break;
        case 'm':
            $roman = strtolower($roman);
            break;
        case 'm6':
            $roman = strtolower($roman) . '6';
            break;
        case '6':
            $roman .= '6';
            break;
        case 'dim7':
            $roman = strtolower($roman) . '°7';
            break;
        case 'dim':
            $roman = strtolower($roman) . '°';
            break;
        case '7':
        case '7alt':
        case '7#5':
        case '7b5':
            $roman .= $quality === '7alt' ? '7alt' : ($quality === '7#5' ? '7#5' : ($quality === '7b5' ? '7b5' : '7'));
            break;
        case '7sus':
            $roman .= '7sus';
            break;
        case 'maj7':
            $roman .= 'maj7';
            break;
        case 'maj':
            break;
        case 'add9':
            $roman .= 'add9';
            break;
    }
    return $roman;
}

function jga_key_scale_pcs(int $tonicPc, string $mode): array
{
    $ivs = $mode === 'minor' ? [0, 2, 3, 5, 7, 8, 10] : [0, 2, 4, 5, 7, 9, 11];
    return array_map(fn($x) => ($tonicPc + $x) % 12, $ivs);
}

function jga_score_key(array $chords, int $tonicPc, string $mode): float
{
    $scale = jga_key_scale_pcs($tonicPc, $mode);
    $score = 0.0;
    $n = count($chords);
    if ($n === 0) {
        return 0.0;
    }
    foreach ($chords as $idx => $ch) {
        $p = jga_parse_chord($ch);
        $q = JGA_QUALITIES[$p['quality']];
        $rootPc = jga_pc($p['root']);
        $rel = (($rootPc - $tonicPc) % 12 + 12) % 12;
        $chordPcs = array_map(fn($t) => $t['pc'], jga_chord_tones($ch));
        $in = 0;
        foreach ($chordPcs as $pc) {
            if (in_array($pc, $scale, true)) {
                $in++;
            }
        }
        $score += 2.0 * ($in / max(1, count($chordPcs)));
        // 기능 보너스
        if ($rel === 0 && in_array($p['quality'], ['maj7'], true)) {
            $score += $mode === 'major' ? 1.6 : 0.2;
        }
        if ($rel === 0 && in_array($p['quality'], ['m7', 'm6'], true)) {
            $score += $mode === 'minor' ? 1.8 : 0.4;
        }
        if ($rel === 2 && $p['quality'] === 'm7') {
            $score += 0.9;
        }
        if ($rel === 7 && in_array($p['quality'], ['7', '7alt', '7#5'], true)) {
            $score += 1.2;
        }
        if ($rel === 9 && $p['quality'] === 'm7') {
            $score += 0.6;
        }
        // 도미넌트가 조성 스케일 밖이면 감점 (얼터드는 예외)
        if (in_array($p['quality'], ['7', '7#5'], true) && $in < 3 && $rel !== 7) {
            $score -= 0.8;
        }
        // 마지막 코드가 토닉 (조성의 성질과 맞는 화음일 때만)
        $tonicQuality = $mode === 'major' ? ['maj7'] : ['m7', 'm6', 'dim7'];
        if ($idx === $n - 1 && $rel === 0 && in_array($p['quality'], $tonicQuality, true)) {
            $score += 1.8;
        }
        if ($idx === 0 && $rel === 0 && in_array($p['quality'], $tonicQuality, true)) {
            $score += 0.6;
        }
        // V7 -> I / ii7 -> V7 -> I 케이던스 보너스
        if ($idx + 1 < $n) {
            $next = jga_parse_chord($chords[$idx + 1]);
            $nextRel = ((jga_pc($next['root']) - $tonicPc) % 12 + 12) % 12;
            if ($rel === 7 && in_array($p['quality'], ['7', '7alt', '7#5'], true) && $nextRel === 0
                && in_array($next['quality'], $tonicQuality, true)) {
                $score += 1.2;
            }
            if ($rel === 2 && $p['quality'] === 'm7' && $nextRel === 7) {
                $score += 0.5;
            }
        }
    }
    return $score;
}

function jga_detect_key(array $chords, ?string $keyHint = null): array
{
    $candidates = [];
    foreach (['major', 'minor'] as $mode) {
        for ($pc = 0; $pc < 12; $pc++) {
            $s = jga_score_key($chords, $pc, $mode);
            $candidates[] = [
                'tonic_pc' => $pc,
                'mode' => $mode,
                'center' => jga_pc_name($pc) . ' ' . ($mode === 'major' ? 'Major' : 'Minor'),
                'score' => round($s, 3),
            ];
        }
    }
    usort($candidates, fn($a, $b) => $b['score'] <=> $a['score']);
    $top = $candidates[0];
    $second = $candidates[1] ?? ['score' => 0];
    $margin = $top['score'] > 0 ? ($top['score'] - $second['score']) / $top['score'] : 0.0;
    $conf = min(0.97, max(0.42, 0.5 + 0.5 * min(1.0, $margin * 2.5)));
    $center = $top['center'];
    if ($keyHint) {
        $hint = jga_parse_key_hint($keyHint);
        if ($hint) {
            $center = $hint['center'];
            $top['tonic_pc'] = $hint['tonic_pc'];
            $top['mode'] = $hint['mode'];
            $conf = max($conf, 0.9);
        }
    }
    return [
        'center' => $center,
        'tonic_pc' => $top['tonic_pc'],
        'mode' => $top['mode'],
        'confidence' => round($conf, 2),
        'candidates' => array_slice($candidates, 0, 3),
    ];
}

function jga_parse_key_hint(string $hint): ?array
{
    if (!preg_match('/^([A-G][#b]?)\s*(major|minor|메이저|마이너|m)?/i', trim($hint), $m)) {
        return null;
    }
    $root = $m[1];
    $modeRaw = strtolower($m[2] ?? 'major');
    $mode = (str_starts_with($modeRaw, 'm') && !str_starts_with($modeRaw, 'major')) || $modeRaw === '마이너' ? 'minor' : 'major';
    return [
        'tonic_pc' => jga_pc($root),
        'mode' => $mode,
        'center' => $root . ' ' . ($mode === 'minor' ? 'Minor' : 'Major'),
    ];
}

/* ---------------------------------------------------------------------
 * 진행 분석 (메인)
 * ------------------------------------------------------------------- */
function jga_analyze(array $symbols, ?string $keyHint = null): array
{
    $symbols = array_values(array_filter(array_map('trim', $symbols), fn($s) => $s !== ''));
    if (!$symbols) {
        return ['ok' => false, 'error' => '코드가 없습니다. 예: Dm7 G7 Cmaj7 A7alt'];
    }
    $key = jga_detect_key($symbols, $keyHint);
    $tonicPc = $key['tonic_pc'];
    $mode = $key['mode'];

    $chords = [];
    foreach ($symbols as $i => $sym) {
        $p = jga_parse_chord($sym);
        $info = jga_chord_info($sym);
        $roman = jga_roman(jga_pc($p['root']), $p['quality'], $tonicPc);
        $chords[] = [
            'index' => $i,
            'symbol' => $sym,
            'root' => $p['root'],
            'quality' => $p['quality'],
            'quality_name' => $info['quality_name'],
            'bass' => $p['bass'],
            'roman' => $roman,
            'scale' => $info['scale'],
            'scale_notes' => $info['scale_notes'],
            'guide_tones' => $info['guide_tones'],
            'tones' => $info['tones'],
            'function' => jga_function_of($p['quality'], (jga_pc($p['root']) - $tonicPc + 12) % 12),
            'tags' => [],
        ];
    }

    $patterns = [];
    $n = count($chords);

    // ii-V-I / ii-V
    for ($i = 0; $i + 1 < $n; $i++) {
        $a = jga_parse_chord($chords[$i]['symbol']);
        $b = jga_parse_chord($chords[$i + 1]['symbol']);
        $iv = ((jga_pc($b['root']) - jga_pc($a['root'])) % 12 + 12) % 12;
        if ($a['quality'] === 'm7' && in_array($b['quality'], ['7', '7alt', '7#5'], true) && $iv === 5) {
            $target = $i + 2 < $n ? jga_parse_chord($chords[$i + 2]['symbol']) : null;
            if ($target && ((jga_pc($target['root']) - jga_pc($b['root']) + 12) % 12) === 5
                && in_array($target['quality'], ['maj7', 'm7'], true)) {
                $patterns[] = [
                    'type' => 'ii-V-I',
                    'start' => $i,
                    'end' => $i + 2,
                    'label' => sprintf('%s–%s–%s : %s의 ii–V–I', $chords[$i]['symbol'], $chords[$i + 1]['symbol'], $chords[$i + 2]['symbol'], jga_pc_name(jga_pc($target['root'])) . ($target['quality'] === 'm7' ? ' 단조' : ' 장조')),
                    'detail' => '가장 기본이 되는 해결 진행입니다. ii의 b7과 V의 3도가 반음 관계, V의 3도가 다음 코드의 7도(또는 3도)로 이어집니다.',
                ];
                $chords[$i]['tags'][] = 'ii';
                $chords[$i + 1]['tags'][] = 'V';
                $chords[$i + 2]['tags'][] = 'I';
                $i += 1;
                continue;
            }
            $patterns[] = [
                'type' => 'ii-V',
                'start' => $i,
                'end' => $i + 1,
                'label' => sprintf('%s–%s : ii–V', $chords[$i]['symbol'], $chords[$i + 1]['symbol']),
                'detail' => 'ii7에서 도미넌트로 가는 2-5 진행. 다음 코드(해결음)를 미리 상상하며 연주하세요.',
            ];
            $chords[$i]['tags'][] = 'ii';
            $chords[$i + 1]['tags'][] = 'V';
        }
    }

    // 세컨더리 도미넌트 / 트라이톤 대리 / 디미니시드
    $keyVpc = ($tonicPc + 7) % 12;
    foreach ($chords as $i => $c) {
        $p = jga_parse_chord($c['symbol']);
        $rootPc = jga_pc($p['root']);
        $isDom = in_array($p['quality'], ['7', '7alt', '7#5'], true);
        if ($isDom) {
            $targetPc = ($rootPc + 5) % 12; // 완전4도 위 = 도미넌트가 해결하는 토닉
            if ($rootPc === $keyVpc) {
                $c['tags'][] = 'V';
            } elseif (((($rootPc - $keyVpc) % 12) + 12) % 12 === 6) {
                $patterns[] = [
                    'type' => 'tritone-sub',
                    'start' => $i,
                    'end' => $i,
                    'label' => sprintf('%s : %s의 V7 대신 쓰는 트라이톤 대리 (subV7 → %s)', $c['symbol'], jga_pc_name($keyVpc), jga_pc_name($tonicPc)),
                    'detail' => 'V7 대신 반음 위(트라이톤)의 도미넌트를 쓰는 기법. 3도와 7도가 뒤집혀 베이스가 반음 하행할 때 특히 잘 어울립니다.',
                ];
                $c['tags'][] = 'tritone-sub';
                $chords[$i]['tags'][] = 'tritone-sub';
            } else {
                $nextPc = $i + 1 < $n ? jga_pc(jga_parse_chord($chords[$i + 1]['symbol'])['root']) : null;
                if ($nextPc !== null && $nextPc === $targetPc) {
                    $patterns[] = [
                        'type' => 'secondary-dominant',
                        'start' => $i,
                        'end' => $i,
                        'label' => sprintf('%s : %s의 V7 (세컨더리 도미넌트)', $c['symbol'], jga_pc_name($targetPc)),
                        'detail' => '조성 안의 다른 코드를 임시 토닉으로 삼는 도미넌트입니다. 다음 코드의 3도·7도를 목표로 잡으세요.',
                    ];
                    $chords[$i]['tags'][] = 'secondary-dominant';
                }
            }
        }
        if ($p['quality'] === 'dim7') {
            $nextPc = $i + 1 < $n ? jga_pc(jga_parse_chord($chords[$i + 1]['symbol'])['root']) : null;
            if ($nextPc !== null) {
                $diff = (($nextPc - $rootPc) % 12 + 12) % 12;
                if ($diff === 1 || $diff === 2) {
                    $patterns[] = [
                        'type' => 'diminished-passing',
                        'start' => $i,
                        'end' => $i + 1,
                        'label' => sprintf('%s → %s : 패싱 디미니시드', $c['symbol'], $chords[$i + 1]['symbol']),
                        'detail' => '근음 없는 도미넌트 7(b9)처럼 동작하는 감7화음. 반음 또는 온음 위 코드로 해결됩니다.',
                    ];
                    $chords[$i]['tags'][] = 'diminished';
                }
            }
        }
        if (in_array('ii', $c['tags'], true)) {
            $chords[$i]['function'] = '서브도미넌트';
        }
    }

    // 제안 문장
    $suggestions = [];
    if ($patterns) {
        foreach (array_slice($patterns, 0, 4) as $pt) {
            $suggestions[] = $pt['label'] . ' — ' . $pt['detail'];
        }
    } else {
        $suggestions[] = '뚜렷한 ii-V-I 진행은 없습니다. 각 코드의 3도/7도를 연결하는 가이드톤 라인으로 접근해 보세요.';
    }

    return [
        'ok' => true,
        'input' => implode(' ', $symbols),
        'key' => $key,
        'chords' => $chords,
        'patterns' => $patterns,
        'suggestions' => $suggestions,
    ];
}

function jga_function_of(string $quality, int $relPc): string
{
    if ($relPc === 0) {
        return in_array($quality, ['m7', 'dim7'], true) ? '토닉' : '토닉';
    }
    if ($relPc === 7) {
        return '도미넌트';
    }
    if ($relPc === 2 || $relPc === 5) {
        return '서브도미넌트';
    }
    if ($relPc === 9 || $relPc === 4) {
        return '토닉 대리';
    }
    return '컬러 코드';
}

/* ---------------------------------------------------------------------
 * 리드시트 텍스트 -> 섹션/마디 구조
 * ------------------------------------------------------------------- */
function jga_parse_chart(string $text): array
{
    $sections = [];
    $current = null;
    $lines = preg_split('/\r\n|\r|\n/', $text);
    foreach ($lines as $line) {
        $line = trim($line);
        if ($line === '') {
            continue;
        }
        if (preg_match('/^\[(.+?)\]$/', $line, $m)) {
            if ($current) {
                $sections[] = $current;
            }
            $code = trim($m[1]);
            $current = ['code' => $code, 'label' => $code, 'measures' => []];
            continue;
        }
        if (preg_match('/^#+\s*(.+)$/', $line, $m)) {
            if ($current) {
                $sections[] = $current;
            }
            $code = trim($m[1]);
            $current = ['code' => $code, 'label' => $code, 'measures' => []];
            continue;
        }
        if ($current === null) {
            $current = ['code' => 'A', 'label' => 'A', 'measures' => []];
        }
        foreach (explode('|', $line) as $bar) {
            $bar = trim($bar);
            if ($bar === '') {
                continue;
            }
            $tokens = preg_split('/[\s,]+/', $bar);
            $tokens = array_values(array_filter($tokens, fn($t) => $t !== '' && $t !== '%'));
            if (!$tokens) {
                continue;
            }
            $current['measures'][] = ['chords' => $tokens];
        }
    }
    if ($current) {
        $sections[] = $current;
    }
    // 마디별 박자 배정 + '앞뒤 마디 문맥'으로 국소 조성 분석
    $out = [];
    $measureNo = 1;
    foreach ($sections as $sec) {
        $raw = $sec['measures'];
        $count = count($raw);
        $keyVotes = [];
        $measures = [];
        $chordIndexMap = [];
        for ($i = 0; $i < $count; $i++) {
            $window = $raw[$i]['chords'];
            for ($j = $i + 1; $j < min($count, $i + 2); $j++) {
                $window = array_merge($window, $raw[$j]['chords']);
            }
            $win = jga_analyze($window);
            $keyCenter = $win['ok'] ? $win['key']['center'] : '';
            $keyVotes[$keyCenter] = ($keyVotes[$keyCenter] ?? 0) + 1;
            $tokens = $raw[$i]['chords'];
            $n = count($tokens);
            $beats = $n > 0 ? 4.0 / $n : 4.0;
            $chords = [];
            foreach ($tokens as $k => $cSym) {
                $info = jga_chord_info($cSym);
                $c = $win['ok'] ? ($win['chords'][$k] ?? null) : null;
                $chords[] = [
                    'symbol' => $cSym,
                    'beat' => $k * $beats,
                    'beats' => $beats,
                    'root' => $info['root'],
                    'quality' => $info['quality'],
                    'roman' => $c['roman'] ?? '',
                    'function_label' => $c['function'] ?? '',
                    'scale' => $info['scale'],
                    'scale_alt' => '',
                    'guide_tones' => $info['guide_tones'],
                    'scale_notes' => $info['scale_notes'],
                ];
            }
            $measures[] = [
                'number' => $measureNo,
                'section' => $sec['code'],
                'key_center' => $keyCenter,
                'chords' => $chords,
                'chords_text' => implode(' ', $tokens),
                'analysis' => '',
                'voicing_hint' => '',
            ];
            $measureNo++;
        }
        arsort($keyVotes);
        $sectionKey = $keyVotes ? array_key_first($keyVotes) : '';
        $out[] = [
            'code' => $sec['code'],
            'label' => $sec['label'],
            'key_center' => $sectionKey,
            'start' => $measureNo - count($measures),
            'end' => $measureNo - 1,
            'measures' => $measures,
        ];
    }
    return $out;
}
