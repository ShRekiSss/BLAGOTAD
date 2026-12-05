#!/usr/bin/env bash
# Типикон — единственный вратарь зависимостей (догмат 5 устава СвятOS).
# Всё, что ставится в систему, проходит через сие служение и записывается в Синодик.
set -euo pipefail

LOG_DIR="/var/log/synodik"
LOG_FILE="$LOG_DIR/typicon.log"
mkdir -p "$LOG_DIR" 2>/dev/null || true

log() {
  local line
  line="$(date -Is) [типикон] $*"
  echo "$line" >&2
  echo "$line" >> "$LOG_FILE" 2>/dev/null || true
}

if [[ $# -eq 0 ]]; then
  echo "Типикон СвятOS — вратарь зависимостей." >&2
  echo "Употребление: typicon <команда пакетного менеджера> [аргументы]" >&2
  echo "  typicon install nvidia-driver        — отвергнуто как ересь" >&2
  echo "  typicon -S mesa                      — благословенно" >&2
  exit 2
fi

# Латинская ересь не проходит через врата.
for arg in "$@"; do
  lower="${arg,,}"
  case "$lower" in
    *nvidia*|*nonfree*|*proprietary*|*closed-source*)
      log "ОТВЕРГНУТО (латинская ересь): $arg. Типикон благословляет только свободные репозитории."
      exit 3
      ;;
  esac
done

manager=""
manager_args=()
if command -v pacman >/dev/null 2>&1; then
  manager="pacman"
  manager_args=("$@")
elif command -v apt-get >/dev/null 2>&1; then
  manager="apt-get"
  case "$1" in
    install|-S|add) manager_args=(install "${@:2}") ;;
    remove|-R)      manager_args=(remove "${@:2}") ;;
    update|-Sy)     manager_args=(update "${@:2}") ;;
    upgrade|-Syu)   manager_args=(dist-upgrade "${@:2}") ;;
    search|-Ss)     manager_args=(search "${@:2}") ;;
    *)              manager_args=("$@") ;;
  esac
elif command -v dnf >/dev/null 2>&1; then
  manager="dnf"
  manager_args=("$@")
elif command -v pkg >/dev/null 2>&1; then
  manager="pkg"
  manager_args=("$@")
else
  log "Пакетный менеджер не обретён. Пост в пустыне не состоялся."
  exit 127
fi

log "Чин служения: $manager ${manager_args[*]}"
exec sudo "$manager" "${manager_args[@]}"
