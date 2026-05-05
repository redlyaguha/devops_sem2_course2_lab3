# Лабораторная работа 3 — Docker для Python и Java приложений

## Описание
API для получения системной информации об ОС, реализованное на двух языках (Python и Java) с контейнеризацией через Docker.

## Стек

### Python-версия
- **FastAPI** + **Uvicorn**
- **psutil** — сбор системной информации
- **Pydantic** — валидация данных

### Java-версия
- **Spring Boot 3.4.2** + **Spring Web**
- **Lombok**

## Данные API
Обе версии возвращают:
- Информация об ОС (платформа, узел, релиз, архитектура)
- Информация о CPU (ядра, частота, загрузка по ядрам)
- Информация о памяти (RAM, swap)
- Информация о дисках (разделы, ввод/вывод)

## Структура
```
├── python/          # FastAPI реализация
│   ├── src/
│   │   ├── main.py
│   │   ├── routers/system.py
│   │   ├── utils/system.py
│   │   └── schemas/system.py
│   ├── Dockerfile
│   └── requirements.txt
├── java/            # Spring Boot реализация
│   ├── src/
│   │   └── main/java/tech/pndsdn/java/
│   │       ├── JavaApplication.java
│   │       └── controller/SystemController.java
│   ├── Dockerfile
│   └── pom.xml
└── README.md
```

## Запуск

### Python
```bash
cd python
docker build -t system-api-python .
docker run -p 8000:8000 system-api-python
```

### Java
```bash
cd java
docker build -t system-api-java .
docker run -p 8080:8080 system-api-java
```

## Проделанная работа
- Реализован API сбора системной информации на Python (FastAPI + psutil)
- Реализован аналогичный API на Java (Spring Boot)
- Написаны Dockerfile для обеих реализаций
- Созданы Pydantic-схемы и DTO для валидации данных
- Настроена маршрутизация через FastAPI routers
