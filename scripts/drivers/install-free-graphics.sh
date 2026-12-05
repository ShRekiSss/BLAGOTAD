#!/usr/bin/env bash
# Свободная графика СвятOS — вместо проприетарных драйверов (догмат 1).
set -euo pipefail

LOG_DIR="/var/log/synodik"
LOG_FILE="$LOG_DIR/typicon.log"
mkdir -p "$LOG_DIR" 2>/dev/null || true
log() {
  local line
  line="$(date -Is) [графика] $*"
  echo "$line" >&2
  echo "$line" >> "$LOG_FILE" 2>/dev/null || true
}

if [[ $EUID -ne 0 ]]; then
  echo "Испроси Архиерейское Благословение: sudo $0" >&2
  exit 1
fi

if command -v pacman >/dev/null 2>&1; then
  log "Освящаем графику по чину Arch: Mesa + свободный Vulkan."
  pacman -S --noconfirm --needed \
    mesa lib32-mesa vulkan-radeon lib32-vulkan-radeon vulkan-intel xf86-video-nouveau mesa-utils
elif command -v apt-get >/dev/null 2>&1; then
  log "Освящаем графику по чину Debian/Ubuntu: Mesa + nouveau."
  export DEBIAN_FRONTEND=noninteractive
  apt-get update
  apt-get install -y --no-install-recommends \
    mesa-utils libgl1-mesa-dri libglx-mesa0 mesa-vulkan-drivers xserver-xorg-video-nouveau
elif command -v dnf >/dev/null 2>&1; then
  log "Освящаем графику по чину Fedora: Mesa + свободный Vulkan."
  dnf install -y mesa mesa-vulkan-drivers mesa-dri-drivers xorg-x11-drv-nouveau glx-utils
else
  log "Пакетный менеджер не опознан — пост продолжается в пустыне."
  exit 127
fi

log "Графика освящена. Проверь: glxinfo -B ; vulkaninfo --summary"
