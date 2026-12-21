<a href="https://github.com/modjolt/modjolt"><img src="../images/modjolt-mark.png" alt="ModJolt" width="140"></a>

# asdf that uses the best installed match for a partial version

**Made with [ModJolt](https://github.com/modjolt/modjolt):** describe the feature you want in an open-source app, Claude Code builds it, and ModJolt tests it and keeps it working when the app updates. Not affiliated with or endorsed by the asdf project.

asdf needs the exact version: with `python 3.12` in `.tool-versions` and 3.12.4 installed, it says no version is set. This adds one setting to `~/.asdfrc`:

```ini
use_best_matching_version = yes
```

With it, a partial version uses the highest installed version that starts with it: `python 3.12` runs 3.12.4, `nodejs 20` runs your newest 20.x. `3.2` matches `3.2.10` but not `3.20.0`, and a release beats its release candidate. Shims, `asdf exec`, `asdf current` and `asdf where` all see the same version. An exact version that is installed always wins, and nothing is installed for you. Without the setting, asdf behaves as it ships. For asdf **v0.20.2**.

[98 people asked for this](https://github.com/asdf-vm/asdf/issues/352) (counted on 2026-12-21, open since 2018).

## Get it

In Claude Code:

```text
/plugin install modjolt --marketplace modjolt/modjolt
```

then paste:

```text
Give me asdf-vm/asdf v0.20.2 with this exact mod: https://github.com/modjolt/mods/tree/5c504d8f3e7747f2541437ec1f1c3161aba75ff2/asdf-best-matching-version and nothing else. It needs the build step: set it with modjolt config build 'export GOCACHE="$PWD/.apex/cache/go-build" GOFLAGS=-modcacherw GOTOOLCHAIN=local GOPROXY=off && go build -o "$MODJOLT_BUILD/asdf" ./cmd/asdf' before the import.
```

ModJolt fetches asdf and only this folder, then asks for **your** approval in your own terminal before anything runs. The tests run in the system sandbox with no network. You get a built `asdf` in `.apex/build/`; put it in place of the `asdf` on your `PATH` (your installed versions and plugins stay where they are). When asdf releases a new version, `modjolt update` moves to it, carries the change and tests it again.

You need Go and git. The change is [about 120 lines of Go in 2 files, plus tests and the docs entry](patch.diff), under asdf's MIT licence ([UPSTREAM-LICENSE](UPSTREAM-LICENSE)).

## How it was proven

Each check runs the built `asdf` with a test plugin that has 3.2.1, 3.2.10 and 3.20.0 installed, and calls the plugin's command through the real asdf shim.

| Test | Without the mod | With it |
|---|---|---|
| with the setting, `dummy 3.2` runs 3.2.10, `dummy 3` runs 3.20.0, and `asdf current` shows 3.20.0 as installed | fails ("No version is set for command hello") | passes |
| without the setting, `dummy 3.2` still fails, as asdf ships | passes | passes |
| with the setting, an exact `3.2.1` runs 3.2.1, and `dummy 4` (nothing installed) still fails | passes | passes |
| asdf's own tests of resolve, config and shims, with new ones for matching and version order | pass | pass |

asdf's full Go test suite (`go test ./internal/...`): passes with and without the mod. The shell (bats) tests were not run.

**Limits:** it only picks among versions you already have; `asdf install` with a partial version is unchanged. Version order is numeric part by part, which fits most tools but not every naming scheme. Ranges like `>=3.10` are not supported.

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
