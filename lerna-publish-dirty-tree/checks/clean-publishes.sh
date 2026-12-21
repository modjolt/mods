# Guard: a clean tree publishes as before.
. "$MODJOLT_CHECKS/lib.sh" clean
git checkout -q -- .npmrc
lerna publish from-package --yes --registry "$REG"; code=$?
p=$(published); echo "exit $code; published: [$p]"
[ "$code" -eq 0 ] && [ "$p" = "@mjcheck/a @mjcheck/b " ] || { echo "FAIL: clean publish"; exit 1; }
echo "ok: clean tree publishes"
