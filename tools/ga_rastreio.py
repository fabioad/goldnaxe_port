#!/usr/bin/env python3
"""Descida recursiva do programa 68000: separa codigo de dados."""
import struct,collections,json,re
import sys, os, glob
import capstone
from capstone import m68k as M
from s16_romset import load_set
CAP=os.environ.get('GA_CAP','capturas')      # saida de ga_captura.lua
r=bytes(load_set()[1]['maincpu'])
w=lambda a:struct.unpack_from('>H',r,a)[0]
sw=lambda a:struct.unpack_from('>h',r,a)[0]
l=lambda a:struct.unpack_from('>I',r,a)[0]
md=capstone.Cs(capstone.CS_ARCH_M68K,capstone.CS_MODE_BIG_ENDIAN|capstone.CS_MODE_M68K_000)
LIM=0x40000
indir=[]; code={}; funcs=set(); tabs={}; handlers=set(); xref=collections.defaultdict(set)
def ins(a):
    g=next(md.disasm(r[a:a+10],a,1),None)
    return g
def okptr(v): return 0x400<=v<LIM and not v&1 and w(v) not in(0,0xffff)
def table(t):
    n=0;o=[]
    while n<64 and okptr(l(t+4*n)):
        o.append(l(t+4*n)); n+=1
        if t+4*n in tabs: break
    return o
work=[]
def eh_script(a,NQ=1177):
    if a&1 or a+14>len(r): return False
    n=w(a)
    if not 1<=n<=40 or a+2+12*n>len(r): return False
    for i in range(n):
        p=a+2+12*i
        if r[p]==0 or r[p+1]>3 or abs(sw(p+2))>200 or abs(sw(p+4))>260 or not w(p+10)<NQ: return False
    return True
script_ptr=set()
def push(a,f=False):
    if eh_script(a):
        script_ptr.add(a); return
    if f: funcs.add(a)
    if a not in code: work.append(a)
def run():
    while work:
        a=work.pop()
        last={} # reg-> lea addr
        hist=[]
        while a not in code and a<LIM:
            i=ins(a)
            if i is None or i.mnemonic.startswith('dc'): break
            code[a]=i.size; op=w(a); m=i.mnemonic
            hist.append((a,op))
            nxt=a+i.size
            # lea pc/abs -> An
            if op&0xf1ff==0x41fa: last[(op>>9)&7]=a+2+sw(a+2)
            elif op&0xf1ff==0x41f9: last[(op>>9)&7]=l(a+2)
            # move.l A0,(2,A6) : handler
            if op&0xf1f8==0x2148 and w(a+2)==2 and (op&7) in last and okptr(last[op&7]): handlers.add(last[op&7]); push(last[op&7],True)
            if op&0xf1ff==0x217c and w(a+6)==2 and okptr(l(a+2)): handlers.add(l(a+2)); push(l(a+2),True)
            # movea.l (A0,Dn.w),A0 seguido de jmp/jsr (A0)
            if op&0xf1f8==0x2070 and w(nxt)in(0x4ed0,0x4e90,0x4a88):
                b=op&7
                if b in last:
                    t=last[b]; o=table(t); tabs[t]=o
                    for v in o: push(v,True); xref[v].add(a)
            if op in(0x4ed0,0x4e90) and not any(h[1]&0xf1f8==0x2070 for h in hist[-3:]): indir.append(a)
            t=None
            if op&0xff00==0x6100: t=a+2+(sw(a+2) if op&0xff==0 else struct.unpack('b',bytes([op&0xff]))[0]); push(t,True); xref[t].add(a)
            elif op==0x4eb9: t=l(a+2); (t<LIM) and push(t,True); xref[t].add(a)
            elif op==0x4eba: t=a+2+sw(a+2); push(t,True); xref[t].add(a)
            elif op==0x4ef9:
                t=l(a+2); (t<LIM) and push(t,True); xref[t].add(a); break
            elif op==0x4879: t=l(a+2); (0x400<=t<LIM) and push(t,True)
            elif op==0x4efa: push(a+2+sw(a+2)); break
            elif op&0xff00==0x6000: push(a+2+(sw(a+2) if op&0xff==0 else struct.unpack('b',bytes([op&0xff]))[0])); break
            elif op>>12==6: push(a+2+(sw(a+2) if op&0xff==0 else struct.unpack('b',bytes([op&0xff]))[0]))
            elif op&0xf0f8==0x50c8: push(a+2+sw(a+2))
            elif op in(0x4e75,0x4e73,0x4e77) or op&0xffc0==0x4ec0: break
            a=nxt
seeds=[0x400,0x404,0x408,0xcea,0x7e2,0x64c,0x34d40]
for _t in (0xcc7e,0xcc96,0xccae):
    seeds+=[l(_t+4*_i) for _i in range(6)]
seeds+=[0x370b8,0x5978,0x764,0x22,]
seeds.pop()
seeds+=[0xe880,0xf4cc,0x1007a,0x1213e,0x12d8a,0x2b130,0x2d306,0x32bce,0x33c18]
# magias: uma rotina por nivel para cada personagem (Ax, Tyris, Gilius)
seeds+=[l(0x7CDE+4*_i) for _i in range(1,7)]+[l(0x7CF6+4*_i) for _i in range(1,10)]+[l(0x7D1A+4*_i) for _i in range(1,5)]+[0x5E8A]  # 0x5E8A: autoteste
for _a in (0xd426,0x10d0c,0x144e8):
    seeds+=[l(_x+2) for _x in range(_a,_a+0x20,2) if w(_x)==0x41f9]
seeds+=[l(0x2902+4*i) for i in range(5)]
for t in(0x2aba,0x2af4,0x2b2e,0x2b68):
    while l(t)!=0xffffffff and l(t)<0x40000: seeds.append(l(t)); t+=4
def lst(a):
    while w(a)<0x2000:
        yield l(a+8); a+=12
inits=set()
for base in(0x38ee2,0x38ef6):
    for i in range(5): inits|=set(v for v in lst(l(base+4*i)) if okptr(v))
inits|=set(v for v in lst(0x37a94) if okptr(v))
for i in range(1,5):
    v=l(0x38f0c+4*i)
    if 0x38000<v<0x40000: inits|=set(x for x in lst(v) if okptr(x))
seeds+=sorted(inits)
obs=set()
for f in glob.glob(CAP+'/*/objetos.tsv'):
    for L in open(f):
        v=int(L.split('\t')[3],16)
        if 0x400<=v<LIM and L.split('\t')[0]!='boot': obs.add(v)
for s in seeds: push(s,True)
run()
orfaos=[]
def acha_orfaos():
    """codigo sem referencia encontrada: segue um rts/bra/jmp e decodifica limpo ate o proximo fim"""
    n=0; oc=bytearray(LIM)
    for a,t in code.items(): oc[a:a+t]=b'\1'*t
    for a in sorted(code):
        op=w(a); b=a+code[a]
        if b>=LIM or oc[b] or not(op in(0x4e75,0x4ef9) or op&0xff00==0x6000 or op&0xffc0==0x4ec0): continue
        while w(b)==0x4e71: b+=2
        if oc[b] or eh_script(b) or w(b) in(0,0xffff) or b<0x400: continue
        c=b; k=0; bom=True
        while c<LIM and not oc[c] and k<60:
            i=ins(c)
            if i is None or i.mnemonic.startswith(('dc','ori.b','sub.l','btst.b')) and w(c)<0x80: bom=False;break
            k+=1; x=w(c); c+=i.size
            if x==0x4e75 or x==0x4ef9 or x&0xff00==0x6000 or x&0xffc0==0x4ec0: break
        else: bom=bom and c<LIM and bool(oc[c])
        if bom and k>=2: orfaos.append(b); push(b,True); run(); n+=1; return True
    return False
while acha_orfaos(): pass
falta=[hex(x) for x in sorted(obs) if x not in code]
if __name__=='__main__':
    print('instr',len(code),'bytes',sum(code.values()),'funcs',len(funcs),'tabs',len(tabs),'handlers',len(handlers))
    print('observados fora do tracado:',falta)
    for s in obs: push(s,True)
    run(); print('depois:',len(code),sum(code.values()))
    # lacunas
    cov=bytearray(LIM)
    for a,s in code.items(): cov[a:a+s]=b'\1'*s
    gaps=[];a=0x400
    while a<LIM:
        if not cov[a]:
            b=a
            while b<LIM and not cov[b]: b+=1
            if b-a>=0x200: gaps.append((hex(a),hex(b),b-a))
            a=b
        else: a+=1
    print('lacunas>=0x200:',gaps)
    print('indiretos',[hex(x) for x in sorted(indir)])
    print('inits',[hex(x) for x in sorted(inits)])
