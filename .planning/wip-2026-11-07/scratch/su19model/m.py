import random
W=1<<64
def s(x): x%=W; return x-W if x>=1<<63 else x
def ediv(a,b): q=a//b if b>0 else -((a)//(-b)); return q   # b>0 only used: floor == Euclidean
def emod(a,b): return a-b*ediv(a,b)
class Over(Exception): pass
def run(n, digits, fill, neg_mag, intmin_arm=False):
    if intmin_arm and n==-(1<<63): return "-9223372036854775808"
    if n==0 and not neg_mag[1]: return "0"
    if n<0:
        u=neg_mag[0](n); k=digits(u); cell=[None]*(k+1); cell[0]='-'; fill(cell,u,k)
    else:
        k=digits(n); cell=[None]*k; fill(cell,n,k-1)
    if None in cell: raise Over("unwritten")
    return "".join(cell)
def put(cell,p,v):
    if not (0<=p<len(cell)): raise Over("write at %d"%p)
    cell[p]=v
# today's helpers: signed, Euclidean
def dig_old(n):
    return 1 if n<10 else 1+dig_old(s(ediv(n,10)))
def fill_old(c,n,p,steps=[0]):
    for _ in range(200):
        put(c,p,chr(emod(n,10)+48)); q=ediv(n,10)
        if q==0: return
        n=q; p-=1
    raise Over("no exit")
# Shape C
def mk(M,sh):
    def q(u): return ((u*M)>>64)>>sh
    def dig(u): return 1 if q(u)==0 else 1+dig(q(u))
    def fill(c,u,p):
        while True:
            qq=q(u); d=(u-10*qq)%W
            put(c,p,chr(d+48) if d<10 else "?")
            if qq==0: return
            u=qq; p-=1
    return dig,fill
M=0xCCCCCCCCCCCCCCCD
# Shape B: peel last digit signed
def runB(n):
    if n>=0: return run(n,dig_old,fill_old,(None,False))
    q=ediv(n,10); r=emod(n,10); last=(10-r)%10; hi=s(s(0-q)-(1 if r!=0 else 0))
    head = "" if hi==0 else run(hi,dig_old,fill_old,(None,False))
    return "-"+head+chr(last+48)
edges=[0,1,-1,9,-9,10,-10,(1<<63)-1,-(1<<63),-(1<<63)+1]+[s(x) for k in range(1,19) for x in (10**k-1,10**k,-(10**k-1),-(10**k))]
random.seed(7); vals=edges+[s(random.getrandbits(64)) for _ in range(200000)]
def check(name,f,vs):
    bad=[]
    for v in vs:
        try: out=f(v)
        except (Over,RecursionError) as e: out="FAULT:%s"%e
        if out!=str(v): bad.append((v,out))
    print(name,"mismatch",len(bad),"of",len(vs), bad[:2])
neg=lambda n:(0-n)%W
check("today", lambda v: run(v,dig_old,fill_old,(lambda n:s(0-n),False)), edges)
check("A intmin arm", lambda v: run(v,dig_old,fill_old,(lambda n:s(0-n),False),True), vals)
check("B peel", runB, vals)
dC,fC=mk(M,3); check("C", lambda v: run(v,dC,fC,(neg,True)), vals)
for nm,(m,sh) in {"C M-1":(M-1,3),"C M+1":(M+1,3),"C sh4":(M,4)}.items():
    d,f=mk(m,sh)
    def g(v,d=d,f=f):
        out=run(v,d,f,(neg,True))
        if any(not('0'<=ch<='9') for ch in out.lstrip('-')): return "BADBYTE"
        return out
    check(nm,g,edges)
print("GM: M*10-2^67 =", M*10-(1<<67))
for nm,(m,sh) in {"M-1":(M-1,3),"sh4":(M,4)}.items():
    d,f=mk(m,sh)
    for v in [-(1<<63), -(1<<63)+1, (1<<63)-1, 0]:
        out=run(v,d,f,(neg,True)); print(nm, v, out, out==str(v))
