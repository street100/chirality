import sys
p = sys.argv[1]
s = open(p).read()
def rep(old, new):
    global s
    n = s.count(old)
    if n != 1:
        sys.exit("needle count %d: %r" % (n, old[:80]))
    s = s.replace(old, new)

rep("status: draft\n", "status: blocked\n")

rep("""> them before this element minted. An implementation run follows THIS file.
""", """> them before this element minted. An implementation run follows THIS file.

**This SPEC is blocked on one author call, the seal under a linear arrow (§2, the sealed
block).** The SPEC audit of 2026-11-07 found that marking E258's block costs more than §2
first stated. Rule 3 then marks every arrow a seal returns, so Phase 60's K2 is refused, and
rule 4 refuses Phase 58's C8 and C10 on its own, which takes them out of E39's mutant sets.
Leaving the block unmarked refuses K4 instead. Each choice moves an asserted row of another
track's built element. Steps 0 to 2 read nothing of the choice; step 3 carries it.
""")

rep("""`416850ec`: 120 and 4 lines), so every line number below for those two files is HEAD's and
step 0 re-takes them.
""", """`416850ec`: 120 and 4 lines), so every line number below for those two files is HEAD's and
step 0 re-takes them. ⚑ *At the SPEC audit (2026-11-07, HEAD `f91daa76`, whose four commits
since `416850ec` touch no file cited here) three more cited files carry working-tree edits:
`lib/lowering/upper/seal-erase.chiral` holds E259's three arms (28 lines), so step 1's `:47`
and `:111` read `:50` and `:137` in the tree; `tools/test/arity.sh` holds E259's `Judg` count,
below every line cited here; `tools/test/run-tests.sh` holds Phase 12's and Phase 46's
dispatch lines, so `:397-405` reads `:398-408`. `tools/test/peel-index.sh`, untracked
(E243's Phase 46), spells four-field `t-pi` and `v-pi` patterns in the replacement texts of
its mutants ME and M1 (`:114-116`); step 0 takes it.*
""")

rep("""on the outermost Pi. The block runs once (`seal-erase` places the body once, M9 question 6), so the mark states what the block already is, and K4 keeps its verdict. Twelve other sites spell the seal's type and move with it: `seal.chiral:18`, the `jg-seal-type` sentence, Phase 60's pin of it and nine test declarations (step 3) |""",
"""on the outermost Pi. The block runs once (`seal-erase` places the body once, M9 question 6), so the mark states what the block already is, and K4 keeps its verdict. Twelve other sites spell the seal's type and move with it: `seal.chiral:18`, the `jg-seal-type` sentence, Phase 60's pin of it and nine test declarations (step 3). ⚑ **Held on an author call by the SPEC audit, 2026-11-07.** The mark has a second cost, the next row. The alternative, the block left at `(=> …)`, keeps every other row and refuses K4 under rule 1 (`load: a closure captures a linear value`): Phase 60's K4 inverts, and M9 question 6's reason for the block's quantity, a run holding a linear value, has no program that compiles |""")

rep("""| agrees with rule 3: a sealed block may now return a closure over the linear value it captured. Applied in head position, as E39's C9 does (`tools/test/samples/e39/c09_seal_pure.prog:6`), it checks as before. No root under `lib/` or `prog/` calls `seal` (`git grep '(seal '` at `416850ec`: the pass and two judges) |""",
"""| agrees with rule 3: a sealed block may now return a closure over the linear value it captured. Applied in head position, as E39's C9 does (`tools/test/samples/e39/c09_seal_pure.prog:6`), it checks as before. No root under `lib/` or `prog/` calls `seal` (`git grep '(seal '` at `416850ec`: the pass and two judges). ⚑ **Constrains, found by the SPEC audit of 2026-11-07 in the corpus this cell did not open.** Under the mark every arrow a seal returns is marked, and inside the block rule 3 marks the `Unit` Pi and then `A`'s instance, so the block's result is checked against a marked arrow as well. Three asserted rows move. Phase 60's K2 hands `(seal (=> I64 I64) …)` to `app : (=> (=> I64 I64) I64 I64)` (`tools/test/samples/e258/k2_closure_leaves.prog:9-10`, pinned `exit 42` at `prog/gate-seal.chiral:176`) and is refused by rule 4 at `subtype`. Phase 58's C8 and C10 return an unmarked `(=> I64 I64)` into that marked `A` (`tools/test/samples/e39/c08_seal_escape.prog:7-9`, `c10_seal_annotated.prog:6`); rule 4 refuses them as well as the row does, so their `type mismatch` verdicts hold (`prog/gate-effect-row.chiral:233`, `:235`) and E39's mutant MA, which lets the row pass, no longer turns them: MA's pinned set `L5 L6 C8 C10` (`:480`) loses two rows, and MC's (`:482`) is predicted to lose them the same way. An eta at the use site does not recover K2, since `(lam (x) (f x))` captures the marked `f`, which is linear. Each repair edits another track's gate: K2's `app` taking `(=>1 I64 I64)`, `mk`'s result and C10's annotation written `=>1` |""")

rep("""  to `m`; the seal's block marked, with its twelve spellings; the four test roots and the""",
"""  to `m`; the seal's block marked, with its twelve spellings, held on the author call below; the four test roots and the""")

rep("""- **Refusals:** none. Every target admits Shape A. The seal's mark is the composition design
  §5 hands to this SPEC, resolved by M9 question 6 and rule 1 together.
""", """- **Refusals:** none. Every target admits Shape A. The seal's mark is the composition design
  §5 hands to this SPEC, resolved by M9 question 6 and rule 1 together. ⚑ *The SPEC audit of
  2026-11-07: it does not resolve from those two. With rule 3 the mark refuses K2 and thins
  Phase 58's MA and MC; without it rule 1 refuses K4. Each is an asserted row of a built
  element of another track, `E258` and `E39`, so which one moves is put to the author:*
- **NEEDS-AUTHOR, the seal under a linear arrow.** Under this element's rules a sealed block
  cannot both consume a linear value bound outside it (E258's K4, M9 question 6) and hand back
  a closure its caller may use more than once (E258's K2).
  (a) Mark the block `(1 k (=>1 …))`, as step 3 writes. K4 keeps its verdict. Every arrow a
  seal returns is linear, so K2's `app` takes `(=>1 I64 I64)`, E39's C8 and C10 are respelled
  with marked arrows (`mk`'s result, C10's annotation) to stay witnesses of the row, and Phase
  58's MA and MC sets are re-pinned.
  (b) Leave the block unmarked. K2, C8 and C10 keep everything. K4 inverts to a refusal, and a
  sealed run over a linear value cannot be written until a second form of `seal` exists.
  (c) Revisit `checker-core/CK20`'s rule 3 so that a codomain which is a bound type
  variable's instance is not marked, and the result carries the mark of the `A` the caller
  writes. K2, K4, C8 and C10 all keep their verdicts, and the block's result is checked
  against `A` as written, so a closure over the captured value needs `A` written `=>1`. It is
  a design change, and it rests on the callee being parametric in `A`, which holds for a
  defined function, which cannot build an `A` from the linear argument, and which a trusted
  extern meets by its own semantics, as `seal-erase` gives `seal`. Argued here, proved nowhere.
  The audit recommends (c), the one option that refuses no program the tree asserts; (a) is the
  option that needs no revisit.
""")

rep("""**Owed research, none blocking:** the pin for
the containment rule""", """**Owed research, none blocking:** the published answer to
a scoped block that consumes a linear value and returns a value of the caller's type, the
shape of option (c) (§2): Rust's `std::thread::scope` takes its block as `FnOnce` and returns
the block's `T` with no qualifier taken from the block, unpinned and no query run at the
audit; the pin for
the containment rule""")

rep("""  - Save the `gate-check` baseline at the base commit.
""", """  - Phase 12's fixtures are tracked: `tools/test/samples/punch/`, untracked at `416850ec`,
    holds R3's fixture and the reject twins Phase 12 reads.
  - Re-take the needles too: every `tools/test/*.sh` text that spells `(t-pi `, `(v-pi `,
    `(c-pi ` or `s-arr`. At the audit that is `capture-fields.sh:233-234` and, if E243's Phase
    46 has landed, `peel-index.sh:114-116`, whose ME and M1 replacement texts take the fifth
    slot in step 1 (§2, the audit's note).
  - Save the `gate-check` baseline at the base commit.
""")

rep("""    `eval-term` (`:715`) carries `m`; `quote-val` (`:865-867`) carries it; `ub-at` (`:1389`)
    and `sc-at` (`:1419`) carry it; the other eleven kernel lines gain a pattern slot.""",
"""    `eval-term` (`:715`) carries `m`; `quote-val` (`:865-867`) carries it; `ub-at` (`:1389`)
    gains a slot and `sc-at` (`:1419`) carries it; the other ten kernel lines gain a pattern
    slot.""")

rep("""`lib/lowering/upper/closconv.chiral`: the
    fourteen `c-pi` lines gain a slot,""", """`lib/lowering/upper/closconv.chiral`: the
    thirteen `c-pi` code lines gain a slot (fourteen with the comment at `:307`),""")

rep("""    `subj-lam-binder` elsewhere), and `dg-linear-msg`'s arm:""",
"""    `subj-lam-binder` elsewhere, each head padded as its table pads them, since M10 builds
    its needle at column 21, `tools/test/arity.sh:495`, `:501`), and `dg-linear-msg`'s arm:""")

rep("""  - Phase 64's remaining rows R1 to R4 and A1 to A3, and mutants M1 to M4 and M7 of §4,
    with their samples under `tools/test/samples/e260/`.
""", """  - Phase 64's remaining rows R1 to R4 and A1 to A3, and mutants M1 to M4 and M7 of §4,
    with their samples under `tools/test/samples/e260/`. Each needle of M1 to M3 and M7
    occurs once in its file, as step 2 writes M4's and M5's; M7's is the block Pi's `m` in
    `seal-fixed-ty`.
  - ⚑ *Held by the SPEC audit, 2026-11-07:* the seal's mark and the rows it moves follow the
    author's answer to §2's NEEDS-AUTHOR. Under (a) this step also edits K2, C8 and C10 and
    re-pins Phase 58's MA and MC; under (b) it drops the seal's mark and inverts K4; under (c)
    a `revisit` of the design lands first and `spine-mark` changes with it.
""")

rep("""  and ELF kept. The check census moves the fixture alone.""",
"""  and ELF kept. The check census moves the fixture alone. ⚑ *The audit adds K2, C8 and C10
  to the movers to be named, as the author call settles them (§2).*""")

rep("""the base, runs M0, the base compiler, green on every row, and pins each mutant's FULL red set.""",
"""the base, runs M0 of the table, built by the mutants' own path, green on every row, and pins each mutant's FULL red set.""")

rep("""| M1 | 1 | `captures-linear?`'s body answers `false` | R2, R4: each compiles |""",
"""| M0 | the base | none: a compiler built from `prog/compiler.prog` over an unedited scratch `lib/` by M1's path, and `pp.prog` resolved over the same scratch `lib/` | empty: every row on its verdict, and each of M1 to M7 handed in once |
| M1 | 1 | `captures-linear?`'s body answers `false` | R2, R4: each compiles |""")

open(p, "w").write(s)
print("ok")
