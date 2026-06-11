#!/usr/bin/env bash
# ╔══════════════════════════════════════════════════════════╗
# ║  UltraWater Client — Linux Launcher                    ║
# ║  Auto-installs dependencies, then launches the game.   ║
# ╚══════════════════════════════════════════════════════════╝
set -euo pipefail

APP_NAME="UltraWater Client"
VERSION="2.0.0"
REQUIREMENTS="customtkinter minecraft-launcher-lib>=8.0"
MIN_PYTHON_MAJOR=3
MIN_PYTHON_MINOR=9

# ── Colors ──────────────────────────────────────────────────
RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'
CYAN='\033[0;36m'; BOLD='\033[1m'; RESET='\033[0m'

log()  { echo -e "${CYAN}[INFO]${RESET} $*"; }
ok()   { echo -e "${GREEN}[OK]${RESET}   $*"; }
warn() { echo -e "${YELLOW}[WARN]${RESET} $*"; }
err()  { echo -e "${RED}[ERROR]${RESET} $*" >&2; }

# ── Resolve install path ────────────────────────────────────
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "${SCRIPT_DIR}"

# ── Banner ──────────────────────────────────────────────────
echo ""
echo -e "${CYAN}  ╔══════════════════════════════════════════════╗"
echo -e "  ║          ${BOLD}${APP_NAME} v${VERSION}${RESET}${CYAN}                  ║"
echo -e "  ║          Ultralight Minecraft Launcher              ║"
echo -e "  ╚══════════════════════════════════════════════╝${RESET}"
echo ""

# ── Check Python ────────────────────────────────────────────
find_python() {
    local candidates=("python3" "python")
    for cmd in "${candidates[@]}"; do
        if command -v "$cmd" &>/dev/null; then
            local ver
            ver=$("$cmd" -c 'import sys; print(f"{sys.version_info.major}.{sys.version_info.minor}")' 2>/dev/null) || continue
            local major minor
            major=${ver%%.*}; minor=${ver#*.}; minor=${minor%%.*}
            if (( major >= MIN_PYTHON_MAJOR && minor >= MIN_PYTHON_MINOR )); then
                echo "$cmd"; return 0
            fi
        fi
    done
    return 1
}

PYTHON_CMD=$(find_python) || {
    err "Python ${MIN_PYTHON_MAJOR}.${MIN_PYTHON_MINOR}+ is required but not found."
    echo ""
    echo "  Install it for your distro:"
    echo "    • Debian/Ubuntu:  sudo apt install python3 python3-pip python3-tk"
    echo "    • Fedora:         sudo dnf install python3 python3-pip python3-tkinter"
    echo "    • Arch:           sudo pacman -S python python-pip tk"
    echo "    • openSUSE:       sudo zypper install python3 python3-pip python3-tk"
    echo ""
    exit 1
}

log "Found ${PYTHON_CMD} $(${PYTHON_CMD} --version 2>&1)"

# ── Check / install pip ────────────────────────────────────
if ! ${PYTHON_CMD} -m pip --version &>/dev/null; then
    warn "pip not found — attempting to install..."
    distro_install_pip
fi

# ── Install dependencies ────────────────────────────────────
check_deps() {
    ${PYTHON_CMD} -c "import customtkinter; import minecraft_launcher_lib" 2>/dev/null
}

if check_deps; then
    ok "All dependencies already installed."
else
    log "Installing dependencies (this may take a moment)..."
    # Try user install first to avoid sudo, fall back to --break-system-packages
    ${PYTHON_CMD} -m pip install --upgrade --quiet --user ${REQUIREMENTS} 2>&1 | tail -5 || \
    ${PYTHON_CMD} -m pip install --upgrade --quiet --break-system-packages ${REQUIREMENTS} 2>&1 | tail -5 || \
    {
        # Last resort: venv
        warn "System install failed — creating a virtual environment..."
        if ! ${PYTHON_CMD} -m venv "${SCRIPT_DIR}/venv" 2>/dev/null; then
            err "Could not create virtual environment. Install python3-venv."
            exit 1
        fi
        log "Activating virtual environment..."
        source "${SCRIPT_DIR}/venv/bin/activate"
        PYTHON_CMD="python"
        ${PYTHON_CMD} -m pip install --upgrade --quiet pip 2>&1 | tail -3
        ${PYTHON_CMD} -m pip install --upgrade --quiet ${REQUIREMENTS} 2>&1 | tail -5
    }

    if check_deps; then
        ok "Dependencies installed successfully."
    else
        err "Failed to install dependencies. Try:"
        err "  ${PYTHON_CMD} -m pip install ${REQUIREMENTS}"
        exit 1
    fi
fi

# ── Check for tkinter (GUI library) ─────────────────────────
if ! ${PYTHON_CMD} -c "import tkinter" 2>/dev/null; then
    err "tkinter is not available. The GUI requires tkinter."
    echo ""
    echo "  Fix it for your distro:"
    echo "    • Debian/Ubuntu:  sudo apt install python3-tk"
    echo "    • Fedora:         sudo dnf install python3-tkinter"
    echo "    • Arch:           sudo pacman -S tk"
    echo "    • openSUSE:       sudo zypper install python3-tk"
    echo ""
    exit 1
fi

# ── Launch ──────────────────────────────────────────────────
log "Launching ${APP_NAME}..."
echo ""

exec ${PYTHON_CMD} "${SCRIPT_DIR}/ultrawater_client.py" "$@"
