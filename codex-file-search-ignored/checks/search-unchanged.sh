# Guard: Codex's own file-search tests (gitignore scoping, matching, sessions) still pass.
set -u
export RUSTUP_TOOLCHAIN=stable CARGO_HOME="$PWD/.apex/cache/cargo-home" CARGO_TARGET_DIR="$PWD/.apex/cache/target" CARGO_INCREMENTAL=0
L="$PWD/.apex/cache/lock/Cargo.lock"
out=$(cd codex-rs && cargo test --offline --config "resolver.lockfile-path=\"$L\"" -p codex-file-search 2>&1); rc=$?
echo "$out" | grep -E "test result" | head -5
[ $rc -eq 0 ] && echo "$out" | grep -qE "test result: ok. [1-9][0-9]* passed"
