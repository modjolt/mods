# New: one image failing does not stop the others; the command fails and names the one that failed.
. "$MODJOLT_CHECKS/lib.sh"; start docker.io/org/b:2 org/b:2
out=$(dk push org/a:1 org/b:2 org/c:3 2>&1); code=$?
[ $code -ne 0 ] || fail "exit 0 although org/b:2 failed"
echo "$out" | grep -q "org/b:2" || fail "error does not name org/b:2: $out"
grep -q "c:3" "$LOG" || fail "org/c:3 was not pushed after org/b:2 failed: $(cat "$LOG")"
stop; echo ok
