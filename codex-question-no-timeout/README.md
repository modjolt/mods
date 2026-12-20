<!-- modjolt:generated start -->

# openai/codex: Add a setting to turn off the 60-second auto-resolve of questions: [tui]…

**ModJolt**

A community mod. Not reviewed by ModJolt. Not endorsed by codex.

Add a setting to turn off the 60-second auto-resolve of questions: [tui] disable_question_auto_resolve = true makes questions wait for an answer (openai/codex#28969)

Terminal transcript: the checks of question-no-timeout passing (mod content `681028726edb`, 2026-12-20):

```text
$ modjolt check question-no-timeout
  ✓ question-waits  208s
  ✓ config-key  18s
  ✓ default-unchanged  13s
✓ 3 green, 0 not  (ModJolt 0.4.0-rc.7, darwin-arm64, 2026-12-20)

--- question-waits: sh "$MODJOLT_CHECKS/question-waits.sh"
ok: bottom_pane::request_user_input::tests::modjolt_disabled_auto_resolve_waits_for_answer
ok: bottom_pane::request_user_input::tests::modjolt_disabled_auto_resolve_shows_no_countdown

--- config-key: sh "$MODJOLT_CHECKS/config-key.sh"
ok: config_toml::tui_config_tests::modjolt_config_toml_deserializes_disable_question_auto_resolve

--- default-unchanged: sh "$MODJOLT_CHECKS/default-unchanged.sh"
ok: bottom_pane::request_user_input::tests::nonblocking_question_auto_resolves_over_picker_after_typing_delay
ok: bottom_pane::request_user_input::tests::auto_resolution_hides_timer_during_grace_period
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
