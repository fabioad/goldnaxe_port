import numpy as np
from amostra import *
ATQ=[4.1,2.6,1.5,1.0,.64,.38,.26,.16,.096,.064,.04,.024,.016,.010,.006,0]
def instrumento(p,ref,dur,T=0.13,lmax=640,fsmax=18000,fsmin=8500,rmax=3200,lig=False,med=None):
    """p normalizado (portadora mais forte com TL 0); ref = nota (1/64); dur = maior duracao usada, ja na escala da ref"""
    D=min(max(dur,0.12),4.0); x=fm(p,ref,D,D+0.5); f0=freq(ref); nD=int(D*FY)
    t,e=env(x,int(max(0.008,1.0/f0)*FY)); pk=e.max(); db=20*np.log10(e/pk)
    if abs(x).max()<30: return None
    fb=banda(x[:int(min(D,0.4)*FY)]); fs0=float(np.clip(fb*2.4,fsmin,fsmax))
    atq=15; pos=np.nonzero(db>-1.5)[0]; ta=t[pos[0]]
    if ta>max(0.22,T*0.9):      # ataque lento: a rampa fica por conta do SPC
        x=fm(p,ref,ta+3.0,ta+3.5); t,e=env(x,int(max(0.008,1.0/f0)*FY)); pk=e[t<ta+2.9].max(); ta=t[np.nonzero(e>0.9*pk)[0][0]]
        q=t<max(dur,.3); aj=[]
        for k in range(15):         # rampa que melhor segue a subida real durante a nota
            m=np.minimum(1,t[q]/ATQ[k]); A=(m*e[q]).sum()/(m*m).sum(); aj.append((((m*A-e[q])**2).sum(),k,A))
        _,atq,nivel=min(aj); D=2.9; ini=int(ta*FY); x=x[ini:].copy(); t,e=env(x,int(max(0.008,1.0/f0)*FY)); pk=e.max(); db=20*np.log10(e/pk); T=0.03; nD=int(D*FY); x*=nivel/pk
        if lig: atq=12
    viva=t[db>-40]; t40=min(viva[-1] if len(viva) else 0.1, D+0.05)
    # soltura
    pos=(t>D+0.004)&(db>db[np.searchsorted(t,D)-1]-36)
    if pos.sum()>4: s=-np.polyfit(t[pos],db[pos],1)[0]
    else: s=1500.
    rel=31 if s>900 else max(1,taxa(max(s,8)))
    bl=int(t40*fs0/16)+1; custo_laco=(T*fs0+lmax*0.7)/16
    inarm=False
    if atq==15 and T>0.05 and bl*9<=rmax:
        z=x[int(.03*FY):int(.03*FY)+4000]; q=int(round(2*FY/f0)); w=x[int(.03*FY)+q:int(.03*FY)+q+4000]; inarm=len(w)==4000 and (z*w).sum()/np.sqrt((z*z).sum()*(w*w).sum()+1)<0.8
    if atq==15 and (bl<=custo_laco*1.25 or inarm):   # cabe inteiro, sem laco
        n=bl*16; y=reamostra(x,fs0,n,min(0.46*fs0,0.45*FY)); f=min(48,n//4); y[-f:]*=np.linspace(1,0,f); a=abs(y).max(); g=29000/a
        b,err=codifica(y*g); return dict(b=b,laco=-1,atq=15,sr=0,rel=rel,amp=a,fs=fs0,f0=f0,err=err,D=D,T=t40)
    # queda depois de T
    fim=min(D-0.01,t40); q=(t>T)&(t<max(fim,T+0.05)); r=max(0,-np.polyfit(t[q],db[q],1)[0]) if q.sum()>3 else 0
    if r<0.8: r=0
    sr=taxa(r) if r else 0; r=DBS[sr]
    c=x*10**(r*np.minimum(np.arange(len(x))/FY,T+0.35)/20)
    # o laco pode sair de um ponto mais tardio da nota (Tl), quando o timbre muda; fica o que mais se parece com o chip
    med=min(max(med or dur,.1),2.5); cand=[]; Dm=min(med,D-.05); alvo=x[:int(Dm*FY)]
    for Tl0 in (T,.3,.5,.8,1.2):
        if Tl0>T and (Tl0>med*.85 or Tl0>min(D-.2,t40)): continue
        Tl=T+round((Tl0-T)*f0/2)*2/f0
        i=_laco(c,T,Tl,f0,fs0,lmax); i.update(atq=atq,sr=sr,rel=rel,f0=f0,D=D,T=T,Tl=Tl)
        cand.append((dist(alvo,FY,simula(i,ref,ref,Dm+.05,Dm),32000)+(0 if Tl0==T else .15),len(cand),i))
    return min(cand,key=lambda a:a[:2])[2]
def _laco(c,T,Tl,f0,fs0,lmax):
    # laco: K periodos
    Tn=int(Tl*FY); W=int(max(0.03,2/f0)*FY); base=c[Tn:Tn+W]; melhor=None
    for K in range(1,49):
        Lb=K*fs0/f0
        if Lb>lmax*1.1 and K>1: break
        Ln=max(16,int(round(Lb/16))*16); fs=Ln*f0/K
        if abs(fs/fs0-1)>0.22: continue
        d=int(round(K*FY/f0)); z=c[Tn+d:Tn+d+W]
        if len(z)<W: break
        co=(base*z).sum()/np.sqrt((base*base).sum()*(z*z).sum()+1); nota=co-0.00004*Ln
        if melhor is None or nota>melhor[0]+0.002: melhor=(nota,K,Ln,fs,co)
    if melhor is None: K=1;Ln=max(16,int(round(fs0/f0/16))*16);fs=Ln*f0;co=0
    else: _,K,Ln,fs,co=melhor
    Ts=int(T*fs/16)*16; dl=int(round((Tl-T)*FY)); F=min(Ts,Ln//2 if co>.98 else Ln*3//4,400); w=np.linspace(0,1,F)
    y=reamostra(c,fs,Ts+64,min(0.46*fs,0.45*FY)); z=reamostra(c[dl:],fs,Ts+Ln+64,min(0.46*fs,0.45*FY)) if dl else reamostra(c,fs,Ts+Ln+64,min(0.46*fs,0.45*FY))
    lp=z[Ts:Ts+Ln].copy(); lp[Ln-F:]=lp[Ln-F:]*(1-w)+z[Ts-F:Ts]*w
    y2=np.concatenate([y[:Ts],lp])
    if dl:              # o ataque se transforma no timbre do laco
        G=min(Ts*3//4,int(.09*fs)); g=np.linspace(0,1,G); ext=lp[(np.arange(-G,0))%Ln]; y2[Ts-G:Ts]=y2[Ts-G:Ts]*(1-g)+ext*g
    a=abs(y2).max(); b,err=codifica(y2*29000/a,Ts//16)
    return dict(b=b,laco=Ts//16,amp=a,fs=fs,err=err,co=co,K=K,L=Ln)
def simula(i,ref,n64,segura,total):
    """toca como o SPC tocaria, a 32 kHz"""
    o=decodifica(i['b']).astype(float)*i['amp']/29000; passo=i['fs']/32000*2**((n64-ref)/768); N=int(total*32000); t=np.arange(N)*passo
    ls=i['laco']*16
    if i['laco']>=0: t=np.where(t<len(o)-1,t,ls+np.mod(t-ls,len(o)-ls)); y=np.interp(t,np.arange(len(o)+1),np.append(o,o[ls]))
    else: y=np.interp(t,np.arange(len(o)),o,right=0)
    T=np.arange(N)/32000; g=10**(-DBS[i['sr']]*T/20)*np.minimum(1,(T+1e-4)/(ATQ[i['atq']]+1e-4)); s=T>segura; g[s]*=10**(-DBS[i['rel']]*(T[s]-segura)/20); return y*g
def dist(a,fa,b,fb):
    """diferenca media (dB) em 24 bandas por janelas de 30 ms, ponderada pela energia"""
    def M(x,fs):
        n=int(.03*fs); B=np.geomspace(60,7000,25); R=[]
        for i in range(0,len(x)-n,n):
            X=abs(np.fft.rfft(x[i:i+n]*np.hanning(n)))**2/n/n*4; f=np.fft.rfftfreq(n,1/fs); R.append([X[(f>=l)&(f<h)].sum() for l,h in zip(B,B[1:])])
        return np.array(R)
    A,B=M(a,fa),M(b,fb); n=min(len(A),len(B)); A,B=A[:n],B[:n]; w=np.sqrt(A); ch=A.max()*1e-5
    return (abs(10*np.log10((A+ch)/(B+ch)))*w).sum()/w.sum()
_P={}
def previsto(i,n64,dur,jan):
    """RMS que o SPC vai produzir para esta nota, na escala do YM2151 (volume 1)"""
    d=round(np.log2(max(dur,.02))*3); k=(id(i),n64,d)
    if k not in _P:
        s=2**(d/3); y=simula(i,i['ref'],n64,s,max(min(s,jan[1]),jan[0]+.02)); y=y[int(jan[0]*32000):]; _P[k]=float(np.sqrt((y*y).mean()))+1e-3
    return _P[k]
