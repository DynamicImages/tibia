<?php
defined('MYAAC') or die('Direct access not allowed!');

global $logged, $account_logged;
$isLanding = (defined('PAGE') && PAGE === 'news');
$serverName = $config['lua']['serverName'];
?>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
	<head>
		<meta name="viewport" content="width=device-width, initial-scale=1.0" />
		<?php echo template_place_holder('head_start'); ?>
		<link rel="icon" type="image/svg+xml" href="<?php echo $template_path; ?>/images/emblem.svg" />
		<link rel="preconnect" href="https://fonts.googleapis.com" />
		<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="crossorigin" />
		<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Marcellus&amp;family=Alegreya+Sans:ital,wght@0,400;0,500;0,700;1,400&amp;display=swap" type="text/css" />
		<link rel="stylesheet" href="<?php echo $template_path; ?>/style.css" type="text/css" />
		<link rel="stylesheet" href="<?php echo $template_path; ?>/mobile.css" type="text/css" />
		<script type="text/javascript">
			<?php
				$menus = get_template_menus();

				$twig->display('menu.js.html.twig', ['menus' => $menus]);
			?>
		</script>
		<script type="text/javascript" src="tools/basic.js"></script>
		<script type="text/javascript">
			<?php require 'javascript.php'; ?>
		</script>
		<?php echo template_place_holder('head_end'); ?>
	</head>

	<body onload="initMenu();">
		<?php echo template_place_holder('body_start'); ?>
		<div id="top"></div>

		<!-- Utility bar: live status + account shortcuts -->
		<div id="utilitybar">
			<div class="ub-inner">
				<div class="ub-status">
					<?php if($status['online']) : ?>
					<span class="ub-dot"></span> Server online &raquo; <?php echo $status['players']; ?> / <?php echo $status['playersMax']; ?> players in game
					<?php else : ?>
					<span class="ub-dot ub-dot-off"></span> Server offline
					<?php endif; ?>
				</div>
				<div class="ub-links">
					<?php if(!empty($logged)) : ?>
					<a href="<?php echo getLink('account/manage'); ?>">My Account</a>
					<a href="<?php echo getLink('account/logout'); ?>">Logout</a>
					<?php else : ?>
					<a href="<?php echo getLink('account/manage'); ?>">Login</a>
					<a href="<?php echo getLink('account/create'); ?>">Create Account</a>
					<?php endif; ?>
				</div>
			</div>
		</div>

		<div id="page">
		<!-- Keep all on center of browser -->

			<!-- Header: emblem + wordmark + primary nav -->
			<header id="siteheader"<?php echo $isLanding ? '' : ' class="with-band"'; ?>>
				<div class="brand">
					<a class="brand-link" href="<?php echo getLink('news'); ?>">
						<img class="brand-emblem" src="<?php echo $template_path; ?>/images/emblem.svg" alt="" width="46" height="46" />
						<span class="brand-text">
							<span class="brand-name"><?php echo $serverName; ?></span>
							<span class="brand-tagline">Tibia 8.6 Open Server</span>
						</span>
					</a>
				</div>

				<!-- Menu Section (tab mechanism preserved from kathrine/forgotten) -->
				<div id="tabs">
					<?php
					foreach($config['menu_categories'] as $id => $cat) {
						if (($id != MENU_CATEGORY_SHOP || $config['gifts_system']) && isset($menus[$id])) { ?>
					<span id="<?php echo $cat['id']; ?>" class="tab" onclick="menuSwitch('<?php echo $cat['id']; ?>');"><?php echo $cat['name']; ?></span>
					<?php
						}
					}
					?>
				</div>

				<div id="mainsubmenu">
					<?php
					foreach($menus as $category => $menu) {
						if(!isset($menus[$category])) {
							continue;
						}

						echo '<div id="' . $config['menu_categories'][$category]['id'] . '-submenu">';

						$size = count($menus[$category]);
						$i = 0;

						foreach($menus[$category] as $link) {
							echo '<a href="' . $link['link_full'] . '" ' . $link['target_blank'] . ' ' . $link['style_color'] . '>' . $link['name'] . '</a>';

							if(++$i != $size) {
								echo '<span class="separator">|</span>';
							}
						}

						echo '</div>';
					}
					?>
				</div>
				<!-- End -->
			</header>
			<!-- End header -->

			<?php if($isLanding) : ?>
			<!-- Hero (landing page only) -->
			<section id="hero">
				<div class="hero-inner">
					<div class="hero-main">
						<h1 class="hero-title">An old world, kept.</h1>
						<p class="hero-pitch"><?php echo $serverName; ?> is a faithful Tibia 8.6 open server, currently being prepared for beta testing. Accounts and characters created now are kept — create yours and be ready when the beta begins.</p>
						<div class="hero-ctas">
							<a class="btn-gold" href="<?php echo getLink('account/create'); ?>">Create Account</a>
							<a class="btn-ghost" href="<?php echo getLink('downloads'); ?>">Download Client</a>
						</div>
						<div class="hero-status">
							<?php
							if($status['online'])
								echo '
								<span class="status-online"><b>Server Online</b></span> &raquo;
								Players Online: ' . $status['players'] . ' / ' . $status['playersMax'] . ' &raquo;
								Monsters: ' . $status['monsters'] . ' &raquo; Uptime: ' . (isset($status['uptimeReadable']) ? $status['uptimeReadable'] : 'Unknown') . '';
							else
								echo '<span class="status-offline"><b>Server Offline</b></span>';
							?>
						</div>
					</div>

					<!-- Login card: the real MyAAC login form -->
					<aside class="login-card">
						<h2 class="login-card-title">My account</h2>
						<?php if(!empty($logged) && isset($account_logged) && $account_logged->isLoaded()) :
							$accLabel = (defined('USE_ACCOUNT_NAME') && USE_ACCOUNT_NAME) ? $account_logged->getName() : $account_logged->getId();
						?>
						<p class="login-card-user"><?php echo htmlspecialchars((string)$accLabel, ENT_QUOTES, 'UTF-8'); ?></p>
						<ul class="login-card-links">
							<li><a href="<?php echo getLink('account/manage'); ?>">Account Management</a></li>
							<li><a href="<?php echo getLink('gifts'); ?>">Shop Offer</a></li>
							<li><a href="<?php echo getLink('account/logout'); ?>">Logout</a></li>
						</ul>
						<?php else : ?>
						<form action="<?php echo getLink('account/manage'); ?>" method="post" class="login-card-form">
							<?php echo csrf(); ?>
							<label class="login-card-label" for="f2-account">Account name</label>
							<input id="f2-account" type="text" name="account_login" maxlength="30" autocomplete="username" />
							<label class="login-card-label" for="f2-password">Password</label>
							<input id="f2-password" type="password" name="password_login" maxlength="29" autocomplete="current-password" />
							<label class="login-card-remember"><input type="checkbox" name="remember_me" value="true" /> Remember me</label>
							<button type="submit" name="Submit" class="btn-gold btn-block">Login</button>
						</form>
						<div class="login-card-foot">
							<a href="<?php echo getLink('account/create'); ?>">Create account</a>
							<a href="<?php echo getLink('account/lost'); ?>">Lost account?</a>
						</div>
						<?php endif; ?>
					</aside>
				</div>
			</section>

			<?php include __DIR__ . '/countdown.php'; ?>
			<?php else : ?>
			<!-- Status line (interior pages; the landing carries it in the hero) -->
			<div id="statusbar">
				<?php
				if($status['online'])
					echo '
					<span class="status-online"><b>Server Online</b></span> &raquo;
					Players Online: ' . $status['players'] . ' / ' . $status['playersMax'] . ' &raquo;
					Monsters: ' . $status['monsters'] . ' &raquo; Uptime: ' . (isset($status['uptimeReadable']) ? $status['uptimeReadable'] : 'Unknown') . '';
				else
					echo '<span class="status-offline"><b>Server Offline</b></span>';
				?>
			</div>
			<?php endif; ?>

			<!-- Content Section -->
			<div id="content">
				<div id="margins">
					<table cellpadding="0" cellspacing="0" border="0" width="100%">
						<tr>
							<td class="crumb"><a href="<?php echo getLink('news'); ?>">« <?php echo $serverName; ?></a> &raquo; <?php echo $title; ?></td>
						</tr>
					</table>
					<hr noshade="noshade" size="1" />
					<div class="Content"><div id="ContentHelper">
					<?php echo tickers() . template_place_holder('center_top') . $content; ?>
					</div></div>
				</div>
			</div>
			<div id="content-bot"></div>
			<div id="copyrights">
				<p><?php echo template_footer(); ?></p>
<?php
	if($config['template_allow_change'])
		 echo '<span class="template-selector-label">Template:</span><br/>' . template_form();
 ?>
			</div>
			<!-- End -->

		<!-- End -->
		</div>
		<?php echo template_place_holder('body_end'); ?>
	</body>
</html>
