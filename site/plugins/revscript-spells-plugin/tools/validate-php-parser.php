<?php
/**
 * Validate the PHP parser against the Python prototype output.
 * Usage: php tools/validate-php-parser.php [datapack-root] [python-json]
 * Exit 0 only if: count matches, every Python spell matches by file on
 * type/name/words/level/mana/soul/id/group/vocation, and the 6 skipped
 * files appear in neither output. Spot checks are printed, not assumed.
 */
declare(strict_types=1);
require __DIR__ . '/../plugins/revscript-spells/src/RevscriptSpells.php';

$root = $argv[1] ?? (getenv('HOME') . '/workspace/projects/tibia-server/mateuzkl-86');
$pyJson = $argv[2] ?? __DIR__ . '/../spells-parsed.json';
if (!is_file($pyJson)) {
    $pyJson = getenv('HOME') . '/workspace/projects/tibia-server/myaac-overhaul/spells-parsed.json';
}
$spellsDir = rtrim($root, '/') . '/data/scripts/spells';
$php = RevscriptSpells::parseDirectory($spellsDir);
$py = json_decode(file_get_contents($pyJson), true);

$byFile = [];
foreach ($php as $s) {
    $byFile[$s['file']] = $s;
}
$fields = ['type', 'name', 'words', 'level', 'mana', 'soul', 'id', 'group', 'vocation'];
$mismatches = [];
foreach ($py as $p) {
    $f = $p['file'];
    if (!isset($byFile[$f])) {
        $mismatches[] = "$f: missing from PHP output";
        continue;
    }
    foreach ($fields as $k) {
        $pv = $p[$k] ?? null;
        $hv = $byFile[$f][$k] ?? null;
        if ($pv !== $hv) {
            $mismatches[] = "$f: $k python=" . json_encode($pv) . " php=" . json_encode($hv);
        }
    }
}
$extra = array_diff(array_keys($byFile), array_column($py, 'file'));
$skipped = ['#example.lua', 'soulpit/soulpit_intensehex.lua', 'soulpit/soulpit_opressor.lua',
    'soulpit/soulpit_powerless.lua', 'spells_monsters/gaz_functions.lua', 'support/mentor_other.lua'];
$skippedLeaked = array_filter($skipped, fn($f) => isset($byFile[$f]));

echo "python spells: " . count($py) . "  php spells: " . count($php) . "\n";
echo "instant: " . count(array_filter($php, fn($s) => $s['type'] === 'instant'))
    . "  rune: " . count(array_filter($php, fn($s) => $s['type'] === 'rune')) . "\n";
echo "field mismatches: " . count($mismatches) . "\n";
foreach (array_slice($mismatches, 0, 20) as $m) {
    echo "  $m\n";
}
echo "php-only files: " . count($extra) . " " . json_encode(array_values($extra)) . "\n";
echo "skipped files leaked into php output: " . count($skippedLeaked) . " " . json_encode(array_values($skippedLeaked)) . "\n";

echo "\nSpot checks (by file):\n";
foreach (['conjuring/animate_dead_rune.lua', 'conjuring/explosion_rune.lua',
          'conjuring/ultimate_healing_rune.lua', 'runes/explosion_rune.lua'] as $f) {
    $s = $byFile[$f] ?? null;
    echo "  $f => " . json_encode($s) . "\n";
}
$ok = count($py) === count($php) && $mismatches === [] && $extra === [] && $skippedLeaked === [];
echo $ok ? "\nVALIDATION: PASS\n" : "\nVALIDATION: FAIL\n";
exit($ok ? 0 : 1);
