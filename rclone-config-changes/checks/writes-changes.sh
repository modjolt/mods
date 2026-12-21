# New: with --config-changes, `config update` writes to the changes file; rclone.conf is not touched, and `config show` shows both.
. "$MODJOLT_CHECKS/lib.sh" write
rc --config-changes "$CH" config update keep description "my notes" >/dev/null; code=$?
[ "$code" -eq 0 ] || { cat "$W/out.txt"; echo "FAIL: config update exit $code"; exit 1; }
base_same || { ls -la "$W/conf"; echo "FAIL: rclone.conf was changed or replaced"; exit 1; }
grep -q "description = my notes" "$CH" 2>/dev/null || { echo "FAIL: the change is not in the changes file"; exit 1; }
rc --config-changes "$CH" config show keep
grep -q "type = local" "$W/out.txt" && grep -q "description = my notes" "$W/out.txt" || { echo "FAIL: config show does not merge both files"; exit 1; }
echo "ok"
