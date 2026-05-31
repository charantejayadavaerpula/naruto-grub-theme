#!/usr/bin/env bash
# ============================================================
# Naruto GRUB Theme — Installer
# Usage: sudo bash install.sh
# ============================================================

set -e

THEME_NAME="naruto-grub-theme"
THEME_DIR="/boot/grub/themes/${THEME_NAME}"
GRUB_CFG="/etc/default/grub"

if [[ $EUID -ne 0 ]]; then
  echo "✖  Run with sudo: sudo bash install.sh"
  exit 1
fi

echo "→ Installing ${THEME_NAME} to ${THEME_DIR}..."
mkdir -p "${THEME_DIR}"
cp -r ./* "${THEME_DIR}/"
echo "-> Fetching system information..."
INFO_CPU=$(grep -m1 "model name" /proc/cpuinfo | cut -d':' -f2 | sed -e 's/^[ \t]*//' | sed 's/\(.\{22\}\).*/\1.../' || echo "Unknown CPU")
# Try getting exact physical RAM from dmidecode, fallback to calculating Base-10 equivalent of usable RAM
INFO_RAM=$(dmidecode -t memory 2>/dev/null | awk '/Size: [0-9]+ MB/ {s+=$2/1024} /Size: [0-9]+ GB/ {s+=$2} END {if(s>0) printf "%.0f GB", s; else exit 1}' || awk '/MemTotal/ { printf "%.1f GB", $2 * 1024 / 1000000000 }' /proc/meminfo)
# Fetch GPU details, default if missing
INFO_GPU=$(lspci 2>/dev/null | grep -i -E 'VGA|3D' | awk -F': ' '{print $2}' | sed 's/ (rev .*//' | head -n 1 | sed 's/\(.\{25\}\).*/\1.../')
[ -z "$INFO_GPU" ] && INFO_GPU="Not detected"

echo "-> Injecting system info into theme.txt..."
sed -i "s|__CPU__|${INFO_CPU}|g" "${THEME_DIR}/theme.txt"
sed -i "s|__RAM__|${INFO_RAM}|g" "${THEME_DIR}/theme.txt"
sed -i "s|__GPU__|${INFO_GPU}|g" "${THEME_DIR}/theme.txt"

echo "-> Adding Poweroff and Reboot entries to GRUB..."
# Create a custom config for power off and reboot if it doesn't already exist
CUSTOM_POWER_CONF="/etc/grub.d/41_custom_power"
if [ ! -f "${CUSTOM_POWER_CONF}" ]; then
  cat << 'EOF' > "${CUSTOM_POWER_CONF}"
#!/bin/sh
exec tail -n +3 $0

menuentry "Reboot" --class restart {
    reboot
}

menuentry "Poweroff" --class shutdown {
    halt
}
EOF
  chmod +x "${CUSTOM_POWER_CONF}"
fi

# Backup and patch /etc/default/grub
cp "${GRUB_CFG}" "${GRUB_CFG}.bak"
if grep -q "^GRUB_THEME=" "${GRUB_CFG}"; then
  sed -i "s|^GRUB_THEME=.*|GRUB_THEME=\"${THEME_DIR}/theme.txt\"|" "${GRUB_CFG}"
else
  echo "GRUB_THEME=\"${THEME_DIR}/theme.txt\"" >> "${GRUB_CFG}"
fi

# Ensure resolution is set
if ! grep -q "^GRUB_GFXMODE=" "${GRUB_CFG}"; then
  echo 'GRUB_GFXMODE=1920x1080,auto' >> "${GRUB_CFG}"
fi

echo "→ Running update-grub..."
if command -v update-grub &>/dev/null; then
  update-grub
elif command -v grub-mkconfig &>/dev/null; then
  grub-mkconfig -o /boot/grub/grub.cfg
fi

echo ""
echo "✔  Naruto GRUB theme installed! Reboot to see it in action."
echo "   (Original /etc/default/grub backed up to ${GRUB_CFG}.bak)"
echo "say thank you at charanaerpula23@gmail.com"