# New: kubectl get pods --not-ready lists the pending, failed and running-but-not-ready pods, not the ready or completed ones (table and -o name).
. "$MODJOLT_CHECKS/lib.sh"
out=$(kc get pods --not-ready 2>&1) || { echo "FAIL: $out"; exit 1; }
echo "$out"
has "$out" web-starting web-pending job-failed -- web-ready job-done || exit 1
out=$(kc get pods --not-ready -o name 2>&1) || { echo "FAIL: $out"; exit 1; }
echo "$out"
[ "$out" = "$(printf 'pod/web-starting\npod/web-pending\npod/job-failed')" ] || { echo "FAIL: -o name gave the wrong pods"; exit 1; }
