<a href="https://github.com/modjolt/modjolt"><img src="../images/modjolt-mark.png" alt="ModJolt" width="140"></a>

# kustomize, with patterns in `resources`

**Made with [ModJolt](https://github.com/modjolt/modjolt):** describe the feature you want in an open-source app, Claude Code builds it, and ModJolt tests it and keeps it working when the app updates. Not endorsed by the Kubernetes project.

```yaml
# kustomization.yaml
resources:
- deployments/*.yaml
- configmaps/*.yml
- base
```

`kustomize build` loads every matching file of that one directory, in name order. For kustomize **5.8.3**. It follows the tight scope the maintainers described in the thread:

- the pattern is only in the file name: one directory, never recursive (`**` and `apps-*/x.yaml` are refused with a clear message);
- only `.yaml` and `.yml` files match, never dotfiles, and never a `kustomization.yaml` in that directory;
- a pattern that matches nothing is an error, so a typo can't silently drop resources;
- `?` is not a pattern character, and remote targets (`github.com/...?ref=`, `git@...`, `https://...`) are never read as patterns;
- only in `resources:`; explicit files and bases work exactly as before.

[185 people asked for this](https://github.com/kubernetes-sigs/kustomize/issues/3205) in an issue open since November 2020 (counted on 2026-12-20).

## Get it

In Claude Code:

```text
/plugin install modjolt --marketplace modjolt/modjolt
```

then paste:

```text
Give me kubernetes-sigs/kustomize kustomize/v5.8.3 with this exact mod: https://github.com/modjolt/mods/tree/310c0dfeda50f04b14af8dac119427c4014f5a06/kustomize-resource-globs and nothing else.
```

ModJolt fetches kustomize and only this folder, then asks for **your** approval in your own terminal before anything runs. Its tests run in the system sandbox with no network. Then `modjolt use --link` puts the new `kustomize` on your PATH. When kustomize releases a new version, `modjolt update` moves to it, carries the change and tests it again.

You need Go 1.27, Node.js 20, 22 or 24, and git. The change is [two files, about 100 lines](patch.diff), Apache-2.0 like kustomize.

## How it was proven

| Test | Without the mod | With it |
|---|---|---|
| `apps/*.yaml` and `apps/*.yml` load a, b, c in name order; dotfiles, `.txt` and subfolders are left out | fails: `evalsymlink failure on '.../apps/*.yaml'` | passes |
| no match, `**` and a pattern in a directory name are refused; a `kustomization.yaml` is never swept in | fails | passes |
| explicit files and bases build as before | passes | passes |
| a remote target with `?ref=` is never read as a pattern | passes | passes |

kustomize's own tests (`api/internal/target`, `api/krusty`): no new failures. The ones that fail need the network, and fail the same way without the mod. The remote-target guard was added after those tests caught a first version that read `?ref=` as a pattern.

**Limits:** `kubectl kustomize` (built into kubectl) is not changed, only the `kustomize` binary. `kustomize edit` does not write patterns. The [eschewed features](https://kubectl.docs.kubernetes.io/faq/kustomize/eschewedfeatures/) doc is not updated.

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
