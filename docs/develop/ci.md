# CI

| workflow                                           | 動くとき                                                 |
| -------------------------------------------------- | -------------------------------------------------------- |
| [ci.yml](../../.github/workflows/ci.yml)           | `main` と `release/**` に向く PR と、`main` への push    |
| [release.yml](../../.github/workflows/release.yml) | `v1.2.3` の形のタグの push                               |
| [checks.yml](../../.github/workflows/checks.yml)   | `ci.yml` と `release.yml` から呼ばれる(単独では動かない) |

## 検査

`checks.yml` のジョブで、`ci.yml` と `release.yml` の両方で同じ検査をする。
PR の checks には `checks / lint` のように表示される。

| ジョブ         | 内容                                                                |
| -------------- | ------------------------------------------------------------------- |
| `typecheck`    | `bun run typecheck`                                                 |
| `validate`     | `renovate-config-validator --strict` で `renovate.json` を検証する  |
| `lint`         | `bun run lint`(oxlint と markdownlint)と `bun run format:check`     |
| `docker`       | `linux/amd64` と `linux/arm64` のイメージをビルドできるかを確かめる |
| `actions-lock` | `gh actions-lock --verify` で `actions.lock` が古くないかを確かめる |

`ci.yml` には、ほかに `dependabot-automerge` のジョブがある。
検査が通った後に、Dependabot の PR に更新の種類のラベルを付け、minor と patch を merge する。

## イメージの公開

`v1.2.3` の形のタグを push すると、`release.yml` が検査を実行し、通ったら
[GHCR](https://github.com/sy0tom/aigw/pkgs/container/aigw) にイメージを push する。

```bash
git tag v1.2.3 origin/main
git push origin v1.2.3
```

| イメージのタグ | 付けるとき                                    |
| -------------- | --------------------------------------------- |
| `1.2.3`        | 常に(git のタグから `v` を除いたもの)         |
| `latest`       | pre-release(`v1.2.3-rc.1` など)でないときだけ |

- イメージは `linux/amd64` と `linux/arm64` の両方で公開する。
  `docker pull` は、実行するマシンのアーキテクチャに合うものを選ぶ。
- タグを付けた commit が `main` に含まれないときは、push せずに失敗する。
- login は `GITHUB_TOKEN`(`packages: write`)で行う。secret は要らない。

## arm64 のイメージのビルド

`Dockerfile` の `install` のステージは、ビルドする側のアーキテクチャ(`$BUILDPLATFORM`)で動く。
依存が純粋な JavaScript なので、`node_modules` はアーキテクチャによらない。
最終のステージは `COPY` だけで `RUN` がないため、QEMU も arm64 の runner も要らない。

ネイティブのモジュール(`sharp`、`better-sqlite3` など)を依存に足すと、
amd64 のバイナリが arm64 のイメージに入ってしまう。
そのときは、QEMU か arm64 の runner でビルドする方法に変える。

## action の固定

action は `.github/workflows/actions.lock` で commit に固定する。
workflow を変えたら、lockfile を作り直してコミットする。

```bash
gh extension install github/gh-actions-lock   # 初回のみ
gh actions-lock
```

- workflow には正確なタグ(例: `@v7.0.1`)を書く。リリースから 3 日経っていないタグは使わない。
- Bun のバージョンは、`oven-sh/setup-bun` の `bun-version` で固定する。
