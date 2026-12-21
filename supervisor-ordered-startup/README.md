<!-- modjolt:generated start -->

# Supervisor/supervisor: [supervisord] ordered_startup = true: at startup, a program starts only…

**ModJolt**

A community mod. Not reviewed by ModJolt. Not endorsed by supervisor.

[supervisord] ordered_startup = true: at startup, a program starts only after every autostart program with a lower priority is RUNNING (or has given up). Same priority starts together. Restarts and supervisorctl start are unchanged; default off.

Terminal transcript: the checks of ordered-startup passing (mod content `da3122d52f65`, 2026-12-21):

```text
$ modjolt check ordered-startup
  ✓ starts-in-order  8.4s
  ✓ default-together  8.4s
  ✓ unit-tests  5.6s
✓ 3 green, 0 not  (ModJolt 0.4.0-rc.7, darwin-arm64, 2026-12-21)

--- starts-in-order: sh "$MODJOLT_CHECKS/starts-in-order.sh"
INFO ordered_startup: waiting for priority 1 to be RUNNING before starting the next priority
INFO spawned: 'first' with pid 88359
INFO success: first entered RUNNING state, process has stayed up for > than 2 seconds (startsecs)
INFO ordered_startup: waiting for priority 2 to be RUNNING before starting the next priority
INFO spawned: 'second' with pid 88368
INFO success: second entered RUNNING state, process has stayed up for > than 2 seconds (startsecs)
INFO spawned: 'third' with pid 88376
started at: first 1797836360.165066, second 1797836363.179828, third 1797836366.203506
ok: second 3.0s after first, third 3.0s after second

--- default-together: sh "$MODJOLT_CHECKS/default-together.sh"
INFO spawned: 'first' with pid 88443
INFO spawned: 'second' with pid 88444
INFO spawned: 'third' with pid 88445
INFO success: first entered RUNNING state, process has stayed up for > than 2 seconds (startsecs)
INFO success: second entered RUNNING state, process has stayed up for > than 2 seconds (startsecs)
INFO success: third entered RUNNING state, process has stayed up for > than 2 seconds (startsecs)
started at: first 1797836368.6414971, second 1797836368.648195, third 1797836368.649133
ok: all three started within 0.01s

--- unit-tests: sh "$MODJOLT_CHECKS/unit-tests.sh"
...............................................                          [100%]
407 passed, 30 deselected in 5.23s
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
