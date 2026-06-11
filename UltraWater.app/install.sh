#!/usr/bin/env bash
# ╔══════════════════════════════════════════════════════════╗
# ║  UltraWater Client — macOS Installer                   ║
# ║  Installs the .app to /Applications                    ║
# ╚══════════════════════════════════════════════════════════╝
set -euo pipefail

CYAN='\033[0;36m'; GREEN='\033[0;32m'; RED='\033[0;31m'; BOLD='\033[1m'; RESET='\033[0m'

echo -e "${CYAN}${BOLD}Installing UltraWater Client...${RESET}"
echo ""

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
APP_NAME="UltraWater.app"

if [[ ! -d "${SCRIPT_DIR}/${APP_NAME}" ]]; then
    echo -e "${RED}Error: ${APP_NAME} not found in this directory.${RESET}"
    exit 1
fi

# Check if already installed
if [[ -d "/Applications/${APP_NAME}" ]]; then
    echo -e "${CYAN}Replacing existing installation in /Applications...${RESET}"
    rm -rf "/Applications/${APP_NAME}"
fi

# Copy to Applications
cp -R "${SCRIPT_DIR}/${APP_NAME}" /Applications/
echo -e "${GREEN}  → Installed to /Applications/${APP_NAME}${RESET}"

# Remove quarantine attribute (if present)
xattr -dr com.apple.quarantine "/Applications/${APP_NAME}" 2>/dev/null || true

# Make launcher executable
chmod +x "/Applications/${APP_NAME}/Contents/MacOS/UltraWater"

echo ""
echo -e "${GREEN}${BOLD}✓ UltraWater Client installed!${RESET}"
echo ""
echo "  Open it from /Applications or run:"
echo "    ${CYAN}open /Applications/UltraWater.app${RESET}"
echo ""
