import sys,ctypes,os
import numpy as np
AQUI=os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0,os.environ.get('GA_YMFM','.')); import ymfm      # emulador do YM2151 em Python (modulo ymfm)
OBJ=os.environ.get('GA_OBJ',os.path.join(os.path.dirname(os.path.dirname(AQUI)),'obj')); SO=OBJ+'/brr.so'
if not os.path.exists(SO): __import__('subprocess').check_call(['gcc','-O2','-shared','-fPIC',AQUI+'/brr.c','-o',SO])
L=ctypes.CDLL(SO)
CLK=4000000; FY=CLK/64
PER=[0,2048,1536,1280,1024,768,640,512,384,320,256,192,160,128,96,80,64,48,40,32,24,20,16,12,10,8,6,5,4,3,2,1]
DBS=[0]+[20*np.log10(1/(1-1/256))*32000/p for p in PER[1:]]   # queda exponencial do SPC em dB/s
def freq(n64): return 440*(CLK/3579545)*2**((n64/64-56)/12)
def taxa(r): return min(range(32),key=lambda i:abs(DBS[i]-r)/(r+3))
def codifica(x,laco=-1,marca=1):
    x=np.clip(np.round(x),-32768,32767).astype(np.int16); n=len(x)//16; o=np.zeros(n*9,np.uint8)
    e=L.brr(x.ctypes.data_as(ctypes.c_void_p),n*16,laco,o.ctypes.data_as(ctypes.c_void_p),marca); return o.tobytes(),e
def decodifica(b):
    o=np.zeros(len(b)//9*16,np.int16); L.desbrr(b,len(b)//9,o.ctypes.data_as(ctypes.c_void_p)); return o
def portadoras(con): return {4:(2,3),5:(1,2,3),6:(1,2,3),7:(0,1,2,3)}.get(con,(3,))
def fm(p,n64,segura,total):
    """toca o instrumento p sozinho; devolve sinal a 62500 Hz"""
    y=ymfm.YM2151(CLK); W=lambda r,d:(y.write_address(r),y.write_data(d))
    W(0x20,0xc0|p[0]); W(0x38,0)
    for b,base in enumerate((0x40,0x60,0x80,0xa0,0xc0,0xe0)):
        for o in range(4): W(base+8*o,p[2+b*4+o])
    n=int(n64)//64; k=[0,1,2,4,5,6,8,9,10,12,13,14][n%12]; W(0x28,(n//12)<<4|k); W(0x30,(int(n64)&63)<<2)
    np.asarray(y.generate(64)); W(8,p[1]<<3)
    a=np.asarray(y.generate(int(segura*FY))); W(8,0); b=np.asarray(y.generate(max(1,int((total-segura)*FY))))
    x=np.concatenate([a,b])[:,0].astype(float); return x
def reamostra(x,fs,n,fc=None):
    """sinc janelado de FY para fs, n amostras"""
    fc=(fc or 0.46*fs)/FY; M=int(6/fc/2)+1; t=np.arange(n)*FY/fs; i0=np.floor(t).astype(int); fr=t-i0
    k=np.arange(-M,M+1); X=np.concatenate([np.zeros(M),x,np.zeros(M+2)]); i0=np.minimum(i0,len(x)-1)
    d=k[None,:]-fr[:,None]; h=2*fc*np.sinc(2*fc*d)*(0.5+0.5*np.cos(np.pi*np.clip(d/(M+1),-1,1))); h/=h.sum(1,keepdims=True)
    return (X[i0[:,None]+M+k[None,:]]*h).sum(1)
def banda(x,q=0.985):
    X=abs(np.fft.rfft(x*np.hanning(len(x))))**2; c=np.cumsum(X)/X.sum(); return np.searchsorted(c,q)*FY/len(x)
def env(x,w):
    c=np.concatenate([[0],np.cumsum(x*x)]); i=np.arange(0,len(x)-w,w//4+1); return i/FY+w/2/FY,np.sqrt((c[i+w]-c[i])/w)+1e-3
