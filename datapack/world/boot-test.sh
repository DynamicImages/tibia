#!/bin/bash
# boot-test.sh <test_map_file> <label>
# Boots ONE test map on the VPS: stops TFS cleanly, swaps the map in,
# starts TFS via the supervisor, samples RSS, reports ONLINE or 137.
# Run from /volumes/bulk/marketin/tibia/mateuzkl-86.
# Usage: bash data/world/boot-test.sh test_map_A.otbm A
set -u
MAPFILE="$1"; LABEL="$2"
DIR=/volumes/bulk/marketin/tibia/mateuzkl-86
cd "$DIR" || exit 1
export LD_LIBRARY_PATH=/home/marketin/workspace/local/tfs-libs/lib

echo "=== $LABEL: pre-stop ==="
OLD_PID=$(pgrep -x tfs | head -1)
echo "old TFS pid: ${OLD_PID:-none}"
LOG_LINES_BEFORE=$(wc -l < /tmp/tfs.log)
echo "log lines before: $LOG_LINES_BEFORE"

if [ -n "$OLD_PID" ]; then
  kill -TERM "$OLD_PID"
  for i in $(seq 1 30); do
    kill -0 "$OLD_PID" 2>/dev/null || break
    sleep 1
  done
  if kill -0 "$OLD_PID" 2>/dev/null; then
    echo "$LABEL: OLD TFS DID NOT EXIT IN 30s — ABORT"; exit 1
  fi
  echo "old TFS exited clean"
fi
# death-gate: ports down
sleep 2
if (command -v ss >/dev/null && ss -ltn 2>/dev/null | grep -qE ':7171|:37609') || netstat -ltn 2>/dev/null | grep -qE ':7171|:37609'; then
  echo "$LABEL: PORTS STILL UP AFTER STOP — ABORT"; exit 1
fi
echo "ports down — death-gate passed"

echo "=== $LABEL: swap map ==="
cp "data/world/$MAPFILE" data/world/World.otbm
md5sum data/world/World.otbm
echo "expected: $(md5sum "data/world/$MAPFILE" | cut -d' ' -f1)"

echo "=== $LABEL: start TFS ==="
rm -f /tmp/bisect-$LABEL.csv
setsid /home/marketin/tfs-supervisor.sh > /tmp/bisect-$LABEL-supervisor.log 2>&1 < /dev/null &
SUP_PID=$!
echo "supervisor pid: $SUP_PID"
# wait for TFS pid, then start sampler
NEW_PID=""
for i in $(seq 1 20); do
  NEW_PID=$(pgrep -x tfs | head -1)
  [ -n "$NEW_PID" ] && break
  sleep 0.5
done
echo "new TFS pid: ${NEW_PID:-none}"
if [ -n "$NEW_PID" ]; then
  setsid bash data/world/bisect-sampler.sh "$NEW_PID" /tmp/bisect-$LABEL.csv 120 > /tmp/bisect-$LABEL-sampler.log 2>&1 < /dev/null &
  echo "sampler started"
fi

# wait for ONLINE or death (up to 120 s)
ONLINE=0
for i in $(seq 1 120); do
  if tail -n +$((LOG_LINES_BEFORE+1)) /tmp/tfs.log 2>/dev/null | grep -q "SERVER ONLINE"; then ONLINE=1; break; fi
  if [ -n "$NEW_PID" ] && ! kill -0 "$NEW_PID" 2>/dev/null; then break; fi
  sleep 1
done
sleep 3
echo "=== $LABEL: outcome ==="
if [ "$ONLINE" = "1" ]; then
  echo "ONLINE"
  grep -E "NPCs|Monsters|Lua Scripts" /tmp/tfs.log | tail -3
else
  echo "NOT ONLINE (died or timed out)"
  grep -a "TFS exited" /volumes/bulk/marketin/tibia/tfs-exit-discriminator.log | tail -2
  echo "--- last log lines ---"
  tail -6 /tmp/tfs.log | sed 's/\x1b\[[0-9;]*m//g'
fi
echo "--- peak RSS from sampler ---"
awk -F, 'NR>1 && $3!="" {if($3>m)m=$3} END{print "peak VmRSS kB: " m}' /tmp/bisect-$LABEL.csv 2>/dev/null
echo "new TFS pid was: $NEW_PID"
ps -o pid,etime,rss,cmd -C tfs 2>/dev/null || echo "(no TFS running)"
