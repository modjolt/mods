# run.sh <ordered_startup line or empty>: runs the real supervisord for ~8s with three programs
# (priorities 1, 2, 3; startsecs 2) that each record the time they started; prints "t1 t2 t3".
set -u
mkdir -p "$PWD/.apex/cache"; T=$(mktemp -d "$PWD/.apex/cache/chk.XXXXXX")
PY="$PWD/.apex/venv/bin/python"
prog() {
  printf '[program:%s]\ncommand=\"%s\" -c "import time,sys; open(\\"%s/%s\\",\\"w\\").write(repr(time.time())); time.sleep(60)"\npriority=%s\nstartsecs=2\nautorestart=false\nstopsignal=KILL\n\n' "$1" "$PY" "$T" "$1" "$2"
}
{
  printf '[supervisord]\nnodaemon=true\nlogfile=%s/supervisord.log\npidfile=%s/supervisord.pid\n%s\n\n' "$T" "$T" "$1"
  prog third 3; prog first 1; prog second 2
} > "$T/supervisord.conf"
"$PWD/.apex/venv/bin/supervisord" -c "$T/supervisord.conf" > "$T/out.log" 2>&1 &
SD=$!
sleep 8
kill $SD 2>/dev/null; wait $SD 2>/dev/null
t() { cat "$T/$1" 2>/dev/null || echo 0; }
echo "$(t first) $(t second) $(t third)"
grep -E "spawned|success|ordered" "$T/supervisord.log" | sed 's/^[0-9-]* [0-9:,]* //' >&2
rm -rf "$T"
