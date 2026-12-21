# New: with --no-verify-working-tree, lerna publish from-package publishes although .npmrc has uncommitted changes.
. "$MODJOLT_CHECKS/lib.sh" dirty
lerna publish from-package --yes --no-verify-working-tree --registry "$REG"; code=$?
p=$(published); echo "exit $code; published: [$p]"
[ "$code" -eq 0 ] || { echo "FAIL: publish failed"; exit 1; }
[ "$p" = "@mjcheck/a @mjcheck/b " ] || { echo "FAIL: expected both packages published"; exit 1; }
echo "ok: published with a dirty working tree"
