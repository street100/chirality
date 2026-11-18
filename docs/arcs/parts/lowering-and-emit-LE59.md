---
row: lowering-and-emit/LE59
arc: lowering-and-emit
title: the lower level's checker refuses a register redefined at another type
kind: law
origin: new
req: 4
status: draft
updated: 2026-11-18
---

# lowering-and-emit/LE59: the lower level's checker refuses a register redefined at another type

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** `ck-fn` refuses a destination that lands on a register already
  bound on the same path at a type the binding does not admit, and names both
  definitions; a redefinition at the register's own type stays legal; a gate
  holds both, with a mutant that drops the lookup convicted.
- **Serves:** requirement 4 of [[arcs/lowering-and-emit-arc]], "Every state claim
  over one of this arc's elements names code that says what the claim says."
  Two claims stand over the lower level with no code behind them: PRB-221's
  "the single-assignment fact the checker's forward walk relies on" and the
  emitter's "lowered SSA never does" (`lib/lowering/mach/emit-core.chiral:76-77`).
- **Goal:** [[goals/self-hosting]], through the arc's goal field.

## 2. What the tree holds

Measured 2026-11-18. `lib/` is unchanged from `24fcd78a` to `bacbaf98`
(`git diff --stat`), so every line below holds at HEAD `bacbaf98`.

- **Bank:** [[banks/verification]] Shard 2 is the checker's home in the bank
  (`docs/banks/verification.md:126-135`). It reads "BUILT and ENFORCED", which
  PRB-70 overtook on 2026-09-08 when `lowering/tal/check` left the compiler
  closure; that drift is the bank's, for a `doc-audit`. [[banks/erasure]] row F
  places `tt-word` and `tal-ty=?` (`docs/banks/erasure.md:83`). No bank names
  register redefinition. The row designs a checker rule, which builds, formats,
  parses, frees, indexes and crosses nothing, so [[banks/attack-position]] has no
  position for it and no sweep is owed.

| what exists | where | rung | reached by |
|---|---|---|---|
| the register file: `REnv`, register to type, threaded down the tree; `renv-get` answers the newest binding | `lib/lowering/tal/check.chiral:46`, `:56-60` | IMPLEMENTED | every arm |
| every destination is consed with no lookup: `i-const` `:250`, `ck-src` `:182` (`i-bnew`, `i-bget`, `i-blen`, `i-sget`), `ck-con` `:205`, `bind-dsts` `:293-296` (`i-prim`, `i-call` through `ck-app` `:169-177`, and every branch field binder through `ck-branches` `:328-340`) | `check.chiral` as cited | IMPLEMENTED | `ck-instr` `:246`, `ck-term` `:308` |
| parameters seeded as registers `0` to `n-1` | `seed-params` `:343-344`, `ck-fn` `:346-349` | IMPLEMENTED | `ck-fn` |
| the relation every arm compares by: `tal-ty=?`, `tt-word` matching any type, an empty argument list matching any | `:68-77`, `:90-95` | IMPLEMENTED; ruled to become one-directional with written casts (`records/author-calls.md:541`, `enforcement/N15`) | `ck-args` `:149`, every arm |
| `ck-fn` off the shipping path | PRB-70; `docs/arcs/parts/lowering-and-emit-LE51.md:101` | IMPLEMENTED, off the path | Phase 61 (`prog/e259-region-buffer.prog:135`), Phase 65 (`prog/e263-n-ary-return.prog:89`), unregistered `tools/test/tal-check.sh` and `tools/test/opt-census.sh` |
| `LE52`'s probe: `p1` (register 0 `tt-i64` redefined `Lst`) accept, `p2` (a `Lst` parameter redefined `tt-i64` in one arm) accept, `p3` (redefined and returned at the old type) refused at the return, `p4` (a parameter redefined at its own type) accept | `docs/arcs/parts/lowering-and-emit-LE52.md:73-83`, `:504-507` | measured | |
| `E319`'s continuation (`LE52`, minted, unbuilt): a body checked under exactly its declared entry, each read type-checked at the jump; a read redefined in place at its declared type carries a value past six parameters | `docs/arcs/parts/lowering-and-emit-LE52.md:305-318`, §5 questions 5 and 12 (`:387`, `:394`) | DESIGNED | `X18`, `X20`, `X22`, `N76`, `EV21` |
| the hand-written erased code: `sys-lib`, `native-lib`, `buf-lib`, below the typed check | `lib/lowering/tal/sys.chiral:2907`, `lib/lowering/tal/bytes.chiral:804`, `:999` | IMPLEMENTED, unchecked by `ck-fn` | every compile; typed by `LE56` |
| the emitter kills a parameter's residency at any redefinition, and says the lowering never redefines | `lib/lowering/mach/emit-core.chiral:73-77` | IMPLEMENTED | every function |
| `E301`'s placement check takes a per-def labelled set L, collected by `erase-fn` from a label bit on `TalTy` | `docs/elements/specs/E301-rd-packed-SPEC.md:69`, `:286-287` | specced | `emitted-speed/X19`, another lane's |

### Probe 1: who redefines a register

A scratch root walks every `TFn` the compiler lowers, path by path as `ck-fn`
does (each arm from its own copy, the parameters seeded), and counts each
destination already bound on its path: same type, word-compatible by
`tal-ty=?`, or another type. It replicates `prog/optimizer-census.prog`'s
per-def loop over the tracked compiler blob, folded as shipped and unfolded.
The same root walks the three hand libraries in the erased form. Built and run
under `tools/contain/contain.sh -m 1024 -t 900`, 578 MB peak; the probe is in
the session scratchpad under `le59/redef-census.prog`. Its typed walker was
first run on three hand-built `TFn`s and counted one site of each class.

| subject | functions | with any redefinition | sites | at another type | at a parameter |
|---|---|---|---|---|---|
| the compiler's `TFn`s, folded (shipped) | 1,990 | 0 | 0 | 0 | 0 |
| the same, unfolded | 1,990 | 0 | 0 | 0 | 0 |
| `sys-lib`, erased | 106 | 9 | 74 | untyped | 0 |
| `native-lib`, erased | 30 | 3 | 90 | untyped | 8 |
| `buf-lib`, erased | 16 | 0 | 0 | untyped | 0 |

The pool is 1,990 against the 1,984 `LE51` counted (`docs/arcs/parts/lowering-and-emit-LE51.md:102`),
the tree having grown six. **The lowering emits no redefinition of any kind**,
so it emits no different-type one, and `emit-core.chiral:76-77`'s claim holds
by measurement. The hand code is 152 functions (`LE51` counts 156 authored and
152 in these two files, `:156`, `:158`). Of the twelve that redefine, read off
the printed sites and the code, four would change a register's type once typed:
`nb-sys-winsz`, `nb-sys-tcgets` and `nb-sys-ptsno` write a length into register
7 and then a fresh cell into register 7 from it (`sys.chiral:514`, `:536`,
`:771`), and `nb-argv-fill` reuses register 12, a constant, for the buffer its
recursive call returns (`:1320`, `:1323`). The other eight update an integer in
place, `nb-cell-put-i64` dividing its parameter 2 down per byte
(`bytes.chiral:443`, `:448`), the idiom question 5 relies on.

### Probe 2: the rule prototyped

The rule of §5 written into a scratch copy of `lib/` (the tree untouched), with
ten hand-built fixtures and `prog/optimizer-census.prog`, base against
prototype, each under `contain.sh`.

| fixture | base | prototype |
|---|---|---|
| `p1` `tt-i64` redefined `Lst` | accept | refuse: "register 0 redefined at another type: i64 at definition 1, Lst at definition 2" |
| `p2` `Lst` parameter redefined `tt-i64` in one arm | accept | refuse, naming "a parameter" and definition 1 |
| `p3` redefined, returned at the old type | refuse at the return | refuse at the redefinition |
| `p4` `tt-i64` parameter redefined by a call at `tt-i64` | accept | accept |
| `s1` a constant redefined at its type | accept | accept |
| `w1` a `tt-word` parameter redefined `Lst` | accept | accept |
| `b1` a branch field binder landing on a `tt-i64` parameter at `Lst` | accept | refuse |
| `c1` a call result landing on a `Lst` parameter at `tt-i64` | accept | refuse |
| `a1` sibling arms each defining register 5, at two types | accept | accept |
| `k1` `tt-i64`, then `tt-word`, then `Lst`, each word-compatible with the last | accept | refuse |

The census over the compiler's pool reads `tfns=1990 ok=1934 err=56`, one
class, under both, and `tal-check.sh`'s sixteen fixtures and `e263`'s T1 to T5
print byte-identical output under both. ⚑ *Audit note, §7: the prototype
compares `(tal-ty=? old t)`, the bound type in the `got` position, the reverse
of §4's text; `tal-ty=?` is symmetric today, so no verdict here moves, and the
order matters only once `enforcement/N15` lands.* The census ran 2.04, 2.20 and 2.33 s
at base and 2.10, 2.43 and 2.12 s with the rule, 335 MB peak each: the
difference sits inside the spread. Three mutants on the prototype, each
separated by the fixtures: the lookup dropped (`renv-get` over an empty file)
admits `p1`, `p2`, `b1`, `c1`, `k1` and returns `p3` to its return refusal;
every redefinition refused admits nothing and refuses `p4`, `s1`, `w1`; a
passing redefinition extending the file admits `k1` alone.

### What the walk rests on today

The checked program is a tree with no merge: each arm starts from its own copy
of the file (`ck-branches` `:328-340`) and a later read sees the newest binding,
which is the value the register holds at run time. So `p1` and `p2` are
well-typed executions, and the forward walk as built does not rest on single
assignment. What reads a register as having one type is outside the walk:
`LE52`'s rejected Shape A (`docs/arcs/parts/lowering-and-emit-LE52.md:73-83`),
which §5 there declined. ⚑ *Corrected by the design audit, §7: this read that
`E301`'s per-def labelled set also reads one type per register. It does not
read it from `ck-fn`: `E301`'s allocator declines a def that is not
single-assignment (`docs/elements/specs/E301-rd-packed-SPEC.md:347-348`,
`docs/arcs/parts/emitted-speed-X19.md:539`), its checker assumes none (`X19`
question 7, `:287`), and `check.chiral` reads the label through `tt-strip`
(`E301-rd-packed-SPEC.md:69`), so no rule here sees it.*

### Prior art

- **One type per register for a function, the register assignable again.**
  CompCert's RTL types each register once for the whole function,
  COMPCERTRTL:58 "Definition regenv := reg -> typ.", and each defining
  operation is checked against it, COMPCERTRTL:103
  "env res = snd (type_of_operation op) ->", so every definition of a register
  shares one type. WebAssembly declares each local's type for the function,
  WASMVALALG:130 "var locals : array(val_type)", and a write is checked against
  it, WASMVALALG:346-347 "case (local.set x)" then "pop_val(locals[x])". Both
  pinned under FD-14 (`records/findings.md:147`).
- **A register's type changed by each assignment.** TAL's register file, which
  `ck-fn` follows today, cited by `LE52` §5 question 5 at TALTOPLAS:201-202.
- **Single assignment.** SSA forms refuse a second definition outright. No pin
  is held for an SSA verifier; Shape A rests on it and is declined, so the
  research stays unowed.

## 3. The delta

1. **No destination is looked up.** Four sites bind a destination with no
   lookup, so a register's type can change along a path and the check names
   nothing.
2. **The file carries no site.** A refusal could name the register and the two
   types, and no definition, because a binding records neither form nor place.
3. **Nothing holds the lowering's measured single assignment.** Zero sites today
   and no instrument, so a numbering collision in the lowering would surface
   only where a later read happened to mismatch.
4. **No gate reads a redefinition.** The fixtures in `tal-check.sh`, Phase 61 and
   Phase 65 redefine nothing.

The walk's own soundness is outside this delta: §2 finds it holds for the tree
as built.

**Verdict:** a real delta, items 1 to 4.

## 4. The shapes

### Shape A: single assignment on a path
- **Form:** any destination already bound on its path refuses.
- **Costs:** zero sites in the lowering today. It refuses `p4`, which is the
  shape `LE52` question 5 rests on: a loop carrying a seventh value would have
  no register to carry it in, so the six-parameter refusal there stops being
  honest and needs `X20`'s two-phase move first. `LE56` would renumber twelve
  hand functions and 164 sites.
- **Forbids:** in-place update at any type, wanted or not. It also catches a
  same-type numbering collision, which Shape B admits.

### Shape B: a register keeps the type of its first definition on the path
- **Form:** a destination looks up its register. Unbound, it binds as today.
  Bound, the new type must be related to the bound one by `tal-ty=?`, the new
  type in the `got` position as `ck-args` (`:149-156`) orders it; then the file
  is left as it stands, so the first binding answers every later read. Related
  by nothing, it refuses, naming the register, both types and both definitions.
- **Costs:** one `renv-get` per destination, the scan each source already pays;
  a same-type redefinition stops growing the file; one `I64` per binding for the
  site. Zero sites refuse in the compiler's pool (Probe 2). `LE56` renumbers the
  four retyping hand functions.
- **Forbids:** a register changing type along a path, including by a chain of
  steps each word-compatible with the last (`k1`). ⚑ *Measured by the design
  audit, §7: at a first binding of `tt-word` or of an empty argument list it
  forbids nothing, and it admits what `ck-fn` refuses today. The kept binding is
  the wildcard, so a later read passes at a seat the new type would fail: `w2`,
  `d2` and `w3` accept under the prototype and refuse at base.*

### Shape C: Shape B, the newest binding answering
- **Form:** as B, but a passing redefinition conses the new type.
- **Costs:** as B.
- **Forbids:** less. `tal-ty=?` fails transitivity (`tt-word` meets `tt-i64` and
  `Lst`, which do not meet each other), so `k1` passes and the register changes
  type in two steps. The mutant of Probe 2 shows the gap.

The tree does not settle the choice: `ck-fn` follows TAL today, and the two
pinned precedents type a register once per function.

## 5. The call

- **Chosen:** Shape B. It keeps question 5 honest, which the row requires, it
  makes a register's type on a path a function of the register, which is the
  form CompCert's `regenv` and WebAssembly's locals take, and it refuses the
  chain Shape C admits. Single assignment as a law costs `X20`'s move before
  any loop carries a seventh value; as an observation it is held by the gate's
  census row below at no cost to the law.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Does a redefinition at the register's own type stay legal | RESOLVED: kept | The row's text (`docs/arcs/lowering-and-emit-arc.md:700`) and `LE52` §5 questions 5 and 12 (`docs/arcs/parts/lowering-and-emit-LE52.md:387`, `:394`); `p4` and `s1` accept under the prototype, and the mutant refusing every redefinition is convicted on them. Question 5 stands |
| 2 | Which relation decides "own type" | RESOLVED: `tal-ty=?`, the new type as `got` | The relation every arm compares by (`check.chiral:68-77`). Strict equality would refuse a `(tt-data dn nil)` definition over a declared `(tt-data dn args)`, the shape the 2026-09-03 repair admits (`check.chiral:78-89`). When `enforcement/N15` makes the wildcard one-directional (`records/author-calls.md:541`), this rule follows with no change, since a definition is a flow into the register |
| 3 | Which binding answers after a passing redefinition | RESOLVED: the first | Shape C's mutant admits `k1`; `tal-ty=?` fails transitivity (`check.chiral:68-77`) |
| 4 | What "naming both sites" names | RESOLVED: the register, the two types, and each definition as "a parameter" or its ordinal among the definitions on the path | Typed SSA carries no source position (`lib/lowering/tal/ssa.chiral:27-43`); the ordinal is one `I64` per binding, the strings built only on refusal. The message is a string as every `tck-err` is (`check.chiral:47`) |
| 5 | Is single assignment checked for the lowering's output | RESOLVED: observed by the gate, no law | The census row pins zero redefinitions of any kind; a lowering that starts producing continuations with in-place reads (`emitted-speed/X20`) moves that pin by design, and the law in `ck-fn` is unchanged |
| 6 | The hand-written code's four retyping functions | DEFERRED(`lowering-and-emit/LE56`) | They sit below `ck-fn` (`sys.chiral:2907`); typing them is `LE56`'s, which renumbers the four. Named on `LE56` by this design's report |
| 7 | Order against `E319` | RESOLVED: either first | `E319` reads no single-assignment fact (`LE52` question 12). Its refusal row "a read redefined at another type before the jump" meets this rule first when both are built, so whichever lands second re-pins that row's message; the jump's read check stays, since a read can hold a type its entry does not declare with no redefinition at all |
| 8 | Reaching the shipping path | DEFERRED(`enforcement/N8`) | `ck-fn` is off the path by PRB-70; the call site is `N8`'s, another lane's. This rule takes effect wherever `ck-fn` runs |

## 6. The mint packet

- **Elements:** one. The lookup, the site field and the message constrain each
  other, and the gate reads all three.
- **Band:** `UNASSIGNED`. The arc holds no reserved block.
- **Catalog row:**
  `| E<NN> | **A register keeps its type on a path, at the lower level**: ck-fn looks up each destination before binding it, at every instruction and branch field binder; a register already bound on the path accepts a redefinition related to its first binding by tal-ty=?, the new type in the got position, and the first binding keeps answering; any other redefinition refuses, naming the register, both types and both definitions. A redefinition in place at the register's own type stays legal, which carries a continuation's read past six parameters | law | CompCert RTL's per-function register typing (regenv); WebAssembly's typed locals; FD-14 | PAPER | PRB-221: ck-instr bound each destination with no lookup and renv-get answered the newest binding, so a register changed type along a path unrefused. Measured 2026-11-18: the compiler's 1,990 lowered TFns redefine no register; the hand-written erased code redefines in twelve of 152 functions, four of them at another type once typed (LE56's). Designed by lowering-and-emit/LE59 | SH |`
- **Ledger row:**
  `| E<NN> | lower-level | design | Register redefinition: REnv gains a site ordinal; ck-bind looks up each destination at i-const, ck-src, ck-con and bind-dsts, which returns TckR, ck-app and ck-branches reading it; a bound register admits a tal-ty=?-related redefinition and keeps its first binding, else refuses naming both sites; gate: ten fixtures, three checker mutants, a census row over the compiler's TFns | PRB-221, FD-14, lowering-and-emit/LE59 | SH |`
- **The gate.** Typed fixtures print `ck-fn`'s verdict, compared in the script,
  the `tools/test/tal-check.sh` idiom, mutants on a scratch `lib/` as
  `tal-check.sh:98-104` does for a module outside the closure. Registered as a
  phase of its own, its number taken per `tools/test/run-tests.sh:357-361`;
  `tal-check.sh` itself stays unregistered and its registration stays `N8`'s.
  - Accept: `p4`, `s1`, `w1`, `a1`.
  - Refuse, each message pinned: `p1`, `p2`, `p3`, `b1`, `c1`, `k1`.
  - Census row: `prog/optimizer-census.prog` over the tracked compiler blob
    shows no refusal class naming a redefinition, and the walker of Probe 1
    reports zero redefinitions of any kind across the pool, the count printed.
  - Mutants, each convicted: **M1** the lookup dropped (`renv-get` over an empty
    file at `ck-bind`): `p1`, `p2`, `b1`, `c1`, `k1` accept; **M2** every
    redefinition refused: `p4`, `s1`, `w1` refuse; **M3** a passing
    redefinition extending the file: `k1` accepts. All three are substitutions
    (`records/gate-audit.md` GA-19), each `cmp -s`'d against its base (GA-18).
- **Size:** `lib/lowering/tal/check.chiral` about 45 lines in ten places:
  `REnv` one field, `renv-get` one pattern, `ck-bind` with its site and type
  head about 20, the three single-destination arms one line each,
  `bind-dsts` 5, `ck-app` one line, `ck-branches` 4, `seed-params` one, the
  header a few. Basis: Probe 2's prototype, which is that diff at 71 lines of
  `diff` output. Gate: fixture root about 90 lines, script about 130, the
  census walker about 120 lifted from the probe, one `run_phase` line. No
  promotion: `check.chiral` is outside the compiler closure (PRB-70), so no
  emitted byte moves and `C1 == C2` is untouched.
- **Related:** [[arcs/lowering-and-emit-arc]] `LE51`, `LE52` (`E319`), `LE56`;
  [[arcs/emitted-speed-arc]] `X19` (`E301`), `X20`; [[arcs/enforcement-arc]]
  `N8`, `N15`; `records/lenses/problems.md` PRB-221, PRB-70;
  `records/findings.md` FD-14.

Every `E#` named here is already minted. No follow-on row is owed: question 6
lands on `LE56` as it stands.

## 7. Design audit, 2026-11-18

`pipeline-audit` at DESIGN level, at HEAD `14951320`. **Verdict: BLOCKED.** Two
blocking findings; nothing minted. `git diff --stat bacbaf98 HEAD -- lib` is
empty and the working tree holds no `lib/` edit, so every `lib/` line §2 read
holds; each was re-opened, as were `docs/banks/verification.md:126-135`,
`docs/banks/erasure.md:83`, `LE51` `:101`, `:102`, `:156`, `:158`, `LE52`
`:73-83`, `:305-318`, `:387`, `:394`, `:504-507`, the arc row at `:700`,
`records/author-calls.md:540-541`, PRB-74, PRB-221, `records/findings.md:147`
and the pinned quotes COMPCERTRTL:58, :103 and WASMVALALG:130, :346-347.

**Re-run** under `tools/contain/contain.sh -m 1024 -t 900` from
`records/probes/session-5ac3cc62-le59.tar.xz`. Probe 1's walker over a fresh
compiler blob of 1,082,479 B, 2.44 s, 576 MB peak: `sys-lib` 106 functions, 9
redefining, 74 sites; `native-lib` 30, 3, 90 with 8 at a parameter; `buf-lib`
16, 0, 0; the compiler's 1,990 `TFn`s 0 folded and 0 unfolded. Probe 2's
census, base and the archived prototype `check.chiral` over the same blob:
`tfns=1990 ok=1934 err=56`, outputs `cmp`-identical, 331 MB and 334 MB peak.
Every figure §2 states reproduces.

**The walk's soundness, PRB-221's correction.** Holds. `ck-branches` hands each
arm the parent's file (`check.chiral:336`, `:338`), no form merges two files,
and `renv-get` answers the newest binding (`:57-60`), which is the slot the
emitter last wrote. `E319`'s jump checks each read against its declared entry
(`LE52` `:312-315`), so continuations add no merge either.

**Blocking 1: Shape B inherits PRB-74, through the kept binding.** Three
fixtures added to Probe 2's ten, built against base and against the archived
prototype, 28 MB peak each:

| fixture | base | prototype |
|---|---|---|
| `w2` a `tt-word` parameter redefined `Lst`, returned where `tt-i64` is declared | reject: ret: type does not match declared return | accept |
| `d2` a `(Lst)` parameter redefined `(Lst i64)`, returned where `(Lst str)` is declared | reject: ret: type does not match declared return | accept |
| `w3` a `tt-word` parameter redefined `Lst`, passed to `inc`'s `tt-i64` seat | reject: argument arity or type mismatch | accept |

The redefinition is compared with the first binding, and so is every later
read, so the two comparisons chain through the wildcard: `Lst` meets `tt-word`,
`tt-word` meets `tt-i64`, `Lst` does not meet `tt-i64` (`check.chiral:70`,
`:76`), the triple PRB-74 measured. The checker as built compares the read with
the new type and refuses. Shape B therefore admits a program `ck-fn` refuses
today, so it weakens the checker it was drawn to strengthen, and question 3's
reason for B over C rests on `k1` alone. Shape C has no such case and admits
`k1`. A shape that checks a redefinition against the first binding and answers
reads by the newest refuses `k1` and keeps `w2`, `d2` and `w3` refused; §4 does
not list it. Under `enforcement/N15`'s preorder (`records/author-calls.md:540`)
the chain closes, since `tt-word` sits above `tt-i64` only; Shape B built
before `N15` opens it.

**Blocking 2: no consumer reads the rule.** With PRB-221 corrected the walk
needs no rule, so the law must earn its keep by a reader
(`PRINCIPLES.md:223-224`, `docs/decisions/decision-primitive-with-consumer.md`).
None is found. `E301` tests single assignment itself and never sees the label
here (§2, as corrected). `E319` reads no single-assignment fact (`LE52`
question 12, `:394`). `emit-core` kills a parameter's residency at any
redefinition (`lib/lowering/mach/emit-core.chiral:73-76`) and its constant
environment deletes a destination's fact at each definition (`:18-23`), so
neither rests on the lowering's single assignment; the census row would pin a
comment. Question 5 is honest with no rule: base accepts `p4`. What the rule
refuses, `p1`, `p2`, `b1`, `c1` and `k1`, are well-typed runs by §2's own
finding, and its cost lands on `LE56`, which renumbers four functions the
walk accepts.

**FIXes, in place.** (1) `ck-app` `:169-178` to `:169-177`. (2) `ck-args`
`:149-160` to `:149-156`. (3) §2's claim that `E301`'s labelled set reads one
type per register, corrected with its citations. (4) Probe 2 notes that the
prototype compares the bound type in the `got` position, the reverse of §4,
invisible while `tal-ty=?` is symmetric. (5) Shape B's Forbids states the
wildcard case and the three fixtures.

**For the re-design, non-blocking.** The prototype's ordinal counts
bindings in the file, and a passing redefinition adds none, so `k1` prints
"Lst at definition 1" for the path's second definition; question 4's "ordinal
among the definitions on the path" needs its own counter. `tools/test/run-tests.sh`
in the working tree drops Phase 65 (`e263`), another lane's uncommitted edit;
§2 reads HEAD, where `:417` registers it.

**Outside this file's write.** PRB-221's correction note
(`records/lenses/problems.md:2923`) carries the same `E301` claim as §2 did.

**FLAGs, verbatim.**

1. *For the design session:* Shape B accepts `w2`, `d2` and `w3`, which
   `ck-fn` refuses today, because the kept first binding is a wildcard that
   chains a read past the new type. Which shape replaces it: C, or a check
   against the first binding with reads answered by the newest, or B held
   until `enforcement/N15`'s preorder lands?
2. *For the design session, and the author if it is contested:* with the walk
   sound under redefinition and no element reading one type per register, does
   `LE59` close on `PRINCIPLES.md` §6, with `emit-core.chiral:76`'s comment
   corrected in the build that next touches it, or does a named consumer keep
   the law?

**Next step:** `element-design` on `lowering-and-emit/LE59`, answering both
FLAGs, then this audit again.
