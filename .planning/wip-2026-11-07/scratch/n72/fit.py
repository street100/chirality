import sys, collections
S={'k1':(6,0),'k2':(5,3),'k3':(8,3),'k4':(10,0)}   # steps, heap words per iteration (hand count, N30 §5 rules)
N={'k1':2e8,'k2':2e7,'k3':2e7,'k4':2e8}
d=collections.defaultdict(list)
for l in open(sys.argv[1]):
    n,r,u=l.split(); k=n.split('-')[1]; it=float(n.split('-')[2])
    if it==N[k]: d[k].append(float(r))
for stat in ('min','med','max'):
    ns={}
    for k,v in d.items():
        v=sorted(v); x={'min':v[0],'med':v[len(v)//2],'max':v[-1]}[stat]; ns[k]=x/N[k]*1e9
    cs=ns['k1']/S['k1'][0]; cw=(ns['k2']-S['k2'][0]*cs)/S['k2'][1]
    out=[f"{stat}: ns/iter "+" ".join(f"{k}={ns[k]:.2f}" for k in sorted(ns)), f"  c_step={cs:.3f} ns  c_word={cw:.3f} ns"]
    for k in ('k3','k4'):
        p=S[k][0]*cs+S[k][1]*cw; out.append(f"  predict {k} {p:.2f} vs {ns[k]:.2f}  err {100*(p-ns[k])/ns[k]:+.1f}%")
    for k in ('k2','k3'):
        p=S[k][0]*cs; out.append(f"  steps-only {k} {p:.2f} vs {ns[k]:.2f}  ratio {ns[k]/p:.1f}x")
    print("\n".join(out))
