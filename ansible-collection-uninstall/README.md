<a href="https://github.com/modjolt/modjolt"><img src="../images/modjolt-mark.png" alt="ModJolt" width="140"></a>

# ansible-galaxy collection uninstall

**Made with [ModJolt](https://github.com/modjolt/modjolt):** describe the feature you want in an open-source app, Claude Code builds it, and ModJolt tests it and keeps it working when the app updates. Not affiliated with or endorsed by the Ansible project or Red Hat.

`ansible-galaxy` can install and list collections, but not remove them: you find the folder yourself and `rm -rf` it, and an old copy in another path can stay behind. This adds the missing command:

```sh
ansible-galaxy collection uninstall community.general
ansible-galaxy collection uninstall community.general -p ./collections
```

It removes every installed copy of the collection in the configured collections paths (`COLLECTIONS_PATHS`), or only in the paths you give with `-p`, along with its install record, and says what it removed and where. A copy outside those paths (for example one bundled with the `ansible` pip package) is left alone with a warning. A collection that is not installed is an error, and nothing is removed. For ansible-core **v2.22.1**.

[174 people asked for this](https://github.com/ansible/ansible/issues/67759) (counted on 2026-12-21, open since 2020).

## Get it

In Claude Code:

```text
/plugin install modjolt --marketplace modjolt/modjolt
```

then paste:

```text
Give me ansible/ansible v2.22.1 with this exact mod: https://github.com/modjolt/mods/tree/522a0968f97cee088e28bc0fc935ffcb5d7619b0/ansible-collection-uninstall and nothing else. Its checks need pytest: before the import, set the install step with modjolt config install "uv venv -q --clear -p python3 .apex/venv && uv pip install -q -p .apex/venv/bin/python -e . pytest pytest-mock pytest-xdist"
```

ModJolt fetches ansible-core and only this folder, then asks for **your** approval in your own terminal before anything runs. The tests run in the system sandbox with no network. You get `ansible-galaxy` in `.apex/venv/bin/` of that copy; use it for `collection uninstall`, it reads the same collections paths as your installed Ansible. When ansible-core releases a new version, `modjolt update` moves to it, carries the change and tests it again.

You need Python 3 and [uv](https://docs.astral.sh/uv/). The change is [about 80 lines of Python in `lib/ansible/cli/galaxy.py`, plus unit tests and a changelog fragment](patch.diff), under ansible-core's GPL-3.0 licence ([UPSTREAM-LICENSE](UPSTREAM-LICENSE)).

## How it was proven

Each check runs `collection init` and `collection build` for two test collections, `mjcheck.alpha` and `mjcheck.beta`, and installs them from their local tarballs into a temporary folder. No network.

| Test | Without the mod | With it |
|---|---|---|
| `uninstall mjcheck.alpha -p DIR` removes alpha, keeps beta, and `collection list` agrees | fails ("invalid choice: 'uninstall'") | passes |
| without `-p`, it removes the copy from the configured collections path | fails ("invalid choice: 'uninstall'") | passes |
| a collection that is not installed is an error; with `-p`, a copy in another path is not touched | fails ("invalid choice: 'uninstall'") | passes |
| `collection install` and `collection list` work as before | passes | passes |
| ansible's unit tests for the galaxy CLI and collection install, with 3 new ones for uninstall | pass | pass |

ansible-core's unit tests under `test/units/cli` and `test/units/galaxy`: the same 10 failures here with and without the mod (they also fail on the untouched version on this Mac), and 408 pass with the mod against 405 without it (the 3 new tests).

**Limits:** it does not remove the collection's dependencies, and it does not touch roles (`ansible-galaxy role remove` already exists). It asks no confirmation question.

## Where it runs, and what was checked

| | Application runtime | Check record |
|---|---|---|
| macOS | Native. The checks ran the app on the host. | Code: commit `80598205eb5e` (from tag `v2.22.1`), mod content `8fb291d90480`. Environment: macOS 27.3 (Apple silicon), on the host. Checks: removes-one passed, default-path passed, not-installed passed, install-list passed, unit-tests passed. Date: 2026-12-21. ModJolt 0.4.0-rc.7. |
| Linux | Not recorded. | Not recorded. |

ModJolt has not reviewed this mod. The author's own verification is not assumed: ModJolt runs every check again on your machine when you import it.

## What it does and does not do

It changes these files of ansible/ansible at commit `80598205eb5e` (from tag `v2.22.1`):

- `changelogs/fragments/galaxy-collection-uninstall.yml`
- `lib/ansible/cli/galaxy.py`
- `test/units/cli/galaxy/test_execute_uninstall_collection.py`

| Check | What it shows | Command |
|---|---|---|
| `removes-one` | proof: failed without the mod, passed with it | `sh "$MODJOLT_CHECKS/removes-one.sh"` |
| `default-path` | proof: failed without the mod, passed with it | `sh "$MODJOLT_CHECKS/default-path.sh"` |
| `not-installed` | proof: failed without the mod, passed with it | `sh "$MODJOLT_CHECKS/not-installed.sh"` |
| `install-list` | guard: passed with and without the mod | `sh "$MODJOLT_CHECKS/install-list.sh"` |
| `unit-tests` | guard: passed with and without the mod | `sh "$MODJOLT_CHECKS/unit-tests.sh"` |

The app's own tests: run by the author with this mod (`modjolt test`): no new failures among the tests that ran. This is a partial answer: the app's own tests already fail on the untouched version here (10 failing line(s), exit 1), so some of them may have stopped early .

Flagged by the automatic screen (shown again before you approve):

- names a new network address: github.com (changelogs/fragments/galaxy-collection-uninstall.yml)
- names a new network address: www.gnu.org (test/units/cli/galaxy/test_execute_uninstall_collection.py)

It does not touch your existing copies of ansible or their data: your agent fetches a fresh copy. Undo restores code, not data the app stored while the mod ran. A check proves the behaviour it tests, not that the code is safe.

**Safety.** Someone else's code. Its checks, dependency install and build then run in the operating system's sandbox and with no network (the dependency download alone reaches package hosts, pinned by the lock file, and runs nothing; the rest of the install and builds then run sandboxed without network). The app then runs with your own rights.

## Licence

- Upstream: [ansible/ansible](https://github.com/ansible/ansible), GPL-3.0; its licence file: [UPSTREAM-COPYING](UPSTREAM-COPYING) (`COPYING`). The change follows the upstream licence.
- This repository's own files (checks, docs) are MIT ([LICENSE](LICENSE)), unless their creator says otherwise.
- This mod: ModJolt
- Independent of the ansible/ansible project. Licence notices stay if the credit below is removed.

<!-- modjolt:generated end -->

Made with [ModJolt](https://github.com/modjolt/modjolt). This line may be removed. The licence notice stays.
