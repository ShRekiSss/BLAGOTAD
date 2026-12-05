# Свободная графика СвятOS

Проприетарные драйверы NVIDIA изгнаны по догмату 1 (Соборность). Старый путь `scripts/drivers/install-nvidia.sh` сохранён как совместимостная отсылка и более не ставит закрытый код.

## Благословенный путь

```bash
sudo /opt/vibecode/scripts/drivers/install-free-graphics.sh
# или через Типикон:
typicon install mesa mesa-vulkan-drivers
```

**Debian/Ubuntu:** `mesa-utils`, `libgl1-mesa-dri`, `libglx-mesa0`, `mesa-vulkan-drivers`, `xserver-xorg-video-nouveau`.

**Arch:** `mesa`, `lib32-mesa`, `vulkan-radeon`, `vulkan-intel`, `xf86-video-nouveau`.

Проверка после Освящения: `glxinfo -B`, `vulkaninfo --summary`.

Если закрытый драйвер необходим по воле брата — сие его личный путь вне канона СвятOS; Типикон такой пакет не пропустит.
