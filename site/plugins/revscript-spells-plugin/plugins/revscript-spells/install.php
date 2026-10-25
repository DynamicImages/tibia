<?php
/**
 * RevScript Spells — install script.
 *
 * Deliberately a no-op beyond a PHP version guard:
 *  - creates NO database tables,
 *  - modifies NO core MyAAC files,
 *  - touches NO live-site patches (database.php, login.php, Caddyfile),
 *  - registers NO menu automatically.
 *
 * After installing on a STAGING copy, set the datapack path in
 * src/config.php (or MyAAC's server_path) and add a menu link to
 * /spells by hand in the Admin Panel. See README.md.
 * Uninstall = Admin Panel uninstall, which deletes this plugin only.
 */
if (version_compare(PHP_VERSION, '8.1', '<')) {
    throw new RuntimeException('RevScript Spells requires PHP 8.1 or higher.');
}
return true;
