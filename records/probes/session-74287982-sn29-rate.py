# min mean time per connect an adversary peer can force, by reset rule
import itertools
CAP=1024; N=10  # cap = 2^N beats
def delay(f): return min(2**(f-1),CAP)
def edges(rule,R):
    E=[]
    for f in range(0,N+2):
        for j in range(0,N+3):  # hold j*R beats (+1 beat for the link itself)
            h=j*R+1
            if rule=='reset': g=(0 if j>=1 else f)+1
            else: g=max(0,f-j)+1
            g=min(g,N+1)
            E.append((f,g,h+delay(g)))
    return E
def neg_cycle(E,lam):
    V=range(0,N+2); d={v:0.0 for v in V}
    for _ in range(len(V)+1):
        ch=False
        for a,b,w in E:
            if d[a]+w-lam<d[b]-1e-9: d[b]=d[a]+w-lam; ch=True
        if not ch: return False
    return True
def minratio(E):
    lo,hi=0,1e6
    for _ in range(60):
        mid=(lo+hi)/2
        if neg_cycle(E,mid): hi=mid
        else: lo=mid
    return lo
for rule,R in [('reset',64),('reset',1024),('reset',2048),('reset',10*1024),('decay',64),('decay',1024)]:
    print(rule,R,round(minratio(edges(rule,R)),1))
