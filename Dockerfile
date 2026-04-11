FROM eclipse-temurin:17-jdk-alpine AS builder
WORKDIR /app
COPY order_service/pom.xml .
COPY order_service/src ./src
RUN apk add --no-cache maven && mvn clean package -DskipTests=true

FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
COPY --from=builder /app/target/*.jar app.jar
EXPOSE 8085
ENTRYPOINT ["java", "-jar", "app.jar"]
