<a href="https://github.com/modjolt/modjolt"><img src="../images/modjolt-mark.png" alt="ModJolt" width="140"></a>

# Codex CLI, with questions that wait for you

**Made with [ModJolt](https://github.com/modjolt/modjolt):** describe the feature you want in an open-source app, Claude Code builds it, and ModJolt tests it and keeps it working when the app updates. Not affiliated with or endorsed by OpenAI.

When Codex asks you a question outside Plan mode, it picks an answer for you if you don't reply within about two minutes (a hidden 60-second grace period, then a 60-second countdown). This adds one setting that turns that off:

```toml
# ~/.codex/config.toml
[tui]
disable_question_auto_resolve = true
```

With it, the question stays open with no countdown until you answer. Without it, Codex behaves exactly as it ships. For Codex CLI **0.179.0** (`rust-v0.179.0`).

[229 people asked for this](https://github.com/openai/codex/issues/28969) (counted on 2026-12-21).

## Get it

In Claude Code:

```text
/plugin install modjolt --marketplace modjolt/modjolt
```

then paste:

```text
Give me openai/codex rust-v0.179.0 with this exact mod: https://github.com/modjolt/mods/tree/9f90a5861b43ebd4406f83bf428bef2187b3b81f/codex-question-no-timeout and nothing else.
```

ModJolt fetches Codex and only this folder, then asks for **your** approval in your own terminal before anything runs. The build and the tests run in the system sandbox with no network. Then `modjolt use --link` puts the new `codex` on your PATH. When Codex releases a new version, `modjolt update` moves to it, carries the change and tests it again.

You need Rust (stable), Node.js 20, 22 or 24, and git. Codex is a big Rust project: the first build took about 15 minutes here and needs tens of GB of free disk. The change is [about 100 lines in 9 files](patch.diff), Apache-2.0 like Codex.

## How it was proven

| Test | Without the mod | With it |
|---|---|---|
| a non-blocking question with the setting on is still open an hour later, nothing answered for you, no countdown shown | fails (test not there: `0 passed`) | passes |
| `[tui] disable_question_auto_resolve = true` is read from `config.toml` | fails | passes |
| without the setting, a question still auto-resolves after the grace period and countdown (Codex's own tests) | passes | passes |

Codex's own `codex-tui` and `codex-config` tests: no new failures. One test (`returns_none_for_workspace_write`) fails here with and without the mod.

**Limits:** only the terminal UI (`codex` in a terminal) is changed, not the IDE extension or the desktop app. The setting is not shown in the `/config` panel; set it in `config.toml`. Plan-mode questions already wait and are unchanged.

## Where it runs, and what was checked

| | Application runtime | Check record |
|---|---|---|
| macOS | Native. The checks ran the app on the host. | Code: commit `def35dcf1e9d` (from tag `rust-v0.179.0`), mod content `681028726edb`. Environment: macOS 27.3 (Apple silicon), on the host. Checks: question-waits passed, config-key passed, default-unchanged passed. Date: 2026-12-20. ModJolt 0.4.0-rc.7. |
| Linux | Not recorded. | Not recorded. |

ModJolt has not reviewed this mod. The author's own verification is not assumed: ModJolt runs every check again on your machine when you import it. The checks ran with Node 24.22.3.

## What it does and does not do

It changes these files of openai/codex at commit `def35dcf1e9d` (from tag `rust-v0.179.0`):

- `codex-rs/config/src/tui_config_tests.rs`
- `codex-rs/config/src/types.rs`
- `codex-rs/core/config.schema.json`
- `codex-rs/tui/src/bottom_pane/mod.rs`
- `codex-rs/tui/src/bottom_pane/request_user_input/mod.rs`
- `codex-rs/tui/src/bottom_pane/startup.rs`
- `codex-rs/tui/src/chatwidget/constructor.rs`
- `codex-rs/tui/src/startup_draft.rs`
- `codex-rs/utils/cli/src/legacy_fields.rs`

| Check | What it shows | Command |
|---|---|---|
| `question-waits` | proof: failed without the mod, passed with it | `sh "$MODJOLT_CHECKS/question-waits.sh"` |
| `config-key` | proof: failed without the mod, passed with it | `sh "$MODJOLT_CHECKS/config-key.sh"` |
| `default-unchanged` | guard: passed with and without the mod | `sh "$MODJOLT_CHECKS/default-unchanged.sh"` |

It does not touch your existing copies of codex or their data: your agent fetches a fresh copy. Undo restores code, not data the app stored while the mod ran. A check proves the behaviour it tests, not that the code is safe.

**Safety.** Someone else's code. Its checks, dependency install and build then run in the operating system's sandbox and with no network (the dependency download alone reaches package registries, and runs no scripts; the dependencies' install scripts, the app's own lifecycle scripts such as `prepare`, and builds then run sandboxed without network). The app then runs with your own rights.

## Licence

- Upstream: [openai/codex](https://github.com/openai/codex), Apache-2.0; its licence file: [UPSTREAM-LICENSE](UPSTREAM-LICENSE) (`LICENSE`). The change follows the upstream licence.
- This repository's own files (checks, docs) are MIT ([LICENSE](LICENSE)), unless their creator says otherwise.
- This mod: ModJolt
- Independent of the openai/codex project. Licence notices stay if the credit below is removed.

<!-- modjolt:generated end -->

Made with [ModJolt](https://github.com/modjolt/modjolt). This line may be removed. The licence notice stays.
