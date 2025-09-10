FROM maven:3.9-eclipse-temurin-8 AS build

COPY . /app

WORKDIR /app

RUN mvn clean package

# Second stage: minimal runtime image

FROM eclipse-temurin:8-jre

WORKDIR /app

COPY --from=build /app/target/HelloJWorld-1.0-SNAPSHOT.jar app.jar

ENTRYPOINT ["java", "-cp", "app.jar", "App"]