#!/bin/sh
# Поэтапная сборка однофайлового проекта task1.c
set -e

echo "== 1. Препроцессирование: task1.c -> task1.i =="
gcc -E task1.c -o task1.i

echo "== 2. Трансляция в ассемблер: task1.i -> task1.s =="
gcc -S task1.i -o task1.s

echo "== 3. Ассемблирование: task1.s -> task1.o =="
gcc -c task1.s -o task1.o

echo "== 4. Связывание: task1.o -> task1 =="
gcc task1.o -o task1

echo "Готово: ./task1"
