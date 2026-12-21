# Guard: without the option, lerna still refuses to publish from a dirty tree and publishes nothing.
. "$MODJOLT_CHECKS/lib.sh" default
lerna publish from-package --yes --registry "$REG"; code=$?
p=$(published); echo "exit $code; published: [$p]"
[ "$code" -ne 0 ] || { echo "FAIL: published from a dirty tree without the option"; exit 1; }
grep -q "uncommitted changes" "$W/out.txt" || { echo "FAIL: not the uncommitted-changes error"; exit 1; }
[ -z "$p" ] || { echo "FAIL: something was published"; exit 1; }
echo "ok: refused, as lerna ships"
