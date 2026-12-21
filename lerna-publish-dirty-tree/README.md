<a href="https://github.com/modjolt/modjolt"><img src="../images/modjolt-mark.png" alt="ModJolt" width="140"></a>

# lerna publish with uncommitted changes

**Made with [ModJolt](https://github.com/modjolt/modjolt):** describe the feature you want in an open-source app, Claude Code builds it, and ModJolt tests it and keeps it working when the app updates. Not affiliated with or endorsed by the Lerna project.

`lerna publish` stops with `EUNCOMMIT Working tree has uncommitted changes` when a CI step has changed a tracked file, most often an `.npmrc` that `npm login` or the CI's registry auth writes to. The usual workarounds are a throwaway commit or `git update-index --skip-worktree`, which breaks other CI steps. This adds one option:

```sh
lerna publish from-package --no-verify-working-tree
```

or in `lerna.json`:

```json
{ "command": { "publish": { "verifyWorkingTree": false } } }
```

With it, `lerna publish` (from-git, from-package and canary) skips the uncommitted-changes check and logs a warning that it did. Without it, lerna refuses as it ships. For lerna **v10.1.3**.

[69 people asked for this](https://github.com/lerna/lerna/issues/2329) (counted on 2026-12-21, open since 2019).

## Get it

In Claude Code:

```text
/plugin install modjolt --marketplace modjolt/modjolt
```

then paste:

```text
Give me lerna/lerna v10.1.3 with this exact mod: https://github.com/modjolt/mods/tree/2a8ef08c94531e743a3c2ede2695f8c8912ea1ba/lerna-publish-dirty-tree and nothing else. It needs the build step: set it with modjolt config build 'export NX_DAEMON=false NX_NO_CLOUD=true NX_ISOLATE_PLUGINS=false NX_CACHE_DIRECTORY="$PWD/.apex/cache/nx" NX_WORKSPACE_DATA_DIRECTORY="$PWD/.apex/cache/nx-data" && npx nx run lerna:compile --skip-nx-cache' before the import.
```

ModJolt fetches lerna and only this folder, then asks for **your** approval in your own terminal before anything runs. The tests run in the system sandbox with no network. You get a built CLI at `packages/lerna/dist/cli.js` in that copy; in your monorepo, run `node <that copy>/packages/lerna/dist/cli.js publish from-package --no-verify-working-tree` where you ran `npx lerna publish`. When lerna releases a new version, `modjolt update` moves to it, carries the change and tests it again.

You need Node and git. The change is [about 40 lines of TypeScript in 2 files, plus a test and the README entry](patch.diff), under lerna's MIT licence ([UPSTREAM-LICENSE](UPSTREAM-LICENSE)).

## How it was proven

Each check builds a two-package lerna repo in a temporary folder, commits it, then changes the committed `.npmrc` the way a CI step does. It runs the built `lerna publish from-package` against a stand-in npm registry on localhost that records what is published.

| Test | Without the mod | With it |
|---|---|---|
| `--no-verify-working-tree` with a changed `.npmrc` publishes both packages | fails ("Unknown arguments: verify-working-tree") | passes |
| `"verifyWorkingTree": false` in `lerna.json` does the same | fails ("EUNCOMMIT Working tree has uncommitted changes") | passes |
| without the option, a changed `.npmrc` still stops the publish and nothing is published | passes | passes |
| a clean working tree publishes as before | passes | passes |
| lerna's own from-package and from-git publish tests, with a new one for the option | pass | pass |

lerna's own test suites for `publish` and `version`: publish passes in full (150 tests without the mod, 151 with it). version has the same one failure (`does not overwrite relative specifier in git commit`) with and without the mod.

**Limits:** it skips the check, it does not decide which changes are safe: any uncommitted change is published as it is on disk. `lerna version` is unchanged.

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
