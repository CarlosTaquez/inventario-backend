# Etapa 1: Construir el JAR con Maven
FROM maven:3.9.9-eclipse-temurin-17 AS build
WORKDIR /app

# Copiamos el contenido del proyecto
COPY . .

# Compilamos el proyecto (sin tests)
RUN mvn -q -DskipTests clean package

# Etapa 2: Imagen final ligera para correr la app
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app

# Copiamos el jar desde la etapa de build
COPY --from=build /app/target/*.jar app.jar

# Exponemos el puerto del backend
EXPOSE 8080

# Comando de arranque
ENTRYPOINT ["java","-jar","app.jar"]
