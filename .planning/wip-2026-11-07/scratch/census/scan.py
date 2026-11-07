import sys, os, re
root = sys.argv[1]
def tok(s):
    s = re.sub(r';[^\n]*', '', s)
    out=[]; i=0; n=len(s)
    while i<n:
        c=s[i]
        if c in '()': out.append(c); i+=1
        elif c.isspace(): i+=1
        elif c=='"':
            j=i+1
            while j<n and s[j]!='"':
                j+= 2 if s[j]=='\\' else 1
            out.append(s[i:j+1]); i=j+1
        else:
            j=i
            while j<n and not s[j].isspace() and s[j] not in '()': j+=1
            out.append(s[i:j]); i=j
    return out
def parse(ts):
    st=[[]]
    for t in ts:
        if t=='(': st.append([])
        elif t==')':
            if len(st)>1: x=st.pop(); st[-1].append(x)
        else: st[-1].append(t)
    return st[0]
files=[]
for d in ['lib','prog','tools/test/samples']:
    for dp,dn,fn in os.walk(os.path.join(root,d)):
        for f in fn:
            if f.endswith(('.chiral','.prog','.port')):
                p=os.path.join(dp,f)
                if not os.path.islink(p): files.append(p)
forms={}
lin=set(); 
for p in files:
    try: src=open(p,errors='replace').read()
    except: continue
    forms[p]=parse(tok(src))
    for f in forms[p]:
        if isinstance(f,list) and f and f[0]=='porttype' and len(f)>1: lin.add(f[1])
        if isinstance(f,list) and f and f[0]=='data' and len(f)>2:
            for ct in f[3:]:
                if isinstance(ct,list):
                    for fld in ct[1:]:
                        if isinstance(fld,list) and len(fld)==3 and fld[0]=='1': lin.add(f[1])
def head(t): return t[0] if isinstance(t,list) and t else None
def islin(t):
    if isinstance(t,str): return t in lin
    if head(t) in ('->1','=>1'): return True
    if isinstance(t,list) and t and isinstance(t[0],str): return t[0] in lin
    return False
def isarr(t): return head(t) in ('->','=>','->1','=>1')
hits=[]
def walk_ty(t, where):
    if not isinstance(t,list): return
    if isarr(t):
        items=t[1:]
        if items and head(items[0])=='row': items=items[1:]
        if items:
            bs, cod = items[:-1], items[-1]
            linb=[b for b in bs if isinstance(b,list) and len(b)==3 and b[0]=='1' and islin(b[2])]
            if linb and isarr(cod) and head(cod) in ('->','=>'):
                hits.append((where, linb[0][1], ' '.join(flat(t))[:160]))
    for x in t: walk_ty(x, where)
def flat(t):
    if isinstance(t,str): return [t]
    return ['(']+[y for x in t for y in flat(x)]+[')']
for p,fs in forms.items():
    for f in fs:
        if isinstance(f,list) and head(f) in ('def','declare','extern') and len(f)>2:
            walk_ty(f[2], (os.path.relpath(p,root), head(f), f[1]))
        elif isinstance(f,list):
            walk_ty(f,(os.path.relpath(p,root),'other',str(head(f))))
print('linear names:', len(lin), sorted(lin)[:40])
for h in hits: print(h)
print('hits', len(hits))
