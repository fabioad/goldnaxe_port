#!/usr/bin/env python3
"""(USF2 d) win-quote portraits for Evil Ryu (17) / Violent Ken (18): usf2's own (harness, scroll2 only = the portraits,
2P matches ER vs VK both ways and on both sides: runs/u2/c_win2_{A,B,C,D}_s2, COLOR 1), in the port's win-portrait
packet format (mk_select_native.packet, as WinPortraitOffsets' PS1 packets): usf2's 128 x 110 portrait box squeezed
to the port's 85 px box (NEAREST, as every 384 -> 256 fit here), the port box's dark checker (8,8,8) behind it.
Out: big/assets-usf2/winport/wp_<f>_<side>_<lost>.bin (+ .png); usage: python3 -I mk_usf2_winport.py"""
import sys
from pathlib import Path
import numpy as np
from PIL import Image
sys.path.insert(0, '@@ROOT@@/inputs/home/oldman/sfc/src/tools')
sys.path.insert(0, str(Path(__file__).resolve().parent))
import mk_select_native as MSN
from winpkt import decode
B = Path('@@ROOT@@/inputs/mnt/data/sfc-usf2-front'); U = B / 'runs/u2'; OUT = B / 'assets-usf2/winport'
# (run, frame) -> left (fighter, lost), right (fighter, lost)
RUNS = {'A': ('06000', (17, 0), (18, 1)), 'B': ('07040', (18, 0), (17, 1)),
        'C': ('07100', (17, 1), (18, 0)), 'D': ('06200', (18, 1), (17, 0))}
BOX = {0: (11, 95, 16), 1: (160, 244, 240)}          # port x0, x1, usf2 x0 (usf2 box 128 px wide)
Y0, Y1 = 32, 143
PAR = {0: 1, 1: 0}                                    # checker parity of the PS1 packets' dark box ((x + y) % 2)

def make(img, side):
    x0, x1, ux = BOX[side]
    a = np.zeros((224, 256, 4), np.uint8)
    for y in range(Y0, Y1 + 1):
        for x in range(x0, x1 + 1):
            sx = ux + int(np.floor((x - x0 + 0.5) * 1.5)); c = img[y, sx]
            if c.sum() > 0:
                a[y, x, :3] = c; a[y, x, 3] = 255
            elif (x + y) % 2 == PAR[side]:
                a[y, x, :3] = 8; a[y, x, 3] = 255
    return a

if __name__ == '__main__':
    OUT.mkdir(parents=True, exist_ok=True)
    sheet = []
    for r, (fr, left, right) in RUNS.items():
        img = np.array(Image.open(U / f'c_win2_{r}_s2/f{fr}.png').convert('RGB'))
        for side, (f, lost) in ((0, left), (1, right)):
            a = make(img, side)
            data, recon, n = MSN.packet(a, side)
            assert len(data) == 8578
            (OUT / f'wp_{f}_{side}_{lost}.bin').write_bytes(data)
            dec, _ = decode(data)
            sheet.append(np.concatenate([a[:, :, :3], dec[:, :, :3]], 1))
            print('packet', f, side, lost, 'cells', n)
    Image.fromarray(np.concatenate(sheet, 0)).save(B / 'runs/winport_sheet.png')
