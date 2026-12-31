#!/usr/bin/env python3
"""(USF2 SNDE) ARAM budget of every fighter pair of the USF2 build with the SNDE packages: COMMON + P1 + P2 resident
samples + the pair's usf2 extra samples; free = 58,032 B sample area - all of that (the COMMON holes the extras reuse
count once). usage: aram_table.py <tree>  (reads assets-usf2/snde/snde.bin + <tree>/data/usf2_snde.inc)"""
import re, struct, sys
from pathlib import Path
tree = Path(sys.argv[1])
inc = (tree / 'data/usf2_snde.inc').read_text()
cfg = [int(v.strip()[1:], 16) for v in re.search(r'U2SndCfg:\n  \.DB (.*)', inc).group(1).split(',')]
offs = [int(v) for v in re.findall(r'  \.DD (\d+)', inc.split('U2SndPkg:')[1].split('U2SndPkgFlag')[0])]
blob = Path('@@ROOT@@/inputs/mnt/data/sfc-usf2-front/assets-usf2/snde/snde.bin').read_bytes()
BASE = 475193344
RES = [3780, 0, 0, 2763, 3078, 3492, 0, 4626, 8433, 3780, 0, 2034, 0, 1323, 0, 2484, 9063]
NAMES = ['Ryu', 'Honda', 'Blanka', 'Guile', 'Ken', 'ChunLi', 'Zangief', 'Dhalsim', 'Bison', 'Sagat', 'Balrog', 'Vega',
         'Cammy', 'THawk', 'FeiLong', 'DeeJay', 'Akuma', 'EvilRyu', 'VKen']
COMMON, AREA = 39420, 58032
HOLES = [(0x2C76, 3348), (0x95CA, 4644)]
def base(f): return {17: 0, 18: 4}.get(f, f)
def kind(f): return {17: 1, 18: 2, 0: 3, 4: 4}.get(f, 0)
def pkg(i):
    o = offs[i] - BASE; out = []
    while True:
        a, n = struct.unpack_from('<HH', blob, o); o += 4
        if not n: return out
        out.append((a, n)); o += n
rows = []
for f1 in range(19):
    for f2 in range(19):
        mirror = base(f1) == base(f2)
        res = COMMON + RES[base(f1)] + (0 if mirror else RES[base(f2)])
        p = cfg[kind(f1) * 5 + kind(f2)]
        extra = up = 0
        if p != 0xFF:
            for a, n in pkg(p):
                up += n
                if a >= 0x1000 and not any(h <= a < h + hn for h, hn in HOLES):
                    extra += n
                elif a >= 0x1000:
                    pass                      # reuses a COMMON hole: no new space
        rows.append((AREA - res - extra, f1, f2, res, extra, up, p))
rows.sort()
print('worst pairs (free B, P1, P2, COMMON+P1+P2 resident, extra outside the COMMON holes, upload B, package):')
for r in rows[:12]:
    print(f'  {r[0]:6d}  {NAMES[r[1]]:8s} {NAMES[r[2]]:8s} {r[3]:6d} {r[4]:6d} {r[5]:6d} {r[6]}')
v = [r for r in rows if r[6] != 0xFF]
print(f'pairs with a variant: {len(v)}, free min {min(r[0] for r in v)} max {max(r[0] for r in v)}; '
      f'stock pairs free min {min(r[0] for r in rows if r[6] == 0xFF)}; upload max {max(r[5] for r in v)} B')
