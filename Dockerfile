# Stage 1: Build the application
# The JAR is platform-independent, so build it natively on the build host
FROM --platform=$BUILDPLATFORM maven:3.10-eclipse-temurin-25-alpine AS builder
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests

FROM eclipse-temurin:25.0.5.1_2-jre-jammy
RUN groupadd -r -g 10001 janus && useradd -r -u 10001 -g janus janus
VOLUME /tmp
WORKDIR /app

COPY --from=builder /app/target/*.jar app.jar

USER 10001:10001

ENTRYPOINT ["java", "-jar", "app.jar"]