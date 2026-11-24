# syntax=docker/dockerfile:1

# ---- Stage 1: build static assets ----
FROM node:22-alpine AS build
WORKDIR /app
COPY package.json package-lock.json* ./
RUN --mount=type=cache,target=/root/.npm \
    npm install --no-audit --no-fund
COPY index.html vite.config.js ./
COPY src ./src
RUN npm run build

# ---- Stage 2: unprivileged nginx serving the build ----
FROM nginxinc/nginx-unprivileged:1.27-alpine
ARG APP_VERSION=1.0.0
LABEL org.opencontainers.image.title="opsflow-frontend" \
      org.opencontainers.image.version="${APP_VERSION}"
# BACKEND_URL is substituted into the template at container start.
ENV BACKEND_URL=http://opsflow-backend:8080
COPY nginx.conf.template /etc/nginx/templates/default.conf.template
COPY --from=build /app/dist /usr/share/nginx/html
# nginx-unprivileged already runs as uid 101 (non-root) and listens on 8080
USER 101
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s \
  CMD wget -qO- http://127.0.0.1:8080/ >/dev/null 2>&1 || exit 1
