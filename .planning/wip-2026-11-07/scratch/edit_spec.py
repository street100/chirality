import sys
p = '/workspace/chirality/docs/elements/specs/E260-closure-linear-SPEC.md'
s = open(p).read()
def rep(old, new):
    global s
    n = s.count(old)
    if n != 1:
        sys.exit('count %d for: %r' % (n, old[:100]))
    s = s.replace(old, new)

rep("status: blocked\n", "status: draft\n")

rep("""**This SPEC is blocked on one author call, the seal under a linear arrow (§2, the sealed
block).** The SPEC audit of 2026-11-07 found that marking E258's block costs more than §2
first stated. Rule 3 then marks every arrow a seal returns, so Phase 60's K2 is refused, and
rule 4 refuses Phase 58's C8 and C10 on its own, which takes them out of E39's mutant sets.
Leaving the block unmarked refuses K4 instead. Each choice moves an asserted row of another
track's built element. Steps 0 to 2 read nothing of the choice; step 3 carries it.
""", """⚑ *This SPEC was `blocked` on one author call, the seal under a linear arrow, from its audit
of 2026-11-07 until the call dissolved the same day: [[decisions/decision-seal-block-mark]],
option (f), `settled` after its check (`records/author-calls.md:757`, FD-158). Rule 3 is now the
mark formed with the arrow (design §5), the seal keeps one form whose block is marked on both
its Pis, and K2, K4, C8 and C10 keep their text and verdicts. Step 3 carries it.*
""")

rep("""  at `m = 1`; `is-linear` answers true for such an arrow; `conv` and `subtype` compare `m`;
  and the codomain arrow after a linear argument, or after a marked arrow, is marked where
  `check-body` and `infer-app2` instantiate it. PRB-101's own probe, CK-05's `mk2`,""",
"""  at `m = 1`; `is-linear` answers true for such an arrow; `conv` and `subtype` compare `m`;
  and a Pi formed between two written binders after a linear one, or inside an arrow written
  `->1` or `=>1`, is marked with the arrow, while a codomain written as its own arrow keeps its
  written mark. ⚑ *This read "the codomain arrow after a linear argument, or after a marked
  arrow, is marked where `check-body` and `infer-app2` instantiate it" until 2026-11-07.*
  PRB-101's own probe, CK-05's `mk2`,""")

rep("""- **Chosen shape:** Shape A, a multiplicity on the arrow (design §5, "Chosen"), with the four
  rules of design §5 and the spelling""", """- **Chosen shape:** Shape A, a multiplicity on the arrow (design §5, "Chosen"), with the four
  rules of design §5, rule 3 as [[decisions/decision-seal-block-mark]] amended it, and the spelling""")

# §2 rows
rep("""| constrains: `->1` and `=>1` set `m` on the outermost Pi of the chain; rule 3 carries it inward at introduction and elimination. A written `=>1` on a codomain that rule 3 would mark anyway makes a type `conv` tells apart from the bare one (§5) |""",
"""| constrains: `->1` and `=>1` set `m` on every Pi of the chain `build-pis` builds, and a Pi it builds after a linear binder takes `q1` (design §5, rule 3). A codomain written as its own arrow keeps its own head's mark. `(=> (1 b Backend) (=>1 I64 Unit))` and `(=> (1 b Backend) I64 Unit)` carry one mark on their inner Pi and differ, as before this element, by where the row sits. ⚑ *This cell read "`->1` and `=>1` set `m` on the outermost Pi of the chain; rule 3 carries it inward at introduction and elimination. A written `=>1` on a codomain that rule 3 would mark anyway makes a type `conv` tells apart from the bare one" until 2026-11-07, [[decisions/decision-seal-block-mark]]* |""")

rep("""| rule 3 inside `conv` and `subtype` | the mark is set "where `check-body` instantiates `cod` and where `infer-app2` does" (rule 3) | `conv` and `subtype` take a level and two values and no `Sig` (`kernel.chiral:767-771`, `:906`), and `is-linear` needs the `Sig` (`:335`) | agrees: rule 3 sits at the two sites the design names and in neither comparison. `mk`'s declared `(=> (1 b Backend) (=> I64 Unit))` stays one type with itself |""",
"""| rule 3's site, `build-pis`, `lib/surface/surface.chiral:145-150` | a Pi formed after a linear binder is marked with the arrow, the linear names handed to the elaborator (rule 3) | `elab-arr` hands `build-pis` the binders, the codomain and the row, and its `sig` is an `SEnv` (`surface.chiral:307-315`) whose six tables say nothing of linearity (`:90-96`). `is-linear` reads `sig-latoms` and `sig-ldatas` of the kernel's `Sig` (`kernel.chiral:247-248`, `:338-339`), and `ty-result-linear` reads the same two off syntax (`:384-389`). The driver threads the `Sig` beside the `SEnv` (`SrcSt`, `lib/surface/parse.chiral:499`). `conv` and `subtype` take no `Sig` (`kernel.chiral:767-771`, `:906`) | constrains: `SEnv` gains a seventh table, the linear names, set from the `Sig` after each form loads; `core-linear`, the Core twin of `is-linear`, answers true for a `c-primty` or `c-tcon` named there and for a `c-pi` at `m` = 1, and false for a variable and anything else. The 13 `(senv ` lines over `surface.chiral` and `parse.chiral` take the slot. A name the `Sig` registers after the form that writes it reads unmarked, and rule 1 refuses the lam at that Pi, so it fails closed. The mark is in the type, so rule 4 compares it and nothing is set at instantiation. ⚑ *This row read "rule 3 inside `conv` and `subtype` … agrees: rule 3 sits at the two sites the design names and in neither comparison. `mk`'s declared `(=> (1 b Backend) (=> I64 Unit))` stays one type with itself" until 2026-11-07, [[decisions/decision-seal-block-mark]]. `mk` is now refused at its own lam (§4, R1)* |""")

rep("""| constrains: a helper walks `c` beside the usage; the rule runs after `strip-binder` succeeds, so every binder-audit refusal keeps its text; the new codomain text goes after ` b` and that prefix stays byte-identical |""",
"""| constrains: a helper walks `c` beside the usage; the rule runs after `strip-binder` succeeds, so every binder-audit refusal keeps its text; the line Phase 36's M3 patches is not edited. ⚑ *This read "the new codomain text goes after ` b` and that prefix stays byte-identical" until 2026-11-07; rule 3 no longer edits `check-body`* |""")

rep("""| rule 3's elimination site, `infer-app2`, `kernel.chiral:1074-1086` | the codomain instance at the argument | `(tc-ok (clos-apply cod av) …)` at `:1084` | agrees |""",
"""| the codomain at `infer-app2`, `kernel.chiral:1074-1086` | the codomain's mark read off its instance | `(tc-ok (clos-apply cod av) …)` at `:1084` | agrees, with no edit: the instance carries the mark its Pi was formed with. ⚑ *This row named `infer-app2` rule 3's elimination site until 2026-11-07. Deriving the mark there for a type variable's domain is that half under another name and is `checker-core/CK35`'s (design §5, Scope)* |""")

# sealed block row: replace verdict cell
old_seal_start = "| constrains: the seal's fixed type marks its block, `(1 k (=>1 (row (st s) e) (0 s Region) Unit A))`, on the outermost Pi."
i = s.find(old_seal_start)
assert i >= 0 and s.count(old_seal_start) == 1
j = s.find("\n", i)
s = s[:i] + """| constrains: the seal's fixed type marks both block Pis, the `Region` one (`loader.chiral:488`) and the `Unit` one (`:489`), and the declaration spells the block `(1 k (=>1 (row (st s) e) (0 s Region) Unit A))`, whose head marks both (rule 3). K4's block `(lam (s u) …)` is two nested lams (`surface.chiral:135`) and each captures `l`, so rule 1 needs each Pi marked. The block runs once (`seal-erase` places the body once, M9 question 6), so the mark states what the block already is, and K4 keeps its verdict. A block that captures nothing linear checks at the marked arrow too, since rule 1 refuses only a capture into an unmarked one. Twelve other sites spell the seal's type and move with it: `seal.chiral:18`, the `jg-seal-type` sentence, Phase 60's pin of it and nine test declarations (step 3). ⚑ *This cell marked the outermost Pi alone, with rule 3 carrying the mark inward, and was held on an author call by the SPEC audit of 2026-11-07, until [[decisions/decision-seal-block-mark]] settled option (f) the same day with this correction, its note's first* |""" + s[j:]

old_res_start = "| the seal's result | none | rule 3 marks the codomain after a linear domain"
i = s.find(old_res_start)
assert i >= 0 and s.count(old_res_start) == 1
j = s.find("\n", i)
s = s[:i] + """| the seal's result | none | the seal's last binder is `k` and its result is `A` (`seal.chiral:18`) | agrees: `A` is the caller's, with no mark from the block, the shape of Alms's `Thread.fork` (ALMSLONG:912-914) and Rust's `std::thread::scope` (RUSTSCOPE:1-2) under FD-158. No Pi of the seal's spine follows `k`, so rule 3 marks nothing in `A`. Phase 60's K2 hands `(seal (=> I64 I64) …)` to `app : (=> (=> I64 I64) I64 I64)` and exits 42 (`tools/test/samples/e258/k2_closure_leaves.prog:9-10`, `prog/gate-seal.chiral:176`). Phase 58's C8 and C10 return an unmarked `(=> I64 I64)` into an unmarked `A`, so the row alone refuses them (`prog/gate-effect-row.chiral:233`, `:235`) and E39's MA and MC keep their pinned sets (`:480`, `:482`). A block that returns a closure over the linear value it captured needs `A` written `=>1`. No root under `lib/` or `prog/` calls `seal` (`git grep '(seal '` at `416850ec`: the pass and two judges). ⚑ *This cell read that rule 3 marks every arrow a seal returns, and the SPEC audit of 2026-11-07 found K2 refused by rule 4 and C8 and C10 out of MA's and MC's sets under it, until [[decisions/decision-seal-block-mark]] replaced rule 3 the same day* |""" + s[j:]

rep("""- **Constraints carried into §3:** 44 Pi lines over 12 files, `terms.chiral` untouched;
  `c-pi`'s field over 20 lines in 4 files and `s-arr`'s over 3; the mark on the outermost Pi;
  rule 3 at the two named sites only; rule 1 after `strip-binder` with Phase 36's M3 prefix
  kept; the Subject's thirteenth arm in Phase 24's fixture, want and M10 loop; `core-eq` blind
  to `m`; the seal's block marked, with its twelve spellings, held on the author call below; the four test roots and the
  `capture-fields.sh` needle; refused rows off `compile-main`'s reach; Phase 64; Phase 12
  landed first and moved in step 3.""",
"""- **Constraints carried into §3:** 44 Pi lines over 12 files, `terms.chiral` untouched;
  `c-pi`'s field over 20 lines in 4 files and `s-arr`'s over 3; the mark on every Pi of a
  marked chain and on a Pi after a linear binder; rule 3 at `build-pis`, with the linear names
  in `SEnv`; rule 1 after `strip-binder`, the line Phase 36's M3 patches unedited; the
  Subject's thirteenth arm in Phase 24's fixture, want and M10 loop; `core-eq` blind to `m`;
  the seal's two block Pis marked, with its twelve spellings; `mux-step`'s codomain written
  `=>1` (design §2, census of 2026-11-07); the four test roots and the `capture-fields.sh`
  needle; refused rows off `compile-main`'s reach; Phase 64; Phase 12 landed first and moved
  in step 3. ⚑ *This read "the mark on the outermost Pi; rule 3 at the two named sites only"
  and the seal's block "held on the author call below" until 2026-11-07.*""")

# Refusals + NEEDS-AUTHOR block
i = s.find("- **Refusals:** none. Every target admits Shape A.")
j = s.find("### Prior art")
assert i >= 0 and j > i
s = s[:i] + """- **Refusals:** none. Every target admits Shape A. The seal's mark is the composition design
  §5 hands to this SPEC. ⚑ *The SPEC audit of 2026-11-07 found it did not resolve under rule 3
  as first designed: marked, K2 was refused and Phase 58's MA and MC thinned; unmarked, rule 1
  refused K4. It went to the author with options (a) to (c), kept at
  `records/author-calls.md:757`, and dissolved the same day to
  [[decisions/decision-seal-block-mark]] (f): rule 3 replaced by the mark formed with the arrow,
  and one seal whose block is marked on both its Pis. K2, K4, C8 and C10 keep their text and
  verdicts.*

""" + s[j:]

# Prior art
rep("""mechanism that holds inside one body and is lost across a return because the tree's
linearity is a kind (`kernel.chiral:330`). Its answer to the return, a linear value minted
only through a continuation, is design Shape E, refused there. The containment rule this
SPEC builds (Walker, ATTAPL ch. 1; Alms, POPL 2011; System F°, TLDI 2010) is pinned nowhere
in the tree. No query was run in this stage. **Owed research, none blocking:** the published answer to
a scoped block that consumes a linear value and returns a value of the caller's type, the
shape of option (c) (§2): Rust's `std::thread::scope` takes its block as `FnOnce` and returns
the block's `T` with no qualifier taken from the block, unpinned and no query run at the
audit; the pin for
the containment rule and for a curried arrow inheriting its argument's qualifier, the
`research` run design §6 lists as needed and unrostered; and the composition of the mark with
the seal, which FD-62 names unproved (design §5, Soundness).""",
"""mechanism that holds inside one body and is lost across a return because the tree's
linearity is a kind (`kernel.chiral:330`). Its answer to the return, a linear value minted
only through a continuation, is design Shape E, refused there. The containment rule this
SPEC builds is pinned under FD-158 (`records/findings.md:5226-5245`): Walker's T-Abs
(WALKERSUB:319), F°'s T-LAM (FDEGTLDI:361-364) and Alms's T-Abs (ALMSLONG:1107-1110) refuse an
unrestricted closure over a linear variable, which is rule 1, and Alms reads a curried arrow's
qualifier off what its inner closure captures (`K`, ALMSLONG:517-518; T-Abs_alg,
ALMSLONG:1246), which is rule 3. No surveyed system marks a codomain for its domain's sake
(`records/findings.md:5240`, 6(d)). The scoped block that consumes a linear value and returns
the caller's type is Alms's `Thread.fork` (ALMSLONG:912-914) and Rust's `std::thread::scope`
(RUSTSCOPE:1-2), each with a one-use block and a result the block does not qualify.
**Owed research, none blocking:** the composition of the mark with QTT grades and with the
seal, which FD-62 names unproved (design §5, Soundness) and FD-158 finds in no source it read
(`records/findings.md:5242`, NOT SETTLED (vi)). ⚑ *This paragraph named the containment rule
and `thread::scope` unpinned and owed until FD-158, 2026-11-07.*""")

# Step 0 census bullet
rep("""  - Save the `gate-check` baseline at the base commit.
  - Rerun the seven probes of §2 on the base binary; each answers as recorded.""",
"""  - Re-take design §2's census of 2026-11-07: an arrow with a `1` binder of linear type before
    a codomain written as its own unmarked arrow. At `80a32377` it is `mux-step`
    (`lib/capability/lincoll.chiral:80`) and CN-02's three `_wip` probes; any other site joins
    step 3's respellings or its named movers.
  - Save the `gate-check` baseline at the base commit.
  - Rerun the seven probes of §2 on the base binary; each answers as recorded.""")

# Step 2 build-pis
rep("""  - `lib/surface/surface.chiral`: `elab-arr` passes `lin` to `build-pis`, which writes it as
    the outermost `c-pi`'s `m` and 2 on every inner one.""",
"""  - `lib/surface/surface.chiral`: `elab-arr` passes `lin` to `build-pis`, which writes it as
    the `m` of every `c-pi` it builds, 1 under `->1` and `=>1` and 2 otherwise, rule 3's second
    arm. ⚑ *This read "as the outermost `c-pi`'s `m` and 2 on every inner one" until
    2026-11-07.*""")

# Step 3 rule 3
rep("""    - rule 3: `mark-pi`, a `v-pi` with its `m` set to `(q1)` and any other value as it is,
      and `spine-mark sig dom m v`, `mark-pi v` when `(or (qeq m (q1)) (is-linear sig dom))`
      and `v` otherwise. `check-body`'s `t-lam` arm checks the body against
      `(spine-mark sig dom m (clos-apply cod (fresh (ctx-len c))))`, the text after ` b` on
      the line Phase 36's M3 patches; `infer-app2` returns
      `(spine-mark sig dom m (clos-apply cod av))` at `:1084`.
""", """    - no line for rule 3. `check-body`'s `t-lam` arm and `infer-app2` (`:1084`) keep their
      codomain text, and the instance carries the mark its Pi was formed with.
      ⚑ *Rule 3 was `mark-pi` and `spine-mark sig dom m v` here, applied at both sites, until
      2026-11-07 ([[decisions/decision-seal-block-mark]]); M3's needle was `spine-mark`'s body.*
""")
rep("""  - `lib/typing/diag.chiral`: `(subj-lam-capture)` after `(subj-lam-binder)` in `Subject`,""",
"""  - `lib/surface/surface.chiral` and `lib/surface/parse.chiral`: rule 3's first arm. `SEnv`
    (`surface.chiral:90-96`) gains `(lin (List Str))` and the 13 `(senv ` lines take its slot;
    the driver sets it from the `Sig`'s `sig-latoms` and `sig-ldatas` each time it threads a
    loaded `Sig` into the next `SrcSt` (`parse.chiral:499`; step 0 re-takes the sites).
    `core-linear lin ty` answers true for a `c-primty` or a `c-tcon` named in `lin` and for a
    `c-pi` at `m` = 1, and false otherwise. `build-pis` (`:145-150`) writes 1 on the Pi after a
    binder whose type `core-linear` accepts, beside step 2's arm, written so the needles of
    M3 and M9 each occur once.
  - `lib/capability/lincoll.chiral:80`: `mux-step` declares
    `(=> (1 v SockVec) (=>1 I64 SockVec))`, the capture its inner lam holds written on its
    codomain (design §2, census of 2026-11-07).
  - `lib/typing/diag.chiral`: `(subj-lam-capture)` after `(subj-lam-binder)` in `Subject`,""")

rep("""  - The seal's mark: `loader.chiral`'s `seal-fixed-ty` sets `(q1)` on the block's outermost
    Pi, the `Region` one (`:488`); `lib/memory/seal.chiral:18` and the nine test""",
"""  - The seal's mark: `loader.chiral`'s `seal-fixed-ty` sets `(q1)` on both block Pis, the
    `Region` one (`:488`) and the `Unit` one (`:489`), and under step 0's `E259` clause
    `lxb-block`'s two (`:545-548`), with `seal-arr`, `seal-bytes` and `seal-harr` written `=>1`
    (`lib/memory/buf.chiral:67-69`). ⚑ *This read "on the block's outermost Pi, the `Region`
    one (`:488`)" until 2026-11-07, the decision's first correction.*
    `lib/memory/seal.chiral:18` and the nine test""")

rep("""  - Phase 64's remaining rows R1 to R4 and A1 to A3, and mutants M1 to M4 and M7 of §4,
    with their samples under `tools/test/samples/e260/`. Each needle of M1 to M3 and M7
    occurs once in its file, as step 2 writes M4's and M5's; M7's is the block Pi's `m` in
    `seal-fixed-ty`.
  - ⚑ *Held by the SPEC audit, 2026-11-07:* the seal's mark and the rows it moves follow the
    author's answer to §2's NEEDS-AUTHOR. Under (a) this step also edits K2, C8 and C10 and
    re-pins Phase 58's MA and MC; under (b) it drops the seal's mark and inverts K4; under (c)
    a `revisit` of the design lands first and `spine-mark` changes with it.""",
"""  - Phase 64's remaining rows R1 to R4, R6 and A1 to A4, and mutants M1 to M4 and M7 to M9
    of §4, with their samples under `tools/test/samples/e260/`. Each needle of M1 to M3 and M7
    to M9 occurs once in its file, as step 2 writes M4's and M5's; M7's and M8's are the two
    block Pis' `m` in `seal-fixed-ty`, M3's and M9's `build-pis`'s two arms.
  - ⚑ *Held by the SPEC audit on §2's author call until [[decisions/decision-seal-block-mark]]
    settled (f), 2026-11-07: K2, C8 and C10 are not edited, and Phase 58's MA and MC keep their
    pins.*""")

rep("""  names: the moved fixture, compiled before and refused after; the nine edited seal samples,
  compared old text under old compiler against new text under new, each with its verdict
  and ELF kept. The check census moves the fixture alone. ⚑ *The audit adds K2, C8 and C10
  to the movers to be named, as the author call settles them (§2).* Phases 12, 24, 36, 58 and 60 green,
  Phase 60's K4 and V rows on their pins; Phase 64 green with all seven mutants pinned.""",
"""  names: the moved fixture, compiled before and refused after; the nine edited seal samples
  and every root whose blob holds `lib/capability/lincoll.chiral`, compared old text under old
  compiler against new text under new, each with its verdict and ELF kept;
  `tools/test/samples/_wip/cn-cap-def-let1.prog`, compiled before and refused after at `mk`'s
  lam by rule 1; `cn-cap-def-letw.prog` and `cn-cap-twice.prog`, refused before and after, their
  text moving from `field binder usage mismatch` to rule 1's. The check census moves the
  fixture and those three probes. ⚑ *The audit's addition of K2, C8 and C10 to the movers is
  void under [[decisions/decision-seal-block-mark]] (f), 2026-11-07: they keep their verdicts.*
  ⚑ *Found by the census of 2026-11-07 and outside rule 3: rule 1 refuses CN-02's
  `cn-cap-let1.prog` and `cn-cap-field1.prog` too, an unmarked `(the (=> I64 Unit) …)` and an
  unmarked field over a capture of `a` (`records/concurrency.md:33`), and this list did not
  name them. The re-audit takes rule 1's movers.* Phases 12, 24, 36, 58 and 60 green, Phase
  60's K4 and V rows on their pins; Phase 64 green with all nine mutants pinned.""")

rep("""- **Size:** L, about 95 lines of compiler source in 4 files (`kernel` about 45, `diag` about
  15, `loader` 1, `seal` 1), about 25 lines over 15 test files, and about 130 of gate.
  Commit 3.""",
"""- **Size:** L, about 80 lines of compiler source in 7 files (`kernel` about 37, `diag` about
  15, `surface` and `parse` about 25, `loader` 2, `seal` 1, `lincoll` 1), about 25 lines over
  15 test files, and about 150 of gate. Commit 3.""")

rep("""**Totals:** four commits, three promotions. Compiler source: about 195 lines over 17 files,
the 12 of the design's 13 that hold the Pi (`terms.chiral` out), `surface.chiral`,
`closconv.chiral`, `diag.chiral`, `lib/memory/seal.chiral` and the judge""",
"""**Totals:** four commits, three promotions. Compiler source: about 180 lines over 18 files,
the 12 of the design's 13 that hold the Pi (`terms.chiral` out), `surface.chiral`,
`closconv.chiral`, `diag.chiral`, `lib/memory/seal.chiral`, `lib/capability/lincoll.chiral`
and the judge""")


# §4 gate rows
rep("""| refused, `load: type mismatch` (rule 4 at `subtype`: the argument is `(=>1 I64 Unit)` by rule 3) |""",
"""| refused, `load: a closure captures a linear value` (rule 1 at `mk`'s lam: its codomain `(=> I64 Unit)` is written unmarked and the lam captures `b`). ⚑ *`load: type mismatch` by rule 4 at `twice` until 2026-11-07* |""")
rep("""| refused, `load: let binds a linear value at quantity omega` (rule 3 marks the partial application, rule 2 refuses the ω binder) |""",
"""| refused, `load: let binds a linear value at quantity omega` (rule 3 marks the Pi after `(1 f Fd)` when `cl2`'s arrow is formed, so the partial application is `(=>1 I64 Unit)`, and rule 2 refuses the ω binder) |""")
rep("""| R5 | `(data Tag ((A (type 0))) (tag))`;""",
"""| R6 | a partial application at an unmarked seat: `cl : (=> (1 b Backend) I64 Unit)`, `(lam (b n) (backend-close b))`; `twice` as R1; a def running `(twice (cl (backend-open "x")))` | refused, `load: type mismatch` (rule 3 marks the Pi after `b`, so `(cl …)` is `(=>1 I64 Unit)`, and rule 4 refuses it at `subtype` against `twice`'s unmarked seat). R1 held this rule until 2026-11-07 |
| R5 | `(data Tag ((A (type 0))) (tag))`;""")
rep("""`compile-main` running `(cl (lin 2) 40)` | compiles, runs, exits 42 |""",
"""`compile-main` running `(cl (lin 2) 40)` | compiles, runs, exits 42 (rule 3 marks the Pi after `(1 l Lin)` when the arrow is formed, so the inner lam's capture of `l` passes rule 1) |
| A4 | a written marked codomain, `mux-step`'s spelling: `(data Lin () (lin (1 v I64)))`; `ap : (=> (1 l Lin) (=>1 I64 I64))`, `(lam (l n) (case l ((lin v) (+ v n))))`; `compile-main` running `(ap (lin 2) 40)` | compiles, runs, exits 42 (the written `=>1` holds the inner lam's capture) |""")
rep("""| A3 | `tools/test/samples/e258/k4_linear.prog`, a sealed block capturing a linear `Lin` | compiles, runs, exits 5 |""",
"""| A3 | `tools/test/samples/e258/k4_linear.prog`, a sealed block capturing a linear `Lin` | compiles, runs, exits 5 (each of the block's two lams checks against a marked Pi) |""")

rep("""needle occurs once and the file changed (`tools/test/linear-record.sh:49-57`). M1 to M5 and
M7 are compilers built""", """needle occurs once and the file changed (`tools/test/linear-record.sh:49-57`). M1 to M5 and
M7 to M9 are compilers built""")
rep("""| empty: every row on its verdict, and each of M1 to M7 handed in once |""",
"""| empty: every row on its verdict, and each of M1 to M9 handed in once |""")
rep("""| M1 | 1 | `captures-linear?`'s body answers `false` | R2, R4: each compiles |""",
"""| M1 | 1 | `captures-linear?`'s body answers `false` | R1, R2, R4: each compiles. R1 joined 2026-11-07, when it moved to rule 1 |""")
rep("""| M3 | 3 | `spine-mark`'s body answers `v`, which removes the rule at both sites | A2: refused at the capture. R1, R3: `mk`'s and `cl2`'s bodies refused at the capture, so their needles go missing. A3: the block's inner lam checks against the unmarked `Unit` Pi and is refused at the capture |""",
"""| M3 | 3 | `build-pis`'s first arm removed: no Pi after a linear binder is marked | A2: refused at the capture. R3, R6: `cl2`'s and `cl`'s bodies refused at the capture, so their needles go missing. ⚑ *Until 2026-11-07 M3 was `spine-mark`'s body answering `v`, red R1, R3, A2 and A3. R1's codomain is written and A3's marks are the seal's, so neither is reached now* |""")
rep("""| M4 | 4 | `(qeq m m2)` removed from `subtype`'s `v-pi` arm | R1: compiles |""",
"""| M4 | 4 | `(qeq m m2)` removed from `subtype`'s `v-pi` arm | R6: compiles. ⚑ *R1 until 2026-11-07* |""")
rep("""| M7 | the seal | `seal-fixed-ty`'s block Pi back to `(qw)` | A3: `load: seal must be declared at its fixed type` |""",
"""| M7 | the seal | `seal-fixed-ty`'s `Region` block Pi back to `(qw)` | A3: `load: seal must be declared at its fixed type` |
| M8 | the seal | `seal-fixed-ty`'s `Unit` block Pi back to `(qw)` | A3: `load: seal must be declared at its fixed type`, since the declared `=>1` marks both Pis |
| M9 | 3 | `build-pis`'s second arm marks only the outermost Pi of a `->1` or `=>1` chain | A3: `load: seal must be declared at its fixed type`, since `seal.chiral:18`'s `Unit` Pi is then unmarked |""")
rep("""- **Done when:** Phase 64 is green with M0 to M7 pinned""", """- **Done when:** Phase 64 is green with M0 to M9 pinned""")

# step 4 and residue
rep("""its check rewritten
  to §4's rows and seven mutants;""", """its check rewritten
  to §4's rows and nine mutants;""")
rep("""`CK35`'s design re-attributes them. A written `=>1` on a codomain rule 3 marks anyway, as
  `(=> (1 b Backend) (=>1 I64 Unit))`, is a type `conv` tells apart from the bare spelling
  (§2); it fails closed, no site writes it, and eta converts. Marked arrows""",
"""`CK35`'s design re-attributes them. A codomain written as its own arrow is marked only as
  written, so `(=> (1 b Backend) (=> I64 Unit))` over a capture of `b` is refused at its lam
  and is written `(=>1 I64 Unit)`, as `mux-step` is in step 3. ⚑ *This read that a written
  `=>1` on such a codomain is a type `conv` tells apart from the bare spelling and no site
  writes it, until 2026-11-07.* Marked arrows""")
rep("""and of the seal's spelled type in `E258`'s SPEC and
  `docs/arcs/parts/memory-discipline-M9.md`. The `research` run for the containment rule's pin
  (§2, prior art).""", """and of the seal's spelled type in `E258`'s SPEC; a `revisit` of
  `memory-discipline/M9` for the block's mark, which [[decisions/decision-seal-block-mark]] §4
  owes, in place of a doc-audit of `docs/arcs/parts/memory-discipline-M9.md`; the catalog and
  ledger rows of E260, whose text names the spine rule (design §6).
  ⚑ *The `research` run for the containment rule's pin was owed here until FD-158,
  2026-11-07.*""")
rep("""  [[records/author-calls]] `:538`, `:546`, `:756`, [[records/findings]] FD-51 and FD-62,""",
"""  [[records/author-calls]] `:538`, `:546`, `:756`, `:757`, [[records/findings]] FD-51, FD-62
  and FD-158, [[decisions/decision-seal-block-mark]],""")

open(p,'w').write(s)
print('written')
