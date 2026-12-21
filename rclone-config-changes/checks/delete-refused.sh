# New: deleting a remote that is in rclone.conf says it can't, and leaves rclone.conf as it is.
. "$MODJOLT_CHECKS/lib.sh" delete
rc --config-changes "$CH" config delete keep
grep -q "config-changes leaves unchanged" "$W/out.txt" || { echo "FAIL: no message that the remote is in the read-only config"; exit 1; }
base_same || { echo "FAIL: rclone.conf changed"; exit 1; }
rc --config-changes "$CH" listremotes
grep -qx "keep:" "$W/out.txt" || { echo "FAIL: keep: disappeared"; exit 1; }
echo "ok"
