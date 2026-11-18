---
row: checker-core/CK63
arc: checker-core
title: `erased-allow` and its two sibling rules in `lib/typing/effects.chiral` (`:39` onward) restate what the kernel already enforces at an erased seat (`seat-at` puts the empty row there, E39 built), and nothing calls them (`docs/banks/erasure.md` shard B, audited 2026-11-18). This row calls them where a second witness is wanted, with a mutant that splits them from the kernel, or removes them on PRINCIPLES §6. **Blocking condition**: none
kind: law
origin: new
req: 1, 4
status: draft
updated: 2026-11-18
---

# checker-core/CK63: `erased-allow` and its two sibling rules in `lib/typing/effects.chiral` (`:39` onward) restate what the kernel already enforces at an erased seat (`seat-at` puts the empty row there, E39 built), and nothing calls them (`docs/banks/erasure.md` shard B, audited 2026-11-18). This row calls them where a second witness is wanted, with a mutant that splits them from the kernel, or removes them on PRINCIPLES §6. **Blocking condition**: none

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** each of the three membrane rules in `lib/typing/effects.chiral`
  either constrains something that runs, as a second witness a run mutant
  separates from the kernel, or is gone from the tree, and every doc that names
  it says which.
- **Serves:** requirement 1 of [[arcs/checker-core-arc]], "Every refusal a rule
  of this arc can produce is read by an assertion" (`docs/arcs/checker-core-arc.md:142`):
  today three rules produce refusals nothing reads. Second, requirement 4, "no
  declared sum is declared twice" (`:161-162`): `effects.chiral:32` declares
  `Qtt` with the constructors of the kernel's `Qty` (`lib/typing/qtt.chiral:14`).
- **Goal:** [[goals/self-hosting]], condition 4, through requirement 1
  (`docs/arcs/checker-core-arc.md:11-19`).

## 2. What the tree holds

Measured 2026-11-18 at `d68e5c20`. Re-measured at the design audit, `99e85bf1`,
under `tools/contain/contain.sh -m 1024 -t 900` in a scratch copy of `lib/`,
`prog/` and `bin/`: the resolved compiler blob is 1,082,479 bytes (ten commits
moved it from 1,082,528), still one `def seat-at` and none of the removed names;
the four importers check OK before and after the cut; the kernel-beside-effects
probe turns from `load: q1 checked against a different data type` to OK; the blob
is byte-identical across the cut.

- **Bank:** [[banks/erasure]] shard B, erased-position purity
  (`docs/banks/erasure.md:79`): `seat-at` carries the rule over the row since
  E171 then E39, and `erased-allow` is "written and unreached". The bank's open
  item 5 (`:246-251`) reads "no element owns calling it or removing it"; this row
  is that owner. [[banks/effect-and-alarm]] Shard 2 (`docs/banks/effect-and-alarm.md:122-150`)
  holds all three rules as the membrane seams and measures them uncalled.
  [[banks/capability]] Shard H rests its prerequisite on `erased-allow`
  (`docs/banks/capability.md:294-299`, `:505-509`). [[banks/port]] names the three
  as the refusing seams (`docs/banks/port.md:158-161`).

**The three rules and their kernel twins.**

| what exists | where | rung | reached by |
|---|---|---|---|
| `on-apply-ok here callee`, `(row-sub callee here)` over `(List Str)` | `lib/typing/effects.chiral:35-36` | SEEDED | nothing |
| its twin: `seat-sub`, `row-vle` over a row `Value` with a top field and region entries, at the context's level | `lib/typing/kernel.chiral:621-625`, read at `:1210-1211` | ENFORCED | Phase 36, `tools/test/membrane.sh`; mutant M1 at `:231-235` turns it off |
| `erased-allow q here`, `q0` to `row-empty`, else `here` | `lib/typing/effects.chiral:39-40` | SEEDED | nothing |
| its twin: `seat-at q amb`, `q0` to `seat-none`, else `amb`; the same case table over the kernel's carrier | `lib/typing/kernel.chiral:628`, called at `:1186-1187`, `:1221`, `:1309`, `:1439`, `:1470` | ENFORCED | Phase 36 rows R5, R6, R7 (`tools/test/membrane.sh:110-120`); mutant M2 at `:237-243` replaces the body with `amb` and pins exactly those three rows red |
| `on-binder-ok q is-lin`: refuses `is-lin` at `q0` or `qw`; `is-linear`'s answer arrives as a Bool | `lib/typing/effects.chiral:44-46` | SEEDED | nothing |
| its twin: `linear-binder-bad s q v`, `q1` false, else `(is-linear s v)` | `lib/typing/kernel.chiral:374-375`, called at `:1131`, `:1226`, `:1314` | IMPLEMENTED, asserted | Phase 6 rows B and C read its refusal text (`tools/test/linear-mint.sh:173-232`); no mutant of its body is named there (the file's mutants M1 to M5 at `:466-501` target `qtt.chiral` and the usage audits) |
| `Qtt`, a second quantity sum, constructors `q0 q1 qw` | `lib/typing/effects.chiral:32` | SEEDED | the three rules only |
| `row-empty` and `row-pure?` | `lib/typing/effects.chiral:10`, `:30` | SEEDED | `erased-allow` and `row-pure?` only; a word grep over `lib/`, `prog/`, `tools/test/` finds no other use |
| `mem-str`, `row-sub`, `row-join` | `lib/typing/effects.chiral:12-27` | IMPLEMENTED | `lib/typing/row-infer.chiral:16` and `lib/lowering/upper/eff-lower.chiral:21`, which use these three names and no other (8, 7 and 2 occurrences) |

**Reach.** The module sits outside the compiler. `chirality_blob_file "lib:prog"
prog/compiler.prog` resolves to 1,082,528 bytes holding one `def seat-at` and
zero occurrences of `erased-allow`, `on-binder-ok`, `on-apply-ok` or `(data Qtt`.
Its importers' one importer, `lib/module/sig-driver.chiral:23-24`, has no
importer under `lib/`, `prog/` or `tools/`. No `tools/test/*.sh` names the
module or the rules. `docs/elements/catalog.md:106` and
`docs/elements/ledger.md:113` record the same reach for E12.

**Independence, measured.** A witness separates from the kernel only where it
reads its inputs and computes its answer apart from the kernel.

1. **It cannot be imported beside the kernel.** `bin/chirality check` on a file
   importing `typing/qtt` and `typing/effects` fails at exit 1 with `load: q1
   checked against a different data type`; importing `typing/kernel` and
   `typing/effects` fails the same way. `Qtt` reuses `Qty`'s constructor names in
   the flat namespace. Retyping the two rules over `Qty` and dropping `Qtt`
   makes a probe beside `typing/kernel` check OK, so a caller would first edit
   the rules.
2. **`erased-allow` restates `seat-at` arm for arm** (`effects.chiral:40`
   against `kernel.chiral:628`). Called at a kernel seat it takes the same `q`
   and the same ambient. The one defect it could witness is a wrong body in
   `seat-at`, and M2 already runs that mutant against real programs.
3. **`on-binder-ok` takes `is-linear`'s verdict as an argument**
   (`effects.chiral:42-46`). Its body is `linear-binder-bad`'s with the call
   lifted out. The defects measured in this rule's territory sit in that input
   or at a call site: a type variable carries no linearity (`CK35`, PRB-127),
   and `infer-app2` checks an instantiated domain without asking
   `linear-binder-bad` (`docs/arcs/parts/checker-core-CK20.md:61`). A witness fed
   the kernel's Bool at the kernel's call sites agrees with the kernel on both.
4. **`on-apply-ok` decides a coarser order.** Its row is a list of names; the
   kernel's row carries a top field and region entries compared at a level
   (`kernel.chiral:621-625`). [[arcs/enforcement-arc]]'s design for the call
   gate weighed delegating to `on-apply-ok` as its Shape D and refused it: the
   closed-name model "cannot say a region `s`"
   (`docs/arcs/parts/enforcement-N26.md:163-171`); E171 was built on Shape A. A
   projection from the kernel's row into names is new code whose disagreements
   over regions hold by construction.
5. **No form of these rules is an independent witness.** The tree's route to a
   second opinion on the typing judgment is "N semantically distinct judgment
   cores that must agree", whose criterion is "different FORMULATIONS", because
   "three encodings of one rule set would be worth nothing"
   (`docs/decisions/decision-self-verification.md:23-26`). Each rule here is the
   kernel's case table re-encoded over a names-list carrier: one rule set, two
   encodings. A form fed its own inputs would need its own reading of quantity,
   ambient and linearity from the source, which is a second judgment core, and
   these three case tables would be the smallest part of it. The precedent is
   E166, dropped as "a second **target** under one formulation"
   (`docs/examples/INDEX.md:155`).

**Prior art.** [[records/findings]] FD-152 row 26 (`records/findings.md:5078`)
pins Rocq's independent checker, `rocqchk`, accepting a proof of False because it
trusted a bytecode segment the first compile produced; the fix re-derives the
bytecode "from the body being checked" (ROCQCRIT:1314-1316). An independent
checker earns its keep where it re-derives the judgment from the source and
loses it where it takes the first checker's intermediate. Each rule here, called
from the kernel, takes the kernel's intermediate. Queries over
`records/findings.md` for `leveson`, `n-version`, `de bruijn criterion` and
`mutation testing` matched nothing. Owed research: the correlated-failure
measurement for independently written versions (Knight and Leveson, 1986),
which the tree states at `docs/decisions/decision-self-verification.md:185-187`
without a pin; the call below does not rest on it.

**Position sweep.** Not applicable: the row builds, formats, parses, frees,
indexes and crosses nothing.

## 3. The delta

A second witness here would share the kernel's inputs: the quantity, the
ambient and the linearity verdict all come from the kernel's reading at the
kernel's call sites. §5 places a single source where the thing is provable
(`PRINCIPLES.md:155-157`), and the typing judgment is that region; the second
opinion it does take is a semantically distinct judgment core, a different
formulation (`docs/decisions/decision-self-verification.md:23-26`), which a
re-encoded case table is not (§2 point 5). §5's T1 rung states the same failure
for the untypeable region, "One writer updating all N gets agreement that is all
wrong" (`PRINCIPLES.md:173`). The witness §6 asks of the work, "a gate names the mutant that
falsifies it and the mutant is run" (`PRINCIPLES.md:256`), exists for two of the
three twins as M1 and M2 in Phase 36.

What is missing is the removal: 26 lines of `lib/typing/effects.chiral`
(`Qtt`, the three rules, `row-empty`, `row-pure?`, and the header at `:1-6`,
which still names `effects.py` as the oracle and stands on
`docs/elements/catalog.md:623`'s known-wrong list), and the doc sites that
present the rules as the membrane's seams.

**Verdict:** a real delta, a removal.

## 4. The shapes

### Shape A: call them from the kernel as a second witness
- **Form:** retype `erased-allow` and `on-binder-ok` over `Qty`, drop `Qtt`,
  import `typing/effects` into `lib/typing/kernel.chiral`, and at each seat
  compare the witness with `seat-at`, `seat-sub` and `linear-binder-bad`,
  refusing on disagreement. `on-apply-ok` needs a projection from the row
  `Value` to `(List Str)`. The splitting mutant is M2 or M1 applied to the
  kernel alone.
- **Costs:** a kernel edit at six seat sites and three binder sites, a
  projection, a disagreement refusal with its own message, and a compiler
  rebuild with fixpoint. The module enters the blob.
- **Forbids:** nothing wanted. It catches only a wrong case body in the twin,
  which M1 and M2 already catch, and shares every input defect (§2 points 2 and
  3). The projection makes `on-apply-ok` disagree on any region entry.

### Shape B: a gate-side differential
- **Form:** a native gate evaluates `erased-allow` against `seat-at`, and
  `on-binder-ok` against `linear-binder-bad`, over each quantity and both
  linearity answers, and fails on disagreement.
- **Costs:** a new gate script and phase; `Qtt` still has to go before the two
  modules load together.
- **Forbids:** nothing wanted. Six input rows over two one-line case tables
  re-test the body M2 already mutates, and see no call site.

### Shape C: remove them
- **Form:** delete `Qtt`, `on-apply-ok`, `erased-allow`, `on-binder-ok`,
  `row-empty` and `row-pure?` from `lib/typing/effects.chiral`, rewrite its
  header to what it is (the names-list helpers `row-infer` and `eff-lower`
  import), and move the doc sites that present the rules as live.
- **Costs:** one file under `lib/` and the doc sites in §6. Measured in a
  scratch copy of `lib/`, `prog/` and `bin/`: with `:1-6`, `:10` and `:28-46` cut,
  `bin/chirality check` reads OK on `lib/typing/effects.chiral`,
  `lib/typing/row-infer.chiral`, `lib/lowering/upper/eff-lower.chiral` and
  `lib/module/sig-driver.chiral` (all four OK before as well), and a probe
  importing `typing/kernel` beside `typing/effects` turns from refused to OK.
  The compiler blob does not contain the module, so no build moves.
- **Forbids:** a future caller of these exact rules. A future witness that
  earns its keep re-derives from source (§2, prior art), and these three cannot.

**Or, the tree settles it:** once Shape C is taken the removal is mechanical:
the cut lines, the surviving names and the importers are measured above. The
row is `direct`.

## 5. The call

- **Chosen:** Shape C. §2 measures each rule as a restatement fed the kernel's
  own inputs, one rule set in a second encoding, which the self-verification
  criterion rules out as a witness (`docs/decisions/decision-self-verification.md:23-26`,
  and PRINCIPLES §5's T1 rung at `PRINCIPLES.md:173` for the untypeable case); the work's second witness is the run mutant, present as
  M1 and M2 (`tools/test/membrane.sh:231-243`); and §6 cuts a rule that does not
  earn its keep (`PRINCIPLES.md:221-224`).

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Call the rules as a second witness, or remove them? | RESOLVED: remove | `PRINCIPLES.md:155-157`, `:173`, `:221-224`, `:256`; `docs/decisions/decision-self-verification.md:23-26`; §2's five measurements; the call gate already refused Shape D (`docs/arcs/parts/enforcement-N26.md:163-171`) |
| 2 | Do `row-empty` and `row-pure?` go with them? | RESOLVED: yes | §2: their only users are `erased-allow` and `row-pure?` itself; the same §6 test |
| 3 | What happens to E12's ledger row? | RESOLVED: stays `built`, its Title narrowed to the names-list row algebra and naming E<NN> for the removal and E171 and E39 as the rules' home | `docs/elements/ledger.md:29-34` defines `superseded` as an element whose work was reshaped into a different element named in the Title cell. The three rules' work is the kernel's seat under E171 and E39 (`docs/banks/erasure.md:79`), but E12's row algebra (`mem-str`, `row-sub`, `row-join`) survives the cut, is imported by `row-infer` and `eff-lower`, and `lib/lowering/upper/eff-lower.chiral:17` names it "E12's effects.chiral"; no element takes that work over. The tree's precedent keeps the state when no element took the work: E166 "stays `implemented`: no element took the work over" (`docs/examples/INDEX.md:155`). `docs/examples/INDEX.md:62` keeps `implemented` and its text moves with the ledger row so ledger-lint check N agrees |
| 4 | Does `linear-binder-bad`'s body want a named mutant in Phase 6? | outside this row | §2: rows B and C read its refusal text, and no mutant of its body is named. Registered as `enforcement/N85` (`docs/arcs/enforcement-arc.md:1692`), another lane's row; `checker-core/CK26` quantifies over `Judg` arms, and `r-linear` is a `Reason` |

No NEEDS-AUTHOR.

## 6. The mint packet

- **Elements:** one. The code cut and the doc moves state one fact and land
  together.
- **Band:** `UNASSIGNED`. The arc holds no reserved block (bundle header); the
  mint takes the next free number tree-wide.
- **Catalog row:**
  `| E<NN> | **The three uncalled membrane rules removed: on-apply-ok, erased-allow and on-binder-ok leave lib/typing/effects.chiral with the second quantity sum Qtt, row-empty and row-pure?.** The kernel holds each rule at its seat (seat-sub, seat-at, linear-binder-bad) under E171 and E39, gated by Phase 36's M1 and M2. Each removed rule, called from the kernel, would read the kernel's own quantity, ambient and linearity verdict, and Qtt made the module unloadable beside the kernel. The module keeps mem-str, row-sub and row-join for row-infer and eff-lower, its header rewritten. | law | PRINCIPLES §6 regularity; decision-self-verification's different-formulations criterion, and §5's T1 rung for the untypeable case; Rocq's independent checker re-derives from source (FD-152 row 26, ROCQCRIT:1307-1326) | internal | checker-core/CK63. Measured at d68e5c20: zero callers; the compiler blob (1,082,528 B) holds none of the names; importing typing/kernel beside typing/effects is refused at load; the four modules over the cut module check OK | SH |`
- **Ledger row:**
  `| E<NN> | effects | design | the three uncalled membrane rules removed from lib/typing/effects.chiral with Qtt, row-empty and row-pure?; header rewritten; E12 narrowed to the row algebra; doc sites moved | checker-core/CK63, E12, E171, E39 | SH |`
  and E12's row at `docs/elements/ledger.md:113` stays `built`, its Title
  narrowed to the names-list row algebra `row-infer` and `eff-lower` import,
  naming E<NN> for the removal and E171 and E39 as the three rules' home.
- **Size:** one file under `lib/`, 46 lines to about 23 (20 measured after the
  cut, plus a three-line header). Doc moves, the sites that present the rules
  as existing: `docs/banks/erasure.md:18-19`, `:79`, `:121-125`, `:246-251`, `:274`;
  `docs/banks/effect-and-alarm.md:122-150`, `:304-308`, `:402-405`, `:438-440`,
  `:543-545`; `docs/banks/capability.md:294-299`, `:505-509`;
  `docs/banks/port.md:158-161`; `docs/definitions/status-ledger.md:244`;
  `docs/elements/catalog.md:106`, `:623`; `docs/elements/ledger.md:113`;
  `docs/examples/INDEX.md:62`; `docs/goals/enforcement.md:173-174` ("still have
  no caller"); `docs/arcs/enforcement-arc.md:948`, the register row 59 that
  defers the stale header at `lib/typing/effects.chiral:1-6` to `N25`'s SPEC or
  a `doc-audit`, which the header rewrite discharges. Line counts that name the
  module's 46 lines (`docs/arcs/checker-core-arc.md:365`,
  `docs/arcs/module-split-arc.md:50`, `records/lane-a-record.md:173`,
  `docs/definitions/bug-classes.md:177`, `docs/goals/self-hosting.md:186`) fall
  to ledger-lint. Twenty doc sites in ten files: the design's grep found
  seventeen in eight, and the audit's grep for the six names and the module path
  over `docs/` and `records/` added three. Sites in SPECs, examples, other rows'
  designs and `records/` that report what was true when written stay as record.
- **The gate,** native, no compiler rebuild:
  1. a word grep for the six removed names over `lib/`, `prog/` and
     `tools/test/` returns nothing; mutant: a probe file under `prog/` that
     calls `erased-allow` reddens the row;
  2. `bin/chirality check` reads OK on `lib/typing/effects.chiral`,
     `lib/typing/row-infer.chiral`, `lib/lowering/upper/eff-lower.chiral` and
     `lib/module/sig-driver.chiral`; mutant: deleting `row-join` reddens
     `row-infer` and `eff-lower`;
  3. a probe importing `typing/kernel` beside `typing/effects` checks OK; mutant:
     restoring `(data Qtt () (q0) (q1) (qw))` reddens it with `load: q1 checked
     against a different data type`;
  4. the resolved compiler blob is byte-identical before and after, so the
     fixpoint and the suite cannot move.
- **Related:** [[banks/erasure]], [[banks/effect-and-alarm]],
  [[arcs/enforcement-arc]] (`N26`), `checker-core/CK26`.

Every `E#` named here is already minted.
