<?php
defined('MYAAC') or die('Direct access not allowed!');
/*
 * Countdown strip (design v2). Included from template.php on the landing
 * page only. Renders NOTHING unless $config['launch_datetime'] (template
 * config.php) holds a future date — no config, no markup, no fake dates.
 */
$f2_launch = trim((string)($config['launch_datetime'] ?? ''));
$f2_ts = ($f2_launch !== '') ? strtotime($f2_launch) : false;
if ($f2_ts !== false && $f2_ts > time()) :
	$f2_label = (string)($config['launch_label'] ?? 'Server start');
?>
<section class="f2cd" data-target="<?php echo date('c', $f2_ts); ?>" aria-label="Countdown">
	<div class="f2cd-label">
		<span class="f2cd-label-text"><?php echo htmlspecialchars($f2_label, ENT_QUOTES, 'UTF-8'); ?></span>
		<span class="f2cd-label-date"><?php echo htmlspecialchars(date('j F Y, H:i', $f2_ts), ENT_QUOTES, 'UTF-8'); ?></span>
	</div>
	<div class="f2cd-units">
		<div class="f2cd-unit"><span class="f2cd-num" data-f2cd="d">0</span><span class="f2cd-unit-label">Days</span></div>
		<div class="f2cd-unit"><span class="f2cd-num" data-f2cd="h">00</span><span class="f2cd-unit-label">Hours</span></div>
		<div class="f2cd-unit"><span class="f2cd-num" data-f2cd="m">00</span><span class="f2cd-unit-label">Minutes</span></div>
		<div class="f2cd-unit"><span class="f2cd-num" data-f2cd="s">00</span><span class="f2cd-unit-label">Seconds</span></div>
	</div>
</section>
<script type="text/javascript">
(function () {
	var el = document.querySelector('.f2cd');
	if (!el) return;
	var target = new Date(el.getAttribute('data-target')).getTime();
	if (isNaN(target)) { el.style.display = 'none'; return; }
	var fields = {
		d: el.querySelector('[data-f2cd="d"]'),
		h: el.querySelector('[data-f2cd="h"]'),
		m: el.querySelector('[data-f2cd="m"]'),
		s: el.querySelector('[data-f2cd="s"]')
	};
	function pad(n) { return (n < 10 ? '0' : '') + n; }
	function tick() {
		var diff = target - Date.now();
		if (diff <= 0) { el.style.display = 'none'; clearInterval(timer); return; }
		var sec = Math.floor(diff / 1000);
		fields.d.textContent = Math.floor(sec / 86400);
		fields.h.textContent = pad(Math.floor(sec % 86400 / 3600));
		fields.m.textContent = pad(Math.floor(sec % 3600 / 60));
		fields.s.textContent = pad(sec % 60);
	}
	var timer = setInterval(tick, 1000);
	tick();
})();
</script>
<?php endif; ?>
