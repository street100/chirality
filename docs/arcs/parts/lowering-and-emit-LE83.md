---
row: lowering-and-emit/LE83
arc: lowering-and-emit
title: a dispatcher arm types the arguments its dispatcher supplies at the site's own domains, so an arrow the arm received applies through $applyn again
kind: law
origin: new
req: 8
status: draft
updated: 2026-11-22
---

# lowering-and-emit/LE83: higher-order application of an arrow that arrived through a dispatcher lowers

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at HEAD `f311bb68`, 2026-11-22. `lib/` is unmodified in the working
tree and unchanged since `26bfd24c`. The compiler is `bin/chirality-bin`,
sha256 prefix `7aa1941e622d7ab1`, the binary the 2026-11-22 inventory ran. A
build from HEAD's own blob is byte-identical to it (`C0 == committed bin`,
measured below). Three probe jobs ran, each through `tools/contain/contain.sh -m
1024`, one at a time, peak 825 MB. Their scripts, probe sources and logs are in
`records/probes/session-5ac3cc62-le83.tar.xz`, with the one-expression patch as
`le83/u-tl.patch`. The scaffold was written by hand: `pack.py --start` moves the
roster row's state in the arc file, which this run does not edit, so the row
still reads `open`. The orchestrating session moves it.

## 1. The obligation

A closure whose own body applies an arrow it received as an argument lowers when
that argument is supplied by a dispatcher. The application routes through
`$applyn<n>` the way the same application in the closure's def routes today.
Today the dispatcher arm that runs the closure's body leaves the application in
place. It reaches `expr-app`'s default arm,
`(_ (er-skip "higher-order application"))`
(`lib/lowering/upper/lower.chiral:336`). The arm is then measured out of the sum
(`sk-defunc`, `lib/lowering/upper/closconv-driver.chiral:208`), and every def
that names the closure skips behind it.

This is cause C6b of the 2026-11-22 lowering inventory (`records/lowering-and-emit.md`
LE-33). The roster row's ⚑ narrows the row to C6b alone: C6c clears under `LE79`
(`E384`). The row takes over `enforcement/N64` (open, unminted, no design,
`docs/arcs/enforcement-arc.md:618`). N64 states the same defect: *"Under `E256`
as prototyped the argument arrives at the erased word and the arm leaves the
application unrewritten."*

The row serves requirement 8: *"Every def that loads lowers, or the refusal names
why"* (`docs/arcs/lowering-and-emit-arc.md:245`). It does so under the direction
at the end of the arc: *"Make everything lower properly dont leave it for more
enforcement work"* (`docs/arcs/lowering-and-emit-arc.md:733-737`). The form has a
meaning below the type check, so a refusal does not answer it.

## 2. What the tree holds

**The bank.** [[banks/erasure]] shard E is this mechanism: *"every closure is one
word of one program-wide sum"*, dispatched by `$applyn1..M`, and *"each
dispatcher states its parameters and return as the erased word"*. It was built
as `E256` on 2026-11-06 (`docs/banks/erasure.md:82`). The concept is not a
phantom. The sum, the dispatchers, the rewrite of a typed variable head and the
recursion through `$applyn1` are all built. The gap is one context entry that
the arm's rewrite does not fill.

**Where the type goes missing.** `u-arm` builds the arm for constructor `(s, t)`
at dispatcher `n`, which holds `t` stored arguments. When `r = m - t` equals `n`,
the arm runs the site's body through `arm-body`. The rewrite context passed to
`arm-body` is `(u-tl 0 m t (dspec-doms ds))`
(`lib/lowering/upper/closconv.chiral:1439`). `u-tl` types binder position `q` at
the site's domain when `q < t`, a stored argument. It types a supplied argument
`none`
(`:1385-1387`). Its comment says why: *"stored (q < t) at its domain, supplied
unknown, so a dispatcher argument stays unknown"* (`:1381-1383`).

`arm-body` remaps the site's own body under that context (`:1063-1080`). For a
cs-g site the body is `g`'s, the same body `rewrite-one` rewrites as a def under
`def-ctx`, where every parameter carries `g`'s declared type
(`rewrite-one`, `closconv-driver.chiral:285-297`). `rw-app-disp` rewrites a `c-var` head to
`$applyn<n>` only when `ty-of` reads an arrow with at least `n` domains
(`closconv.chiral:1250-1263`). With `none` it falls to
`(cspine (rw ... head) rspine)` (`:1263`), so the application stays
higher-order.

`site-dspecs` already holds all `m` domains of a site
(`:1359-1362`): `g`'s telescope from position `k` for a cs-g site, the literal's
arrow for a cs-lam site. `u-tl` reads them for the stored positions only.

**Why it was left.** `E256`'s SPEC decided this on purpose. Its non-goals list
*"An arm reading its dispatcher arguments at the site's domain types. d4 stays
refused"* (`docs/elements/specs/E256-closure-dispatch-one-closure-sum-SPEC.md:90-91`).
Its §2 verdict on `arm-rw-ctx` reads *"Dispatcher arguments stay unknown, so d4
stays refused"* (`:127`). Its residue reads *"d4's route, an arm reading its
dispatcher arguments at the site's domains. Under F every arrow is one `$clo`,
so the change is small. It needs a roster row"* (`:647-649`). The design it
built from names the same limit (`docs/arcs/parts/enforcement-N63.md:214-222`).

**Recursion through the dispatchers is built and runs.** It happens in two
places today:

- **The default.** `$applyn<n>`'s default for `n > 1` applies its arguments one
  at a time through `$applyn1` (`u-onebyone`, `closconv.chiral:1459-1460`).
- **A stored arrow.** An arm whose body applies a stored arrow calls `$applyn1`
  from inside `$applyn1`. In `e256_foldl`, `at5` applies `(compose ., ., 2 stored)`
  to 5, and the `$applyn1` arm runs `(g (f x))` with `f` and `g` stored. It
  becomes two `$applyn1` calls. Phase 57 R14 pins the fixture at exit 13
  (`prog/gate-closure-dispatch.chiral:184`). It measured 13 here under the
  committed binary.

The lowering resolves these calls before any body lowers, through the signature
pre-scan `def-sigs` (`lib/lowering/compile-back.chiral:84-87`, called at `:436`).
A dispatcher's arms probed one at a time prune against the dispatcher names as
present (`disp-names`, `:369`; the second `prune-fix` in `back-program-x`,
`:433-450`). So a probe arm that calls `$applyn1` is not pruned for it.

**The word at the lowering level.** An arrow type lowers to `nt-word`
(`lib/lowering/compile-front.chiral:101`). Every dispatcher states its
parameters as `lbl-clo` then `n` words, and states its return as the word
(`closconv-driver.chiral:249`, `word-ptys` `:134-136`). Its `Core` type spells
each word position `(c-type 0)`, so the statement is the only source of its
lowering types (`u-apply-ty`, `closconv.chiral:1475`). The arm binder for a
supplied argument is therefore a word register. `expr-args` lowers each argument
with the callee's domain as `expected` and compares no type
(`lower.chiral:317-326`). So a word register passes into `$applyn1`'s `lbl-clo`
position unconverted. R14's stored fields take the same path: they are typed at
an arrow domain, lowered to the word, and passed to `$applyn1`.

**The census.** The inventory counts C6b at 6 direct records in population P and
0 in M: `use41` ×5 and `#(applyn:3)` ×1, the leaf of 4 cascade records
(`INVENTORY.md` row C6b, in `records/probes/session-5ac3cc62-lowering-inventory.tar.xz`).
This run re-ran the inventory's own `skip-census.prog` over the six roots. The
census was built over HEAD's `lib/` and named H here:

| root | Phase 57 | H round | H records |
|---|---|---|---|
| `e256_dispatch_args` (d4) | R16, refused | refused, round 2 | `REC defunc use41`, `LOWER compile-main \| reference stays upper: use41` |
| `e256_through_disp` (h6) | R25, exit 4 | 2 | `REC defunc use41`, `LOWER unused \| reference stays upper: use41` |
| `e256_unreached_arm` (h3) | R15, exit 3 | 2 | the same two |
| `e256_shared` (h7) | R26, exit 45 | 2 | the same two |
| `e256_lam_names_refused` (h3c) | R22, exit 3 | 3 | `REC defunc use41`, `LOWER unused \| lambda stays upper` |
| `e256_foldl` (g9) | R14, exit 13 | 1 | `LOWER #(applyn:3) \| higher-order application` |

`#(applyn:3)` is `compose`'s exact arm at three: all three arguments are
supplied, so `f` and `g` are untyped. No program reaches that dispatcher, so the
program emits with it dropped.

h3c's `unused` is the record `LE82`'s design classes as C7 shape S4 and says
*"clears when `use41`'s arm lowers"* (`docs/arcs/parts/lowering-and-emit-LE82.md:126`,
`:144-148`, `:503`). Its leaf is C6b.

**Gates that pin today's limit.** These rows of
`prog/gate-closure-dispatch.chiral` (`:184-207`) hold the limit:

- R16 holds d4 refused, with the reason *"an arm reading its dispatcher
  arguments at the site's domains is not built"* (`:188-189`).
- R15, R22, R25 and R26 are admission rows. Their fixtures use `use41`'s failing
  arm as the arm that stays out of the sum.
- R27 holds `e256_exact_out`: *"an exact arm out of `#(applyn:3)` leaves its site
  in the sum, 25"* (`:206`). The exact arm is `compose`'s, out for the same
  cause.

Mutants M2, M3, M4, M6, M7, M9, M10, M11, M12 and M13 name one or more of these
rows in their pinned red sets (`:366-377`). M9 names all but R16, M11 names R25.

**The probe.** A copy of `lib/` at HEAD was changed in one expression: `u-tl`
types a supplied argument at the site's domain, as it types a stored one
(`le83/u-tl.patch`). C1 was built from it by the committed binary, and C2 by C1.
**C1 == C2.** Twelve Phase 57 fixtures were then compiled by both the committed
binary (B) and C1, and each ELF was run:

| fixture | B | C1 |
|---|---|---|
| `e256_dispatch_args` (d4) | refused, `use41: its arm does not lower: higher-order application` | **exit 45**, the value `E256`'s SPEC gives as right (`:39`) |
| `e256_through_disp`, `e256_unreached_arm`, `e256_lam_names_refused`, `e256_shared`, `e256_foldl`, `e256_exact_out` | 4, 3, 3, 45, 13, 25 | the same exits and sizes, different bytes (the arm now in the sum) |
| `e256_stored_fields`, `e256_curried`, `e256_map_fns`, `e256_order` | 60, 131, 29, 45 | byte-identical ELFs |
| `e256_above_max` (C6c) | refused, `ground: higher-order application` | the same (`E384`'s, not this row's) |

The census was then built over the changed copy (T) and run over the same six
roots. Every one of them emits in round 1 with **no record at all**.

Over `prog/compiler.prog`, H and T print the same records and the same counts
(`TFNS 2104`, `KEPT 2104`). A third probe (`disp-dump.prog`) printed every
dispatcher body after `closconv-sig-x` over the compiler's blob under H and
under T. The diff is empty, across 346 lines. C1 differs from the committed
binary only because `closconv.chiral` is part of the compiler's own source: the
compiler's own dispatchers do not move.

**The audit's re-run.** The DESIGN audit rebuilt C1 and C2 from HEAD's `lib/`
with the same patch, under `tools/contain/contain.sh -m 1024`, peak 609 MB.
C1 == C2 at 2,183,551 B. All twelve rows above reproduced, sha for sha, and the
census over the six roots printed the same H records and no T record. It added
probes, archived as `records/probes/session-5ac3cc62-le83-audit.tar.xz`:

| probe | what it holds | B | C1 |
|---|---|---|---|
| `p4_self1` | `ap1`'s arm (`m = 1`, `f` supplied) applies a closure of `ap1`'s own site, at depth two and three | refused, `ap1: its arm does not lower` | **exit 13**, the source's 6 + 7 |
| `p1_church`, `p1b_church3` | `twice`'s exact arm in `$applyn2` applies `twice`'s own closure, supplied (Church two two, and two two two) | 4, 16 | 4, 16 |
| `p2_family` | three sites of `$applyn2` whose position 0 is an arrow, `I64` and `(Maybe I64)` | 19 | 19 |
| `p3_lit` | an arm applies a supplied arrow to a lambda literal | refused, `useL` and `use41` | **exit 42** |

B runs the `m >= 2` probes through the default, because the exact arm alone is
excluded and `$applyn1`'s arm at `t = m - 1` holds the arrow stored (R27's
route). C1 runs the exact arm. Each arm reads its own site's domains, so sites
that differ at one position share a dispatcher without a shared type.

**Prior art.**

- **Reynolds.** Defunctionalization makes `apply` recursive by construction:
  *"we must replace each application of a member of FUNVAL (to an argument a) by
  an application of apply"* (REYNOLDS:638-639, FD-18 at `records/findings.md:182`).
  The bodies placed in `apply`'s branches are rewritten by the same rule.
- **OCaml.** `caml_applyN` calls `clos.direct` at the exact arity and otherwise
  applies one argument at a time (OCAMLCMMH:1724-1731, FD-149 at
  `records/findings.md:4984`). The callee's body is compiled once as its own
  function, under its own parameter types. That is Shape C below.

Queries over `records/findings.md` for `dispatcher argument`, `supplied
argument` and `apply is recursive` found no row on how an inlined arm types its
parameters. No source is owed: both pins this design leans on are in the tree.

## 3. The delta

One context entry. A dispatcher arm's rewrite context types a supplied argument
`none` where the site's domain is already in hand (`closconv.chiral:1385-1387`).
The probe shows that filling it is the whole lowering change for C6b. Nothing
else is missing:

- the recursion `$applyn1` → `$applyn1` is built and measured (R14);
- the word at the lowering level already carries a closure (R14, and `LE79`'s
  A1 at `docs/arcs/parts/lowering-and-emit-LE79.md:228-230`);
- the pre-scan and the probe prune already admit a call to a dispatcher from a
  dispatcher.

The rest of the delta is in the gate, which pins the limit as a feature:

- R16 flips from refused to exit 45.
- R15, R22, R25, R26 and R27 lose their subject. Their exits do not move, but
  the arm they use as the one out of the sum now lowers, so they no longer test
  admission.
- The mutant pins that name these rows are re-measured.

Not in the delta:

- An application inside the arm above `M`. That is `n > M`, `E384`'s (`LE79`
  decision 2). The census holds no case of it.
- A domain whose arrow `ty-of` cannot read, such as a type computed or named
  behind a global. That is `LE62` (`E327`), the untyped head.
- An arrow capture of a supplied argument inside the arm. `captys-ok` refuses it
  as an `E256` non-goal (SPEC `:96`), and no census record reaches it. `E387`
  lifts a literal that captures an arrow (its fixture o5), so the owner is in
  this arc.

## 4. The shapes

### Shape A: the arm types every argument at the site's domain

`u-tl` returns `(cnth doms q)` for every position `q`, supplied or stored. The
arm body is the site's body, and the site's domains are the types that body was
checked under. So the context the arm rewrites in is `g`'s own context,
re-indexed. A supplied arrow applied in the body then meets `rw-app-disp`'s
typed-variable branch, and the application becomes `($applyn<n> g a…)`. Its own
def gets the same rewrite today.

- **Costs:** one expression and its comment. `t` stays a parameter only if the
  stored and supplied cases are kept apart in the comment. In the code they
  merge.
- **Forbids:** nothing a program could write. A domain reads as an arrow only
  when it is a `c-pi` term (`is-arrow`, `closconv.chiral:336-337`), and the
  rewrite fires only at an application the kernel accepted in the site's body,
  so the value there is a closure word. A domain that is a type variable or a
  global name reads as no arrow and its application stays as today, which is
  `LE62`'s untyped head and never a word read as a closure. Index
  misalignment in a dependent domain is the exposure the stored positions
  already carry: `ty-of` peels without substituting, and `rw-app-disp` reads only
  arrow-ness and the domain count, which re-indexing does not change
  (`E256` SPEC `:119`, the `st-add-gsite` row).

### Shape B: the dispatcher binders read as `$clo`

Each supplied argument is typed `(c-tcon lbl-clo nil)`. A new `rw-app-disp`
branch sends a head of that type, applied at `n`, to `$applyn<n>`. This is the
reading N63 sketched: *"an arm can read such an argument as `$clo`"*
(`enforcement-N63.md:218-219`).

- **Costs:** a new branch, and a type in the context that no source term has.
  The domain count is lost, so the under/over test at `closconv.chiral:1256`
  cannot run for such a head.
- **Forbids:** typing a supplied argument that is data. A supplied `List` or
  `Maybe` scrutinized in the arm would read as `lbl-clo`, and `arm-dn` would type
  the case inside the wrong data type (`closconv.chiral:1238`, E322's rule). A
  supplied word that is no arrow would read as a closure.

### Shape C: the arm calls the site's def directly

For a cs-g site the arm becomes `(g caps… args…)`, a call to the global, instead
of `g`'s remapped body. `g`'s own body was already rewritten under `def-ctx` with
typed parameters, so C6b never arises. This is OCaml's `clos.direct`
(OCAMLCMMH:1726). The tree builds this spine today for a shallow `g` alone
(`arm-body`'s `none` path, `closconv.chiral:1069-1078`).

- **Costs:** one more call on every exact dispatch, and new bytes in every
  program that holds a closure. A cs-lam site has no global, so it still needs
  Shape A until `E387` lifts every literal. `LE81` retires that `none` path as
  unreachable (`docs/arcs/parts/lowering-and-emit-LE81.md:359-360`), so C would
  revive it as the main route.
- **Forbids:** nothing semantically. Its gain is one copy of each body instead of
  up to `m + 1` copies across the arms. That is a code-size question, not a
  lowering one.

The tree does not settle the choice by itself. A and C are both built forms (A
for stored positions, C for a shallow `g`), and B is the sketch in the design
that chose the representation.

## 5. The call

**Shape A.**

- It is the form `E256` already uses for the stored positions of the same arm.
  `E256`'s own residue names it as the owed route (SPEC `:647-649`).
- It moves no byte in a program whose arms all lower today: four fixtures and
  the compiler's dispatchers were measured identical.
- It clears all six records and their cascades on the probe.
- B mistypes a supplied data argument.
- C pays a call on every dispatch and new bytes in every closure program to fix
  what one context entry fixes. It also leans on a path `LE81` retires.

**The three questions the dispatch asked.**

1. **Can a dispatcher arm call `$applyn` recursively?** Yes, and it already
   does. `$applyn<n>`'s default calls `$applyn1` (`closconv.chiral:1459-1460`),
   and a stored arrow's arm calls `$applyn1` from inside `$applyn1` (R14, exit
   13). A call from a dispatcher to a dispatcher resolves through `def-sigs`
   before any body lowers (`compile-back.chiral:84-87`, `:436`). A probed arm
   prunes with the dispatchers counted present (`:369`, `:433-450`). The probe's
   d4 exits 45 with `use41`'s arm in `$applyn1` calling `$applyn1`.
2. **How is the argument's erased word avoided?** It is not avoided, and it does
   not need to be: the word is the representation. Every closure is one word of
   `$clo` ([[banks/erasure]] shard E), an arrow lowers to `nt-word`
   (`compile-front.chiral:101`), and `expr-args` passes the register into the
   `lbl-clo` position with no conversion (`lower.chiral:317-326`), as R14's
   stored fields already do. What the design avoids is reading the argument's
   **type** off the dispatcher. The dispatcher's `Core` type spells that
   position `(c-type 0)` (`closconv.chiral:1475`), which says nothing. The arm
   takes the type from the site's telescope (`site-dspecs`, `:1359-1362`), which
   is the type the site's body was checked under. That type is used by the
   rewrite alone and is never written into a signature.
3. **How does recursion through the dispatchers terminate?**
   - *At compile time:* `rw` is one structural pass over each arm body. The arms
     are finite: one per (site, stored count `t < m`) at `$applyn1`, plus one
     exact arm per site of arity `n` at `$applyn<n>` (`u-in?`,
     `closconv.chiral:1450-1453`). The inserted `$applyn<n>` is a call by name
     and is never unfolded. The exclusion rounds only grow `ex`, which is
     bounded by constructor × arity pairs (`E256` SPEC §3 step 3(f)). This row
     makes rounds fewer: measured, rounds 2 and 3 become round 1 on five roots.
   - *At run time:* the dispatchers add no cycle of their own.
     - An arm with `r > n` allocates a partial application and returns
       (`closconv.chiral:1440-1441`).
     - A default makes `n` calls to `$applyn1`, each with one argument.
     - An arm with `r = n` runs the site's body, whose every `$applyn` call
       stands for one application written in that body. This is Reynolds's rule
       (REYNOLDS:638-639).

     So every chain of dispatcher calls is a chain of source applications. A run
     diverges exactly where the source program does.
   - *The inner call's arity:* `n` is at most the domain count of the arrow the
     body applies. `collect` walks `g`'s own body as a def, so `E384`'s `M`
     (`docs/arcs/parts/lowering-and-emit-LE79.md:451`) covers every arity an arm
     can apply. Before `E384`, an inner application above today's `M` stays
     higher-order under `E384`'s cause, not this row's.

| # | decision | disposition | basis |
|---|---|---|---|
| 1 | the arm's type for a supplied argument | RESOLVED: the site's domain at that position, as for a stored one (Shape A) | `E256` SPEC `:647-649`; `closconv.chiral:1385-1387`; probe: d4 exits 45, no record on the six roots |
| 2 | the representation of the argument | RESOLVED: unchanged, the word | `docs/banks/erasure.md:82`; `compile-front.chiral:101`; R14 |
| 3 | recursion and its termination | RESOLVED: as built for the defaults and stored arrows; bounded as stated above | `closconv.chiral:1440-1441`, `:1459-1460`; `compile-back.chiral:84-87`; REYNOLDS:638-639; audit probe `p4_self1`, an arm applying its own site's closure three deep, exit 13 |
| 4 | the admission rows R15, R22, R25, R26, R27 losing their subject | RESOLVED: each is re-pointed at an arm that fails on a cause still standing when this row builds, measured again by the SPEC on its base. When no such cause stands, the row retires with the admission machinery under `LE88`. Named and measured by the audit: R15, R22, R25 and R26 keep their fixtures with `use41`'s body calling `sh` (R24's callee, `prog/samples/e315/e256-callee-sh.chiral`, *"body is not a lambda chain"*); on C1 they exit 3, 3, 4 and 45 and the census reads `REC defunc use41 \| its arm calls sh`. That cause is `E323`'s and `E390`'s, so a base where either is built re-points again or retires. R27 needs an exact arm out while the site's `$applyn1` arms lower; `sh` takes the whole site out, and the audit found no cause that separates the two arms once both are typed alike, so R27 retires unless the SPEC finds one | the direction (`lowering-and-emit-arc.md:733-737`): an admission refusal is a debt, not an end; `records/lowering-and-emit.md` LE-32; audit probes `r15b`, `r22b`, `r25b`, `r26b` |
| 5 | Shape C's code-size gain | not this row's: a size question, not a lowering one, and no row is owed for it by this design | §4 |

No NEEDS-AUTHOR.

### Order against the siblings

- **`E256`** is built, and this row extends it. Nothing waits.
- **`E384`** (`LE79`): no logical dependency. The probe ran without it, and
  every C6b record clears at today's `M`. `E384` makes an inner application
  above `M` reach a dispatcher. The two share `closconv.chiral` and both re-pin
  Phase 57 (`E384` R18, this row R16, R15, R22, R25, R26, R27). Build `E384`
  first, since it is minted, then this row on the promoted tree, so the mutant
  pins are measured once over both.
- **`E390`** (`LE81`, minted after its second DESIGN audit): independent.
  `E390`'s over-application split for `j > M` follows `E256`'s route and adopts
  this row's route only if this row changes one
  (`lowering-and-emit-LE81.md:353-354`, `:475-477`). This row changes no route
  for `j > M`, so the split stands. `E390` retires `arm-body`'s `none` path
  (`:359-360`). `u-tl` feeds both paths through `arm-ctx-tl`, so neither change
  touches the other. `E390` also gives `g-param-specs` the cut telescope of a
  manifest def. A site of such a def has `m = d - k`, and `site-dspecs` reads
  the first `k + m = d` domains, which the cut keeps, so `u-tl` reads the same
  domains on either side of `E390`.
- **`E387`** (`LE82`): independent. A cs-lam site's domains come from the
  literal's arrow (`site-dspecs`, `closconv.chiral:1361`), so Shape A covers
  literal sites before `E387` lifts them. Measured: h3c's literal arm, which
  calls `via use41`, emits in round 1 with no record. After `E387` every site is
  cs-g and the same expression serves. `LE82`'s `unused` record clears with this
  row as it predicted (`lowering-and-emit-LE82.md:503`, `:528-530`).
- **`E367`**: no lowering row waits on either ledger
  (`docs/elements/specs/E367-lowerings-refusal-profile-SPEC.md:511`, `:516`, as
  `LE79` reads it). Once ledger 1 exists, this row's commit removes the entries
  its gate clears. The ledger 2 site at `lower.chiral:336` stays. It is `LE79`'s
  in the owner map until `LE79`, `LE83` and `E327` are all built
  (`lowering-and-emit-LE79.md:409-416`). The `sk-defunc` site at
  `closconv-driver.chiral:208` keeps other causes (`LE81`'s), so it does not
  retire here.
- `E384`, `E390`, `E387` and this row all touch `closconv.chiral`. The builds
  land one at a time, each re-run on the promoted tree before landing.

### Which records clear

- **Direct, C6b:** 6 of 6 in P: `use41` in five roots and `#(applyn:3)` in
  `e256_foldl`. M holds none. Measured by the census over the patched copy.
- **Cascades:** 4 of 4. `compile-main` in d4, and `unused` in h6, h3 and h7, each
  `reference stays upper: use41`. Measured.
- **`unused` in `e256_lam_names_refused`:** `LE82`'s C7/S4 record, whose leaf is
  C6b. It clears, measured.
- **What does not clear:** `e256_above_max`'s `ground` (C6c), which is `E384`'s.
  Measured unchanged under C1.

## Position sweep

Not an exposed position. The change builds no value from input, indexes nothing,
frees nothing and crosses nothing. It fills one entry of a rewrite context,
inside a pass over a sum only the compiler constructs. [[banks/attack-position]]
holds no shard for it.

## 6. The mint packet

- **Elements:** one. The context entry and the gate re-pin are one change: the
  re-pin exists because the entry makes the pinned arm lower.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/lowering-and-emit-arc.md` header, *"reserved element block:
  **none**"*).
- **Pipeline:** SPEC, not `direct`. The `lib/` change is one expression, but
  decision 4's re-pointing needs a fixture per admission row and a re-measured
  mutant table, and a SPEC is the stage that chooses and measures those.
- **Catalog row:**
  `| E<NN> | **A dispatcher arm types the arguments its dispatcher supplies**: u-tl gives every binder of an arm the site's own domain, supplied as well as stored, so an arrow a closure received through $applyn and applies in its own body is rewritten to $applyn<n> as the same application in its def is; the argument stays the erased word, and only the rewrite reads its type | law | Reynolds's defunctionalization, every application of a FUNVAL member replaced by apply (REYNOLDS:638-639, FD-18), which reaches the applications in apply's own branches; OCaml's caml_applyN, the callee's body compiled under its own parameter types (OCAMLCMMH:1724-1731, FD-149) | IMPL | E256's residue route, an arm reading its dispatcher arguments at the site's domains (E256 SPEC :647-649); requirement 8: a def that loads lowers. Takes over enforcement/N64. Designed by lowering-and-emit/LE83 | SH |`
- **Ledger row:**
  `| E<NN> | closconv | design | A dispatcher arm types the arguments its dispatcher supplies at the site's domains: u-tl (closconv.chiral:1385-1387) returns the domain for every position. Check: Phase 57 R16 (e256_dispatch_args) re-pinned from refused to exit 45; R15, R22, R25, R26 and R27 re-pointed at an arm failing on a cause still standing at build, or retired with a stated reason where none stands (on today's base R15, R22, R25, R26 with use41 calling sh exit 3, 3, 4, 45, measured in audit; R27 retires unless a cause takes an exact arm out alone); a new row with a supplied arrow applied at two inside an arm, one with a supplied data argument scrutinized in an arm (value unchanged), and one with an arm applying a closure of its own site through a supplied argument (the audit's p4_self1, exit 13, refused on base); a mutant with u-tl's supplied positions back to none reddens R16, the arity-two row and the own-site row; mutant pins M2, M3, M4, M6, M7, M9, M10, M11, M12, M13 re-measured; the skip census over the six C6b roots reads no record; e256_stored_fields, e256_curried, e256_map_fns, e256_order and the compiler's own dispatchers byte-identical (measured in design); the BUILD RULE at C1 == C2 (measured in design). After E384. | lowering-and-emit/LE83 | SH |`
- **Size:** in `lib/`, one file, `closconv.chiral`. The `u-tl` body becomes one
  expression and its comment is rewritten, about 5 lines. If the unused `t` is
  dropped, its one call site at `:1439` changes too. Basis: the probe's patch,
  which built and ran. The gate: about 40 to 70 lines in
  `prog/gate-closure-dispatch.chiral` (one flipped row, four re-pointed rows and
  R27 re-pointed or retired, three new rows, one mutant, the pin table), plus
  three to six fixtures under
  `tools/test/samples/`. Comment and prose: `E256`'s SPEC non-goal and §2 row
  (`:90-91`, `:127`) earn a ⚑ pointing here, and so does `u-tl`'s own comment.
- **Blocking condition:** none. Order after `E384` (§5).
- **Related:** [[arcs/parts/enforcement-N63]], [[arcs/parts/lowering-and-emit-LE79]],
  [[arcs/parts/lowering-and-emit-LE81]], [[arcs/parts/lowering-and-emit-LE82]],
  [[banks/erasure]].
- **Residue for the orchestrating session:**
  - The roster row's state moves from `open` to `designed` by hand.
  - The DESIGN audit's probes and logs are archived in its scratch folder as
    `session-5ac3cc62-le83-audit.tar.xz`; it goes to `records/probes/` under
    the name §2 cites.
  - `enforcement/N64` is taken over by name. No note was written on it here.
  - `E367`'s §6 owner text names `e256_dispatch_args` under `:336` with *"no
    lowering row"* (`E367` SPEC `:484-489`). This row is now that owner.
