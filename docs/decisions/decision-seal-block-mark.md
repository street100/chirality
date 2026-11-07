---
node: decision-seal-block-mark
layer: decision
related: [design-principles, decision-effect-facets, decision-inspiration-policy, arcs/parts/checker-core-CK20, arcs/parts/memory-discipline-M9, records/author-calls, records/findings]
status: settled
updated: 2026-11-07
---

# Decision: a closure's mark comes from what it captures, and the seal's block is `=>1` in its one form

Derived 2026-11-07 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`,
for `records/author-calls.md:757`, re-entered with FD-158
(`records/findings.md:5226-5245`). It is `draft` until the check run that follows
every dissolution has tried to revive an eliminated option, and the author keeps
a veto.

⚑ *Settled 2026-11-07 by its check run (`.planning/protocol/reconcile.md` §What keeps a dissolution honest): no eliminated option revives. `w0`'s inner λ is checked at its written unmarked Pi with `x` in its context, so rule 1 refuses it (`lib/typing/kernel.chiral:1136-1143`). A concrete partial application reads the mark from its type at `infer-app2`, so nothing is set at elimination. Two corrections go to the revisits. `seal-fixed-ty` (`lib/module/loader.chiral:484`) marks both block Pis, the `Region` one at `:488` and the `Unit` one at `:489`, since a multi-binder λ is nested (`lib/surface/surface.chiral:135`) and K4 captures `l` at its `u` λ, which `E260` SPEC step 3 reached through rule 3 alone. For a variable domain §4's `infer-app2` alternative is rule 3's elimination half renamed and leaves the class open (a field of arrow type, or a written codomain arrow, after `(1 a A)`), so `checker-core/CK35` takes it, as `CK20.md` §Scope already assigns that class under rule 3.*

## 0. The fork

`E260` makes a closure over a linear value linear, written `=>1`
(`docs/arcs/parts/checker-core-CK20.md:297-313`). Its rule 3 marks the codomain
instance of a Pi whose domain is linear or whose own mark is `q1`, at `check-body`
and at `infer-app2` (`CK20.md:302-304`), and sits in neither `conv` nor `subtype`
(`docs/elements/specs/E260-closure-linear-SPEC.md:66`). `E258`'s seal takes a block
`(1 k (=> (row (st s) e) (0 s Region) Unit A))` and returns `A`
(`lib/memory/seal.chiral:18`, `lib/module/loader.chiral:484-494`). Under rule 3 one
fixed block mark cannot keep both of `E258`'s rows. Marked, every arrow a seal
returns is marked and K2 is refused. Unmarked, rule 1 refuses K4's block. The run of
2026-11-07 left (d) and (e), both over rule 3.

The question here: with the mark derived from what a closure captures at its λ,
the rule FD-158 finds in all three qualifier systems, does the fork between (d)
and (e) survive?

| option | what it is |
|---|---|
| (d) | rule 3 kept. The seal binds `(0 m Mult)` and its block is `(=>m …)` |
| (e) | rule 3 kept. A second seal form whose block is `(=>1 …)`, beside today's unmarked one |
| (d′) | rule 3 replaced by capture-derived marking, with (d)'s `Mult` variable kept |
| (e′) | rule 3 replaced, with (e)'s two forms kept |
| (f) | rule 3 replaced, and one seal whose block is `(1 k (=>1 …))` and whose result is `A` as the caller writes it |
| (b′) | rule 3 replaced, and one seal whose block is unmarked |

(f) is the block type the registered (a) wrote, without (a)'s respelling of K2,
which rule 3 alone forced. (c) and (c′) were exemptions inside rule 3 and fell on
2026-11-07 (`records/author-calls.md:757`, the kept text). They do not re-enter.

## 1. The derivation

**The published rule.** In Walker, Alms and F° containment is a premise of the
abstraction rule (WALKERSUB:319, FDEGTLDI:361-364, ALMSLONG:1107-1110). FD-158
finds that "In each, a curried arrow's qualifier comes from what the inner closure
captures and is part of its type." (`records/findings.md:5240`, 6(d)). Alms's `K`
is the curried case: the inner arrow's qualifier is the captured argument's own
(ALMSLONG:517-518), and T-Abs_alg reads it off the free variables
(ALMSLONG:1246, ALMSLONG:1201). `CK20`'s rule 1 is F°'s T-LAM already: a λ that
captures a linear value into an arrow whose mark is not `q1` is refused
(`CK20.md:297-299`).

**Why rule 3 exists.** `CK20` delta item 4 marks an arrow after a linear argument in
a curried spine at introduction and at elimination, or P1's 113 targets redden and
PRB-101 checks through a partial application (`CK20.md:127-129`). The census under
it finds every capture of a linear value in the tree inside a multi-binder lam
over a linear first parameter (`CK20.md:94-95`), and no program that applies such a
spine partially and keeps the result (`CK20.md:96-97`).

**Rule 3's work under capture-derived marking.** A multi-binder arrow is one
written binder list, and `build-pis` builds a Pi between each pair of its binders
(`lib/surface/surface.chiral:145-150`). A codomain written as its own arrow is a
separate `s-arr` (`lib/surface/parse.chiral:451`). A Pi `build-pis` builds after a
linear binder types two things, and both hold that binder's value: a partial
application at that point, which holds its applied arguments, and the inner λ of a
lambda-chain inhabitant, where a binder at `1` can be used only in the innermost
body. A Pi it builds inside a `=>1` spine types a partial application of a one-shot
closure, which holds that closure. So the derived mark of each such Pi is `1`, which
is Alms's `K`. Set when the arrow is formed, the mark is in the type: `conv` and
`subtype` compare it (rule 4, `CK20.md:305-313`) and `infer-app2` reads it off the
codomain.

| case | under capture-derived marking |
|---|---|
| the 113 spines | each inner λ checks against a marked Pi, where the signature is one spine (§4 owes the census for the rest) |
| PRB-101's partial application, `E260` R3 | `(cl2 (adopt-fd 5))` is typed `(=>1 I64 Unit)` and rule 2 refuses the ω let, as R3 wants (`E260-closure-linear-SPEC.md:373`) |
| PRB-101's `mk`, `E260` R1 | `(=> (1 b Backend) (=> I64 Unit))` writes its codomain as an arrow of its own, unmarked, and rule 1 refuses the closure over `b` at `mk`'s λ. R1 refuses at `twice` by rule 4 (`E260-closure-linear-SPEC.md:371`). The verdict holds and the reason moves |

Rule 3 does one thing beyond these: it marks a codomain that is a written result
after a linear domain. The seal's `A` is one. The seal's last binder is `k`
(`seal.chiral:18`), so its spine holds no Pi after a linear binder, and `A` is the
block's result. Under capture-derived marking `A` carries the marks of its own
instance, set where that instance's λs are formed inside the block.

**Why rule 3 has to mark the seal's `A`.** Rule 3 marks at instantiation and outside
the comparisons, so a λ's declared type can omit what its closure captures. The
2026-11-07 run's `w0 : (-> (1 x Lin) (-> I64 I64))` checks with an inner closure
over `x`, because `check-body` marks the expected inner Pi, and passes `f`'s seat
`(-> (1 x Lin) B)` (`records/author-calls.md:757`, removed (c)). Rule 3 recovers
soundness only by marking `B`'s instance after the linear `b` at `f`'s application.
A codomain it leaves unmarked reopens that hole, which is how (c) was found unsound,
and the seal's `A` is such a codomain. Under capture-derived marking, `w0` with its
inner arrow written apart is refused at its own λ, as FD-158 derives from F°'s
T-LAM and Walker's T-Abs (`records/findings.md:5240`). Written as one spine,
`(-> (1 x Lin) I64 I64)`, its type is `(-> (1 x Lin) (->1 I64 I64))` and rule 4
refuses it at `f`'s seat, whose codomain is the caller's unmarked `(-> I64 I64)`.
No result needs a mark from its callee's linear domain, and the seal's `A` needs
none.

**The four asserted rows under (f).** Read from the rules by hand. Nothing of `E260`
is built and this run measured nothing.

| row | under (f) |
|---|---|
| K2, `tools/test/samples/e258/k2_closure_leaves.prog:10` | the block `(lam (s u) (lam (x) (+ x 1)))` checks at `(=>1 …)`, since rule 1 refuses only a capture into an unmarked arrow. Its result captures nothing linear and checks against `A` = `(=> I64 I64)`, which `app` takes. Exit 42, text unchanged |
| K4, `tools/test/samples/e258/k4_linear.prog:10` | the block captures `l` into a `q1` arrow, rule 1 passes, and the result is `I64`. Exit 5 |
| C8, C10, `tools/test/samples/e39/c08_seal_escape.prog:7-9`, `c10_seal_annotated.prog:6` | `A` is unmarked, so each returned `(=> I64 I64)` meets `A` as written and the row alone refuses it, as today. Phase 58's MA and MC keep their pinned sets (`prog/gate-effect-row.chiral:480`, `:482`) |

The live compiler ran K2 to 42 and K4 to 5 on 2026-11-07 at `3158545f`, the prior
run's measurement (`records/author-calls.md:757`).

## 2. Eliminations

| option | what removed it |
|---|---|
| (d), (e): rule 3 kept | **P2, `PRINCIPLES.md:59`**: "One atom with no exemptions is what makes the effect typing total." and `:64`, "Authority and resource use are not two accounts." A closure over a linear port holds authority, and rule 3 lets the type of a curried arrow omit it, `w0`'s, then restores the mark at application sites outside the comparison (§1). Rule 3 is sound on every row the tree asserts, and that soundness is what forces it to mark the seal's `A`. **P4, `:140`**: "where a conservative check cannot see safety, the tax lands on safe code". That mark lands on K2, whose block and result capture nothing linear, and rule 1 sees that at the λ, so the tax has no excuse. (d) pays it with a kernel sort and (e) with a second trust root. **Inspiration.** No surveyed system has rule 3, and three state the rule that replaces it (`records/findings.md:5240`, 6(d)) |
| (d′) | **`PRINCIPLES.md` §6, `:223`**: "every rule, tool and check must earn its keep". Without rule 3 nothing outside the block reads its mark, and rule 1 is a bound: a block that checks at some `m` checks at `m` = `1`. The variable tells no literal block apart. Its one use is a block held in a variable of type `(=> …)`, passed with no eta. Lowering refuses that block today (`prog/gate-seal.chiral:173`, row V). After `M9`'s repair (`docs/arcs/parts/memory-discipline-M9.md:200`) the eta `(lam (s u) (g s u))` is the tree's coercion between the marks (`CK20.md:348`, Q3). Against that one eta stands a sort no source composes with QTT grades (`records/findings.md:5242`, NOT SETTLED (vi)), whose free-variable readings Walker states with the proof set as an exercise (WALKERSUB:891, WALKERSUB:894) |
| (e′) | **§6, `:223`.** The marked form admits every block the unmarked form admits, by rule 1 as a bound, and K4 besides. The unmarked form is a second fixed type beside `seal-fixed-ty`, a `jg-seal-type` sentence, a `seal-erase` key and Phase 60 rows over them, and it buys the same one eta (d′) buys |
| (b′) | K4's block captures `l`, so rule 1 refuses it at an unmarked arrow. That is the run `M9.md:201` resolved the block's quantity for. Its own text defers "a second form of `seal`" (`E260-closure-linear-SPEC.md:125`), so it is refused at step 1, as on 2026-11-07 |

(e) was tested for step 1 as well. It schedules nothing for later and is complete on
its own, so step 1 does not refuse it. It falls at step 2 with rule 3.

## 3. The surviving option, (f)

Rule 3 is replaced by capture-derived marking. A Pi that `build-pis` builds after a
linear binder, or inside a `=>1` spine, is marked when the arrow is formed. A written
arrow keeps its written mark. Rule 1 checks every λ against the mark it is checked
at, and `infer-app2` reads the codomain's mark from the type. The seal keeps one
form. Its block is `(1 k (=>1 (row (st s) e) (0 s Region) Unit A))`, the mark on the
outermost Pi as `E260` SPEC step 3 already writes it, and its result is `A` with no
mark taken from the block.

| test | (f) |
|---|---|
| P1, `PRINCIPLES.md:26-28` | a sealed run over a linear value and a free closure leaving a seal are both expressible |
| P2, `:59`, `:64` | a closure's capture is in its type, which `conv` and `subtype` compare |
| P3, `:86` | the kernel refuses `w0` at its λ or at `f`'s seat, and checks K4's capture at the block. No row rests on lowering |
| P4, `:128`, `:140` | K2, C8, C10 and the one-spine signatures keep their text. The mark is written where a closure holds a linear value |
| P5 | does not apply. Linearity is proven on a typeable value |
| §6, `:223` | one seal, a constant mark, no new sort, and rule 3 retired |
| `decision-effect-facets.md:57-64` | "fixed by what it captures" and "No blanket one-shot rule" describe the rule (f) runs on. The clause's subject is continuations, so no elimination rests on it |
| `records/author-calls.md:538` | `=>1` is the ruled spelling, and a marked codomain arrow uses it |
| `CK20.md:347-348`, Q2 and Q3 | exactly once and equality both stand. A literal block is checked at `=>1` directly, so no subsumption enters |

**What the sources say.** Read under `docs/decisions/decision-inspiration-policy.md`.

| source | answer | what it bakes in | here |
|---|---|---|---|
| Alms, `Thread.fork`, ALMSLONG:912-914 | the scoped block is one-use, and the result is `α̂` with no qualifier from the block | dereliction, an unlimited block passing at the one-use arrow (ALMSLONG:905) | the shape transfers: (f)'s block at `=>1` and its `A` the caller's. Dereliction does not transfer (Q3). A literal block checks at `=>1` by rule 1, and a block in a variable takes the eta |
| Rust, `std::thread::scope`, RUSTSCOPE:1-2 | the block is `FnOnce` and the result is the caller's `T` | `Fn` below `FnOnce` as a trait bound | the same transfer. The restriction travels in `T`, set on the closure's own type from its captures (RUSTREFCLOS:315, RUSTREFCLOS:332) |
| Alms `K`, ALMSLONG:517-518, and T-Abs_alg, ALMSLONG:1246 | a curried arrow's qualifier is the captured argument's, read off the free variables | qualifier expressions over type variables | the precedent for marking a `build-pis` Pi at formation. The lattice terms do not enter, since the mark is a constant |
| F° T-LAM, FDEGTLDI:361-364 and FDEGTLDI:388; Walker T-Abs, WALKERSUB:319 | an unrestricted λ captures no linear variable | F°'s two contexts and value restriction; Walker's qualifier on every type | rule 1 as it stands. Alms and F° match the tree's split, the arrow's qualifier as the closure's kind (`records/findings.md:5240`, 6(a); `lib/typing/kernel.chiral:330`) |
| Linear Haskell, LINHASKTEX:1279-1288 | multiplicity polymorphism, one function at two incomparable types | linearity on arrows, refused at `kernel.chiral:330` | its reason is the eta (d′) saves. With rule 1 as a bound a literal block has one type |

Step 6 does not stop the run. Every source the verdict leans on is pinned under
FD-158.

## 4. Consequences and what it leaves open

- **The check run** and **the author's veto**.
- **`revisit` of `checker-core/CK20` rule 3** (`CK20.md:302-304`; `E260` SPEC step 3's
  `spine-mark`, `E260-closure-linear-SPEC.md:270-276`). It carries the replacement:
  where `is-linear` (`kernel.chiral:335`), which takes the signature, meets `build-pis`,
  which has none (`surface.chiral:145-150`); rule 3 leaving `check-body` and
  `infer-app2`; R1's reason moving from rule 4 to rule 1; and a census of the 113
  targets for a codomain written as its own arrow over a closure that captures the
  linear binder. Each such signature writes `=>1` on that arrow, which states the
  capture it holds. The census is owed before the build. This verdict leans on §1's
  rows alone.
- **A Pi after a binder whose type is a variable.** Formation sees the variable, and
  `is-linear` answers `_ false` for it (`kernel.chiral:335-340`). Rule 3 marks that
  partial application at elimination, where the domain's instance is known. Under the
  replacement its mark waits on `checker-core/CK35`'s universe quantity, as rules 1
  and 2 already do (`CK20.md:315-320`), or the revisit derives it at `infer-app2`
  from the applied argument's instance, which is the partial application's own
  capture. The revisit picks one. Either leaves the seal's form as it is, since the
  seal has no Pi after its linear binder.
- **`revisit` of `memory-discipline/M9`** for the block's mark: `seal-fixed-ty`'s block
  Pi at `q1` (`loader.chiral:488`), checked by `conv` at `loader.chiral:631`, and the
  twelve spellings `E260` SPEC step 3 lists (`E260-closure-linear-SPEC.md:289-297`).
  K2, C8 and C10 leave the movers the SPEC audit added (`:320-321`).
- **Externs.** A trusted declaration whose written result is a function after a linear
  binder is honest only if that result's mark is written. Rule 3 marked such a result
  whatever was written. The `CK20` revisit names the externs of that shape, if any.
- **Soundness.** The composition with QTT grades stays argued and unproved
  (`CK20.md:322-330`). FD-158's NOT SETTLED lists the sources left unread
  (`records/findings.md:5242`).
