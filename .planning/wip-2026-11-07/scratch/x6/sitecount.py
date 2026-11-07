import sys,re
for f in sys.argv[1:]:
    d=open(f,'rb').read()
    trap=len(re.findall(rb'\x48\x3b\x0d....\x76\x02\x0f\x0b',d,re.S))
    grow=[m.start() for m in re.finditer(rb'\x48\x3b\x0d....\x76\x07\xe8',d,re.S)]
    cell=sum(1 for s in grow if d[s-7:s-4]==b'\x48\x8d\x88')
    print(f"{f.split('/')[-1]}: trapping sites (x-alo/x-bnw) {trap}  growing sites {len(grow)} = cell (x-galo) {cell} + byte (x-gbnw) {len(grow)-cell}")
