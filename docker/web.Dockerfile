# syntax=docker/dockerfile:1
# Serves the Angular SPA with nginx as an unprivileged user. Build context: mizan-web/.
#   docker build -f docker/web.Dockerfile -t mizan-web mizan-web

ARG NODE_IMAGE=node:22.23.4-alpine@sha256:fe4f6d74e20370acb04ad889077d14d0f64a9c8ea6a42bc60cddf1e844699914
ARG NGINX_IMAGE=nginx:1.30.9-alpine@sha256:83cc137be6094da4a311e2882a048eb15d463ff06250f4c05dd611d27468bdce

# === Build === static output is the same on every platform, so build natively (no QEMU).
FROM --platform=$BUILDPLATFORM ${NODE_IMAGE} AS build
WORKDIR /src
COPY package.json package-lock.json ./
RUN --mount=type=cache,target=/root/.npm npm ci --no-audit --no-fund
COPY . .
# Lint, tests and coverage run in CI; the image build only bundles.
ARG NG_CONFIGURATION=production,preprod
RUN npx ng build --configuration ${NG_CONFIGURATION}

# === Runtime ===
FROM ${NGINX_IMAGE}
LABEL org.opencontainers.image.source="https://github.com/rhorba/mizan-v2"
# Alpine fixes reach the repositories before a new nginx digest does (brotli-libs in 2026-10,
# busybox/expat/OpenSSL in 2026-12), so take every fixed package at build time.
# curl is not needed at runtime (probes come from the kubelet); removing it also removes
# CVE-2026-92392 (HIGH, curl/libcurl).
USER root
# Change the date to take new package fixes: CI caches this layer, so an old upgrade is reused otherwise.
ARG OS_PATCH_DATE=2027-01-01
RUN apk upgrade --no-cache && apk del --no-cache curl
# The official image, not nginxinc/nginx-unprivileged: that one still had no fixed nginx weeks
# after 1.30.7 (2026-12). Same changes as it makes: no user directive, pid and temp files in /tmp,
# the only writable path in deploy/base/mizan-web.yaml.
RUN sed -i -e '/^user /d' -e 's#^pid .*#pid /tmp/nginx.pid;#' \
      -e '/^http {/a \    client_body_temp_path /tmp/client_temp;\n    proxy_temp_path /tmp/proxy_temp;\n    fastcgi_temp_path /tmp/fastcgi_temp;\n    uwsgi_temp_path /tmp/uwsgi_temp;\n    scgi_temp_path /tmp/scgi_temp;' \
      /etc/nginx/nginx.conf
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /src/dist/mizan-web/browser/ /usr/share/nginx/html/
USER 10101
HEALTHCHECK --interval=30s --timeout=3s CMD ["wget", "-q", "--spider", "http://127.0.0.1:8080/healthz"]
