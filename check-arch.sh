#!/bin/bash
echo "=== Проверка проекта ==="
FAIL=0

check() {
    if eval "$2"; then
        echo "[OK] $1"
    else
        echo "[FAIL] $1"
        FAIL=1
    fi
}

check "Файл docker-compose.yml существует" "[ -f docker-compose.yml ]"
check "Файл gateway/nginx.conf существует" "[ -f gateway/nginx.conf ]"
check "Файл .env.example существует" "[ -f .env.example ]"
check "Файл .gitignore существует" "[ -f .gitignore ]"
check "Файл architecture.md существует" "[ -f architecture.md ]"
check "Картинки C4 в папке diagrams" "[ \$(ls diagrams/*.png 2>/dev/null | wc -l) -eq 3 ]"

# Проверка, что .env нет в git
if git ls-files | grep -q "^\.env$"; then
    echo "[FAIL] Файл .env попал в git!"
    FAIL=1
else
    echo "[OK] Секреты (.env) не в git"
fi

if [ $FAIL -eq 0 ]; then
    echo "=== ВСЕ ПРОВЕРКИ ПРОЙДЕНЫ ==="
else
    echo "=== ЕСТЬ ОШИБКИ ==="
fi
