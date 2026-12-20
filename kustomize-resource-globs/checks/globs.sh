# New: a pattern in resources loads the matching .yaml and .yml files of that one directory, sorted by name.
. "$MODJOLT_CHECKS/lib.sh"
mkdir -p "$W/apps/deeper"
cm b "$W/apps/b.yaml"; cm a "$W/apps/a.yaml"; cm c "$W/apps/c.yml"
cm hidden "$W/apps/.hidden.yaml"; cm txt "$W/apps/notes.txt"; cm deep "$W/apps/deeper/d.yaml"
printf 'resources:\n- apps/*.yaml\n- apps/*.yml\n' > "$W/kustomization.yaml"
out=$(k) || fail "build failed: $out"
names=$(echo "$out" | sed -n 's/^  name: //p' | tr '\n' ' ')
[ "$names" = "a b c " ] || fail "got names: $names"
done_ok
