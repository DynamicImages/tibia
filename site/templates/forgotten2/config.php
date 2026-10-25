<?php
$config['menu_default_links_color'] = '#EDE7D7';

// max 7 menus for forgotten2
$config['menu_categories'] = [
	MENU_CATEGORY_NEWS => ['id' => 'news', 'name' => 'Latest News'],
	// you can add custom menu by uncommenting this
	// after doing it, go to admin panel -> Menus and add your entries for this category
	// tip: you can move it up/down to show it on specific position
	//7 => array('id' => 'testing', 'name' => 'Test Menu 1'),
	//8 => array('id' => 'testing2', 'name' => 'Test Menu 2'),
	MENU_CATEGORY_ACCOUNT => ['id' => 'account', 'name' => 'Account'],
	MENU_CATEGORY_COMMUNITY => ['id' => 'community', 'name' => 'Community'],
	MENU_CATEGORY_LIBRARY => ['id' => 'library', 'name' => 'Library'],
	MENU_CATEGORY_SHOP => ['id' => 'shops', 'name' => 'Shop']
];

$config['menus'] = require __DIR__ . '/menus.php';

// ---- Launch countdown (design v2) ----------------------------------------
// Set to a date/time string, e.g. '2026-11-06 18:00:00', to show the
// countdown strip on the landing page. Leave EMPTY to hide it entirely:
// the site must never publish a date the owner has not chosen.
// This one line is the only place the date lives.
$config['launch_datetime'] = '';
$config['launch_label'] = 'Server start';
