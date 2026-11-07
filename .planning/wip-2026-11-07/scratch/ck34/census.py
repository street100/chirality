import os,re,sys
M=2**63
def wrap(v): return (v+M)%(2*M)-M
def forms(text):
    i=0
    while True:
        j=text.find('(refine',i)
        if j<0: return
        d=0;k=j
        while k<len(text):
            if text[k]=='(': d+=1
            elif text[k]==')':
                d-=1
                if d==0: break
            k+=1
        yield j,text[j:k+1]; i=j+1
tot=0;files=set();empty=[];sym=0;roots=sys.argv[1:]
for r in roots:
  for dp,dn,fn in os.walk(r):
    for f in fn:
      if not f.endswith(('.chiral','.prog','.port','.manifest')): continue
      p=os.path.join(dp,f); t=open(p,errors='replace').read()
      for j,s in forms(t):
        line=t.count('\n',0,j)+1
        pre=t[t.rfind('\n',0,j)+1:j]
        if ';' in pre or '"' in pre: continue
        atoms=re.findall(r'\((>=|>|<=|<|<>)\s+(-?\d+|[^\s()]+)\)',s)
        if not atoms: continue
        tot+=1; files.add(p)
        lo=hi=None; ex=[]; hassym=False
        for op,v in atoms:
            if not re.match(r'-?\d+$',v): hassym=True; continue
            k=int(v)
            if op=='>=': lo=k if lo is None else max(lo,k)
            if op=='>': kk=wrap(k+1); lo=kk if lo is None else max(lo,kk)
            if op=='<=': hi=k if hi is None else min(hi,k)
            if op=='<': kk=wrap(k-1); hi=kk if hi is None else min(hi,kk)
            if op=='<>': ex.append(k)
        if hassym: sym+=1
        if lo is not None and hi is not None and (hi<lo or (hi-lo+1<=len(ex) and all(x in ex for x in range(lo,hi+1)))):
            empty.append(f"{p}:{line} {s[:90]}")
print("refine forms with atoms:",tot,"files:",len(files),"with a symbolic atom:",sym)
print("decided empty:",len(empty)); print("\n".join(empty))
