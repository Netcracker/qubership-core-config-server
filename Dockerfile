FROM ghcr.io/netcracker/qubership-java-base:21-alpine-2.6.2@sha256:334560685e2423c2d95f04fe606154ba4a0dd6f039a17f2514d10e8c8db0e0bf
LABEL maintainer="qubership"

COPY --chown=10001:0 config-server-app/target/config-server-app-*.jar /app/config-server.jar

EXPOSE 8080

WORKDIR /app

CMD ["/usr/bin/java", "-Xmx512m", "-jar", "/app/config-server.jar"]
