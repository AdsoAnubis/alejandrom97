# 1. Usar la imagen oficial moderna de Eclipse Temurin (Basada en Ubuntu Jammy)
FROM eclipse-temurin:17-jdk-jammy

# 2. Definir el directorio de trabajo
WORKDIR /app

# 3. Copiar las herramientas de Maven Wrapper
COPY .mvn/ .mvn
COPY mvnw pom.xml ./

# 4. SOLUCIÓN A ERRORES EN LINUX: 
# - 'sed' elimina los saltos de línea invisibles de Windows (\r) que rompen el script en Linux
# - 'chmod' otorga los permisos necesarios de ejecución
RUN sed -i 's/\r$//' mvnw && chmod +x mvnw

# 5. Descargar dependencias en limpio
RUN ./mvnw dependency:go-offline -B

# 6. Copiar el código fuente y compilar el archivo .jar
COPY src ./src
RUN ./mvnw package -DskipTests

# 7. Exponer el puerto de Spring Boot
EXPOSE 8080

# 8. Ejecutar la aplicación
ENTRYPOINT ["java", "-jar", "target/demo-0.0.1-SNAPSHOT.jar"]
