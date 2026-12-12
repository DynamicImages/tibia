#!/bin/sh
# behavior_samples retention: delete rows older than 30 days, batched.
# Live VPS cron (daily): runs as marketin against live MariaDB socket.
# Observe-only data; safe to run anytime. Exits 0 even if table missing.
MYSQL=/usr/local/bin/mysql
SOCK=/volumes/bulk/marketin/mysql-data/mysql.sock
DB=forgottenserver
CUTOFF=$(( $(date +%s) - 30 * 86400 ))
# Batched delete loop: 10k rows/pass, stop when a pass deletes nothing.
while :; do
  OUT=$("$MYSQL" --socket="$SOCK" -u root "$DB" -N -e \
    "DELETE FROM behavior_samples WHERE ts < $CUTOFF LIMIT 10000; SELECT ROW_COUNT();" 2>/dev/null) || exit 0
  [ "$OUT" = "0" ] && break
done
exit 0
