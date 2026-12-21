# A two-package lerna repo, committed, then made dirty the way CI does (.npmrc changed by npm login).
set -u
ROOT="$PWD"; CLI="$ROOT/packages/lerna/dist/cli.js"
W="$HOME/ldt-$1"; rm -rf "${W:?}"; mkdir -p "$W/repo/packages/a" "$W/repo/packages/b"
python3 "$MODJOLT_CHECKS/registry.py" "$W/port" "$W/published.txt" & SRV=$!
trap 'kill $SRV 2>/dev/null; wait $SRV 2>/dev/null' EXIT
for i in 1 2 3 4 5 6 7 8 9 10; do [ -s "$W/port" ] && break; sleep 0.3; done
REG="http://127.0.0.1:$(cat "$W/port")/"
cd "$W/repo"
printf '{"version":"1.0.0","packages":["packages/*"],"$schema":"node_modules/lerna/schemas/lerna-schema.json"}\n' > lerna.json
printf '{"name":"root","private":true,"workspaces":["packages/*"]}\n' > package.json
printf '{"name":"@mjcheck/a","version":"1.0.0","publishConfig":{"access":"public"}}\n' > packages/a/package.json
printf '{"name":"@mjcheck/b","version":"1.0.0","publishConfig":{"access":"public"}}\n' > packages/b/package.json
printf 'registry=%s\n' "$REG" > .npmrc
git init -q -b main . && git -c user.name=t -c user.email=t@t add -A && git -c user.name=t -c user.email=t@t commit -qm init
printf 'registry=%s\nfund=false\n' "$REG" > .npmrc   # a CI step changed a tracked file
export npm_config_registry="$REG" GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@t GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@t
lerna() { node "$CLI" "$@" > "$W/out.txt" 2>&1; c=$?; cat "$W/out.txt"; return $c; }
published() { sort "$W/published.txt" 2>/dev/null | tr '\n' ' '; }
