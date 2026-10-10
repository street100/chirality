---
row: lowering-and-emit/LE34
arc: lowering-and-emit
title: lowering at a concrete type index: a def whose signature names a data-term index, an `I64` literal index or a constructor over an erased variable is lowered, not dropped. `records/lenses/gaps.md` GAP-29. `term->ntalty` (`lib/lowering/compile-front.chiral:60-72`) maps a `t-tcon`'s arguments through `term->ntalty-list`, and an argument that is a global (`t128`), a literal (`16`) or a constructor (`(x-tag t)`) falls to `(_ (none))` at `:72`; `peel-def` (`:211-223`) returns `none` for the def, `peel-globals` (`:226-233`) drops it, and its caller is reported at `lib/lowering/upper/lower.chiral:281` as `call target not lowered: <callee>`. Re-run 2026-10-07: a def `(=> (Tag t128) I64)` and a def `(=> (Vec 16) I64)` load and fail `call target not lowered: need` and `useV`; the same def generic over `(0 t TagLen)` lowers and exits 4. An index position is erased at runtime, as `(t-var i)` already is at `:69`, so the design owes what a concrete index lowers to and how a constructor over an erased variable reads. **Consumers**: `E212`'s strict sites (`crypto-primitives/K27`), each waiting on this row; the round count at `records/author-calls.md:671`; `E214`'s key-and-context index (`crypto-primitives/K36`); `crypto-primitives/K19`'s `x-seal` taking `TagLen` (`docs/arcs/parts/crypto-primitives-K19.md:223`, row 9). Rostered by `records/author-calls.md:708`, ruled 2026-10-06 and extended 2026-10-07, fourth in its dependency order after PRB-112, GAP-28 and PRB-113. **Wanted**: each of the three index forms lowered, under an assertion that runs a def at each beside the generic one, and a def that still does not lower refused with the type position named. **Blocking condition**: none measured
kind: primitive
origin: new
req: 8
status: draft
updated: 2026-10-10
---

# lowering-and-emit/LE34: lowering at a concrete type index: a def whose signature names a data-term index, an `I64` literal index or a constructor over an erased variable is lowered, not dropped. `records/lenses/gaps.md` GAP-29. `term->ntalty` (`lib/lowering/compile-front.chiral:60-72`) maps a `t-tcon`'s arguments through `term->ntalty-list`, and an argument that is a global (`t128`), a literal (`16`) or a constructor (`(x-tag t)`) falls to `(_ (none))` at `:72`; `peel-def` (`:211-223`) returns `none` for the def, `peel-globals` (`:226-233`) drops it, and its caller is reported at `lib/lowering/upper/lower.chiral:281` as `call target not lowered: <callee>`. Re-run 2026-10-07: a def `(=> (Tag t128) I64)` and a def `(=> (Vec 16) I64)` load and fail `call target not lowered: need` and `useV`; the same def generic over `(0 t TagLen)` lowers and exits 4. An index position is erased at runtime, as `(t-var i)` already is at `:69`, so the design owes what a concrete index lowers to and how a constructor over an erased variable reads. **Consumers**: `E212`'s strict sites (`crypto-primitives/K27`), each waiting on this row; the round count at `records/author-calls.md:671`; `E214`'s key-and-context index (`crypto-primitives/K36`); `crypto-primitives/K19`'s `x-seal` taking `TagLen` (`docs/arcs/parts/crypto-primitives-K19.md:223`, row 9). Rostered by `records/author-calls.md:708`, ruled 2026-10-06 and extended 2026-10-07, fourth in its dependency order after PRB-112, GAP-28 and PRB-113. **Wanted**: each of the three index forms lowered, under an assertion that runs a def at each beside the generic one, and a def that still does not lower refused with the type position named. **Blocking condition**: none measured

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a def that loads, and whose signature names a data type at a concrete index, is lowered. The index can be a global (`t128`), an `I64` literal (`16`) or a constructor over an erased variable (`(x-tag t)`). It lowers to what the same def generic in that index already lowers to. A def the peel still cannot lower is refused, and the refusal names the def and the type position that stopped it, instead of leaving only `call target not lowered: <callee>` at its caller.
- **Serves:** requirement 8 of [[arcs/lowering-and-emit-arc]], "Every def that loads lowers, or the refusal names why." (`docs/arcs/lowering-and-emit-arc.md`, requirement 8, with its observation: "a refusal that names the type position or the application that does not lower").
- **Goal:** [[goals/enforcement]], condition 2, "Every refusal speaks a judgment with evidence" (`docs/goals/enforcement.md:40-45`), which the arc took for requirement 8 at `records/author-calls.md:708`.

## 2. What the tree holds

Measured 2026-10-10 at `055aa57` with `bin/chirality run`. The probes and the scratch prototypes are under `/root/.claude/hermes/cache/scratch/le34/`. Nothing in the tree was changed.

- **Bank:** [[banks/erasure]]. This row is a missing arm of **Shard G**, "kept-versus-erased domains at the peel" (`docs/banks/erasure.md:84`). Shard G already sends `(t-var i)` to `(nt-word)` at `lib/lowering/compile-front.chiral:70`, and **Shard F** carries `nt-word` to `tt-word` (`docs/banks/erasure.md:83`; `lib/lowering/compile-back.chiral:29`). **Shard A** is why an index has no runtime presence at all: its binder is `q=0`. The bank's §1 rule bounds the fix: erasure gives no licence to identify two types in `Core`, and the erased word lives only at the lowering type level (`docs/banks/erasure.md:62-70`; [[decisions/decision-erased-word-level]]). No new shard is needed.

| what exists | where | rung | reached by |
|---|---|---|---|
| the type peel. `t-tcon`'s arguments go through `term->ntalty-list` (`:68`), which needs every argument to be a type with a carrier, and any other term falls to `(_ (none))` at `:72` | `lib/lowering/compile-front.chiral:60-78` | IMPLEMENTED | `peel-def` `:213`, `:219`; `field-tys->n` `:243`; `prim->n` `:330` |
| an erased type variable in a kept or index position becomes the uniform word | `lib/lowering/compile-front.chiral:70` | IMPLEMENTED | every generic def. Probe P2 exits 4 |
| `NTalTy`'s `nt-data` carries a type-argument list, and `ntalty->talty` copies it into `tt-data`'s `targs` | `lib/lowering/lowspec.chiral:30-33`; `lib/lowering/compile-back.chiral:25-32`; `lib/lowering/tal/ssa.chiral:21-22` | IMPLEMENTED | `def-sigs`, every call site's `TalSig` |
| `peel-def` returns `none` with no reason, at four arms: codomain `:214`, domains `:220`, body `:217`, `:222` | `lib/lowering/compile-front.chiral:211-223` | IMPLEMENTED | `peel-globals` `:231`, which drops the def with no record (`:232`) |
| the entry's own drop is the one peel failure with a message: `the entry def does not lower: <name>`, which names no position | `lib/lowering/compile-front.chiral:350-351` | IMPLEMENTED | probe Q9 |
| the caller of a dropped def is refused against itself, naming the callee alone. The leaf formatter prefixes every `sk-extern` text with `extern does not lower:`, so the full line reads `compile-main: extern does not lower: call target not lowered: need` | `lib/lowering/upper/lower.chiral:280-281`; `lib/lowering/compile-back.chiral:265-266`; `lib/lowering/skip-diag.chiral:86-88` | IMPLEMENTED | probes P1, P3 to P6 |
| a named-cause channel from the front to the message already exists. `FR` carries `dsk : (List SkRec)` (`:319-321`), `back-program` seeds its skip list with it (`compile-back.chiral:327-331`), and `compile-all` appends `format-causes` after the unchanged symptom (`compile-all.chiral:36-44`). Today only `sk-defunc` prints there (`skip-diag.chiral:41-68`) | `lib/lowering/skip-diag.chiral:15`, `:64-68`; `lib/lowering/compile-front.chiral:315-321` | IMPLEMENTED, E187, Phase 27 (`tools/test/run-tests.sh:363`) | closconv's refused families only |
| `SkReason` is consumed through three accessors outside its home: `diag.chiral` reads `skwhy-tag` and `skwhy-name` | `lib/typing/diag.chiral:753-755` | IMPLEMENTED | `r-skipped` |
| a term printer that the front half can already reach: `compile-front` imports `typing/diag` (`:23`), which imports `surface/pretty` (`diag.chiral:59`) for `pp-term-doc` (`pretty.chiral:398`) | `lib/surface/pretty.chiral:398-399` | IMPLEMENTED | `diag.chiral:740` |
| the tal checker's `targs=?` treats an empty argument list as matching anything | `lib/lowering/tal/check.chiral:90` | SEEDED (outside the closure, PRB-70) | Phase 22 only |

**Probes, before.** Each program declares `(data TagLen () (t64) (t128))` and a one-field `Tag` over `I64` unless stated otherwise. `compile-main` calls the def and exits with the field.

| # | the def's signature | `bin/chirality-bin` |
|---|---|---|
| P1 | `(=> (Tag t128) I64)`, a global index | `call target not lowered: need` |
| P2 | `(-> (0 i TagLen) (=> (Tag i) I64))`, generic | exit 4 |
| P3 | `(=> (Vec 16) I64)` over `(data Vec ((n I64)) …)`, a literal index | `call target not lowered: useV` |
| P4 | `(-> (0 t TagLen) (=> (Tag (x-tag t)) I64))` over `(data Use () (x-tag (t TagLen)) (x-seal))`, a constructor over an erased variable | `call target not lowered: need` |
| P5 | `(=> (Tag (x-tag t128)) I64)`, a closed constructor index | `call target not lowered: need` |
| P6 | `(=> I64 (Tag t128))`, the concrete index in the codomain | `call target not lowered: mk` |
| R1 | `(-> (0 n I64) (=> (Vec (+ n 1)) I64))`, an application as index | `call target not lowered: useV` |
| R2 | `(=> (Lab "k") I64)` over `(data Lab ((s Str)) …)`, a string-literal index | `call target not lowered: useL` |
| S1 | `(-> (0 k Key) (=> (Tag k (x-tag t128)) I64))`, two indices, K36's shape | `call target not lowered: need` |
| Q7 | a record field `(tg (Tag 16))` over an `I64`-indexed `Tag` | `con: unknown data` |
| Q8 | `(Tag t64)` handed to P1's site | `load: type mismatch`. The kernel's refusal stands |
| Q9 | `(=> (type 0) I64)`, a kept universe domain | `the entry def does not lower: compile-main` |
| W2 | `(=> (Box Secret) I64)`, a porttype with no carrier as a type argument | `call target not lowered: useB` |
| T6 | a record field `(tg (Tag t128))`, a data-term index in a field | `load: data-group: unknown name t128`. It never loads |

**Census.** Over the compiler's own blob, 1,553 globals peel and **0 drop** at HEAD. This was measured by a scratch build that reports `peel-globals`' kept and dropped names. Over the 134 roots in `prog/samples/`, `tools/test/samples/` and `prog/` that have a `compile-main`, exactly one root drops a def at the peel for this cause: `e170_port_twin` drops `pe-pool-16` and `pe-use-16`, both over `(Pool 16384)` (`tools/test/samples/e170_port_twin.prog:67-71`). It also drops `pe-secret-out` and `send-revealed` for an unrelated cause: `Secret` is a porttype with no carrier, which is GAP-31's (`key-custody/KC17`). No phase names that root.

**Prior art.** Every surveyed indexed-type system erases a type index before code, and none gives it a runtime form. DML defines index erasure and finds no reason to keep the index at run time (`records/findings.md` FD-26 §6, DMLPOPL99:1903, :1816). ATS's indexed string erases to a bare pointer (ATSBASICS:523-525). Idris 2's quantity 0 is this tree's `(0 n I64)` (IDRISQTT:13). Java erases a parameterized type to its head, `|G<T1,…,Tn>| = |G|` (`.planning/sources/JLS4.txt:2233-2234`, pinned by FD-16). FD-64 finds that no surveyed erasure discipline lets erased data reach run-time code. The only open choice is the lowering-level spelling of an erased position, and §4 is that choice. No research is owed.

## 3. The delta

Subtract §2 and three pieces are missing:

1. **A classifier on a type constructor's arguments.** `term->ntalty-list` has one rule for a `t-tcon` argument: it must be a type with a carrier. An index argument is a value term and needs a second rule. Shard G already holds that rule for `(t-var i)` at `:70`. The other value forms (global, literal, constructor, application) have no arm.
2. **A reason at the peel.** `peel-def`'s four `none` arms carry nothing, and `peel-globals` drops the def with no record. So the only text reaching a person is the caller's `call target not lowered: <callee>`, and when the def is the entry, `the entry def does not lower: <name>`. Neither names a position. The channel that would carry the reason is built (E187's `dsk`). What is missing is a `SkReason` arm for a peel refusal and the code that fills it.
3. **An assertion.** No phase runs a def at a concrete index beside its generic twin, and none reads a peel refusal.

**Out of this row, measured:** T6, a record field naming a data-term index, fails at load (`data-group: unknown name t128`). Requirement 8 covers defs that load, so it does not reach T6. That failure belongs to the data-group loader (`lib/surface/parse.chiral:1319-1446`) and it is owed a roster row that this run cannot open (see §5, row 6). Q7, the `I64`-literal field, does load and is covered.

**Verdict:** a real delta. It is small: one arm-set in one function, one reason path, one gate.

## 4. The shapes

All four lowering shapes below were built in scratch over `055aa57` and taken through the build rule. Each converged at `C1 == C2`, and each `C2`, compiling HEAD's own blob, reproduced `bin/chirality-bin` byte for byte. So none of them changes what the compiler emits for itself.

### Shape A: name the three value forms
- **Form:** a `term->ntalty-targs` used only at the `t-tcon` arm. `t-global`, `t-lit-i` and `t-con` go to `nt-word`, and every other argument goes through `term->ntalty`, keeping its refusal. About 11 lines.
- **Costs:** measured. P1, P3, P4, P5 and P6 exit 4. Q7 exits 4. P2's output is unchanged. 133 of 134 roots emit identical bytes, and `e170_port_twin` differs at equal size, gaining `pe-pool-16` and `pe-use-16`.
- **Forbids:** R1, `(+ n 1)`, and R2, `"k"`, still drop, so the rule stays a list of term formers that grows with the next index form a caller writes. That is the same failure this row exists to remove.

### Shape B: every index position erases whatever fills it
- **Form:** the `t-tcon` arm becomes total. An argument that converts keeps its `NTalTy`, and one that does not becomes `nt-word`. `(t-tcon dn args)` can then never return `none`.
- **Costs:** about 11 lines. Every probe above that loads lowers, R1, R2 and S1 included.
- **Forbids:** any refusal at a type argument. W2 lowers: `(Box Secret)` lowers with `Secret` as a word. A type argument with no carrier is then silently given one, which bypasses the refusal that GAP-31 and `key-custody/KC17` exist to replace with a real `Secret` carrier. This is the identification [[decisions/decision-erased-word-level]] keeps out of `Core`, reached by a back door at the peel. Not wanted.

### Shape C: drop the type arguments, Java's `|G|`
- **Form:** `((t-tcon dn args) (some (nt-data dn nil)))`. This is JLS4:2233-2234's rule.
- **Costs:** 1 line. Every root's output is identical to Shape B's (134 of 134).
- **Forbids:** every type argument at the tal level, for every data type, `List I64` against `List Str` included. Because `targs=?` matches an empty list against anything (`check.chiral:90`), the tal checker loses that distinction everywhere and not only at indices. It also lowers W2, as Shape B does. A concrete-index def's `TalSig` reads `(tt-data "Tag" nil)` while its generic twin's reads `(tt-data "Tag" (tt-word))`, so the two forms of one def stop agreeing in shape. Not wanted.

### Shape D: classify by what the argument is, a type or a value
- **Form:** the `t-tcon` arm reads its arguments through `term->ntalty-targ`. An argument that is **type-shaped** (`t-primty`, `t-tcon`, `t-pi`, `t-type`, `t-refine`) goes through `term->ntalty` and keeps that function's refusal. Every other argument is a **value**, so it is an index, and it becomes `(nt-word)`, exactly as `(t-var i)` does at `:70`. `term->ntalty` itself, which still sees domains, codomains and fields, is unchanged. The scratch diff is 13 lines in one file.
- **Costs:** measured. P1, P3, P4, P5, P6, R1, R2 and S1 exit 4. Q7 exits 4. Q8 is still `load: type mismatch`. W2 is still refused. Q9 is still refused. 133 of 134 roots emit identical bytes, and `e170_port_twin` gains the two `Pool 16384` defs at equal size and exits 0 as before. The fixpoint is `D1 == D2`, and `D2` on HEAD's blob equals `bin/chirality-bin`. Self-compile time showed no difference beyond run-to-run noise (1.6 to 2.4 s over three runs each).
- **Forbids:** a value-shaped term standing for a type in an argument position. A type alias, `(def T (type 0) I64)`, would be such a term, and today it does not load (`load: type mismatch`, probe S2), so nothing that loads is forbidden. A concrete index and an erased variable get one spelling at the tal level, `tt-word`. That is the generic case's own spelling, so the concrete and generic forms of one def carry the same `TalSig` shape by construction. The kernel's refusal of a mismatched index (Q8) is what discriminates `t64` from `t128`, before lowering.

**What a concrete index lowers to.** Under D, an index is a `q=0` value, and Shard A gives it no runtime presence wherever it appears. It is not a parameter, so `ty-kept-doms` (`:160-163`) never sees it, and it leaves no field, no register and no instruction. What remains is a placeholder inside `tt-data`'s argument list, `tt-word`, which is what the generic case already writes. The alternative, deleting the position from the list, is Shape C applied to indices only. It would give the concrete and generic forms argument lists of different lengths under one `dn`.

### The refusal, one shape the tree settles

The channel is E187's, and its rule is stated at `lib/lowering/compile-all.chiral:36-41`: the symptom stays byte-identical, and the cause follows as a second clause. The shape is:

- `SkReason` (`skip-diag.chiral:15`) gains `(sk-peel (name Str) (why Str))`. `skwhy-name`, `skwhy-tag` and `skwhy-detail` gain an arm each. `blame-chain` treats it as a leaf, like `sk-extern` (`:100-105`), so that a record naming itself never walks. `defunc-lines` widens to print `sk-peel` records as `<name> does not lower: <why>`.
- `peel-globals` keeps the dropped def's reason. A `peel-why` beside `peel-def` runs only on a `none` and finds the first failing position, in the order `peel-def` tries them: the codomain, then kept domain *k* (counted from 1), then the body. It names the failing position and prints its type with `pp-term-doc`. When the codomain or a domain is a `t-tcon`, it names the failing argument *j* of `<dn>`. `peel-def`'s own type and its success path are unchanged, so the hot path pays nothing.
- `bridge-sig` appends those records to `dsk`. Its entry arm (`:351`) appends the same reason to `the entry def does not lower: <name>`.

Read on Q9 under this shape, the line becomes `the entry def does not lower: compile-main | keep does not lower: parameter 1: (type 0) has no runtime carrier`. W2's line keeps `… call target not lowered: useB` and adds `| useB does not lower: parameter 1: argument 1 of Box: Secret has no runtime carrier`.

## 5. The call

- **Chosen:** Shape D, with the refusal as stated. D is the only measured shape that lowers every index form that loads (P1, P3 to P6, R1, R2, S1, Q7) and still refuses a type argument with no carrier (W2). That matches requirement 8 in both halves: the def lowers, or the refusal names why. D also extends Shard G's existing rule at `:70` instead of adding a list.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | What a concrete index lowers to | RESOLVED | nothing at run time, and `nt-word` as its placeholder in `nt-data`'s list, the spelling `(t-var i)` already has at `compile-front.chiral:70`. [[banks/erasure]] Shards A and G; [[decisions/decision-erased-word-level]] keeps the word at the lowering level, which D does; FD-26 §6 (DML, ATS, Idris 2 erase the index); FD-64 |
| 2 | How a constructor over an erased variable reads | RESOLVED | as a value term, so as an index. `(x-tag t)` and `(x-tag t128)` are both `nt-word` (P4, P5). Its inner variable needs no reading, because the whole argument is erased |
| 3 | B or C's wider erasure against D | RESOLVED | B and C lower W2 by giving `Secret` a word, which preempts GAP-31's own carrier (`key-custody/KC17`, ruled into that row at `records/author-calls.md:708`). C also blanks every type argument (`check.chiral:90`). [[decisions/decision-erased-word-level]] reason 1 |
| 4 | The refusal's channel and wording | RESOLVED | E187's `dsk`, with the symptom unchanged and the cause appended (`compile-all.chiral:36-44`). Goal condition 2 asks for the judgment carried as a value (`docs/goals/enforcement.md:40-43`), and `sk-peel` is a constructor, not text. Turning the `extern does not lower:` prefix on a callee failure into a typed arm is `lowering-and-emit/LE7`'s ("the expression-level reason typed"), and this row leaves it alone |
| 5 | Whether one design covers `LE35` as well | RESOLVED: **the refusal yes, the lowering no** | LE35's site, `term->ncore`'s `t-app` arm (`compile-front.chiral:116-134`), reads erased positions off a global's or prim's `em` entry. A local's type is not in `em`, so its fix threads a typing context into `term->ncore`. That is a different site and a different shape, and neither row's lowering constrains the other's, so they mint apart. Both fail through the same `peel-def` `none`, and requirement 8 asks one refusal to name "the type position or the application". `peel-why`'s body arm names the first `term->ncore` failure, LE35's application included, so this element builds the refusal for both and LE35's design inherits it. A note for LE35's design: its "refused with the application named" is met by this element's body arm |
| 6 | A record field naming a data-term index (T6, `data-group: unknown name t128`) | **OWED, outside this row** | it fails at load, so requirement 8 ("every def that loads") does not reach it. Its home is the data-group loader (`lib/surface/parse.chiral:1319-1446`), most plausibly a [[arcs/checker-core-arc]] row. GAP-29's `measured` line and `docs/arcs/parts/crypto-primitives-K27.md` Q7 both name it. This run's write surface is one artifact, so it opens no row there. K27's `Frame` record waits on that row, not on this one |
| 7 | A value-shaped term standing for a type in an index position | RESOLVED | none loads today (probe S2, `load: type mismatch`). If aliases ever load, D sends one to `nt-word`, which is the right representation for any data argument, so the risk is checker precision and not runtime safety. That future row would re-read D |

**NEEDS-AUTHOR: none.** Every question above derives from a settled document or a measurement. Row 6 is an owed home, not a decision. It stays with the parent session to open. `status: draft`.

## 6. The mint packet

- **Elements:** one. The classifier and the refusal constrain each other: D's classifier is what decides which positions still refuse, so the refusal's position-naming is written against D's arms. Their gate is one assertion, a def at each index form beside its generic twin plus a def that still refuses. `LE35` mints separately (§5 row 5).
- **Band:** `UNASSIGNED`. The arc holds no reserved block (`docs/arcs/lowering-and-emit-arc.md`, "reserved element block: **none**"). Take the next free number.
- **Catalog row** (the 5-column form `docs/elements/catalog.md:652` uses):
  `| E<NN> | **Lowering at a concrete type index, and the peel's refusal named.** A t-tcon argument that is a value (a global, a literal, a constructor, an application) is an erased index and peels to nt-word, as (t-var i) does; a type-shaped argument keeps term->ntalty's refusal. A def the peel still drops records sk-peel naming the def, the position (codomain, parameter k, argument j of a data type, or the body's first failing application) and the type, appended after the unchanged symptom through E187's dsk | Design. lib/lowering/compile-front.chiral term->ntalty's t-tcon arm, peel-globals, bridge-sig; lib/lowering/skip-diag.chiral | `lowering-and-emit/LE34`, requirement 8; GAP-29; index erasure, DML (DMLPOPL99:1903) via FD-26 | SH |`
- **Ledger row** (CG section, `docs/elements/ledger.md:131`'s columns):
  `| E<NN> | compile-front | design | **Concrete index lowers; peel refusal named.** Value-shaped t-tcon arguments peel to nt-word; sk-peel names def, position and type through dsk. Check: BUILD RULE C1 == C2, then the suite and the new phase | lowering-and-emit/LE34, GAP-29, E187 | SH |`
- **Size:**
  - `lib/lowering/compile-front.chiral`: the classifier, 13 lines (the measured scratch diff). `peel-why` and its position walk, about 45. `peel-globals` and `bridge-sig` carrying records, about 10.
  - `lib/lowering/skip-diag.chiral`: one arm plus three accessor arms, the leaf case, and the widened cause printer, about 12.
  - `lib/typing/diag.chiral`: none, since it reads through the accessors.
  - A new phase script beside `tools/test/defunc-blame.sh` (397 lines), about 150 lines, with nine fixture roots of about 6 lines each: P1 to P6, R1, S1 as exit-4 rows; P2 as the generic control; Q9 and W2 as refusal rows that grep the named position; and one mutant per arm (the classifier reverted to `term->ntalty-list`, and the `sk-peel` arm dropped from the printer), each run red. One `run_phase` line.
  - **About 230 to 280 lines across 4 files plus fixtures.** The basis is the measured 13-line classifier and the sizes of E187's `dsk` path and Phase 27.
  - **Build rule:** the compiler's own blob peels 1,553 of 1,553 globals, so no new arm fires on it. The classifier half is measured to converge at `C1 == C2`, with `C2` on HEAD's blob equal to `bin/chirality-bin`. The refusal half adds code the compiler never takes on itself, so the expected first agreement is also `C1 == C2` (`docs/definitions/working-discipline.md:35-41`). Then the suite on `C2` before promotion. `e170_port_twin`'s ELF moves (two defs gain labels); no phase names it.
- **Consumers unblocked, by probe:** `E212`'s strict sites at `(Tag t128)` (P1); `crypto-primitives/K36`'s two indices (S1); `crypto-primitives/K19` row 9's `x-seal` over `(x-tag t)` and `(x-tag t128)` (P4, P5); a concrete round count under `records/author-calls.md:671` (a) (P1's form). K27's record field at a data-term index is **not** unblocked (§5 row 6).
- **Next stage:** `pipeline-audit` on this design. The row is not `direct`, because four shapes were open and §5 chose one, so after the mint it goes to `design-to-spec`.
- **Related:** [[arcs/lowering-and-emit-arc]] `LE35`, `LE7`, `LE30`; [[banks/erasure]]; [[decisions/decision-erased-word-level]]; [[records/lenses/gaps]] GAP-29, GAP-31; [[records/lowering-and-emit]] LE-05; `docs/arcs/parts/crypto-primitives-K27.md`.

Every `E#` named here is already minted: `E187`, `E212`, `E214`. The owed record-field row is named, not opened.
