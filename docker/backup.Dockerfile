# syntax=docker/dockerfile:1
# Story 7.3: the nightly backup job (docker/backup/backup.sh). Same PostgreSQL image as the
# server, so pg_dump matches its major version; age encrypts, curl uploads.
FROM postgres:19.0-alpine@sha256:cac45fb483caee3668946088a1c0532db89d5285c28dbfeac889b4068296e06f
LABEL org.opencontainers.image.source="https://github.com/rhorba/mizan-v2"
# gosu only serves the server entrypoint (this job starts as uid 10070) and carries an old Go
# runtime; brotli-libs comes with curl and needs the fixed release.
RUN addgroup -S -g 10070 backup && adduser -S -D -H -u 10070 -G backup backup \
    && apk add --no-cache age curl \
    && apk upgrade --no-cache brotli-libs \
    && rm /usr/local/bin/gosu
COPY --chmod=0755 backup/backup.sh /usr/local/bin/mizan-backup
USER 10070
# A CronJob that exits: nothing to probe.
HEALTHCHECK NONE
ENTRYPOINT ["/usr/local/bin/mizan-backup"]
