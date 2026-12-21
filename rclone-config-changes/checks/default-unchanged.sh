# Guard: without --config-changes, config update writes rclone.conf as before.
. "$MODJOLT_CHECKS/lib.sh" default
chmod 644 "$BASE"
rc config update keep description "my notes" >/dev/null || { echo "FAIL: config update"; exit 1; }
grep -q "description = my notes" "$BASE" || { echo "FAIL: not written to rclone.conf"; exit 1; }
[ ! -e "$CH" ] || { echo "FAIL: a changes file appeared"; exit 1; }
rc lsf docs:
grep -qx "from-a.txt" "$W/out.txt" || { echo "FAIL: docs: lists the wrong folder"; exit 1; }
echo "ok"
