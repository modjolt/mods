set -u
export RUSTUP_TOOLCHAIN=stable CARGO_HOME="$PWD/.apex/cache/cargo-home" CARGO_TARGET_DIR="$PWD/.apex/cache/target" CARGO_INCREMENTAL=0
L="$PWD/.apex/cache/lock/Cargo.lock"
# one_test <package> <exact test path>: passes only if exactly that test ran and passed
one_test() {
  out=$(cd codex-rs && cargo test --offline --config "resolver.lockfile-path=\"$L\"" -p "$1" -- --exact "$2" 2>&1)
  echo "$out" | grep -q "test result: ok. 1 passed" && { echo "ok: $2"; return 0; }
  echo "FAIL: $2"; echo "$out" | grep -E "^test |test result|panicked|error(\[|:)" | head -15; return 1
}
