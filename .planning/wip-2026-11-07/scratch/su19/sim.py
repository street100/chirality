MASK=(1<<64)-1
M=0xCCCCCCCCCCCCCCCD
print("m*10-2^67 =", M*10-(1<<67), " signed M =", M-(1<<64))
def mulhu(a,b): return ((a&MASK)*(b&MASK))>>64
def q10(u,m=M,s=3): return mulhu(u,m)>>s
def render(n,m=M,s=3):
    neg = n<0
    u = (0-n)&MASK if neg else n
    def digits(u):
        q=q10(u,m,s); return 1 if q==0 else 1+digits(q)
    L = digits(u)+(1 if neg else 0)
    cell=['?']*L
    if neg: cell[0]='-'
    pos=L-1; x=u
    while True:
        q=q10(x,m,s); d=(x-q*10)&MASK
        if not (0<=pos<L): return 'OOB'
        if not (0<=d<=9): return 'BADDIGIT'
        cell[pos]=chr(48+d); 
        if q==0: break
        x=q; pos-=1
    return ''.join(cell)
IMIN=-(1<<63); IMAX=(1<<63)-1
vals=[IMIN,IMIN+1,IMAX,0,-1,1,9,10,-10,99,100,-9,10**18-1,10**18,-(10**18),-(10**18)+1]
import random; random.seed(1)
vals+= [random.randint(IMIN,IMAX) for _ in range(200000)]
bad=[v for v in vals if render(v)!=str(v)]
print("C bad:",len(bad), "INT_MIN ->", render(IMIN), len(render(IMIN)))
# exhaustive-ish check of q10 exactness on boundaries
import itertools
for u in [0,1,9,10,11,(1<<63),(1<<64)-1,(1<<63)-1,(1<<64)-10]+[10**k+e for k in range(20) for e in (-1,0,1)]:
    u&=MASK; assert q10(u)==u//10, u
print("q10 exact on boundaries")
for name,m,s in [("M-1",M-1,3),("shift4",M,4),("M+1",M+1,3)]:
    b=[v for v in vals[:16] if render(v,m,s)!=str(v)]
    print(name, "boundary rows red:", [ (v,render(v,m,s)) for v in b][:4])
# Shape B check: peel last digit in signed Euclidean domain
def ediv(a,b):
    q=a//b; r=a-q*b  # python floor; for b>0 floor==euclid
    return q,r
def renderB(n):
    if n>=0: return str(n)
    q,r=ediv(n,10); last=(10-r)%10; hi=-q-(1 if r!=0 else 0)
    return '-'+(str(hi) if hi>0 else '')+str(last)
print("B bad:", sum(1 for v in vals if renderB(v)!=str(v)))
