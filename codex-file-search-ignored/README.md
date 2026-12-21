<a href="https://github.com/modjolt/modjolt"><img src="../images/modjolt-mark.png" alt="ModJolt" width="140"></a>

# Codex CLI, with @ search that finds git-ignored files

**Made with [ModJolt](https://github.com/modjolt/modjolt):** describe the feature you want in an open-source app, Claude Code builds it, and ModJolt tests it and keeps it working when the app updates. Not affiliated with or endorsed by OpenAI.

Codex's `@` file search only lists files that git doesn't ignore, so scratch scripts, sample data and notes in folders like `playground/`, `temp/` or `.local/` can't be mentioned. This adds one setting:

```toml
# ~/.codex/config.toml
[tui]
file_search_respect_gitignore = false
```

With it, `@` also lists files that `.gitignore`, `.ignore` or git's exclude rules hide. The `.git` folder itself stays out. Without it, Codex behaves exactly as it ships. For Codex CLI **0.179.0** (`rust-v0.179.0`).

[153 people asked for this](https://github.com/openai/codex/issues/2952) (counted on 2026-12-21).

## Get it

In Claude Code:

```text
/plugin install modjolt --marketplace modjolt/modjolt
```

then paste:

```text
Give me openai/codex rust-v0.179.0 with this exact mod: https://github.com/modjolt/mods/tree/84e8dd33040af7ac9b109989b3eaabbd2c56f121/codex-file-search-ignored and nothing else.
```

ModJolt fetches Codex and only this folder, then asks for **your** approval in your own terminal before anything runs. The build and the tests run in the system sandbox with no network. Then `modjolt use --link` puts the new `codex` on your PATH. When Codex releases a new version, `modjolt update` moves to it, carries the change and tests it again.

You need Rust (stable), Node.js 20, 22 or 24, and git. Codex is a big Rust project: the first build took about 15 minutes here and needs tens of GB of free disk. The change is [about 120 lines in 5 files, most of it tests](patch.diff), Apache-2.0 like Codex.

## How it was proven

| Test | Without the mod | With it |
|---|---|---|
| with the setting off, `@` search finds `playground/modjolt-sample-data.json` in a git-ignored folder, and still finds tracked files | fails (test not there: `0 passed`) | passes |
| with the setting off, nothing from the `.git` folder shows up | fails (test not there) | passes |
| without the setting, the ignored file stays hidden | fails (test not there) | passes |
| `[tui] file_search_respect_gitignore = false` is read from `config.toml` | fails | passes |
| Codex's own file-search tests (gitignore scoping, matching, sessions) | pass | pass |

The search tests run Codex's real file search on a temporary repository with the exact options the TUI uses. Codex's own `codex-tui` and `codex-config` tests: no new failures. One test (`returns_none_for_workspace_write`) fails here with and without the mod.

**Limits:** only the terminal UI's `@` search (`codex` in a terminal) is changed, not the IDE extension or the desktop app. With the setting off, ignored build folders such as `node_modules` or `target` show up in results too. The setting is not in the `/config` panel; set it in `config.toml`.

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
