W=1<<64
M=0xCCCCCCCCCCCCCCCD
print("M signed", M-W, "M*10-2^67", M*10-(1<<67), "cond <=2^3", M*10-(1<<67)<=8, (1<<67)<=M*10)
def s(x): x%=W; return x-W if x>=1<<63 else x
def mulhu(a,b): return ((a%W)*(b%W))>>64
def shr(a,k): return (a%W)>>k
def render(n,m,sh):
    n=s(n)
    neg = n<0
    u = (0-n)%W if neg else n%W
    def q(x): return shr(mulhu(x,m),sh)
    # count
    k=1; x=u
    while q(x)!=0:
        x=q(x); k+=1
        if k>100: return None
    size=k+1 if neg else k
    cell=[None]*size
    if neg: cell[0]=45
    p = k if neg else k-1
    x=u
    while True:
        qq=q(x); d=(x-10*qq)%W
        if not (0<=p<size): return "OOB"
        cell[p]=(d+48)&255
        if qq==0: break
        x=qq; p-=1
    return bytes(cell)
IMIN=-(1<<63); IMAX=(1<<63)-1
vals=[IMIN+1,IMAX,0,-1,1]
for k in range(1,19):
    vals += [10**k-1, 10**k, -(10**k-1), -(10**k)]
vals.append(IMIN)
print(len(vals))
gold=[str(v).encode() for v in vals]
for name,m,sh in [("base",M,3),("MM",M-1,3),("MS",M,4),("MP",M+1,3)]:
    red=[str(v) for v,g in zip(vals,gold) if render(v,m,sh)!=g]
    print(name,len(red),red[:6])
# exhaustive-ish random check base
import random
random.seed(3)
bad=0
for _ in range(200000):
    v=random.randrange(-(1<<63),1<<63)
    if render(v,M,3)!=str(v).encode(): bad+=1
print("random bad",bad)
