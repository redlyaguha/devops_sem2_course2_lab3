# 1. Базовый образ с Maven и JDK
FROM maven:3.8.5-openjdk-17-slim

# 2. Рабочая директория
WORKDIR /app

# 3. Копируем файлы проекта
COPY pom.xml .
COPY src ./src

# 4. Собираем приложение
RUN mvn clean package -DskipTests

# 5. Копируем собранный jar в корень
RUN cp /app/target/*.jar app.jar

# 6. Точка входа
ENTRYPOINT ["java", "-jar", "app.jar"]