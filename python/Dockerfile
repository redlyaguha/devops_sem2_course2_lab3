# В качестве базового образа используем образ python версии 3.12
FROM python:3.12

# Выбираем внутри контейнера рабочую директорию /app
WORKDIR /app

# Копируем файл из папки MyApp на хосте в папку /app контейнера
COPY requirements.txt .

# Устанавливаем зависимости в контейнер
RUN pip install -r requirements.txt

# Переключаемся в директорию /app/src
WORKDIR /app/src

# Копируем папку MyApp/src в папку /app/src контейнера
COPY src .

# При запуске контейнера будет запускаться команда 'python' с параметром 'main.py'
ENTRYPOINT ["python", "main.py"]