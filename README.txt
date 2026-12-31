# 🐑 “Flock!” Unlock!

**An unofficial FPS unlock mod for the 2009 Windows game *Flock!***

![Platform](https://img.shields.io/badge/platform-Windows%20%7C%20Linux-blue)
![Status](https://img.shields.io/badge/status-experimental-orange)

The original Windows release of *Flock!* is limited to 30 FPS, with no option to change the cap. This mod addresses that by setting a `maxfps` value in the game’s data, and lets you choose the limit.

## ✨ What it does

- Changes only the `maxfps` setting inside `GameData.fpk`
- Saves a backup as `GameData.fpk.bak`
- Includes an uninstaller
- Contains no game files, so you need your own copy of *Flock!*

## 🪟 Windows

**Install**

1. Extract the mod into the game folder (Steam: **Manage → Browse local files**).
2. Double-click `Install.bat` and enter your max FPS.

**Uninstall:** double-click `Uninstall.bat`.

> If you see “access denied”, run the file as administrator.

## 🐧 Linux / Steam Deck / Bazzite

Extract the mod into the game folder, open a terminal there, then run:

```bash
python3 flock_fps.py           # install (asks for max FPS)
python3 flock_fps.py restore   # uninstall
```

## ⚠️ Known limitations

- **V-Sync:** if it’s enabled in your graphics driver, the framerate stays capped. On Linux, you can try this Steam launch option:
  ```
  DXVK_CONFIG="d3d9.presentInterval = 0" %command%
  ```
- **Game speed:** high framerates may affect game speed or physics.
- **Testing:** the mod is largely untested outside the intro stages. Use at your own risk.

## 🙌 Credits

- **Original game:** developed by Proper Games, published by Capcom
- **FPS mod:** Chase Armstrong

*This is a fan project and is not affiliated with or endorsed by Capcom or Proper Games.*
