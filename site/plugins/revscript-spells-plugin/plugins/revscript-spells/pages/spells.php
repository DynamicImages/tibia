<?php
/**
 * RevScript Spells page — intended route: /spells
 *
 * STAGING CHECK (unproven until a staging MyAAC exists): MyAAC core
 * already ships a /spells route. Whether this plugin page overrides it
 * or core wins is decided by MyAAC's route priority on staging. If core
 * wins, the fallback is to link this page under its plugin route
 * instead of replacing core, or to rename the file — do NOT patch core
 * to force it. Record the staging result in README.md before any
 * live decision.
 *
 * Runs inside MyAAC when $twig is available, and falls back to plain
 * HTML otherwise (including when the Twig template cannot be resolved).
 * Never touches the database. Reads datapack Lua files only.
 */
require_once __DIR__ . '/../src/RevscriptSpells.php';

function revscript_spells_datapack_path(): string
{
    $cfg = __DIR__ . '/../src/config.php';
    if (is_file($cfg)) {
        $conf = require $cfg;
        if (is_array($conf) && !empty($conf['datapack_path'])) {
            return (string) $conf['datapack_path'];
        }
    }
    global $config;
    if (isset($config['server_path']) && $config['server_path'] !== '') {
        return (string) $config['server_path'];
    }
    if (function_exists('config')) {
        try {
            $v = config('server_path');
            if (is_string($v) && $v !== '') {
                return $v;
            }
        } catch (Throwable $e) {
            // fall through to env / error below
        }
    }
    $env = getenv('REVSCRIPT_SPELLS_DATAPACK');
    return $env !== false ? (string) $env : '';
}

function revscript_spells_render_html(array $spells, int $total, string $error): string
{
    $e = static fn($v) => htmlspecialchars((string) $v, ENT_QUOTES, 'UTF-8');
    $out = '<h2>Spells</h2>';
    if ($error !== '') {
        return $out . '<p class="error">' . $e($error) . '</p>';
    }
    $out .= '<p>' . count($spells) . ' of ' . $total . ' spells shown. '
        . 'Fields a spell file does not define are shown as &mdash;.</p>';
    $out .= '<table class="spells"><thead><tr>'
        . '<th>Name</th><th>Words</th><th>Type</th><th>Level</th>'
        . '<th>Mana</th><th>Soul</th><th>Vocations</th></tr></thead><tbody>';
    foreach ($spells as $s) {
        $out .= '<tr><td>' . $e($s['name'] ?? '') . '</td>'
            . '<td>' . $e($s['words'] ?? '') . '</td>'
            . '<td>' . $e($s['type'] ?? '') . '</td>'
            . '<td>' . (isset($s['level']) ? $e($s['level']) : '&mdash;') . '</td>'
            . '<td>' . (isset($s['mana']) ? $e($s['mana']) : '&mdash;') . '</td>'
            . '<td>' . (isset($s['soul']) ? $e($s['soul']) : '&mdash;') . '</td>'
            . '<td>' . $e(implode(', ', $s['vocation'] ?? [])) . '</td></tr>';
    }
    return $out . '</tbody></table>';
}

$datapack = revscript_spells_datapack_path();
$spellsDir = $datapack !== '' ? rtrim($datapack, '/') . '/data/scripts/spells' : '';
$error = '';
$allSpells = [];
if ($spellsDir === '' || !is_dir($spellsDir)) {
    $error = 'Spells directory not configured or not found. '
        . 'Set datapack_path in plugins/revscript-spells/src/config.php '
        . 'to the staging datapack root (the directory containing data/).';
} else {
    $allSpells = RevscriptSpells::parseDirectory($spellsDir);
    usort($allSpells, static fn($a, $b) => strcasecmp($a['name'] ?? '', $b['name'] ?? ''));
}

$q = isset($_GET['q']) ? (string) $_GET['q'] : '';
$type = isset($_GET['type']) ? (string) $_GET['type'] : '';
$vocation = isset($_GET['vocation']) ? (string) $_GET['vocation'] : '';
$shown = RevscriptSpells::filter($allSpells, $q, $type, $vocation);

$vocations = [];
foreach ($allSpells as $s) {
    foreach ($s['vocation'] ?? [] as $v) {
        $vocations[$v] = true;
    }
}
ksort($vocations);

$vars = [
    'spells' => $shown,
    'total' => count($allSpells),
    'error' => $error,
    'q' => $q,
    'type' => $type,
    'vocation' => $vocation,
    'vocations' => array_keys($vocations),
];

$rendered = false;
if (isset($twig) && is_object($twig) && method_exists($twig, 'display')) {
    try {
        $twig->display('revscript-spells/templates/spells.html.twig', $vars);
        $rendered = true;
    } catch (Throwable $e) {
        // Twig template path is a staging check, not a page failure:
        // fall back to plain HTML below.
        $rendered = false;
    }
}
if (!$rendered) {
    echo revscript_spells_render_html($shown, count($allSpells), $error);
}
