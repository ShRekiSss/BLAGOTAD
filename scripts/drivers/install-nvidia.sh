#!/usr/bin/env bash
# Совместимостная отсылка. Проприетарные драйверы NVIDIA изгнаны из канона СвятOS.
set -euo pipefail

echo "  ☦  Канон СвятOS (догмат 1): проприетарные драйверы — латинская ересь." >&2
echo "  ☦  Путь сохранён лишь для старых ссылок. Исполняем свободный чин." >&2
echo "  ☦  Подробнее: docs/DRIVERS-FREE-GRAPHICS.md" >&2

exec "$(dirname "$0")/install-free-graphics.sh" "$@"
