# Starts the fake API server and defines kc: the built kubectl, pointed at it.
set -u
mkdir -p "$PWD/.apex/cache"; T=$(mktemp -d "$PWD/.apex/cache/chk.XXXXXX")
python3 -I "$MODJOLT_CHECKS/fake-apiserver.py" > "$T/port" 2>"$T/server.log" &
SRV=$!
trap 'kill $SRV 2>/dev/null; wait $SRV 2>/dev/null; rm -rf "$T"' EXIT
for i in $(seq 1 50); do [ -s "$T/port" ] && break; sleep 0.1; done
PORT=$(head -1 "$T/port")
cat > "$T/kubeconfig" <<KC
apiVersion: v1
kind: Config
clusters: [{name: fake, cluster: {server: "http://127.0.0.1:$PORT"}}]
contexts: [{name: fake, context: {cluster: fake, namespace: default}}]
current-context: fake
users: [{name: fake, user: {}}]
KC
kc() { "$MODJOLT_BUILD/kubectl" --kubeconfig "$T/kubeconfig" --cache-dir "$T/cache" "$@"; }
# has <output> <names that must appear> -- <names that must not>
has() {
  out=$1; shift; want=1
  for n in "$@"; do
    [ "$n" = "--" ] && { want=0; continue; }
    if echo "$out" | grep -qw -- "$n"; then [ $want = 1 ] || { echo "FAIL: $n should not be listed"; echo "$out"; return 1; }
    else [ $want = 0 ] || { echo "FAIL: $n missing"; echo "$out"; return 1; }; fi
  done
}
