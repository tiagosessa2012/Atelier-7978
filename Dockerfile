# Bun monorepo: the web package (Vite client + Hono/oRPC API) is the deployable app.
# packages/web/src/__server.ts serves the built dist and /api on process.env.PORT.
FROM oven/bun:1-alpine AS build
USER root
RUN apk upgrade --no-cache
WORKDIR /app
COPY . .
# Install only the web workspace so native-only packages (electron, expo) are skipped.
RUN bun install --frozen-lockfile --filter '@template/web'
RUN cd packages/web && bun run build
# Drop workspace sources that are not needed to serve the web app.
RUN rm -rf packages/desktop packages/mobile

FROM oven/bun:1-alpine
# The date keys the build cache so this layer installs today's OS fixes; AppJet keeps it current on deploy.
RUN echo "os-refresh 2026-12-26" && apk upgrade --no-cache
WORKDIR /app
COPY --from=build /app ./
ENV NODE_ENV=production
ENV PORT=3000
EXPOSE 3000
# Server listens on 0.0.0.0:$PORT (Bun.serve default host).
RUN mkdir -p /app /home/appjet && chown -R 10001:10001 /app /home/appjet
ENV HOME=/home/appjet
USER 10001:10001
CMD ["bun", "packages/web/src/__server.ts"]
