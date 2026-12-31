"""Compile a tree's ROM like build-arcade-ai.py compile, without the deleted inputs
(continue-20261105-integrated-repro/builds.json and continue-20261105-capcom-title-credit were removed by the
2026-11-17 disk cleanup). Flags = ref/build-integrated-frontend.py's list + build-arcade-ai.py's additions;
SFC_FIGHTER_STREAM_BASE recovered from the v44 ROM. ULTRA=1 in the environment adds -DULTRA (USF2 build).
usage: python3 -I build.py <tree> [extra -D flags...]"""
import hashlib, os, struct, subprocess, sys
from pathlib import Path
tools = Path(os.environ.get('WLA_BIN', str(Path(__file__).resolve().parent.parent / 'wla')))   # wla-65816 + wlalink (PVSnesLib devkitsnes/bin)
stem = 'ssf2t_snes_port'
DEFS = ('-DNATIVE_STAGE_STREAM -DNATIVE_DEMO_SOUND -DNATIVE_MSG_LUT -DNATIVE_OPENING_STREAM -DASYNC_TURBO '
        '-DNATIVE_VERSUS_STATS -DNATIVE_BACKUP_V4 -DNATIVE_ARCADE_LADDER -DNATIVE_ARCADE_MAP -DORIGINAL_OVER -DNATIVE_TITLE_60').split()
DEFS += ['-DNATIVE_FRONT_SWITCH', '-DCPU_AI', '-DCPU_AI_ARCADE', '-DATTRACT_CPU_AI', '-DCPU_ZANGIEF_GRAB', '-DCPU_HONDA_HAWK_THROWS']
BASE = os.environ.get('SFC_FIGHTER_STREAM_BASE_OVERRIDE', '181763072')
def main():
    out = Path(sys.argv[1]).resolve()
    flags = DEFS + sys.argv[2:]
    if os.environ.get('ULTRA') == '1':
        flags.append('-DULTRA')
    data, src, romdir = out / 'data', out / 'src/snesport', out / 'rom'
    rom = romdir / f'{stem}.sfc'
    (romdir / f'{stem}.link').write_text(f'[objects]\n{stem}.o\n')
    env = dict(os.environ, OPENBLAS_NUM_THREADS='1', SFC_NATIVE_ARCADE_MAP='1', SFC_NATIVE_VERSUS_STATS='1',
               SFC_CAST='@@ROOT@@/inputs/home/oldman/sfc/build/ssf2t/cast-wide710', SFC_VIEW_W='366', SFC_VIEW_NUM='7', SFC_VIEW_DEN='10',
               SFC_VIEW_YNUM='1', SFC_VIEW_YDEN='1', SFC_STAGE_TOP='22', SFC_YSCALE='1/1', SFC_FIGHTER_STREAM_BASE=str(BASE))
    with (out / 'build.log').open('w') as log:
        for args in ([tools / 'wla-65816', '-I', src, '-I', data, *flags, '-o', f'{stem}.o', src / 'main.asm'],
                     [tools / 'wlalink', '-S', f'{stem}.link', 'code.bin'],
                     [sys.executable, '-I', src / 'mk_sandbox.py', 'rom', 'code.bin', rom.name, data]):
            subprocess.run(args, cwd=romdir, env=env, stdout=log, stderr=subprocess.STDOUT, check=True)
    image = bytearray(rom.read_bytes())
    image[0x40ffdc:0x40ffe0] = b'\xff\xff\x00\x00'
    total = sum(image) & 0xffff
    struct.pack_into('<HH', image, 0x40ffdc, total ^ 0xffff, total)
    rom.write_bytes(image)
    (romdir / 'code.sym').replace(rom.with_suffix('.sym'))
    print('ROM SHA256', hashlib.sha256(image).hexdigest())
main()
