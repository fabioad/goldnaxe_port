# Registro do YM2151 -> notas por canal, em tiques do driver (8,3847 ms)
import sys
from collections import Counter,defaultdict
import os,gzip,json
AQUI=os.path.dirname(os.path.abspath(__file__)); PASTA=os.environ.get('GA_YM','')+'/'; GUARDADO=AQUI+'/../../dados/musicas.json.gz'
SEMI=[0,1,2,2,3,4,5,5,6,7,8,8,9,10,11,11]
TIQ=8384.7
def le(s):
    return [(int(a),int(b,16),int(c,16)) for a,b,c in (l.split() for l in open(f'{PASTA}{s}.txt'))]
def notas(s):
    """lista por canal de [tique, duracao ate a soltura (None = ligada), instrumento, pan, [altura por tique (1/64 semitom)]]"""
    if not os.environ.get('GA_YM'):          # notas ja extraidas dos registros do MAME
        C,n=json.load(gzip.open(GUARDADO,'rt'))[s]; return [[[t,g,tuple(p),pan,sum(([v]*k for v,k in a),[]),niv] for t,g,p,pan,a,niv in c] for c in C],n
    ev=le(s); st={}; C=[[] for _ in range(8)]; n=-1; cur=[None]*8; t14=None
    alt=lambda c:((st.get(0x28+c,0)>>4&7)*12+SEMI[st.get(0x28+c,0)&15])*64+(st.get(0x30+c,0)>>2)
    fim=0
    def fecha():
        for c in range(8):
            if cur[c]: cur[c][4].append(alt(c))
    for t,r,d in ev:
        if r==0x14:
            if n>=0: fecha()
            # tiques perdidos (o programa atrasou) sao contados pelo relogio
            n=n+1 if t14 is None else n+max(1,round((t-t14)/TIQ)); t14=t; continue
        st[r]=d
        if n<0: continue
        if r==8:
            c=d&7; x=cur[c]
            if d&0x78:
                p=(st.get(0x20+c,0)&0x3f,d>>3&15)+tuple(st.get(b+c+8*o,0) for b in(0x40,0x60,0x80,0xa0,0xc0,0xe0) for o in range(4))
                cur[c]=[n,None,p,st.get(0x20+c,0)>>6,[]]; C[c].append(cur[c])
            elif x and x[1] is None and n>x[0]: x[1]=n-x[0]
    return C,n
def laco(C,n):
    """menor periodo T tal que tudo se repete a partir de t0"""
    E=sorted((x[0],c,x[2],x[4][0]) for c in range(8) for x in C[c])
    if not E or E[-1][0]<n*0.8: return None
    por=defaultdict(list)
    for e in E: por[e[1:]].append(e[0])
    ult=[e for e in E if e[0]>n-1500][-60:]
    cand=Counter()
    for e in ult:
        for t in por[e[1:]]:
            if t<e[0]-300: cand[e[0]-t]+=1
    S=defaultdict(set)
    for e in E: S[e[0]].add(e[1:])
    best=None
    junto=Counter()
    for T,q in cand.items():
        for d in(-1,0,1): junto[T+d]+=q
    for T,q in sorted(((T,q) for T,q in junto.items() if q>=len(ult)*0.8)):
        # de tras para a frente ate onde vale
        ini=None; ruins=0
        for e in reversed(E):
            if e[0]-T<0: break
            if any(e[1:] in S.get(e[0]-T+k,()) for k in range(-3,4)): ini=e[0]-T
            else:
                ruins+=1
                if ruins>3: break
        if ini is not None and ini+T<n*0.75: return T,ini,ruins
    return None
def mede(a):
    """nivel real (RMS) de cada nota do canal c, com o chip emulado tocando so esse canal"""
    import numpy as np; from amostra import ymfm
    s,c,N=a; y=ymfm.YM2151(4000000); W=[]; n=0; st={}; fim=N[-1][0]*TIQ+3e6 if N else 0; out=[]; t14=None; base=None
    for t,r,d in le(s):
        if t>fim: break
        if r==0x14 and base is None: base=t
        if r==8 and d&7!=c or r>=0x20 and r&7!=c or r==0x14 or (r!=8 and st.get(r)==d): continue
        st[r]=d; k=int(t*.0625)-n
        if k>0: out.append(np.asarray(y.generate(k),dtype=np.int32).reshape(k,-1)[:,:2].sum(1).astype(np.int16)); n+=k
        y.write_address(r); y.write_data(d)
    x=np.concatenate(out) if out else np.zeros(1); R=[]
    for q,v in enumerate(N):
        t0=(base+v[0]*TIQ)*.0625; dur=(v[1] or 9999); dur=min(dur,(N[q+1][0]-v[0]) if q+1<len(N) else 200)*TIQ*.0625
        z=x[int(t0+JAN[0]*62500):int(t0+max(JAN[0]+.02,min(dur/62500,JAN[1]))*62500)].astype(float); R.append(int(np.sqrt((z*z).mean())/(2 if v[3]==3 else 1)) if len(z) else 0)
    return R
JAN=(0.012,1.0)      # janela da medida, em segundos desde o ataque
def guarda(ms):
    from itertools import groupby; from multiprocessing import Pool
    J={s:notas(s) for s in ms}; T=[(s,c,[x[:4] for x in J[s][0][c]]) for s in ms for c in range(8)]
    with Pool() as p: N=dict(zip([(s,c) for s,c,_ in T],p.map(mede,T,1)))
    J={s:([[(t,g,p,pan,[(v,len(list(q))) for v,q in groupby(a)],N[s,c][i]) for i,(t,g,p,pan,a) in enumerate(C[c])] for c in range(8)],n) for s,(C,n) in J.items()}
    json.dump(J,gzip.open(GUARDADO,'wt'),separators=(',',':'))
if __name__=='__main__' and sys.argv[1]=='guarda': guarda(sys.argv[2:])
elif __name__=='__main__':
    for s in sys.argv[1:]:
        C,n=notas(s); L=laco(C,n); lim=(L[0]+L[1]+5) if L else n
        cur=Counter(); tot=0; dif=set()
        for c in range(8):
            for x in C[c]:
                if x[0]>lim: continue
                tot+=1; b=x[4][0]; k=tuple((v-b)//2 for v in x[4]); 
                while len(k)>1 and k[-1]==k[-2]: k=k[:-1]
                cur[k]+=1
        nao={k:v for k,v in cur.items() if len(k)>1}
        print(s,'tiques',n,'laco',L,'%.1fs'%(lim*TIQ/1e6),'notas',tot,'curvas',len(cur),'com variacao',len(nao),'bytes',sum(map(len,nao)),'usos',sum(nao.values()))
        for k,v in sorted(nao.items(),key=lambda a:-a[1])[:6]: print('    ',v,len(k),k[:40])
