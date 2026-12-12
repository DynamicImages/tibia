-- behavior_samples — bot-detector movement trace (observe-only).
-- One row per online player per 5 s tick, written by behavior_sampler.lua
-- (same directory). Labels applied at read time; hook always writes NULL.
-- Retention: 30 days raw, daily prune cron (behavior_samples_prune.sh).
-- x/y UNSIGNED: live map x reaches 33404 > signed SMALLINT max 32767.

CREATE TABLE IF NOT EXISTS `behavior_samples` (
  `id` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `player_id` INT UNSIGNED NOT NULL,
  `ts` INT UNSIGNED NOT NULL,
  `x` SMALLINT UNSIGNED NOT NULL,
  `y` SMALLINT UNSIGNED NOT NULL,
  `z` TINYINT UNSIGNED NOT NULL,
  `direction` TINYINT UNSIGNED NOT NULL,
  `health` INT NOT NULL,
  `mana` INT NOT NULL,
  `level` SMALLINT UNSIGNED NOT NULL,
  `vocation` TINYINT UNSIGNED NOT NULL,
  `target_id` INT UNSIGNED NOT NULL DEFAULT 0,
  `label` ENUM('bot','human') NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `player_ts` (`player_id`, `ts`),
  KEY `ts` (`ts`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
