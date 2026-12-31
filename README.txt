"Flock!" Unlock!
(Unofficial FPS unlock mod for the 2009 Windows game "Flock!" by Capcom)

NOTE: *This is a fan project and is not affiliated with or endorsed by Capcom or Proper Games.*

No game files are included. You need your own copy of *Flock!*

Description:
In "Flock!" for Windows, the original game only allowed for 30 FPS with no option to change the framerate cap, this mod addresses that issue by modifying the gamedata itself.

Changes only the maxfps setting inside GameData.fpk. A backup is saved as GameData.fpk.bak. 
V-Sync is determined by your graphics driver if enabled, the framerate stays capped.
High framerates may affect game speed or physics. Mod is largely untested outside of the intro stages. Use at your own risk.

Windows:

Install:   Extract into the game folder (Steam: Manage > Browse local files),
           then double-click Install.bat.

Uninstall: Double-click Uninstall.bat.



Linux / Steam Deck / Bazzite:

  Extract into the game folder, open a terminal there, then run:

      python3 flock_fps.py           (Installer, asks for max FPS)
      python3 flock_fps.py restore   (Uninstaller)

Credits:
Original game created by Capcom

FPS Modification created by Chase Armstrong
