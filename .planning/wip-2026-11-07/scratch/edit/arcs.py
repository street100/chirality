import sys
R = '/workspace/chirality/'
def sub(text, old, new, count=1):
    n = text.count(old)
    if n != count:
        sys.exit(f'match count {n} != {count} for: {old[:90]!r}')
    return text.replace(old, new)
def insert_after_line(text, prefix, newrow):
    lines = text.split('\n')
    idx = [i for i, l in enumerate(lines) if l.startswith(prefix)]
    if len(idx) != 1: sys.exit(f'prefix {prefix} matched {len(idx)}')
    lines.insert(idx[0] + 1, newrow)
    return '\n'.join(lines)
def rw(path, fn):
    p = R + path
    t = open(p).read()
    t2 = fn(t)
    open(p, 'w').write(t2)

P = '`tools/test/samples/punch/'

# ---------------- checker-core
CK32 = ("| `checker-core/CK32` | a wildcard arm over a linear sum discharges the fields of the constructors it covers. "
"`records/lenses/problems.md` PRB-130. `case-with-default` (`lib/typing/kernel.chiral:1527-1535`) checks the default body and joins its usage, "
"and no step charges the fields of the constructors the `_` stands for, while a named arm binds its fields through `proc-branch2` (`:1481`) "
"and the punch run found field-binder accounting refusing every named-pattern mismatch it aimed at. "
"Measured 2026-11-06: `(case r ((sp-err m) 1) (_ 0))` over a `socketpair` result bound at `1` checks clean and drops two `Sock`s "
f"({P}reject_wildcard_arm_drops_linear.prog`), and `(case (pool-create 4096) (_ 0))` drops the `Pool` its result carries "
f"({P}reject_wildcard_arm_drops_pool.prog`). "
"**Wanted**: a default arm over a linear scrutinee refused unless every constructor it covers carries no linear field, "
"both fixtures refused under an assertion beside a named-arm control. **Blocking condition**: none measured "
"| G5 | law | connect | 1, 3 | open | `unminted` |")
CK33 = ("| `checker-core/CK33` | the entry argument's refinement is trusted. `records/lenses/problems.md` PRB-132. "
"`prog/compiler.prog:18` hands `compile-all` the entry name `\"compile-main\"`, and the checked domain of that entry is a promise nobody proves: "
"measured 2026-11-06 by the punch run, a `compile-main` typed `(=> (refine I64 (> 100)) I64)` is accepted and runs with `n = 0` "
f"({P}runs_entry_refinement_trusted.prog`). "
"**Wanted**: either an entry domain carrying a refinement refused at check, or a guard at the entry that stops the program on an argument outside it, "
"the choice stated, and the fixture judged under an assertion. **Blocking condition**: none measured "
"| G3 | law | new | 3 | open | `unminted` |")
CK34 = ("| `checker-core/CK34` | an uninhabitable refinement is accepted. `records/lenses/problems.md` PRB-133, beside PRB-17 under `CK10`. "
"`is-empty` (`lib/typing/refine.chiral:63`) decides an empty `Constraint`, and its one caller is `entails` (`:93-97`), which answers true from an empty antecedent; "
"no site where a refinement is written asks it. Measured 2026-11-06 by the punch run: a binder typed `(refine I64 (>= 0) (<= 0) (<> 0))` is accepted "
"and its body passes `0` to a `(> 0)` consumer "
f"({P}reject_uninhabitable_refinement.prog`). "
"**Wanted**: a refinement `is-empty` decides empty refused where it is written, the fixture refused under an assertion beside an inhabited control. "
"**Blocking condition**: none measured. PRB-17's wrap at the I64 maximum stays `CK10`'s "
"| G3 | law | connect | 3 | open | `unminted` |")

def ck(t):
    t = sub(t, "so `CK16` is the same work counted once | G4 | law | connect | 1, 3 | built | `E7` |",
        "so `CK16` is the same work counted once. ⚑ 2026-11-06: a second cause, the `_ (pos-ok)` arm at `lib/surface/data.chiral:283` takes `t-ann`, "
        "so a field written `(the (type 0) (-> Bad I64))` passes the walk and fails only at lowering "
        f"({P}reject_positivity_the_annotation.prog`, `reject_positivity_the_in_param.prog`, PRB-134) | G4 | law | connect | 1, 3 | built | `E7` |")
    t = sub(t, "so neither waits on this row | G5 | law | new | 1, 3 | designed | `unminted` |",
        "so neither waits on this row. ⚑ 2026-11-06: the escape needs no closure. Application scales usage by the seat quantity and a call result has no binder to count, "
        "so `(drop Fd (adopt-fd 5))` drops a minted `Fd`, `use2` closes one twice and a partial application bound at ω is applied twice, "
        "and a type variable at ω is instantiated at a linear type "
        f"({P}reject_unbound_linear_drop_at_omega.prog`, `reject_unbound_linear_used_twice.prog`, `reject_partial_app_bound_omega.prog`); "
        "PRB-101 is wider again than `records/concurrency.md` CN-02 narrowed it | G5 | law | new | 1, 3 | designed | `unminted` |")
    t = insert_after_line(t, "| `checker-core/CK31` |", CK32 + "\n" + CK33 + "\n" + CK34)
    t = sub(t, "Thirty-one rows. Eighteen carry", "Thirty-four rows. Eighteen carry")
    t = sub(t, "2026-10-03, and eleven are unminted. Ids spell `CK`.", "2026-10-03, and fourteen are unminted. Ids spell `CK`.")
    t = sub(t, "Run 2026-09-18 against the table above, re-run 2026-10-01 when `CK21` to\n`CK28` opened, and again 2026-10-03 when `CK29` and `CK30` opened.",
        "Run 2026-09-18 against the table above, re-run 2026-10-01 when `CK21` to\n`CK28` opened, again 2026-10-03 when `CK29` and `CK30` opened, and again\n2026-11-06 when `CK32` to `CK34` opened.")
    t = sub(t, "`CK16`, `CK18`, `CK20`, `CK22`, `CK27`, `CK28` and `CK31`; 4 by",
        "`CK16`, `CK18`, `CK20`, `CK22`, `CK27`, `CK28`, `CK31`, `CK32`, `CK33` and `CK34`; 4 by")
    t = sub(t, "`CK21`, `CK23`, `CK24`, `CK25` and `CK26`; 2 by `CK5`;",
        "`CK21`, `CK23`, `CK24`, `CK25`, `CK26` and `CK32`; 2 by `CK5`;")
    t = sub(t, "- **Every row serves a requirement.** All thirty-one name at least one.",
        "- **Every row serves a requirement.** All thirty-four name at least one.")
    t = sub(t, "Ten rows are `open` and three, `CK20`, `CK27` and `CK28`, are `designed`.",
        "Thirteen rows are `open` and three, `CK20`, `CK27` and `CK28`, are `designed`.")
    t = sub(t, "    nothing compares them. `CK31` likewise: `linear-ty` and the `ldatas`\n    registry `is-linear` reads both exist, and no load path calls the one to\n    fill the other.",
        "    nothing compares them. `CK31` likewise: `linear-ty` and the `ldatas`\n    registry `is-linear` reads both exist, and no load path calls the one to\n    fill the other. `CK32` joins the named arm's field accounting to the\n    default arm, and `CK34` joins `is-empty` to the site a refinement is written.")
    t = sub(t, "  - `CK29` and `CK30` are `new` because",
        "  - `CK33` is `new` because no check of any kind stands between the process\n    argument and the entry's declared domain.\n  - `CK29` and `CK30` are `new` because")
    return t
rw('docs/arcs/checker-core-arc.md', ck)
print('checker-core ok')
