#!/bin/bash
# provision.sh — rebuild the Tibia server runtime after a VM replacement.
# Everything outside ~ is wiped on VM swap: apt packages, MariaDB, /usr/local.
# This script restores all of it idempotently. Run with sudo.
set -euo pipefail

# Resolve paths from the script's own location (sudo changes $HOME to /root)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TIBIA_DIR="$(dirname "$SCRIPT_DIR")"
SERVER_DIR="$TIBIA_DIR/mateuzkl-86"

echo "=== [1/4] apt dependencies ==="
# skip translation downloads: full i18n lists are hundreds of MB on fresh VMs
echo 'Acquire::Languages "none";' > /etc/apt/apt.conf.d/99-nolanguages
apt-get update -qq
apt-get install -y -qq \
  build-essential cmake ninja-build pkg-config \
  libssl-dev zlib1g-dev libasio-dev \
  libfmt-dev libspdlog-dev libabsl-dev libpugixml-dev \
  libmimalloc-dev \
  libmariadb-dev-compat \
  mariadb-server mariadb-client curl unzip > /dev/null
echo "apt done"

echo "=== [2/4] MariaDB ==="
systemctl enable --now mariadb 2>/dev/null || service mariadb start || true
# wait for socket
for i in $(seq 1 30); do
  mysqladmin ping --silent 2>/dev/null && break
  sleep 1
done
mysqladmin ping 2>&1 | head -1

echo "=== [3/4] database + schema ==="
DB="forgottenserver"
SCHEMA="$SERVER_DIR/schema.sql"
mysql -e "CREATE DATABASE IF NOT EXISTS \`$DB\` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
mysql -e "CREATE USER IF NOT EXISTS 'forgottenserver'@'localhost' IDENTIFIED BY '';"
mysql -e "ALTER USER 'forgottenserver'@'localhost' IDENTIFIED BY '';"
mysql -e "GRANT ALL PRIVILEGES ON \`$DB\`.* TO 'forgottenserver'@'localhost'; FLUSH PRIVILEGES;"
# import schema only if accounts table missing (fresh DB)
if ! mysql -D "$DB" -e "SHOW TABLES LIKE 'accounts';" 2>/dev/null | grep -q accounts; then
  echo "importing schema..."
  mysql -D "$DB" < "$SCHEMA"
else
  echo "schema already present, skipping import"
fi

echo "=== [4/4] seed: RL towns + test account/character ==="
mysql -D "$DB" <<'EOF'
INSERT IGNORE INTO accounts (id, name, password, type) VALUES
  (1, '1', '356a192b7913b04c54574d18c28d46e6395428ab', 5);
DELETE FROM towns;
INSERT INTO towns (id, name, posx, posy, posz) VALUES
  (1, 'Thais', 32369, 32241, 7),
  (2, 'Carlin', 32387, 31820, 7),
  (3, 'Venore', 32957, 32076, 7),
  (4, 'Kazordoon', 32649, 31925, 7),
  (5, 'Darashia', 33270, 32428, 7),
  (6, 'Edron', 33173, 31764, 7),
  (7, 'Ankrahmun', 33193, 32855, 7),
  (8, 'Port Hope', 32595, 32744, 7),
  (9, 'Liberty Bay', 32298, 32892, 7),
  (10, 'Yalahar', 32787, 31276, 7),
  (11, 'Rookgaard', 32097, 32219, 7);
INSERT IGNORE INTO players (id, name, group_id, account_id, level, vocation, health, healthmax,
  experience, looktype, maglevel, mana, manamax, town_id, posx, posy, posz, cap, sex) VALUES
  (2, 'Patch', 1, 1, 8, 4, 185, 185, 4200, 128, 0, 90, 90, 1, 32369, 32241, 7, 400, 1);
EOF

echo "=== verify shared libs ==="
ldd "$SERVER_DIR/tfs" 2>/dev/null | grep "not found" || echo "all shared libs present"
echo "PROVISION COMPLETE"
