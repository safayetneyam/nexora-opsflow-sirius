# syntax=docker/dockerfile:1

# ---- Stage 1: production dependencies only ----
FROM node:22-alpine AS deps
WORKDIR /app
COPY package.json package-lock.json* ./
RUN --mount=type=cache,target=/root/.npm \
    npm install --omit=dev --no-audit --no-fund

# ---- Stage 2: runtime ----
FROM node:22-alpine
ARG APP_VERSION=1.0.0
ENV NODE_ENV=production \
    PORT=8080 \
    APP_VERSION=${APP_VERSION}
LABEL org.opencontainers.image.title="opsflow-backend" \
      org.opencontainers.image.version="${APP_VERSION}"
WORKDIR /app
COPY --from=deps --chown=node:node /app/node_modules ./node_modules
COPY --chown=node:node package.json ./
COPY --chown=node:node src ./src
USER node
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=3s --start-period=10s \
  CMD wget -qO- http://127.0.0.1:8080/health/live >/dev/null 2>&1 || exit 1
CMD ["node", "src/server.js"]
