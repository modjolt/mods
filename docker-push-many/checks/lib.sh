# Start the stand-in daemon and point the built docker at it. Leaves $LOG with the pushed images.
set -u
W="$PWD/.apex/cache/push-many.$$"; rm -rf "$W"; mkdir -p "$W/config"
SOCK="$W/port"; LOG="$W/pushed.log"; : > "$LOG"
PY=/usr/bin/python3
start() { "$PY" "$MODJOLT_CHECKS/fakedockerd.py" "$SOCK" "$LOG" "$@" & DPID=$!; i=0; while [ ! -s "$SOCK" ] && [ $i -lt 50 ]; do sleep 0.1; i=$((i+1)); done; }
stop() { kill "$DPID" 2>/dev/null; wait "$DPID" 2>/dev/null; rm -rf "$W"; }
dk() { DOCKER_HOST="tcp://127.0.0.1:$(cat "$SOCK")" DOCKER_CONFIG="$W/config" "$MODJOLT_BUILD/docker" "$@"; }
fail() { echo "FAIL: $*"; stop; exit 1; }
