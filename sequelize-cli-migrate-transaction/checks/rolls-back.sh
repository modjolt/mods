# New: with --transaction, a migration that fails halfway leaves nothing behind.
. "$MODJOLT_CHECKS/lib.sh" rolls-back
failing_up 20260101000000
cli db:migrate --transaction; code=$?
echo "exit code: $code"
t=$(tables); echo "tables after the failed migration: [$t]"
grep -q "fails on purpose" "$P/out.txt" || { echo "FAIL: the migration itself did not run"; exit 1; }
[ "$code" -ne 0 ] || { echo "FAIL: the failed migration did not fail the command"; exit 1; }
case " $t " in *" Alpha "*|*" Beta "*) echo "FAIL: half of the migration stayed in the database"; exit 1;; esac
echo "ok: the failed migration was rolled back"
