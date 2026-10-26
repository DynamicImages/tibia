<?php
/**
 * RevScript Spells — staging configuration.
 *
 * Set 'datapack_path' to the STAGING datapack root, i.e. the directory
 * that contains the `data/` folder (e.g. /var/www/staging/mateuzkl-86).
 * The parser then reads <datapack_path>/data/scripts/spells/.
 *
 * Leave it empty to let the page fall back to MyAAC's server_path
 * setting, if that setting is available in the MyAAC context.
 *
 * NEVER point this at the live datapack from a staging install, and
 * never commit a live server path here.
 */
return [
    'datapack_path' => '',
];
