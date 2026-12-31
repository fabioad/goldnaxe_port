#!/usr/bin/env python3
"""(USF2 SNDE, 2026-12-06) usf2's new sounds for the SNES port's USF2 build: MSU-1 -> ARAM upload packages.

Sources: usf2 sound ids rendered through usf2's own Z80 program + QSound HLE (big/snd/qsplay -> snde-work/wav/
u_<ID>.wav, 48 kHz stereo, the sound starts ~1 s in). Encoded to BRR (src/spc/brr.py, the port's encoder), packed into
ARAM holes per situation, written as upload packages ((u16 aram, u16 len, data)* + (0, 0), the ROM packages' format)
into one MSU blob (assets-usf2/snde/snde.bin at SNDE_BASE, blocks.json for tools/mk_usf2_msu.py) + the ROM tables
(<tree>/data/usf2_snde.inc).

FIGHT (sfx.asm SndMatchL -> usf2_snde.asm U2SndExtraL): one package per pair situation (P1 kind x P2 kind, kinds:
0 stock, 1 Evil Ryu, 2 V.Ken, 3 Ryu, 4 Ken; Ryu / Ken matter because Evil Ryu vs Ryu is a mirror pair: the P2 package
is the 144-byte mirror one and the whole P2 region is free). Per variant side: own ids 12 (round-win voice usf2
0x163 / 0x164), 13 (Ashura Senku 0x18F, Evil Ryu), 14 (heavy kick whiff 0xDD, both: usf2 3E909E). Holes: the variant
side's fighter region after its base fighter's resident sample, the 405 B above P2, and (not in mirror pairs) the
COMMON ids nothing in a fight plays (2, 3, 16, 17/65, 21: notes/SOUND.md 3.1) -> a restore package puts them back.
A sample may be split in two holes: part A ends with END+LOOP, the DIR loop address = part B (the S-DSP jumps there
with its decoder history, so the sound is continuous); part B ends with END.

usage: python3 -I mk_snde.py <tree>"""
import json, struct, sys, wave
from pathlib import Path
import numpy as np
sys.path.insert(0, '@@ROOT@@/inputs/home/oldman/sfc/src/spc')
import brr  # noqa: E402

W = Path('@@ROOT@@/inputs/mnt/data/sfc-usf2-front/snde-work')
WAV = W / 'wav'
PKG = Path('@@ROOT@@/inputs/home/oldman/sfc/build/sound/pkg')
OUTD = Path('@@ROOT@@/inputs/mnt/data/sfc-usf2-front/assets-usf2/snde')
SNDE_BASE = 475193344
SNDE_END = 479387648
DIR, ID_SRCN = 0x0B00, 0x0C10
COLS = [0x0C10, 0x0C90, 0x0D10, 0x0D90, 0x0E10, 0x0E90, 0x0F10]   # SRCN, PITL, PITH, VOL, PAN, FLAG, GRP
P1_BASE, P2_BASE, REG_SIZE, TOP_END = 0xB739, 0xDAB2, 9081, 0xFFC0
OWN_WIN, OWN_ASHURA, OWN_KICK = 12, 13, 14
# the gain formula (usf2 render level x the reference's port gain) checked on stock sounds whose usf2 twin is known:
# COMMON 4 / 5 / 7 / 12 / 15 / 20 and Ryu 5 come out 1.03-1.51 x the port's own volumes (median 1.28): divided out
VOL_CAL = 1.28
# fight sample rate cap: the mirror pairs (whole P2 region free) would reach 13.8 kHz; 12 kHz keeps their upload
# (VS preload) short enough that the VS screen ends on the same field as without the sounds (measured)
CAP = 12000


def parse(blob):
    i, out = 0, []
    while i + 4 <= len(blob):
        a, n = struct.unpack_from('<HH', blob, i)
        i += 4
        if n == 0:
            break
        out.append((a, blob[i:i + n]))
        i += n
    return out


def aram_of(*files):
    m = bytearray(0x10000)
    for f in files:
        for a, d in parse((PKG / f).read_bytes()):
            m[a:a + len(d)] = d
    return m


def sample_end(m, start):
    p = start
    while not m[p] & 1:
        p += 9
    return p + 9


def wav_mono(i):
    w = wave.open(str(WAV / f'u_{i}.wav'))
    r = w.getframerate()
    a = np.frombuffer(w.readframes(w.getnframes()), '<i2').astype(np.float64).reshape(-1, w.getnchannels()).mean(1)
    return a, r


def trimmed(i):
    """The render from its onset (1% of the peak - 2 ms) to its tail (0.4% of the peak), 5 ms fade-out."""
    x, r = wav_mono(i)
    pk = np.abs(x).max()
    lead = max(0, int(np.argmax(np.abs(x) > pk * 0.01)) - int(r * 0.002))
    tail = len(x) - int(np.argmax(np.abs(x[::-1]) > pk * 0.004))
    y = x[lead:tail].copy()
    nf = int(r * 0.005)
    y[-nf:] *= np.linspace(1, 0, nf)
    return y, r


def rms(x):
    x = np.asarray(x, np.float64)
    pk = np.abs(x).max() if len(x) else 0
    if pk == 0:
        return 0.0
    act = x[np.abs(x) > pk * 0.05]
    return float(np.sqrt((act * act).mean()))


class Clip:
    """One usf2 sound as a BRR sample at a rate; gain against a reference (a port sample whose usf2 twin is known)."""
    def __init__(self, key, uid, base_rate, prio, grp, ref):
        self.key, self.uid, self.base_rate, self.prio, self.grp, self.ref = key, uid, base_rate, prio, grp, ref
        self.src, self.sr = trimmed(uid)
        self.dur = len(self.src) / self.sr

    def nbytes(self, rate):
        n = int(np.floor(len(self.src) / (self.sr / rate)))          # brr.resample's output length
        return max(1, (n + 15) // 16) * 9

    def encode(self, rate):
        self.rate = rate
        y = brr.resample(self.src, self.sr, rate)
        pk = np.abs(y).max()
        y = np.clip(np.round(y * (0.95 * 32767 / pk)), -32768, 32767).astype(np.int16)
        self.brr = bytes(brr.encode(y))
        dec = brr.decode(self.brr)
        self.pitch = int(round(rate * 4096 / 32000))
        # the port plays the reference at vol V_ref; usf2 plays both through the same QSound mix
        vref, ref_dec, ref_uid = self.ref
        lvl = rms(wav_mono(self.uid)[0]) / rms(wav_mono(ref_uid)[0])
        raw = vref * lvl * rms(ref_dec) / rms(dec) / VOL_CAL
        if raw > 127 and not getattr(self, 'limited', False):
            # louder than the S-DSP can play a full-scale sample: a soft limiter (tanh) up to 2x more level
            g = min(2.0, raw / 127)
            self.src = np.tanh(self.src * g / np.abs(self.src).max()) * np.abs(self.src).max()
            self.limited = g
            return self.encode(rate)
        self.vol_raw = raw
        self.vol = max(1, min(127, int(round(raw))))
        return self


def place(clips, holes, rates):
    """First fit, largest first; a clip that fits no single hole is split over two (A = a whole hole). Returns
    {key: [(addr, nbytes), ...]} or None."""
    free = [list(h) for h in holes]           # [addr, size]
    out = {}
    for c in sorted(clips, key=lambda c: -c.nbytes(rates[c.key])):
        n = c.nbytes(rates[c.key])
        fit = [h for h in free if h[1] >= n]
        if fit:
            h = min(fit, key=lambda h: h[1])
            out[c.key] = [(h[0], n)]
            h[0] += n
            h[1] -= n
            continue
        cand = sorted([h for h in free if h[1] >= 9 * 8], key=lambda h: -h[1])
        done = False
        for i, ha in enumerate(cand):
            na = ha[1] // 9 * 9
            nb = n - na
            hb = [h for h in cand if h is not ha and h[1] >= nb]
            if na > 0 and hb:
                hb = min(hb, key=lambda h: h[1])
                out[c.key] = [(ha[0], na), (hb[0], nb)]
                ha[0] += na
                ha[1] -= na
                hb[0] += nb
                hb[1] -= nb
                done = True
                break
        if not done:
            return None
    return out


def solve(clips, holes, cap=CAP):
    """The largest common rate scale that packs (rates = min(base * s, cap), 50 Hz steps)."""
    best = None
    for s in np.arange(1.0, 0.2, -0.005):
        rates = {c.key: min(cap, int(c.base_rate * s) // 50 * 50) for c in clips}
        p = place(clips, holes, rates)
        if p:
            best = (rates, p)
            break
    assert best, 'no packing'
    return best


def sample_blocks(c, frags):
    """The clip's BRR split into its fragments; part A's last block END + LOOP, part B's END only."""
    data = bytearray(c.brr)
    out = []
    pos = 0
    for k, (a, n) in enumerate(frags):
        part = bytearray(data[pos:pos + n])
        if k == 0 and len(frags) == 2:
            part[-9] |= 0x03
        if k == len(frags) - 1:
            part[-9] = (part[-9] & ~0x02) | 0x01
        out.append((a, bytes(part)))
        pos += n
    assert pos == len(data), (c.key, pos, len(data))
    return out


def pkg_bytes(blocks):
    b = bytearray()
    for a, d in blocks:
        assert len(d) > 0
        b += struct.pack('<HH', a, len(d)) + d
    return bytes(b + b'\0\0\0\0')


def id_blocks(entries):
    """entries: {driver id: (srcn, pitch, vol, pan, flag, grp)} -> one block per column per run of ids."""
    out = []
    ids = sorted(entries)
    runs, cur = [], [ids[0]]
    for i in ids[1:]:
        if i == cur[-1] + 1:
            cur.append(i)
        else:
            runs.append(cur)
            cur = [i]
    runs.append(cur)
    for run in runs:
        for k, col in enumerate(COLS):
            vals = []
            for i in run:
                s, p, v, pan, fl, g = entries[i]
                vals.append([s, p & 0xFF, p >> 8, v, pan, fl, g][k])
            out.append((col + run[0], bytes(vals)))
    return out


def main():
    tree = Path(sys.argv[1]).resolve()
    OUTD.mkdir(parents=True, exist_ok=True)
    common = aram_of('common_0.bin', 'common_1.bin')
    cdir = [struct.unpack_from('<HH', common, DIR + 4 * k) for k in range(40)]
    # the fight reference: COMMON id 9 (hit punch heavy, srcn 8, vol 118) = usf2 0x4B
    assert common[ID_SRCN + 9] == 8
    ref9 = (common[0x0D90 + 9], brr.decode(bytes(common[cdir[8][0]:sample_end(common, cdir[8][0])])), '4B')
    # COMMON holes: srcn 2 + 3 (ids 2, 3) and 19 + 20 + 21 (ids 17 / 65, 21, 16), contiguous pairs
    def span(a, b):
        s = cdir[a][0]
        e = sample_end(common, cdir[b][0])
        assert all(cdir[k][0] < e for k in range(a, b + 1))
        return (s, e - s)
    holes_c = [span(2, 3), span(19, 21)]
    restore = [(a, bytes(common[a:a + n])) for a, n in holes_c]
    base_end = {}
    for f in ('ryu', 'ken'):
        for side, pb in (('p1', P1_BASE), ('p2', P2_BASE)):
            m = aram_of(f'{f}_{side}_0.bin')
            srcn0 = 40 if side == 'p1' else 52
            st = struct.unpack_from('<HH', m, DIR + 4 * srcn0)[0]
            assert st == pb
            base_end[f, side] = sample_end(m, st)
    # clips (fight): base rates = what we would like (the port streams voices at 16 kHz)
    C = {
        'er_win': Clip('er_win', '163', 16000, 6, 10, ref9),
        'vk_win': Clip('vk_win', '164', 16000, 6, 10, ref9),
        'ashura': Clip('ashura', '18F', 16000, 5, 23, ref9),
        'kick': Clip('kick', 'DD', 14000, 2, 22, ref9),
    }
    NEED = {1: ['er_win', 'ashura', 'kick'], 2: ['vk_win', 'kick']}
    BASEF = {1: 'ryu', 3: 'ryu', 2: 'ken', 4: 'ken'}
    packages = []          # (name, bytes, dirty)
    cfgmap = [0xFF] * 25
    report = []
    for k1 in range(5):
        for k2 in range(5):
            if k1 not in (1, 2) and k2 not in (1, 2):
                continue
            mirror = k1 and k2 and BASEF[k1] == BASEF[k2]
            # free: a Ryu / Ken based side's region after its sample (P1), the whole P2 region in a mirror pair,
            # P2's tail + the 405 B above it, the COMMON holes (a restore package puts those back later)
            holes = [(base_end[BASEF[k1], 'p1'], P1_BASE + REG_SIZE - base_end[BASEF[k1], 'p1'])] if k1 else []
            if mirror:
                holes.append((P2_BASE, TOP_END - P2_BASE))
            elif k2:
                holes.append((base_end[BASEF[k2], 'p2'], TOP_END - base_end[BASEF[k2], 'p2']))
            else:
                holes.append((P2_BASE + REG_SIZE, TOP_END - P2_BASE - REG_SIZE))
            holes += holes_c
            keys = sorted(set(NEED.get(k1, []) + NEED.get(k2, [])))
            clips = [C[k] for k in keys]
            rates, pl = solve(clips, holes)
            blocks, ent = [], {}
            srcn_free = list(range(63, 58, -1)) + list(range(51, 46, -1))
            srcn = {}
            for c in clips:
                c.encode(rates[c.key])
                fr = pl[c.key]
                assert sum(n for _, n in fr) == len(c.brr)
                blocks += sample_blocks(c, fr)
                s = srcn_free.pop(0)
                srcn[c.key] = s
                blocks.append((DIR + 4 * s, struct.pack('<HH', fr[0][0], fr[-1][0])))
            for side, kind in ((0, k1), (1, k2)):
                for key in NEED.get(kind, []):
                    own = {'er_win': OWN_WIN, 'vk_win': OWN_WIN, 'ashura': OWN_ASHURA, 'kick': OWN_KICK}[key]
                    c = C[key]
                    ent[72 + 16 * side + own] = (srcn[key], c.pitch, c.vol, 0xFF, c.prio, c.grp)
            blocks += id_blocks(ent)
            used = [a for c in clips for a, _ in pl[c.key]]
            dirty = any(hs <= a < hs + hn for a in used for hs, hn in holes_c)
            cfgmap[k1 * 5 + k2] = len(packages)
            nm = f'fight_{k1}{k2}'
            pb = pkg_bytes(blocks)
            packages.append((nm, pb, dirty))
            report.append(f'{nm}: mirror={bool(mirror)} holes={[(hex(a), n) for a, n in holes]} dirty={dirty} '
                          f'bytes={len(pb)} ' + ', '.join(f'{c.key} {c.dur:.2f}s @{c.rate} Hz {len(c.brr)} B '
                          f'frags {[(hex(a), n) for a, n in pl[c.key]]} vol {c.vol} ({c.vol_raw:.0f}) lim {getattr(c, "limited", 0)}' for c in clips))
    packages.append(('restore', pkg_bytes(restore), False))
    tinc, tpk, trep = title_part(tree, common, cdir)
    report += trep
    report.append(f'restore: {[(hex(a), len(d)) for a, d in restore]}')
    # the MSU blob: packages 512-aligned
    blob = bytearray()
    offs = {}
    for nm, pb, _ in packages + tpk:
        offs[nm] = SNDE_BASE + len(blob)
        blob += pb
        blob += b'\0' * (-len(blob) % 512)
    assert SNDE_BASE + len(blob) <= SNDE_END
    (OUTD / 'snde.bin').write_bytes(blob)
    (OUTD / 'blocks.json').write_text(json.dumps([[SNDE_BASE, str(OUTD / 'snde.bin')]]) + '\n')
    inc = ['; generated by snde-work/tools/mk_snde.py (USF2 SNDE): usf2 sounds as MSU -> ARAM upload packages',
           f'.DEFINE U2SND_OWN_WIN {OWN_WIN}', f'.DEFINE U2SND_OWN_ASHURA {OWN_ASHURA}',
           f'.DEFINE U2SND_OWN_KICK {OWN_KICK}',
           f'.DEFINE U2SND_RESTORE {offs["restore"]}',
           '; P1 kind * 5 + P2 kind (0 stock, 1 Evil Ryu, 2 V.Ken, 3 Ryu, 4 Ken) -> package ($FF none)',
           'U2SndCfg:', '  .DB ' + ', '.join(f'${v:02X}' for v in cfgmap),
           '; per package: MSU offset (u32), flags (bit 0: it overwrites the COMMON holes)', 'U2SndPkg:']
    for nm, pb, dirty in packages[:-1]:
        inc.append(f'  .DD {offs[nm]}')
    inc.append('U2SndPkgFlag:')
    inc.append('  .DB ' + ', '.join('1' if d else '0' for _, _, d in packages[:-1]))
    inc += [l.format(**offs) for l in tinc]
    (tree / 'data/usf2_snde.inc').write_text('\n'.join(inc) + '\n')
    (W / 'snde_report.txt').write_text('\n'.join(report) + '\n')
    print('\n'.join(report))
    print('blob', len(blob))


# ---------------------------------------------------------------- title / intro (usf2_title.asm, usf2_snde.asm)
# usf2 frames: the harness queue (snde-work/harness/q2.txt, every frame) minus 32 = the title helper's numbering (its
# flashes 1844 / 2127 / 2382 = harness 1876 / 2159 / 2414); movie fields: logos = frame - 852, intro = frame - 1544.
INTRO_FIRST, LOGO_FIRST, HOFF = 1544, 852, 32
WRAM_STAGE = 0x7F0000
WRAM_MAX = 0x5FF0                 # $7F:0000-$5FEF staging (front end: fighter staging / menu buffers, rebuilt on entry)
TRICKLE = 96                      # bytes per movie frame (32 triples)
H1 = (0x618C, 0x90D5 - 0x618C)    # the INTRO set's id 36 sample (srcn 3): usf2's intro has no use for it
H2 = (0xF5D6, 0xFFC0 - 0xF5D6)    # above the INTRO set
FLASH = (0x32E5, 0x618C - 0x32E5) # INTRO id 32 (srcn 2), free after the last flash (field 838 + 1.84 s)
ID17 = (0xD16A, 0xF5D6 - 0xD16A)  # INTRO id 17 (srcn 6), free once id 18 (same group 4) cut it at field 1362


def title_part(tree, common, cdir):
    intro = bytearray(0x10000)
    iblocks = []
    for k in range(11):
        for a, d in parse((tree / f'data/native_intro_pkg_{k:02d}.bin').read_bytes()):
            intro[a:a + len(d)] = d
            iblocks.append((a, d))
    idir = [struct.unpack_from('<HH', intro, DIR + 4 * k) for k in range(8)]
    assert idir[3][0] == H1[0] and idir[4][0] == H1[0] + H1[1] and idir[2][0] == FLASH[0] and idir[6][0] == ID17[0]
    assert sample_end(intro, idir[6][0]) <= H2[0] and sample_end(intro, idir[3][0]) == H1[0] + H1[1]
    # the stock INTRO package without the id 36 sample (H1)
    blocks = []
    for a, d in iblocks:
        e = a + len(d)
        if a < H1[0] + H1[1] and e > H1[0]:
            if a < H1[0]:
                blocks.append((a, d[:H1[0] - a]))
            if e > H1[0] + H1[1]:
                blocks.append((H1[0] + H1[1], d[H1[0] + H1[1] - a:]))
        else:
            blocks.append((a, d))
    ref = (intro[0x0D90 + 32], brr.decode(bytes(intro[idir[2][0]:sample_end(intro, idir[2][0])])), 'C2')
    # the port's COMMON samples for the stock sounds of the 0x8004 scene (as they sound in a fight)
    class Copy:
        def __init__(self, key, uid, cid, grp):
            s_ = common[ID_SRCN + cid]
            st = cdir[s_][0]
            self.key, self.uid, self.grp, self.prio = key, uid, grp, 5
            self.brr = bytes(common[st:sample_end(common, st)])
            self.pitch = common[0x0C90 + cid] | common[0x0D10 + cid] << 8
            dec = brr.decode(self.brr)
            lvl = rms(wav_mono(uid)[0]) / rms(wav_mono('C2')[0])
            raw = ref[0] * lvl * rms(ref[1]) / rms(dec) / VOL_CAL
            self.vol_raw, self.vol = raw, max(1, min(127, int(round(raw))))
            self.rate = self.pitch * 32000 / 4096
            self.dur = len(dec) / self.rate
    cp = {'wl': Copy('wl', '46', 4, 16), 'wm': Copy('wm', '47', 5, 17), 'gd': Copy('gd', '58', 20, 18),
          'ld': Copy('ld', '51', 15, 19), 'h9': Copy('h9', '4B', 9, 20)}
    def clip(key, uid, grp, base=16000):
        c = Clip(key, uid, base, 5, grp, ref)
        return c
    new = {'23b': clip('23b', '23B', 12), '18f': clip('18f', '18F', 13), '185': clip('185', '185', 14),
           'df': clip('df', 'DF', 15), 'dc': clip('dc', 'DC', 21)}
    # layout: H2 = guard, landing, whiff M; H1 = whiff L, [free], 0x8006 set (23B, 18F, 185, hit 9) at its end.
    # DC = part A in FLASH (trickled from field 950) + part B = H1's end (trickled once the 0x8006 sounds are over,
    # field 1136); DF -> ID17 (trickled from field 1364).
    h2 = [cp['gd'], cp['ld'], cp['wm']]
    assert sum(len(c.brr) for c in h2) <= H2[1]
    best = None
    r6 = next(r6 for r6 in range(16000, 4000, -100)
              if len(cp['wl'].brr) + sum(new[k].nbytes(r6) for k in ('23b', '18f', '185')) + len(cp['h9'].brr) <= H1[1])
    for r in range(16000, 4000, -100):
        ndc = new['dc'].nbytes(r)
        a_ = min(ndc - 9, FLASH[1] // 9 * 9)
        b_ = ndc - a_
        ndf = new['df'].nbytes(r)
        over = b_                             # part B = H1's end: all of it trickled once the 0x8006 set is over
        if b_ <= H1[1] and a_ + over + ndf <= WRAM_MAX and ndf <= ID17[1]:
            best = (r, r6, a_, b_, 0, over)
            break
    r, r6, a_, b_, free, over = best
    for k in ('23b', '18f', '185'):
        new[k].encode(r6)
    new['dc'].encode(r)
    new['df'].encode(r)
    assert len(new['dc'].brr) == a_ + b_
    pos = H1[0]
    place_ = {}
    place_['wl'] = pos
    pos += len(cp['wl'].brr)
    tail = [new['23b'], new['18f'], new['185'], cp['h9']]
    pos = H1[0] + H1[1] - sum(len(c.brr) for c in tail)
    for c in tail:
        place_[c.key] = pos
        pos += len(c.brr)
    pos = H2[0]
    for c in h2:
        place_[c.key] = pos
        pos += len(c.brr)
    dc_a = FLASH[0]
    dc_b = H1[0] + H1[1] - b_
    place_['df'] = ID17[0]
    for c in [cp['wl'], cp['wm'], cp['gd'], cp['ld'], cp['h9'], new['23b'], new['18f'], new['185']]:
        blocks.append((place_[c.key], c.brr))
    # DC: split, part A END + LOOP, B END; B's first (free) bytes go with the set
    dcb = bytearray(new['dc'].brr)
    dcb[a_ - 9] |= 0x03
    dcb[-9] = (dcb[-9] & ~0x02) | 0x01
    partA, partB = bytes(dcb[:a_]), bytes(dcb[a_:])
    gapB = b_ - over                          # part B's bytes in the free gap
    if gapB:
        blocks.append((dc_b, partB[:gapB]))
    # DIR + ids: srcn 40.., ids 72..
    order = ['wl', 'wm', 'gd', 'ld', 'h9', '23b', '18f', '185', 'df', 'dc']
    obj = dict(cp, **new)
    ids, dirb, ent = {}, bytearray(), {}
    for i, k in enumerate(order):
        c = obj[k]
        srcn = 40 + i
        st = dc_a if k == 'dc' else place_[k]
        lp = dc_b if k == 'dc' else st
        dirb += struct.pack('<HH', st, lp)
        ids[k] = 72 + i
        ent[72 + i] = (srcn, c.pitch, c.vol, 0xFF, 5, c.grp)
    blocks.append((DIR + 4 * 40, bytes(dirb)))
    blocks += id_blocks(ent)
    # the WRAM staging blob: DC part A, DC part B (the trickled tail), DF
    stage = partA + partB[gapB:] + new['df'].brr
    assert len(stage) <= WRAM_MAX
    jobs = [(950, dc_a, 0, len(partA)), (1136, dc_b + gapB, len(partA), over),
            (1364, place_['df'], len(partA) + over, len(new['df'].brr))]
    # each job must be done before its sound plays (sequential, TRICKLE bytes per field)
    t = 0
    for st, aram, wo, n in jobs:
        t = max(t, st) + (n + TRICKLE - 1) // TRICKLE
        need = 1541 if aram == place_['df'] else 1571
        assert t < need - 10, (st, t, need)
    jt = t
    # events: (field, id) from the harness queue (frames - HOFF - INTRO_FIRST)
    H = [(1936, 'wl'), (1962, 'wm'), (1971, 'gd'), (1987, 'ld'), (1988, 'wl'), (1991, 'gd'), (2032, 'gd'),
         (2554, '23b'), (2573, '18f'), (2573, '185'), (2593, 'h9'), (2641, 'h9'), (2653, 'h9'), (2671, 'h9'),
         (2683, 'h9'), (2700, 17), (2938, 18), (3117, 'df'), (3147, 'dc')]
    ev = [(f - HOFF - INTRO_FIRST, k if isinstance(k, int) else ids[k], 0xFF) for f, k in H]
    # the logos movie: 0xCF (the 30th anniversary logo) into the P regions (the DEMO set is in COMMON's region)
    cf = Clip('cf', 'CF', 16000, 5, 15, ref)
    ref_demo = ref
    rcf = 11000
    while cf.nbytes(rcf) > 0xFFC0 - P1_BASE:
        rcf -= 500
    cf.encode(rcf)
    lblocks = [(P1_BASE, cf.brr), (DIR + 4 * 47, struct.pack('<HH', P1_BASE, P1_BASE))]
    lblocks += id_blocks({120: (47, cf.pitch, cf.vol, 0xFF, 5, cf.grp)})
    lev = [(1279 - HOFF - LOGO_FIRST, 120, 0xFF)]
    rep = [f'intro: rate new {r6} Hz, DC {r} Hz ({new["dc"].dur:.2f} s, {len(new["dc"].brr)} B = A {a_} in FLASH '
           f'${dc_a:04X} + B {b_} at ${dc_b:04X} ({gapB} with the set, {over} trickled)), DF {len(new["df"].brr)} B '
           f'-> ${place_["df"]:04X}; WRAM stage {len(stage)} B; trickle jobs {jobs} done by field {jt}',
           'intro samples: ' + ', '.join(f'{k} ${(dc_a if k == "dc" else place_[k]):04X} {len(obj[k].brr)} B '
                                         f'{obj[k].rate:.0f} Hz vol {obj[k].vol} ({obj[k].vol_raw:.0f}) id {ids[k]}'
                                         for k in order),
           f'intro package {sum(len(d) for _, d in blocks)} B in {len(blocks)} blocks',
           f'logo: CF {cf.dur:.2f} s @{rcf} Hz {len(cf.brr)} B vol {cf.vol} ({cf.vol_raw:.0f}) id 120 field {lev[0][0]}',
           'intro events: ' + ' '.join(f'{f}:{i}' for f, i, _ in ev)]
    tpk = [('intro', pkg_bytes(blocks), False), ('istage', bytes(stage), False), ('logo', pkg_bytes(lblocks), False)]
    tinc = ['; title / intro (usf2_title.asm -> usf2_snde.asm)',
            '.DEFINE U2SND_INTRO {intro}', '.DEFINE U2SND_ISTAGE {istage}', f'.DEFINE U2SND_ISTAGE_LEN {len(stage)}',
            '.DEFINE U2SND_LOGO {logo}', f'.DEFINE U2SND_TRICKLE {TRICKLE}', f'.DEFINE U2SND_WRAM ${WRAM_STAGE:06X}',
            f'.DEFINE U2SND_WSTATE ${WRAM_STAGE + WRAM_MAX:06X}',
            '; intro movie sound events: .DW field (fm_ctr), .DB id, pan ($FF centre); $FFFF ends', 'U2IntroSfx:']
    for f, i, pan in ev:
        tinc += [f'  .DW {f}', f'  .DB {i}, ${pan:02X}']
    tinc += ['  .DW $FFFF', 'U2LogoSfx:']
    for f, i, pan in lev:
        tinc += [f'  .DW {f}', f'  .DB {i}, ${pan:02X}']
    tinc += ['  .DW $FFFF', '; trickle jobs (intro movie): .DW first field, ARAM address, WRAM offset, bytes; $FFFF ends',
             'U2Trickle:']
    for st, aram, wo, n in jobs:
        if n:
            tinc.append(f'  .DW {st}, ${aram:04X}, ${wo:04X}, {n}')
    tinc.append('  .DW $FFFF')
    return tinc, tpk, rep


if __name__ == '__main__':
    main()
