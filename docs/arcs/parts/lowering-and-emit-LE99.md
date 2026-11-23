---
row: lowering-and-emit/LE99
arc: lowering-and-emit
title: lower-level type variables, instantiated at every transfer, checked parametrically and erased
kind: law
origin: new
req: 4
status: audited
updated: 2026-11-22
---

# lowering-and-emit/LE99: lower-level type variables

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured 2026-11-22. Reading at HEAD `0b1d795e` (the working tree's `lib/` equal to
it, `git status --short lib/` empty). Two probes ran on shredtower through
`tools/contain/remote.sh` at HEAD `2d22e083` (no `lib/` file differs from `0b1d795e`
on the lines cited), each under `contain.sh` at 3072 MB, peak 239 MB: a census over the
compiler's blob and a prototype checker with 26 rows under five modes. Sources and logs
are in `records/probes/session-5ac3cc62-le99.tar.xz`; no ELF is archived.

## 1. The obligation

- **The row:** the lower level names a type variable where it writes one coarse word
  today. A function, a signature and a data declaration bind type variables; every call
  and prim writes its erased type arguments, lowered in the caller's scope; the checker
  instantiates the callee's signature at those arguments before it meets each seat, and
  checks each body once with its variables abstract, so a proof about a buffer's elements
  survives a generic function that writes the buffer and reaches a list's elements;
  erasure drops every type argument, and the arguments emit nothing (what instantiation
  does move is the frame slots of `E345`'s casts, §7 FIX 4). The form is
  `docs/decisions/decision-tal-word-top.md` §10 (`:327-473`), the revisit LE-48 took
  under `records/author-calls.md:812`.
- **Serves:** requirement 4 of [[arcs/lowering-and-emit-arc]] as rostered, "Every state
  claim over one of this arc's elements names code that says what the claim says"
  (`docs/arcs/lowering-and-emit-arc.md:204-205`): the lowered type of a value whose upper type
  is a variable says what the upper type says, where `tt-word` says only "one word". Its
  reach is the Direction at `docs/arcs/lowering-and-emit-arc.md:752-756`: what sits below
  the type checker is made fully typed, checked, lowered and catalogued.
- **Goal:** [[goals/self-hosting]], condition 4 (the arc's own statement,
  `docs/arcs/lowering-and-emit-arc.md` header, citing `docs/goals/self-hosting.md:92-107`).

## 2. What the tree holds

- **Bank:** [[banks/erasure]]. Three of its rows are this row's ground. Row D, the
  type-kinded capture drop: a captured type variable becomes no closure field
  (`docs/banks/erasure.md:81`; `field-erased?`, `lib/lowering/upper/closconv.chiral:705-706`).
  Row F, the uniform erased word `tt-word` and its neutral twin `nt-word`
  (`docs/banks/erasure.md:83`). Row G, kept-versus-erased domains at the peel: a `(t-var
  i)` in a kept position lowers to `nt-word`, and `tnc-keep` drops an erased argument at a
  call (`docs/banks/erasure.md:84`). No bank row holds a type variable at the lower level;
  the bank's row G names the tree reaching the word from a type variable. The concept of
  instantiation at a transfer has no bank and needs none of its own: it is one form inside
  the erasure bank's lowering-type level, and the bank line owed is a row beside F and G
  (§5, residue R4).

| what exists | where | rung | reached by |
|---|---|---|---|
| `TalTy`: five constructors, no variable; `tt-word` documented as the type of an erased type variable | `lib/lowering/tal/ssa.chiral:17-23` | IMPLEMENTED | every lowered `TFn` |
| `TFn`, `TalSig`, `DData` with no parameter count; `i-call` and `i-prim` with no type arguments; `i-sget`'s annotation and `i-sput`'s value with no element tie | `ssa.chiral:43`, `:48`, `:53`, `:29-30`, `:36-37` | IMPLEMENTED | `lower.chiral`, `check.chiral`, `erase.chiral`, `eval.chiral`, `optimize.chiral` |
| the peel's type map: `(t-var i)` to `nt-word`, an arrow to `nt-word` | `lib/lowering/compile-front.chiral:80`, `:81` | IMPLEMENTED | `peel-def` (`:245`), `prim->n`, `field-tys->n` (`:355`) |
| a data type's parameter flags: `kind-flags` reads each parameter's kind, true for a type, false for an index; an index position is written as an `nt-word` placeholder in `tt-data`'s argument list | `compile-front.chiral:52-54`, `:96`, `:279` | IMPLEMENTED | `term->ntalty-targs` (`:91`) |
| erased positions found per callee (`ty-erased`, outermost first) and every erased argument dropped at a global or prim head | `compile-front.chiral:187`, `:192`, `:156-163` | IMPLEMENTED | `term->ncore`'s `t-app` arm |
| the neutral transport: `NTalTy` with `nt-word` and no variable; `NDef`, `NData`, `NPrim` with no count; `NCore` with no type form | `lib/lowering/lowspec.chiral:30-33`, `:56`, `:67`, `:70`, `:38-49` | IMPLEMENTED | `compile-back.chiral` |
| the back's mirror: `ntalty->talty` sends `nt-word` to `tt-word`; `def-sigs`, `ndatas->ddatas`, `prim-table` | `lib/lowering/compile-back.chiral:26-29`, `:85`, `:79`, `:65` | IMPLEMENTED | `lower-defs`, Phase 141's census |
| an erased binder's placeholder register, defined by `i-const 0` at `tt-word`, passed by `outline` with the whole binder env | `lib/lowering/upper/lower.chiral:454-466`, `:440-453`, `:375` | IMPLEMENTED | `compile-fn` (`:468`) |
| a call written with no type arguments, its annotation the signature's result | `lower.chiral:263-271` (`mk-calls`), `:338-345` (`emit-call`) | IMPLEMENTED | every call the lowering writes |
| the checker's relation: `tal-ty=?`'s `tt-word` arm true against any type on either side; `ck-app` meets the raw signature with no substitution; `ck-con` reads no argument list; a slot's value seat is `tt-word` at `sw64` | `lib/lowering/tal/check.chiral:68-77`, `:169-177`, `:195-207`, `:236`, `:270-275` | IMPLEMENTED, off the shipping path (PRB-70, `tools/test/tal-check.sh` G18) | Phase 141 (`E344`), `prog/optimizer-census.prog` |
| erasure: `NInstr` carries no type; `erase`'s `i-call` and `i-prim` arms read no type field | `lib/typing/erased-nf.chiral:28-41`; `lib/lowering/tal/erase.chiral:304`, `:306`, `:343`, `:438-439` | IMPLEMENTED | every compile |
| `E345`, the preorder with `tt-word` on top, `i-cast` written by the lowering at the meet (K1), `ck-con` refusing a present argument list (K2), the word arms gone | `docs/elements/specs/E345-written-casts-SPEC.md:81-122`, steps 2 and 3 (`:212-305`) | DESIGNED (SPEC `audited`, ledger `design`) | nothing yet |
| `E346`, `tt-rng` and `tt-len`, `tal-sub?`, the fact walk F1 to F12, `ck-args` reading a fact at a refined seat, F7 giving a call's destination the result's constraint | `docs/elements/specs/E346-checked-proof-each-index-at-SPEC.md:199-260` (commit 2a `:203-229`, 2b `:230-251`) | DESIGNED (SPEC `audited`, ledger `design`) | nothing yet |
| `E363`, an upper refinement translated into `tt-rng` keyed to lowered registers and ghosts, erased `I64` binders as `tt-ghost` | `docs/elements/catalog.md:794`; `docs/elements/specs/E363-upper-refinements-carried-into-lowered-SPEC.md:198` | DESIGNED (SPEC `audited`) | nothing yet |
| `E368`, a carrier's element refinement: five producers' instantiations (E2t), `tt-ro`, `tck-elem-meet` invariant per atom under substitution, covariant at a `tt-ro` or `Arr` seat | `docs/elements/specs/E368-carriers-element-refinements-carried-into-SPEC.md:148-158` | DESIGNED (SPEC `audited`) | nothing yet |
| `E325` (`LE60`): the peel erases at every head; a type argument at a local head is one instance | `docs/arcs/lowering-and-emit-arc.md:701` | DESIGNED (specced) | nothing yet |

**The census** (`le99-census.prog`), over `prog/compiler.prog`'s blob (1,172,854 B) after
`front-load` and the closure pass at round one, `compile-front.chiral`'s own path:

| measured | count |
|---|---|
| globals, and globals `peel-def` lowers | 2,054, 2,054 |
| binders: kept / erased of sort a universe (a type variable) / erased of sort `Type -> ...` (higher kind) / erased of any other sort (a ghost) | 4,033 / 80 / 0 / 26 |
| polymorphic globals (at least one type-sorted erased binder) | 56 |
| kept domains and codomains mentioning a type variable (today `nt-word`, under this row a `tt-var`) | 91 domains, 43 codomains |
| calls into a polymorphic global; into a polymorphic prim (`exit`, `halt`) | 269; 5 |
| erased type arguments at those calls: ground / the caller's own variable / a compound over the caller's variables (`maybe-map` from `m-insert-new`, 4) / a variable the caller does not bind (all 8 inside `#(applyn:1)`, to `mk-node` and `rebalance`) / refined / arrow | 212 / 157 / 4 / 8 / 0 / 0 |
| data declarations (latoms counted), and those with a type parameter | 235, 7 |
| calls to a closure dispatcher (`#(apply...`), and polymorphic globals making one | 28, 17 |

**The prototype** (`le99/tal.chiral`, `le99-proto.prog`): a self-contained model of the
floor carrying §10's form, with two stand-ins kept to what the rows need (`lt-rng lo hi`
for `E346`'s `tt-rng`, a constant's F1 fact as its type; `li-cast` and the preorder for
`E345`). Every row ran under the base rules and under four modes that each switch one
rule off; each mode flips exactly the row that names its rule and no other.

| row | what it is | base | flips under |
|---|---|---|---|
| `gput`, `gcopy`, `gput-k`, `head-or`, `mk-cons`, `g-ret-var`, `g-word` | generic bodies checked abstractly: write, copy, the outlined block at the identity instantiation, a case over `Lst (var 0)`, a construction under substitution, a return, a variable passed at a word seat | accept | none |
| `use-ok`, `use-k`, `use-copy` | a buffer at `(Buf _ [0,255] _)` through the generic writer, the outlined path and the copier, then read back: the read answers `[0,255]` and the refined return passes | accept | none |
| `use-list` | a list of `[0,255]` through `head-or`: the element's proof reaches the result (`LE75`'s case) | accept | none |
| `use-300` | the same writer handed 300 | refuse, argument | none |
| `use-e185` | `E185`'s spelling: the buffer held at the word, the read answers the word, the refined return refused | refuse, return | M4 (the live word wildcard accepts a claim nothing proved) |
| `use-forge` | the writer instantiated at the word over a `[0,255]` buffer | refuse, argument | M2 (a carrier's arguments covariant) |
| `g-const` | a constant written at the variable | refuse, constant | M3 |
| `g-cast` | a word cast to the variable and written | refuse, cast | M1 (the cast rule off, `E345`'s downward rule alone admits it) |
| `g-wordin` | a word written into a slot of the variable | refuse, argument | M4 |
| `g-arith`, `g-case`, `g-handle` | the variable's register as a prim operand, a scrutinee, a handle | refuse | none |
| `g-ill`, `g-count`, `fn-ill`, `mk-cons-bad` | a type argument naming an unbound variable, a wrong count, a signature with a free variable, a constructor annotation against its fields | refuse | none |

**Prior art.** FD-233 (`records/findings.md:6669`) pins the transfer: TALx86's `tapp` on
the call operand, kinded, checked well formed and substituted (TALX86:340-346, :498-513),
TAL's (tapp-word) then (s-jmp) (TALTR:1750, :1754, :1864), the callee checked once with
its variables abstract (TALX86:349-356), erasure with no run-time trace (TALTR:1506,
LTALPLDI03:354), LTAL's explicit `call(v, [τ…])` in a syntax-directed checker
(LTALPLDI03:333, :398-399), DTAL's substitution that exists and is not written (DTAL:513),
TALT's derivation (TALT:288), and the cost, call-site instantiation the slowest
instruction to verify (CERTINDEP:1478-1486). FD-232 pins the variance of a mutable
container (`records/findings.md:6650`). FD-18 pins the two typings of defunctionalization
`LE100` takes (`records/findings.md:182`). Queries run this stage over
`records/findings.md`: "tapp" (FD-135, FD-158, FD-233), "type variable" (FD-15, FD-16,
FD-18, FD-84, FD-149, FD-153, FD-156, FD-158, FD-166, FD-233), "parametric", "monomorphi",
"kind T4" (none). Nothing new is owed for this row; `LE100`'s research row stands
(LE-48).

## 3. The delta

What is missing, once §2 is subtracted:

1. **The form.** No `tt-var`, no count on `TFn`, `TalSig` or `DData`, no type argument on
   `i-call` or `i-prim`, and no variable in `NTalTy` to carry one from the front.
2. **The front's resolution.** The peel knows each def's binder sorts and the callee's
   erased positions and throws the type arguments away (`compile-front.chiral:156-163`).
   It must instead lower each type-sorted argument in the caller's scope: a ground type to
   its `NTalTy`, the caller's own binder at level `L` to `nt-var k` where `k` counts the
   type-sorted binders before `L`. The census gives the load: 381 type arguments at 274
   calls, 369 of them ground or a bare caller variable.
3. **The check.** Substitution before the seat meet, a well-formedness check of each
   argument in the caller's scope, the callee's body read with its variables abstract (no
   constant, no cast into a variable), `ck-con` and a case branch read under the
   scrutinee's or annotation's arguments (inverting `E345`'s K2), and a slot form typed by
   the carrier's element argument.
4. **Erasure.** Four `erase` arms, three `optimize` matchers and two `eval` arms bind the
   new field and drop it; `NInstr` needs nothing (`erased-nf.chiral:28-41`).
5. **What the census adds that §10 did not state.** Zero higher-kinded binders, so one
   kind suffices for the tree as it stands. Eight type arguments name a variable the def
   does not bind, all inside one dispatcher's arms: that is `LE100`'s existential
   capture. Seventeen of the 56 polymorphic defs call a dispatcher, whose result is the
   word until `LE100`; a word reaching a variable's seat is refused (`g-wordin`), so those
   among them whose dispatcher result reaches a variable's seat refuse at `ck-fn` until
   `LE100` lands beside this row (§5 question 13). The census counts the defs making the
   call, so 17 bounds the refused set and the SPEC measures it.

**Verdict:** a real delta. No shard holds a lower-level type variable; every piece §10
names is unbuilt, and the two elements it rests on (`E345`, `E346`) are specced and
unbuilt.

## 4. The shapes

### Shape A: explicit instantiation at each transfer (TAL, TALx86, LTAL)
- **Form:** §10 as written. `(tt-var (k I64))`; a count on `TFn`, `TalSig` and `DData`;
  `(targs (List TalTy))` on `i-call` and `i-prim`; the checker substitutes, then meets.
  The callee is checked once, abstractly.
- **Costs:** one list per call and prim in every `TFn`, 381 entries over the compiler's
  own calls (census); checker time per transfer, the published worst instruction to verify
  (CERTINDEP:1484-1486); about 360 `lib/` lines (§6). No byte for the type arguments;
  the frame slots of `E345`'s casts move where an instantiation changes a meet (§7 FIX 4).
- **Forbids:** an instantiation the checker did not see; a generic body that forges a
  value of its variable (constant, cast, word); an unbound or miscounted argument. Each is
  a row the prototype refuses and a mode flips.

### Shape B: inferred instantiation (DTAL)
- **Form:** no type argument written; at each call the checker solves for a substitution
  under which the argument registers meet the callee's seats (DTAL:513, "the rule asks only
  that one exist").
- **Costs:** a checker that is no longer syntax directed. A variable occurring only in a
  result cannot be solved from arguments: the census's two polymorphic prims, `exit` and
  `halt`, are that case. With refinements the solution is not unique: a `[200,200]` value
  and a `[0,255]` buffer admit either instantiation, and choosing needs a join (FD-195's
  template). CERTINDEP:1770-1774 proposes this reconstruction and reports it unimplemented.
- **Forbids:** nothing a program writes; it forbids the checker reading the instantiation
  the kernel chose, which the caller knows and drops (`compile-front.chiral:156-163`).

### Shape C: specialization (option E of the decision)
- **Form:** copy each polymorphic def per instantiation until no variable survives.
- **Costs:** code bytes at every instantiation, so every program's image moves; the
  decision eliminated it because the arrow's and the untyped case's words survive it
  (`docs/decisions/decision-tal-word-top.md:87-92`), and FD-17 item 2 classes it an
  optimization.
- **Forbids:** a generic function existing once in the image.

### Inside Shape A: where the type argument is resolved

- **A1, the front resolves.** `NTalTy` gains `(nt-var (k I64))`; `term->ncore` threads the
  def's binder table and lowers each type-sorted erased argument to an `NTalTy` before it
  leaves the front; a type-argument list rides a wrapper on the call's head in `NCore` and
  `LCore`.
- **A2, the back resolves.** The raw type term rides to the back, which maps a de Bruijn
  index through the lowering env.
- **The tree settles it: A1.** The back cannot hold a kernel type term: `compile-front.chiral:11-13`
  records that the front "CANNOT import `lower` (the `Term` name collision) -- hence the
  NDef hop", and `NCore` has no type form (`lowspec.chiral:38-49`). The front already finds
  every erased position (`ty-erased`, `build-emap`, `compile-front.chiral:187-192`).

## 5. The call

- **Chosen:** Shape A with A1. A is what the row and §10 name, what every typed assembly
  language FD-233 surveys does save TALT, and the only shape the census admits as written:
  B cannot solve `exit`'s and `halt`'s result-only variable, and C copies code per instantiation, so every
  program's image grows, and was eliminated by measurement in the decision. A1 is forced by the
  front's import boundary.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | One kind, or a kind per variable? | RESOLVED | One one-word kind, §10 (`decision-tal-word-top.md:353-356`, TALx86's `T4`, TALX86:528). The census finds 0 erased binders of a higher kind over 2,054 globals. |
| 2 | How a function's variables are numbered | RESOLVED | The erased binders whose sort is a universe, outermost first, the order `ty-erased` reads (§10, `:357-363`; `compile-front.chiral:187`). An erased binder of another sort (26 measured) stays `E363`'s `tt-ghost`. |
| 3 | How a data declaration's variables are numbered | RESOLVED | By parameter position, `DData`'s count its arity: `tt-data`'s argument list keeps a placeholder at every index position (`compile-front.chiral:96`, `:279`), so substitution is positional. A `tt-var k` in a constructor field is well formed only where `kind-flags` (`:52`) marks position `k` a type. |
| 4 | How a type argument crosses from the front to the back | RESOLVED | A1 (§4): `nt-var k` resolved in the front against the def's binder table; the list rides a wrapper on the call's head in `NCore` and `LCore`; `ntalty->talty` gains the arm. |
| 5 | Is `tt-var` below `tt-word` at every seat, a prim's included? | RESOLVED | Yes. §10 puts the variable below the word (`:398-399`), and §10's own list of `tt-word`'s surviving producers (the arrow, the dispatcher's domains, the index placeholder, `:427-439`) are seats generic code passes a variable to (`g-word` accepts). "No prim operand" holds by the relation: every prim with a concrete seat refuses a variable (`g-arith`). |
| 6 | A cast into a variable; a constant at a variable | RESOLVED | Both refused (§10 `:399-401`, `:391-394`). The prototype shows each rule is the only thing refusing its forgery: M1 admits `g-cast` through `E345`'s downward rule alone, M3 admits `g-const`. `erase`'s `i-const` arm answers `xi-err` at a `tt-var`, unreachable from checked code. The refusal reaches a refined type at any depth of the target's argument lists where the source does not hold that same type at that position: `E346` SPEC:624 and `E368`'s C-el refuse a cast to a refined type at the top level and at a carrier's element, and this row's data parameters put one inside a list's argument, where a cast from `(Lst word)` to `(Lst [0,255])` forged the element fact `head-or` then returned (audit row `lst-cast`, §7). |
| 7 | `E345`'s producer meet against a variable | RESOLVED | `l-ty-meet` (`E345` SPEC `:81-92`) meets `tt-var k` with itself alone and has no meet of a variable with the word or a concrete type, so the lowering never writes a cast into a variable and the checker refuses the site instead. Follows from question 6. The lowering meets each argument against the callee's signature instantiated at the call's type arguments, and annotates the call with the instantiated result (`emit-call`, `lower.chiral:338-345`): met against the raw signature, a word argument at a seat instantiated to a concrete type takes no cast and is refused, and the destination would hold the callee's variable in the caller's scope. |
| 8 | A carrier's argument at a seat: covariant or invariant | RESOLVED | Invariant for a writable carrier, covariant at `Arr` and `tt-ro`, as `E368`'s `tck-elem-meet` specifies (`E368` SPEC `:148-158`) and FD-232 pins. The prototype measures why: M2 (covariant) admits `use-forge`, a word writer over a `[0,255]` buffer. A data declaration's parameter takes its variance from its fields: invariant where it reaches a writable carrier's element, transitively through another declaration's invariant parameter, and covariant elsewhere, the meet rule FD-232 pins (RUSTREFSUBTY:70, "If the parameter is used in positions with different variances then the parameter is invariant"; NOMICONSUBTY:243, a type stuffed in a mutable reference "inherit[s] invariance"). At an invariant parameter the absent list is no top: it reads every variable at `tt-word`, which is `E368`'s RV1 case. Without both, a wrapper `(data Box ((s Region) (A (type 0)) (n I64)) (box (b (Buf s A n))))`, which compiles from source and runs (audit probe `le99a-box1`, exit 7), carried a `[0,255]` buffer into a writer instantiated at the word or at `[0,300]`, and an absent list on `Box` or `Buf` let a monomorphic writer store 300 (audit rows `box-forge`, `box-widen`, `box-absent`, `buf-absent`, §7). |
| 9 | The slot forms | RESOLVED | `i-sget`'s annotation is met above the carrier's element argument (`Buf`'s position 1, `Arr`'s position 0), `i-sput`'s value below it; `Hbuf`, `Harr` and `Bbuf` keep `slot-val-ty` (`check.chiral:236`). §10 `:419-421`. |
| 10 | The erased type binder's placeholder register | RESOLVED | Stays at `tt-word`, defined by `i-const 0` (EN-14, `lower.chiral:440-466`): it holds no value of the variable, and `outline` still passes it (`:375`). |
| 11 | Outlined blocks | RESOLVED | The block's `TFn` carries its parent's count and is called with the identity instantiation, TAL's `jmp l[α]` (§10 `:374-376`). Row `gput-k`. |
| 12 | A type argument naming a variable the def does not bind (8 sites, all in `#(applyn:1)`) | DEFERRED(`lowering-and-emit/LE100`) | A dispatcher arm's captured type is `LE100`'s constructor existential (TALTR:561, :627). Until it lands those arguments are written `tt-word`: the callee is checked parametrically, so the word instantiation is sound and keeps no proof. |
| 13 | The polymorphic defs that call a dispatcher (17 measured, the bound) whose word result meets a variable's seat | RESOLVED | `E344`'s rule (`docs/elements/specs/E344-tfn-census-SPEC.md:198-214`): a refused TFn is the element's defect and never residue. So the step that writes `tt-var` into a `TFn` lands in one promotion series with `LE100`'s typed dispatcher, and the SPEC measures the refused set first. |
| 14 | A refined type argument (`(Buf s (refine I64 ...) n)` written at a call) | DEFERRED(`E363`) | Its lowering is `E363`'s translation of a refinement into `tt-rng` keyed in the caller's registers and ghosts; §10 states the constraint is already in the caller's keys (`:405-411`). The census finds none in the compiler; the prototype's refined rows stand in for it. |
| 15 | A type argument at a local head | DEFERRED(`E325`, `lowering-and-emit/LE100`) | `E325` erases it at every head; the closure's typed instantiation is `LE100`'s. |
| 16 | `E368`'s producer table and `tt-ro` inference | DEFERRED(`E368`'s revisit, owed at this row's mint) | §10 `:415-422`; the note on `LE71`'s row. |
| 17 | `E346`'s facts at a variable | RESOLVED | None: a `tt-var` register carries no fact and F1 to F12 fire on none (§10 `:412`); a result instantiated at `tt-rng c` gives its destination `c` by `E346`'s F7. |
| 18 | A tail call | RESOLVED | The floor's transfers are `i-call` and `i-prim` alone (`ssa.chiral:29-30`; `TalTerm` has `t-ret` and `tt-case`, `:41`). A tail call is chosen after erasure, a call followed by a return of its results (`lib/lowering/mach/emit-core.chiral:446-450`), so it is instantiated and checked as any call. Audit row `tail-forge`. |
| 19 | A variable's value read through a word seat | RESOLVED | A named limit. Question 5 lets a generic body pass a variable's register at a word seat, and `E345`'s downward cast then reads the word at a concrete type (audit row `peek-arith`, accepted). No value of the variable comes back from it, since the word is not below a variable (`peek-writeback`, `g-ret-word`, refused), so no fact moves; the cast's own trust is `E345`'s, and the dispatcher's downward moves are `lowering-and-emit/LE100`'s. |
| 20 | A prim whose variable occurs only in its result (`exit`, `halt`) | RESOLVED | A named limit. Instantiated at a refined type it gives a value that type with no proof (audit row `halt-forge`, accepted). Sound because neither returns; the prim table is trusted as today (`compile-back.chiral:65`). |

No NEEDS-AUTHOR. `status: audited` (§7).

### What LE99 needs from `E345` and `E346`, and what can build before them

- **From `E345`, all of steps 2 and 3, before any of this row.** `i-cast` (step 2) is the
  form the cast refusal is an arm of. The preorder (step 3) is what makes a variable
  abstract: under the live relation a `tt-word` value meets any seat (`check.chiral:68-77`),
  so a word reaches a variable's slot and the check holds nothing, measured as M4, which
  admits `g-wordin` and turns `use-e185`'s lost proof into an accepted claim. K1's meet
  and K2 are edited by this row (questions 7 and 3); the word arms' removal is not needed
  (a variable is neither data nor a carrier) but sits in the same step.
- **From `E346`, commit 2a only, and only for the refined rows.** `tt-rng`, `tal-sub?`,
  `ck-args` reading a fact at a refined seat, and F7 at `ck-app` are what a buffer's
  element proof is stated in; the ground and variable instantiations, 373 of the
  compiler's 381 type arguments with the other 8 `LE100`'s, need nothing of it. Commit 2b
  (F11, F12, the weakening), step 1's `Bx` field and steps 3 to 6 are not needed; step 1
  and this row both edit `i-sget` and `i-sput`, an order of edits only. `E363` comes with
  the refined rows (question 14).
- **What builds before them: nothing that writes a `tt-var` into a `TFn`.** The front's
  transport alone (questions 2 to 4) moves no byte and could land first, but a `TFn`
  carrying a variable the checker cannot hold abstract is the stand-in
  `docs/decisions/decision-tal-word-top.md` §10 supersedes, so the build order is
  `E345` (steps 2, 3), then this row's ground and variable instantiations with `LE100` in
  one promotion series (question 13), then its refined rows after `E346` commit 2a and
  `E363`.

### The position sweep

Not applicable. This row adds no operation that builds, formats, parses, frees, indexes
or crosses ([[banks/attack-position]]); it changes the types the existing call, prim and
slot forms are checked at. The index on a slot form stays `E346`'s (Shard 6,
`docs/banks/attack-position.md:131`).

## 6. The mint packet

- **Elements:** one. The form, the front's resolution, the check and the erasure arms
  constrain each other: a type argument written with no check is the stand-in the
  direction refuses, and a check with no argument written refuses every generic call.
  `LE100` stays its own row (unminted, research owed); it shares this element's promotion
  series and not its design.
- **Band:** `UNASSIGNED`. The arc holds no reserved block; the mint takes the next number
  free tree-wide (`docs/decisions/decision-lane-split.md`).
- **Catalog row:**
  `| E<NN> | **Lower-level type variables**: TalTy gains tt-var k of one one-word kind; TFn and TalSig a count of the erased type-sorted binders, numbered outermost first, DData its arity with a tt-var only at a type position; NTalTy gains nt-var k, the front lowering each erased type argument in the caller's scope and carrying the list on a wrapper at the call's head through NCore and LCore; i-call and i-prim carry the type arguments, outlined blocks the identity instantiation; ck-fn checks each argument well formed in the caller's scope, substitutes, then meets each seat, reads each body with its variables abstract (no constant, no cast into a variable, no fact), and reads ck-con and case branches under the arguments (E345's K2 inverted); tt-var below tt-word in E345's preorder and met by itself alone, E345's meet writing no cast into a variable and meeting each argument at the instantiated seat; a cast refused where its target holds a variable, or a refinement its source does not hold, at any depth; i-sget and i-sput typed by a carrier's element argument, invariant at a writable carrier; a data parameter invariant where its declaration reaches a writable carrier, the absent list no top there; erase, optimize and eval drop the arguments, which emit nothing | law | TAL's (tapp-word) and (s-jmp), TALx86's tapp, LTAL's call(v, [τ…]) (TALTR, TALX86, LTALPLDI03); FD-233, FD-232, FD-18 | PAPER | records/author-calls.md:812 ruled (b): a proof about a buffer's elements survives a generic function that writes it and reaches a list's elements; decision-tal-word-top §10, LE-48. Designed by lowering-and-emit/LE99 | SH |`
- **Ledger row:**
  `| E<NN> | lower-level | design | Lower-level type variables: tt-var and the counts in ssa.chiral; nt-var and the counts in lowspec.chiral; the type arguments resolved in compile-front.chiral and carried through compile-back.chiral and lower.chiral onto i-call and i-prim; substitution, well-formedness, the abstract body, the cast and constant refusals, K2 inverted and the element-typed slot forms in check.chiral beside E345's preorder; the arms in erase.chiral, optimize.chiral, eval.chiral and eff-lower.chiral. Check: a phase porting the 26 rows of lowering-and-emit/LE99 §2 and the 26 of its §7 with the four mode mutants as real mutants, Phase 141 green with nothing added to its residue, Phase 58's corpus re-taken where E345's cast slots move it with its listings differing in register numbers and enter nregs= alone, C1 == C2. Blocking condition: E345 built; LE100 in the same promotion series; E346 commit 2a and E363 for the refined rows | lowering-and-emit/LE99, LE100, LE75, records/author-calls.md:812, E345, E346, E363, E368 | SH |`
- **The gate**, a phase of its own numbered at SPEC: the prototype's 26 rows and the
  audit's 26 (§7) rebuilt over `lib/lowering/tal/check.chiral` (a native judge registered
  under `N10`'s protocol, the checker outside the closure: every gate is chirality,
  `records/author-calls.md:546`, and `prog/gate-registration.chiral:850-852` refuses a new
  shell entry), M1 to M4 as real mutants each flipping its rows; a front row that
  peels a polymorphic def and its caller and prints the `TFn`s with their counts and type
  arguments (the caller's own variable, a ground type, a compound); Phase 141 green with
  its residue unchanged; Phase 58's corpus re-taken where it moves, its listings differing
  in register numbers and `enter nregs=` alone (`E345` K6's reading, §7 FIX 4); the image
  `C1 == C2`.
- **Size:** `lib/` about 360 lines over 11 files, estimated from the prototype's checker
  (about 120 lines of rule for what `check.chiral` gains) and the census's sites: `ssa`
  8, `lowspec` 5, `compile-front` 120 (the binder table threaded through `term->ncore`,
  `tnc-keep` and the blame mirror, the data fields), `compile-back` 25, `lower` 70
  (`LCore`'s wrapper, `emit-call`, `outline`, `compile-fn`, `expr-con`, `l-ty-meet`, the
  slot annotation), `check` 130 (the variance table and the cast's depth rule beside the
  110), `erase` 8, `optimize`, `eval`, `eff-lower` 15. Fixtures constructing the changed
  forms about 80 lines over 10 files (`prog/e263-n-ary-return.prog`,
  `prog/e265-transparent.prog`, `prog/e362-env-prune.prog`, `prog/e383-porttype-carrier.prog`,
  `prog/e259-region-buffer.prog`, `prog/optimizer-census.prog`, `M23.new`, `M23.old`,
  `tools/test/tal-check.sh` with 25, ported native by `E345` step 1, and
  `tools/test/region-buffer.sh` with 3, counted by `grep -c` for `(i-call `, `(i-prim `,
  `(tfn `, `(talsig `, `(ddata `). The gate about 600 lines (52 rows, probe and judge, the
  `E345` step 1 precedent).
- **Related:** [[decisions/decision-tal-word-top]], [[banks/erasure]],
  [[arcs/parts/lowering-and-emit-LE71]], `E185`, `E345`, `E346`, `E363`, `E368`, `E325`,
  `E344`.

### Residue for the session holding the queue

- **R1, `LE99`'s blocking condition** reads "`E345` and `E346` built". Measured here: all
  of `E345` steps 2 and 3; `E346` commit 2a with `E363` for the refined rows only; and
  `LE100` in the same promotion series (question 13). The arc row is the session's to
  amend.
- **R2, `LE100`'s row** gains two measured facts: the 8 type arguments at a variable the
  def does not bind, all inside `#(applyn:1)` (callees `mk-node`, `rebalance`), and the
  polymorphic defs whose dispatcher result meets a variable's seat, at most 17.
- **R3, `E368`** is revisited against this row when it mints, as `LE71`'s row already notes.
- **R4, bank lines owed** (LE-48's list): `docs/banks/erasure.md` rows F and G
  (`:83-84`) and the `tt-word` comment at `lib/lowering/tal/ssa.chiral:17-21`, the latter
  rewritten by the build.
- **R5, `LE75`** designs on question 3's positional data variables.

## 7. Design audit, 2026-11-22

**Verdict: PASS**, eight FIXes, no FLAG. The flip, `pack.py lowering-and-emit/LE99 --mint`,
writes the arc's roster row, which this audit's dispatch left to the session holding the
queue; it is the next step. Probes ran on shredtower through `tools/contain/remote.sh` at
HEAD `6cadda4c` (no `lib/` file differs from `0b1d795e`), under `contain.sh` at 3072 MB,
peak 242 MB. Sources and logs are in `records/probes/session-5ac3cc62-le99-audit.tar.xz`;
no ELF is archived.

**The census, re-run.** Every count in §2 reproduces: 2,054 globals, 56 polymorphic, 80
type binders and 26 ghosts, 274 calls carrying 381 type arguments (212 ground, 157 the
caller's variable, 4 compound, 8 unbound), 28 dispatcher calls, 17 polymorphic defs making
one. Added for FIX 4: 104 calls in 65 defs whose result type mentions a variable
instantiated at a ground or compound type, and 150 calls in 91 defs whose kept seat does.

**Adversarial rows.** Twenty-six rows over the prototype's checker, beside its own 26, each
an attempt to get a fact past a variable or a carrier. Under §5 as it stood ("design") and
under §5 with FIXes 1 to 3 ("audit"); the modes are the audit rules with one rule off.

| row | the attempt | design | audit | flips under |
|---|---|---|---|---|
| `box-forge` | a `[0,255]` buffer in a `Box`, handed to a generic writer through the wrapper instantiated at the word, 300 written, the buffer read back at `[0,255]` | **accept** | refuse, argument | M2 |
| `box-widen` | the same instantiated at `[0,300]` | **accept** | refuse, argument | M2 |
| `box-absent` | the `Box` met at an absent list, a monomorphic writer storing 300 | **accept** | refuse, argument | M2 |
| `buf-absent` | the buffer itself met at an absent list, 300 stored | **accept** | refuse, argument | M2 |
| `lst-cast` | a list of words cast to `(Lst [0,255])`, its head returned through `head-or` at `[0,255]` | **accept** | refuse, cast | none |
| `data-ill` | a declaration whose field names variable 1 of a one-parameter data | accept | refuse, con | none |
| `box-ok`, `box-inst-var`, `boxput`, `boxput-nil`, `bput-nil` | the wrapper used soundly: instantiated at the element it holds, at the caller's own variable, the writers alone | accept | accept | none |
| `inst-own-refined`, `kont-bad-inst`, `tail-forge` | a refined buffer at the caller's variable; an outlined block called at the word from a generic parent; `use-forge` in tail position | refuse | refuse, argument | M2 for the latter two |
| `peek-writeback`, `g-ret-word`, `case-absent-var`, `disp-into-var` | a word, a cast word, an absent list's field and a dispatcher result each written or returned at a variable | refuse | refuse | M4 for the latter three |
| `ret-stronger`, `sget-unbound`, `con-unbound` | a call or slot annotated above what the instantiation gives; a constructor naming a variable its function does not bind | refuse | refuse | M4 for the first |
| `arr-write` | a covariant `Arr` written | refuse | refuse, slot | none |
| `peek-arith`, `halt-forge`, `idw`, `apply1` | question 19's and question 20's named limits, and their helpers | accept | accept | none |

The prototype's 26 rows keep every verdict under the audit rules, and each mode still flips
the rows §2 names. Under the design's rules five rows forged a fact; `box-forge` and
`box-widen` reach it through a variable's instantiation, `lst-cast` carries it out through
one. Under the audit's rules every attempt is refused. The two accepted limits are named in
§5, questions 19 and 20.

**FIXes.**

1. **Variance, question 8.** A data parameter takes its variance from its declaration,
   invariant where it reaches a writable carrier, by FD-232's meet rule. The wrapper is
   reachable from source: `le99a-box1.prog` and `le99a-box2.prog` declare it, compile and
   exit 7.
2. **The absent list, question 8.** No top at an invariant parameter (`box-absent`,
   `buf-absent`).
3. **The cast at depth, question 6.** A cast is refused where its target holds a refinement
   its source does not, at any depth (`lst-cast`); `data-ill` gives question 3's rule a
   gate row it lacked.
4. **No byte moves, §1, §4, §6.** False against `E345`'s base. A cast takes a frame slot
   (`docs/elements/specs/E345-written-casts-SPEC.md:77`, K6 at `:123-128`), and the census
   finds 104 call results in 65 defs and 150 call seats in 91 defs whose type moves from
   the word to the instantiated type, so the meets at which `E345` writes its casts (K1)
   change at those calls, and a def whose cast count changes emits a different frame,
   unless `emitted-speed/X19` has retired the slots first. This is read from K1 and K6
   over the census; no corpus diff is measurable before `E345` is built. The type arguments themselves emit nothing (`lib/typing/erased-nf.chiral:28-41`).
   The gate re-takes Phase 58's corpus where it moves, as `E345` K6 does.
5. **The lowering's meet, question 7.** It reads the instantiated signature for each
   argument's cast and for the call's annotation.
6. **Tail calls, question 18.** Named and placed: chosen after erasure, so they are calls
   here.
7. **The 17, §3 item 5, question 13, R2.** A bound: the census counts defs making a
   dispatcher call, not those whose result reaches a variable's seat.
8. **The packet, §6.** The fixture count gains `tools/test/tal-check.sh` and
   `tools/test/region-buffer.sh`; the gate is a native judge, not the shell idiom; the
   catalog and ledger rows carry FIXes 1 to 5.

**Charter.** 1: every §2 `file:line` opened at HEAD reads as cited. 2: no phantom; no bank row holds a lower-level type variable or a data
parameter's variance. 3: the three shapes are distinct and A1 is cited to the import
boundary. 4: every RESOLVED cites a settled doc or a pinned finding; the DEFERRED rows point
at minted elements or existing roster rows. 5: band UNASSIGNED as the arc holds none; one
element. 6: no position, as §5 states.

**Prior art.** FD-233 for the transfer and FD-232 for the variance, which pins both the
carrier's invariance and the meet rule a wrapper inherits it by (RUSTREFSUBTY:70,
NOMICONSUBTY:243). Query run this audit over `records/findings.md`: "variance" (FD-232
alone). Nothing new is owed.

**Roster, for the session.** `LE99`'s blocking condition reads "`E345` and `E346` built";
R1 stands as written. `LE100`'s row gains the bound of 17 in place of a count (R2).

⚑ *2026-11-22, orchestrating session, under the direction at the end of `docs/arcs/lowering-and-emit-arc.md` (below the checker means type it; `records/author-calls.md:812`): questions 19 and 20 do not stay named limits.*
- *Question 19 (`peek-arith`): a variable's register at a word seat read back through `E345`'s downward cast is the word seat itself sitting below the checker. It is owned by `lowering-and-emit/LE100`, which lands in the same promotion series and leaves `tt-word` with no producer from a type; LE100's gate carries `peek-arith` as a refused row. Until LE100 lands nothing is promoted (the series is one).*
- *Question 20 (`halt-forge`): a prim whose variable occurs only in its result is typed with an empty result instead of a free variable: `exit` and `halt` answer a bottom type the checker treats as below every type, and a block whose result is that type must end in a non-returning terminator (checked, never trusted from the prim table). Instantiating at a refined type then gives no value at all, so nothing is forged. This is part of LE99's build; its SPEC carries `halt-forge` as a refused row and a mutant that lets the prim table's free variable back in.*

⚑ *2026-11-22: minted `E413`.*
