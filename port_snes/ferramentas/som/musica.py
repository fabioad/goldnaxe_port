import sys,pickle
from collections import Counter,defaultdict
from extrai import *
from instr import *
NIVEL=26000.
def prepara(s):
    C,n=notas(s); L=laco(C,n)
    fim=(L[0]+L[1]) if L else None
    if fim is None:
        u=max(x[0] for c in C for x in c); fim=u+240 if u<n*0.9 else n-10
    R=[]
    for c in range(8):
        r=[]; v=C[c]
        i=-1
        while i+1<len(v):
            i+=1; x=v[i]
            if x[0]>=fim: break
            prox=v[i+1][0] if i+1<len(v) else fim; prox=min(prox,fim)
            p=x[2]; port=portadoras(p[0]&7); port=[o for o in port if p[1]>>o&1] or [3]
            tl=min(p[6+o]&127 for o in port); q=list(p)
            for o in port: q[6+o]=(p[6+o]&127)-tl
            alt=x[4][:max(1,min(prox-x[0]-1,len(x[4])))]
            if len(alt)>1 and abs(alt[1]-alt[0])>=64: alt[0]=alt[1]
            for k in range(2,len(alt)):         # salto no meio da nota: vira outra nota
                if abs(alt[k]-alt[k-1])>=64:
                    if len(alt)-k<4 or alt[k]<8*64: alt=alt[:k]; break
                    v.insert(i+1,[x[0]+k,x[1]-k if x[1] and x[1]>k else None,x[2],x[3],x[4][k:],x[5] if len(x)>5 else 0]); alt=alt[:k]; prox=x[0]+k; break
            b=alt[0]
            # portadoras sem queda nem soltura: o nivel continua de uma nota para a outra
            solta=all((p[22+o]&15)<=1 and (p[18+o]&31)==0 for o in port); lig=bool(solta and r and r[-1]['p'][:26]==tuple(q))
            if lig: q=q+['lig']
            # deslize linear
            d=[a-b for a in alt]; taxa_=0;tq=0
            if len(d)>4 and abs(d[-1])>4 or (len(d)>2 and max(map(abs,d))>4):
                ult=d[-1]; k=len(d)-1
                while k>0 and d[k-1]==ult: k-=1
                ini=next(i for i,a in enumerate(d) if a!=0)
                m=max(range(len(d)),key=lambda i:abs(d[i])); taxa_=round((d[m]/2)/max(1,m)*256*(1 if m>12 else 1)); tq=m
            r.append(dict(t=x[0],prox=prox,gate=x[1] if x[1] else None,p=tuple(q),tl=tl,pan=x[3],n=b,niv=x[5] if len(x)>5 else 0,sl=(taxa_,tq)))
        R.append(r)
    return R,L,fim
def instrumentos(R,orc=27000):
    for T in (.32,.25,.2,.16,.13,.1,.07):
        I=instrumentos_(R,T)
        if sum(len(i['b']) for i in {id(i):i for i in I.values()}.values())<=orc: break
    return I
def instrumentos_(R,T=0.13):
    G=defaultdict(list)
    for r in R:
        for x in r: G[x['p']].append(x)
    I={}
    for p,v in G.items():
        # zonas de ate 14 semitons
        H=Counter(x['n'] for x in v); ns=sorted(H); zs=[]
        while ns:
            z=[k for k in ns if k<ns[0]+14*64]; zs.append(z); ns=[k for k in ns if k not in z]
        for z in zs:
            # referencia: mediana ponderada
            l=sorted(sum(([k]*H[k] for k in z),[])); ref=l[len(l)//2]
            dur=max(min(x['prox']-x['t'],(x['gate'] or 9999)+20)*TIQ/1e6*2**((x['n']-ref)/768) for x in v if x['n'] in z)
            ds=sorted(min(x['prox']-x['t'],(x['gate'] or 9999)+20)*TIQ/1e6 for x in v if x['n'] in z); i=instrumento(p[:26],ref,dur,T,lig=len(p)>26,med=ds[len(ds)*3//5]); 
            if i is None: continue
            i.update(p=p,ref=ref,z=z,usos=len([1 for x in v if x['n'] in z]),dur=dur)
            y=fm(p[:26],ref,min(dur,2),min(dur,2)+.1); i['dist']=dist(y,FY,simula(i,ref,ref,min(dur,2),min(dur,2)+.1),32000)
            for k in z: I[p,k]=i
    return I
if __name__=='__main__':
    for s in sys.argv[1:]:
        R,L,fim=prepara(s); I=instrumentos(R); U={id(i):i for i in I.values()}
        print(s,'laco',L,'fim',fim,'instr',len(U),'bytes',sum(len(i['b']) for i in U.values()),'desl',Counter(x['sl'][0] for r in R for x in r).most_common(8))
        for i in U.values(): print('   usos %4d ref %5.1f zona %d-%d dur %.2f fs %5d bytes %5d laco %s co %.3f K %s atq %2d sr %2d rel %2d amp %5d dist %.1f'%(i['usos'],i['ref']/64,i['z'][0]//64,i['z'][-1]//64,i['dur'],i['fs'],len(i['b']),i.get('L','-'),i.get('co',0),i.get('K','-'),i['atq'],i['sr'],i['rel'],i['amp'],i['dist']))
