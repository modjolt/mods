<!-- modjolt:generated start -->

# asdf-vm/asdf: Use the best installed match for a partial version in .tool-versions, behind…

**ModJolt**

A community mod. Not reviewed by ModJolt. Not endorsed by asdf.

Use the best installed match for a partial version in .tool-versions, behind use_best_matching_version = yes (asdf-vm/asdf#352)

Terminal transcript: the checks of best-matching-version passing (mod content `efdb182a86ee`, 2026-12-21):

```text
$ modjolt check best-matching-version
  ✓ partial-picks-best  726ms
  ✓ default-unchanged  531ms
  ✓ exact-and-missing  632ms
  ✓ go-tests  1.5s
✓ 4 green, 0 not  (ModJolt 0.4.0-rc.7, darwin-arm64, 2026-12-21)

--- partial-picks-best: sh "$MODJOLT_CHECKS/partial-picks-best.sh"
dummy 3.2 -> dummy 3.2.10
dummy 3 -> dummy 3.20.0
asdf current: Name            Version         Source                                                                                       Installed
dummy           3.20.0          <app>/.apex/cache/bmv-partial/project/.tool-versions true
ok: partial versions use the best installed match

--- default-unchanged: sh "$MODJOLT_CHECKS/default-unchanged.sh"
exit 126: No version is set for command hello
Consider adding one of the following versions in your config file at <app>/.apex/cache/bmv-default/project/.tool-versions
dummy 3.20.0
dummy 3.2.10
dummy 3.2.1
ok: unchanged without the setting

--- exact-and-missing: sh "$MODJOLT_CHECKS/exact-and-missing.sh"
dummy 3.2.1 -> dummy 3.2.1
dummy 4 -> exit 126: No version is set for command hello
Consider adding one of the following versions in your config file at <app>/.apex/cache/bmv-exact/project/.tool-versions
dummy 3.20.0
dummy 3.2.10
dummy 3.2.1
ok: exact versions and missing versions behave as before

--- go-tests: export GOCACHE="$PWD/.apex/cache/go-build" GOFLAGS=-modcacherw GOTOOLCHAIN=local GOPROXY=off && go test ./internal/resolve/... ./internal/config/... ./internal/shims/...
ok  	github.com/asdf-vm/asdf/internal/resolve	(cached)
ok  	github.com/asdf-vm/asdf/internal/config	(cached)
ok  	github.com/asdf-vm/asdf/internal/shims	(cached)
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
| macOS | Native. The checks ran the app on the host. | Code: commit `cb72590e9f96` (from tag `v0.20.2`), mod content `efdb182a86ee`. Environment: macOS 27.3 (Apple silicon), on the host. Checks: partial-picks-best passed, default-unchanged passed, exact-and-missing passed, go-tests passed. Date: 2026-12-21. ModJolt 0.4.0-rc.7. |
| Linux | Not recorded. | Not recorded. |

ModJolt has not reviewed this mod. The author's own verification is not assumed: ModJolt runs every check again on your machine when you import it.

## What it does and does not do

It changes these files of asdf-vm/asdf at commit `cb72590e9f96` (from tag `v0.20.2`):

- `docs/manage/configuration.md`
- `internal/config/config.go`
- `internal/resolve/resolve.go`
- `internal/resolve/resolve_test.go`
- `internal/resolve/testdata/asdfrc-best-matching`

| Check | What it shows | Command |
|---|---|---|
| `partial-picks-best` | proof: failed without the mod, passed with it | `sh "$MODJOLT_CHECKS/partial-picks-best.sh"` |
| `default-unchanged` | guard: passed with and without the mod | `sh "$MODJOLT_CHECKS/default-unchanged.sh"` |
| `exact-and-missing` | guard: passed with and without the mod | `sh "$MODJOLT_CHECKS/exact-and-missing.sh"` |
| `go-tests` | guard: passed with and without the mod | `export GOCACHE="$PWD/.apex/cache/go-build" GOFLAGS=-modcacherw GOTOOLCHAIN=local GOPROXY=off && go test ./internal/resol…` |

The app's own tests: run by the author with this mod (`modjolt test`): the app's own tests pass with your mods.

It does not touch your existing copies of asdf or their data: your agent fetches a fresh copy. Undo restores code, not data the app stored while the mod ran. A check proves the behaviour it tests, not that the code is safe.

**Safety.** Someone else's code. Its checks, dependency install and build then run in the operating system's sandbox and with no network (the dependency download alone reaches package hosts, pinned by the lock file, and runs nothing; the rest of the install and builds then run sandboxed without network). The app then runs with your own rights.

## Licence

- Upstream: [asdf-vm/asdf](https://github.com/asdf-vm/asdf), MIT; its licence file: [UPSTREAM-LICENSE](UPSTREAM-LICENSE) (`LICENSE`). The change follows the upstream licence.
- This repository's own files (checks, docs) are MIT ([LICENSE](LICENSE)), unless their creator says otherwise.
- This mod: ModJolt
- Independent of the asdf-vm/asdf project. Licence notices stay if the credit below is removed.

<!-- modjolt:generated end -->

Made with [ModJolt](https://github.com/modjolt/modjolt). This line may be removed. The licence notice stays.
