# syntax=docker/dockerfile:1
# Non-root otel-lgtm, published to our registry. Upstream binaries carry fixable CVEs, so the
# collector, Tempo and Pyroscope are rebuilt from pinned commits with patched dependencies, and
# components mizan does not use are removed. Prometheus comes from its own newer release image.
# On every upgrade: repin the commits and digests, and re-run Trivy.
ARG GO_IMAGE=golang:1.27.5-alpine@sha256:116c17d8c68fa18fe4d06e6701246279c4640780f2b45d91282fa33b3bc8e3b1
ARG GO_JOSE=v4.1.6
ARG LGTM_IMAGE=grafana/otel-lgtm:0.43.0@sha256:6e5adca86c16a083ab3b0b64a2b023e0edf2ab4aafd2135482fabc2e0e443de2

FROM --platform=$BUILDPLATFORM ${GO_IMAGE} AS go-base
RUN apk add --no-cache git
ENV CGO_ENABLED=0
WORKDIR /src

FROM go-base AS tempo
ARG TARGETOS TARGETARCH
# v3.1.2 (already on the fixed x/net, compress and go-jose)
RUN --mount=type=cache,target=/go/pkg/mod,sharing=locked \
    git init -q . && git fetch -q --depth 1 https://github.com/grafana/tempo 91520114b4bf77bb168c53c2e9f02ec4f3462035 \
 && git checkout -q FETCH_HEAD \
 && GOOS=$TARGETOS GOARCH=$TARGETARCH go build -mod=mod -trimpath -buildvcs=false -o /out/tempo ./cmd/tempo

FROM go-base AS pyroscope
ARG TARGETOS TARGETARCH
# v2.5.1, rebuilt because upstream ships it built with Go 1.26
RUN --mount=type=cache,target=/go/pkg/mod,sharing=locked \
    git init -q . && git fetch -q --depth 1 https://github.com/grafana/pyroscope 57fd58b40bcdfb4209169e1ecd5879b9e1465ed6 \
 && git checkout -q FETCH_HEAD \
 && GOOS=$TARGETOS GOARCH=$TARGETARCH go build -mod=mod -trimpath -buildvcs=false -tags netgo -o /out/pyroscope ./cmd/pyroscope

FROM go-base AS otelcol
ARG TARGETOS TARGETARCH GO_JOSE
COPY otel-lgtm/otelcol-manifest.yaml manifest.yaml
RUN --mount=type=cache,target=/go/pkg/mod,sharing=locked \
    go install go.opentelemetry.io/collector/cmd/builder@v0.166.0 \
 && builder --config manifest.yaml --skip-compilation
WORKDIR /src/_build
RUN --mount=type=cache,target=/go/pkg/mod,sharing=locked \
    go get github.com/go-jose/go-jose/v4@${GO_JOSE} \
 && go mod tidy \
 && GOOS=$TARGETOS GOARCH=$TARGETARCH go build -trimpath -buildvcs=false -tags grpcnotrace -o /out/otelcol-contrib .

# Newer official Grafana Labs releases of the three datasources mizan queries. Downloaded, not
# rebuilt: their signatures stay valid, so unsigned plugins never have to be allowed.
FROM go-base AS plugins
ARG TARGETARCH
RUN set -eu; \
    case "$TARGETARCH" in \
      amd64) loki=16d89034f3635b971ededb78c25e3eeefceccd8421353883dad122e4444f852b \
             tempo=ff756a9be1371f1afae5d19b788a96cb7284685677c549f2db4c277995178759 \
             pyroscope=58a3a574ce405f53223f531046519bab1a9cf2103b537eb22ec2680631d7d9bc ;; \
      arm64) loki=27f9d3f0cf67177314ec9e9578f0bbdab4a1523fed30ef6ab4bf492d91ec255a \
             tempo=4da4de49fb1c2947cfb0d988413ac57a4969a97c8433a2783fcd284cdb7b2fe6 \
             pyroscope=250d9f047f2ac77f9312e67d27c528fd7625b9139c2750a48b00e548a0a3d612 ;; \
      *) exit 1 ;; \
    esac; \
    fetch() { \
      wget -qO plugin.zip "https://grafana.com/api/plugins/$1/versions/$2/download?os=linux&arch=$TARGETARCH"; \
      echo "$3  plugin.zip" | sha256sum -c -; \
      unzip -q plugin.zip -d /out; \
      rm plugin.zip; \
    }; \
    fetch loki 13.2.6 "$loki"; \
    fetch tempo 13.5.1 "$tempo"; \
    fetch grafana-pyroscope-datasource 13.0.11 "$pyroscope"; \
    chmod 0755 /out/*/gpx_*

# Prometheus 3.17.0: otel-lgtm 0.43.0 bundles 3.16.0, which still has the vulnerable golang.org/x/net.
FROM prom/prometheus:v3.17.0@sha256:a6f2ddb4d32d78318cb4b13444db5bc15121785be19b74599ae1067a9a20761c AS prometheus

# otel-lgtm runs on UBI 9 micro, which has no package manager, so fixed UBI packages arrive only
# with a new otel-lgtm release. Red Hat's way to change a micro root is dnf --installroot from a
# full UBI image: upgrade a copy of the image's root, then copy only the files of the packages that
# changed, plus the rpm database, into the image (copying the whole root would duplicate it).
FROM ${LGTM_IMAGE} AS lgtm
FROM redhat/ubi9:9.9@sha256:b53a088876cc7b894a4facb45f9e9833bd13f33c017208932ad24d263314c7b9 AS ospatch
COPY --from=lgtm / /mnt/rootfs/
RUN set -eu; root=/mnt/rootfs; \
    pkgs() { rpm --root "$root" -qa --qf '%{NAME}\t%{EVR}.%{ARCH}\n' | grep -v '^gpg-pubkey' | sort; }; \
    pkgs > /tmp/before; \
    mkdir -p "$root/etc/pki/rpm-gpg" && cp -n /etc/pki/rpm-gpg/* "$root/etc/pki/rpm-gpg/" || :; \
    dnf --installroot="$root" --releasever=9 --setopt=reposdir=/etc/yum.repos.d \
        --setopt=install_weak_deps=0 --nodocs -y upgrade; \
    dnf --installroot="$root" --setopt=reposdir=/etc/yum.repos.d clean all; \
    pkgs > /tmp/after; \
    echo "Upgraded:"; comm -13 /tmp/before /tmp/after; \
    mkdir /out; cd "$root"; \
    comm -13 /tmp/before /tmp/after | cut -f1 | while read -r pkg; do \
      rpm --root "$root" -ql "$pkg" | while read -r f; do \
        if [ -L ".$f" ] || { [ -e ".$f" ] && [ ! -d ".$f" ]; }; then cp -a --parents ".$f" /out/; fi; \
      done; \
    done; \
    cp -a --parents ./var/lib/rpm /out/; \
    if [ -e ./etc/ld.so.cache ]; then cp -a --parents ./etc/ld.so.cache /out/; fi

FROM lgtm
LABEL org.opencontainers.image.source="https://github.com/rhorba/mizan-v2"
COPY --from=ospatch /out/ /
COPY --from=prometheus /bin/prometheus /bin/promtool /otel-lgtm/prometheus/
COPY --from=tempo /out/tempo /otel-lgtm/tempo/tempo
COPY --from=pyroscope /out/pyroscope /otel-lgtm/pyroscope/pyroscope
COPY --from=otelcol /out/otelcol-contrib /otel-lgtm/otelcol-contrib/otelcol-contrib
# Not in the image: the old plugin copies, unused binaries and datasources. obi needs ENABLE_OBI, the datasources are not provisioned.
RUN rm -rf /otel-lgtm/obi /otel-lgtm/tempo/tempo-cli /otel-lgtm/tempo/tempo-query
WORKDIR /otel-lgtm/grafana/data/plugins-bundled
RUN rm -rf cloudwatch grafana-postgresql-datasource grafana-pyroscope-datasource influxdb jaeger loki mssql mysql opentsdb tempo
COPY --from=plugins /out/ /otel-lgtm/grafana/data/plugins-bundled/
WORKDIR /otel-lgtm
USER 10004:10004
HEALTHCHECK --interval=30s --timeout=5s --start-period=60s CMD ["test", "-f", "/tmp/ready"]
