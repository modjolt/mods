# Shared setup: a fake "dummy" plugin with three installed versions, the built asdf, real shims.
set -u
W="$PWD/.apex/cache/bmv-$1"
rm -rf "${W:?}"; mkdir -p "$W/data/plugins/dummy/bin" "$W/project"
export ASDF_DATA_DIR="$W/data" ASDF_CONFIG_FILE="$W/asdfrc" HOME="$W/home"
mkdir -p "$HOME"
export PATH="$MODJOLT_BUILD:$ASDF_DATA_DIR/shims:/usr/bin:/bin"
printf '#!/bin/sh\necho "3.2.1 3.2.10 3.20.0 4.0.0"\n' > "$ASDF_DATA_DIR/plugins/dummy/bin/list-all"
chmod +x "$ASDF_DATA_DIR/plugins/dummy/bin/list-all"
for v in 3.2.1 3.2.10 3.20.0; do
  mkdir -p "$ASDF_DATA_DIR/installs/dummy/$v/bin"
  printf '#!/bin/sh\necho "dummy %s"\n' "$v" > "$ASDF_DATA_DIR/installs/dummy/$v/bin/hello"
  chmod +x "$ASDF_DATA_DIR/installs/dummy/$v/bin/hello"
done
: > "$ASDF_CONFIG_FILE"
asdf reshim dummy || { echo "FAIL: reshim"; exit 1; }
cd "$W/project"
