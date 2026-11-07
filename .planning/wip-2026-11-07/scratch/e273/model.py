W=1<<64
def s(x): x%=W; return x-W if x>=1<<63 else x
M=0xCCCCCCCCCCCCCCCD
def render(n,mult=M,sh=3):
    def q(u): return ((u%W)*(mult%W)>>64)>>sh   # mulhu then logical shr
    def digits(u,depth=0):
        if depth>100: raise RuntimeError('loop')
        return 1 if q(u)==0 else 1+digits(q(u),depth+1)
    if n<0:
        u=(0-n)%W; k=digits(u); cell=[None]*(k+1); cell[0]=45; p=k
    else:
        u=n%W; k=digits(u); cell=[None]*k; p=k-1
    steps=0
    while True:
        qq=q(u); d=(u-10*qq)%W
        if not (0<=p<len(cell)): return ('oob',p)
        cell[p]=(d+48)&0xFF; steps+=1
        if qq==0: break
        u=qq; p-=1
    if any(c is None for c in cell): return ('unwritten',cell)
    if any(not(0<=c<256) for c in cell): return ('wide',cell)
    return bytes(cell).decode('latin1')
IMIN=-(1<<63); IMAX=(1<<63)-1
rows=[('R1',IMIN),('R2',IMIN+1),('R3',IMAX),('R4',0),('R4',-1),('R4',1)]
for k in range(1,19):
    for v in (10**k-1,10**k,-(10**k-1),-(10**k)): rows.append(('R5',v))
print(len(rows),'rows')
for name,(m,sh) in {'base':(M,3),'MM mult-1':(M-1,3),'MS shift4':(M,4),'MP mult+1':(M+1,3)}.items():
    red=[(r,v) for r,v in rows if render(v,m,sh)!=str(v)]
    groups=sorted(set(r for r,_ in red))
    print(name,'red',len(red),'groups',groups, 'R4 red:',[v for r,v in red if r=='R4'], 'kinds',sorted(set(str(type(render(v,m,sh)).__name__)+(render(v,m,sh)[0] if isinstance(render(v,m,sh),tuple) else '') for r,v in red)))
    if name!='base':
        r5=[v for r,v in red if r=='R5']; print('  R5 red values:',r5[:40], len(r5))
