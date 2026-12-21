# Guard: install and list work as before.
. "$MODJOLT_CHECKS/lib.sh" guard
ag collection install "$TA" "$TB" -p "$W/cols" >/dev/null || { echo "FAIL: install"; exit 1; }
ag collection list -p "$W/cols"
grep -q "mjcheck.alpha" "$W/out.txt" && grep -q "mjcheck.beta" "$W/out.txt" || { echo "FAIL: list"; exit 1; }
echo "ok"
