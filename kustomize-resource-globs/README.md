<!-- modjolt:generated start -->

# kubernetes-sigs/kustomize: Enable globbing in the resources field of kustomization.yaml, tightly scoped…

**ModJolt**

A community mod. Not reviewed by ModJolt. Not endorsed by kustomize.

Enable globbing in the resources field of kustomization.yaml, tightly scoped as the maintainers asked: one directory, .yaml/.yml files only, not recursive (kubernetes-sigs/kustomize#3205)

Terminal transcript: the checks of resource-globs passing (mod content `a02c572035aa`, 2026-12-20):

```text
$ modjolt check resource-globs
  ✓ globs  794ms
  ✓ glob-rules  214ms
  ✓ explicit-unchanged  166ms
  ✓ remote-untouched  251ms
✓ 4 green, 0 not  (ModJolt 0.4.0-rc.7, darwin-arm64, 2026-12-20)

--- globs: sh "$MODJOLT_CHECKS/globs.sh"
ok

--- glob-rules: sh "$MODJOLT_CHECKS/glob-rules.sh"
ok

--- explicit-unchanged: sh "$MODJOLT_CHECKS/explicit-unchanged.sh"
ok

--- remote-untouched: sh "$MODJOLT_CHECKS/remote-untouched.sh"
ok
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
| macOS | Native. The checks ran the app on the host. | Code: commit `6e4452f7b136` (from tag `kustomize/v5.8.3`), mod content `a02c572035aa`. Environment: macOS 27.3 (Apple silicon), on the host. Checks: globs passed, glob-rules passed, explicit-unchanged passed, remote-untouched passed. Date: 2026-12-20. ModJolt 0.4.0-rc.7. |
| Linux | Not recorded. | Not recorded. |

ModJolt has not reviewed this mod. The author's own verification is not assumed: ModJolt runs every check again on your machine when you import it.

## What it does and does not do

It changes these files of kubernetes-sigs/kustomize at commit `6e4452f7b136` (from tag `kustomize/v5.8.3`):

- `api/internal/loader/fileloader.go`
- `api/internal/target/kusttarget.go`

| Check | What it shows | Command |
|---|---|---|
| `globs` | proof: failed without the mod, passed with it | `sh "$MODJOLT_CHECKS/globs.sh"` |
| `glob-rules` | proof: failed without the mod, passed with it | `sh "$MODJOLT_CHECKS/glob-rules.sh"` |
| `explicit-unchanged` | guard: passed with and without the mod | `sh "$MODJOLT_CHECKS/explicit-unchanged.sh"` |
| `remote-untouched` | guard: passed with and without the mod | `sh "$MODJOLT_CHECKS/remote-untouched.sh"` |

The app's own tests: run by the author with this mod (`modjolt test`): no new failures among the tests that ran. This is a partial answer: the app's own tests already fail on the untouched version here (28 failing line(s), exit 1), so some of them may have stopped early .

It does not touch your existing copies of kustomize or their data: your agent fetches a fresh copy. Undo restores code, not data the app stored while the mod ran. A check proves the behaviour it tests, not that the code is safe.

**Safety.** Someone else's code. Its checks, dependency install and build then run in the operating system's sandbox and with no network (the dependency download alone reaches package hosts, pinned by the lock file, and runs nothing; the rest of the install and builds then run sandboxed without network). The app then runs with your own rights.

## Licence

- Upstream: [kubernetes-sigs/kustomize](https://github.com/kubernetes-sigs/kustomize), Apache-2.0; its licence files: [UPSTREAM-LICENSE](UPSTREAM-LICENSE) (`LICENSE`), [UPSTREAM-LICENSE_TEMPLATE](UPSTREAM-LICENSE_TEMPLATE) (`LICENSE_TEMPLATE`). The change follows the upstream licence.
- This repository's own files (checks, docs) are MIT ([LICENSE](LICENSE)), unless their creator says otherwise.
- This mod: ModJolt
- Independent of the kubernetes-sigs/kustomize project. Licence notices stay if the credit below is removed.

<!-- modjolt:generated end -->

Made with [ModJolt](https://github.com/modjolt/modjolt). This line may be removed. The licence notice stays.
