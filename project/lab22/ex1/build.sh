#!/bin/sh
# Поэтапная сборка однофайлового проекта test.c
set -e

echo "== Этап 1. Препроцессирование =="
gcc -E test.c -o test.i

echo "== Этап 2. Трансляция в ассемблер =="
gcc -S test.i -o test.s

echo "== Этап 3. Ассемблирование (объектный файл) =="
gcc -c test.s -o test.o

echo "== Этап 4. Связывание (линковка) =="
gcc test.o -o testprogram

echo "Сборка завершена."
