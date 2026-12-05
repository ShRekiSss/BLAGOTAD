#!/usr/bin/env bash
# Синодик — поминальная книга системных событий (догмат 3 устава СвятOS).
# Грехи (падения) читаются с покаянием, дабы путь был исправлен.
set -uo pipefail

LOG_DIR="/var/log/synodik"
LOG_FILE="$LOG_DIR/synodik.log"
N="${1:-50}"

mkdir -p "$LOG_DIR" 2>/dev/null || true

if command -v journalctl >/dev/null 2>&1; then
  {
    echo ""
    echo "===== Исповедь: $(date -Is) ====="
    journalctl -p err -b --no-pager -n "$N" 2>/dev/null || echo "journalctl не дал ответа — быть может, бесовская сеть."
  } >> "$LOG_FILE" 2>/dev/null || true
fi

echo "  ☦  Синодик СвятOS — $LOG_FILE" >&2
if [[ -f "$LOG_FILE" ]]; then
  tail -n "$N" "$LOG_FILE" 2>/dev/null || true
else
  echo "Поминальная книга ещё пуста. Сие добрый знак." >&2
fi
