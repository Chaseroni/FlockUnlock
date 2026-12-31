<h1 align="center">🐑 “Flock!” Unlock! 🐑</h1>

<h3 align="center">An unofficial FPS unlock mod for <i>Flock!</i> (2009, Windows)</h3>

---

The original game is limited to 30 FPS with no option to change it. This mod lets you choose your own limit by setting `maxfps` inside `GameData.fpk`. A backup is saved as `GameData.fpk.bak`.

## 🛠️ Installation

First, extract the mod into the game folder (in Steam: **Manage → Browse local files**).

| Platform | Install | Uninstall |
| --- | --- | --- |
| 🪟 Windows | Double-click `Install.bat` | Double-click `Uninstall.bat` |
| 🐧 Linux / Steam Deck / Bazzite | `python3 flock_fps.py` | `python3 flock_fps.py restore` |

The installer asks for your max FPS.

## ⚠️ Notes

- If the framerate stays capped, check that V-Sync is off in your graphics driver. On Linux, try this Steam launch option:

  ```
  DXVK_CONFIG="d3d9.presentInterval = 0" %command%
  ```

- High framerates may affect game speed or physics.
- Largely untested beyond the intro stages. Use at your own risk.

## 🙌 Credits

- **Game:** developed by Proper Games, published by Capcom
- **Mod:** Chase Armstrong

Fan project, not affiliated with or endorsed by Capcom or Proper Games. No game files are included.
