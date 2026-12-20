set -u
W="$PWD/.apex/cache/globs.$$"; rm -rf "$W"; mkdir -p "$W"
cm() { printf 'apiVersion: v1\nkind: ConfigMap\nmetadata:\n  name: %s\n' "$1" > "$2"; }
k() { "$MODJOLT_BUILD/kustomize" build "$W" 2>&1; }
fail() { echo "FAIL: $*"; rm -rf "$W"; exit 1; }
done_ok() { rm -rf "$W"; echo ok; }
