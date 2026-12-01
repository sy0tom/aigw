# aigw

Bun と Hono で動く HTTP サーバー。

## 使い方

[Bun](https://bun.com/) が要る。

```bash
bun install
bun run dev
```

<http://localhost:3000> で起動する。

Docker で動かす場合は、イメージをビルドしてから起動する。

```bash
docker build --pull -t aigw .
docker run -d -p 3000:3000 aigw
```

リリースしたイメージは GHCR にある。

```bash
docker run -d -p 3000:3000 ghcr.io/sy0tom/aigw:latest
```

## 開発

| コマンド               | 内容                                    |
| ---------------------- | --------------------------------------- |
| `bun run dev`          | ホットリロードで起動する                |
| `bun run typecheck`    | 型を検査する                            |
| `bun run lint`         | oxlint と markdownlint で lint する     |
| `bun run format`       | Prettier で整形する                     |
| `bun run format:check` | Prettier の整形が済んでいるかを確かめる |

commit の前に lefthook が lint と整形のチェックを実行する。

## ドキュメント

| ドキュメント                                                 | 内容                                    |
| ------------------------------------------------------------ | --------------------------------------- |
| [docs/requirements/](docs/requirements/README.md)            | 機能要件と非機能要件                    |
| [docs/adr/](docs/adr/README.md)                              | 設計の判断の記録(ADR)                   |
| [docs/spec/](docs/spec/README.md)                            | API の仕様                              |
| [docs/develop/setup.md](docs/develop/setup.md)               | 開発環境のセットアップ                  |
| [docs/develop/techstack.md](docs/develop/techstack.md)       | 技術スタックとソースの構成              |
| [docs/develop/test-policy.md](docs/develop/test-policy.md)   | テストの方針                            |
| [docs/develop/ci.md](docs/develop/ci.md)                     | CI のジョブと action の固定             |
| [docs/develop/dependencies.md](docs/develop/dependencies.md) | Renovate と Dependabot による依存の更新 |
