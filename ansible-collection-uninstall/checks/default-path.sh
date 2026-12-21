# New: without -p it removes from the configured collections path (ANSIBLE_COLLECTIONS_PATH), where install put it.
. "$MODJOLT_CHECKS/lib.sh" default
"$AG" collection install "$TA" >/dev/null 2>&1 || { echo "FAIL: setup install"; exit 1; }
has "$W/default" alpha || { echo "FAIL: setup: not in the default path"; exit 1; }
ag collection uninstall mjcheck.alpha; code=$?
[ "$code" -eq 0 ] || { echo "FAIL: uninstall exit $code"; exit 1; }
has "$W/default" alpha && { echo "FAIL: still installed"; exit 1; }
echo "ok: removed from the default path"
