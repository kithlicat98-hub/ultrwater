#!/usr/bin/env bash
# ╔══════════════════════════════════════════════════════════╗
# ║  UltraWater Client — Linux Installer                   ║
# ║  Installs to /opt/ultrawater and creates desktop entry ║
# ╚══════════════════════════════════════════════════════════╝
set -euo pipefail

CYAN='\033[0;36m'; GREEN='\033[0;32m'; RED='\033[0;31m'; BOLD='\033[1m'; RESET='\033[0m'
INSTALL_DIR="/opt/ultrawater"

echo -e "${CYAN}${BOLD}Installing UltraWater Client...${RESET}"

# Must be root
if [[ $EUID -ne 0 ]]; then
    echo -e "${RED}This installer requires root (sudo).${RESET}"
    exit 1
fi

# Create install dir
mkdir -p "${INSTALL_DIR}"
echo -e "${GREEN}  → Installed to ${INSTALL_DIR}${RESET}"

# Copy files
cp ultrawater.sh "${INSTALL_DIR}/"
cp ultrawater_client.py "${INSTALL_DIR}/"
cp ultrawater.desktop "${INSTALL_DIR}/"
chmod +x "${INSTALL_DIR}/ultrawater.sh"

# Update desktop file with correct path
sed -i "s|Exec=.*|Exec=${INSTALL_DIR}/ultrawater.sh|" "${INSTALL_DIR}/ultrawater.desktop"
cp "${INSTALL_DIR}/ultrawater.desktop" /usr/share/applications/ultrawater.desktop 2>/dev/null || \
    cp "${INSTALL_DIR}/ultrawater.desktop" "${HOME}/.local/share/applications/ultrawater.desktop"
chmod +x /usr/share/applications/ultrawater.desktop 2>/dev/null || true

# Create icon placeholder
if [[ ! -f /usr/share/icons/hicolor/128x128/apps/ultrawater.png ]]; then
    mkdir -p /usr/share/icons/hicolor/128x128/apps/
    # Generate a simple SVG icon
    cat > /usr/share/icons/hicolor/128x128/apps/ultrawater.svg << 'SVGEOF'
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128">
  <defs>
    <linearGradient id="g" x1="0" y1="0" x2="0" y2="1">
      <stop offset="0%" stop-color="#4cc5ff"/>
      <stop offset="100%" stop-color="#0067a8"/>
    </linearGradient>
  </defs>
  <circle cx="64" cy="64" r="60" fill="url(#g)"/>
  <path d="M64 20 C64 20 24 52 24 68 a40 40 0 0080 0C104 52 64 20 64 20z" fill="white" opacity="0.9"/>
</svg>
SVGEOF
fi

echo ""
echo -e "${GREEN}${BOLD}✓ UltraWater Client installed successfully!${RESET}"
echo ""
echo "  Launch it from your application menu, or run:"
echo "    ${CYAN}${INSTALL_DIR}/ultrawater.sh${RESET}"
echo ""
