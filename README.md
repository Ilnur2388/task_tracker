# Task Tracker

Трекер задач на Rails с тегами и периодичностью.

## Стек

- Ruby 3.4.1
- Rails 7.2.1
- PostgreSQL 16
- Docker / Docker Compose

## Локальный запуск

### Требования

- Docker
- Docker Compose

### Установка и запуск

```bash
# Клонировать репозиторий
git clone
cd task_tracker

# Запустить контейнеры
docker-compose up -d --build

# Создать и настроить базу данных
docker-compose exec web rails db:create db:migrate db:seed

# Проверить что приложение работает
curl http://localhost:3000/api/v1/tasks
