#!/bin/bash
# bisect-sampler.sh <tfs_pid> <out_csv> [max_seconds]
# Samples TFS RSS + cgroup memory every ~90ms until the pid exits or timeout.
# Columns match altboot CSVs: ts,pid,vmrss_kb,vmsize_kb,vmhwm_kb,user4850_current_b,user4850_some_avg10,user4850_full_avg10,cron_current_b,cron_some_avg10,cron_full_avg10
PID="$1"; OUT="$2"; MAXS="${3:-120}"
echo "ts,pid,vmrss_kb,vmsize_kb,vmhwm_kb,user4850_current_b,user4850_some_avg10,user4850_full_avg10,cron_current_b,cron_some_avg10,cron_full_avg10" > "$OUT"
START=$(date +%s.%N)
while true; do
  NOW=$(date +%s.%N)
  ELAPSED=$(echo "$NOW - $START" | bc)
  if [ "$(echo "$ELAPSED > $MAXS" | bc)" = "1" ]; then break; fi
  if ! kill -0 "$PID" 2>/dev/null; then
    # one final row with empty pid fields, then stop
    U4850_CUR=$(cat /sys/fs/cgroup/user.slice/user-4850.slice/memory.current 2>/dev/null)
    U4850_P=$(cat /sys/fs/cgroup/user.slice/user-4850.slice/memory.pressure 2>/dev/null | awk '/^some/{s=$2} /^full/{f=$2} END{gsub("avg10=","",s); gsub("avg10=","",f); print s","f}')
    CRON_CUR=$(cat /sys/fs/cgroup/system.slice/cron.service/memory.current 2>/dev/null)
    CRON_P=$(cat /sys/fs/cgroup/system.slice/cron.service/memory.pressure 2>/dev/null | awk '/^some/{s=$2} /^full/{f=$2} END{gsub("avg10=","",s); gsub("avg10=","",f); print s","f}')
    echo "$NOW,,,,,$U4850_CUR,$U4850_P,$CRON_CUR,$CRON_P" >> "$OUT"
    break
  fi
  RSS=$(awk '/^VmRSS/{print $2}' /proc/"$PID"/status 2>/dev/null)
  VSZ=$(awk '/^VmSize/{print $2}' /proc/"$PID"/status 2>/dev/null)
  HWM=$(awk '/^VmHWM/{print $2}' /proc/"$PID"/status 2>/dev/null)
  U4850_CUR=$(cat /sys/fs/cgroup/user.slice/user-4850.slice/memory.current 2>/dev/null)
  U4850_P=$(cat /sys/fs/cgroup/user.slice/user-4850.slice/memory.pressure 2>/dev/null | awk '/^some/{s=$2} /^full/{f=$2} END{gsub("avg10=","",s); gsub("avg10=","",f); print s","f}')
  CRON_CUR=$(cat /sys/fs/cgroup/system.slice/cron.service/memory.current 2>/dev/null)
  CRON_P=$(cat /sys/fs/cgroup/system.slice/cron.service/memory.pressure 2>/dev/null | awk '/^some/{s=$2} /^full/{f=$2} END{gsub("avg10=","",s); gsub("avg10=","",f); print s","f}')
  echo "$NOW,$PID,$RSS,$VSZ,$HWM,$U4850_CUR,$U4850_P,$CRON_CUR,$CRON_P" >> "$OUT"
  sleep 0.09
done
echo "sampler done: $OUT"
