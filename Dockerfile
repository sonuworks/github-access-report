# Stage 1: Build
FROM maven:3.10.0-eclipse-temurin-27-alpine@sha256:54fd3b7b7032df11882c13099c99bbd39fccd65256221d5468fc3d04f6b7d949 AS builder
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

