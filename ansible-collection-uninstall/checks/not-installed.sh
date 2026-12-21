# New: a collection that is not installed is an error that says so, and nothing is removed;
# with -p, a copy in another path is left alone.
. "$MODJOLT_CHECKS/lib.sh" missing
"$AG" collection install "$TA" >/dev/null 2>&1 || { echo "FAIL: setup install"; exit 1; }
ag collection uninstall mjcheck.nothere; code=$?
[ "$code" -ne 0 ] || { echo "FAIL: exit 0 for a collection that is not installed"; exit 1; }
grep -qi "not installed" "$W/out.txt" || { echo "FAIL: no 'not installed' message"; exit 1; }
mkdir -p "$W/other"
ag collection uninstall mjcheck.alpha -p "$W/other"; code=$?
[ "$code" -ne 0 ] || { echo "FAIL: exit 0 although -p has no alpha"; exit 1; }
grep -qi "not installed" "$W/out.txt" || { echo "FAIL: no 'not installed' message for -p"; exit 1; }
has "$W/default" alpha || { echo "FAIL: the copy outside -p was removed"; exit 1; }
echo "ok: errors, nothing removed"
