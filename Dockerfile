# Stage 1: Build the application
# The JAR is platform-independent, so build it natively on the build host
FROM --platform=$BUILDPLATFORM maven:3.10-eclipse-temurin-25-alpine AS builder
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests

FROM eclipse-temurin:25.0.5.1_2-jre-jammy
VOLUME /tmp
WORKDIR /app

COPY --from=builder /app/target/*.jar app.jar

ENTRYPOINT ["java", "-jar", "app.jar"]