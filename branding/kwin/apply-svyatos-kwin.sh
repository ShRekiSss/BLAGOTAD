#!/usr/bin/env bash
# Чин KWin СвятOS: «Благодатный Свет» вместо Magic Lamp, Wobbly — под запретом.
set -euo pipefail

conf() {
  if command -v kwriteconfig6 >/dev/null 2>&1; then kwriteconfig6 "$@"
  elif command -v kwriteconfig5 >/dev/null 2>&1; then kwriteconfig5 "$@"
  else echo "kwriteconfig не обретён — настройте kwinrc вручную из kwinrc.svyatos" >&2; fi
}

conf --file kwinrc --group Plugins --key wobblywindowsEnabled false
conf --file kwinrc --group Plugins --key magiclampEnabled false
conf --file kwinrc --group Plugins --key blurEnabled true
conf --file kwinrc --group Plugins --key fadeEnabled true
conf --file kwinrc --group Effect-Fade --key Duration 350

echo "  ☦  Окна тверды. Сворачивание — растворение в золотом сиянии." >&2
