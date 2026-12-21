<!-- modjolt:generated start -->

# kubernetes/kubernetes: kubectl get pods --not-ready: list only pods that are not ready (pending,…

**ModJolt**

A community mod. Not reviewed by ModJolt. Not endorsed by kubernetes.

kubectl get pods --not-ready: list only pods that are not ready (pending, failed, unknown, or running with a container not ready); completed pods are left out. Works with table output and -o name/json/yaml. Without the flag nothing changes.

Terminal transcript: the checks of not-ready-pods passing (mod content `4edda85638e6`, 2026-12-21):

```text
$ modjolt check not-ready-pods
  ✓ not-ready  1.6s
  ✓ all-pods  465ms
  ✓ get-tests  2.8s
✓ 3 green, 0 not  (ModJolt 0.4.0-rc.7, darwin-arm64, 2026-12-21)

--- not-ready: sh "$MODJOLT_CHECKS/not-ready.sh"
NAME           STATUS
web-starting   Running
web-pending    Pending
job-failed     Failed
pod/web-starting
pod/web-pending
pod/job-failed

--- all-pods: sh "$MODJOLT_CHECKS/all-pods.sh"
NAME           STATUS
web-ready      Running
web-starting   Running
web-pending    Pending
job-done       Succeeded
job-failed     Failed

--- get-tests: sh "$MODJOLT_CHECKS/get-tests.sh"
ok  	k8s.io/kubectl/pkg/cmd/get	(cached)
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
| macOS | Native. The checks ran the app on the host. | Code: commit `bc998a1c03da` (from tag `v1.38.0`), mod content `4edda85638e6`. Environment: macOS 27.3 (Apple silicon), on the host. Checks: not-ready passed, all-pods passed, get-tests passed. Date: 2026-12-21. ModJolt 0.4.0-rc.7. |
| Linux | Not recorded. | Not recorded. |

ModJolt has not reviewed this mod. The author's own verification is not assumed: ModJolt runs every check again on your machine when you import it.

## What it does and does not do

It changes these files of kubernetes/kubernetes at commit `bc998a1c03da` (from tag `v1.38.0`):

- `staging/src/k8s.io/kubectl/pkg/cmd/get/get.go`
- `staging/src/k8s.io/kubectl/pkg/cmd/get/not_ready.go`
- `staging/src/k8s.io/kubectl/pkg/cmd/get/not_ready_test.go`

| Check | What it shows | Command |
|---|---|---|
| `not-ready` | proof: failed without the mod, passed with it | `sh "$MODJOLT_CHECKS/not-ready.sh"` |
| `all-pods` | guard: passed with and without the mod | `sh "$MODJOLT_CHECKS/all-pods.sh"` |
| `get-tests` | guard: passed with and without the mod | `sh "$MODJOLT_CHECKS/get-tests.sh"` |

The app's own tests: run by the author with this mod (`modjolt test`): the app's own tests pass with your mods.

Flagged by the automatic screen (shown again before you approve):

- names a new network address: www.apache.org (staging/src/k8s.io/kubectl/pkg/cmd/get/not_ready.go, staging/src/k8s.io/kubectl/pkg/cmd/get/not_ready_test.go)

It does not touch your existing copies of kubernetes or their data: your agent fetches a fresh copy. Undo restores code, not data the app stored while the mod ran. A check proves the behaviour it tests, not that the code is safe.

**Safety.** Someone else's code. Its checks, dependency install and build then run in the operating system's sandbox and with no network (the dependency download alone reaches package hosts, pinned by the lock file, and runs nothing; the rest of the install and builds then run sandboxed without network). The app then runs with your own rights.

## Licence

- Upstream: [kubernetes/kubernetes](https://github.com/kubernetes/kubernetes), Apache-2.0; its licence file: [UPSTREAM-LICENSE](UPSTREAM-LICENSE) (`LICENSE`). The change follows the upstream licence.
- This repository's own files (checks, docs) are MIT ([LICENSE](LICENSE)), unless their creator says otherwise.
- This mod: ModJolt
- Independent of the kubernetes/kubernetes project. Licence notices stay if the credit below is removed.

<!-- modjolt:generated end -->

Made with [ModJolt](https://github.com/modjolt/modjolt). This line may be removed. The licence notice stays.
