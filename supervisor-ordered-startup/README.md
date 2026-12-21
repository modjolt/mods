<a href="https://github.com/modjolt/modjolt"><img src="../images/modjolt-mark.png" alt="ModJolt" width="140"></a>

# supervisord that starts programs in priority order

**Made with [ModJolt](https://github.com/modjolt/modjolt):** describe the feature you want in an open-source app, Claude Code builds it, and ModJolt tests it and keeps it working when the app updates. Not affiliated with or endorsed by the Supervisor project.

`priority` sorts the start order, but supervisord doesn't wait: every program is spawned in the same moment, so a worker can start before the database it needs. This adds one setting:

```ini
[supervisord]
ordered_startup = true
```

With it, the first start of each `autostart` program waits until every `autostart` program with a lower `priority` is `RUNNING` (it stayed up for its `startsecs`) or has given up (`FATAL`, or `EXITED` for one-shot jobs). Programs with the same priority start together. Without it, supervisord behaves exactly as it ships. For supervisor **4.3.0**.

[236 people asked for this](https://github.com/Supervisor/supervisor/issues/122) (counted on 2026-12-21, open since 2012).

## Get it

In Claude Code:

```text
/plugin install modjolt --marketplace modjolt/modjolt
```

then paste:

```text
Give me Supervisor/supervisor 4.3.0 with this exact mod: https://github.com/modjolt/mods/tree/79e26b96e28e171a97c76b9820dfd50cc4b9c964/supervisor-ordered-startup and nothing else.
```

ModJolt fetches supervisor and only this folder, then asks for **your** approval in your own terminal before anything runs. The tests run in the system sandbox with no network. You get a private environment with the modded `supervisord` in `.apex/venv/bin/`; point your service at it. When supervisor releases a new version, `modjolt update` moves to it, carries the change and tests it again.

You need Python 3, [uv](https://docs.astral.sh/uv/) and git. The change is [about 160 lines in 7 files, half of it tests and docs](patch.diff), under supervisor's own licence ([UPSTREAM-LICENSE](UPSTREAM-LICENSE)); each changed file carries a line saying so, as that licence asks.

## How it was proven

| Test | Without the mod | With it |
|---|---|---|
| the real `supervisord` runs three programs (priorities 1, 2, 3, `startsecs=2`) that record when they start: with `ordered_startup = true`, priority 2 starts only after priority 1 is `RUNNING`, and 3 after 2 | fails (all three start in the same moment) | passes (each 3 s after the one before) |
| the same three programs without the setting all start at once, as supervisord ships | passes | passes |
| supervisor's own tests of options, processes, supervisord and events, with new tests for the setting, the start gate, equal priorities, programs that gave up, `autostart=false` and restarts | pass | pass |

The full test suite: no new failures. 40 of its tests write to a fixed `/tmp` path, which ModJolt's sandbox closes, so they fail here with and without the mod.

**Limits:** only the first start at boot (and after `reload`) is ordered. Restarts by `autorestart` and `supervisorctl start` are not held. "Ready" means `RUNNING` after `startsecs`, not a health check: set `startsecs` long enough for the program to be usable. A program that never reaches `RUNNING` holds the next priorities until it gives up after `startretries`.

## Where it runs, and what was checked

| | Application runtime | Check record |
|---|---|---|
| macOS | Native. The checks ran the app on the host. | Code: commit `dbca8d457e61` (from tag `4.3.0`), mod content `da3122d52f65`. Environment: macOS 27.3 (Apple silicon), on the host. Checks: starts-in-order passed, default-together passed, unit-tests passed. Date: 2026-12-21. ModJolt 0.4.0-rc.7. |
| Linux | Not recorded. | Not recorded. |

ModJolt has not reviewed this mod. The author's own verification is not assumed: ModJolt runs every check again on your machine when you import it.

## What it does and does not do

It changes these files of Supervisor/supervisor at commit `dbca8d457e61` (from tag `4.3.0`):

- `docs/._configuration.rst`
- `docs/configuration.rst`
- `supervisor/._options.py`
- `supervisor/._process.py`
- `supervisor/._supervisord.py`
- `supervisor/options.py`
- `supervisor/process.py`
- `supervisor/supervisord.py`
- `supervisor/tests/._test_options.py`
- `supervisor/tests/._test_process.py`
- `supervisor/tests/._test_supervisord.py`
- `supervisor/tests/test_options.py`
- `supervisor/tests/test_process.py`
- `supervisor/tests/test_supervisord.py`

| Check | What it shows | Command |
|---|---|---|
| `starts-in-order` | proof: failed without the mod, passed with it | `sh "$MODJOLT_CHECKS/starts-in-order.sh"` |
| `default-together` | guard: passed with and without the mod | `sh "$MODJOLT_CHECKS/default-together.sh"` |
| `unit-tests` | guard: passed with and without the mod | `sh "$MODJOLT_CHECKS/unit-tests.sh"` |

The app's own tests: run by the author with this mod (`modjolt test`): no new failures among the tests that ran. This is a partial answer: the app's own tests already fail on the untouched version here (40 failing line(s), exit 1), so some of them may have stopped early .

It does not touch your existing copies of supervisor or their data: your agent fetches a fresh copy. Undo restores code, not data the app stored while the mod ran. A check proves the behaviour it tests, not that the code is safe.

**Safety.** Someone else's code. Its checks, dependency install and build then run in the operating system's sandbox and with no network (the dependency download alone reaches package hosts, pinned by the lock file, and runs nothing; the rest of the install and builds then run sandboxed without network). The app then runs with your own rights.

## Licence

- Upstream: [Supervisor/supervisor](https://github.com/Supervisor/supervisor) (its licence could not be read: check it before sharing). The change follows the upstream licence.
- This repository's own files (checks, docs) are MIT ([LICENSE](LICENSE)), unless their creator says otherwise.
- This mod: ModJolt
- Independent of the Supervisor/supervisor project. Licence notices stay if the credit below is removed.

<!-- modjolt:generated end -->

Made with [ModJolt](https://github.com/modjolt/modjolt). This line may be removed. The licence notice stays.
