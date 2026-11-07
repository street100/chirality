import sys
p='docs/arcs/parts/substrate-floor-SU19.md'
t=open(p).read()
def rep(a,b,count=1):
    global t
    n=t.count(a)
    assert n==count, (a[:60], n)
    t=t.replace(a,b)
rep("status: draft\n","status: audited\n")
rep("(`docs/banks/attack-position.md:60-83`), swept against `E84`. Its fifteen\n  classes",
    "(`docs/banks/attack-position.md:60-86`), swept against `E84`. Its eighteen\n  classes")
rep("`nb-rb-cg` at `lib/lowering/tal/sys.chiral:1775` and `:1847`",
    "`nb-rb-cg` at `lib/lowering/tal/sys.chiral:1671`; the working tree's uncommitted edit to that file moves the call to `:1775` and adds a second at `:1847`")
rep("`mulhu` emitted at `lib/lowering/x64/mach.chiral:315`, `:379`",
    "`mulhu` stated at `lib/lowering/x64/mach.chiral:315` and emitted at `:379`")
rep("no phase: punch fixtures are swept by none (`tools/test/samples/punch/README.md:3-4`)",
    "no phase: Phase 7 skips the punch directory (`tools/test/samples/punch/README.md:3-4`) and Phase 12 sweeps its `reject_*` fixtures alone (`tools/test/test-floor.sh:18`, `:44`), so nothing runs a `runs_*` one")
rep("(`docs/banks/attack-position.md:100-103`)","(`docs/banks/attack-position.md:103-107`)")
rep("Filed 2026-11-07 as PRB-141 in `records/lenses/problems.md`, unowned",
    "Filed 2026-11-07 as PRB-141 at `records/lenses/problems.md:1975`, unowned; an unrelated row reuses the id at `:1989`")
rep("(`docs/banks/attack-position.md:60-83`). CWE numbers","(`docs/banks/attack-position.md:60-86`). CWE numbers")
rep("PRB-141 holds it, unowned","PRB-141 holds it (`records/lenses/problems.md:1975`), unowned")
rep("Shard 1 lists neither (`docs/banks/attack-position.md:67-83`)","Shard 1 lists neither (`docs/banks/attack-position.md:67-86`)")
# three sweep rows the shard gained after the sweep
anchor="| a builder appended into itself while it grows | none pinned | no append | construction |\n"
assert t.count(anchor)==1
new=anchor+(
"| a size pass and a fill that disagree | none pinned | **the defect**: `nb-digits` exits on a signed compare (`bytes.chiral:261`) and `nb-fill` on a zero quotient (`:281-283`), and at `INT_MIN` the count says 1 while the fill never ends | construction: both helpers walk one sequence `q(u)` under one exit test, `q =i 0`; gate rows at `INT_MIN` and every power of ten, where a count off by one leaves a byte unwritten or writes outside the cell |\n"
"| a linear handle dropped through a `(_ …)` case arm | 404 | no linear handle: the argument is an `I64` and the cell is returned once | construction |\n"
"| a failed allocation anywhere else ends the process | 789 | the routine allocates once, the cell above | limit: the arena's, `SU5` and `SU6`, as the failed-allocation row above |\n")
t=t.replace(anchor,new)
open(p,'w').write(t)
print("ok")
