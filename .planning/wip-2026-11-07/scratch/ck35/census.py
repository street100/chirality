import subprocess, sys, re, collections
REV = sys.argv[1] if len(sys.argv) > 1 else 'HEAD'
REPO = '/workspace/chirality'
def git(*a): return subprocess.run(['git','-C',REPO,*a],capture_output=True,text=True).stdout
files = [l.split(':',1)[1] for l in git('grep','-l','-E',r'\(type [0-9]+\)',REV,'--','lib','prog').split()]
files = [f for f in files if re.search(r'\.(chiral|prog|port|manifest)$', f)]
def toks(s):
    i=0; n=len(s)
    while i<n:
        c=s[i]
        if c==';':
            while i<n and s[i]!='\n': i+=1
        elif c in ' \t\r\n': i+=1
        elif c in '()': yield c; i+=1
        elif c=='"':
            j=i+1
            while j<n and s[j]!='"':
                j+= 2 if s[j]=='\\' else 1
            yield ('STR',s[i:j+1]); i=j+1
        else:
            j=i
            while j<n and s[j] not in ' \t\r\n();"': j+=1
            yield s[i:j]; i=j
def parse(s):
    stack=[[]]
    for t in toks(s):
        if t=='(': stack.append([])
        elif t==')':
            x=stack.pop(); stack[-1].append(x)
        else: stack[-1].append(t)
    return stack[0]
ARROWS={'->','=>','->1','=>1'}
def is_tyuniv(t): return isinstance(t,list) and len(t)==2 and t[0]=='type'
def binders(ty):
    out=[]
    while isinstance(ty,list) and ty and ty[0] in ARROWS:
        items=ty[1:]
        if items and isinstance(items[0],list) and items[0] and items[0][0]=='row': items=items[1:]
        for b in items[:-1]:
            if isinstance(b,list) and len(b)==3 and b[0] in ('0','1','w') and isinstance(b[1],str):
                out.append((b[0],b[1],b[2]))
            else: out.append(('w','_',b))
        ty=items[-1]
    return out
def mentions(t,vs):
    if isinstance(t,str): return t in vs
    if isinstance(t,tuple): return False
    return any(mentions(x,vs) for x in t)
sigs={}; tybinders=0; data=[]
for f in files:
    for form in parse(git('show',f'{REV}:{f}')):
        if not (isinstance(form,list) and form and form[0] in ('def','declare','extern','data')): continue
        if form[0]=='data':
            if len(form)>2 and isinstance(form[2],list) and form[2]:
                ps=[p[-2] for p in form[2] if isinstance(p,list) and is_tyuniv(p[-1])]
                if ps:
                    omega=False
                    for c in form[3:]:
                        if not isinstance(c,list): continue
                        for fl in c[1:]:
                            if isinstance(fl,list) and len(fl)==2 and mentions(fl[1],ps): omega=True
                            if isinstance(fl,list) and len(fl)==3 and fl[0]=='w' and mentions(fl[2],ps): omega=True
                    data.append((f,form[1],ps,omega))
            continue
        if len(form)<3: continue
        bs=binders(form[2])
        tv=[n for q,n,t in bs if is_tyuniv(t)]
        if not tv: continue
        tybinders+=len(tv)
        nonone=[(q,n) for q,n,t in bs if not is_tyuniv(t) and q!='1' and mentions(t,tv)]
        omega=[(q,n) for q,n,t in bs if not is_tyuniv(t) and q=='w' and mentions(t,tv)]
        one=[(q,n) for q,n,t in bs if not is_tyuniv(t) and q=='1' and mentions(t,tv)]
        sigs[(f,form[1])]=dict(kind=form[0],tv=tv,nonone=nonone,omega=omega,one=one)
print('rev',REV,'files',len(files))
print('type binders in signatures',tybinders)
print('polymorphic signatures (file,name)',len(sigs),'distinct names',len({n for _,n in sigs}))
print('with a binder over a variable at quantity other than 1',sum(1 for s in sigs.values() if s['nonone']))
print('  of which at omega',sum(1 for s in sigs.values() if s['omega']))
print('with a quantity-1 binder over a variable',sum(1 for s in sigs.values() if s['one']))
print('without:',sorted(n for (f,n),s in sigs.items() if not s['nonone']))
print('parametric data',len(data),'with a parameter in an omega field',sum(1 for d in data if d[3]))
print('  without:',[d[1] for d in data if not d[3]])
print('q1 binder sigs:',[(k,s['one'],s['omega']) for k,s in sigs.items() if s['one']])
# omega binder directly at a bare variable vs only via a data type over it
direct=0
for (f,n),s in sigs.items():
    pass
