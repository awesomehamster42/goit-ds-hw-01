# Базовий образ з Python
FROM python:3.12-slim

# Встановлюємо pipenv
RUN pip install pipenv

# Створюємо робочу директорію в контейнері
WORKDIR /app

# Копіюємо Pipfile та Pipfile.lock
COPY Pipfile Pipfile.lock ./

# Встановлюємо залежності через pipenv
RUN pipenv install --system --deploy

# Копіюємо сам застосунок
COPY goit-pycore-hw-08.py .

# Стандартна команда запуску (можна змінити при docker run)
CMD ["python", "goit-pycore-hw-08.py"]
