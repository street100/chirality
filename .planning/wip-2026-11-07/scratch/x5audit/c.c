#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#define R(x,n) (((x)<<(n))|((x)>>(32-(n))))
#define QR(a,b,c,d) a+=b;d^=a;d=R(d,16);c+=d;b^=c;b=R(b,12);a+=b;d^=a;d=R(d,8);c+=d;b^=c;b=R(b,7);
int main(int argc,char**argv){long n=atol(argv[1]);int off=atoi(argv[2]);
 uint32_t k[8];uint8_t kb[32];for(int i=0;i<32;i++)kb[i]=(uint8_t)(i+off);
 for(int i=0;i<8;i++)k[i]=kb[4*i]|kb[4*i+1]<<8|kb[4*i+2]<<16|(uint32_t)kb[4*i+3]<<24;
 uint32_t nn[3]={0x09000000,0x4a000000,0};uint32_t acc=0;
 for(long c=1;c<=n;c++){uint32_t s[16]={0x61707865,0x3320646e,0x79622d32,0x6b206574,k[0],k[1],k[2],k[3],k[4],k[5],k[6],k[7],(uint32_t)c,nn[0],nn[1],nn[2]};
  uint32_t x[16];for(int i=0;i<16;i++)x[i]=s[i];
  for(int i=0;i<10;i++){QR(x[0],x[4],x[8],x[12])QR(x[1],x[5],x[9],x[13])QR(x[2],x[6],x[10],x[14])QR(x[3],x[7],x[11],x[15])
   QR(x[0],x[5],x[10],x[15])QR(x[1],x[6],x[11],x[12])QR(x[2],x[7],x[8],x[13])QR(x[3],x[4],x[9],x[14])}
  acc^=x[0]+s[0];}
 volatile uint32_t sink=acc;printf("sink=%u\n",sink);return 0;}
