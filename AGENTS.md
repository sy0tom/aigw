# AGENTS.md

Bun と Hono で動く HTTP サーバー。

## ルール

- Node.js、npm、vite ではなく Bun を使う(`bun install`、`bun run`、`bunx`)。
- コードを変えたら `bun run typecheck`、`bun run lint`、`bun run format:check` を通す。
- pre-commit の hook を `--no-verify` で飛ばさない。
- PR のタイトルは Conventional Commits(`feat: ...`、`fix: ...`)にする。
- 仕様や開発の方法が変わるときは、`docs/` の該当ファイルも更新する。

## 参照先

必要になったときに読む。

| いつ読むか                                                | ファイル                                                     |
| --------------------------------------------------------- | ------------------------------------------------------------ |
| 機能要件、非機能要件を確かめる、変える                    | [docs/requirements/README.md](docs/requirements/README.md)   |
| 設計の判断を確かめる、記録する                            | [docs/adr/README.md](docs/adr/README.md)                     |
| API の仕様を確かめる、変える                              | [docs/spec/README.md](docs/spec/README.md)                   |
| 開発環境を用意する、コマンドを実行する                    | [docs/develop/setup.md](docs/develop/setup.md)               |
| ファイルを追加する、技術スタックを確かめる                | [docs/develop/techstack.md](docs/develop/techstack.md)       |
| テストを追加する                                          | [docs/develop/test-policy.md](docs/develop/test-policy.md)   |
| workflow を変える、CI の失敗を調べる                      | [docs/develop/ci.md](docs/develop/ci.md)                     |
| 依存を足す、更新する、Renovate と Dependabot の PR を扱う | [docs/develop/dependencies.md](docs/develop/dependencies.md) |
| Hono の API の使い方を確かめる                            | [Hono のドキュメント](https://hono.dev/docs/)                |
| Bun の API の使い方を確かめる                             | `node_modules/bun-types/docs/**.mdx`                         |
