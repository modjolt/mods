# Guard: without the flag, kubectl get pods still lists every pod (table and -o name).
. "$MODJOLT_CHECKS/lib.sh"
out=$(kc get pods 2>&1) || { echo "FAIL: $out"; exit 1; }
echo "$out"
has "$out" web-ready web-starting web-pending job-done job-failed || exit 1
[ "$(kc get pods -o name | wc -l | tr -d ' ')" = 5 ] || { echo "FAIL: -o name should list 5 pods"; exit 1; }
