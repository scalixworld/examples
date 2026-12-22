FROM eclipse-temurin:21-jdk-alpine AS build
WORKDIR /app
COPY src/main/java/com/example/Main.java .
RUN javac Main.java

FROM eclipse-temurin:21-jre-alpine
WORKDIR /app
COPY --from=build /app/com/example/Main.class /app/com/example/Main.class
ENV PORT=8080
EXPOSE 8080
CMD ["java", "com.example.Main"]
