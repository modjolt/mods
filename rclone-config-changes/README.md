<!-- modjolt:generated start -->

# rclone/rclone: --config-changes FILE: keep the config file read-only and write changes…

**ModJolt**

A community mod. Not reviewed by ModJolt. Not endorsed by rclone.

--config-changes FILE: keep the config file read-only and write changes rclone makes (tokens, cached values) to a separate file (rclone/rclone#3655)

Terminal transcript: the checks of config-changes passing (mod content `eeef52ad6a96`, 2026-12-21):

```text
$ modjolt check config-changes
  ✓ writes-changes  1.5s
  ✓ changes-apply  312ms
  ✓ delete-refused  264ms
  ✓ default-unchanged  258ms
  ✓ go-tests  1.4s
✓ 5 green, 0 not  (ModJolt 0.4.0-rc.7, darwin-arm64, 2026-12-21)

--- writes-changes: sh "$MODJOLT_CHECKS/writes-changes.sh"
[keep]
type = local
description = my notes
ok

--- changes-apply: sh "$MODJOLT_CHECKS/changes-apply.sh"
from-b.txt
from-a.txt
from-b.txt
ok

--- delete-refused: sh "$MODJOLT_CHECKS/delete-refused.sh"
2026/12/21 14:40:48 ERROR : Can't delete section "keep": it is in the config file, which --config-changes leaves unchanged
docs:
keep:
ok

--- default-unchanged: sh "$MODJOLT_CHECKS/default-unchanged.sh"
from-a.txt
ok

--- go-tests: sh "$MODJOLT_CHECKS/go-tests.sh"
ok  	github.com/rclone/rclone/fs/config	(cached)
ok  	github.com/rclone/rclone/fs/config/configfile	(cached)
?   	github.com/rclone/rclone/fs/config/configflags	[no test files]
ok  	github.com/rclone/rclone/fs/config/configmap	(cached)
ok  	github.com/rclone/rclone/fs/config/configstruct	(cached)
?   	github.com/rclone/rclone/fs/config/flags	[no test files]
ok  	github.com/rclone/rclone/fs/config/obscure	(cached)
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
| macOS | Native. The checks ran the app on the host. | Code: commit `90b51bb9bccc` (from tag `v1.76.1`), mod content `eeef52ad6a96`. Environment: macOS 27.3 (Apple silicon), on the host. Checks: writes-changes passed, changes-apply passed, delete-refused passed, default-unchanged passed, go-tests passed. Date: 2026-12-21. ModJolt 0.4.0-rc.7. |
| Linux | Not recorded. | Not recorded. |

ModJolt has not reviewed this mod. The author's own verification is not assumed: ModJolt runs every check again on your machine when you import it.

## What it does and does not do

It changes these files of rclone/rclone at commit `90b51bb9bccc` (from tag `v1.76.1`):

- `docs/content/docs.md`
- `fs/config/config.go`
- `fs/config/configfile/configfile.go`
- `fs/config/configfile/configfile_test.go`
- `fs/config/configflags/configflags.go`

| Check | What it shows | Command |
|---|---|---|
| `writes-changes` | proof: failed without the mod, passed with it | `sh "$MODJOLT_CHECKS/writes-changes.sh"` |
| `changes-apply` | proof: failed without the mod, passed with it | `sh "$MODJOLT_CHECKS/changes-apply.sh"` |
| `delete-refused` | proof: failed without the mod, passed with it | `sh "$MODJOLT_CHECKS/delete-refused.sh"` |
| `default-unchanged` | guard: passed with and without the mod | `sh "$MODJOLT_CHECKS/default-unchanged.sh"` |
| `go-tests` | guard: passed with and without the mod | `sh "$MODJOLT_CHECKS/go-tests.sh"` |

The app's own tests: run by the author with this mod (`modjolt test`): no new failures among the tests that ran. This is a partial answer: the app's own tests already fail on the untouched version here (7 failing line(s), exit 1), so some of them may have stopped early o.

It does not touch your existing copies of rclone or their data: your agent fetches a fresh copy. Undo restores code, not data the app stored while the mod ran. A check proves the behaviour it tests, not that the code is safe.

**Safety.** Someone else's code. Its checks, dependency install and build then run in the operating system's sandbox and with no network (the dependency download alone reaches package hosts, pinned by the lock file, and runs nothing; the rest of the install and builds then run sandboxed without network). The app then runs with your own rights.

## Licence

- Upstream: [rclone/rclone](https://github.com/rclone/rclone), MIT; its licence file: [UPSTREAM-COPYING](UPSTREAM-COPYING) (`COPYING`). The change follows the upstream licence.
- This repository's own files (checks, docs) are MIT ([LICENSE](LICENSE)), unless their creator says otherwise.
- This mod: ModJolt
- Independent of the rclone/rclone project. Licence notices stay if the credit below is removed.

<!-- modjolt:generated end -->

Made with [ModJolt](https://github.com/modjolt/modjolt). This line may be removed. The licence notice stays.
