# notas -> sequencia de bytes do driver, com trechos repetidos virando chamadas
import math
from collections import defaultdict
from musica import *
ESC=1.2/29000*128        # amplitude do YM2151 -> volume do SPC
REST,LREST,LG,SLD,CALL,RET,JMP,FIM,LGL=0x60,0x61,0x62,0x63,0x64,0x65,0x66,0x67,0x68
def gera(s,orc=27000,tol=1):
    R,L,fim=prepara(s); I=instrumentos(R,orc); ini=L[1] if L else (0 if fim>20000 else None)   # trilhas sem laco achado recomecam
    A=[]
    for c,r in enumerate(R):
        A.append((sum((min(x['gate'] or 9999,x['prox']-x['t']))*(I[x['p'],x['n']]['amp']*10**(-.0375*x['tl']) if (x['p'],x['n']) in I else 0) for x in r),c))
    ordem=[c for _,c in sorted(A,reverse=True)]          # canais mais importantes nas vozes 0-4
    P={}; prog=[]; amos=[]; idam={}; V=[]
    for c in ordem:
        tk=[]; est={}; t=0; loop=None
        def espera(n):
            while n>0:
                k=min(n,65000); tk.append((LREST,k&255,k>>8)); n-=k
        r=[x for x in R[c]]
        seq=[]
        for x in r: seq.append((x['t'],x))
        if ini is not None: seq.append((ini,None))
        seq.sort(key=lambda a:(a[0],a[1] is not None))
        for q,(tt,x) in enumerate(seq):
            if tt>t: espera(tt-t); t=tt
            if x is None: tk.append('L'); est={}; continue
            i=I.get((x['p'],x['n']))
            prox=seq[q+1][0] if q+1<len(seq) else fim; n=prox-tt
            if n<=0: continue
            if i is None: espera(n); t=prox; continue
            fr=x['n']&63; st=x['n']>>6
            if fr>32: st+=1; fr-=64
            if id(i) not in idam: idam[id(i)]=len(amos); amos.append(i)
            tl=x['tl']
            if x['niv']>8:          # corrige o volume pelo nivel medido no chip
                du=min(x['gate'] or 9999,x['prox']-x['t'])*TIQ/1e6; e=20*math.log10(x['niv']/(previsto(i,x['n'],du,JAN)*10**(-.0375*tl)))
                q=tl-max(-24,min(12,e))/.75; h=est.setdefault('v',{}); u=h.get(id(i))
                tl=u if u is not None and abs(q-u)<=2.8*tol else (tl if tol==1 and abs(q-tl)<=2.2 else round(q/3/tol)*3*tol); h[id(i)]=tl
            k=(idam[id(i)],tl,x['pan'],round(fr/2/tol)*tol)
            if k not in P:
                ofs=round(2688+384*math.log2(i['fs']/64000)-i['ref']/2+k[3]); v=max(1,min(127,round(i['amp']*10**(-.0375*tl)*ESC)))
                P[k]=len(prog); prog.append(bytes([idam[id(i)]+24,0x80|0x70|i['atq'],0xe0|i['sr'],0xa0|i['rel'],v if x['pan']&1 else 0,v if x['pan']&2 else 0,ofs&255,ofs>>8&255]))
            g=x['gate'] or 0; g=0 if g>=x['prox']-tt else g
            if est.get('p')!=P[k]: est['p']=P[k]; tk.append((0x80+P[k],))
            sl=x['sl']; sl=(sl[0],min(255,sl[1],int(32000/max(1,abs(sl[0]))))) if sl[0] else (0,0)
            if est.get('s',(0,0) if ini is None else None)!=sl: est['s']=sl; tk.append((SLD,sl[0]&255,sl[0]>>8&255,sl[1]))
            if est.get('l')!=(n,g):
                est['l']=(n,g); tk.append((LG,n,g) if n<256 and g<256 else (LGL,n&255,n>>8,g&255,g>>8))
            assert 0<=st<96,st
            tk.append((st,)); t=prox
        if fim>t: espera(fim-t)
        V.append(tk)
    if len(prog)>128 and tol<4: return gera(s,orc,tol+1)          # programas demais: volume e afinacao em passos maiores
    assert len(prog)<=128 and len(amos)<=40,(s,len(prog),len(amos))
    return V,prog,amos,(R,L,fim)
def comprime(V):
    S=[list(v) for v in V]; prof={}
    def nivel(j): return 1+max([nivel(t[1]) for t in S[j] if t[0]==CALL and t[1]!='x'] or [0]) if True else 0
    while True:
        H={}; melhor=(0,)
        for n in (2,3,4,5,6,8,10,12,14,16,20,24,28,32,40,48,56,64,80,96,128,160,192,256,320,384,512):
            D=defaultdict(list)
            for j,s in enumerate(S):
                tam=[0]
                for i in range(len(s)-n+1): D[tuple(s[i:i+n])].append((j,i))
            for k,oc in D.items():
                if len(oc)<2 or 'L' in k: continue
                u=[]; 
                for j,i in oc:
                    if not u or u[-1][0]!=j or i>=u[-1][1]+n: u.append((j,i))
                b=sum(3 if t[0]==CALL else len(t) for t in k); g=(len(u)-1)*b-3*len(u)-1
                if g>melhor[0]: 
                    if max([0]+[nivel(t[1]) for t in k if t[0]==CALL])>=3: continue
                    melhor=(g,k,u,n)
        if melhor[0]<6: break
        _,k,u,n=melhor; novo=len(S)
        for j,i in reversed(u): S[j][i:i+n]=[(CALL,novo)]
        S.append(list(k))
        # profundidade maxima total 4
        if max(nivel(j) for j in range(8))>5: 
            S.pop(); 
            for s in S:
                i=0
                while i<len(s):
                    if s[i]==(CALL,novo): s[i:i+1]=list(k); i+=n
                    else: i+=1
            break
    return S
def monta(S,base,temlaco):
    """bytes das sequencias a partir de base; devolve (bytes, enderecos das 8 vozes)"""
    end=[]; a=base; lp={}
    for j,s in enumerate(S):
        end.append(a)
        for t in s:
            if t=='L': lp[j]=a
            else: a+=3 if t[0]==CALL else len(t)
        a+=1 if j>=8 else (3 if temlaco else 1)
    o=bytearray()
    for j,s in enumerate(S):
        for t in s:
            if t=='L': continue
            o+=bytes((CALL,end[t[1]]&255,end[t[1]]>>8)) if t[0]==CALL else bytes(t)
        o+=bytes([RET]) if j>=8 else (bytes((JMP,lp[j]&255,lp[j]>>8)) if temlaco else bytes([FIM]))
    return bytes(o),end[:8]
def musica(s,base):
    for orc in (27000,25000,23000,21000,19000,16000):
        m=musica_(s,base,orc)
        if m: return m
def musica_(s,base,orc):
    V,prog,amos,x=gera(s,orc); S=comprime(V); tl=any('L' in v for v in V)
    cab=16+8*len(prog); seq,vz=monta(S,base+cab,tl); a=base+cab+len(seq); d=b''; am=b''
    if a+sum(len(i['b']) for i in amos)>0xffb0: return None
    for i in amos:
        l=a+(i['laco']*9 if i['laco']>=0 else 0); d+=bytes((a&255,a>>8,l&255,l>>8)); am+=i['b']; a+=len(i['b'])
    corpo=b''.join(bytes((v&255,v>>8)) for v in vz)+b''.join(prog)+seq+am
    return dict(dir=d,corpo=corpo,seq=len(seq),prog=len(prog),am=len(am),bruto=sum(len(t) for v in V for t in v if t!='L'),x=x,vozes=len(V))
if __name__=='__main__':
    for s in sys.argv[1:]:
        m=musica(s,0x7f00); print(s,'corpo',len(m['corpo']),'seq',m['seq'],'de',m['bruto'],'prog',m['prog'],'amostras',m['am'],'dir',len(m['dir'])//4,'fim',m['x'][2])
