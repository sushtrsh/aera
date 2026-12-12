#!/system/bin/sh
LOG=/tmp/mcd.log
echo "== mcdaemon.sh $(date) id=$(id | tr ' ' '_')" >> "$LOG"

i=0
while [ $i -lt 120 ]; do
  [ -x /system/bin/mcDriverDaemon ] && break
  i=$((i + 1))
  sleep 1
done
echo "== /system/bin/mcDriverDaemon visible after ${i}s" >> "$LOG"

attempt=0
while true; do
  attempt=$((attempt + 1))
  echo "== attempt $attempt $(date)" >> "$LOG"
  /system/bin/mcDriverDaemon "$@" >> "$LOG" 2>&1
  rc=$?
  echo "== daemon exited rc=$rc (attempt $attempt) $(date)" >> "$LOG"
  sleep 5
done
