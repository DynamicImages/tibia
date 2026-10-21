#!/bin/bash
# Tibia 8.6 Server Startup Script
# Uses persistent libraries from ~/workspace/local/tfs-libs/lib/
# Survives VM swaps (libraries are in workspace, not apt)

set -e

# 2026-10-13: the stack is systemd-managed now (tibia-mariadb.service,
# tibia-tfs.service, installed via ~/workspace/systemd/install.sh and
# reinstalled after every VM swap by the infra-supervisor cron).
# This script is the manual fallback — it refuses to double-start.
if systemctl is-active -q tibia-mariadb.service 2>/dev/null || systemctl is-active -q tibia-tfs.service 2>/dev/null; then
    echo "Stack is managed by systemd (tibia-mariadb/tibia-tfs active)."
    echo "Use: sudo systemctl stop|start|restart tibia-mariadb tibia-tfs"
    exit 0
fi

TFS_HOME="/home/hatch/workspace/projects/tibia-server/mateuzkl-86"
LIBS_DIR="/home/hatch/workspace/local/tfs-libs/lib"
MARIADB_HOME="/home/hatch/workspace/local/mariadb"

export LD_LIBRARY_PATH="$LIBS_DIR:$HOME/.local/lib:$LD_LIBRARY_PATH"
# 2026-10-21: absl 2206 libs (libabsl_city, libabsl_low_level_hash) live in
# ~/.local/lib, not tfs-libs — without this path ./tfs fails to start.

# Check libraries exist
if [ ! -d "$LIBS_DIR" ]; then
    echo "ERROR: Libraries not found at $LIBS_DIR"
    echo "Run the library setup first."
    exit 1
fi

# Start MariaDB
echo "Starting MariaDB..."
$MARIADB_HOME/sbin/mariadbd \
  --datadir="$MARIADB_HOME/data" \
  --socket="$MARIADB_HOME/mysql.sock" \
  --pid-file="$MARIADB_HOME/mysqld.pid" \
  --port=3306 \
  --user=root > /tmp/mariadb.log 2>&1 &
sleep 5

if ! pgrep -f "mariadbd.*$MARIADB_HOME" > /dev/null; then
    echo "ERROR: MariaDB failed to start. Check /tmp/mariadb.log"
    exit 1
fi
echo "MariaDB running."

# Start TFS
echo "Starting TFS..."
cd "$TFS_HOME"
./tfs > /tmp/tfs.log 2>&1 &
sleep 10

if pgrep -f "$TFS_HOME/tfs" > /dev/null; then
    echo "TFS running."
    echo ""
    echo "◆ Server startup complete ◆"
else
    echo "ERROR: TFS failed to start. Check /tmp/tfs.log"
    tail -20 /tmp/tfs.log
    exit 1
fi
