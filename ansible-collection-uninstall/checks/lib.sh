# Two test collections, built from `collection init` and installed from their local tarballs. No network.
set -u
ROOT="$PWD"; AG="$ROOT/.apex/venv/bin/ansible-galaxy"
W="$HOME/acu-$1"; rm -rf "${W:?}"; mkdir -p "$W/src" "$W/dist" "$W/home"
export ANSIBLE_HOME="$W/home" ANSIBLE_COLLECTIONS_PATH="$W/default" ANSIBLE_GALAXY_SERVER="http://127.0.0.1:9/" ANSIBLE_NOCOLOR=1
ag() { "$AG" "$@" > "$W/out.txt" 2>&1; c=$?; cat "$W/out.txt"; return $c; }
for n in alpha beta; do
  "$AG" collection init "mjcheck.$n" --init-path "$W/src" >/dev/null || { echo "FAIL: init $n"; exit 1; }
  "$AG" collection build "$W/src/mjcheck/$n" --output-path "$W/dist" >/dev/null || { echo "FAIL: build $n"; exit 1; }
done
TA="$W/dist/mjcheck-alpha-1.0.0.tar.gz"; TB="$W/dist/mjcheck-beta-1.0.0.tar.gz"
has() { [ -d "$1/ansible_collections/mjcheck/$2" ]; }
info() { ls -d "$1"/ansible_collections/mjcheck."$2"-*.info 2>/dev/null; }
