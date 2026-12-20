<!-- modjolt:generated start -->

# docker/cli: Allow docker push to push multiple tags or images in one command: docker…

**ModJolt**

A community mod. Not reviewed by ModJolt. Not endorsed by cli.

Allow docker push to push multiple tags or images in one command: docker push org/image-a:some_tag org/image-b:other_tag (docker/cli#267)

Terminal transcript: the checks of push-many passing (mod content `aa727f56895c`, 2026-12-20):

```text
$ modjolt check push-many
  ✓ push-many  866ms
  ✓ push-many-errors  306ms
  ✓ push-one-unchanged  313ms
✓ 3 green, 0 not  (ModJolt 0.4.0-rc.7, darwin-arm64, 2026-12-20)

--- push-many: sh "$MODJOLT_CHECKS/push-many.sh"
ok

--- push-many-errors: sh "$MODJOLT_CHECKS/push-many-errors.sh"
ok

--- push-one-unchanged: sh "$MODJOLT_CHECKS/push-one-unchanged.sh"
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
