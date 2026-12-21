# New: `collection uninstall mjcheck.alpha -p DIR` removes alpha (and any .info record) and leaves beta.
. "$MODJOLT_CHECKS/lib.sh" one
P="$W/cols"
"$AG" collection install "$TA" "$TB" -p "$P" >/dev/null 2>&1 || { echo "FAIL: setup install"; exit 1; }
has "$P" alpha && has "$P" beta || { find "$P" -maxdepth 3; echo "FAIL: setup did not install both"; exit 1; }
ag collection uninstall mjcheck.alpha -p "$P"; code=$?
[ "$code" -eq 0 ] || { echo "FAIL: uninstall exit $code"; exit 1; }
has "$P" alpha && { echo "FAIL: alpha still installed"; exit 1; }
[ -z "$(info "$P" alpha)" ] || { echo "FAIL: alpha .info record left"; exit 1; }
has "$P" beta || { echo "FAIL: beta was removed too"; exit 1; }
"$AG" collection list -p "$P" 2>&1 | grep -q "mjcheck.alpha" && { echo "FAIL: list still shows alpha"; exit 1; }
"$AG" collection list -p "$P" 2>&1 | grep -q "mjcheck.beta" || { echo "FAIL: list lost beta"; exit 1; }
echo "ok: alpha removed, beta kept"
