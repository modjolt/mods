<p align="center"><a href="https://github.com/modjolt/modjolt"><img src="images/modjolt-mark.png" alt="ModJolt" width="160"></a></p>

<h1 align="center">ModJolt mods</h1>

<p align="center"><strong>New features for open-source apps, made with <a href="https://github.com/modjolt/modjolt">ModJolt</a>.</strong><br>
Each folder is one mod: one feature people asked for, its tests, and the app version it was proven on.</p>

<p align="center"><a href="https://github.com/modjolt/modjolt"><strong>What is ModJolt? Start here →</strong></a></p>

## Use a mod

In Claude Code:

```text
/plugin install modjolt --marketplace modjolt/modjolt
/modjolt:try <the mod's name>
```

ModJolt fetches the app, downloads only that mod's folder, and asks for your approval before anything runs. Its tests run locked away from your files, and when the app updates, `modjolt update` brings the feature along.

## The mods

<!-- MODS:BEGIN -->
| Mod | App | The request |
|---|---|---|
| [rclone-config-changes](rclone-config-changes): `--config-changes FILE`, keep `rclone.conf` read-only | rclone v1.76.1 | [rclone#3655](https://github.com/rclone/rclone/issues/3655), 59 votes, open since 2019 |
| [ansible-collection-uninstall](ansible-collection-uninstall): `ansible-galaxy collection uninstall`, remove an installed collection | ansible-core v2.22.1 | [ansible#67759](https://github.com/ansible/ansible/issues/67759), 174 votes, open since 2020 |
| [lerna-publish-dirty-tree](lerna-publish-dirty-tree): `lerna publish --no-verify-working-tree`, publish when CI changed `.npmrc` | lerna v10.1.3 | [lerna#2329](https://github.com/lerna/lerna/issues/2329), 69 votes, open since 2019 |
| [asdf-best-matching-version](asdf-best-matching-version): `use_best_matching_version = yes`, `python 3.12` runs your newest installed 3.12.x | asdf v0.20.2 | [asdf#352](https://github.com/asdf-vm/asdf/issues/352), 98 votes, open since 2018 |
| [sequelize-cli-migrate-transaction](sequelize-cli-migrate-transaction): `db:migrate --transaction`, a failed migration rolls back completely | sequelize-cli 6.6.5 | [cli#1364](https://github.com/sequelize/cli/issues/1364), 137 votes, open since 2018 |
| [supervisor-ordered-startup](supervisor-ordered-startup): `ordered_startup = true`, each priority starts after the one before is RUNNING | supervisor 4.3.0 | [supervisor#122](https://github.com/Supervisor/supervisor/issues/122), 236 votes, open since 2012 |
| [kubectl-not-ready-pods](kubectl-not-ready-pods): `kubectl get pods --not-ready`, only the pods that need a look | kubectl v1.38.0 | [kubernetes#49387](https://github.com/kubernetes/kubernetes/issues/49387), 148 votes, open since 2017 |
| [codex-file-search-ignored](codex-file-search-ignored): `[tui] file_search_respect_gitignore = false`, `@` search finds git-ignored files | Codex CLI 0.179.0 | [codex#2952](https://github.com/openai/codex/issues/2952), 153 votes |
| [codex-question-no-timeout](codex-question-no-timeout): `[tui] disable_question_auto_resolve = true`, questions wait for your answer | Codex CLI 0.179.0 | [codex#28969](https://github.com/openai/codex/issues/28969), 229 votes |
| [kustomize-resource-globs](kustomize-resource-globs): `resources: [apps/*.yaml]`, one directory, tightly scoped | kustomize 5.8.3 | [kustomize#3205](https://github.com/kubernetes-sigs/kustomize/issues/3205), 185 votes, open since 2020 |
| [docker-push-many](docker-push-many): `docker push a:1 b:2 c:3`, several images in one command | docker CLI 29.10.2 | [docker/cli#267](https://github.com/docker/cli/issues/267), 496 votes, open since 2017 |

The first 71 mods live in their own repositories: [the full catalog](https://github.com/modjolt/modjolt/blob/main/docs/CATALOG.md).
<!-- MODS:END -->

## Add yours

Made a mod with ModJolt? Open a pull request with its folder (what `modjolt export <mod>` writes), or [tell us about it](https://github.com/modjolt/modjolt/issues/new?template=share-mod.yml). Every merged mod's author is credited on its page and in the [ModJolt README](https://github.com/modjolt/modjolt#help-out).

Mods are unofficial: not made or endorsed by the apps' projects. Each mod's code change follows the licence of the app it changes; its folder says which.
