# UltraWater Client — macOS

Ultralight Minecraft Launcher for macOS

## Quick Install

```bash
# Double-click install.sh, or run:
chmod +x install.sh && ./install.sh
```

This copies `UltraWater.app` to `/Applications`.

## Requirements

- **macOS 12.0+** (Monterey or later)
- **Python 3.9+** with tkinter
  - Homebrew: `brew install python3 python-tk`
  - Official installer: https://www.python.org/downloads/macos/

## Manual Launch (without install)

```bash
chmod +x UltraWater.app/Contents/MacOS/UltraWater
./UltraWater.app/Contents/MacOS/UltraWater
```

The launcher will auto-install its Python dependencies on first run.

## Uninstall

```bash
rm -rf /Applications/UltraWater.app
```

---
Not affiliated with Mojang or Microsoft.
