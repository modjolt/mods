# Guard: remote targets (with ?ref= query strings) are never read as patterns. With no network the fetch fails, but not with a pattern error.
. "$MODJOLT_CHECKS/lib.sh"
printf 'resources:\n- github.com/kubernetes-sigs/kustomize/examples/multibases/dev?ref=v1.0.6&timeout=5\n' > "$W/kustomization.yaml"
out=$(k) && fail "a remote fetch succeeded with no network?"
echo "$out" | grep -q -e "matched no" -e "one directory" -e "resource pattern" && fail "remote read as a pattern: $out"
done_ok
