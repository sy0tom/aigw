# CI の oven-sh/setup-bun の bun-version とそろえる
FROM oven/bun:1.4.5 AS base
WORKDIR /usr/src/app

FROM base AS install
COPY package.json bun.lock ./
# prepare の lefthook install は、devDependencies と .git がないので動かさない
RUN bun install --frozen-lockfile --production --ignore-scripts

FROM base AS release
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
