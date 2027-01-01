# syntax=docker/dockerfile:1
# Builds one Spring Boot module of the Maven reactor. Build context: repository root.
#   docker build -f docker/spring-app.Dockerfile --build-arg MODULE=mizan-api -t mizan-api .

ARG JDK_IMAGE=eclipse-temurin:25.0.5.1_2-jdk-alpine@sha256:22edbb1021420ae6e248519d1af07577742314d67d4c60fcbb2e285b7e47fa78
ARG JRE_IMAGE=eclipse-temurin:25.0.5.1_2-jre-alpine@sha256:69c2a26e9894016e274c880fa542956d005b3755f84db765145185e87405bd89

# === Build === the jar is the same on every platform, so build natively (no QEMU for Maven).
FROM --platform=$BUILDPLATFORM ${JDK_IMAGE} AS build
ARG MODULE
WORKDIR /src
COPY mvnw pom.xml ./
COPY .mvn .mvn
COPY config config
COPY mizan-api/pom.xml mizan-api/pom.xml
COPY mizan-analyzer/pom.xml mizan-analyzer/pom.xml
COPY coverage-report/pom.xml coverage-report/pom.xml
COPY ${MODULE}/src ${MODULE}/src
# Tests, formatting and coverage run in CI (./mvnw verify); the image build only packages.
# sharing=locked: compose/bake build api and analyzer in parallel; they must not write the same
# Maven repository at once (seen locally as an intermittent build failure).
# The wrapper fetches Maven itself with busybox wget, which has no retry, so fetch it first with
# a few spaced tries. Maven and every artifact come from Google's mirror of Maven Central
# (.mvn/wrapper/maven-wrapper.properties, .mvn/settings.xml); downloads retry via .mvn/maven.config.
RUN --mount=type=cache,target=/root/.m2,sharing=locked \
    for try in 1 2 3 4 5; do \
      ./mvnw -q -v >/dev/null && break; \
      [ "$try" -lt 5 ] || exit 1; \
      sleep $((try * 15)); \
    done \
 && ./mvnw -B -q -pl ${MODULE} -am package \
      -DskipTests -Djacoco.skip=true -Dspotless.check.skip=true -Dcheckstyle.skip=true \
 && java -Djarmode=tools -jar ${MODULE}/target/${MODULE}-*.jar extract --layers --destination /layers \
 && mv /layers/application/${MODULE}-*.jar /layers/application/app.jar

# === Runtime ===
FROM ${JRE_IMAGE}
LABEL org.opencontainers.image.source="https://github.com/rhorba/mizan-v2"
# Alpine fixes reach the repositories before a new Temurin digest does (2026-12: busybox, expat,
# libfontenc, OpenSSL HIGH CVEs on the pinned digest), so take every fixed package at build time.
# Change the date to take new package fixes: CI caches this layer, so an old upgrade is reused otherwise.
ARG OS_PATCH_DATE=2027-01-01
RUN apk upgrade --no-cache && addgroup -S -g 10001 app && adduser -S -D -H -u 10001 -G app app
WORKDIR /app
# Least-changing layers first so dependency layers stay cached between builds.
COPY --from=build /layers/dependencies/ ./
COPY --from=build /layers/spring-boot-loader/ ./
COPY --from=build /layers/snapshot-dependencies/ ./
COPY --from=build /layers/application/ ./
USER 10001
# One image, two modules, and only mizan-api has a port, so this checks that the JVM is alive.
# Not HEALTHCHECK NONE: compose --wait fails on it. Real health is the kubelet's job (deploy/base).
HEALTHCHECK --interval=5s --timeout=3s CMD ["sh", "-c", "kill -0 1"]
ENV JAVA_TOOL_OPTIONS="-XX:MaxRAMPercentage=75 -XX:+ExitOnOutOfMemoryError"
ENTRYPOINT ["java", "-jar", "app.jar"]
