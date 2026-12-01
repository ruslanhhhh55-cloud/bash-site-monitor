#!/usr/bin/env bash
set -euo pipefail

while read -r url; do
    [[ -z "$url" ]] && continue

    # Получаем только HTTP-код ответа сайта (ждем максимум 5 секунд)
    code=$(curl -s -o /dev/null -w "%{http_code}" --max-time 5 "$url" || echo "000")

    if [[ "$code" == "200" || "$code" == "301" || "$code" == "302" ]]; then
        echo "[OK - $code] $url"
    else
        echo "[ОШИБКА - $code] $url"
    fi
done < servers.txt

