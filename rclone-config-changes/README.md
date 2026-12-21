<a href="https://github.com/modjolt/modjolt"><img src="../images/modjolt-mark.png" alt="ModJolt" width="140"></a>

# rclone with a read-only config file

**Made with [ModJolt](https://github.com/modjolt/modjolt):** describe the feature you want in an open-source app, Claude Code builds it, and ModJolt tests it and keeps it working when the app updates. Not affiliated with or endorsed by the rclone project.

rclone writes to `rclone.conf` while it runs: refreshed OAuth tokens, cached values, `rclone config`. That breaks a config kept in a dotfiles repo, a read-only mount, a container image or a secrets store. This adds the design rclone's maintainer suggested in the request, a second file for everything rclone changes:

```sh
rclone --config-changes ~/.cache/rclone/changes.conf lsf remote:
# or
export RCLONE_CONFIG_CHANGES=~/.cache/rclone/changes.conf
```

With it, `rclone.conf` is only read. What rclone writes goes to the changes file, and when rclone reads the config, the changes file is applied on top: a refreshed token there wins over the old one, and a remote that is only in the changes file can be used too. `rclone config show` shows the two together. Deleting a remote or value that is in `rclone.conf` logs an error and leaves it. Without the option, rclone writes `rclone.conf` as it does today. For rclone **v1.76.1**.

[59 people asked for this](https://github.com/rclone/rclone/issues/3655) (counted on 2026-12-21, open since 2019).

## Get it

In Claude Code:

```text
/plugin install modjolt --marketplace modjolt/modjolt
```

then paste:

```text
Give me rclone/rclone v1.76.1 with this exact mod: https://github.com/modjolt/mods/tree/6c88d12203645c4162d0676800c941a0b0cbebf1/rclone-config-changes and nothing else. It needs the build step: set it with modjolt config build 'export GOCACHE="$PWD/.apex/cache/go-build" GOFLAGS=-modcacherw GOTOOLCHAIN=local GOPROXY=off && go build -o "$MODJOLT_BUILD/rclone" .' before the import.
```

ModJolt fetches rclone and only this folder, then asks for **your** approval in your own terminal before anything runs. The tests run in the system sandbox with no network. You get a built `rclone` in `.apex/build/`; put it in place of the `rclone` on your `PATH`. When rclone releases a new version, `modjolt update` moves to it, carries the change and tests it again.

You need Go and git. The change is [about 150 lines of Go in `fs/config`, plus tests and the docs entry](patch.diff), under rclone's MIT licence ([UPSTREAM-COPYING](UPSTREAM-COPYING)).

## How it was proven

Each check runs the built `rclone` with a read-only `rclone.conf` (`chmod 444`) that has two local-folder remotes. No network.

| Test | Without the mod | With it |
|---|---|---|
| `config update` with `--config-changes` writes the changes file, `rclone.conf` stays byte for byte the same, and `config show` shows both | fails (no such option) | passes |
| a remote's folder set in the changes file wins over `rclone.conf`, a remote only in the changes file works, and `RCLONE_CONFIG_CHANGES` does the same | fails | passes |
| `config delete` of a remote in `rclone.conf` says it can't and keeps the remote | fails | passes |
| without the option, `config update` writes `rclone.conf` as before | passes | passes |
| rclone's tests for `fs/config`, with 4 new ones for the changes file | pass | pass |

rclone's tests for `./fs/...` and `./cmd/config/...`: the same 29 packages pass with and without the mod; `fs/logger` fails on this Mac with and without it.

**Limits:** values in `rclone.conf` can't be deleted while the option is on, only overridden. It was not tested with an encrypted config.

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
