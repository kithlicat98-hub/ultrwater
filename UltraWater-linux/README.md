# UltraWater Client — Linux

Ultralight Minecraft Launcher for Linux

## Quick Install

```bash
# System-wide install (requires sudo):
chmod +x install.sh && sudo ./install.sh

# Then launch from your app menu or run:
/opt/ultrawater/ultrawater.sh
```

## Portable Mode (no install)

```bash
chmod +x ultrawater.sh
./ultrawater.sh
```

Runs directly from the extracted folder — no root required.

## Requirements

- **Python 3.9+** with tkinter
  - Debian/Ubuntu: `sudo apt install python3 python3-pip python3-tk`
  - Fedora: `sudo dnf install python3 python3-pip python3-tkinter`
  - Arch: `sudo pacman -S python python-pip tk`
  - openSUSE: `sudo zypper install python3 python3-pip python3-tk`

The launcher auto-installs its Python dependencies (`customtkinter`, `minecraft-launcher-lib`) on first run.

## Files

| File | Purpose |
|---|---|
| `ultrawater.sh` | Main launcher script — auto-installs deps & runs the app |
| `ultrawater_client.py` | The Python application source |
| `ultrawater.desktop` | Desktop entry for app menu integration |
| `install.sh` | Optional installer — copies to `/opt/ultrawater` |

## Uninstall

```bash
sudo rm -rf /opt/ultrawater
rm -f /usr/share/applications/ultrawater.desktop
rm -f ~/.local/share/applications/ultrawater.desktop
```

---
Not affiliated with Mojang or Microsoft.
