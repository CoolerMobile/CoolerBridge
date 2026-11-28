FROM oven/bun:1.4-alpine

WORKDIR /app

# install production dependencies against the lockfile
# dev tooling such as drizzle-kit bundles esbuild binaries the server never runs
# the install cache is dropped so it doesn't ship in the image
COPY package.json bun.lock ./
RUN bun install --frozen-lockfile --production \
    && rm -rf /root/.bun/install/cache

# copy the rest of the source
COPY . .

ENV NODE_ENV=production
EXPOSE 3000

# apply pending migrations, then start the server
CMD ["sh", "-c", "bun run db:migrate && bun run src/index.ts"]
