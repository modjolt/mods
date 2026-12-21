# Guard: without --transaction, migrations run as they ship (no transaction).
. "$MODJOLT_CHECKS/lib.sh" default-unchanged
failing_up 20260101000000
cli db:migrate; code=$?
t=$(tables); echo "exit code: $code; tables: [$t]"
grep -q "fails on purpose" "$P/out.txt" || { echo "FAIL: the migration itself did not run"; exit 1; }
[ "$code" -ne 0 ] || { echo "FAIL: the failed migration did not fail the command"; exit 1; }
case " $t " in *" Alpha "*) echo "ok: as shipped, the first table stays (no transaction by default)";; *) echo "FAIL: default behaviour changed"; exit 1;; esac
