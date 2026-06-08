#!/bin/bash

# Директория для очистки
TARGET_DIR="./"
# Папки и файлы для исключения (относительные пути)
EXCLUDE=("rtl" "constr" "ip" "cleanup.sh" "create_project.tcl")

cd "$TARGET_DIR" || exit 1

# Включение extglob для сложных шаблонов
shopt -s extglob

# Строим паттерн для исключения
EXCLUDE_PATTERN=$(IFS='|'; echo "${EXCLUDE[*]}")

# Удаляем всё, кроме исключённых
rm -rf !($EXCLUDE_PATTERN)

shopt -u extglob