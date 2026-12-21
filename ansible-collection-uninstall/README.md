<!-- modjolt:generated start -->

# ansible/ansible: ansible-galaxy collection uninstall removes installed collections…

**ModJolt**

A community mod. Not reviewed by ModJolt. Not endorsed by ansible.

ansible-galaxy collection uninstall removes installed collections (ansible/ansible#67759)

Terminal transcript: the checks of collection-uninstall passing (mod content `8fb291d90480`, 2026-12-21):

```text
$ modjolt check collection-uninstall
  ✓ removes-one  2.5s
  ✓ default-path  1.8s
  ✓ not-installed  2.0s
  ✓ install-list  1.8s
  ✓ unit-tests  1.7s
✓ 5 green, 0 not  (ModJolt 0.4.0-rc.7, darwin-arm64, 2026-12-21)

--- removes-one: sh "$MODJOLT_CHECKS/removes-one.sh"
<app>/lib/ansible/_internal/_ssh/_ssh_agent.py:17: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (
<app>/lib/ansible/_internal/_ssh/_ssh_agent.py:17: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (
<app>/lib/ansible/_internal/_ssh/_ssh_agent.py:17: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (
<app>/lib/ansible/_internal/_ssh/_ssh_agent.py:17: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (
<app>/lib/ansible/_internal/_ssh/_ssh_agent.py:17: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (
- removed mjcheck.alpha 1.0.0 from ~/zones/ansible-6f7cf58e3eefe43c~/cols/ansible_collections/mjcheck/alpha
ok: alpha removed, beta kept

--- default-path: sh "$MODJOLT_CHECKS/default-path.sh"
<app>/lib/ansible/_internal/_ssh/_ssh_agent.py:17: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (
<app>/lib/ansible/_internal/_ssh/_ssh_agent.py:17: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (
<app>/lib/ansible/_internal/_ssh/_ssh_agent.py:17: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (
<app>/lib/ansible/_internal/_ssh/_ssh_agent.py:17: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (
<app>/lib/ansible/_internal/_ssh/_ssh_agent.py:17: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (
- removed mjcheck.alpha 1.0.0 from ~/zones/ansible-6f7cf58e3eefe43c~/default/ansible_collections/mjcheck/alpha
ok: removed from the default path

--- not-installed: sh "$MODJOLT_CHECKS/not-installed.sh"
<app>/lib/ansible/_internal/_ssh/_ssh_agent.py:17: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (
<app>/lib/ansible/_internal/_ssh/_ssh_agent.py:17: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (
<app>/lib/ansible/_internal/_ssh/_ssh_agent.py:17: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (
[ERROR]: mjcheck.nothere is not installed in ~/zones/ansible-6f7cf58e3eefe43c~/default; nothing was removed for it.
<app>/lib/ansible/_internal/_ssh/_ssh_agent.py:17: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (
[WARNING]: mjcheck.alpha 1.0.0 at ~/zones/ansible-6f7cf58e3eefe43c~/default/ansible_collections/mjcheck/alpha is outside the collections path(s) to remove from (~/zones/ansible-6f7cf58e3eefe43c~/other), so it was not removed.
[ERROR]: mjcheck.alpha is not installed in ~/zones/ansible-6f7cf58e3eefe43c~/other; nothing was removed for it.
ok: errors, nothing removed

--- install-list: sh "$MODJOLT_CHECKS/install-list.sh"
  from cryptography.hazmat.primitives.asymmetric.dsa import (
<app>/lib/ansible/_internal/_ssh/_ssh_agent.py:17: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (
<app>/lib/ansible/_internal/_ssh/_ssh_agent.py:17: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (

# ~/zones/ansible-6f7cf58e3eefe43c~/cols/ansible_collections
Collection    Version
------------- -------
mjcheck.alpha 1.0.0  
mjcheck.beta  1.0.0  
ok

--- unit-tests: sh "$MODJOLT_CHECKS/unit-tests.sh"
=============================== warnings summary ===============================
lib/ansible/_internal/_ssh/_ssh_agent.py:17
  <app>/lib/ansible/_internal/_ssh/_ssh_agent.py:17: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
    from cryptography.hazmat.primitives.asymmetric.dsa import (

test/units/cli/test_galaxy.py: 46 warnings
test/units/galaxy/test_collection_install.py: 14 warnings
  <app>/lib/ansible/plugins/loader.py:1723: UserWarning: AnsibleCollectionFinder has already been configured
    warnings.warn('AnsibleCollectionFinder has already been configured')

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
182 passed, 2 deselected, 61 warnings in 1.22s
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
