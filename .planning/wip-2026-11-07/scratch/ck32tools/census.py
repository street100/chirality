import sys, subprocess, re, collections
root = sys.argv[1]
roots = sys.argv[2:]
files = subprocess.run(["git","-C",root,"ls-files"]+roots, capture_output=True, text=True).stdout.split()
files = [f for f in files if f.endswith((".chiral",".prog",".port",".manifest"))]

def tok(s):
    i=0; n=len(s); line=1
    while i<n:
        c=s[i]
        if c=='\n': line+=1; i+=1
        elif c in ' \t\r': i+=1
        elif c==';':
            while i<n and s[i]!='\n': i+=1
        elif c in '()': yield (c,line); i+=1
        elif c=='"':
            j=i+1
            while j<n and s[j]!='"':
                if s[j]=='\\': j+=1
                if s[j]=='\n': line+=1
                j+=1
            yield ('"STR', line); i=j+1
        else:
            j=i
            while j<n and s[j] not in ' \t\r\n();"': j+=1
            yield (s[i:j],line); i=j
def parse(s):
    stack=[[]]
    for t,l in tok(s):
        if t=='(':
            stack.append([('@',l)])
        elif t==')':
            if len(stack)>1:
                x=stack.pop(); stack[-1].append(x)
        else: stack[-1].append(t)
    return stack[0]
def line(x): return x[0][1] if isinstance(x,list) and x and isinstance(x[0],tuple) else None
def items(x): return x[1:] if isinstance(x,list) and x and isinstance(x[0],tuple) else x

forms={}
for f in files:
    try: forms[f]=parse(open(f"{root}/{f}",encoding='utf-8',errors='replace').read())
    except Exception as e: print("ERR",f,e,file=sys.stderr)
# constructors: (data Name params ctor...) ctor = (cname field...) field=(q name ty) | (name ty)
ctor_data={}; data_ctors=collections.defaultdict(dict)
def walk_top(x, fn):
    if isinstance(x,list):
        fn(x)
        for y in items(x): walk_top(y,fn)
def collect(x):
    it=items(x)
    if it and it[0]=='data' and len(it)>=3 and isinstance(it[1],str):
        dn=it[1]
        for c in it[3:]:
            ci=items(c)
            if isinstance(c,list) and ci and isinstance(ci[0],str):
                q1=[]
                for fl in ci[1:]:
                    fi=items(fl)
                    if isinstance(fl,list) and len(fi)==3 and fi[0]=='1': q1.append(fi[1])
                data_ctors[dn][ci[0]]=q1
                ctor_data.setdefault(ci[0],set()).add(dn)
for f,fs in forms.items():
    for x in fs: walk_top(x,collect)
linear={d for d,cs in data_ctors.items() if any(cs.values())}
res=collections.Counter(); hits=[]; donly=[]
def cases(f):
    def fn(x):
        it=items(x)
        if it and it[0]=='case' and len(it)>=3:
            arms=it[2:]
            named=[]; dflt=None
            for a in arms:
                ai=items(a)
                if not isinstance(a,list) or not ai: continue
                p=ai[0]
                if p=='_': dflt=a
                elif isinstance(p,list) and items(p) and isinstance(items(p)[0],str): named.append(items(p)[0])
                elif isinstance(p,str): named.append(p)
            if dflt is None: return
            res['default arms']+=1
            if not named:
                donly.append((f,line(x),it[1] if isinstance(it[1],str) else (items(it[1])[0] if isinstance(it[1],list) and items(it[1]) else '?'))); res['default-only']+=1; return
            ds=set()
            for n in named: ds|=ctor_data.get(n,set())
            ds={d for d in ds if all(n in data_ctors[d] for n in named)}
            if not ds: res['unresolved']+=1; print('UNRES',f,line(x),named); return
            if len(ds)>1: res['ambiguous']+=1; print('AMB',f,line(x),sorted(ds),[d in linear for d in sorted(ds)])
            for d in ds:
                if d in linear:
                    res['over linear data']+=1
                    unc=[c for c in data_ctors[d] if c not in named]
                    bad=[(c,data_ctors[d][c]) for c in unc if data_ctors[d][c]]
                    if bad: res['refused (q1 field in covered ctor)']+=1; hits.append((f,line(x),d,bad))
                pass
    return fn
for f,fs in forms.items():
    for x in fs: walk_top(x,cases(f))
print(dict(res)); print("linear data:",len(linear))
for h in hits: print("HIT",*h)
for dd in donly: print("DONLY",*dd)
