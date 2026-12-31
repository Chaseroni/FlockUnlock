# 🐑 “Flock!” Unlock! 🐑

### Unofficial FPS unlock mod for the 2009 Windows game *Flock!*
*This is a fan project and is not affiliated with or endorsed by Capcom or Proper Games.*

**No game files are included. You need your own copy of *Flock!***

## 📖 Description

In *Flock!* for Windows, the original game only allowed for 30 FPS, with no option to change the framerate cap. This mod addresses that issue by modifying the game data itself.

- Changes only the `maxfps` setting inside `GameData.fpk`. A backup is saved as `GameData.fpk.bak`.
- V-Sync is determined by your graphics driver. If enabled, the framerate stays capped.
- High framerates may affect game speed or physics. The mod is largely untested outside of the intro stages. Use at your own risk.


## 📥 How to download

1. At the top of this page, click the green **Code** button.
2. Click **Download ZIP**.
3. Open your Downloads folder and extract the zip (on Windows, right-click it and choose **Extract All**).
4. Open the extracted folder, copy the files inside it into your *Flock!* game folder, then follow the install steps for your system.


## 💻 Windows

**Install:** Extract into the game folder (Steam: **Manage > Browse local files**), then double-click `Install.bat`.

**Uninstall:** Double-click `Uninstall.bat`.

## 🐧 Linux / Steam Deck / Bazzite

Extract into the game folder, open a terminal there, then run:

```bash
python3 flock_fps.py           # Installer, asks for max FPS
python3 flock_fps.py restore   # Uninstaller
```

## 🙌 Credits

- Original game developed by Proper Games and published by Capcom
- FPS modification created by Chase Armstrong
