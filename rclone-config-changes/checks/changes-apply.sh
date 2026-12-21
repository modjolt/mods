# New: values in the changes file win over rclone.conf when a remote is used, and a remote only in the changes file works.
. "$MODJOLT_CHECKS/lib.sh" apply
printf '[docs]\nremote = %s\n\n[extra]\ntype = alias\nremote = %s\n' "$W/dirB" "$W/dirA" > "$CH"
rc --config-changes "$CH" lsf docs:; code=$?
[ "$code" -eq 0 ] && grep -qx "from-b.txt" "$W/out.txt" || { echo "FAIL: docs: should list dirB from the changes file"; exit 1; }
rc --config-changes "$CH" lsf extra: || { echo "FAIL: extra: from the changes file"; exit 1; }
grep -qx "from-a.txt" "$W/out.txt" || { echo "FAIL: extra: lists the wrong folder"; exit 1; }
RCLONE_CONFIG_CHANGES="$CH" rc lsf docs:
grep -qx "from-b.txt" "$W/out.txt" || { echo "FAIL: RCLONE_CONFIG_CHANGES is not used"; exit 1; }
base_same || { echo "FAIL: rclone.conf changed"; exit 1; }
echo "ok"
