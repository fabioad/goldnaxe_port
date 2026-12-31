#!/usr/bin/env python3
"""Motorola 68000 (System 16B main CPU) decoder / disassembler for the port toolchain.

The SSF2T -> SNES port translates PS1 MIPS handlers with src/snesport/xlat/mips2snes.py.  Sega System 16B
games run on a 68000 instead, so this module provides the equivalent starting point for the S16 port:
a standalone 68000 instruction decoder (addressing modes, sizes, branch targets) used by the disassembler
and by future per-routine static translators.  It is pure Python (no dependency on capstone/objdump).

usage:
  python3 -I tools/s16_m68k.py disasm <maincpu.bin> <hex_pc> [count]
  python3 -I tools/s16_m68k.py vectors <maincpu.bin>
"""
import struct
import sys
from dataclasses import dataclass

CC_NAMES = ['T', 'F', 'HI', 'LS', 'CC', 'CS', 'NE', 'EQ', 'VC', 'VS', 'PL', 'MI', 'GE', 'LT', 'GT', 'LE']
CC_ALIAS = {'T': 'T', 'F': 'F', 'HI': 'HI', 'LS': 'LS', 'CC': 'CC', 'HS': 'CC', 'CS': 'CS', 'LO': 'CS',
            'NE': 'NE', 'EQ': 'EQ', 'VC': 'VC', 'VS': 'VS', 'PL': 'PL', 'MI': 'MI', 'GE': 'GE', 'LT': 'LT',
            'GT': 'GT', 'LE': 'LE'}
SIZE_NAMES = {0: 'B', 1: 'W', 2: 'L'}


@dataclass
class Inst:
    pc: int
    length: int
    mnemonic: str
    operands: str
    words: tuple

    def text(self):
        return f'{self.pc:06x}: {self.mnemonic.lower():8s} {self.operands}'.rstrip()


def s8(v):
    return v - 256 if v & 0x80 else v


def s16(v):
    return v - 65536 if v & 0x8000 else v


def s32(v):
    return v - 0x100000000 if v & 0x80000000 else v


class Decoder:
    def __init__(self, rom):
        self.rom = rom

    def word(self, pc):
        if pc < 0 or pc + 2 > len(self.rom):
            raise ValueError('PC out of ROM')
        return struct.unpack_from('>H', self.rom, pc)[0]

    def long(self, pc):
        return (self.word(pc) << 16) | self.word(pc + 2)

    # ---- effective address: returns (text, extra_bytes_consumed)
    def ea(self, mode, reg, size, pc, imm_is_addr=False):
        if mode == 0:
            return f'd{reg}', 0
        if mode == 1:
            return f'a{reg}', 0
        if mode == 2:
            return f'(a{reg})', 0
        if mode == 3:
            return f'(a{reg})+', 0
        if mode == 4:
            return f'-(a{reg})', 0
        if mode == 5:
            d = s16(self.word(pc))
            return f'{d}(a{reg})', 2
        if mode == 6:
            ext = self.word(pc)
            da = (ext >> 12) & 0xF
            idx = ((ext >> 15) & 1, (ext >> 12) & 7, (ext >> 11) & 1, ext & 0xFF)
            if da & 8:
                base = f'a{da & 7}'
            else:
                base = f'd{da & 7}'
            if idx[2]:
                xs = 'l' if idx[0] else 'w'
                ireg = f'a{idx[1]}.{xs}' if idx[1] & 8 else f'd{idx[1]}.{xs}'
            else:
                ireg = f'a{idx[0] if False else (ext >> 15) & 1}.w'
            disp = s8(ext & 0xFF)
            if (ext >> 15) & 1:
                base = f'a{da & 7}'
            else:
                base = f'd{da & 7}'
            # correct brief extension: bit15 D/A, bits14-12 reg, bit11 W/L, bits7-0 disp
            da_bit = (ext >> 15) & 1
            ireg_num = (ext >> 12) & 7
            wl = (ext >> 11) & 1
            breg = f'a{ireg_num}' if da_bit else f'd{ireg_num}'
            bsize = 'l' if wl else 'w'
            base_reg = f'a{da & 7}' if (da & 8) else f'd{da & 7}'
            return f'{disp}({base_reg},{breg}.{bsize})', 2
        if mode == 7:
            if reg == 0:
                a = s16(self.word(pc))
                return f'(${a & 0xFFFF:04x}).w', 2
            if reg == 1:
                a = self.long(pc)
                return f'(${a:08x}).l', 4
            if reg == 2:
                d = s16(self.word(pc))
                return f'(${pc + 2 + d:06x}).l(pc)', 2
            if reg == 3:
                ext = self.word(pc)
                da_bit = (ext >> 15) & 1
                regn = (ext >> 12) & 7
                wl = (ext >> 11) & 1
                d = s8(ext & 0xFF)
                breg = f'a{regn}' if da_bit else f'd{regn}'
                return f'(${pc + 2 + d:06x})(pc,{breg}.{"l" if wl else "w"})', 2
            if reg == 4:
                if imm_is_addr:
                    if size == 2:
                        v = self.long(pc); n = 4
                        return f'#${v:08x}', n
                    v = self.word(pc); n = 2
                    return f'#${v:04x}', n
                if size == 0:
                    v = self.word(pc) & 0xFF
                    return f'#${v:02x}', 2
                if size == 1:
                    v = self.word(pc)
                    return f'#${v:04x}', 2
                v = self.long(pc)
                return f'#${v:08x}', 4
        raise ValueError(f'bad EA {mode}/{reg}')

    def decode(self, pc):
        w = self.word(pc)
        p = pc + 2
        op = (w >> 12) & 0xF

        # MOVE / MOVEA: op 1/2/3
        if op in (1, 2, 3):
            size = {1: 0, 3: 1, 2: 2}[op]
            src_mode = (w >> 3) & 7; src_reg = w & 7
            dst_mode = (w >> 6) & 7; dst_reg = (w >> 9) & 7
            s, n = self.ea(src_mode, src_reg, size, p)
            p += n
            d, n2 = self.ea(dst_mode, dst_reg, size, p)
            p += n2
            mn = ('movea' if dst_mode == 1 else 'move') + '.'
            return Inst(pc, p - pc, mn + SIZE_NAMES[size], f'{s}, {d}', (w,))

        if op == 0:
            grp = (w >> 8) & 0xF
            if grp == 0x0:  # immediate to CCR/SR / bit ops
                if w == 0x003C or w == 0x007C:
                    imm = self.word(p); p += 2
                    return Inst(pc, p - pc, 'ori' + ('c' if w == 0x003C else 's'), f'#${imm:04x}, {("ccr" if w == 0x003C else "sr")}', (w,))
                if (w & 0xFF00) == 0x0000:
                    # bit manipulation with static bit number
                    bitop = (w >> 6) & 3
                    mn = ['btst', 'bchg', 'bclr', 'bset'][bitop]
                    mode = (w >> 3) & 7; reg = w & 7
                    imm = self.word(p); p += 2
                    ea, n = self.ea(mode, reg, 0 if bitop == 0 else 0, p); p += n
                    return Inst(pc, p - pc, mn, f'#{imm & 0xFF}, {ea}', (w,))
                if (w & 0xFFC0) == 0x0000 or (w & 0xFFF8) == 0x0008:
                    pass
            if (w & 0xFF00) in (0x0200, 0x0400, 0x0600, 0x0A00, 0x0C00):
                grp2 = (w >> 9) & 7
                # 0000 0010 ANDI, 0000 0100 SUBI, 0000 0110 ADDI, 0000 1010 EORI, 0000 1100 CMPI
                mn = {0x0200: 'andi', 0x0400: 'subi', 0x0600: 'addi', 0x0A00: 'eori', 0x0C00: 'cmpi'}.get(w & 0xFF00)
            # generic immediate ALU: forms 0000 xxx0 ss mmm rrr (ORI/ANDI/SUBI/ADDI/EORI/CMPI)
            if grp in (0x0, 0x2, 0x4, 0x6, 0xA, 0xC) and (w & 0x0100) == 0 and ((w >> 6) & 3) != 3:
                pass
            # Decode standard ORI/ANDI/SUBI/ADDI/EORI/CMPI: bits 11-8 = opcode
            hi = w & 0xFF00
            immops = {0x0000: 'ori', 0x0200: 'andi', 0x0400: 'subi', 0x0600: 'addi', 0x0A00: 'eori', 0x0C00: 'cmpi'}
            if hi in immops and ((w >> 6) & 3) != 3:
                size = (w >> 6) & 3
                mode = (w >> 3) & 7; reg = w & 7
                if hi == 0x0000 and size == 0 and mode == 7 and reg in (4,):
                    pass
                imm, n0 = self.ea(7, 4, size, p)
                p += n0
                ea, n = self.ea(mode, reg, size, p); p += n
                if size == 3:
                    return Inst(pc, p - pc, 'invalid', '', (w,))
                return Inst(pc, p - pc, immops[hi] + SIZE_NAMES[size], f'{imm}, {ea}', (w,))
            # MOVEP / bit ops with register bit number: 0000 rrr 1 xx mmm rrr
            if (w & 0x0100) and ((w >> 6) & 3) == 1 and ((w >> 8) & 1) == 0:
                pass
            if (w & 0x0000) == 0 and (w & 0xF100) == 0x0100:
                dr = (w >> 9) & 7; mode = (w >> 3) & 7; reg = w & 7
                ea, n = self.ea(mode, reg, 2, p); p += n
                return Inst(pc, p - pc, 'movep', f'd{dr}, {ea}', (w,))
            # Static bit ops: 0000 1000 tt mmm rrr
            if (w & 0xFF00) == 0x0800:
                bitop = (w >> 6) & 3
                mn = ['btst', 'bchg', 'bclr', 'bset'][bitop]
                bitnum = self.word(p); p += 2
                mode = (w >> 3) & 7; reg = w & 7
                ea, n = self.ea(mode, reg, 0, p); p += n
                return Inst(pc, p - pc, mn, f'#{bitnum & 0xFF}, {ea}', (w,))
            if (w & 0xFF00) == 0x0000 and (w & 0x00C0) == 0x00C0:
                pass
            if (w & 0xFFC0) == 0x00C0:  # dynamic bit ops on Dn? actually 0000 rrr 1 00 mmm rrr
                pass
            if (w & 0xF1C0) == 0x0100 and ((w >> 8) & 1) == 1:  # MOVEP Dn,(d16,An)/(d16,An),Dn
                dr = (w >> 9) & 7; mode = (w >> 3) & 7; reg = w & 7
                d = s16(self.word(p)); p += 2
                if mode == 4:  # 100: MOVEP Dn,(d16,An)
                    return Inst(pc, p - pc, 'movep', f'd{dr}, {d}(a{reg})', (w,))
                if mode == 5:
                    return Inst(pc, p - pc, 'movep', f'{d}(a{reg}), d{dr}', (w,))
            if (w & 0xF1C0) == 0x0100 and ((w >> 8) & 1) == 1:
                pass
            # Dynamic bit ops: 0000 rrr 1 tt mmm rrr
            if (w & 0x0100) and ((w >> 6) & 3) <= 3 and ((w >> 8) & 1) == 0:
                pass
            if (w & 0x0000) == 0 and (w & 0xF000) == 0 and (w & 0x0100):
                # 0000 rrr 1 tt mmm rrr  (bit ops with Dn)
                dr = (w >> 9) & 7
                bitop = (w >> 6) & 3
                mn = ['btst', 'bchg', 'bclr', 'bset'][bitop]
                mode = (w >> 3) & 7; reg = w & 7
                ea, n = self.ea(mode, reg, 0, p); p += n
                return Inst(pc, p - pc, mn, f'd{dr}, {ea}', (w,))
            if (w & 0xFFF8) == 0x0040:  # move to/from SR? not common
                pass
            return Inst(pc, 2, 'unknown0000', f'${w:04x}', (w,))

        if op == 4:
            if (w & 0xFFC0) == 0x46C0:  # MOVE to SR
                mode = (w >> 3) & 7; reg = w & 7
                ea, n = self.ea(mode, reg, 1, p); p += n
                return Inst(pc, p - pc, 'move.w', f'{ea}, sr', (w,))
            if (w & 0xFFC0) == 0x40C0:  # move sr / from sr
                mode = (w >> 3) & 7; reg = w & 7
                ea, n = self.ea(mode, reg, 1, p); p += n
                if (w >> 11) & 1:
                    return Inst(pc, p - pc, 'move.w', f'sr, {ea}', (w,))
                return Inst(pc, p - pc, 'move.w', f'{ea}, sr', (w,))
            if (w & 0xFFC0) == 0x44C0:
                mode = (w >> 3) & 7; reg = w & 7
                ea, n = self.ea(mode, reg, 2, p); p += n
                if (w >> 11) & 1:
                    return Inst(pc, p - pc, 'move.l', f'{ea}, msp' if False else f'{ea}, usp', (w,))
                return Inst(pc, p - pc, 'move.l', f'usp, {ea}', (w,))
            if (w & 0xF1C0) == 0x41C0:  # LEA
                mode = (w >> 3) & 7; reg = w & 7; an = (w >> 9) & 7
                ea, n = self.ea(mode, reg, 2, p); p += n
                return Inst(pc, p - pc, 'lea', f'{ea}, a{an}', (w,))
            if (w & 0xF1C0) == 0x4180:  # CHK
                mode = (w >> 3) & 7; reg = w & 7; dn = (w >> 9) & 7
                ea, n = self.ea(mode, reg, 1, p); p += n
                return Inst(pc, p - pc, 'chk.w', f'{ea}, d{dn}', (w,))
            if (w & 0xFFF8) == 0x4840:
                return Inst(pc, 2, 'swap', f'd{w & 7}', (w,))
            if (w & 0xFFC0) == 0x4840:  # PEA
                mode = (w >> 3) & 7; reg = w & 7
                ea, n = self.ea(mode, reg, 2, p); p += n
                return Inst(pc, p - pc, 'pea', f'{ea}', (w,))
            if (w & 0xFFF8) == 0x4880:
                return Inst(pc, 2, 'ext.w', f'd{w & 7}', (w,))
            if (w & 0xFFF8) == 0x48C0:
                return Inst(pc, 2, 'ext.l', f'd{w & 7}', (w,))
            if (w & 0xFB80) == 0x4880:  # MOVEM
                dr = (w >> 10) & 1  # 0=reg->mem, 1=mem->reg
                size = 2 if ((w >> 6) & 1) else 1
                mode = (w >> 3) & 7; reg = w & 7
                mask = self.word(p); p += 2
                regs = self._movem_regs(mask, dr, size)
                ea, n = self.ea(mode, reg, size, p); p += n
                if dr:
                    return Inst(pc, p - pc, 'movem.' + SIZE_NAMES[size], f'{ea}, {regs}', (w,))
                return Inst(pc, p - pc, 'movem.' + SIZE_NAMES[size], f'{regs}, {ea}', (w,))
            if (w & 0xFF00) == 0x4E00:
                if (w & 0xFFF8) == 0x4E50:  # LINK
                    an = w & 7; d = s16(self.word(p)); p += 2
                    return Inst(pc, p - pc, 'link', f'a{an}, #{d}', (w,))
                if (w & 0xFFF8) == 0x4E58:
                    return Inst(pc, 2, 'unlk', f'a{w & 7}', (w,))
                if w == 0x4E71: return Inst(pc, 2, 'nop', '', (w,))
                if w == 0x4E70: return Inst(pc, 2, 'reset', '', (w,))
                if w == 0x4E73: return Inst(pc, 2, 'rte', '', (w,))
                if w == 0x4E75: return Inst(pc, 2, 'rts', '', (w,))
                if w == 0x4E76: return Inst(pc, 2, 'trapv', '', (w,))
                if w == 0x4E77: return Inst(pc, 2, 'rtr', '', (w,))
                if (w & 0xFFF0) == 0x4E40:
                    return Inst(pc, 2, 'trap', f'#{w & 0xF}', (w,))
                if w == 0x4E72:
                    imm = self.word(p); p += 2
                    return Inst(pc, p - pc, 'stop', f'#${imm:04x}', (w,))
                if (w & 0xFFC0) == 0x4E80:  # JSR
                    mode = (w >> 3) & 7; reg = w & 7
                    ea, n = self.ea(mode, reg, 2, p); p += n
                    return Inst(pc, p - pc, 'jsr', ea, (w,))
                if (w & 0xFFC0) == 0x4EC0:  # JMP
                    mode = (w >> 3) & 7; reg = w & 7
                    ea, n = self.ea(mode, reg, 2, p); p += n
                    return Inst(pc, p - pc, 'jmp', ea, (w,))
            if (w & 0xFFC0) == 0x4AC0:  # TAS
                mode = (w >> 3) & 7; reg = w & 7
                ea, n = self.ea(mode, reg, 0, p); p += n
                return Inst(pc, p - pc, 'tas', ea, (w,))
            if w == 0x4AFC:
                return Inst(pc, 2, 'illegal', '', (w,))
            grp = (w >> 8) & 0xFF
            mnmap = {0x40: 'negx', 0x42: 'clr', 0x44: 'neg', 0x46: 'not', 0x4A: 'tst'}
            hi = w & 0xFF00 >> 0
            base = (w >> 6) & 0xFF
            if (w & 0xFF00) in (0x4000, 0x4200, 0x4400, 0x4600, 0x4A00):
                mn = {0x4000: 'negx', 0x4200: 'clr', 0x4400: 'neg', 0x4600: 'not', 0x4A00: 'tst'}[w & 0xFF00]
                size = (w >> 6) & 3
                if size < 3:
                    mode = (w >> 3) & 7; reg = w & 7
                    ea, n = self.ea(mode, reg, size, p); p += n
                    if mn == 'tst' and size == 0 and mode == 7 and reg == 4:
                        pass
                    return Inst(pc, p - pc, mn + SIZE_NAMES[size], ea, (w,))
            if (w & 0xFF00) == 0x4E00:
                pass
            if (w & 0xFF00) == 0x4A00 and ((w >> 6) & 3) == 3:
                if (w & 0xFFF8) == 0x4A40: return Inst(pc, 2, 'tst', f'a{w & 7}', (w,))
                if (w & 0xFFF8) == 0x4A48: return Inst(pc, 2, 'tst', f'a{w & 7}', (w,))
            if (w & 0xFFF8) == 0x4E60: return Inst(pc, 2, 'move', f'a{w & 7}, usp', (w,))
            if (w & 0xFFF8) == 0x4E68: return Inst(pc, 2, 'move', f'usp, a{w & 7}', (w,))
            return Inst(pc, 2, 'unknown4', f'${w:04x}', (w,))

        if op == 5:
            if (w & 0xF0F8) == 0x50C8:  # DBcc
                cc = CC_NAMES[(w >> 8) & 0xF]; dn = w & 7
                disp = s16(self.word(p)); p += 2
                tgt = p + disp
                return Inst(pc, p - pc, f'db{cc.lower()}', f'd{dn}, ${tgt:06x}', (w,))
            if (w & 0xF0C0) == 0x50C0:  # Scc
                cc = CC_NAMES[(w >> 8) & 0xF]
                mode = (w >> 3) & 7; reg = w & 7
                ea, n = self.ea(mode, reg, 0, p); p += n
                return Inst(pc, p - pc, f's{cc.lower()}', ea, (w,))
            size = (w >> 6) & 3
            val = (w >> 9) & 7
            if val == 0: val = 8
            mn = 'addq' if ((w >> 8) & 1) == 0 else 'subq'
            mode = (w >> 3) & 7; reg = w & 7
            if size == 3:
                return Inst(pc, 2, 'invalid', f'${w:04x}', (w,))
            ea, n = self.ea(mode, reg, size, p); p += n
            return Inst(pc, p - pc, mn + SIZE_NAMES[size], f'#{val}, {ea}', (w,))

        if op == 6:
            cond = (w >> 8) & 0xF
            disp8 = w & 0xFF
            if disp8 == 0:
                disp = s16(self.word(p)); p += 2
            else:
                disp = s8(disp8)
            if cond == 0:
                mn = 'bra'
            elif cond == 1:
                mn = 'bsr'
            else:
                mn = 'b' + CC_NAMES[cond].lower()
            tgt = p + disp
            return Inst(pc, p - pc, mn, f'${tgt:06x}', (w,))

        if op == 7:
            dn = (w >> 9) & 7
            imm = s8(w & 0xFF)
            return Inst(pc, 2, 'moveq', f'#{imm}, d{dn}', (w,))

        if op == 8:
            if (w & 0x01C0) == 0x01C0:  # DIVU/DIVS
                s = 'divs' if (w >> 8) & 1 else 'divu'
                dn = (w >> 9) & 7
                mode = (w >> 3) & 7; reg = w & 7
                ea, n = self.ea(mode, reg, 1, p); p += n
                return Inst(pc, p - pc, s, f'{ea}, d{dn}', (w,))
            s = 'muls' if (w >> 8) & 1 else 'mulu'
            dn = (w >> 9) & 7
            mode = (w >> 3) & 7; reg = w & 7
            ea, n = self.ea(mode, reg, 1, p); p += n
            return Inst(pc, p - pc, s, f'{ea}, d{dn}', (w,))

        if op in (9, 0xB, 0xC, 0xD):
            # ADD/SUB/CMP/AND/OR (op 9: SUB/SUBX, B: CMP/EOR, C: AND/ANDX/MUL/DIV/EXG, D: ADD/ADDX)
            # destination is EA for opmode 0..2 (Dn = EA op Dn?), handle common formats
            opmode = (w >> 6) & 7
            dn = (w >> 9) & 7
            mode = (w >> 3) & 7; reg = w & 7
            if op == 0xD and (w & 0x01F0) == 0x0100:  # ADDX
                src = f'd{reg}' if mode == 0 else f'-(a{reg})'
                dst = f'd{dn}' if mode == 0 else f'-(a{dn})'
                size = (w >> 6) & 3
                return Inst(pc, 2, 'addx' + SIZE_NAMES.get(size, '?'), f'{src}, {dst}', (w,))
            if op == 9 and (w & 0x01F0) == 0x0100:  # SUBX
                src = f'd{reg}' if mode == 0 else f'-(a{reg})'
                dst = f'd{dn}' if mode == 0 else f'-(a{dn})'
                size = (w >> 6) & 3
                return Inst(pc, 2, 'subx' + SIZE_NAMES.get(size, '?'), f'{src}, {dst}', (w,))
            if op == 0xC and (w & 0x01F0) == 0x0100:  # EXG
                if mode == 0:
                    return Inst(pc, 2, 'exg', f'd{dn}, d{reg}', (w,))
                if mode == 1:
                    return Inst(pc, 2, 'exg', f'a{dn}, a{reg}', (w,))
                return Inst(pc, 2, 'exg', f'd{dn}, a{reg}', (w,))
            if op in (0x8, 0xC) and opmode in (3, 7):  # DIV/MUL
                if op == 0xC:
                    s = 'divs' if opmode == 7 else 'divu'
                else:
                    s = 'muls' if opmode == 7 else 'mulu'
                # Actually MULU/MULS is opcode C0C0..C1C0: opmode 3/7 with op C
                dn = (w >> 9) & 7
                ea, n = self.ea(mode, reg, 1, p); p += n
                return Inst(pc, p - pc, s, f'{ea}, d{dn}', (w,))
            if op in (9, 0xB, 0xC, 0xD):
                sizebits = (opmode & 3)
                if sizebits == 3:  # ADDA/SUBA/CMPA/ANDA/ORCA? word/long address ops
                    size = 2 if (opmode & 4) else 1
                    an = (w >> 9) & 7
                    if op == 9:
                        # SUBA / SUBX
                        ea, n = self.ea(mode, reg, size, p); p += n
                        return Inst(pc, p - pc, 'suba.' + SIZE_NAMES[size], f'{ea}, a{an}', (w,))
                    if op == 0xD:
                        ea, n = self.ea(mode, reg, size, p); p += n
                        return Inst(pc, p - pc, 'adda.' + SIZE_NAMES[size], f'{ea}, a{an}', (w,))
                    if op == 0xB:
                        ea, n = self.ea(mode, reg, size, p); p += n
                        return Inst(pc, p - pc, 'cmpa.' + SIZE_NAMES[size], f'{ea}, a{an}', (w,))
                    ea, n = self.ea(mode, reg, size, p); p += n
                    return Inst(pc, p - pc, 'alu', f'{ea}, a{an}', (w,))
                size = sizebits
                if opmode in (0, 1, 2):  # <ea> op Dn -> Dn
                    mn = {9: 'sub', 0xB: 'cmp', 0xC: 'and', 0xD: 'add'}[op]
                    ea, n = self.ea(mode, reg, size, 2, False); p += n
                    return Inst(pc, p - pc, mn + SIZE_NAMES[size], f'{ea}, d{dn}', (w,))
                else:  # opmode 4,5,6: Dn op <ea> -> <ea>
                    mn = {9: 'sub', 0xB: 'eor', 0xC: 'and', 0xD: 'add'}[op]
                    ea, n = self.ea(mode, reg, size, p); p += n
                    return Inst(pc, p - pc, mn + SIZE_NAMES[size], f'd{dn}, {ea}', (w,))
        if op == 0xE:
            # shifts / rotates
            count_reg = ((w >> 5) & 1) == 0
            dr = (w >> 9) & 1  # 0=right,1=left
            size = (w >> 6) & 3
            kind = (w >> 3) & 3
            names = {0: 'as', 1: 'ls', 2: 'rox', 3: 'ro'}
            mn = names[kind] + ('l' if dr else 'r')
            dn = w & 7
            if size == 3:
                mode = (w >> 3) & 7; reg = w & 7
                if count_reg:
                    # memory shift by 1
                    ea, n = self.ea(mode, reg, 1, p); p += n
                    return Inst(pc, p - pc, mn, f'{ea}', (w,))
                return Inst(pc, 2, 'unknownE', f'${w:04x}', (w,))
            cnt = ((w >> 9) & 7) if ((w >> 5) & 1) else ((w >> 9) & 7)
            if ((w >> 5) & 1) == 0:
                if cnt == 0: cnt = 8
                return Inst(pc, 2, mn + SIZE_NAMES[size], f'#{cnt}, d{dn}', (w,))
            return Inst(pc, 2, mn + SIZE_NAMES[size], f'd{cnt}, d{dn}', (w,))
        return Inst(pc, 2, f'unknown{op:x}', f'${w:04x}', (w,))

    @staticmethod
    def _movem_regs(mask, dr, size):
        regs = []
        if dr:  # memory to register: bit0 = a7.. etc? (predecrement reversed)
            names = [f'a{i}' for i in range(7, -1, -1)] + [f'd{i}' for i in range(7, -1, -1)]
            if size == 1:
                names = [f'a{i}' for i in range(7, -1, -1)] + [f'd{i}' for i in range(7, -1, -1)]
        if not dr:
            names = [f'd{i}' for i in range(8)] + [f'a{i}' for i in range(8)]
        else:
            names = [f'a{i}' for i in range(8)] + [f'd{i}' for i in range(8)]
        out = [names[i] for i in range(16) if mask & (1 << i)]
        # compress d0-d7 / a0-a7 ranges
        return '/'.join(out)


def disassemble(rom, pc, count=20):
    d = Decoder(rom)
    out = []
    for _ in range(count):
        if pc + 2 > len(rom):
            break
        try:
            ins = d.decode(pc)
        except Exception as e:
            out.append(f'{pc:06x}: <decode error {e}>')
            break
        out.append(ins.text())
        pc += max(ins.length, 2)
    return '\n'.join(out)


def main(argv):
    if len(argv) < 3:
        print(__doc__); return 2
    cmd, path = argv[1], argv[2]
    rom = open(path, 'rb').read()
    if cmd == 'disasm':
        pc = int(argv[3], 16) if len(argv) > 3 else 0x400
        n = int(argv[4]) if len(argv) > 4 else 30
        print(disassemble(rom, pc, n))
    elif cmd == 'vectors':
        d = Decoder(rom)
        print(f'initial SP = ${d.long(0):08x}   initial PC = ${d.long(4):08x}')
        for i in range(2, 16):
            print(f'vector {i:2d}: ${d.long(i * 4):08x}')
    else:
        print(__doc__); return 2
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv))
