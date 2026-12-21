<!-- modjolt:generated start -->

# sequelize/cli: Run each migration in a transaction with --transaction, so a failed…

**ModJolt**

A community mod. Not reviewed by ModJolt. Not endorsed by cli.

Run each migration in a transaction with --transaction, so a failed migration rolls back completely (sequelize/cli#1364)

Terminal transcript: the checks of migrate-transaction passing (mod content `b19a863fd0e0`, 2026-12-21):

```text
$ modjolt check migrate-transaction
  ✓ rolls-back  350ms
  ✓ undo-rolls-back  513ms
  ✓ default-unchanged  312ms
  ✓ good-migrations  658ms
  ✓ migrate-tests  38s
  ✓ lint  511ms
✓ 6 green, 0 not  (ModJolt 0.4.0-rc.7, darwin-arm64, 2026-12-21)

--- rolls-back: sh "$MODJOLT_CHECKS/rolls-back.sh"
Sequelize CLI [Node: 24.22.3, CLI: 6.6.3, ORM: 6.37.7]

Loaded configuration file "config/config.json".
Using environment "development".
== 20260101000000-half-done: migrating =======

ERROR: fails on purpose after two tables

exit code: 1
tables after the failed migration: [SequelizeMeta]
ok: the failed migration was rolled back

--- undo-rolls-back: sh "$MODJOLT_CHECKS/undo-rolls-back.sh"
Sequelize CLI [Node: 24.22.3, CLI: 6.6.3, ORM: 6.37.7]

Loaded configuration file "config/config.json".
Using environment "development".
== 20260101000000-two-tables: reverting =======

ERROR: undo fails on purpose after one drop

exit code: 1; tables: [Delta Gamma SequelizeMeta]; recorded: [20260101000000-two-tables.js]
ok: the failed undo was rolled back; Delta is still there

--- default-unchanged: sh "$MODJOLT_CHECKS/default-unchanged.sh"
Sequelize CLI [Node: 24.22.3, CLI: 6.6.3, ORM: 6.37.7]

Loaded configuration file "config/config.json".
Using environment "development".
== 20260101000000-half-done: migrating =======

ERROR: fails on purpose after two tables

exit code: 1; tables: [Alpha Beta SequelizeMeta]
ok: as shipped, the first table stays (no transaction by default)

--- good-migrations: sh "$MODJOLT_CHECKS/good-migrations.sh"

Sequelize CLI [Node: 24.22.3, CLI: 6.6.3, ORM: 6.37.7]

Loaded configuration file "config/config.json".
Using environment "development".
== 20111117063700-createPerson: migrating =======
== 20111117063700-createPerson: migrated (0.003s)

== 20170526153000-createPost: migrating =======
== 20170526153000-createPost: migrated (0.001s)

ok: migrate and undo:all work with and without --transaction

--- migrate-tests: node_modules/.bin/mocha 'test/db/migrate.test.js' 'test/db/migrate/**/*.test.js'
  [SQLITE] lib/sequelize db:migrate:undo:all --to 20130909175939-createTestTableForTrigger.js
    ✔ creates a SequelizeMeta table (287ms)
    ✔ stops execution if no migrations have been done yet (283ms)
    ✔ is properly undoing migration with --to option and all migrations after (424ms)

  [SQLITE] lib/sequelize db:migrate:undo:all
    ✔ creates a SequelizeMeta table (267ms)
    ✔ stops execution if no migrations have been done yet (254ms)
    ✔ is correctly undoing all migrations if they have been done already (425ms)


  133 passing (38s)

--- lint: node_modules/.bin/eslint src test/db/migrate/transaction.test.js test/support/assets/migrations/20260101000000-failHalfway.js
(no output: the command exited 0)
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
| macOS | Native. The checks ran the app on the host. | Code: commit `4d8fb6e03074` (from tag `v6.6.5`), mod content `b19a863fd0e0`. Environment: macOS 27.3 (Apple silicon), on the host. Checks: rolls-back passed, undo-rolls-back passed, default-unchanged passed, good-migrations passed, migrate-tests passed, lint passed. Date: 2026-12-21. ModJolt 0.4.0-rc.7. |
| Linux | Not recorded. | Not recorded. |

ModJolt has not reviewed this mod. The author's own verification is not assumed: ModJolt runs every check again on your machine when you import it. The checks ran with Node 24.22.3.

## What it does and does not do

It changes these files of sequelize/cli at commit `4d8fb6e03074` (from tag `v6.6.5`):

- `src/commands/migrate.js`
- `src/commands/migrate_undo.js`
- `src/commands/migrate_undo_all.js`
- `src/core/migrator.js`
- `src/core/yargs.js`
- `test/db/migrate/transaction.test.js`
- `test/support/assets/migrations/20260101000000-failHalfway.js`

| Check | What it shows | Command |
|---|---|---|
| `rolls-back` | proof: failed without the mod, passed with it | `sh "$MODJOLT_CHECKS/rolls-back.sh"` |
| `undo-rolls-back` | proof: failed without the mod, passed with it | `sh "$MODJOLT_CHECKS/undo-rolls-back.sh"` |
| `default-unchanged` | guard: passed with and without the mod | `sh "$MODJOLT_CHECKS/default-unchanged.sh"` |
| `good-migrations` | proof: failed without the mod, passed with it | `sh "$MODJOLT_CHECKS/good-migrations.sh"` |
| `migrate-tests` | guard: passed with and without the mod | `node_modules/.bin/mocha 'test/db/migrate.test.js' 'test/db/migrate/**/*.test.js'` |
| `lint` | proof: failed without the mod, passed with it | `node_modules/.bin/eslint src test/db/migrate/transaction.test.js test/support/assets/migrations/20260101000000-failHalfw…` |

The app's own tests: run by the author with this mod (`modjolt test`): no new failures among the tests that ran. This is a partial answer: the app's own tests already fail on the untouched version here (2 failing line(s), exit 1), so some of them may have stopped early o.

It does not touch your existing copies of cli or their data: your agent fetches a fresh copy. Undo restores code, not data the app stored while the mod ran. A check proves the behaviour it tests, not that the code is safe.

**Safety.** Someone else's code. Its checks, dependency install and build then run in the operating system's sandbox and with no network (the dependency download alone reaches package registries, and runs no scripts; the dependencies' install scripts, the app's own lifecycle scripts such as `prepare`, and builds then run sandboxed without network). The app then runs with your own rights.

## Licence

- Upstream: [sequelize/cli](https://github.com/sequelize/cli), MIT; its licence file: [UPSTREAM-LICENSE](UPSTREAM-LICENSE) (`LICENSE`). The change follows the upstream licence.
- This repository's own files (checks, docs) are MIT ([LICENSE](LICENSE)), unless their creator says otherwise.
- This mod: ModJolt
- Independent of the sequelize/cli project. Licence notices stay if the credit below is removed.

<!-- modjolt:generated end -->

Made with [ModJolt](https://github.com/modjolt/modjolt). This line may be removed. The licence notice stays.
