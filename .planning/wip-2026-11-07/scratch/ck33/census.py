import os,re,collections,sys
def sexp(s,i):
    # read balanced sexp or atom starting at i (skip ws)
    while s[i].isspace(): i+=1
    if s[i]=='(':
        d=0;j=i
        while True:
            c=s[j]
            if c=='(': d+=1
            elif c==')':
                d-=1
                if d==0: return s[i:j+1]
            elif c=='"':
                j+=1
                while s[j]!='"':
                    if s[j]=='\\': j+=1
                    j+=1
            j+=1
    m=re.match(r'[^\s()]+',s[i:]); return m.group(0)
files=[];types=collections.Counter();ex=collections.defaultdict(list)
for root in ['lib','prog','tools/test/samples']:
    for dp,dn,fn in os.walk(root):
        for f in fn:
            p=os.path.join(dp,f)
            try: s=open(p,errors='replace').read()
            except: continue
            # strip comments
            s2=re.sub(r';[^\n]*','',s)
            md=re.search(r'\(declare\s+compile-main\s',s2); mf=re.search(r'\(def\s+compile-main\s',s2)
            if not (md or mf): continue
            m=md or mf
            t=' '.join(sexp(s2,m.end()).split())
            files.append(p);types[t]+=1;ex[t].append(p)
print(len(files))
for t,c in types.most_common(): print(c,t, ex[t][0] if c<3 else '')
