# syntax=docker/dockerfile:1
# Keycloak with build-time options baked in, so it starts with `start --optimized`
# instead of re-running the Quarkus build on every boot (start-dev does).

ARG KEYCLOAK_IMAGE=quay.io/keycloak/keycloak:26.8.2-4@sha256:b12c63c23040beff917078db3d32acfefae21383dc96362cd4b47dd7a9e3ec43

# The build only writes Java artifacts under /opt/keycloak, so it runs natively; under QEMU
# (arm64 image on an amd64 runner) kc.sh build took over 8 minutes.
FROM --platform=$BUILDPLATFORM ${KEYCLOAK_IMAGE} AS build
ENV KC_DB=postgres \
    KC_HEALTH_ENABLED=true
RUN /opt/keycloak/bin/kc.sh build

FROM ${KEYCLOAK_IMAGE}
LABEL org.opencontainers.image.source="https://github.com/rhorba/mizan-v2"
COPY --chown=10002:10002 --from=build /opt/keycloak/ /opt/keycloak/
# Realm policy passwordBlacklist(mizan.txt) reads this (see keycloak/password-blacklist.NOTICE).
COPY --chown=10002:10002 keycloak/themes/ /opt/keycloak/themes/
COPY --chown=10002:10002 keycloak/password-blacklist.txt /opt/keycloak/data/password-blacklists/mizan.txt
USER 10002
# The image has no curl or wget: HTTP over bash /dev/tcp to the management port.
HEALTHCHECK --interval=30s --timeout=5s --start-period=120s   CMD ["bash", "-c", "exec 3<>/dev/tcp/127.0.0.1/9000 && printf 'GET /health/live HTTP/1.0\r\n\r\n' >&3 && grep -q ' 200 ' <&3"]
ENTRYPOINT ["/opt/keycloak/bin/kc.sh"]
