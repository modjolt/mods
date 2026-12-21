# Guard: exact versions win as before, and a version with no installed match still fails, with the setting on.
. "$MODJOLT_CHECKS/lib.sh" exact
echo "use_best_matching_version = yes" > "$ASDF_CONFIG_FILE"
echo "dummy 3.2.1" > .tool-versions
out=$(hello 2>&1); echo "dummy 3.2.1 -> $out"
[ "$out" = "dummy 3.2.1" ] || { echo "FAIL: exact version"; exit 1; }
echo "dummy 4" > .tool-versions
out=$(hello 2>&1); code=$?; echo "dummy 4 -> exit $code: $out"
[ "$code" -ne 0 ] || { echo "FAIL: dummy 4 is not installed but something ran"; exit 1; }
echo "ok: exact versions and missing versions behave as before"
