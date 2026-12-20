# Guard: one image works as before, and a bad name is refused before anything is pushed.
. "$MODJOLT_CHECKS/lib.sh"; start
o=$(dk push org/solo:1.0 2>&1) || fail "single push failed: $o"
grep -q "solo:1.0" "$LOG" || fail "single push not sent"
: > "$LOG"
dk push org/ok:1 "Bad Name:x" >/dev/null 2>&1 && fail "bad name accepted"
[ ! -s "$LOG" ] || fail "pushed despite a bad name: $(cat "$LOG")"
stop; echo ok
