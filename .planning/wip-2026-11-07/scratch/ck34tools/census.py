import os, re, sys
M=2**63
def wrap(x): return (x+M)%(2*M)-M
def strip(s):
    out=[];i=0;n=len(s)
    while i<n:
        c=s[i]
        if c==';':
            while i<n and s[i]!='\n': i+=1
            continue
        if c=='"':
            i+=1
            while i<n and s[i]!='"':
                if s[i]=='\\': i+=1
                i+=1
            i+=1; out.append('""'); continue
        out.append(c); i+=1
    return ''.join(out)
def forms(s):
    for m in re.finditer(r'\(refine\b', s):
        d=0;j=m.start()
        while j<len(s):
            if s[j]=='(': d+=1
            elif s[j]==')':
                d-=1
                if d==0: break
            j+=1
        yield m.start(), s[m.start():j+1]
def toks(f):
    return re.findall(r'\(|\)|[^\s()]+', f)
def parse(t):
    st=[[]]
    for x in t:
        if x=='(': st.append([])
        elif x==')': y=st.pop(); st[-1].append(y)
        else: st[-1].append(x)
    return st[0][0]
def analyse(f):
    e=parse(toks(f)); atoms=e[2:]
    lo=hi=None; ex=[]; sym=False; n=0
    for a in atoms:
        if not isinstance(a,list) or len(a)!=2: continue
        op,v=a; n+=1
        if isinstance(v,list) or not re.fullmatch(r'-?\d+',v): sym=True; continue
        k=wrap(int(v))
        if op=='>=': lo=k if lo is None else max(lo,k)
        elif op=='>': lo=wrap(k+1) if lo is None else max(lo,wrap(k+1))
        elif op=='<=': hi=k if hi is None else min(hi,k)
        elif op=='<': hi=wrap(k-1) if hi is None else min(hi,wrap(k-1))
        elif op=='<>': ex.append(k)
    empty=False
    if lo is not None and hi is not None:
        if hi<lo: empty=True
        elif hi-lo+1<=len(ex) and all(x in ex for x in range(lo,hi+1)): empty=True
    return n,sym,empty
for scope in sys.argv[1:]:
    tot=0;files=set();syms=0;emp=[]
    for root,_,fs in os.walk(scope):
        for fn in fs:
            if not fn.endswith(('.chiral','.prog','.port','.manifest')): continue
            p=os.path.join(root,fn); s=strip(open(p,errors='ignore').read())
            for pos,f in forms(s):
                n,sym,e=analyse(f)
                if n==0: continue
                tot+=1;files.add(p);syms+=sym
                if e: emp.append((p,s[:pos].count('\n')+1))
    print(scope,tot,len(files),syms,emp)
