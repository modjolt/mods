# New: the tight scope is enforced with clear errors: no match, ** and a pattern in a directory name are refused; a kustomization.yaml is never swept in.
. "$MODJOLT_CHECKS/lib.sh"
mkdir -p "$W/apps" "$W/sub/x"
cm a "$W/apps/a.yaml"; printf 'resources: []\n' > "$W/apps/kustomization.yaml"
printf 'resources:\n- apps/*.yaml\n' > "$W/kustomization.yaml"
out=$(k) || fail "build failed: $out"
[ "$(echo "$out" | grep -c '^  name: ')" = 1 ] || fail "kustomization.yaml swept in: $out"
printf 'resources:\n- none/*.yaml\n' > "$W/kustomization.yaml"; out=$(k) && fail "no match accepted"
echo "$out" | grep -q "matched no" || fail "no-match message: $out"
printf 'resources:\n- sub/**/*.yaml\n' > "$W/kustomization.yaml"; out=$(k) && fail "** accepted"
echo "$out" | grep -q "one directory" || fail "** message: $out"
printf 'resources:\n- s*/x/*.yaml\n' > "$W/kustomization.yaml"; out=$(k) && fail "dir pattern accepted"
echo "$out" | grep -q "one directory" || fail "dir pattern message: $out"
done_ok
