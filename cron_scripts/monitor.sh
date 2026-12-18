#!/usr/bin/env bash

set -u

# Определяем путь к папке проекта
PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Путь к лог-файлу
LOG_DIR="$PROJECT_DIR/cron_logs"
LOG_FILE="$LOG_DIR/monitor.log"

# Создаём папку логов, если её ещё нет
mkdir -p "$LOG_DIR"

# Начинаем запись результатов мониторинга
{
    echo "======================================"
    echo "Дата и время: $(date '+%d.%m.%Y %H:%M:%S')"

    # Проверяем доступность сайта
    if curl -fsS --max-time 5 http://127.0.0.1:8016/ > /dev/null; then
        echo "Статус сайта: ONLINE (HTTP 200)"
    else
        echo "Статус сайта: OFFLINE или ошибка HTTP"

        echo ""
        echo "Системное время работы:"
        uptime

        echo ""
        echo "Использование оперативной памяти:"
        free -h

        echo ""
        echo "Использование дискового пространства:"
        df -h
    fi

    echo "======================================"
    echo ""

} >> "$LOG_FILE" 2>&1
