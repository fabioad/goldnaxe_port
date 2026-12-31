#!/usr/bin/env python3
# u2raw.py <tag> <input.txt> <from> <to> <every> [layermask]: like u2.py but with a ready input list (frame hexbits lines);
# dumps frames from..to every k into big/runs/u2/<tag> (png, 384 x 224 crop). Run under flock big/harness.lock.
import sys, os, subprocess, shutil
from PIL import Image
tag, inp, a, b, k = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5])
D = f"@@ROOT@@/inputs/mnt/data/sfc-usf2-front/runs/u2/{tag}"; os.makedirs(D, exist_ok=True)
for x in os.listdir(D): os.remove(f"{D}/{x}")
shutil.copy(inp, f"{D}/input.txt")
dumps = list(range(a, b + 1, k))
env = dict(os.environ, PC_FRAMES=str(b + 2), PC_OUT=D, PC_INPUT=f"{D}/input.txt", PC_DUMPLIST=",".join(map(str, dumps)),
           PC_EEPROM_IN="@@ROOT@@/inputs/mnt/data/sfc-usf2-front/harness/usf2_eeprom_fp.bin")
if len(sys.argv) > 6: env["PC_LAYERMASK"] = sys.argv[6]
env.pop("DISPLAY", None)
subprocess.run(["nice", "-n", "19", "ionice", "-c3", "./cps2pc", "roms", "usf2"], cwd="@@ROOT@@/inputs/mnt/data/sfc-usf2-front/harness",
               env=env, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
n = 0
for d in dumps:
    p = f"{D}/frame_{d:05d}.ppm"
    if os.path.exists(p):
        Image.open(p).crop((64, 16, 448, 240)).save(f"{D}/f{d:05d}.png"); os.remove(p); n += 1
for x in os.listdir(D):
    if x.startswith('ram_'): os.remove(f"{D}/{x}")
print(tag, "dumps", n, "of", len(dumps))
