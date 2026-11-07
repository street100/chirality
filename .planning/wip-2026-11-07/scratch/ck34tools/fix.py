import sys
p=sys.argv[1]; s=open(p).read()
def rep(a,b):
    global s
    assert s.count(a)==1, (s.count(a), a[:80])
    s=s.replace(a,b)
rep("status: draft","status: audited")
rep("`check-ratoms` `:1612-1626`","`check-ratoms` `:1612-1624`")
rep("a Pi domain (`lib/typing/kernel.chiral:1032-1039`), an annotation (`:1116-1125`) | as cited |",
    "a data parameter's kind (`:687`), a Pi domain (`lib/typing/kernel.chiral:1032-1039`) and codomain (`:1055`), an annotation (`:1113-1125`), a type constructor's argument (`check-tparams` `:1248`, through `check-body`'s default arm to `subsume`, `:1157`), and a manifest's `require` type (`lib/surface/parse.chiral:894`) | as cited |")
rep("written: `def`, `declare`, `extern`, data field, Pi domain and annotation,\n  since all six reach",
    "written: `def`, `declare`, `extern`, data field and parameter, Pi domain and\n  codomain, type argument, annotation and manifest `require`, since all of them reach")
rep("One formation site serves all six places a type is","One formation site serves every place a type is")
rep("RESOLVED: dedicated | requirement 1 counts arms (`docs/arcs/checker-core-arc.md:142-146`),",
    "RESOLVED: dedicated | each malformation of a written refinement already has its own arm (`lib/typing/diag.chiral:105-107`), and `Judg` is the sum for checks whose only evidence is the refused form (`:94-98`), which a written empty refinement is; requirement 1 counts arms (`docs/arcs/checker-core-arc.md:142-146`),")
rep("(`docs/arcs/parts/checker-core-CK27.md`, §6)","(`docs/arcs/parts/checker-core-CK27.md:243`, §5, sized in §6 at `:289`)")
rep("at every def, declare, extern, field, Pi domain and annotation;","at every place a type is written, through infer's t-refine arm;")
rep("PRB-133) | checker-core |`","PRB-133) | SH |`")
rep("| law | none | internal |","| law | Liquid Haskell refuses an explicit `False` against a constant's body (LHI2410, FD-152 row 21) | internal |")
rep("`| E<NN> | CK | lib/typing/kernel.chiral | design | checker-core |`",
    "`| E<NN> | kernel | design | An uninhabitable refinement is refused where it is written: check-refine folds the atoms it has judged from c-top and refuses an is-empty constraint as jg-refine-empty, rendered `refinement holds no value`; narrowing, entails and satisfies unchanged. Check: rows R1 the punch fixture, R2 the inverted interval, R3 the data field, R4 the extern result, each refused; A1 the `{1}` control into `p0` and A2 the guarded case that narrows to empty, each admitted; one mutant, the emptiness test answering false, R1 to R4 accepted; the fixture's gtf-ka row at prog/gate-test-floor.chiral:235 removed; gate home settled in the SPEC; BUILD RULE `C1 == C2` | `checker-core/CK34` | SH |`")
open(p,'w').write(s)
