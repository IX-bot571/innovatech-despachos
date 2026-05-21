# --- ETAPA 1: Construcción del Binario (Maven) ---
FROM maven:3.9.6-eclipse-temurin-17-alpine AS build
WORKDIR /app
COPY pom.xml .
RUN mvn dependency:go-offline -B || true
COPY src ./src
RUN mvn clean package -DskipTests

# --- ETAPA 2: Entorno de Ejecución Seguro (JRE) ---
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
RUN addgroup -S springgroup && adduser -S springuser -G springgroup
COPY --from=build /app/target/*.jar app.jar
RUN chown -R springuser:springgroup /app
USER springuser

EXPOSE 8080
ENV JAVA_OPTS="-XX:+UseG1GC -XX:+UseContainerSupport"
ENTRYPOINT ["sh", "-c", "java $JAVA_OPTS -jar app.jar"]
