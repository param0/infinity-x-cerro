#!/usr/bin/env bash
# Помощник для склейки частей, проверки SHA256 и прошивки OTA Project Infinity X (cerro).
#
# Использование:
#   bash flash-ota.sh                 # склеить, проверить SHA256 и прошить в текущей папке
#   bash flash-ota.sh /path/to/files  # то же для указанной папки
#   bash flash-ota.sh --rejoin-only   # только склеить и проверить SHA256 (без прошивки)

set -euo pipefail

REJOIN_ONLY=0
DIR="."
for arg in "$@"; do
    case "$arg" in
        --rejoin-only) REJOIN_ONLY=1 ;;
        -h|--help)
            sed -n '2,7p' "$0" | sed 's/^# \?//'
            exit 0
            ;;
        *) DIR="$arg" ;;
    esac
done

cd "$DIR"

shopt -s nullglob
parts=(Project_Infinity-X-*.zip.part-*)
shopt -u nullglob

if [ ${#parts[@]} -eq 0 ]; then
    echo "!! В каталоге '$(pwd)' не найдены файлы Project_Infinity-X-*.zip.part-*"
    echo "   Скачайте обе части (.part-00 и .part-01) и SHA256SUMS из релиза."
    exit 1
fi

ZIP="${parts[0]%.part-*}"

if [ ! -f "$ZIP" ]; then
    echo "== Склеиваю ${#parts[@]} частей -> $ZIP =="
    cat "${parts[@]}" > "$ZIP"
else
    echo "== Архив $ZIP уже существует, пропускаю склейку =="
fi

if [ -f "SHA256SUMS" ]; then
    echo "== Проверяю контрольные суммы (SHA256SUMS) =="
    if command -v sha256sum >/dev/null; then
        sha256sum --ignore-missing -c SHA256SUMS
    elif command -v shasum >/dev/null; then
        shasum -a 256 --ignore-missing -c SHA256SUMS
    else
        echo "!! Не найден sha256sum / shasum — проверьте сумму вручную."
        exit 1
    fi
else
    echo "!! Файл SHA256SUMS не найден — пропускаю проверку суммы."
fi

if [ "$REJOIN_ONLY" = "1" ]; then
    echo "== Готово: $ZIP проверен =="
    exit 0
fi

command -v adb >/dev/null || { echo "!! adb не найден в PATH (установите android platform-tools)"; exit 1; }

echo
echo "Готово к прошивке: $ZIP"
echo "Пакет полный OTA (payload.bin): ставится в неактивный слот, /data не трогается."
read -r -p "Перезагрузить телефон в sideload и начать установку? [y/N] " ans
case "$ans" in
    y|Y|yes|YES|д|Д|да|ДА) ;;
    *) echo "Отменено."; exit 0 ;;
esac

echo "== Перезагружаю в sideload-auto-reboot =="
adb reboot sideload-auto-reboot
echo "== Жду устройство в режиме sideload... =="
adb wait-for-sideload
echo "== Прошиваю $ZIP (пауза на 47% — это нормально) =="
adb sideload "$ZIP"
echo "== Готово! Телефон перезагрузится автоматически. =="
