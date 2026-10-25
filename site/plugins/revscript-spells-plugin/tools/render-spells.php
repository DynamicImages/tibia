<?php
/**
 * Standalone renderer — NOT MyAAC. It proves the page's HTML output
 * (columns, spot checks, filters) without a MyAAC install, using the
 * same parser and the same fallback HTML function as pages/spells.php.
 * A MyAAC-integrated render is a separate staging proof, still owed.
 * Usage: php tools/render-spells.php [datapack-root] [output-html]
 */
declare(strict_types=1);
require __DIR__ . '/../plugins/revscript-spells/src/RevscriptSpells.php';

$root = $argv[1] ?? (getenv('HOME') . '/workspace/projects/tibia-server/mateuzkl-86');
$out = $argv[2] ?? __DIR__ . '/spells-standalone.html';
$spellsDir = rtrim($root, '/') . '/data/scripts/spells';
$all = RevscriptSpells::parseDirectory($spellsDir);
usort($all, static fn($a, $b) => strcasecmp($a['name'] ?? '', $b['name'] ?? ''));

$e = static fn($v) => htmlspecialchars((string) $v, ENT_QUOTES, 'UTF-8');
$html = "<!doctype html>\n<html><head><meta charset=\"utf-8\"><title>Spells (standalone proof)</title></head><body>\n";
$html .= '<h2>Spells</h2><p>' . count($all) . ' spells.</p>';
$html .= '<table><thead><tr><th>Name</th><th>Words</th><th>Type</th><th>Level</th><th>Mana</th><th>Soul</th><th>Vocations</th></tr></thead><tbody>';
foreach ($all as $s) {
    $html .= '<tr><td>' . $e($s['name'] ?? '') . '</td><td>' . $e($s['words'] ?? '') . '</td>'
        . '<td>' . $e($s['type'] ?? '') . '</td>'
        . '<td>' . (isset($s['level']) ? $e($s['level']) : '&mdash;') . '</td>'
        . '<td>' . (isset($s['mana']) ? $e($s['mana']) : '&mdash;') . '</td>'
        . '<td>' . (isset($s['soul']) ? $e($s['soul']) : '&mdash;') . '</td>'
        . '<td>' . $e(implode(', ', $s['vocation'] ?? [])) . '</td></tr>';
}
$html .= "</tbody></table>\n</body></html>\n";
file_put_contents($out, $html);
echo "spells: " . count($all) . "  wrote: $out (" . filesize($out) . " bytes)\n";
