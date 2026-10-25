<?php
/**
 * RevScript Spells parser — pure PHP, no php-lua, no Lua execution.
 *
 * Reads Mateuzkl/TFS 1.x RevScript spell files from
 *   <datapack>/data/scripts/spells/<category>/*.lua
 * and extracts the Spell("instant"|"rune") definition from each file
 * with regular expressions, mirroring the validated Python prototype
 * (spells-parser-prototype.py, 876 spells from 882 files).
 *
 * Files with no Spell() definition are skipped, not faked:
 *   #example.lua (template), spells_monsters/gaz_functions.lua (helper),
 *   support/mentor_other.lua (removed spell, comment only),
 *   soulpit/soulpit_*.lua (boss-spell effects, no Spell() wrapper).
 *
 * Fields a spell file does not define are simply absent from its array.
 * That is real: monster/house/system spells genuinely have no level or
 * mana in their files. Do not backfill invented values.
 */
declare(strict_types=1);

class RevscriptSpells
{
    /** @return array<int, array<string, mixed>> spells, sorted by file path */
    public static function parseDirectory(string $spellsDir): array
    {
        $files = [];
        $it = new RecursiveIteratorIterator(
            new RecursiveDirectoryIterator($spellsDir, FilesystemIterator::SKIP_DOTS)
        );
        foreach ($it as $file) {
            if (strtolower($file->getExtension()) === 'lua') {
                $files[] = $file->getPathname();
            }
        }
        sort($files, SORT_STRING);

        $spells = [];
        foreach ($files as $path) {
            $spell = self::parseFile($path, $spellsDir);
            if ($spell !== null) {
                $spells[] = $spell;
            }
        }
        return $spells;
    }

    /** @return array<string, mixed>|null null when the file defines no Spell() */
    public static function parseFile(string $path, string $spellsDir = ''): ?array
    {
        $text = @file_get_contents($path);
        if ($text === false) {
            return null;
        }
        if (!preg_match('/local\s+(\w+)\s*=\s*Spell\("([^"]+)"\)/', $text, $def)) {
            return null;
        }
        [$full, $var, $type] = $def;

        $spell = ['type' => $type];
        $spell['file'] = $spellsDir !== ''
            ? ltrim(str_replace($spellsDir, '', $path), '/')
            : basename($path);

        foreach (explode("\n", $text) as $line) {
            if (!preg_match('/^\s*(\w+):(\w+)\((.*)\)\s*$/', $line, $call)) {
                continue;
            }
            if ($call[1] !== $var || $call[2] === 'onCastSpell') {
                continue;
            }
            $method = $call[2];
            $raw = trim($call[3]);
            if ($method === 'cooldown' || $method === 'groupCooldown') {
                // Handles both `2 * 1000` and `"2000"`.
                preg_match_all('/\d+/', $raw, $nums);
                $nums = $nums[0];
                $spell[$method] = count($nums) >= 2
                    ? (int) $nums[0] * (int) $nums[1]
                    : (count($nums) === 1 ? (int) $nums[0] : $raw);
            } elseif ($method === 'vocation') {
                preg_match_all('/"([^"]*)"/', $raw, $vocs);
                $spell[$method] = $vocs[1];
            } else {
                $spell[$method] = self::parseValue($raw);
            }
        }
        return $spell;
    }

    private static function parseValue(string $raw)
    {
        if (preg_match('/^-?\d+$/', $raw)) {
            return (int) $raw;
        }
        if ($raw === 'true') {
            return true;
        }
        if ($raw === 'false') {
            return false;
        }
        preg_match_all('/"([^"]*)"/', $raw, $strs);
        if (count($strs[1]) === 1) {
            return $strs[1][0];
        }
        if (count($strs[1]) > 1) {
            return $strs[1];
        }
        return $raw;
    }

    /** Filter helper shared by the page and the standalone renderer. */
    public static function filter(array $spells, string $query, string $type, string $vocation): array
    {
        // strtolower, not mb_strtolower: keeps the parser free of the
        // mbstring extension, which a bare php-cli may not have.
        $query = strtolower(trim($query));
        return array_values(array_filter($spells, static function ($s) use ($query, $type, $vocation) {
            if ($type !== '' && ($s['type'] ?? '') !== $type) {
                return false;
            }
            if ($vocation !== '' && !in_array($vocation, $s['vocation'] ?? [], true)) {
                return false;
            }
            if ($query !== '') {
                $hay = strtolower(($s['name'] ?? '') . ' ' . ($s['words'] ?? ''));
                if (strpos($hay, $query) === false) {
                    return false;
                }
            }
            return true;
        }));
    }
}
