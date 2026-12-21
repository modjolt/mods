<a href="https://github.com/modjolt/modjolt"><img src="../images/modjolt-mark.png" alt="ModJolt" width="140"></a>

# sequelize-cli migrations that roll back when they fail

**Made with [ModJolt](https://github.com/modjolt/modjolt):** describe the feature you want in an open-source app, Claude Code builds it, and ModJolt tests it and keeps it working when the app updates. Not affiliated with or endorsed by the Sequelize project.

When a migration fails halfway, sequelize-cli keeps whatever it already did: the first table is created, the second is not, and the migration is not recorded, so running it again fails too. This adds one option:

```sh
npx sequelize-cli db:migrate --transaction
```

With it, each migration runs in its own transaction. If it throws, everything it did is rolled back and it is not recorded, so you fix it and run it again. The queries inside your migrations join the transaction on their own: you don't pass `{ transaction }` to each `queryInterface` call. It works the same for `db:migrate:undo` and `db:migrate:undo:all`. To make it the default, put `"transaction": true` in your `.sequelizerc`. Without it, migrations run as they ship. For sequelize-cli **6.6.5** with Sequelize 6.

[137 people asked for this](https://github.com/sequelize/cli/issues/1364) (counted on 2026-12-21, open since 2018).

## Get it

In Claude Code:

```text
/plugin install modjolt --marketplace modjolt/modjolt
```

then paste:

```text
Give me sequelize/cli v6.6.5 with this exact mod: https://github.com/modjolt/mods/tree/fa386618658ae70d7b0d077a35567b9eb0c59f02/sequelize-cli-migrate-transaction and nothing else. It needs the build step: set it with modjolt config build "npm run build" before the import.
```

ModJolt fetches sequelize-cli and only this folder, then asks for **your** approval in your own terminal before anything runs. The tests run in the system sandbox with no network. You get a built `lib/sequelize`; run it from your project folder, in place of `npx sequelize-cli`. When sequelize-cli releases a new version, `modjolt update` moves to it, carries the change and tests it again.

You need Node.js and git. The change is [about 55 lines in 5 files, plus 2 test files](patch.diff), under sequelize-cli's MIT licence ([UPSTREAM-LICENSE](UPSTREAM-LICENSE)).

## How it was proven

Each test runs the real CLI on a new SQLite project.

| Test | Without the mod | With it |
|---|---|---|
| a migration creates two tables and then throws: with `--transaction`, the command fails and neither table is left | fails (`--transaction` is an unknown option) | passes |
| an undo drops one of two tables and then throws: with `--transaction`, the table is back and the migration is still recorded | fails | passes |
| two working migrations, then `db:migrate:undo:all`, with `--transaction` and without | fails (unknown option) | passes |
| without `--transaction`, the failed migration still leaves its first table, as sequelize-cli ships | passes | passes |
| sequelize-cli's own migration tests, with 2 new ones for the option | pass | pass |

The full test suite: no new failures (326 passing without the mod, 328 with it). One test, `model:create` with braces in `--attributes`, fails in ModJolt's sandbox with and without the mod.

**Limits:** only databases that can roll back schema changes get the full benefit. PostgreSQL and SQLite can. MySQL and MariaDB commit `CREATE`, `ALTER` and `DROP` on their own, so there only the data changes roll back. PostgreSQL's `CREATE INDEX CONCURRENTLY` can't run in a transaction: leave the option off for a migration that uses it. If a migration opens its own `sequelize.transaction()`, that one stays separate. Seeds are not covered. Checked on SQLite only.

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
