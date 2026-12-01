# CI

`main` と `release/**` に向く PR と、`main` への push で
[.github/workflows/ci.yml](../../.github/workflows/ci.yml) が動く。

| ジョブ                 | 内容                                                                      |
| ---------------------- | ------------------------------------------------------------------------- |
| `typecheck`            | `bun run typecheck`                                                       |
| `validate`             | `renovate-config-validator --strict` で `renovate.json` を検証する        |
| `lint`                 | `bun run lint`(oxlint と markdownlint)と `bun run format:check`           |
| `docker`               | `docker build` でイメージをビルドできるかを確かめる                       |
| `actions-lock`         | `gh actions-lock --verify` で `actions.lock` が古くないかを確かめる       |
| `dependabot-automerge` | Dependabot の PR に更新の種類のラベルを付け、minor と patch を merge する |

## action の固定

action は `.github/workflows/actions.lock` で commit に固定する。
workflow を変えたら、lockfile を作り直してコミットする。

```bash
gh extension install github/gh-actions-lock   # 初回のみ
gh actions-lock
```

- workflow には正確なタグ(例: `@v7.0.1`)を書く。リリースから 3 日経っていないタグは使わない。
- Bun のバージョンは、`oven-sh/setup-bun` の `bun-version` で固定する。
