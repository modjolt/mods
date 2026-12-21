<!-- modjolt:generated start -->

# openai/codex: The @ file search can find files that .gitignore hides: [tui]…

**ModJolt**

A community mod. Not reviewed by ModJolt. Not endorsed by codex.

The @ file search can find files that .gitignore hides: [tui] file_search_respect_gitignore = false turns off .gitignore, .ignore and git exclude rules for @ search (the .git folder stays out). Default unchanged.

Terminal transcript: the checks of file-search-ignored passing (mod content `ebe9545a2847`, 2026-12-21):

```text
$ modjolt check file-search-ignored
  ✓ finds-ignored  219s
  ✓ config-key  18s
  ✓ search-unchanged  2.8s
✓ 3 green, 0 not  (ModJolt 0.4.0-rc.7, darwin-arm64, 2026-12-21)

--- finds-ignored: sh "$MODJOLT_CHECKS/finds-ignored.sh"
ok: file_search::modjolt_tests::finds_gitignored_files_when_disabled
ok: file_search::modjolt_tests::git_folder_stays_out_when_disabled
ok: file_search::modjolt_tests::default_hides_gitignored_files

--- config-key: sh "$MODJOLT_CHECKS/config-key.sh"
ok: config_toml::tui_config_tests::modjolt_config_toml_deserializes_file_search_respect_gitignore

--- search-unchanged: sh "$MODJOLT_CHECKS/search-unchanged.sh"
test result: ok. 21 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.52s
test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
```

## Use

**1.** Once, in Claude Code:

```text
/plugin install modjolt --marketplace modjolt/modjolt
```

**2.** There is no link to paste. The request appears when the mod is published. Until then this copy is the mod.

To run it yourself: approve it in your own terminal, then `modjolt use`.

Nothing from the mod runs until you approve it in your own terminal. ModJolt is tested with Node.js 20, 22 and 24.

## Share

Nothing is sent until you approve a publish plan in your own terminal. The repository would be under your GitHub account. The description would not call it an official ModJolt mod.

## Where it runs, and what was checked

| | Application runtime | Check record |
|---|---|---|
| macOS | Native. The checks ran the app on the host. | Code: commit `def35dcf1e9d` (from tag `rust-v0.179.0`), mod content `ebe9545a2847`. Environment: macOS 27.3 (Apple silicon), on the host. Checks: finds-ignored passed, config-key passed, search-unchanged passed. Date: 2026-12-21. ModJolt 0.4.0-rc.7. |
| Linux | Not recorded. | Not recorded. |

ModJolt has not reviewed this mod. The author's own verification is not assumed: ModJolt runs every check again on your machine when you import it. The checks ran with Node 24.22.3.

## What it does and does not do

It changes these files of openai/codex at commit `def35dcf1e9d` (from tag `rust-v0.179.0`):

- `codex-rs/config/src/tui_config_tests.rs`
- `codex-rs/config/src/types.rs`
- `codex-rs/core/config.schema.json`
- `codex-rs/tui/src/app/startup.rs`
- `codex-rs/tui/src/file_search.rs`

| Check | What it shows | Command |
|---|---|---|
| `finds-ignored` | proof: failed without the mod, passed with it | `sh "$MODJOLT_CHECKS/finds-ignored.sh"` |
| `config-key` | proof: failed without the mod, passed with it | `sh "$MODJOLT_CHECKS/config-key.sh"` |
| `search-unchanged` | guard: passed with and without the mod | `sh "$MODJOLT_CHECKS/search-unchanged.sh"` |

The app's own tests: run by the author with this mod (`modjolt test`): no new failures among the tests that ran. This is a partial answer: the app's own tests already fail on the untouched version here (1 failing line(s), exit 101), so some of them may have stopped early.

It does not touch your existing copies of codex or their data: your agent fetches a fresh copy. Undo restores code, not data the app stored while the mod ran. A check proves the behaviour it tests, not that the code is safe.

**Safety.** Someone else's code. Its checks, dependency install and build then run in the operating system's sandbox and with no network (the dependency download alone reaches package registries, and runs no scripts; the dependencies' install scripts, the app's own lifecycle scripts such as `prepare`, and builds then run sandboxed without network). The app then runs with your own rights.

## Licence

- Upstream: [openai/codex](https://github.com/openai/codex), Apache-2.0; its licence file: [UPSTREAM-LICENSE](UPSTREAM-LICENSE) (`LICENSE`). The change follows the upstream licence.
- This repository's own files (checks, docs) are MIT ([LICENSE](LICENSE)), unless their creator says otherwise.
- This mod: ModJolt
- Independent of the openai/codex project. Licence notices stay if the credit below is removed.

<!-- modjolt:generated end -->

Made with [ModJolt](https://github.com/modjolt/modjolt). This line may be removed. The licence notice stays.
