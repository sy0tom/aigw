# oven/bun のタグは、CI の oven-sh/setup-bun の bun-version とそろえる

# 依存が純粋な JavaScript なので、ビルドする側のアーキテクチャでインストールしてよい。
# これで最終のステージに RUN がなくなり、arm64 のイメージを QEMU なしで作れる。
# ネイティブのモジュールを依存に足すときは、ターゲットのアーキテクチャでインストールし直す
FROM --platform=$BUILDPLATFORM oven/bun:1.4.5 AS install
WORKDIR /usr/src/app
COPY package.json bun.lock ./
# prepare の lefthook install は、devDependencies と .git がないので動かさない
RUN bun install --frozen-lockfile --production --ignore-scripts

FROM oven/bun:1.4.5 AS release
WORKDIR /usr/src/app
# oven/bun のラベルを上書きする。source と revision は CI の docker build で付ける
LABEL org.opencontainers.image.title="aigw" \
      org.opencontainers.image.description="Bun と Hono で動く HTTP サーバー" \
      org.opencontainers.image.url="https://github.com/sy0tom/aigw" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.version=""
ENV NODE_ENV=production
COPY --from=install /usr/src/app/node_modules node_modules
COPY package.json tsconfig.json ./
COPY src src

USER bun
EXPOSE 3000/tcp
ENTRYPOINT ["bun", "run", "src/server.ts"]
