# New: with the setting, "dummy 3.2" runs the highest installed 3.2.x (3.2.10), not 3.20.0.
. "$MODJOLT_CHECKS/lib.sh" partial
echo "use_best_matching_version = yes" > "$ASDF_CONFIG_FILE"
echo "dummy 3.2" > .tool-versions
out=$(hello 2>&1); echo "dummy 3.2 -> $out"
[ "$out" = "dummy 3.2.10" ] || { echo "FAIL: expected dummy 3.2.10"; exit 1; }
echo "dummy 3" > .tool-versions
out=$(hello 2>&1); echo "dummy 3 -> $out"
[ "$out" = "dummy 3.20.0" ] || { echo "FAIL: expected dummy 3.20.0"; exit 1; }
cur=$(asdf current dummy 2>&1); echo "asdf current: $cur"
echo "$cur" | grep -q "3.20.0" || { echo "FAIL: asdf current does not show 3.20.0"; exit 1; }
echo "ok: partial versions use the best installed match"
