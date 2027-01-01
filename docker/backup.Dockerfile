# syntax=docker/dockerfile:1
# Story 7.3: the nightly backup job (docker/backup/backup.sh). Same PostgreSQL image as the
# server, so pg_dump matches its major version; age encrypts, curl uploads.
FROM postgres:19.0-alpine@sha256:6b82e2d3451fb17269ec8993e3aaad8e02f8d729c8c207a0a3cb83a3e938b6b8
LABEL org.opencontainers.image.source="https://github.com/rhorba/mizan-v2"
# gosu only serves the server entrypoint (this job starts as uid 10070) and carries an old Go
# runtime. Alpine fixes reach the repositories before a new postgres digest does, so take every
# fixed package at build time (the server binaries are not apk packages, so pg_dump is unchanged).
# Change the date to take new package fixes: CI caches this layer, so an old upgrade is reused otherwise.
ARG OS_PATCH_DATE=2027-01-01
RUN addgroup -S -g 10070 backup && adduser -S -D -H -u 10070 -G backup backup \
    && apk add --no-cache age curl \
    && apk upgrade --no-cache \
    && rm /usr/local/bin/gosu
COPY --chmod=0755 backup/backup.sh /usr/local/bin/mizan-backup
USER 10070
# A CronJob that exits: nothing to probe.
HEALTHCHECK NONE
ENTRYPOINT ["/usr/local/bin/mizan-backup"]
