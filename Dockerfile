FROM ghcr.io/netcracker/qubership-java-base:21-alpine-2.6.4@sha256:9c9c9bca6ef56e67d19cbb6acbdb4e89b9822d4d6ed004703758cb166964a2f8
LABEL maintainer="qubership"

COPY --chown=10001:0 config-server-app/target/config-server-app-*.jar /app/config-server.jar

EXPOSE 8080

WORKDIR /app

CMD ["/usr/bin/java", "-Xmx512m", "-jar", "/app/config-server.jar"]
