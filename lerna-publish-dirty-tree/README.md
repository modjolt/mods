<!-- modjolt:generated start -->

# lerna/lerna: lerna publish --no-verify-working-tree publishes with uncommitted changes…

**ModJolt**

A community mod. Not reviewed by ModJolt. Not endorsed by lerna.

lerna publish --no-verify-working-tree publishes with uncommitted changes (lerna/lerna#2329)

Terminal transcript: the checks of publish-dirty-tree passing (mod content `aeb236e6df03`, 2026-12-21):

```text
$ modjolt check publish-dirty-tree
  ✓ publishes-dirty  1.1s
  ✓ config-key  1.2s
  ✓ default-refuses  1.1s
  ✓ clean-publishes  1.2s
  ✓ unit-tests  4.2s
✓ 5 green, 0 not  (ModJolt 0.4.0-rc.7, darwin-arm64, 2026-12-21)

--- publishes-dirty: sh "$MODJOLT_CHECKS/publishes-dirty.sh"
lerna notice package size:  223 B                                   
lerna notice unpacked size: 155 B                                   
lerna notice shasum:        d899a7fc5105bcf902a311a8964da2bf8d6bfd88
lerna notice integrity:     sha512-v1Rgj3CzYVd/c[...]2/CmXGcn1aY0A==
lerna notice total files:   1                                       
lerna notice 
Successfully published:
 - @mjcheck/a@1.0.0
 - @mjcheck/b@1.0.0
lerna success published 2 packages
exit 0; published: [@mjcheck/a @mjcheck/b ]
ok: published with a dirty working tree

--- config-key: sh "$MODJOLT_CHECKS/config-key.sh"
lerna notice package size:  221 B                                   
lerna notice unpacked size: 155 B                                   
lerna notice shasum:        39c16c7817ff4f8f57e20398df09f6f1cc16f14d
lerna notice integrity:     sha512-z98F079vGmFqw[...]5OdnH1qjmSmYQ==
lerna notice total files:   1                                       
lerna notice 
Successfully published:
 - @mjcheck/a@1.0.0
 - @mjcheck/b@1.0.0
lerna success published 2 packages
exit 0; published: [@mjcheck/a @mjcheck/b ]
ok: lerna.json verifyWorkingTree false works

--- default-refuses: sh "$MODJOLT_CHECKS/default-refuses.sh"
lerna notice cli v10.1.3
lerna ERR! EUNCOMMIT Working tree has uncommitted changes, please commit or remove the following changes before continuing:
lerna ERR! EUNCOMMIT  M .npmrc
lerna ERR! EUNCOMMIT ?? node_modules/
exit 1; published: []
ok: refused, as lerna ships

--- clean-publishes: sh "$MODJOLT_CHECKS/clean-publishes.sh"
lerna notice package size:  219 B                                   
lerna notice unpacked size: 155 B                                   
lerna notice shasum:        3b183ab55c79521cd005f0820394b96d5d749387
lerna notice integrity:     sha512-CX8CFQqYtqFYd[...]XhM7At0VhVwpQ==
lerna notice total files:   1                                       
lerna notice 
Successfully published:
 - @mjcheck/a@1.0.0
 - @mjcheck/b@1.0.0
lerna success published 2 packages
exit 0; published: [@mjcheck/a @mjcheck/b ]
ok: clean tree publishes

--- unit-tests: sh "$MODJOLT_CHECKS/unit-tests.sh"
  - ESM syntax in a file loaded as CommonJS (vitest.shared.ts:1:1). Use a `.mjs` extension or set `"type": "module"` in the closest package.json
Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.

 RUN  v5.0.5 <app>/libs/commands/publish

 ✓ src/lib/publish-from-git.spec.ts (8 tests) 1372ms
 ✓ src/lib/publish-from-package.spec.ts (9 tests) 1403ms

 Test Files  2 passed (2)
      Tests  17 passed (17)
   Start at  12:32:29
   Duration  3.80s (tests 75%, import 22%, transform 2%)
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
| macOS | Native. The checks ran the app on the host. | Code: commit `682e7b7ca862` (from tag `v10.1.3`), mod content `aeb236e6df03`. Environment: macOS 27.3 (Apple silicon), on the host. Checks: publishes-dirty passed, config-key passed, default-refuses passed, clean-publishes passed, unit-tests passed. Date: 2026-12-21. ModJolt 0.4.0-rc.7. |
| Linux | Not recorded. | Not recorded. |

ModJolt has not reviewed this mod. The author's own verification is not assumed: ModJolt runs every check again on your machine when you import it. The checks ran with Node 24.22.3.

## What it does and does not do

It changes these files of lerna/lerna at commit `682e7b7ca862` (from tag `v10.1.3`):

- `libs/commands/publish/README.md`
- `libs/commands/publish/src/command.ts`
- `libs/commands/publish/src/index.ts`
- `libs/commands/publish/src/lib/publish-from-package.spec.ts`

| Check | What it shows | Command |
|---|---|---|
| `publishes-dirty` | proof: failed without the mod, passed with it | `sh "$MODJOLT_CHECKS/publishes-dirty.sh"` |
| `config-key` | proof: failed without the mod, passed with it | `sh "$MODJOLT_CHECKS/config-key.sh"` |
| `default-refuses` | guard: passed with and without the mod | `sh "$MODJOLT_CHECKS/default-refuses.sh"` |
| `clean-publishes` | guard: passed with and without the mod | `sh "$MODJOLT_CHECKS/clean-publishes.sh"` |
| `unit-tests` | guard: passed with and without the mod | `sh "$MODJOLT_CHECKS/unit-tests.sh"` |

The app's own tests: run by the author with this mod (`modjolt test`): no new failures among the tests that ran. This is a partial answer: the app's own tests already fail on the untouched version here (2 failing line(s), exit 1), so some of them may have stopped early o.

It does not touch your existing copies of lerna or their data: your agent fetches a fresh copy. Undo restores code, not data the app stored while the mod ran. A check proves the behaviour it tests, not that the code is safe.

**Safety.** Someone else's code. Its checks, dependency install and build then run in the operating system's sandbox and with no network (the dependency download alone reaches package registries, and runs no scripts; the dependencies' install scripts, the app's own lifecycle scripts such as `prepare`, and builds then run sandboxed without network). The app then runs with your own rights.

## Licence

- Upstream: [lerna/lerna](https://github.com/lerna/lerna), MIT; its licence file: [UPSTREAM-LICENSE](UPSTREAM-LICENSE) (`LICENSE`). The change follows the upstream licence.
- This repository's own files (checks, docs) are MIT ([LICENSE](LICENSE)), unless their creator says otherwise.
- This mod: ModJolt
- Independent of the lerna/lerna project. Licence notices stay if the credit below is removed.

<!-- modjolt:generated end -->

Made with [ModJolt](https://github.com/modjolt/modjolt). This line may be removed. The licence notice stays.
