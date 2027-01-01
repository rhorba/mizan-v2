# syntax=docker/dockerfile:1
# Non-root ClamAV, published to our registry. The upstream image starts as root to chown the
# database and then drops to the clamav user; here the volume comes from fsGroup instead.
FROM clamav/clamav-debian:1.5.5@sha256:486d0e5f2f54efe773304043ea26b74b1e4d64d7d22c54b32e596ad3634c58fd
LABEL org.opencontainers.image.source="https://github.com/rhorba/mizan-v2"
# Take every fixed Debian package, so new Debian CVEs stop failing the publish scan between bumps.
# Change the date to take new package fixes: CI caches this layer, so an old upgrade is reused otherwise.
ARG OS_PATCH_DATE=2027-01-01
RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get upgrade -y --no-install-recommends \
    && apt-get clean && rm -rf /var/lib/apt/lists/*
RUN sed -i '/^User clamav/d' /etc/clamav/clamd.conf \
    && sed -i '/^DatabaseOwner/d' /etc/clamav/freshclam.conf
COPY --chmod=0755 clamav/start.sh /usr/local/bin/mizan-clamav
USER 10003:10003
HEALTHCHECK --interval=30s --timeout=10s --start-period=600s CMD ["clamdcheck.sh"]
ENTRYPOINT ["/usr/local/bin/mizan-clamav"]
