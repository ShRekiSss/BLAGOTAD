#!/usr/bin/env bash
# Совместимостная отсылка. Проприетарные драйверы NVIDIA изгнаны из канона СвятOS.
set -euo pipefail

echo "  ☦  Канон СвятOS (догмат 1): проприетарные драйверы — латинская ересь." >&2
echo "  ☦  Путь сохранён лишь для старых ссылок. Исполняем свободный чин." >&2
echo "  ☦  Подробнее: docs/DRIVERS-FREE-GRAPHICS.md" >&2

for candidate in \
  "$(dirname "$0")/install-free-graphics.sh" \
  /root/install-free-graphics.sh \
  /opt/vibecode/scripts/drivers/install-free-graphics.sh; do
  if [[ -f "$candidate" ]]; then
    exec bash "$candidate" "$@"
  fi
done

# Если свободный чин не скопирован в chroot — исполняем его суть здесь.
if command -v apt-get >/dev/null 2>&1; then
  export DEBIAN_FRONTEND=noninteractive
  apt-get update
  apt-get install -y --no-install-recommends \
    mesa-utils libgl1-mesa-dri libglx-mesa0 mesa-vulkan-drivers xserver-xorg-video-nouveau
elif command -v pacman >/dev/null 2>&1; then
  pacman -S --noconfirm --needed mesa lib32-mesa vulkan-radeon vulkan-intel xf86-video-nouveau
fi

echo "  ☦  Свободная графика установлена." >&2
