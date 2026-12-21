# New: with --transaction, an undo that fails halfway keeps the migration applied and recorded.
. "$MODJOLT_CHECKS/lib.sh" undo-rolls-back
cat > "$P/migrations/20260101000000-two-tables.js" <<'JS'
module.exports = {
  async up(q, S) {
    await q.createTable('Gamma', { id: { type: S.INTEGER, primaryKey: true } });
    await q.createTable('Delta', { id: { type: S.INTEGER, primaryKey: true } });
  },
  async down(q) {
    await q.dropTable('Delta');
    throw new Error('undo fails on purpose after one drop');
  },
};
JS
cli db:migrate >/dev/null || { echo "FAIL: setup migration did not run"; exit 1; }
cli db:migrate:undo --transaction; code=$?
t=$(tables); m=$(meta)
echo "exit code: $code; tables: [$t]; recorded: [$m]"
grep -q "undo fails on purpose" "$P/out.txt" || { echo "FAIL: the undo itself did not run"; exit 1; }
[ "$code" -ne 0 ] || { echo "FAIL: the failed undo did not fail the command"; exit 1; }
case " $t " in *" Delta "*) ;; *) echo "FAIL: the undo dropped Delta and did not roll back"; exit 1;; esac
[ "$m" = "20260101000000-two-tables.js" ] || { echo "FAIL: the migration is no longer recorded"; exit 1; }
echo "ok: the failed undo was rolled back; Delta is still there"
