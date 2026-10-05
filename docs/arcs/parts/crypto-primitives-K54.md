---
row: crypto-primitives/K54
arc: crypto-primitives
title: the constant-time primitive, built last in this arc. Three mechanisms the tree already names: removal by form, as the permutation's named lanes have no index and no branch (`.planning/CRYPTO-MODEL.md:230-247`); the secrecy label with non-interference as a proof over the assembly (`docs/definitions/open-edges.md:60-78`; `records/author-calls.md:626`, expansion 4); and the check at the typed-assembly floor (`docs/definitions/bug-classes.md:315`). `E60` and `native-protocol/N5` each hold half of it today. **Waits on** the declassification research (queue row `CW18`), the grade decision (queue row `GS2`) for the label's carrier, and every kernel of this arc, which it is read against when it lands. **Until it lands** each site that compares or selects on a secret is a named limit: the tag check, the last step of the built Poly1305 (`lib/crypto/poly1305.chiral:108-131`), Shamir's field arithmetic. What sealed memory adds is the sealing layer's and sits with `records/author-calls.md:662` (`records/findings.md` FD-88) ⚑ **2026-10-04, CP-34.** Two of the named sites moved. Shamir's field arithmetic is no limit: E220 takes the masked multiply, which has no branch on data, and its inverse branches only on the public exponent 254, so no `LIM` row is owed (`docs/elements/specs/E220-shamir-over-gf-256-held-SPEC.md:25-26`, `:48-53`, `:95`, `:387-388`). Poly1305's select is `lib/crypto/poly1305.chiral:130-133`, `:108-110` its comment, and LIM-29 (`records/lenses/limits.md:397`) records it
kind: tool
origin: new
req: 9
status: blocked
updated: 2026-10-04
---

# crypto-primitives/K54: the constant-time primitive, built last in this arc. Three mechanisms the tree already names: removal by form, as the permutation's named lanes have no index and no branch (`.planning/CRYPTO-MODEL.md:230-247`); the secrecy label with non-interference as a proof over the assembly (`docs/definitions/open-edges.md:60-78`; `records/author-calls.md:626`, expansion 4); and the check at the typed-assembly floor (`docs/definitions/bug-classes.md:315`). `E60` and `native-protocol/N5` each hold half of it today. **Waits on** the declassification research (queue row `CW18`), the grade decision (queue row `GS2`) for the label's carrier, and every kernel of this arc, which it is read against when it lands. **Until it lands** each site that compares or selects on a secret is a named limit: the tag check, the last step of the built Poly1305 (`lib/crypto/poly1305.chiral:108-131`), Shamir's field arithmetic. What sealed memory adds is the sealing layer's and sits with `records/author-calls.md:662` (`records/findings.md` FD-88) ⚑ **2026-10-04, CP-34.** Two of the named sites moved. Shamir's field arithmetic is no limit: E220 takes the masked multiply, which has no branch on data, and its inverse branches only on the public exponent 254, so no `LIM` row is owed (`docs/elements/specs/E220-shamir-over-gf-256-held-SPEC.md:25-26`, `:48-53`, `:95`, `:387-388`). Poly1305's select is `lib/crypto/poly1305.chiral:130-133`, `:108-110` its comment, and LIM-29 (`records/lenses/limits.md:397`) records it

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a secret value never decides a branch, a memory index or the
  operand of a variable-time instruction in this arc's crypto code, and a
  mechanical check refuses code that lets one do so. The check runs as a
  native gate. An inserted secret branch turns it red. Each deliberate release
  of a secret-derived value is named where it happens.
- **Serves:** requirement 9 of [[arcs/crypto-primitives-arc]] (`docs/arcs/crypto-primitives-arc.md:1159-1176`),
  "Every guarantee a primitive gives is stated in its signature, and its
  minimum is set by a profile", whose by-profile clause names "constant time on
  secret values" first among the minimums (`:1168-1169`). The roster cell
  lists 9 as its only requirement (`:1205`).
- **Goal:** [[goals/own-web]], condition 4, "The primitives. Every layer's
  crypto is chirality's own" (the arc's goal line). `docs/decisions/decision-full-enforcement.md:60`
  files constant time under this goal and moves it off the build-deferred track
  (`:63-69`).

## 2. What the tree holds

Measured 2026-10-04. Probes ran through `bin/chirality run` and `compile` on
scratch files outside the tree. Every `lib/` read was taken at HEAD on the
same day.

- **Bank:** none of the twelve banks holds constant time as a concept.
  `docs/banks/evidence-and-split.md:135` names it as a gap, *"constant-time,
  E44/E59/E60, "nearly vapor in code""*. The concept splits into four
  shards, each with a home, so the run builds no new bank:
  - the observer model, which is published, pinned and read (FD-88, FD-92);
  - the source form in which crypto is written (`lib/crypto/`);
  - the lowering, which decides what a source construct becomes in machine
    code (`lib/lowering/`);
  - the label carrier, which is unbuilt (GS2, `records/author-calls.md:626`
    expansion 4).

  The table below maps them.

| what exists | where | rung | reached by |
|---|---|---|---|
| the observer model: path, then address, then operand (ct-verif's order) | `records/findings.md` FD-88 §1 (`:3486`), AUCTVERIF:46-53 | pinned research | this design |
| declassification: no single rule covers a tag bit, a ciphertext and a length. Delimited release covers the bit and the length, and ciphertext is released by fiat in FaCT and Jasmin | FD-92 (`records/findings.md:3560`, §1, §2, §4) | pinned research. Put to the author with no call recorded (`.planning/DISPATCH-QUEUE.md:662`) | this design, §5 Q2 |
| removal by form: the permutation as named lanes with no index and no branch | `.planning/CRYPTO-MODEL.md:233-247` | DESIGNED. Only E205 step 1 is built | `K2`/E205 |
| `lib/crypto/keccak-p.chiral`: `rho-walk` `:27`, `rho-off` `:33`, `rc-step` `:47` and `rc-walk` `:53` each branch, on a lane coordinate, a step count or an LFSR bit of a public constant | `lib/crypto/keccak-p.chiral:25-61` | IMPLEMENTED | E205 gate (shell, `tools/test/keccak-p.sh`) |
| ChaCha20. The round function has no branch on data: `qround` `:50-56` is add, xor and rotate-by-literal. Its `case`s are on a one-constructor product (`St`, `Q4`; `:61-70`, `:103-115`), on a round count (`:78`), or on a position against a length (`cc-at` `:33-34`, `cx-run` `:144-146`, `cx-blocks` `:155`). Every `unpack-u32` offset is a literal (`:93-98`) | `lib/crypto/chacha.chiral` | IMPLEMENTED, gated by RFC vectors in shell (phase 31) | `poly1305`, `aead-*` |
| Poly1305 **f-final's select**: `(case (<i g4 67108864) ...)`, a branch on a value derived from key and message | `lib/crypto/poly1305.chiral:130-133`. The comment at `:107-110` defers it to N5 | IMPLEMENTED, **not constant time**. LIM-29 (`records/lenses/limits.md:397`) | `poly1305-mac` `:185` |
| Poly1305's other branches are on public values: a position against a length (`pl-at` `:29-30`, `pl-loop` `:154-156`, `te-fold` `:225`, `aead-open` `:236`), a length mod a literal (`pad16` `:196-197`), or a one-constructor product (`F`, `:75-86`, `:113`, `:169`). `te-fold` folds all 16 bytes and leaves only `(=i acc 0)` at the end (`:221-227`) | `lib/crypto/poly1305.chiral` | IMPLEMENTED | — |
| **the one deliberate release**: `aead-open` branches on `tag-eq`'s bit (`:242-245`), which is the tag-check release FD-92 §4 names | `lib/crypto/poly1305.chiral:242` | IMPLEMENTED, unnamed as a release | — |
| Shamir's multiply is masked, and its inverse branches only on the public exponent 254 | `docs/elements/specs/E220-shamir-over-gf-256-held-SPEC.md:25-26`, `:48-53`, `:95` | SPEC. No module (`lib/crypto/` holds three files) | E220 |
| **the lowering keeps every source `case` as a jump.** A comparison consumed by a `case` emits `cmp` + `jcc` with no `setcc` (`lib/lowering/x64/mach.chiral:1175-1179`). The only `cmov`s are inside `x-div-fix`/`x-mod-fix` (`:212-250`). `and`, `or` and `if` are `case` (`lib/prelude/prelude.chiral:169-177`). The `Op` set has no select (`lib/prelude/prelude.chiral:36-39`) | `lib/lowering/x64/mach.chiral`, `lib/prelude/prelude.chiral` | IMPLEMENTED | every compile |
| **probe S1, the select both ways.** `sel-br`, f-final's branch shape, against `sel-mk` = `(bxor g (band (sar (- g4 P26) 63) (bxor e g)))`, over 400,000 `g4` values spanning 2^26 ± 200,000: **0 mismatches** (exit 0; the same program with `+ 3` exits 3, so the exit code carries the count). Each was compiled alone and disassembled (no symbols, located by the one differing `call` target). `sel-br`'s body is `cmp %rcx,%rax; jge; …; jl` with three `ret` paths. `sel-mk`'s is `sub; sar $0x3f; xor; and; xor` and one `ret`, with no jump | scratch probe, 2026-10-04 | measured | — |
| **probe S2, a case on a one-constructor product.** `(case p ((f2 a b) ...))` emits `mov (%rax),%rax; cmp $0x0,%rax; jne`. The branch reads the constructor tag, which a one-constructor type fixes, so it always takes one direction | scratch probe, 2026-10-04 | measured | — |
| **division branches on its divisor.** `x-div-guarded` and `x-mod-guarded` trap on 0 and take *"a branch"* on −1 (`lib/lowering/x64/mach.chiral:166-176`), and `idiv` is a variable-time instruction | `lib/lowering/x64/mach.chiral:166-176`, `:367-369` | IMPLEMENTED | `/`, `%` with a non-literal divisor. `:973-975` takes the immediate form |
| the typed-assembly IR a floor checker would read: `ti-tcase` (a branch on a slot), `ti-bget` (an index slot), and `ti-prim` with an `Op` | `lib/lowering/tal/ir.chiral:19-49` | IMPLEMENTED | `lib/lowering/tal/check.chiral` (E18), which checks types and no flow |
| E59 taint and E60 constant time, both `OT`. E60 is *"preserve-check's first customer"*, and the CRY note says *"extends E59 + E60 … does not mint a new element"* | `docs/elements/ledger.md:248-249`, `:258-261`, `:361`; `docs/elements/catalog.md:201-202` | DESIGNED, zero code | nothing |
| `native-protocol/N5`, *"a secret-dependent branch or index is refused mechanically. not started"* | `docs/arcs/native-protocol-arc.md:64` | open, unminted | nothing |
| the label carrier: a secrecy label on `Bits n` after GS2 | `records/author-calls.md:626` expansion 4; `.planning/DISPATCH-QUEUE.md:555` (CI3), `:444` (GS2) | unbuilt. `Bits n` waits on its own row | — |
| `Secret`, an opaque linear porttype with one exit, `secret-reveal`. It notes that once revealed, *"the Bytes are ordinary and untracked"* | `lib/capability/secret.chiral:1-40` | IMPLEMENTED, does not lower (GAP-31) | custody |
| the judge's precedent, E219: a native reader over each resolved blob, split at `end-module`, that reads crypto modules as text and imports none of them | `docs/elements/specs/E219-user-naming-refusal-no-crypto-SPEC.md:98-113`. P5 is 240 lines (`:109`) | SPEC | waits on E208 (`docs/elements/ledger.md:479`, `design`) |
| the rulings a gate stands under: no gate in shell (`records/author-calls.md:546`); a judge is raw `.chiral` plus imported `.port` (`:698`); a judge does not import what it judges (`docs/arcs/parts/enforcement-N10.md:222`) | as cited | ruled | — |
| the designs that defer constant time here: K56's gate holds the masked select green as a control (`docs/arcs/parts/crypto-primitives-K56.md:113`, Q8 `:297`). K57 reads ChaCha20 as constant time by form (`docs/arcs/crypto-primitives-arc.md:1222`). K58's tag check is `te-fold`, which this row checks (`:1223`) | as cited | designed | — |

**Prior art, from pins.**
- *ct-verif* (Almeida et al., USENIX Security 2016) verifies at LLVM after
  optimisation, because source shows little (AUCTVERIF:106-107, `:170-174`). It
  takes `public_in`/`public_out` annotations (AUCTVERIF:726-732) and restricts
  release to the final state (`:574-577`).
- *ctgrind* is *"neither sound nor complete"* (AUCTVERIF:1582-1585). It is
  known here only through that line.
- *FaCT* is a typed DSL that transforms secret branches into selects, and it
  checks its output empirically with *dudect* (DCFACT:1157-1161). Its selection
  recipe is `constant_time_select_8(mask, a, b)` (DCFACT:158, `:178`).
- *Jasmin*'s checker requires branch conditions and addresses to be public, has
  an optional DOIT rule on variable-time operands (DCJASMINCT:255-262), and has
  a `declassify` operator (`:212-217`).
- Speculation defeats classical constant time (CSSPECCT:86-87).

Queries that matched nothing in `.planning/sources/`: `BINSEC` (no pin), `ctgrind` and `dudect` as their own
sources (each appears only inside AUCTVERIF, DCFACT or CSCIPHLEAK).

## 3. The delta

Subtract §2 and four things are missing:

1. **No check exists.** Nothing in `lib/` or `tools/` follows a secret to a
   branch, an index or a divisor. E59 and E60 hold zero code. The kernels are
   constant time where they are only because they were written that way and
   read that way, and nothing refuses an edit that breaks it.
2. **No statement of which values are secret.** The label carrier waits on GS2,
   `Bits n` and CI3. `Secret` stops tracking at `secret-reveal`, and every
   crypto entry point takes plain `Bytes` (`lib/crypto/poly1305.chiral:183`,
   `:213`, `:234`).
3. **No named release.** `aead-open :242` releases the tag bit with nothing
   marking it as a release. FD-92 leaves the ciphertext's release without any
   published rule. The author has made no call on FD-92.
4. **One live violation.** The f-final select at `:130-133` survives into
   machine code as `jge`/`jl`: probe S1 measures the same shape. No optimiser
   pass turns it into a `cmov`, so the source form *is* the machine form, and
   the masked form that replaces it is measured equal and jump-free.

The delta does **not** include a second emitter, a constant-time instruction
set, or a select `Op`. S1 shows that today's `Op` set spells a jump-free select
(`sar`, `band`, `bxor`). Removal by form needs no new primitive below the
source.

**Verdict:** a real delta. The check, the secret declaration, the named
releases, and the one site that must change before the check runs green.

## 4. The shapes

### Shape A: a taint judge over the crypto modules' source
- **Form:**
  - **Sources and reading.** A native judge on E208's floor reads every
    resolved blob that holds a `crypto/*` extent, reusing E219's reader, and
    imports no crypto module. Its sources are a **declaration table** in the
    judge: each exported crypto def's secret parameters, by module, def and
    position.
  - **Propagation.** Taint flows through `let`, application (across defs, to a
    fixpoint), constructor fields and `case` binders.
  - **Sinks.** Three, in ct-verif's order:
    - (1) the scrutinee of any `case`/`cond` over a type with more than one
      constructor, `Bool` included, since `and`/`or`/`if` are `case`;
    - (2) the index of `bget`/`bslice`/`unpack-u32`;
    - (3) either operand of `/` and `%` whose divisor is not a literal, Jasmin's
      DOIT rule, which the emitter's divisor branch forces.
  - **Public by type.** A `case` on a one-constructor product is no sink
    (probe S2). `blen` of a value is public, the length release of FD-92 §4.
  - **Releases.** Each release is a named entry in the table (def, line,
    kind). A tainted sink not on it is refused, naming module, def, line and
    the source path.
  - **Completeness.** An exported crypto def missing from the table is refused,
    so a new kernel cannot go unchecked.
  - **The emit row.** One gate row compiles the masked fixtures and finds no
    conditional jump in their bodies. That is the part of E60's
    "CT through codegen" this tree can measure today, since S1 shows the source
    form is the machine form.
- **Costs:**
  - Roughly 450 to 650 lines of judge and fixtures, on E208 and E219's reader.
  - The table is hand-written and duplicates what a label would carry. It sits
    beside the code, not in the signature, so requirement 9's "stated in its
    signature" holds only for the table.
  - Source-level only. An emitter change that adds a branch is caught by the
    emit row alone, and only on the fixtures.
  - It waits on f-final's rewrite to go green.
- **Forbids:** a secret branch, index or divisor anywhere in `crypto/*`, and an
  unannotated release. It does not see speculation (CSSPECCT:86-87) or the
  sealed-memory leak (FD-88). Both stay named limits, and that is wanted, since
  no published constant-time rule covers them (FD-88 heading).

### Shape B: the secrecy label as a grade, refused by the kernel
- **Form:** secret values carry `H` on `Bits n` (`records/author-calls.md:626`
  expansion 4). The checker refuses a `case` on an `H` scrutinee, an `H` index
  and an `H` divisor, at every compile. Release is a typed `declassify` that
  lowers the grade. This is FaCT's and Jasmin's model.
- **Costs:**
  - It waits on GS2, `Bits n` (CI3), the carrier for a grade on data, and the
    lowering of indexed types (GAP-29).
  - None of that is built, and two of those rows wait on the author.
  - Every crypto signature changes.
  - It gives requirement 9's per-type minimum directly: two wire types with
    different minimums are two types (`:1170-1176`).
- **Forbids:** what A forbids, at compile time in every program and not only in
  `crypto/*`. It also forbids writing it before the grade lands.

### Shape C: taint over the typed-assembly IR (E60's catalogued form)
- **Form:** the same taint rule run over `TIFn` after lowering, with
  `ti-tcase.src`, `ti-bget.idx` and the divisor of a `ti-prim` `op-div`/`op-mod`
  as sinks (`lib/lowering/tal/ir.chiral:19-49`). Sources are named per function
  and parameter slot. This is ct-verif's lesson, check after the compiler
  (AUCTVERIF:170-174).
- **Costs:**
  - The judge must run the front end and lowering, which puts the compiler's
    closure inside the judge. E208's C2 bounds that intersection for the
    registration judge (E219 SPEC `:137-141`).
  - Refusals name slots and outlined labels, not source lines.
  - The emitter's own branches (the div guard, `mach.chiral:166-176`) are
    below TAL, so it sees no more than A plus A's emit row.
- **Forbids:** what A forbids, after lowering. It also catches a lowering pass
  that turns branch-free source into a branch, which A sees only on fixtures.

### Shape D: a measured test (dudect-style)
- **Form:** time each kernel over two input classes and refuse on a
  statistically distinguishable difference. FaCT uses this as a second check
  (DCFACT:1157-1161).
- **Costs:**
  - Noise, and machine dependence.
  - A verdict that is a p-value: a mutant inserting a branch whose two arms
    cost the same is not convicted.
  - Its source, dudect, is unpinned.
- **Forbids:** nothing by construction. It cannot meet the gate rule that a
  named mutant must go red every run.

**The tree does not settle it.** B is the form the tree's doctrine names
(`docs/definitions/open-edges.md:60-78`). A is what can run before GS2. C is
E60's catalogued form. D is outside the gate discipline.

## 5. The call

- **Chosen (proposed, for the author):** **Shape A now, written so Shape B
  replaces its table and nothing else.**
  - A is the only shape that can refuse an inserted secret branch before
    GS2, `Bits n` and GAP-29 land. `records/author-calls.md:660` makes constant
    time a primitive to develop now, not a deferred one.
  - The emitter keeps a source `case` as a jump and introduces no branch the
    source lacks outside division (§2), so a source-level rule plus the emit
    row covers what C would add today.
  - When the label lands, the judge's sources come from signatures and its
    release list from typed `declassify` sites. The sinks, mutants and fixtures
    stay.
  - D is not taken as a gate.
  - The choice between A-now and B-only is the author's, Q1, so the status is
    `blocked`.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Is constant time built now as a source-level judge with a declared table of secret parameters (Shape A), which Shape B's label later replaces, or does `K54` wait for the secrecy label (GS2, `Bits n`) and land only as a kernel-checked grade? | **NEEDS-AUTHOR** | `:660` says *"a primitive we have to develop"* and `:672` puts it last in the arc. Neither says whether a gate without the label meets it. A holds requirement 9's minimum tree-wide and per-type only once B lands |
| 2 | Which releases does the judge admit? The tag-check bit (`aead-open :242`) and lengths under delimited release, as FD-92 §4 reads them, and the ciphertext by declaration as FaCT and Jasmin do, which no published policy guarantees? | **NEEDS-AUTHOR** | FD-92 (`records/findings.md:3560`). Put to the author with no call (`.planning/DISPATCH-QUEUE.md:662`). The design's lean is all three, each a named table entry |
| 3 | Is this row a new element, or does it rescope `E60` (re-tracked `OT` → `SH`) with `native-protocol/N5` closed into it? | **NEEDS-AUTHOR** | `docs/elements/ledger.md:258-261` says crypto secret-independence *"does not mint a new element"* and extends E59 + E60. `docs/decisions/decision-full-enforcement.md:60-63` moved constant time off the deferred track. A track change is the author's (`docs/elements/catalog.md:54-58`). Lean: rescope E60 |
| 4 | Is a divisor a sink? | RESOLVED | the emitter branches on the divisor (`lib/lowering/x64/mach.chiral:166-176`). A literal divisor takes the immediate form (`:973-975`) and is no sink |
| 5 | Is a `case` on a one-constructor product a sink? | RESOLVED | probe S2: the branch reads a tag the type fixes. Not a sink |
| 6 | Who rewrites f-final's select, and when does the judge register? | DEFERRED(`crypto-primitives/K56`) | K56 holds the masked rewrite green under its gate (`docs/arcs/parts/crypto-primitives-K56.md:113`, Q8 `:297`). Build ownership stays N1's. Until it lands, f-final `:130` is the judge's live positive control and LIM-29 stands |
| 7 | Is the judge's sole dependency E208's floor? | DEFERRED(`E208`) | `records/author-calls.md:546`: no gate in shell. Ledger `:479`, `design` |
| 8 | Speculation (CSSPECCT:86-87) and the sealed-memory leak (FD-88) | DEFERRED(`records/author-calls.md:662`) for sealing. Speculation has no row | outside every published constant-time rule (FD-88 heading). A `LIM` row naming speculation is owed by the SPEC run, which may write one |
| 9 | The emit row: x64 bytes located by difference, as S1 did, or the listing target (`lib/lowering/listing/mach.chiral`)? | handed to the SPEC | the binary carries no symbols (S1). Whether the listing target is reachable from a judge is unmeasured |
| 10 | The duplex `K19` and the sponge `K4` are unbuilt | DEFERRED(`crypto-primitives/K19`, `K4`) | each is read against the judge when built, by its table entry (`:672`'s reading) |

## 6. The mint packet

- **Elements:** one. The judge, its declaration table, its release list, its
  fixtures and the emit row constrain each other: the table names what the
  sinks read, and the fixtures convict the rules. If Q3 rules the rescope, the
  mint step rewrites E60's rows instead of minting, and `native-protocol/N5`
  closes into it.
- **Band:** `UNASSIGNED`. The arc holds no block (arc header), so the next free
  number tree-wide.
- **Catalog row:**
  `| E<NN> | **Constant time over the crypto modules: a native judge follows each declared secret parameter through let, call, field and case binder, and refuses it at a multi-constructor case, a byte index or a non-literal divisor; releases are named table entries; an exported crypto def outside the table is refused; masked fixtures compile with no conditional jump** | tool | ct-verif (AUCTVERIF:46-53, :574-577); Jasmin CT checker (DCJASMINCT:212-217, :255-262); FaCT (DCFACT:158, :178) | PAPER | The source form is the machine form (mach.chiral:1175-1179, probe S1), so a source rule plus an emit row holds today; the label (GS2) later replaces the table. Live positive: poly1305 f-final :130 (LIM-29) until K56's rewrite | SH |`
- **Ledger row:**
  `| E<NN> | secret-indep | design | the taint judge over crypto/* on E208's floor: declaration table, three sinks, named releases, table completeness, emit row over masked fixtures | E208, E219, K56 | SH |`
- **Gate rows the SPEC inherits.** Each mutant must go red, and each control
  stays green.
  - **Mutants:**
    - M1: a `case` on `(<i k 5)` over a secret parameter;
    - M2: `bget` at a secret index;
    - M3: `%` by a secret divisor;
    - M4: taint carried through a helper call and through an `f5` field into a
      `case`;
    - M5: a release at a line not on the list;
    - M6: an exported crypto def missing from the table;
    - M7: the emit row given f-final's branching select.
  - **Judge mutants:**
    - the `case` sink removed, which M1 convicts;
    - interprocedural flow cut, which M4 convicts;
    - completeness dropped, which M6 convicts.
  - **Controls:**
    - the masked select;
    - a one-constructor `case`;
    - `cc-at`'s position branch;
    - `keccak-p.chiral` whole, with no secret parameter.
  - **Live row:**
    - Today the judge should refuse exactly f-final `:130` and admit
      `aead-open :242` as the tag release. That count comes from reading the
      three modules (§2), not from running the judge.
- **Size:** about 12 to 15 files and 600 to 850 lines:
  - the judge, 300 to 450 lines, on E219's 240-line reader, census and word
    list (E219 SPEC `:109`) plus a fixpoint taint pass;
  - the table, one line per top-level def: 49 in the three modules
    (`grep -c '^(def '`, 2026-10-04: `chacha` 20, `poly1305` 23,
    `keccak-p` 6), most of them with no secret parameter;
  - about 10 fixtures and the phase registration, 150 to 250 lines.
  - The f-final rewrite is K56's and is 5 to 10 lines (S1's form).
  - The basis is E219's measured reader. The taint pass and the fixtures are
    estimated and not measured. §4's 450 to 650 lines counts the judge and the
    fixtures without the table.
- **Related:** [[arcs/crypto-primitives-arc]], [[records/author-calls]] `:660`,
  `:672`, `:546`, `:698`. [[records/findings]] FD-88, FD-92.
  `docs/arcs/parts/crypto-primitives-K56.md`. LIM-29.

E208 and E219 are minted (`docs/elements/ledger.md:479`, E219's row). E60 and
E59 are minted. No unminted `E#` is named.

**Research owed:** pin dudect itself (Reparaz, Balasch and Verbauwhede, 2017,
from memory) and ctgrind's own source, so neither is cited second-hand. Find or
report absent a BINSEC constant-time paper. Find a published statement of
which x86-64 integer instructions run in data-independent time
(`imul`, `shl`/`shr` by register), which the DOIT sink list rests on. These are
unpinned.
