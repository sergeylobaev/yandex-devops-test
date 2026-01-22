#!/bin/bash

# Проверка аргументов
if [[ $# -ne 2 ]]; then
    echo "Использование: $0 /path/to/logs N"
    echo "  /path/to/logs — путь к директории с логами"
    echo "  N             — количество дней (файлы старше будут удалены)"
    exit 1
fi

LOG_DIR="$1"
DAYS="$2"

# Проверка, что директория существует
if [[ ! -d "$LOG_DIR" ]]; then
    echo "Ошибка: директория '$LOG_DIR' не существует"
    exit 1
fi

# Проверка, что N — число
if ! [[ "$DAYS" =~ ^[0-9]+$ ]]; then
    echo "Ошибка: количество дней должно быть числом"
    exit 1
fi

# Поиск файлов
FILES=$(find "$LOG_DIR" -type f -name "*.log" -mtime +"$DAYS")

if [[ -z "$FILES" ]]; then
    echo "Файлы .log старше $DAYS дней не найдены"
    exit 0
fi

echo "Найдены следующие файлы:"
echo "$FILES"

echo
read -rp "Удалить эти файлы? (y/n): " ANSWER

case "$ANSWER" in
    y|Y)
        echo "$FILES" | xargs rm -f
        echo "Файлы удалены"
        ;;
    n|N)
        echo "Удаление отменено"
        ;;
    *)
        echo "Неверный ввод. Операция отменена"
        ;;
esac

