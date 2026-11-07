---
row: checker-core/CK41
arc: checker-core
title: an argument at a dependent seat is checked pure, so no effectful term's text reaches a type
kind: law
origin: new
req: 3
status: draft
updated: 2026-11-07
---

# checker-core/CK41: an argument at a dependent seat is checked pure

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at `HEAD` `77d274aa`. `lib/`, `bin/`, `prog/` and `tools/test/` are unchanged since
`940d196e`, where the probes ran. `bin/chirality-bin` is sha256 `17a6769d…`, 1,757,560 B, the
binary `docs/arcs/parts/memory-discipline-M4.md` §11.1 probed. Every probe is a single check, or
a compile and a run, over a `git archive` of `bin`, `lib` and `prog` in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/ck41/`
(sources in its `p/`, the census in its `census.py`), each under a watchdog that kills the process
group past 600 MB resident. Every `lib/` line below is read at `HEAD`.

## 1. The obligation

- **The row:** an argument whose text can reach a type is pure. A seat is dependent when the
  rest of its arrow names its binder, in a later domain, the result, or a row. At such a seat
  the argument is checked at the pure ambient, `seat-none`, whatever its quantity, so two
  evaluations of one term are never one value to `conv`. An effectful length is bound by a
  `let` first, and the type names the binder.
- **Why `1` as well as `w`:** the row names `w`. `seat-at` returns the ambient for every
  quantity but `0` (`lib/typing/kernel.chiral:601`), and probe c3 below accepts a `Tag` minted
  for one `Cap` as the `Tag` of a second through a `1` seat.
- **Serves:** requirement 3 of [[arcs/checker-core-arc]], "A rule the tree records as refusing
  refuses every case it claims to refuse". `E259`'s index rule claims every index is
  `(refine I64 (>= 0) (< n))` and "proven at compile time" (`lib/memory/buf.chiral:17-18`), and
  t7 writes 4,000 bytes into a 16 B cell.
- **Goal:** [[goals/self-hosting]], condition 4, through requirement 3. [[goals/enforcement]],
  through the bounds class `E259` and `E84` hold by type
  ([[banks/attack-position]] Shard 1, `docs/banks/attack-position.md:88`).
- **Consumer:** `E84`, whose SPEC takes `CK36`, `CK39`, `CK40` and `CK41` at step 0
  (`docs/arcs/parts/checker-core-CK40.md:41`).

## 2. What the tree holds

- **Bank:** none refracts the judgment (`docs/arcs/checker-core-arc.md` §3).
  [[banks/erasure]] shard B states the rule this row extends: "a `q=0` position must be pure",
  built at the one bit by `seat-at` (`docs/banks/erasure.md:79`). The kernel's own comment says
  the same of types: `seat-none` is "the pure ambient: every top-level caller, every type
  judgment and every erased position runs at it" (`lib/typing/kernel.chiral:587-589`). A
  dependent `w` seat is both a run-time position and a type position, and only the first half
  is judged today. This is a checker law. Its exposed position is swept already:
  [[banks/attack-position]] Shard 1 carries the class "a length read twice through an
  effectful term that the types treat as one value" (`docs/banks/attack-position.md:88`),
  answered by `E84`'s bound block and owed to this row.

| what exists | where | rung | reached by |
|---|---|---|---|
| an application checks its argument at `(seat-at q amb)` and returns `(clos-apply cod av)`, `av` the argument evaluated | `infer-app2`, `lib/typing/kernel.chiral:1074-1085`, the substitution at `:1084` | IMPLEMENTED | `infer`'s `t-app` arm `:945`, and every check through `subsume` `:1160-1170` |
| `seat-at` sends `q0` to `seat-none` and every other quantity to the ambient | `:601` | ENFORCED for `q0` (E171, Phase 36, `tools/test/membrane.sh:30`) | `:1078`, `:1093`, `:1176`, `:1306`, `:1337` |
| a global or an extern evaluates to a stuck neutral, and two neutrals convert when their heads match by name and their spines convert | `eval-term` `:720-721`; `head-eq` `:805-810`; `conv-neut` `:812-817`; `conv-spine` `:850-856` | IMPLEMENTED | so `(rd t)` is `v-ne (n-global "rd") [t]`, equal to every other `(rd t)` |
| a `let` binder holds no value: the context stores a type, and `env-of` yields a fresh neutral per binder | `Ctx` `:421`; `env-of-go` `:658-662` | IMPLEMENTED | binding a length once is today's defence (c6, t8) |
| `eval-term` substitutes a let's value where a term is evaluated | `:718` | IMPLEMENTED | a `let` written inside an argument carries its value into the codomain (`docs/arcs/parts/checker-core-CK40.md` A16) |
| a constructor's arguments are checked at `(seat-at q amb)` with their field's quantity, and its type arguments come from the arguments' inferred types | `check-con-args` `:1297-1308`; `solve-slots` `:1323-1341` | IMPLEMENTED | no field type names a sibling field, `E48` being absent (`checker-core/CK17`), so no constructor argument's text enters a type |
| a refinement operand keeps a literal or a bare variable and drops anything else, a global name at `:1555` and an application at `:1556` | `fold-atoms` `:1547-1557` | IMPLEMENTED | an effectful argument at a refined seat loses its fact; so does a pure one, and a global name (c7, c7b), which is PRB-149 and `checker-core/CK43` |
| the membrane's two refusals | `jg-pure-crossing`, `jg-row-exceeds`, `lib/typing/diag.chiral:111`, `:113`, rendered `:473`, `:475` | ENFORCED | `Judg` holds 46 arms at `:99-116` |

**The seats.** An s-expression scan of the 346 `.chiral`, `.prog` and `.port` files under
`lib/` and `prog/` at `HEAD` reads every top-level `extern`, `declare` and four-item `def`
whose type is an arrow, and marks a `1` or `w` binder whose name occurs later in its arrow.
**12 dependent seats, all `w`, and no `1` seat is dependent anywhere.**

| function | seat | where | probe |
|---|---|---|---|
| `bbuf-new` | `w n` | `lib/memory/buf.chiral:59` | t5 to t7: exit 65 |
| `bbuf-grow` | `w m` | `:62` | c2: exit 65 |
| `buf-new`, `hbuf-new` | `w n` | `:41`, `:50` | same arm as `bbuf-new`; the gate's C1 |
| `buf-grow`, `hbuf-grow` | `w m` | `:44`, `:53` | same arm as `bbuf-grow`; C1 |
| `buf-from-arr`, `hbuf-from-arr` | `w n` | `:46`, `:55` | C1 |
| `bbuf-fill-from`, `bbuf-from-bytes` | `w n` | `:78`, `:89` | a def's seat, the shape of t7's `wr` |
| `pool-create` | `w n` | `lib/ports/pool.port:26` | c4: two pools at two reads type alike; offsets are unrefined `I64` checked at run time (`:22-25`, `:27`), so no memory route |
| `grid-new` | `w n` | `lib/protocol/grid.chiral:131` | C1; its seat sits in a `->` arrow, and the argument is still checked at the caller's ambient |

The seats with no route: every `0` seat is pure already (t1, t2). The seal's arms take `n` at
`0` and the block at a `1` seat its result does not name (`lib/memory/buf.chiral:67-69`,
`lib/memory/seal.chiral:18`), so t2 and t3 refuse. `E258`'s `Region` binder is the block's
lambda parameter, and no `Region` value exists to pass except a variable. A `let` binder is
opaque. A narrowing guard reads only a constant or a bare variable (M4 §11.1, r1).

**Probes.**

| # | route | result | means |
|---|---|---|---|
| t4 | `E84`'s pre-audit `seal-bld` at `(rd t)` under §11's stand-in header, the block filling to `(rd t)` | **loads** | M4 §11.3 |
| t5, t6 | `bbuf-new s (rd t) 0` inside `seal`, then `wr s (rd t) bb 0` | exit 0; t6 prints `16004000`: the cell grew the heap 16 B and the loop wrote 4,000 bytes | the second read returns 4000 |
| t7 | t6 with a `Bytes` allocated between the reads | **exit 65**: the neighbour's first byte is `A` | CWE-787 from a program every check passes |
| t8, t9 | `E84`'s audited `seal-bld2`, the block binding `m`: filling to `m`; filling to `(rd t)` | loads; `type mismatch` | binding the length closes `E84`'s own route |
| t1, t2 | `seal-bytes (rd t)` | `effectful application at a pure seat` | a `0` seat is pure |
| t3 | `seal-bytes 5` over `bbuf-new s (rd t) 0` | `type mismatch` | |
| c1 | the length read from a region cell, `(clamp (buf-get s I64 1 cell 0))`, the cell written to 4000 between the reads | **exit 65** | no process effect is needed: `(st s)` suffices, and the effect sits under a pure `clamp` |
| c2 | `bbuf-grow s 1 (rd2 t) bb0 0`, then `wr s (rd2 t) g 0` | **exit 65** | the `grow` seat is a second producer |
| c3 | `use (mint unit) t`, `t` stamped from another `(mint unit)`, over `stamp : (=> (1 c Cap) (Tag c))`, `use : (=> (1 c Cap) (Tag c) I64)` | **loads** | a `1` seat is the same route |
| c3b | control: `c1`, `c2` minted into `1` lets, `use c2 (stamp c1)` | `type mismatch` | |
| c4 | `two (rd t) (pool-create (rd t)) (pool-create (rd t))` over `two : (=> (w n I64) (1 a (PoolR n)) (1 b (PoolR n)) I64)` | loads | three reads, one type |
| c6 | t7 with the length bound once, `(let (n (rd t)) … (wr s n bb 0))` | exit 49, the neighbour intact | the shape every refusal below points to |
| c5 | no effect: `(case (let (n lo) (the (W s n) (mkw 4000 (bbuf-new s n 0)))) ((mkw k bb) (wr s k bb 0)))` | **exit 65** | PRB-146 (`CK40`) reaches an `E259` overrun: the let's escaped level lands on the arm's `k` |
| c5b | control: c5 with `lo` in place of the inner `let` | `type mismatch` | |
| c7 | no effect: `bbuf-new s (clamp 0) 0`, then `bbuf-put s (clamp 0) bb 16 65` | **exit 65** | PRB-149 (`CK43`) reaches an `E259` overrun through a `0` seat |
| c7b | c7 with the global `lo` in both places | loads, **exit 65** | a global name is no operand to `fold-atoms` (`:1555`) |
| c7c, c7d | c7 with the literal `1`; with a `let`-bound `n` | `cannot prove refinement`, both | |

**The census of call sites.** The 12 functions are applied at 12 sites in `lib/` and `prog/`:
`bbuf-fill-from` 2, `bbuf-new` 1, `pool-create` 3, `grid-new` 6. Every argument at a
dependent seat is a variable or a literal: **0 non-value arguments, 0 effectful.** Over
`tools/test/` as well, 4 arguments are non-values, all pure negative literals spelled
`(- 0 8)` or `(- 0 1)`, in `tools/test/samples/e259/b4_negative.prog`, `l01_buf_new.prog`,
`l08_hbuf_new.prog` and `l15_bbuf_new.prog`, each refused today by the refinement. The
effect test reads a top-level name's arrow (`=>`); no local shadowing touches the four.

## 3. The delta

1. **One seat choice is missing, at one site.** `infer-app2` checks every non-`0` argument at
   the ambient (`:1078`) and substitutes it (`:1084`). It is the only place an argument's text
   enters a type: a `let` binder is opaque (`:658-662`), a constructor argument enters no type
   while `E48` is absent, a type argument is checked at the pure seat as a type, and a refined
   operand that is no literal or variable is dropped (`:1555-1557`). Every route in §2 passes
   through `:1084`: t7, c1, c2, c3, c4.
2. **A dependence test is missing.** Checking every non-`0` argument pure would refuse
   `(put (i64->str (rd t)))` and every nested effectful call. The rule needs to know whether
   the rest of the arrow names the binder, and nothing in the kernel answers that today.
3. **The refusal needs its own arm.** `jg-pure-crossing` reads "use => not ->"
   (`lib/typing/diag.chiral:473`), which is wrong advice here, and Phase 36 reads it verbatim
   (`tools/test/membrane.sh:30`), as do `prog/gate-region-buffer.chiral:264`,
   `prog/gate-seal.chiral`, `prog/gate-effect-row.chiral` and `prog/gate-test-floor.chiral`.
4. **Nothing to migrate.** §2's census finds no shipping or gate site that passes an effectful
   argument at a dependent seat, so no root's check moves.

**Verdict:** a real delta: the seat choice at `infer-app2`, the dependence test, one arm, and
a gate.

## 4. The shapes

Every shape must refuse t7, c1, c2 and c3, and admit c6.

### Shape A: A-normal form at every dependent seat

- **Form:** an argument at a dependent `1` or `w` seat must be a variable, a literal or a
  lambda. Anything else refuses.
- **Costs:** the 4 gate fixtures in §2 change their refusal from `cannot prove refinement` to
  the new arm. `E84`'s planned loop recurses as `(fill s n (+ c 1) …)` at the dependent `w c`
  seat of its own `fill` (M4 §11.1's base probe, §10.3's loop; t8's header), so every cursor step takes a `let`. Pure
  non-values are deterministic and harmless at the seat, so the rule refuses programs that are
  sound.
- **Forbids:** every route in §2. It also hides PRB-149 at `w` seats, since every operand
  becomes a variable, and leaves it open at `0` seats (c7b), where the row does not reach.

### Shape B: the checker inserts the binder

- **Form:** an effectful argument at a dependent seat is bound by an implicit `let` around the
  application, and the codomain names the fresh binder.
- **Costs:** the binder's scope ends at the application, so its result type names a level the
  context lacks. Under `CK40`'s chosen Shape A (`docs/arcs/parts/checker-core-CK40.md:251-256`)
  that refuses as `jg-let-escapes` at every such application: Shape D with a misleading message
  and a second construction. Without `CK40`, it produces c5's form, which overruns. Hoisting the
  binder to an enclosing statement, as Lean 4's `(← e)` does, changes effect order among
  siblings, and the checker returns no elaborated term to hoist into.
- **Forbids:** only what `CK40` makes it forbid.

### Shape C: substitute values, close the rest

- **Form:** a syntactic value substitutes, as the value restriction admits only values
  (FD-158, FDEGTLDI:309). Any other argument closes the codomain over a fresh existential or a
  generative opaque head that `conv` equates with nothing else.
- **Costs:** the tree has no existential type former: a dependent pair fails at load
  (`data-group: unknown name c`, M4 §11.1 x1). A generative head needs a new `Neut` arm, a
  fresh-name supply threaded through a kernel that carries none, and a quote back to `Term`.
  The result is a value no later call can use, so it buys nothing over a refusal.
- **Forbids:** what D forbids, at the price of a new type former.

### Shape D: a dependent seat is a pure seat

- **Form:** in `infer-app2`, when the argument is not a value and the ambient is not already
  `seat-none`, the kernel asks whether the Pi depends on its binder. If it does, the argument
  is checked at `seat-none`, and an effectful argument refuses with a new arm, "effectful
  argument at a dependent seat (bind it with let first)". The dependence test is one of two:
  - **D1, by `conv`:** apply the codomain closure, and the seat row, at two distinct fresh
    levels and compare them with `conv` at the level past both. Equal means no judgment can
    tell the argument apart, since every judgment that reads a type reads it through `conv`,
    `subtype` or `entails` over the same values.
  - **D2, by syntax:** a walker over `Term` for de Bruijn index 0 under binders, across the 16
    arms of `lib/surface/syntax.chiral:18`, refinement atoms and rows.
- **Costs:** 0 call sites in `lib/`, `prog/` or `tools/test/` change (§2). A pure non-value
  stays admitted, so `E84`'s `(+ c 1)` is untouched, and so are the four gate fixtures. D1
  costs two closure applications and one `conv` per application of a non-value in an
  effectful context; the compiler's own source is almost all `->`, where the test never runs.
  D2 is about 40 lines of new walker with no precedent at `HEAD` (`uses-below` lives in the
  unimported `lib/surface/terms.chiral:40`, over five arms).
- **Forbids:** an effectful term at any dependent seat, at `1` and `w`, from every producer
  and every consumer: t7, c1, c2, c3, c4, and a `let` written inside an argument, since the
  argument is checked whole. It admits c6, t8, and an effectful argument at a seat its arrow
  never names.

**The tree does not settle the shape alone.** A, B with `CK40`, and D are all buildable. It
settles the rule's form: shard B's purity of erased positions (`docs/banks/erasure.md:79`)
and the kernel's statement that every type judgment runs at the pure ambient (`:587-589`).
D is that rule applied to the type half of a dependent seat.

## 5. The call

- **Chosen:** Shape D, with test D1. D is the existing purity rule extended to the one
  position that reaches a type without it, it changes no call site, and it keeps every pure
  argument E84's loop passes. A refuses sound programs and adds a cost at E84's cursor.
  B under `CK40` is D with a worse message, and without it B is c5. C needs a type former
  the tree lacks to buy a value nothing can use. D1 over D2 because it reuses the judgment's
  own equality: a codomain `conv` cannot tell apart at two fresh variables is one in which
  the argument's text can change no verdict.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | refuse, bind implicitly, or close | RESOLVED: refuse at the pure seat (D) | shard B (`docs/banks/erasure.md:79`); the pure ambient for every type judgment (`lib/typing/kernel.chiral:587-589`); §4: B reduces to D under `CK40`, C has no type former |
| 2 | which quantities | RESOLVED: `1` and `w` | `seat-at` treats both alike (`:601`); c3 |
| 3 | dependence by `conv` or by syntax | RESOLVED: `conv` (D1) | it reuses `conv-struct`'s Pi arm (`:777-787`), which already compares rows and codomains at fresh levels; the SPEC measures its cost on the self-host check |
| 4 | a new arm or `jg-pure-crossing` | RESOLVED: a new arm, `jg-dep-effectful` | the message must say to bind with a `let`; five gate files read the old message verbatim (§3 item 3); one arm per refusal site is how requirement 1 counts |
| 5 | fold PRB-149 in | not this row: DEFERRED to `checker-core/CK43` | c7b reaches it through a global name at a `0` seat, outside any shape here; `CK43` is the rostered owner (`docs/arcs/checker-core-arc.md:661`) |
| 6 | constructor fields under field dependence | DEFERRED to `checker-core/CK17` (`E48`) | `check-con-args` (`:1306`) is the same seat choice; when a field type names a sibling, the same rule applies there, and `CK17`'s design inherits it |
| 7 | the gate's home | DEFERRED to the SPEC | as `CK40` §5 question 7 |

No question here is the author's.

**Composition.** *With `CK40`.* D inserts no binder, so it opens no escape. It does send every
effectful length into a `let`, which raises the number of `let`-bound indices. A
`(let (bb (let (n (rd t)) (bbuf-new s n 0))) …)` escapes, and c5 shows the escape alone
overruns an `E259` buffer, so D is complete only beside `CK40`'s Shape A. The two rows edit
`lib/typing/kernel.chiral` at `:1074-1085` and `:1103-1110`, and build in series. `CK40` §4
rejected ζ for `let` because it would reopen this route (`checker-core-CK40.md:198-201`); D
keeps that reason standing. *With `CK43`.* D admits pure non-values, and PRB-149 drops their
facts at a refined seat (c7), so a pure argument is sound at a dependent seat only once `CK43`
lands. D neither widens nor narrows that route. *With `E84`.* The audited block binds `m`
(t8), whose `seal-bld2` seat for `n` is named by nothing later and so stays admitting; t4's
pre-audit form refuses under D at `seal-bld`'s seat. *With `CK17`.* Question 6.

**The mutants that must redden.** **MK1**, the test answers false (today's code): R1 to R6 and
C1 admitted. **MK2**, the test answers true for every non-value at a `1` or `w` seat: A3 and A4
refused. **MK3**, the rule at `w` alone: R5 admitted. **MK4**, the test compares the final
result type alone and skips later domains: R2 admitted, since `wr`'s `n` appears only in the
next domain `(Bbuf s n)`.

**The gate row that reproduces t7.** R1 is t7's source verbatim. Today it compiles and exits 65.
After the build, `chirality check` refuses it with `jg-dep-effectful`'s message, and
`chirality compile` produces no binary.

### Prior art

**Pinned.** DML keeps index objects pure by giving them their own sort, and connects run-time
values to them through singleton types, DMLPOPL99:223 "connection to run-time values by using"
singleton types, DMLPOPL99:228 "which contains just the integer" n (FD-26). Low\*'s buffer
length is ghost, usable only in specifications, BLDFSMBUF:197 "/// (proof) code only: just like
in C, one cannot compute the length", and BLDFSMBUF:200 declares it `GTot` (FD-160). Both keep
an effectful read out of a type by construction, which is Shape D's rule. A length unknown in
advance is returned under an existential, DMLPOPL99:3121 "pressed using an existential dependent
type, also called weak", and Idris says the same of dependent pairs, IDRISDPAIR:986 "One use for
dependent pairs is to return values of dependent types" (FD-26). That is Shape C, and the tree
lacks the former. The value restriction admits abstraction over values alone, FDEGTLDI:309
(FD-158), which is Shape C's first half and Shape A's.

**Queries run over `records/findings.md`, no match:** `A-normal` 0 hits; `ANF` 2, both the
algebraic normal form of a cipher (`:3013-3014`); `REx` 0; `monadic` 5 and `Lean 4` 11, none on
an effectful argument at a dependent arrow.

**Owed to research, one `FD` row:** F\*'s rule for an effectful argument to a dependent arrow,
whether the elaborator let-binds it by monadic application, refuses it, or closes the binder in
the weakest precondition; Liquid Haskell's A-normalization pass and its existential binders for
the names that pass introduces (Shape B with C as its closer); Lean 4's nested-action lifting,
`(← e)`, the published implicit binder and its effect-order caveat; Idris 2 and Agda, where an
effect is a value of an `IO` type and `do` binds before any index can name it.

## 6. The mint packet

- **Elements:** one. The seat choice, the dependence test and the arm constrain each other:
  the test decides where the seat choice fires, and the arm is its refusal.
- **Not `direct`.** The shape and the test are chosen here over three and one alternatives,
  and the gate's home is open (question 7), so the element goes to `design-to-spec` after the
  mint.
- **Band:** `UNASSIGNED`. The checker-core arc reserves no block
  (`docs/arcs/checker-core-arc.md`, *reserved element block*).
- **Catalog row:**
  `| E<NN> | **A dependent seat is a pure seat**: infer-app2 checks an argument at seat-none when the argument is no value, the ambient is effectful, and the Pi's codomain or seat row differs under conv at two fresh levels; an effectful argument there refuses as jg-dep-effectful, at quantity 1 and w; a let-bound argument and a pure argument are unchanged | law | purity of index terms in a dependent checker; DML's pure index sort and singleton types and Low*'s ghost length (FD-26, FD-160); research owed on F*'s effectful arguments to dependent arrows, Liquid Haskell's A-normalization, Lean 4's nested-action lifting | internal | an effectful argument at a dependent seat was checked at the ambient and copied into the codomain, where conv compares stuck neutrals by name, so two reads of one length typed as one value: E259's bbuf-new took 4,000 bytes into a 16 B cell and overwrote a neighbouring Bytes, exit 65 (PRB-147) | SH |`
- **Ledger row:**
  `| E<NN> | kernel | design | A dependent seat is a pure seat: infer-app2 checks a non-value argument at seat-none when the Pi depends on its binder, by conv at two fresh levels; jg-dep-effectful. Check: refusals R1 t7 verbatim (today exit 65), R2 the consumer seat alone, wr s (rd t) bb 0 over a let-bound bb, R3 the region-cell length under a pure clamp (c1), R4 bbuf-grow at (rd2 t) (c2), R5 a 1 seat, use (mint unit) t (c3), R6 pool-create at (rd t) (c4), C1 one probe per dependent seat the census finds in lib (12 at HEAD, the count pinned); admits A1 t7 with the length let-bound, run, exit 49 (c6), A2 a pure non-value at a dependent seat, fill s n (+ c 1), A3 an effectful argument at a seat its arrow never names, seal-bld2 (rd t) (t8), A4 (put (i64->str (rd t))), A5 the four e259 negative-length fixtures keep cannot prove refinement; mutants, each red: MK1 the test answers false (R1 to R6, C1 admitted), MK2 the test answers true for every non-value (A3, A4 refused), MK3 w seats only (R5 admitted), MK4 the final result type only (R2 admitted); the census of prog/ roots that check, before equal to after; gate home settled in the SPEC; BUILD RULE C1 == C2 | checker-core/CK41 | SH |`
- **Size:** 2 compiler files. In `lib/typing/kernel.chiral`, `infer-app2` (`:1074-1085`) takes
  the seat from a new `dep-seat` of about 8 lines (the value skip and the two-level `conv`), 3
  lines at the call. In `lib/typing/diag.chiral`, the arm in `Judg` (`:99-116`, 46 arms at
  `HEAD`; the SPEC re-takes the count after `CK40`'s arm) and its message, 2 lines. The gate is
  12 check rows, the C1 generator over 12 seats, four mutants and one census comparison, about
  120 to 160 lines wherever question 7 lands. Basis: §4's form; `checker-core/CK40` §6's gate
  size for 13 rows and three mutants. Both compiler files are inside the closure, so the BUILD
  RULE runs.
- **Roster cell,** for the arc's owner: the scaffolder moved `docs/arcs/checker-core-arc.md:659`
  from `open` to `designed`. Its text names a `w` seat and one route. Per §1 it should read `1`
  or `w`, the region-state route (c1) and the `grow` producer (c2) beside t7.
- **Related:** [[arcs/checker-core-arc]], `checker-core/CK40` (PRB-146), `checker-core/CK43`
  (PRB-149), `checker-core/CK17` (`E48`), `checker-core/CK19`, `checker-core/CK26`, `E84`,
  `E259`, `E171`, `records/lenses/problems.md` PRB-147.

### Needed and unrostered

| what | why | where it would go |
|---|---|---|
| **PRB-147 widened** | its text names a process read at `bbuf-new`. c1 overruns through a region cell read under a pure function, c2 through `bbuf-grow`, and c3 shows a `1` seat accepts one `Cap`'s `Tag` for another | an amendment to PRB-147's `measured:` line, owner unchanged |
| **PRB-146 reaches memory** | `CK40` §2 measured no buffer reached. c5 overruns an `E259` buffer with no effect anywhere, exit 65 | an amendment to PRB-146's `measured:` line, owner `CK40` |
| **PRB-149 reaches memory, through a global** | its text names a pure term at a `w` seat. c7 overruns through `bbuf-put`'s `0` seat, and c7b does it with the bare global `lo`, which `fold-atoms` drops (`:1555`) | an amendment to PRB-149, owner `CK43` |
| **a register row for the class** | `docs/definitions/bug-classes.md` has no row for a length read twice through an effectful term; M4 §11.4 item 1 owes it beside `:54` | the register, beside the bounds rows |
| pinned prior art | §5's F\*, Liquid Haskell, Lean 4 and Idris 2 statements are unpinned | one `research` run, an `FD` row |
