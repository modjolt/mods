<a href="https://github.com/modjolt/modjolt"><img src="../images/modjolt-mark.png" alt="ModJolt" width="140"></a>

# kubectl get pods --not-ready

**Made with [ModJolt](https://github.com/modjolt/modjolt):** describe the feature you want in an open-source app, Claude Code builds it, and ModJolt tests it and keeps it working when the app updates. Not affiliated with or endorsed by the Kubernetes project or the CNCF.

`--field-selector status.phase` sees the phase, not readiness, so a pod that is Running but not Ready looks fine. This adds one flag to `kubectl get`:

```sh
kubectl get pods -A --not-ready
kubectl get pods --not-ready -o name    # for scripts
```

It lists only pods that are pending, failed or unknown, or running with a container that is not ready. Completed (Succeeded) pods are left out: they finished, they are not broken. It works with the normal table, `-o wide`, `-o name`, `-o json` and `-o yaml`, and with `-l`, `--field-selector` and `--sort-by`. Without the flag, kubectl behaves exactly as it ships. For kubectl **v1.38.0**.

[148 people asked for this](https://github.com/kubernetes/kubernetes/issues/49387) (counted on 2026-12-21).

## Get it

In Claude Code:

```text
/plugin install modjolt --marketplace modjolt/modjolt
```

then paste:

```text
Give me kubernetes/kubernetes v1.38.0 with this exact mod: https://github.com/modjolt/mods/tree/20a39c11969a8c2c922133734b341d1a6d26bfd8/kubectl-not-ready-pods and nothing else.
```

ModJolt fetches Kubernetes and only this folder, then asks for **your** approval in your own terminal before anything runs. The build and the tests run in the system sandbox with no network. Then `modjolt use --link` puts the new `kubectl` on your PATH. When Kubernetes releases a new version, `modjolt update` moves to it, carries the change and tests it again.

You need Go 1.27 and git. Only `kubectl` is built, from the vendored sources, in about a minute here. The change is [about 230 lines in 3 files, half of it tests](patch.diff), Apache-2.0 like Kubernetes. It is client-side: it works against any cluster, nothing changes on the server.

## How it was proven

| Test | Without the mod | With it |
|---|---|---|
| the built `kubectl`, against a local stand-in API server with five pods: `get pods --not-ready` lists the running-but-not-ready, pending and failed pods, not the ready or completed ones; `-o name` gives exactly those three | fails (`unknown flag: --not-ready`) | passes |
| the same `kubectl` without the flag lists all five pods (table and `-o name`) | passes | passes |
| kubectl's own tests of the `get` command, plus new unit tests for the table and `-o name` paths and for a non-pod resource | pass | pass |

kubectl's own tests of `pkg/cmd/get` and `pkg/cmd/util`: they pass with and without the mod.

**Limits:** pods only: `kubectl get svc --not-ready` says so and stops. Not with `--watch`. A pod being deleted (Terminating) counts by its phase and Ready condition, like any other. The filter runs in kubectl, so the server still sends every pod the other selectors match.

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
