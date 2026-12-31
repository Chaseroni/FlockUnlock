#!/usr/bin/env python3
"""Experimental: set maxfps in Flock!'s defaults.cfg (inside GameData.fpk).
Run from the game folder:  python3 flock_fps.py [fps]
Undo:                      python3 flock_fps.py restore
"""
import os, shutil, struct, sys

os.chdir(os.path.dirname(os.path.abspath(__file__)))
PAK, BAK = "GameData.fpk", "GameData.fpk.bak"
arg = sys.argv[1] if len(sys.argv) > 1 else input("Max FPS (press Enter for 120): ").strip() or "120"

if arg == "restore":
    shutil.copy2(BAK, PAK)
    sys.exit("Restored original.")

fps = int(arg)
def patched(path):
    with open(path, "rb") as f:
        d = f.read()
    e = d.find(b"defaults.cfg\0")
    if e < 0:
        return False
    _, _, size, off = struct.unpack_from("<4I", d, e + 48)
    return b"\nmaxfps " in d[off:off + size]

if not patched(PAK):                # unpatched file: take a fresh backup
    shutil.copy2(PAK, BAK)
elif not os.path.exists(BAK):
    sys.exit("Already patched and no backup. Verify game files in Steam first.")

with open(BAK, "rb") as f:          # always patch from the clean copy
    data = bytearray(f.read())

entry = data.find(b"defaults.cfg\0")
if data[:4] != b"FKP." or entry < 0:
    sys.exit("Unexpected archive format; nothing changed.")

_, _, size, off = struct.unpack_from("<4I", data, entry + 48)
new = bytes(data[off:off + size]) + b"maxfps %d\r\n" % fps
if len(new) > 0x1000:
    sys.exit("No room in archive; nothing changed.")

data[off:off + len(new)] = new
struct.pack_into("<I", data, entry + 56, len(new))
with open(PAK, "wb") as f:
    f.write(data)
print(f"Set maxfps {fps}. Original saved as {BAK}.")
