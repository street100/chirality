#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#define R(a,b) (((a)<<(b))|((a)>>(32-(b))))
#define QR(a,b,c,d) a+=b;d^=a;d=R(d,16);c+=d;b^=c;b=R(b,12);a+=b;d^=a;d=R(d,8);c+=d;b^=c;b=R(b,7);
static void block(uint32_t out[16], const uint32_t in[16]){uint32_t x[16];for(int i=0;i<16;i++)x[i]=in[i];
for(int i=0;i<10;i++){QR(x[0],x[4],x[8],x[12])QR(x[1],x[5],x[9],x[13])QR(x[2],x[6],x[10],x[14])QR(x[3],x[7],x[11],x[15])
QR(x[0],x[5],x[10],x[15])QR(x[1],x[6],x[11],x[12])QR(x[2],x[7],x[8],x[13])QR(x[3],x[4],x[9],x[14])}
for(int i=0;i<16;i++)out[i]=x[i]+in[i];}
int main(int c,char**a){long n=atol(a[1]);int off=atoi(a[2]);uint8_t k[32];for(int j=0;j<32;j++)k[j]=(uint8_t)(j+off);
uint32_t s[16]={0x61707865,0x3320646e,0x79622d32,0x6b206574};for(int j=0;j<8;j++)s[4+j]=k[4*j]|k[4*j+1]<<8|k[4*j+2]<<16|(uint32_t)k[4*j+3]<<24;
s[13]=0x09000000;s[14]=0x4a000000;s[15]=0;uint32_t o[16];int64_t acc=0;
for(long i=1;i<=n;i++){s[12]=(uint32_t)i;block(o,s);acc^=o[0];}
volatile int64_t sink=acc;printf("sink=%lld\n",(long long)sink);return 0;}
