#!/usr/bin/env python3
"""Acha os scripts de animacao: enderecos citados pelo codigo e por tabelas que decodificam como script.
Grava CAPTURAS/scripts.tsv (endereco, bytes por passo). CAPTURAS vem da variavel GA_CAP."""
import ga_rastreio as T, collections, glob
from ga_dados import Rom, LISTAS
R=Rom()
for s in T.obs: T.push(s,True)
T.run()
cov=set()
for a,n in T.code.items(): cov.update(range(a,a+n))
refs=collections.defaultdict(set)
for a in T.code:
    op=T.w(a)
    if op&0xf1ff==0x41fa: refs[a+2+T.sw(a+2)].add(a)
    elif op&0xf1ff==0x41f9 and T.l(a+2)<0x40000: refs[T.l(a+2)].add(a)
    elif T.code[a]>=6:
        v=T.l(a+2)
        if 0x400<=v<0x40000 and not v&1: refs[v].add(a)
for a in range(0x400,0x40000,2):
    if a in cov: continue
    v=T.l(a)
    if 0x400<=v<0x40000 and not v&1 and v not in cov: refs[v].add(-a)
sc={}
for t in refs:
    if t in cov: continue
    A=R.script(t,12); B=R.script(t,8)
    if not A and not B: continue
    amb=bool(A and B)
    if amb:
        a_end=t+2+12*len(A); 
        A_ok=T.w(a_end)==0xffff or R.acoplado(t,len(A)) is not None
        s=(12,A) if A_ok else (8,B)
    else: s=(12,A) if A else (8,B)
    sc[t]=(s[0],s[1],amb,refs[t])
# formato ambiguo: se com 12 bytes por passo ele invade o proximo script citado, e com 8 nao, o certo e 8
for t in sorted(sc):
    if sc[t][0] == 12 and any(t < x < t + 2 + 12 * len(sc[t][1]) for x in refs if x in sc):
        B = R.script(t, 8)
        if B and not any(t < x < t + 2 + 8 * len(B) for x in sc): sc[t] = (8, B, True, sc[t][3])
for t in sc:                # os scripts das magias sao todos de 8 bytes quando ha duvida
    if 0x7D32 <= t < 0x99C0 and sc[t][2] and R.script(t, 8): sc[t] = (8, R.script(t, 8), True, sc[t][3])
# sopro do dragao (Tyris, nivel 9): scripts em corrente, cada um precedido por uma palavra de posicao; so o primeiro de cada trecho tem ponteiro
for t in (0x924E, 0x926A, 0x9286, 0x92A2, 0x92BC, 0x92D6):
    B = R.script(t, 8)
    if B and t not in sc: sc[t] = (8, B, False, set())
for t, (tam, n) in LISTAS.items(): sc[t] = (tam, R.script(t, tam), False, refs[t])
# scripts sem referencia: dentro dos buracos que sobram, logo depois de outro script
def _usado():
    u=set(cov)
    for t,v in sc.items(): u.update(range(t,t+2+v[0]*len(v[1])))
    return u
semref=[]
_u=_usado()
for a in range(0xd3fe,0x37000,2):
    if a in _u or a in sc or T.w(a)<2: continue
    if T.eh_script(a) and all(x not in _u for x in range(a,a+2+12*T.w(a),2)):
        A=R.script(a,12)
        if A and all(q['quadro']>0 for q in A) and T.w(a+2+12*len(A)) in (0xffff,)+tuple(range(0x8000,0x8500))+tuple(range(0,1177)):
            sc[a]=(12,A,False,set()); semref.append(a); _u=_usado()
if __name__=='__main__':
    print(len(sc),collections.Counter(v[0] for v in sc.values()),'amb',sum(v[2] for v in sc.values()))
    ob=collections.Counter()
    for f in glob.glob(T.CAP+'/*/objetos.tsv'):
        for L in open(f):
            c=L.split('\t'); 
            if c[0]!='boot': ob[int(c[4],16)]+=1
    falt=[hex(x) for x in sorted(ob) if x>=0x400 and x not in sc]
    print('observados',len(ob),'faltando',falt)
    print('n=1:',[ (hex(t),v[1][0]['quadro'],v[1][0]['dur']) for t,v in sorted(sc.items()) if len(v[1])==1 and t not in ob][:60])
    q=set(x['quadro'] for v in sc.values() for x in v[1])
    for t,v in sc.items():
        if v[0]==12:
            ac=R.acoplado(t,len(v[1]))
            if ac: q|=set(x['quadro'] for x in ac)
    print('quadros em scripts',len(q))
    # sobreposicao
    end=0;ov=0
    for t in sorted(sc):
        if t<end: ov+=1
        end=max(end,t+2+sc[t][0]*len(sc[t][1]))
    print('sobrepostos',ov)
    with open(T.CAP+'/scripts.tsv','w') as f:
        for t in sorted(sc): f.write('%05x %d\n'%(t,sc[t][0]))
