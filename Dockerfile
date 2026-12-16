FROM eclipse-temurin:8-jdk-alpine
WORKDIR /app
COPY target/classes /app
CMD ["java", "calc"]
