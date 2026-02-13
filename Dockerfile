FROM gradle:8.7-jdk AS build

WORKDIR /app

COPY . .

ENV JAVA_HOME=/opt/java/openjdk

RUN gradle build --no-daemon -x test

FROM eclipse-temurin:21-jdk-alpine

WORKDIR /app

COPY --from=build /app/build/libs/*.jar notificacao.jar

EXPOSE 8082

CMD ["java", "-jar", "notificacao.jar"]