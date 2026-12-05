#!/usr/bin/env bash
# Испрошение Архиерейского Благословения (sudo).
# Догмат 4 устава СвятOS: перед преданием небытию система спрашивает трижды.
set -euo pipefail

LOG_DIR="/var/log/synodik"
LOG_FILE="$LOG_DIR/blagoslovenie.log"

if [[ $EUID -eq 0 ]]; then
  echo "Ты уже Схиигумен. Благословение не требуется — но помни: власть не безнаказанна."
  exec "$@"
fi

command -v sudo >/dev/null 2>&1 || { echo "sudo не обретён в сей обители." >&2; exit 127; }

note() {
  local line
  line="$(date -Is) [благословение] $*"
  echo "$line" >&2
  mkdir -p "$LOG_DIR" 2>/dev/null || true
  echo "$line" >> "$LOG_FILE" 2>/dev/null || true
}

# Распознаём дела, достойные троекратного вопроса.
destructive=0
for arg in "$@"; do
  case "$arg" in
    rm|unlink|shred|wipefs|dd|mkfs|mkfs.*|fdisk|parted)
      destructive=1
      ;;
    -r|-R|-rf|-fr|-fR|-Rf|--recursive)
      destructive=1
      ;;
  esac
done

if [[ $destructive -eq 0 ]]; then
  note "Испрашиваем благословение: $*"
  exec sudo "$@"
fi

echo "" >&2
echo "  ☦  Внимай, чадо: сие предаёт всё сущее небытию." >&2
echo "  ☦  Ибо сказано: сначала исповедуйся, потом удаляй." >&2
echo "" >&2

for question in 1 2 3; do
  answer=""
  if ! read -r -t 60 -p "  [$question/3] Точно ли ты хочешь предать это небытию, чадо? (да/нет) " answer; then
    note "Благословение не испрошено: ответ не дан (тайм-аут)."
    exit 1
  fi
  if [[ "${answer,,}" != "да" ]]; then
    note "Благословение не испрошено: чадо остановилось на вопросе $question."
    exit 1
  fi
done

note "Благословение испрошено трижды. Предаём небытию: $*"
exec sudo "$@"
