# Guard: without the setting, a partial version is "not installed", as asdf ships.
. "$MODJOLT_CHECKS/lib.sh" default
echo "dummy 3.2" > .tool-versions
out=$(hello 2>&1); code=$?; echo "exit $code: $out"
[ "$code" -ne 0 ] || { echo "FAIL: a partial version ran without the setting"; exit 1; }
echo "ok: unchanged without the setting"
