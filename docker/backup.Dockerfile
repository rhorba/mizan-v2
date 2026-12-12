# syntax=docker/dockerfile:1
# Story 7.3: the nightly backup job (docker/backup/backup.sh). Same PostgreSQL image as the
# server, so pg_dump matches its major version; age encrypts, curl uploads.
FROM postgres:18.6-alpine@sha256:9ba53c7d41ea093baf5c1ba635ba5434c4f979880527d49bb7d9237d3193085b
LABEL org.opencontainers.image.source="https://github.com/rhorba/mizan-v2"
# gosu only serves the server entrypoint (this job starts as uid 10070) and carries an old Go
# runtime. Alpine fixes reach the repositories before a new postgres digest does, so take every
# fixed package at build time (the server binaries are not apk packages, so pg_dump is unchanged).
RUN addgroup -S -g 10070 backup && adduser -S -D -H -u 10070 -G backup backup \
    && apk add --no-cache age curl \
    && apk upgrade --no-cache \
    && rm /usr/local/bin/gosu
COPY --chmod=0755 backup/backup.sh /usr/local/bin/mizan-backup
USER 10070
# A CronJob that exits: nothing to probe.
HEALTHCHECK NONE
ENTRYPOINT ["/usr/local/bin/mizan-backup"]
