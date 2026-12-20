# Guard: an explicit list of files and a base directory work exactly as before.
. "$MODJOLT_CHECKS/lib.sh"
mkdir -p "$W/base"; cm one "$W/one.yaml"; cm two "$W/base/two.yaml"; printf 'resources:\n- two.yaml\n' > "$W/base/kustomization.yaml"
printf 'resources:\n- one.yaml\n- base\n' > "$W/kustomization.yaml"
out=$(k) || fail "build failed: $out"
[ "$(echo "$out" | sed -n 's/^  name: //p' | tr '\n' ' ')" = "one two " ] || fail "got: $out"
done_ok
