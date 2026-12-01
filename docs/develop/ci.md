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

## イメージの公開

`v1.2.3` の形のタグを push すると、
[.github/workflows/release.yml](../../.github/workflows/release.yml) が
[GHCR](https://github.com/sy0tom/aigw/pkgs/container/aigw) にイメージを push する。

```bash
git tag v1.2.3 origin/main
git push origin v1.2.3
```

| イメージのタグ | 付けるとき                                    |
| -------------- | --------------------------------------------- |
| `1.2.3`        | 常に(git のタグから `v` を除いたもの)         |
| `latest`       | pre-release(`v1.2.3-rc.1` など)でないときだけ |

- タグの push では CI が動かない。タグを付けた commit が `main` に含まれないときは、push せずに失敗する。
  `main` の commit は、merge の前に CI を通っている。
- login は `GITHUB_TOKEN`(`packages: write`)で行う。secret は要らない。
- 最初の push の後に、パッケージの公開範囲を確かめる。
  private なら、パッケージの設定(Package settings)で public に変える。

## action の固定

action は `.github/workflows/actions.lock` で commit に固定する。
workflow を変えたら、lockfile を作り直してコミットする。

```bash
gh extension install github/gh-actions-lock   # 初回のみ
gh actions-lock
```

- workflow には正確なタグ(例: `@v7.0.1`)を書く。リリースから 3 日経っていないタグは使わない。
- Bun のバージョンは、`oven-sh/setup-bun` の `bun-version` で固定する。
