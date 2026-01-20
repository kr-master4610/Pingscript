#!/bin/bash

read -p "Введите адрес для мониторинга: " target
fail_count=0

while true
do
    ping_output=$(ping -c 1 -W 1 "$target" 2>/dev/null)
    exit_code=$?

    if [ $exit_code -eq 0 ]; then
        fail_count=0
        time_ms=$(echo "$ping_output" | grep -oP 'time=\K\d+')

        if [ "$time_ms" -gt 100 ]; then
            echo "$(date +'%H:%M:%S') ВНИМАНИЕ: Высокий пинг (${time_ms} ms) до $target"
        fi
    else
        ((fail_count++))
        
        if [ $fail_count -ge 3 ]; then
            echo "$(date +'%H:%M:%S') ОШИБКА: Нет ответа от $target (3 попытки подряд)"
        fi
    fi

    sleep 1
done
