"""contact sheet: python3 -I sheet_c.py <dir> <out.png> [step] [cols] [scale]"""
import sys
from pathlib import Path
from PIL import Image, ImageDraw
d = Path(sys.argv[1]); out = sys.argv[2]
step = int(sys.argv[3]) if len(sys.argv) > 3 else 1
cols = int(sys.argv[4]) if len(sys.argv) > 4 else 6
sc = float(sys.argv[5]) if len(sys.argv) > 5 else 0.5
fs = sorted(p for p in d.glob('*.png'))[::step]
w, h = int(256 * sc), int(224 * sc)
rows = (len(fs) + cols - 1) // cols
o = Image.new('RGB', (cols * w, rows * (h + 10)))
dr = ImageDraw.Draw(o)
for i, p in enumerate(fs):
    im = Image.open(p).convert('RGB').resize((w, h))
    x, y = (i % cols) * w, (i // cols) * (h + 10)
    o.paste(im, (x, y + 10)); dr.text((x + 2, y), p.stem[:24], fill=(255, 255, 0))
o.save(out); print(len(fs))
