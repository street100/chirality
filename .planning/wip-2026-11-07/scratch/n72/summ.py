import sys, collections
d=collections.defaultdict(list)
for l in open(sys.argv[1]):
    n,r,u=l.split(); d[n].append((float(r),float(u)))
for n in sorted(d):
    rs=sorted(x[0] for x in d[n]); us=sorted(x[1] for x in d[n]); m=len(rs)
    print(f"{n:18s} n={m} real min {rs[0]:.3f} med {rs[m//2]:.3f} max {rs[-1]:.3f}  user min {us[0]:.3f} med {us[m//2]:.3f}")
