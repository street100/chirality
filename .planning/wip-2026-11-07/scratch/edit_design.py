import sys
p = '/workspace/chirality/docs/arcs/parts/checker-core-CK20.md'
s = open(p).read()
def rep(old, new):
    global s
    n = s.count(old)
    if n != 1:
        sys.exit('count %d for: %r' % (n, old[:90]))
    s = s.replace(old, new)

# §2: the arrow and lam chains, and what the elaborator knows
rep("""| the surface arrow: a head of `->` or `=>`, an optional leading row item on `=>`, and a list of binders `(q name ty)` | `lib/surface/parse.chiral:183-184`, `parse-arrow` at `:433-453`, `parse-binder` at `:489-493` | IMPLEMENTED | every signature |
""", """| the surface arrow: a head of `->` or `=>`, an optional leading row item on `=>`, and a list of binders `(q name ty)` | `lib/surface/parse.chiral:183-184`, `parse-arrow` at `:433-453`, `parse-binder` at `:489-493` | IMPLEMENTED | every signature |
| one written arrow is a chain of Pis and one multi-binder lam a chain of lams: `build-pis` builds a Pi between each pair of written binders, the row on the innermost, and `wrap-lams` nests the lams. A codomain written as its own arrow is a separate `s-arr`. The elaborator's six tables name atoms, constructors, data, globals, prims and shapes, and none says which type is linear | `build-pis`, `lib/surface/surface.chiral:145-150`; `wrap-lams`, `:135`; `s-arr` built at `lib/surface/parse.chiral:451`; `SEnv`, `surface.chiral:90-96` | IMPLEMENTED | every signature, every lam |
""")

rep("""- P3 reddens **0 of 274**. No program in the tree applies such a spine partially
  and keeps the result.
""", """- P3 reddens **0 of 274**. No program in the tree applies such a spine partially
  and keeps the result.

**Census, 2026-11-07, of a codomain written as its own arrow.** A textual scan of
every `.chiral`, `.prog` and `.port` file under `lib/`, `prog/` and
`tools/test/samples/`, symlinks left out, for an arrow whose binder list holds a
`1` binder and whose codomain is a written unmarked arrow, at any position in any
form. The script is not in the tree. It finds four, and the same four whether or not
the binder's type is required to be one of the 95 linear names that the porttypes
and the data with a `1` field register:

- `mux-step : (=> (1 v SockVec) (=> I64 SockVec))`
  (`lib/capability/lincoll.chiral:80`), filled by `(lam (v ready) …)` (`:81-82`),
  whose inner lam captures `v`. Its callers apply it in full
  (`lib/runtime/supervisor.chiral:112`).
- CN-02's three `mk : (=> (1 s Sock) (=> I64 Unit))` probes under
  `tools/test/samples/_wip/`. With `(ulimit -s unlimited; bin/chirality check FILE)`
  at `80a32377` (`bin/chirality-bin` sha256 `17a6769dc042…`), `cn-cap-def-let1.prog`
  checks OK at exit 0, and `cn-cap-def-letw.prog` and `cn-cap-twice.prog` are refused
  with `load: field binder usage mismatch`, exit 1.

No extern has the shape. Every other capture of a linear binder in the tree sits
inside one written spine.
""")

# §3 item 4
rep("""4. an arrow after a linear argument in a curried spine being marked, at
   introduction and elimination alike, or P1's 113 targets redden and PRB-101
   still checks through partial application;
""", """4. a Pi formed between two binders of one written arrow being marked when the
   arrow is formed, after a linear binder or inside a marked arrow, or P1's 113
   targets redden and PRB-101 still checks through partial application;
   ⚑ *This item read "an arrow after a linear argument in a curried spine being
   marked, at introduction and elimination alike" until 2026-11-07,
   [[decisions/decision-seal-block-mark]] option (f).*
""")

# Shape A form
rep("""  `conv-struct` and `subtype`'s `v-pi` arm compare `m` beside `q`. The spine
  rule sets `m` to `q1` on a codomain arrow whose binder's domain is linear or whose own `m` is `q1`,
  both in `check-body` and in `infer-app2`. The precedent is Walker's
  containment rule for qualified types (ATTAPL, 2005, ch. 1), Alms's arrow
  qualifier (Tov and Pucella, POPL 2011), and System F°'s kinded arrow
  (Mazurak, Zhao and Zdancewic, TLDI 2010), where a closure's qualifier bounds
  the qualifiers of what it captures and a curried arrow after a linear argument
  inherits it. None of the three is pinned in this tree.
""", """  `conv-struct` and `subtype`'s `v-pi` arm compare `m` beside `q`. The
  elaborator marks, when it forms the arrow, a Pi between two written binders
  after a linear one, and every Pi of an arrow written `->1` or `=>1`. The
  precedent is Walker's containment rule for qualified types (ATTAPL, 2005,
  ch. 1), Alms's arrow qualifier (Tov and Pucella, POPL 2011), and System F°'s
  kinded arrow (Mazurak, Zhao and Zdancewic, TLDI 2010), where a closure's
  qualifier bounds the qualifiers of what it captures (WALKERSUB:319,
  ALMSLONG:1107-1110, FDEGTLDI:361-364) and a curried arrow's qualifier is what
  its inner closure captures (Alms's `K`, ALMSLONG:517-518), all pinned under
  [[records/findings]] FD-158.
  ⚑ *This read "The spine rule sets `m` to `q1` on a codomain arrow whose
  binder's domain is linear or whose own `m` is `q1`, both in `check-body` and in
  `infer-app2`" and "a curried arrow after a linear argument inherits it. None of
  the three is pinned in this tree" until 2026-11-07. FD-158 finds that rule in
  none of them (`records/findings.md:5240`, 6(d)), and
  [[decisions/decision-seal-block-mark]] replaced it.*
""")
rep("""  marked and an unmarked arrow prints two identical types. A surface spelling.
""", """  marked and an unmarked arrow prints two identical types. A surface spelling.
  The elaborator learns which types are linear, which none of its tables holds
  (`lib/surface/surface.chiral:90-96`).
""")

# §5 rule 3
rep("""3. **Spine.** The codomain instance of a `v-pi` whose domain is linear, or whose
   `m` is `q1`, has its `m` set to `q1` if it is a `v-pi`. Applied where
   `check-body` instantiates `cod` and where `infer-app2` does.
""", """3. **Formation.** A Pi that `build-pis` forms between two binders of one written
   arrow (`lib/surface/surface.chiral:145-150`) is marked `q1` when the binder
   before it is linear, and every Pi of an arrow written `->1` or `=>1` is marked.
   A partial application at such a Pi holds the binder's value or the one-shot
   closure, and the inner lam of every inhabitant holds it too, since a
   multi-binder lam is nested (`wrap-lams`, `:135`) and a binder at `1` is used in
   the innermost body. So the formed mark is what the inhabitant captures, Alms's
   `K` (ALMSLONG:517-518) and T-Abs_alg (ALMSLONG:1246). A codomain written as its
   own arrow keeps its written mark, and rule 1 checks the lam that fills it
   (F°'s T-LAM, FDEGTLDI:361-364; Walker's T-Abs, WALKERSUB:319). The mark is in
   the type: `conv` and `subtype` compare it by rule 4, `infer-app2` reads it off
   the codomain's instance, and nothing is set at `check-body` or at
   `infer-app2`. `build-pis` has no `Sig`, so the elaborator is handed the names
   `is-linear` reads (`sig-latoms`, `sig-ldatas`, `lib/typing/kernel.chiral:338-339`)
   and judges a binder's written type off the syntax, as `ty-result-linear` does
   (`:384-389`): a registered atom, a linear data, or a marked arrow. A type that is
   a variable marks nothing (Scope).
   ⚑ *This rule read "**Spine.** The codomain instance of a `v-pi` whose domain is
   linear, or whose `m` is `q1`, has its `m` set to `q1` if it is a `v-pi`. Applied
   where `check-body` instantiates `cod` and where `infer-app2` does" until
   2026-11-07. [[decisions/decision-seal-block-mark]] option (f) replaced it,
   `records/author-calls.md:757` with FD-158. The one-spine signatures keep their
   text. A codomain written as its own arrow over a capture of the linear binder
   writes `=>1`, one site in the tree (`mux-step`, §2's census of 2026-11-07).*
""")

# rule 4 example
rep("""   comparison in `conv-struct` alone lets a marked arrow pass where an unmarked
   one is wanted, and PRB-101's `(twice (mk …))` checks. An unmarked function
   passes where a marked one is wanted by eta, `(lam (x) (g x))`, which checks
   against either.
   ⚑ *This rule named `conv-struct` alone until the DESIGN audit of 2026-11-07;
   `subtype` gained its `v-pi` arm at `9bb5f96c` (`E39` step 2, 2026-11-06).*
""", """   comparison in `conv-struct` alone lets a marked arrow pass where an unmarked
   one is wanted, and a partial application of `cl : (=> (1 b Backend) I64 Unit)`
   passed to `twice` checks. An unmarked function passes where a marked one is
   wanted by eta, `(lam (x) (g x))`, which checks against either.
   ⚑ *This rule named `conv-struct` alone until the DESIGN audit of 2026-11-07;
   `subtype` gained its `v-pi` arm at `9bb5f96c` (`E39` step 2, 2026-11-06).*
   ⚑ *Its example was PRB-101's `(twice (mk …))` until 2026-11-07. Under rule 3
   as it now reads, `mk`'s written codomain is unmarked and rule 1 refuses `mk`'s
   lam.*
""")

# Scope: correction (ii)
rep("""`(drop (=>1 I64 Unit) (cl2 (adopt-fd 5)))`, is dropped. Both close with
`checker-core/CK35`, and this row's gate asserts neither.
""", """`(drop (=>1 I64 Unit) (cl2 (adopt-fd 5)))`, is dropped. Both close with
`checker-core/CK35`, and this row's gate asserts neither. Rule 3 reads a binder's
written type, so after `(1 a A)` it marks nothing: a partial application there, a
field of arrow type, and a written codomain arrow over `a` are unmarked, and the
class closes with `checker-core/CK35` as well. Deriving the mark at `infer-app2`
from the applied argument's instance is the elimination half of the rule 3 that
was replaced, under another name, and it is not taken
([[decisions/decision-seal-block-mark]], its settling note's second correction).
""")

# The seal paragraph
rep("""closes it by the linearity of what it captured. The two sit on different fields
of the arrow and each refuses its own case without the other.
""", """closes it by the linearity of what it captured. The two sit on different fields
of the arrow and each refuses its own case without the other. The seal keeps one
form: its block is `(1 k (=>1 (row (st s) e) (0 s Region) Unit A))`, marked on both
its Pis, and its result is `A` as the caller writes it
([[decisions/decision-seal-block-mark]] (f); the SPEC's step 3).
""")

# Ruled 4 plain words
rep("""**In plain words.** Rule 3's derivation covers every curried spine, which is
every site the tree has (P2 and P3, 0 of 274). A written mark is needed only
where no derivation reaches: a parameter that takes a linear closure, as in the
fourth probe row, an annotation `(the T (lam …))`, and a declared result that
returns a closure over a handle bound inside the body, as `mk2`. Zero sites in
the tree need it today. Every new program that passes a one-shot continuation
over a handle needs it, `E39`'s `handle-div` among them.
""", """**In plain words.** Rule 3's derivation covers every curried spine written as
one arrow, which is every site the tree has but one (P2 and P3, 0 of 274; §2's
census of 2026-11-07). A written mark is needed only where no derivation reaches:
a parameter that takes a linear closure, as in the fourth probe row, an
annotation `(the T (lam …))`, a declared result that returns a closure over a
handle bound inside the body, as `mk2`, and a codomain written as its own arrow
over a capture of the linear binder, as `mux-step`. One site in the tree needs it
today, `mux-step`. Every new program that passes a one-shot continuation over a
handle needs it, `E39`'s `handle-div` among them.
⚑ *This read "Rule 3's derivation covers every curried spine, which is every site
the tree has" and "Zero sites in the tree need it today" until 2026-11-07, when
rule 3 became the mark formed with the arrow.*
""")

# §6 elements
rep("""- **Elements:** one. The mark, the lam rule, the `is-linear` arm and the spine
  rule constrain each other: without rule 3, rule 1 reddens 113 targets;
  without rule 1, rule 2 has nothing to judge.
""", """- **Elements:** one. The mark, the lam rule, the `is-linear` arm and the
  formation rule constrain each other: without rule 3, rule 1 reddens 113
  targets; without rule 1, rule 2 has nothing to judge.
  ⚑ *This read "the spine rule" until 2026-11-07. The catalog and ledger rows
  below are E260's as minted; `docs/elements/catalog.md` and
  `docs/elements/ledger.md` still carry the spine rule's text and owe the
  amended wording given here.*
""")
rep("""outside a seat a type variable opens (`checker-core/CK35`); `conv` and `subtype` compare `m`; the arrow after a linear argument in a curried spine is marked at introduction and elimination. Refuses PRB-101's closure cases, its own probe and `reject_partial_app_bound_omega.prog`, and CK-05's `mk2`; the 2026-09-30 probe kernels for the lam and spine rules reddened none of 274 passing targets |""",
"""outside a seat a type variable opens (`checker-core/CK35`); `conv` and `subtype` compare `m`; a Pi formed after a linear binder, or inside an arrow written `->1` or `=>1`, is marked with the arrow, and a codomain written as its own arrow keeps its written mark. Refuses PRB-101's closure cases, its own probe and `reject_partial_app_bound_omega.prog`, and CK-05's `mk2`; the 2026-09-30 probe kernels for the lam and spine rules reddened none of 274 passing targets, and one site, `mux-step`, writes its codomain `=>1` |""")
rep("""the Pi's multiplicity, the lam capture rule, `is-linear` over arrows, the spine rule. Check: a gate phase with PRB-101, `mk2`, `reject_partial_app_bound_omega.prog` and the parameter case refused, and the in-body single use and a curried spine over a linear first parameter admitted; four mutants run against it, each with its pinned red set: rule 1's capture test removed (`mk2` and the parameter case lose their refusal), rule 2's `v-pi` arm removed (the partial-application probe checks), rule 3 removed (the curried-spine control is refused), `m` left out of `subtype`'s comparison (PRB-101 checks); BUILD RULE""",
"""the Pi's multiplicity, the lam capture rule, `is-linear` over arrows, the mark formed with the arrow. Check: a gate phase with PRB-101, `mk2`, `reject_partial_app_bound_omega.prog`, the parameter case and a partial application passed to an unmarked seat refused, and the in-body single use, a curried spine over a linear first parameter and a written `=>1` codomain admitted; four mutants run against it, each with its pinned red set: rule 1's capture test removed (PRB-101, `mk2` and the parameter case lose their refusal), rule 2's `v-pi` arm removed (the partial-application probe checks), rule 3's mark after a linear binder removed (the curried-spine control is refused), `m` left out of `subtype`'s comparison (the partial application passed to `twice` checks); BUILD RULE""")

# Needed and unrostered
rep("""| a pinned source for the containment rule | §5's soundness names Walker, Alms and System F°, and no pin in the tree carries any of them. Shape G leans on F°'s kinds, Alms's bounded type variables and Rust's `Copy`, also unpinned | a `research` run, an `FD` row |""",
"""| a pinned source for the containment rule | §5's soundness names Walker, Alms and System F°. Shape G leans on F°'s kinds, Alms's bounded type variables and Rust's `Copy` | ⚑ held: pinned 2026-11-07 under FD-158 (`records/findings.md:5226-5245`), Walker, Alms, F°, and Rust's closure traits and `thread::scope`. This cell read "no pin in the tree carries any of them" until then |""")

open(p, 'w').write(s)
print('ok')
