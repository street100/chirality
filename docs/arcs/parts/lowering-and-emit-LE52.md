---
row: lowering-and-emit/LE52
arc: lowering-and-emit
title: the checked continuation, a primitive of the lower level
kind: primitive
origin: new
req: 4
status: audited
updated: 2026-11-18
---

# lowering-and-emit/LE52: the checked continuation, a primitive of the lower level

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** the lower level gains a continuation, a binding that never
  escapes, is called only in tail position, is scoped lexically and declares its
  entry type, the register types and the linear values still unused; each call
  is checked as a tail call against that type and each body once, so the checked
  program stays a tree and `ck-fn` stays one forward walk; the emitter lowers
  each call to a jump; the placement certificate of `records/author-calls.md:769`
  reads the continuation's entry. Ruled at `records/author-calls.md:775`.
- **Serves:** requirement 4 of [[arcs/lowering-and-emit-arc]], "Every state claim
  over one of this arc's elements names code that says what the claim says."
  `LE51`'s definition seats `:775` as the level's tree law with the continuation
  as its primitive (`docs/arcs/parts/lowering-and-emit-LE51.md:193-203`); this
  row is the code that seat names.
- **Goal:** [[goals/self-hosting]], through the arc's goal field. The consumers
  serve [[goals/emitted-speed]] (`emitted-speed/X18`, `X20`, `X22`) and
  [[goals/enforcement]] (`enforcement/N76`, `errors-as-values/EV21`).

## 2. What the tree holds

Measured 2026-11-18 at HEAD `a0ba11ef`. The working copy carries other sessions'
edits to `docs/arcs/emitted-speed-arc.md` and `tools/test/run-tests.sh`; nothing
here reads either.

- **Bank:** none holds the level's control shape. The `emitted-speed/X18` design
  grepped `docs/banks/*.md` for `join point`, `control-flow graph`, `TCode`,
  `tt-case` and `non-tail` and found no file
  (`docs/arcs/parts/emitted-speed-X18.md:44-47`). The level's home is a
  definition, `LE51`'s ([[decisions/decision-ai-tier]] puts definitions in
  `docs/definitions/`), and `LE51` §2 states no bank is owed for it
  (`docs/arcs/parts/lowering-and-emit-LE51.md:45-53`).

### The control shape, form by form

| what exists | where | rung | reached by |
|---|---|---|---|
| typed SSA: a `Block` is instructions and one `TalTerm`, `t-ret` or `tt-case`; a `Branch` owns its own `Block`; no instruction holds a block or names a label | `lib/lowering/tal/ssa.chiral:27-37`, `:40-43` | IMPLEMENTED | the lowering, `ck-fn`, `eval`, `fold`, erasure |
| `TalTy`, five constructors, no quantity and no linear mark | `lib/lowering/tal/ssa.chiral:22-23` | IMPLEMENTED | every annotation |
| the erased forms, the same tree: `n-seq`, `n-ret`, `n-retn`, `n-case`; `t-seq`, `ti-ret`, `ti-retn`, `ti-tcase`. `TCode` is "one recursive type, no mutual data", a branch carried as nested pairs | `lib/typing/erased-nf.chiral:44-51`; `lib/lowering/tal/ir.chiral:40-54` | IMPLEMENTED | `erase-fn`, `reify-fn`, the emitter, the five shipping judges |
| `ck-fn`: a register file `REnv`, register to type, threaded down the tree by `ck-block`, `ck-term`, `ck-branches`; no label environment; no linear set | `lib/lowering/tal/check.chiral:46`, `:287`, `:308`, `:328`, `:346` | IMPLEMENTED, off the shipping path by PRB-70 | `tools/test/tal-check.sh`, `prog/optimizer-census.prog`, Phases 61 and 65 (`docs/arcs/parts/lowering-and-emit-LE51.md:101`) |
| `ck-fn` admits a register redefined at another type: `ck-instr` conses each destination with no lookup (`check.chiral:248-251`) and `renv-get` answers the newest binding (`:57-60`) | probe below | measured | |
| `tal-ty=?` answers true whenever either side is `tt-word` | `lib/lowering/tal/check.chiral:68-77` | IMPLEMENTED | `ck-args` (`:149`), every arm |
| linearity at the level: none. The kernel checks quantities (`lib/typing/qtt.chiral:14`); the lowering lowers a `q=1` let exactly as a `q=w` one (`lib/lowering/upper/lower.chiral:309-312`, `:394-397`); porttypes reach the level as word or string carriers (`lib/lowering/compile-front.chiral:33-57`). Linear binders occur in the compiler's own source, `install-former`, `install-vhook` and `freeze` taking `(1 b SigB)` (`lib/typing/reflect-floor.chiral:33-41`) | | erased | |
| buffers reach the byte and slot faces as state-row handles carrying no quantity | `lib/memory/buf.chiral:78`, `:89` | IMPLEMENTED | |
| the evaluator: big-step over typed SSA, fuel decreasing at each `i-call`, out of fuel the value `r-oot` | `lib/lowering/tal/eval.chiral:7`, `:34`, `:129-135`, `:231` | IMPLEMENTED | Phase 65 |
| the emitter walks `TCode` as a tree; each arm `cjne skip; binds; body; skip:`; local labels `$b<n>` drawn from one counter threaded across the program | `emit-branches` `lib/lowering/mach/emit-core.chiral:220-240`; `emit-code` `:477`; `emit-program` threads `lbl` | IMPLEMENTED | every compile |
| a tail call's argument placement loads every argument into its argument register before anything is stored, which "dodges the parallel-move hazard entirely" | `emit-args-res`, `lib/lowering/mach/emit-core.chiral:190-205` | IMPLEMENTED | every tail call |
| a function's entry stores argument register k into slot k, and with `rd-param` on marks parameter k resident in argument register k | `store-params` `emit-core.chiral:554-558`; `res-init` `:146-150`; `emit-fn` `:560-571` | IMPLEMENTED | every function |
| `Mach`: 39 fields, no jump to a local label, no slot-to-slot move; `stp` and `lda` move one slot through argument register k and halt past the sixth; each of 39 accessors lists every field by position | `lib/lowering/mach/mach.chiral:31-69`, `:35-36`; x64 `stp` at `lib/lowering/x64/mach.chiral:1877` | IMPLEMENTED | `x64/mach`, `listing/mach` |
| the x86 jump to a label exists, used by `tca` after its frame teardown | `enc-jmp` `lib/lowering/x64/mach.chiral:1080`, `:1088` | IMPLEMENTED | every tail call |
| the frame at every terminator: `x-cal` releases its stack zone inside the call, so `rsp` sits at the frame `frame nregs` sizes | `docs/arcs/parts/emitted-speed-X18.md:67` citing `lib/lowering/x64/mach.chiral:1668-1693` | IMPLEMENTED | |
| the rejoin today: a non-tail `case` outlined into `name$k`, called with the whole binder environment and the scrutinee; the case leaves one register | `expr-case` `lib/lowering/upper/lower.chiral:357`; `outline` `:367`, its call `:375`; `build-outline` `:378` | IMPLEMENTED | every compile |
| the walkers a new terminator reaches, census from the `X18` design | `docs/arcs/parts/emitted-speed-X18.md:68` | IMPLEMENTED | each its own caller |
| the placement certificate: `Cert := (cert nspill entry steps)`, `place-check` one forward walk in lockstep with the steps, branches handed copies, no merge; the secrecy label `(tt-sec (t TalTy))` outermost on `TalTy`, read through `tt-strip` | `docs/elements/specs/E301-rd-packed-SPEC.md:273-276`, `:286-298`, `:450-455`; ledger `E301` `design` (`docs/elements/ledger.md:554`) | specced, zero code | `emitted-speed/X19`, another lane's |
| a generator of hand-written erased code that emits an ELF per entry, judged by `judge_blob` | `prog/zero-subject.chiral:1-4`; `tools/test/zero-contract.sh:42` | IMPLEMENTED | `tools/test/zero-contract.sh` |

### Probe: what `ck-fn` admits about a redefined register

Three hand-built `TFn`s checked by `ck-fn` against one data `Lst`, compiled by
`bin/chirality-bin` under `tools/contain/contain.sh -m 1024 -t 900`, 22 MB peak;
the probe is in the session scratchpad under `le52/probe.prog`.

| fixture | body | verdict |
|---|---|---|
| `p1` | register 0 defined `tt-i64`, redefined as a `Lst`, returned as a `Lst` | accept |
| `p2` | a `Lst` parameter in register 0, redefined `tt-i64` in one arm | accept |
| `p3` control | register 0 a `Lst`, redefined `tt-i64`, returned where a `Lst` is declared | reject: ret: type does not match declared return |

So the typed check is a register file with shadowing. It does not enforce single
assignment, and the hand-written code at the level reuses registers
(`lib/lowering/mach/emit-core.chiral:77`). A continuation whose body is checked
under the register file at its binding is unsound here: the scope redefines a
register at another type, jumps, and the body reads it at the old one. The
`X18` design's Shape A checks the body that way
(`docs/arcs/parts/emitted-speed-X18.md` §4 (cited at `:186-195` before E263 moved it)`).

### Prior art

- **The form.** GHC's join point is bound locally, used only by saturated tail
  calls, compiled to a jump, its body checked once against the enclosing result,
  under a label environment reset at every unknown context (FD-183 §1, §2,
  JOINPLDI17:375-376). A join binding "declares a (possibly-recursive) join
  point" (JOINPLDI17:318), and recursive ones bind as a group (JOINPLDI17:425,
  the RJB rule at :601). Kennedy's `letcont` is the same object in CPS, its
  locality a typing rule (FD-183 §3, KENNCPS07:336). The contification target
  Fluet and Weeks define declares continuations "simultaneously, in which case
  they are mutually recursive" (FLUETCONTIFY:239-241, pinned under FD-201).
- **The entry type.** TAL types a label by a register-file precondition checked
  at each transfer and lets a transfer forget registers (FD-183 §4,
  TALTOPLAS:201-202, :4851-4852). JVM, Wasm, Cranelift and MLton keep one pass by
  declaring types at the join (FD-183 §5); Wasm's `loop` label carries its start
  types (WASMVALALG:268).
- **The linear set.** Linear Core annotates a binding with a usage environment,
  so that consuming the binding "must be equated with consuming the resources in
  the annotated typing environment" (LINCOREPOPL:548-552), exclusive with using
  those resources directly (:558), and types a recursive group by annotations
  "explicitly provided" and checked (:615-622); pinned under FD-200. Join points
  sit outside its proofs (FD-200 §4).
- **The placement at the entry.** FD-202: when the certificate declares each
  continuation's entry placement, the checker compares at each call and walks the
  body once, "an inference; no pinned source proves it for an allocation
  validator".
- **Not found in any pin.** A typed assembly whose labels are scoped lexically
  (FD-183, NOT SETTLED); a linear set at a join checked by equality at each
  transfer. Both are this design's combination. Owed research, for the `research`
  run: how GHC's `-dlinear-core-lint` types a join point's linear free
  variables, and whether any typed IR declares a linear set at a block entry.

## 3. The delta

Subtracting §2:

1. **No form binds a continuation or transfers to one.** `TalTerm`, `NCode` and
   `TCode` hold return and case only.
2. **`ck-fn` has no label environment and no entry rule.** Nothing carries a
   continuation's entry to a call or checks a body once for all its callers.
3. **The level has no linear mark and `ck-fn` no linear set.** The entry's
   second half, the linear values still unused, has nothing to name and nothing
   to compare against. `tal-ty=?`'s `tt-word` arm would launder a marked value
   into an unmarked position.
4. **A body checked under the binding's register file is unsound under
   `ck-fn` as built** (the probe), so the entry has to be the register file the
   body is checked under.
5. **The emitter has no local jump and no entry state for a body.**
6. **The evaluator has no label environment, and its fuel falls only at a
   call**, so a looping continuation would never run out.
7. **The certificate reads no entry.** E301's walk hands branches copies and
   never merges; a continuation is the first point where two paths meet.

The consumers' own work stays theirs: the lowering's non-tail case
(`emitted-speed/X18`), loops (`X20`), contification (`X22`), the guard's failure
path (`enforcement/N76`), cancel (`errors-as-values/EV21`). Marking the
lowering's linear binders is outside this delta and §5 question 9 places it.

**Verdict:** a real delta, items 1 to 7.

## 4. The shapes

Three forks: what the body is checked under, whether a label may be called from
its own body, and how the linear set is carried.

### What the body is checked under

#### Shape A: the binding's register file plus the parameters
- **Form:** `X18`'s Shape A. The body sees every register in scope at the
  binding; the entry declares only the parameters.
- **Costs:** the smallest declaration.
- **Forbids:** nothing it should, and admits what it must not: the probe's `p1`
  shape inside a scope breaks it. Holding it needs single assignment enforced by
  `ck-fn` per function, a second judgment, and still fails hand code that reuses
  registers (`emit-core.chiral:77`), which `LE56` brings under the check.

#### Shape B: a declared register-file precondition
- **Form:** the entry lists the parameters with their types, assigned by each
  call's sources, and the reads, the other registers the body uses, with their
  types. The body is checked under exactly the entry. Each call checks its
  sources against the parameter types and each read's type in the register file
  at the call. TAL's label precondition with forgetting (TALTOPLAS:201-202,
  :4851), with the label scoped lexically as GHC's (JOINPLDI17:375-376).
- **Costs:** a longer declaration: the lowering's reads are the binder
  environment it passes to the outline today (`lower.chiral:375`), median 5,
  maximum 25 on the compiler (`docs/arcs/parts/emitted-speed-X18.md:119`). A read
  costs no move at a call, since it stays where it is.
- **Forbids:** a body reading a register outside its entry. Wanted: that refusal
  is what keeps the body checked once.

### Whether a label may be called from its own body

#### Shape R0: non-recursive
- **Form:** a label is visible in its scope and not in its body (`X18`'s
  question 3).
- **Forbids:** loops (`X20`) and a contified recursive group (`X22`), both named
  consumers at `:775`.

#### Shape R1: one recursive continuation per binding
- **Form:** the label is visible in its body too, Wasm's `loop`.
- **Forbids:** two continuations calling each other, which contification
  produces (FLUETCONTIFY:239-241).

#### Shape R2: a recursive group
- **Form:** one binding holds one or more continuations; every label of the group
  is visible in every body of the group and in the scope (JOINPLDI17:425). Under
  Shape B the check needs nothing more: every entry is declared before any body
  is checked, and a call from a body is checked against a declaration like any
  other.
- **Costs:** a list where one continuation would do; the emitter's moves must be
  parallel, since a call from a body may pass that body's own parameters.
- **Forbids:** nothing a consumer needs.

### How the linear set is carried

#### Shape L1: a linear mark on `TalTy`
- **Form:** `TalTy` gains `(tt-lin (t TalTy))`. Every binder at the level already
  carries a type annotation (`ssa.chiral:25-26`, the parameter and result lists,
  `TalSig`, constructor field types), so the mark rides them all. `tal-ty=?`
  relates `tt-lin` only to `tt-lin`, and its `tt-word` arm stops matching a
  marked type. `ck-fn` threads `L`, the marked registers not yet consumed. The
  entry's linear values are the marked registers among its parameters and reads.
- **Costs:** one arm at each case over `TalTy`: `E301`'s SPEC lists them,
  `check.chiral:68-77`, `:139-142`, `:180`, `:184-186`, `:214-217`;
  `erase.chiral:222`, `:299-303`, `:331`; `lower.chiral:184-185`, `:219`, `:358`,
  `:401`; `optimize.chiral:58` (`docs/elements/specs/E301-rd-packed-SPEC.md:69`).
  With `E301` landed, `tt-sec` stays outermost and `tt-lin` sits under it, read
  after `tt-strip`.
- **Forbids:** a marked value reaching an unmarked position, by type.

#### Shape L2: a quantity on each register
- **Form:** `REnv` carries a quantity per register, sourced from a quantity per
  position in `TalSig`, `TFn`, the constructor fields and the entry.
- **Costs:** a shape change at 22 `talsig` sites in 7 files and 35 `tfn` sites in
  11 files (counted 2026-11-18 by `grep -rn '(talsig '` and `'(tfn '` over
  `lib/` and `prog/`), and a fourth list beside every type list.
- **Forbids:** the same as L1, with the quantity in a second list that has to
  stay aligned with the types.

#### Shape L3: the linear set declared, with no use rule
- **Form:** the entry carries a list of registers and `ck-fn` checks only that
  each call's list matches.
- **Forbids:** nothing. With no use rule nothing knows whether a listed value was
  consumed on the path to the call, so the check cannot fail on the case `:775`
  names. A phantom check.

## 5. The call

- **Chosen:** Shape B, Shape R2, Shape L1.
- **B**, because the probe measures A unsound under `ck-fn` as built, and B is
  the ruling's own wording: the entry type is "the register types and the linear
  values still unused" (`records/author-calls.md:775`). Lexical scope governs the
  label; the declaration governs the registers.
- **R2**, because `:775` names `X20`'s loops and `X22`'s contification as
  consumers, contification's target binds continuations as mutually recursive
  groups (FLUETCONTIFY:239-241), and under B the check costs nothing for it. A
  group of one that never calls itself is `X18`'s non-recursive join.
- **L1**, because the level's binders already carry their types, so the mark
  needs no parallel list, and `:769` puts a value's requirements on `TalTy`
  (`docs/arcs/parts/lowering-and-emit-LE51.md:208-211`), where `E301` puts
  secrecy. L3 is excluded as a check that cannot fail.

### The form

Typed SSA, `lib/lowering/tal/ssa.chiral`:

```
(data TalTy () ... (tt-lin (t TalTy)))
(data Cont () (cont (j I64) (params (List (Pair I64 TalTy))) (reads (List (Pair I64 TalTy))) (body Block)))
(data TalTerm () ... (t-cont (conts (List Cont)) (scope Block)) (t-jump (j I64) (srcs (List I64))))
```

`Block`, `TalTerm` and `Branch` are already mutual (`ssa.chiral:40-42`), so
`Cont` joins them. The erased forms keep "no mutual data" by nesting pairs as a
branch does (`ir.chiral:40-44`): `n-cont` and `ti-cont` carry
`(List (Pair (Pair I64 (Pair (List I64) (List I64))) Code))`, the label, the
parameter registers and the read registers before the body, and a scope;
`n-jump` and `ti-jump` carry the label and the sources. The reads survive erasure
because the certificate places them. A label is an `I64` in its own environment,
so no instruction can take one as an operand, and the call is a terminator, so
it has no position other than the tail. Constructor spellings follow each form's
prefix and move with `LE51`'s sweep if `:782` renames the level.

### The checker rule

`ck-block`, `ck-term` and `ck-branches` thread two more arguments: Δ, a list of
label to entry, innermost first, and `L`, the marked registers not yet consumed.

- **Use.** A marked register used at a position typed `tt-lin` (a call argument,
  a constructor field, a return source, a call's source, a marked case
  scrutinee) leaves `L`; one absent from `L` refuses, "linear register used
  twice". A marked destination enters `L`. Any destination already in `L`,
  marked or unmarked, an instruction's or a branch's field binder, refuses,
  "linear register overwritten". A marked register at a byte or slot handle
  refuses, since those faces carry state-row handles (`buf.chiral:78`, `:89`) and
  no linear threading. Every other position refuses a marked register by type.
- **Containment.** A type that holds `tt-lin`, through a type argument or
  through a field its data declares, is well-formed only under `tt-lin`. `ck-fn`
  checks every annotation, signature, entry and `DData` field type by that rule,
  and checking the declarations makes it transitive through nested data.
  `targs=?`'s empty-list wildcard (`check.chiral:78-95`, an author call of
  2026-09-03 that predates the mark) never matches a list that holds `tt-lin`;
  the field path needs no type argument, since a case resolves its data by name
  (`:84-85`). Without the rule the use rule is void: an `i-con`
  consumes a marked source into an unmarked `tt-data`, which `t-ret` then drops
  with `L` empty, or which two nested cases each open, binding the same marked
  field twice. Linear Haskell reaches the same end through the multiplicity of
  the context; a mark carried on types needs it stated as a rule.
- **`t-ret`.** After its sources are used, `L` must be empty, else "linear value
  dropped".
- **`tt-case`.** The scrutinee is used if marked; each branch and the default
  start from that `L` plus their marked fields, as each starts from the register
  file today.
- **`t-cont conts scope`.** The labels in one group are distinct, and in each
  entry the parameter registers are distinct and disjoint from the reads. Δ' is
  Δ with every entry of the group in front. Each body is checked under a
  register file of exactly its parameters and reads at their declared types, `L`
  the marked ones among them, Δ', against the function's return. The scope is
  checked under the current register file, the current `L` and Δ'.
- **`t-jump j srcs`.** `j` is looked up in Δ, innermost first, else "jump: label
  not in scope". The sources match the parameter count and types by `ck-args`
  (`check.chiral:149`). Each read's register holds its declared type, by
  `renv-get` and `tal-ty=?`, else "jump: register does not hold its entry type".
  The marked sources are used. The `L` left must equal the set of marked reads,
  else "jump: linear values unused at the jump differ from the entry".
- **`ck-fn`.** Δ starts empty, so no call reaches a label of another function or
  of a caller: GHC's reset at an unknown context (JOINPLDI17:375-376). `L` starts
  as the marked parameters.

Each body is checked once, at its binding, and each call costs one comparison per
entry element, so the walk stays forward and single and the checked term stays a
tree. A linear value used on one path only meets an entry on the other, and the
disagreeing call refuses.

### The evaluator

`eval-term` threads a label environment, label to parameters and body.
`t-cont` evaluates the scope with the group added; `t-jump` reads every
source's value before it binds any parameter, the parallel move the emitter
makes, then binds the parameters in the register file and evaluates the body.
A jump decreases fuel as a call does (`eval.chiral:7`), so a loop that never
exits ends as `r-oot` and the evaluator stays total.

### The emit lowering

- **`ti-cont`.** Each continuation takes a label `$k<n>` from the counter the
  emitter already threads, so `assemble` meets no label twice (`lib/lowering/mach/asm-reloc.chiral:167-175`). The
  scope is emitted with the label map extended by the group; then, per
  continuation, its label and its body, with the group in the map, the constant
  environment empty, and with `rd-param` on, parameter k resident in argument
  register k. Every path through the scope ends in a return, a tail call or a
  jump, so nothing falls into a body.
- **`ti-jump j srcs`.** `emit-args-res` over the sources (`emit-core.chiral:194`),
  then `stp k p_k` for each parameter, then `jmp $k<n>`. Every load precedes
  every store, so a call from a body passing its own parameters in another order
  is a correct parallel move with no scratch slot, and the body's entry residency
  holds on every path. Reads cost nothing.
- **`Mach`.** One field, `jmp (-> Str (List Asm))`: x64 emits `enc-jmp` through
  the relocation `tca` already uses (`x64/mach.chiral:1080-1088`), listing prints
  the line. The 39 accessors each gain one binder (`mach.chiral:71` onward).
- **Six parameters at most**, refused by name at erasure, since `stp` and `lda`
  halt past the register arguments (`mach.chiral:35-36`,
  `x64/mach.chiral:1877`). The lowering passes every other value as a read; the
  non-tail case passes one parameter, its result (`lower.chiral:357-375`).
- **The frame** is one function's: every predecessor is in it and `rsp` is the
  same at every terminator (§2).

### How the certificate reads an entry

With `E301` landed (`docs/elements/specs/E301-rd-packed-SPEC.md:273-298`):

- **`Cert`.** At each `ti-cont` the walk consumes one entry per continuation, a
  location for each parameter, each read, and each callee-saved pseudo-register
  `-1 - r` not at its home, so a return inside a body still restores what the
  function's entry saved.
- **At `ti-jump`.** The step's `pre` moves are applied to the map, each a single
  move checked as `E301`'s other moves are; then each parameter's source, each
  read and each pseudo-register must sit at its entry location. A mismatch is a
  new refusal class, `pw-entry`. The walk ends there.
- **The body** is walked once from a map holding only its entry, forgetting the
  rest (TALTOPLAS:4851), so the walk stays single (FD-202).
- **`O10`.** A secret's entry location is a register, as every other secret
  location is.
- **The identity certificate** `cert-id` gives each entry its slots, which is
  what today's emitter does.
- **The allocator** reads a body's live-in off the declared entry, so it needs no
  fixed point over a recursive group.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | What a body is checked under | RESOLVED: the declared entry (Shape B) | the probe (§2); `records/author-calls.md:775` names the entry type as register types and linear values |
| 2 | Recursion | RESOLVED: groups (Shape R2) | `:775`'s consumer list (`X20`, `X22`); FLUETCONTIFY:239-241; JOINPLDI17:425 |
| 3 | The linear carrier | RESOLVED: `tt-lin` on `TalTy` (Shape L1) | the binders' annotations (`ssa.chiral:25-26`); `:769`'s value grain on `TalTy` (`LE51` §2, `:208-211`) |
| 4 | Where the binding sits | RESOLVED: a `TalTerm` | a terminator owns its blocks today (`ssa.chiral:41`), so every walker already recurses there |
| 5 | Parameters past six | RESOLVED: refused by name | `mach.chiral:35-36`; reads carry the rest. The refusal is honest because a read may be redefined in place at its declared type before a jump, so a loop carries any value past six as a read updated in its own register at no move; `ck-fn` updates a register's type at each definition (the probe's `p4`, re-run by this design's audit, §7), TAL's register-file rule (TALTOPLAS:201-202). A two-phase move through scratch slots is `X20`'s to add if a loop measures the need |
| 6 | The body's entry facts | RESOLVED: constants empty, parameters resident as at a function entry | every jump loads argument register k before its store, as `store-params` follows a call (`emit-core.chiral:554-558`, `:146-150`) |
| 7 | `ck-fn` on the shipping path | DEFERRED(`enforcement/N8`) | PRB-70 keeps it outside the closure (`lib/lowering/compile-back.chiral:239-249`); the continuation is checked wherever `ck-fn` runs (`LE51` §2, `:199-203`) |
| 8 | The certificate's entry | RESOLVED: this element extends `E301`'s files, landing after it | `:775`'s option (a), "landing after X19, which then owes the entry map"; `X19` is another lane's, cited only |
| 9 | Marking the lowering's linear binders and porttype values `tt-lin` | RESOLVED: outside this element, a roster row owed for the arc to open | the producer preserves the kernel's quantities through every lowered function, beyond continuations, and its effect on the 1,984-function census is unmeasured. Until it lands lowered code carries no mark, and the rule checks every marked block: hand-built fixtures, `LE56`'s blocks, the consumers' hand paths. `E301` takes the same course for `tt-sec` (`E301-rd-packed-SPEC.md:456`) |
| 10 | `X18`'s design, which builds this primitive itself as its Shape A | RESOLVED: a `revisit` of `emitted-speed/X18` owed | `:775` moves the primitive here; `X18` keeps the lowering's non-tail case, declaring the binder environment as reads ⚑ 2026-11-18, X18's DESIGN audit (Probe 3): the binder environment does not serve as a continuation's reads. 37 of the 69 outlined continuations read a temporary no binder environment holds, so the reads are every register the body reads and does not define (X18 question 13). |
| 11 | Build order | RESOLVED: after `LE51`, `E301`, and the unbuilt elements sharing these files, `E294`, `E266`, `E267`, `E280`, `E264`, `E83`, and the five minted since `X18`'s order: `E303` (`erase.chiral`'s refusal carrier, which the six-parameter refusal rides), `E309` (`emit-core`, `erase.chiral`), `E310` (every invented label from one constructor module, so `$k<n>` takes its spelling there), `E316` (lowering), `E318` (`optimize`'s walkers) | `docs/arcs/parts/emitted-speed-X18.md:282-302`; `E263` and `E265` are built; the five by their rows in `docs/elements/ledger.md`, each `design` |
| 12 | Whether this element waits on `LE59` (PRB-221) | RESOLVED: no | the body is checked under exactly its entry and each read is type-checked at the jump, so no rule here reads single assignment; PRB-221 breaks Shape A only, which §5 rejects. `LE59`'s row (`docs/arcs/lowering-and-emit-arc.md:700`) says these continuations rest on it, and as worded, a second definition refused on one path, it would refuse this element's accept row of a read redefined at its type and remove what keeps question 5's refusal honest. `LE59`'s design keeps a redefinition at the register's own type legal, or reopens question 5 |

RESOLVED cites a settled doc. DEFERRED points at something that already exists.
No question here needs the author: `:775` settles the primitive, and `:782`, the
level's name, is `LE51`'s and moves only constructor spellings.

### Position sweep

Not applicable. A continuation transfers control inside one function; it
builds, formats, parses, frees, indexes and crosses nothing
([[banks/attack-position]]). The linear rule frees nothing either: it refuses a
drop.

## 6. The mint packet

- **Elements:** one. The form, the entry, the linear rule, the evaluator, the
  emit lowering and the certificate's read constrain each other: the entry's
  linear half has no meaning without the use rule, the use rule's only join is
  the one the entry settles, and the emitter's parallel moves are what Shape R2
  requires. Its consumers are rows of their own and mint against it, by
  `docs/decisions/decision-primitive-with-consumer.md:89-91`, `X18` first.
- **Band:** `UNASSIGNED`. The arc holds no reserved block.
- **Catalog row:**
  `| E<NN> | **The checked continuation, a primitive of the lower level**: a recursive group of continuations bound at a terminator (t-cont, n-cont, ti-cont) and a jump to one (t-jump, n-jump, ti-jump). Each declares its entry, parameters and reads with their types, the linear values still unused being its tt-lin registers. The label is scoped lexically and never a value; the jump is a terminator. ck-fn threads a label environment and a linear set: each jump is checked against its entry, each body once under exactly its entry, so the checked program stays a tree and the check one forward walk. TalTy gains tt-lin, related only to itself and held only under itself. The evaluator decreases fuel at a jump. The emitter lowers a jump to loads, stores and a jmp, a parallel move with no scratch, and Mach gains jmp. The placement certificate carries each entry and compares at each jump | primitive | GHC join points (Maurer, Downen, Ariola and Peyton Jones, PLDI 2017); Kennedy's letcont (ICFP 2007); TAL's register-file precondition at a label (Morrisett et al., TOPLAS 1999); Linear Core's usage environments (Mesquita and Toninho, POPL 2026); Fluet and Weeks's simultaneous continuations (ICFP 2001); FD-183, FD-200, FD-201, FD-202 | PAPER | records/author-calls.md:775: the lower level keeps its no-rejoin rule and gains a continuation that never escapes, is tail-called only, is scoped lexically and declares its entry. Measured 2026-11-18: ck-fn admits a register redefined at another type, so the entry is the body's whole register file; the level carries no linear mark. Consumers emitted-speed/X18, X20, X22, enforcement/N76, errors-as-values/EV21. Designed by lowering-and-emit/LE52 | SH |`
- **Ledger row:**
  `| E<NN> | lower-level | design | Checked continuations: Cont and t-cont/t-jump in ssa.chiral, tt-lin on TalTy; n-cont/n-jump and ti-cont/ti-jump in erased-nf and ir as nested pairs; ck-block, ck-term and ck-branches threading a label environment and a linear set, the body checked under exactly its entry, the jump by ck-args over the parameters, a type check per read and equality of the linear set left with the entry's marked reads; tal-ty=? relating tt-lin only to itself, tt-word included; a type holding tt-lin through a type argument or a declared field well-formed only under tt-lin, targs=?'s empty-list wildcard excepting it; every TalTy case reading tt-lin; erase, reify, eval (fuel at a jump), fold, dead, uses, rmap, block-calls, bterm-calls, first-nonlowering-term, eff-lower, sys-check, ret-arity, compile-emit's walkers and the census walker each two arms; emit-code with a label map, ti-jump as emit-args-res, stp per parameter and Mach jmp, bodies after their scope with empty constants and parameter residency; jmp on x64 and listing; place.chiral's Cert carrying entries, place-check comparing at each jump with refusal class pw-entry and walking each body from its entry, place-alloc reading live-in off the entry, cert-id giving slots. Check: a native gate, its judge built by the promoted binary through judge_build (records/author-calls.md:545-546), rows as §6 lists; BUILD RULE to its first agreement at C1 == C2 (docs/definitions/working-discipline.md:35-41) | FD-183, FD-202, lowering-and-emit/LE52 | SH |`
- **The gate.** Typed fixtures print `ck-fn`'s verdict, compared in the gate,
  the `tools/test/tal-check.sh` idiom; erased fixtures run as ELFs through the
  `prog/zero-subject.chiral` generator pattern.
  - Accept: a two-arm case sharing one continuation, its result the parameter;
    a continuation nested in a body jumping to the outer; an unused one; a
    self-recursive countdown; a mutual pair; a linear register passed as a
    parameter; a linear register declared as a read and consumed in the body; a
    read redefined in the scope at its declared type before the jump (the probe's
    `p1` shape, legal under a precondition); one label rebound in an inner group,
    the inner taken.
  - Refuse, the four the ruling names. *Escape*: a jump from a sibling arm to a
    continuation bound in the other arm; a register operand numbered as a label,
    refused as an undefined register. *Non-tail*: a function jumping to a label
    bound in another function, refused by Δ starting empty; the call has no
    non-tail position in any form, by construction. *Mismatched entry*: a source
    of the wrong type; the wrong count; a read redefined at another type before
    the jump; a body reading a register outside its entry. *Linear on one path
    only*: one arm consumes a linear register and jumps, the other jumps holding
    it, refused against an entry naming it and, mirrored, against one omitting
    it. Also: a declared linear read the body never consumes; a linear register
    passed where `tt-word` is expected; two labels alike in one group.
    *Containment*: a marked register packed by `i-con` into an unmarked type and
    dropped; an unmarked register of that type cased twice in nesting, its
    marked field bound twice; `(tt-data "Lst" nil)` met by a list type holding
    `tt-lin`; a `DData` whose field holds such a type unmarked. A destination
    overwriting a register in `L`, unmarked and as a branch's field binder.
  - Checker mutants, on a scratch `lib/` as `tal-check.sh:98-104` does for a
    module outside the closure, each convicted: the label found in every group of
    the function (the sibling-arm escape admitted); the body checked under the
    binding's register file (the outside-read refusal admitted); the reads
    skipped at a jump (the retyped read admitted); the linear equality weakened
    to inclusion (the omitting entry admitted); `tt-word` matching `tt-lin` (the
    laundering admitted); outermost-first lookup (the rebound label refused); a
    use not removed from `L` (the one-path case admitted); the containment check
    dropped (the double-case fixture admitted); the evaluator binding each
    parameter as it reads its source (the swap's evaluator answer differs from
    the emitter's).
  - Emitter rows: a two-arm join, a loop swapping two parameters each
    iteration, a loop carrying seven values, six as parameters and one as a read
    redefined at its type each iteration, a mutual pair, a body reading a register the scope reused; each
    exit equal to the evaluator's answer on the same typed fixture after erase
    and reify. Mutants through `tools/test/mutant.sh`, each convicted: stores
    interleaved with loads (the swap's exit differs); the body given the scope's
    constants (the reuse fixture differs); a jump with no moves (the join
    differs).
  - Certificate rows, after `E301`: `cert-id` on each emitter fixture passes
    `place-check`; a certificate whose parameter entry differs from the jump's
    source location refuses as `pw-entry`; a body walked from the scope's map
    admits a refusal fixture and is convicted; a secret parameter's entry in a
    slot refuses under `O10`.
- **Size:** about 495 lines of `lib/` over 21 files and a gate of about 540.
  Basis, by arm and site counted in §2 and the `X18` design's walker census:
  `ssa`, `erased-nf`, `ir` 14; `check` 125 (Δ, `L`, two rules, entry
  well-formedness, containment, `tal-ty=?`); `TalTy` case sites 20; `erase` 25; `reify` 8;
  `eval` 35; `optimize`'s four walkers 30; `compile-back` 10; `eff-lower`,
  `sys-check`, `ret-arity`, `compile-emit`'s walkers 20; `emit-core` 75 (the label
  map through `emit-code`, `emit-branches`, `emit-fused-branches`,
  `emit-jtb-bodies`, `emit-fn`, and two arms); `mach` and its two instances 48;
  `place`, `place-check`, `place-alloc` 85. Gate: checker fixtures 270, emitter
  generator 120, script 150. One promotion converging at `C1 == C2`; no emitted
  byte of an existing program moves, since nothing produces the forms until
  `X18`.
- **Related:** [[arcs/lowering-and-emit-arc]] `LE51`, `LE55`, `LE56`;
  [[arcs/emitted-speed-arc]] `X18`, `X19` (`E301`), `X20`, `X22`;
  [[arcs/enforcement-arc]] `N8`, `N76`; [[arcs/errors-as-values-arc]] `EV21`;
  `records/findings.md` FD-183, FD-188, FD-200, FD-201, FD-202;
  `records/author-calls.md:769`, `:775`, `:782`.

Every `E#` named here is already minted. Two follow-ons have no row and are
reported for the arc: the producer that marks the lowering's linear binders
`tt-lin` (question 9), and the `revisit` of `X18` against this design
(question 10).

## 7. Design audit, 2026-11-18

`pipeline-audit` at DESIGN level, at HEAD `db6a23f3`. **Verdict: PASS.** No
FLAG. `git diff a0ba11ef..HEAD -- lib prog bin` touches only
`lib/surface/pretty.chiral`, `lib/typing/diag.chiral`, `lib/typing/kernel.chiral`
and two gate programs, none cited here, so every `lib/` line §2 read holds; each
was re-opened at HEAD, as were the pinned quotes (JOINPLDI17, KENNCPS07,
FLUETCONTIFY with `:242`, TALTOPLAS, WASMVALALG, LINCOREPOPL), FD-183 §1 to §5
and its NOT SETTLED, FD-202's "no pinned source proves it", and
`records/author-calls.md:769`, `:775`, `:782`, `:545-546`.

**Probe re-run** under `tools/contain/contain.sh -m 1024 -t 900`, 26 MB peak:
`p1` accept, `p2` accept, `p3` reject "ret: type does not match declared
return", as §2 reads; and a fourth, `p4`, a parameter register redefined at its
own type and returned, accept. `p4` is what question 5 leans on.

**Soundness, case by case.** *Escape*: a label is an `I64` in Δ, no operand
reads Δ, and a register numbered as a label is a register. *Non-tail*: the jump
is a terminator in every form. *Linear on one path*: every leaf compares `L`, a
`t-ret` against empty and a jump against the entry, and no merge exists in the
check. *Recursion*: every entry is declared before any body is checked and a
body is checked once, so a mutual or irreducible group adds no iteration to the
check, the evaluator (fuel at a jump) or the certificate (each body from its
entry); the back edge exists only in machine code, as `:775` puts it. *Parallel
move*: `emit-args-res` (`emit-core.chiral:190-204`) loads from slots, or from
argument register k into itself, and writes only argument registers, and the
`stp` stores follow every load, so a cycle needs no scratch; the slots are the
source buffer. *Arity*: honest, question 5.

**FIXes, in place.** (1) The containment rule: a marked value packed into an
unmarked constructor was droppable and, cased twice, duplicable; the use rule
now has its containment bullet, catalog and ledger rows name it, the gate
refuses four shapes and a mutant drops the check. (2) Any destination already
in `L`, unmarked or a branch's field binder, refuses; the text read as a marked
destination only. (3) The evaluator reads every source before binding, the
emitter's parallel move; a mutant binds as it reads. (4) Question 5 states why
the six-parameter refusal is honest. (5) Question 11 adds `E303`, `E309`,
`E310`, `E316`, `E318`, minted since `X18`'s order. (6) Question 12: this
element does not wait on `LE59`. (7) `tal-check.sh:89-99` to `:98-104`, where
the scratch `lib/` mechanism is. (8) A seven-value loop among the emitter rows.
(9) Size 480 to 495 and gate 520 to 540.

**For the arc, outside this file's write.** `LE59`'s row
(`docs/arcs/lowering-and-emit-arc.md:700`) says `LE52`'s continuations rest on
it; question 12 says they do not, and that `LE59` as worded would refuse a
same-type redefinition this element needs.

**Owed research**, added to §2's: a pinned statement of the containment rule
for a linear mark on types (Walker's substructural containment, ATTAPL
chapter 1), so FIX (1) stands on a source beside the counterexample.

**Next step:** `python3 tools/pack/pack.py lowering-and-emit/LE52 --mint`.
