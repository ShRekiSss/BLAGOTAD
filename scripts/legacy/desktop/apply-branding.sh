#!/usr/bin/env bash
# Благоукрашение СвятOS: водружение канонических тем, обоев, икон, звуков и чинов KWin.
set -euo pipefail

if [[ $EUID -ne 0 ]]; then
  echo "Испроси Архиерейское Благословение: sudo $0" >&2
  exit 1
fi

BRANDING_DIR="${1:-/root/branding}"
TARGET_USER="${2:-$(getent passwd 2>/dev/null | awk -F: '$3>=1000 && $3<65534 {print $1; exit}')}"
TARGET_USER="${TARGET_USER:-vibecode}"

kwrite() {
  if command -v kwriteconfig6 >/dev/null 2>&1; then kwriteconfig6 "$@"
  elif command -v kwriteconfig5 >/dev/null 2>&1; then kwriteconfig5 "$@"
  else echo "[branding] kwriteconfig не найден — пропускаем настройку" >&2; fi
}

echo "[branding] Применение брендинга СвятOS..."

# Шрифты: устав для заголовков, моно для кода.
DEBIAN_FRONTEND=noninteractive apt-get install -y \
  fonts-jetbrains-mono fonts-firacode fonts-old-standard-tt 2>/dev/null || true

for d in \
  "/home/${TARGET_USER}/.local/share/backgrounds" \
  "/home/${TARGET_USER}/.local/share/icons" \
  "/home/${TARGET_USER}/.config" \
  "/home/${TARGET_USER}/.themes" \
  "/usr/share/backgrounds/svyatos" \
  "/usr/share/icons" \
  "/usr/share/color-schemes" \
  "/usr/share/aurorae/themes" \
  "/usr/share/sounds/svyatos" \
  "/usr/share/plasma/plasmoids"; do
  mkdir -p "$d"
done

# Обои и слайд-шоу.
if [[ -d "${BRANDING_DIR}/wallpapers" ]]; then
  cp -r "${BRANDING_DIR}/wallpapers"/. "/usr/share/backgrounds/svyatos/" 2>/dev/null || true
  cp -r "${BRANDING_DIR}/wallpapers"/. "/home/${TARGET_USER}/.local/share/backgrounds/" 2>/dev/null || true
  cp -r "${BRANDING_DIR}/wallpapers"/. /etc/skel/.local/share/backgrounds/ 2>/dev/null || true
fi

# Главный образ «Благодат».
if [[ -f "${BRANDING_DIR}/logos/blagodat.png" ]]; then
  mkdir -p /usr/share/pixmaps/svyatos
  cp "${BRANDING_DIR}/logos/blagodat.png" /usr/share/pixmaps/svyatos/blagodat.png
  cp "${BRANDING_DIR}/logos/blagodat.png" /usr/share/backgrounds/svyatos/blagodat.png
fi
if [[ -d "${BRANDING_DIR}/logos" ]]; then
  mkdir -p /usr/share/pixmaps/vibecodeos
  cp -r "${BRANDING_DIR}/logos"/. /usr/share/pixmaps/vibecodeos/ 2>/dev/null || true
fi

# Иконки «Афон».
if [[ -d "${BRANDING_DIR}/icons/afon" ]]; then
  cp -r "${BRANDING_DIR}/icons/afon" /usr/share/icons/afon 2>/dev/null || true
fi

# Цветовой оклад и Aurorae.
if [[ -f "${BRANDING_DIR}/themes/byzantine-gold/colors/byzantine-gold.colors" ]]; then
  cp "${BRANDING_DIR}/themes/byzantine-gold/colors/byzantine-gold.colors" /usr/share/color-schemes/
fi
if [[ -d "${BRANDING_DIR}/themes/byzantine-gold/aurorae/byzantine-gold" ]]; then
  cp -r "${BRANDING_DIR}/themes/byzantine-gold/aurorae/byzantine-gold" /usr/share/aurorae/themes/
fi

# Звуки и Plasmoids.
[[ -d "${BRANDING_DIR}/sound/byzantine" ]] && cp -r "${BRANDING_DIR}/sound/byzantine"/. /usr/share/sounds/svyatos/ 2>/dev/null || true
[[ -d "${BRANDING_DIR}/plasmoids" ]] && cp -r "${BRANDING_DIR}/plasmoids"/. /usr/share/plasma/plasmoids/ 2>/dev/null || true

# Plymouth: кадильница вместо старой темы.
if [[ -d "${BRANDING_DIR}/plymouth/byzantine" ]]; then
  cp -r "${BRANDING_DIR}/plymouth/byzantine"/* /usr/share/plymouth/themes/ 2>/dev/null || true
  update-alternatives --install /usr/share/plymouth/themes/default.plymouth default.plymouth \
    /usr/share/plymouth/themes/byzantine/byzantine.plymouth 100 2>/dev/null || true
  plymouth-set-default-theme byzantine 2>/dev/null || true
fi

# Чин KWin.
bash "${BRANDING_DIR}/kwin/apply-svyatos-kwin.sh" 2>/dev/null || true

cat > "/usr/local/bin/svyatos-theme-setup.sh" << 'THEMEEOF'
#!/usr/bin/env bash
MARKER="$HOME/.config/svyatos-theme-configured"
[[ -f "$MARKER" ]] && exit 0
mkdir -p "$HOME/.config"
sleep 3
kwrite() {
  if command -v kwriteconfig6 >/dev/null 2>&1; then kwriteconfig6 "$@"
  elif command -v kwriteconfig5 >/dev/null 2>&1; then kwriteconfig5 "$@"
  fi
}
kwrite --file kdeglobals --group General --key AccentColor "#D4AF37"
kwrite --file kdeglobals --group WM --group Colors --group Active --key BackgroundNormal "#1F3A93"
kwrite --file kdeglobals --group General --key font "Old Standard TT,11,-1,5,50,0,0,0,0,0,0,0,0,0,0,1"
kwrite --file kdeglobals --group General --key fixed "JetBrains Mono,11,-1,5,50,0,0,0,0,0,0,0,0,0,0,1"
if [[ -f /usr/share/backgrounds/svyatos/byzantine-gold.svg ]]; then
  kwrite --file plasmarc --group Wallpaper --group org.kde.image --group General --key Image \
    /usr/share/backgrounds/svyatos/byzantine-gold.svg
fi
touch "$MARKER"
THEMEEOF
chmod +x /usr/local/bin/svyatos-theme-setup.sh

mkdir -p "/home/${TARGET_USER}/.config/autostart" /etc/skel/.config/autostart /usr/share/plymouth/themes
cat > "/home/${TARGET_USER}/.config/autostart/svyatos-theme.desktop" << 'EOF'
[Desktop Entry]
Type=Application
Name=СвятOS Theme Setup
Exec=/usr/local/bin/svyatos-theme-setup.sh
Hidden=false
NoDisplay=true
X-KDE-autostart-condition=true
EOF
cp "/home/${TARGET_USER}/.config/autostart/svyatos-theme.desktop" /etc/skel/.config/autostart/ 2>/dev/null || true

# neofetch: главный образ в ASCII-VIDE.
if [[ -f "${BRANDING_DIR}/logos/ascii-logo.txt" ]]; then
  mkdir -p "/home/${TARGET_USER}/.config/neofetch"
  cat > "/home/${TARGET_USER}/.config/neofetch/config.conf" << 'NEOFETCHEOF'
print_info() {
    info title
    info underline
    info "OS" distro
    info "Kernel" kernel
    info "Uptime" uptime
    info "Shell" shell
    info "DE" de
    info "WM" wm
    info "CPU" cpu
    info "Memory" memory
    info cols
}
image_backend="ascii"
ascii_distro="auto"
ascii_bold="on"
NEOFETCHEOF
fi

if [[ ! -f "/home/${TARGET_USER}/.bashrc" ]]; then touch "/home/${TARGET_USER}/.bashrc"; fi
if ! grep -q "СвятOS приветствие" "/home/${TARGET_USER}/.bashrc"; then
  cat >> "/home/${TARGET_USER}/.bashrc" << 'BASHEOF'

# СвятOS приветствие
if [[ -f /usr/share/pixmaps/svyatos/blagodat.png ]]; then
  echo "☦ Благодат СвятOS — благословенный вайбкодинг."
fi
BASHEOF
fi

chown -R "${TARGET_USER}:${TARGET_USER}" "/home/${TARGET_USER}" 2>/dev/null || true
echo "[branding] Благоукрашение совершено."
