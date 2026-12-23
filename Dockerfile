# Stage 1: Build
FROM maven:3.10.2-eclipse-temurin-27-alpine@sha256:6fdeb96964873346e2e93372cd271dd7519251575add06a39b3a8d4268b2de44 AS builder
WORKDIR /workspace
COPY pom.xml .
RUN mvn dependency:go-offline -B
COPY src ./src
RUN mvn clean package -DskipTests

# Stage 2: Runtime
FROM eclipse-temurin:21-jre-alpine@sha256:ac05c3c42b7c2f1a52c9bd52f01041fa1958231b15ebeae7420429cbc5baf474
WORKDIR /app
COPY --from=builder /workspace/target/github-access-1.0.0.jar app.jar

ENV GITHUB_TOKEN=""
EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]

