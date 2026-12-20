<a href="https://github.com/modjolt/modjolt"><img src="../images/modjolt-mark.png" alt="ModJolt" width="140"></a>

# docker push, with several images in one command

**Made with [ModJolt](https://github.com/modjolt/modjolt):** describe the feature you want in an open-source app, Claude Code builds it, and ModJolt tests it and keeps it working when the app updates. Not endorsed by Docker.

```console
$ docker push org/api:1.4.2 org/api:1.4 org/api:latest org/worker:1.4.2
```

Every name is checked before anything is pushed. If one push fails, the others still go, and the command fails at the end, naming each image that did not push. One image works exactly as before, and `--all-tags` still works per image. For the docker CLI **29.10.2**.

[496 people asked for this](https://github.com/docker/cli/issues/267) in an issue open since June 2017 (counted on 2026-12-20).

## Get it

In Claude Code:

```text
/plugin install modjolt --marketplace modjolt/modjolt
```

then paste:

```text
Give me docker/cli v29.10.2 with this exact mod: https://github.com/modjolt/mods/tree/15c776a8f887227461130ddb331761f93936304c/docker-push-many and nothing else.
```

ModJolt fetches the docker CLI and only this folder, then asks for **your** approval in your own terminal before anything runs. Its tests run in the system sandbox with no network, against a stand-in Docker daemon. Then `modjolt use --link` puts the new `docker` on your PATH; it talks to your existing Docker Engine or Docker Desktop as before. When Docker releases a new CLI, `modjolt update` moves to it, carries the change and tests it again.

You need Go 1.26 or newer to build it, plus Node.js 20, 22 or 24 and git. The change itself is [one file](patch.diff), Apache-2.0 like the docker CLI.

## How it was proven

| Test | Without the mod | With it |
|---|---|---|
| `docker push` with three images pushes all three, in order | fails: `'docker push' requires 1 argument` | passes |
| one failing image does not stop the others, and the command fails naming it | fails | passes |
| one image pushes as before; a bad name stops everything before any push | passes | passes |

The docker CLI's own image tests pass too, except one that asserts the old one-argument message (now "requires at least 1 argument").

**Limits:** pushes run one after another, not in parallel, and not as one atomic operation: an atomic push of several tags would need the registry's help ([as noted in the thread](https://github.com/docker/cli/issues/267)). The `docker push` reference page is not updated.

## Where it runs, and what was checked

| | Application runtime | Check record |
|---|---|---|
| macOS | Native. The checks ran the app on the host. | Code: commit `57d3ebd50e85` (from tag `v29.10.2`), mod content `aa727f56895c`. Environment: macOS 27.3 (Apple silicon), on the host. Checks: push-many passed, push-many-errors passed, push-one-unchanged passed. Date: 2026-12-20. ModJolt 0.4.0-rc.7. |
| Linux | Not recorded. | Not recorded. |

ModJolt has not reviewed this mod. The author's own verification is not assumed: ModJolt runs every check again on your machine when you import it.

## What it does and does not do

It changes these files of docker/cli at commit `57d3ebd50e85` (from tag `v29.10.2`):

- `cli/command/image/push.go`

| Check | What it shows | Command |
|---|---|---|
| `push-many` | proof: failed without the mod, passed with it | `sh "$MODJOLT_CHECKS/push-many.sh"` |
| `push-many-errors` | proof: failed without the mod, passed with it | `sh "$MODJOLT_CHECKS/push-many-errors.sh"` |
| `push-one-unchanged` | guard: passed with and without the mod | `sh "$MODJOLT_CHECKS/push-one-unchanged.sh"` |

The app's own tests: run by the author with this mod (`modjolt test`): no unexpected failures among the tests that ran. 2 app test(s) fail because of your mods and were accepted as intended.

It does not touch your existing copies of cli or their data: your agent fetches a fresh copy. Undo restores code, not data the app stored while the mod ran. A check proves the behaviour it tests, not that the code is safe.

**Safety.** Someone else's code. Its checks, dependency install and build then run in the operating system's sandbox and with no network (the dependency download alone reaches package hosts, pinned by the lock file, and runs nothing; the rest of the install and builds then run sandboxed without network). The app then runs with your own rights.

## Licence

- Upstream: [docker/cli](https://github.com/docker/cli), Apache-2.0; its licence file: [UPSTREAM-LICENSE](UPSTREAM-LICENSE) (`LICENSE`). The change follows the upstream licence.
- This repository's own files (checks, docs) are MIT ([LICENSE](LICENSE)), unless their creator says otherwise.
- This mod: ModJolt
- Independent of the docker/cli project. Licence notices stay if the credit below is removed.

<!-- modjolt:generated end -->

Made with [ModJolt](https://github.com/modjolt/modjolt). This line may be removed. The licence notice stays.
