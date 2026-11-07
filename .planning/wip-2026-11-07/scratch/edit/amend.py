import sys
p = "/workspace/chirality/docs/arcs/parts/checker-core-CK20.md"
s = open(p, encoding="utf-8").read()
def rep(old, new):
    global s
    n = s.count(old)
    if n != 1:
        sys.exit("count %d for: %r" % (n, old[:80]))
    s = s.replace(old, new)

rep("updated: 2026-10-01\n", "updated: 2026-11-07\n")

rep("""  refusal is read by an assertion with an admit control beside it.
- **Serves:**""", """  refusal is read by an assertion with an admit control beside it.
- **Boundary:** the closure half of PRB-101. The row refuses PRB-101's own
  probe, CK-05's `mk2` and
  `tools/test/samples/punch/reject_partial_app_bound_omega.prog`, each a closure
  over a linear value. A fresh linear value at an ω seat that a type variable
  opens, `reject_unbound_linear_drop_at_omega.prog` and
  `reject_unbound_linear_used_twice.prog` in the same directory, builds no
  closure. It is PRB-127's case (`records/lenses/problems.md:1781`); §3 states
  why the arrow mark cannot reach it and §5 where it goes.
  ⚑ *The row read as all of PRB-101 until 2026-11-07, when those three fixtures
  checked OK at exit 0 and two of them held no closure (`records/checker-core.md`
  CK-11).*
- **Serves:**""")

rep("""| linearity judged on the type: a registered porttype atom or a linear data, and `_ false` for everything else, `v-pi` included | `lib/typing/kernel.chiral:321-330` |""",
    """| linearity judged on the type: a registered porttype atom or a linear data, and `_ false` for everything else, `v-pi` and a type variable included | `lib/typing/kernel.chiral:335-340` |""")
rep("""| `lib/typing/kernel.chiral:360-361`, called at the Pi binder `:865-869` and""",
    """| `lib/typing/kernel.chiral:370-371`, called at the Pi binder `:1044-1051` and""")
rep("""| application scales the argument's usage by the binder quantity, the QTT app rule | `infer-app2`, `lib/typing/kernel.chiral:886-895`, the scale at `:893` | IMPLEMENTED | every application |
""", """| application scales the argument's usage by the binder quantity, the QTT app rule | `infer-app2`, `lib/typing/kernel.chiral:1074-1085`, the scale at `:1084` | IMPLEMENTED | every application |
| the instantiated field rule: each field type is evaluated under the constructor's type arguments, and a linear one at a quantity other than 1 is refused, at every constructor use | `ctor-field-types`, `lib/typing/kernel.chiral:1216-1227`, the refusal at `:1222-1224` | IMPLEMENTED | every constructor |
| the Pi binder rule judges the declared domain once, at formation, so `(ω _ A)` over a `(type 0)` variable forms, and `infer-app2` checks the argument against the instantiated domain and scales its usage without asking `linear-binder-bad` | `infer-pi-lin`, `lib/typing/kernel.chiral:1044-1051`; `infer-app2`, `:1074-1085` | IMPLEMENTED | every polymorphic def |
""")

rep("""## 3. The delta
""", """**Probes, run 2026-11-07 at `770550e7`.** Each with `(ulimit -s unlimited;
bin/chirality check FILE)` on the working tree's `bin/chirality-bin` (sha256
`de80e2bae703…`). The last three are one `compile-main` each over
`prelude/prelude` and `ports/ports`, their text in the row.

| source | result |
|---|---|
| `tools/test/samples/punch/reject_unbound_linear_drop_at_omega.prog`: `drop : (-> (0 A (type 0)) A I64)`, applied `(drop Fd (adopt-fd 5))` | OK, exit 0 |
| `reject_unbound_linear_used_twice.prog`: `use2 : (=> (0 A (type 0)) (=> (1 x A) Unit) A Unit)` applies `k` twice to one `(adopt-fd 5)` | OK, exit 0 |
| `reject_partial_app_bound_omega.prog`: `cl2 : (=> (1 f Fd) I64 Unit)`, `(cl2 (adopt-fd 5))` bound at an ω let and applied twice | OK, exit 0 |
| `reject_wildcard_arm_drops_linear.prog`: a `_` arm drops the fields of `sp-ok` | OK, exit 0. `checker-core/CK32`, outside this row |
| `(case (the (Maybe Fd) (some (adopt-fd 5))) ((none) 1) ((some f) 0))` | `load: linear field val`, exit 1 |
| the same with the handle bound first, `(let ((1 g (adopt-fd 5))) …)` | `load: linear field val`, exit 1 |
| `mk : (=> (0 A (type 0)) (=> Unit A) I64)` with body `(drop A (gen unit))`, `drop` as above, called `(mk Fd (the (=> Unit Fd) (lam (v) (adopt-fd 5))))` | OK, exit 0 |

## 3. The delta
""")

rep("""variable stays in the context being scaled (`:893`); a return moves the closure""",
    """variable stays in the context being scaled (`:1084`); a return moves the closure""")

rep("""6. the refusal asserted with its control.

**Verdict:** a real delta.
""", """6. the refusal asserted with its control.

**What the arrow mark cannot reach.** Usage is counted on binders. `infer-app2`
adds `uscale q au` to the callee's usage (`lib/typing/kernel.chiral:1084`), and
`au` is the argument's usage over the variables in context, so a call result
such as `(adopt-fd 5)` contributes zero and no audit counts it. What can hold a
fresh linear value is the type judgment where it comes to rest. The tree makes
it at Pi formation on the declared domain (`:1047`), at both let binders, and at
a constructor field under its type arguments (`:1222-1224`), which is why
`(some (adopt-fd 5))` at `Maybe Fd` is refused. It makes none where a Pi binder
is instantiated: `(ω _ A)` forms because `is-linear` answers `_ false` for a type
variable (`:335-340`), and `infer-app2` checks the argument against the
instantiated `Fd` without asking `linear-binder-bad` (`:1074-1085`). The first
two fixtures form no arrow over the handle, so a mark on the arrow has nothing
to sit on. Re-judging the instantiated seat does not close it either: `mk` drops
its fresh value inside the polymorphic body, at `drop A`, where the domain is
still the variable, and `mk`'s own instantiated type `(=> (=> Unit Fd) I64)`
holds no ω seat at `Fd`. The missing judgment is a linearity for the type
variable inside the body that binds it. Shape A meets the same gap: rule 2 makes
a marked arrow linear through `is-linear`, and the binder rule it feeds is the
one a type variable slips, so `(drop (=>1 I64 Unit) (cl2 (adopt-fd 5)))` would
drop a marked closure the way the first fixture drops a handle.
⚑ *This section read the closure crossing a return as the whole of PRB-101 until
2026-11-07; the measurement is §2's second probe table.*

**Verdict:** a real delta, in two parts. Items 1 to 6 are the closure's and stay
this row's. The type variable's linearity is a second delta, shaped in §4 as F
to H and homed in §5.
""")

rep("""- **Forbids:** returning, duplicating or dropping a closure over a linear value;
  passing it where an unrestricted arrow is expected. Wanted, each of them.
""", """- **Forbids:** returning, duplicating or dropping a closure over a linear value;
  passing it where an unrestricted arrow is expected. Wanted, each of them.
  Through a seat a type variable opens, the drop passes until §3's second part
  is closed (§5). ⚑ *This line read without that limit until 2026-11-07,
  `records/checker-core.md` CK-11.*
""")

rep("""- **Forbids:** the tree's kind-based linearity (`lib/typing/kernel.chiral:321`,
  "linearity is a property of the type"). Unwanted.

## 5. The call
""", """- **Forbids:** the tree's kind-based linearity (`lib/typing/kernel.chiral:321`,
  "linearity is a property of the type"). Unwanted.

**Shapes for §3's second part.** F, G and H answer the type variable's delta.
None is this row's work; they are kept here so the row that takes it starts
from them.

### Shape F: re-judge the binder rule at the instantiated seat
- **Form:** `infer-app2` asks `linear-binder-bad sig q dom` of the instantiated
  domain before it scales, the Pi seat's twin of `ctor-field-types`
  (`lib/typing/kernel.chiral:1222-1224`). It counts on the value's type at the
  seat, which a call result carries with no binder.
- **Costs:** one arm and a `Subject` for the seat. A bound linear value passed
  at such a seat changes refusal, from `binder usage mismatch` to the new one,
  and Phase 6's assertions read the old text.
- **Forbids:** the first two fixtures. It misses `mk`, whose drop sits at a seat
  whose domain is the variable, and whose instantiated type shows no ω seat at a
  linear type. Incomplete alone.

### Shape G: a linearity for the type variable
- **Form:** a type binder states whether its variable may stand for a linear
  type. One that may not refuses a linear type argument at its `0` seat, which
  refuses `(drop Fd …)` at `Fd`. One that may answers true to `is-linear` inside
  its body, so the existing binder rule refuses `(ω _ A)` at formation and
  `(drop A …)` inside `mk`. `is-linear` reads the context to learn a neutral's
  kind. The precedent is System F°'s two kinds, the unrestricted one below the
  linear one (Mazurak, Zhao and Zdancewic, TLDI 2010), Alms's qualifier-bounded
  type variables (Tov and Pucella, POPL 2011), and Rust, where a generic `T`
  moves unless it is bounded `Copy`. None is pinned in this tree.
- **Costs:** a spelling for the linear-capable binder, which is an author call,
  and a default: `(type 0)` unrestricted with a linear-capable form opted into,
  or the reverse as Rust has it. `is-linear` takes a context at every caller.
  Data parameters are type binders too, so `(Maybe Fd)` as a type falls under
  the default. The census of polymorphic defs and data the tree instantiates at
  a linear type is unmeasured.
- **Forbids:** the three no-closure probes, and a marked closure dropped through
  `drop`. Wanted.

### Shape H: bind every call result
- **Form:** the elaborator binds each argument that is a call at a quantity its
  type sets, before the application, so `uscale` has a variable to count.
- **Costs:** a rewrite at every application. In `mk` the binder's type is the
  variable `A`, so it binds at ω and the drop passes.
- **Forbids:** what F forbids, by a longer road, and it misses what F misses.

## 5. The call
""")

rep("""  separate and adds the mark to the kind side, where `is-linear` already sits.
""", """  separate and adds the mark to the kind side, where `is-linear` already sits.
- ⚑ **Re-called 2026-11-07 against PRB-101 re-widened (`records/checker-core.md`
  CK-11): Shape A stays chosen for the closure half, and the row is rescoped.**
  A refuses every case §1's boundary keeps, and none of F, G or H reaches a
  closure. A does not reach the type variable. Of F, G and H, G alone reaches
  `mk`. G is a kind judgment with its own spelling call and census, and it
  closes the no-closure cases with A or without it, so it takes a roster row of
  its own homing PRB-127 and the no-closure half of PRB-101. Rule 2's guarantee
  through a type variable waits on that row.
""")

rep("""| 5 | The mint rule of E159 for a def returning a linear closure | RESOLVED: unchanged |""",
    """| 6 | Does the arrow mark close a fresh linear value at an ω seat a type variable opens? | ⚑ RESCOPED 2026-11-07: it does not, and a row of its own takes it | §3's second part and Shape G; PRB-127 (`records/lenses/problems.md:1781`); the no-closure probes of §2. G's spelling is that row's author call |
| 5 | The mint rule of E159 for a def returning a linear closure | RESOLVED: unchanged |""")

rep("""Refuses PRB-101 and CK-05's `mk2`; the census""",
    """Refuses PRB-101's closure cases, its own probe and `reject_partial_app_bound_omega.prog`, and CK-05's `mk2`; the census""")
rep("""Check: a gate phase with PRB-101, `mk2` and the parameter case refused""",
    """Check: a gate phase with PRB-101, `mk2`, `reject_partial_app_bound_omega.prog` and the parameter case refused""")
rep("""  with four probes and two controls about 60""", """  with five probes and two controls about 60""")
rep("""  `records/lenses/problems.md` PRB-101, `records/checker-core.md` CK-05.
""", """  `records/lenses/problems.md` PRB-101 and PRB-127, `records/checker-core.md`
  CK-05 and CK-11.
""")
rep("""| a pinned source for the containment rule | §5's soundness names Walker, Alms and System F°, and no pin in the tree carries any of them | a `research` run, an `FD` row |
""", """| a pinned source for the containment rule | §5's soundness names Walker, Alms and System F°, and no pin in the tree carries any of them. Shape G leans on F°'s kinds, Alms's bounded type variables and Rust's `Copy`, also unpinned | a `research` run, an `FD` row |
| a roster row for the type variable's linearity | §3's second part and Shape G. PRB-127 names `checker-core` as the candidate and has no owner (`records/lenses/problems.md:1791`) | [[arcs/checker-core-arc]]'s roster, owed by this rescope; that row's `element-design` puts G's spelling to the author |
""")
open(p, "w", encoding="utf-8").write(s)
print("ok")
