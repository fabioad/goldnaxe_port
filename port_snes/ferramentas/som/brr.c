/* codificador BRR (SPC700). x: amostras 16 bits, n multiplo de 16; laco = bloco inicial do laco ou -1 */
#include <string.h>
static int lim(int v){return v>32767?32767:v<-32768?-32768:v;}
static int prev(int f,int p1,int p2){ /* p em 15 bits com sinal */
  switch(f){case 0:return 0;case 1:return p1+((-p1)>>4);
  case 2:return p1*2+((-p1*3)>>5)-p2+(p2>>4);
  default:return p1*2+((-p1*13)>>6)-p2+((p2*3)>>4);}
}
static int dec(int nb,int sh,int f,int p1,int p2){
  int s=sh<=12?(nb<<sh)>>1:(nb<0?-2048:0); s+=prev(f,p1,p2); s=lim(s); return (short)(s<<1)>>1; }
int brr(const short*x,int n,int laco,unsigned char*o,int marca){
  int p1=0,p2=0,b; double tot=0;
  for(b=0;b<n/16;b++){
    double me=1e30; int mf=0,ms=0,m1=0,m2=0; signed char mn[16];
    int nf=(b==0||b==laco)?1:4;
    for(int f=0;f<nf;f++)for(int s=0;s<=12;s++){
      int a=p1,c=p2; double e=0; signed char q[16];
      for(int i=0;i<16;i++){
        int alvo=x[b*16+i]>>1; int pr=prev(f,a,c);
        int d=alvo-pr; int nb=s?(d*2+(1<<(s-1)))>>s:d*2; int bq=0; double be=1e30; int bv=0;
        for(int k=nb-1;k<=nb+1;k++){int kk=k<-8?-8:k>7?7:k; int v=dec(kk,s,f,a,c); double z=(double)(v-alvo)*(v-alvo); if(z<be){be=z;bq=kk;bv=v;}}
        q[i]=bq; e+=be; c=a; a=bv; if(e>=me)break;
      }
      if(e<me){me=e;mf=f;ms=s;m1=a;m2=c;memcpy(mn,q,16);}
    }
    p1=m1;p2=m2;tot+=me;
    o[0]=ms<<4|mf<<2|((marca&&b==n/16-1)?(laco>=0?3:1):0);
    for(int i=0;i<8;i++)o[1+i]=(mn[2*i]&15)<<4|(mn[2*i+1]&15);
    o+=9;
  }
  return (int)(tot/n);
}
void desbrr(const unsigned char*b,int nb,short*o){int p1=0,p2=0;for(;nb--;b+=9)for(int i=0;i<16;i++){int q=i&1?b[1+i/2]&15:b[1+i/2]>>4; if(q>7)q-=16; int v=dec(q,b[0]>>4,b[0]>>2&3,p1,p2); p2=p1;p1=v; *o++=v*2;}}
