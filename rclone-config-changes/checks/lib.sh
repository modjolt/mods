# A read-only rclone.conf with two local-folder remotes, and an empty folder for the changes file. No network.
set -u
RC="$MODJOLT_BUILD/rclone"
W="$HOME/rcc-$1"; chmod -R u+w "$W" 2>/dev/null; rm -rf "${W:?}"; mkdir -p "$W/conf" "$W/dirA" "$W/dirB" "$W/state"
echo a > "$W/dirA/from-a.txt"; echo b > "$W/dirB/from-b.txt"
printf '[docs]\ntype = alias\nremote = %s\n\n[keep]\ntype = local\n' "$W/dirA" > "$W/conf/rclone.conf"
chmod 444 "$W/conf/rclone.conf"
BASE="$W/conf/rclone.conf"; CH="$W/state/changes.conf"
SUM0=$(shasum "$BASE" | cut -d' ' -f1)
export RCLONE_CONFIG="$BASE" XDG_CACHE_HOME="$W/cache"
rc() { "$RC" "$@" > "$W/out.txt" 2>&1; c=$?; cat "$W/out.txt"; return $c; }
base_same() { [ "$(shasum "$BASE" | cut -d' ' -f1)" = "$SUM0" ] && [ "$(ls "$W/conf")" = "rclone.conf" ]; }
