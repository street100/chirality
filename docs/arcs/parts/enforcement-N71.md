---
row: enforcement/N71
arc: enforcement
title: extern honesty keyed on what a crossing is, so a port extern with no `crossing-wraps` row is judged too
kind: law
origin: connect
req: 1
status: audited
updated: 2026-11-07
---

# enforcement/N71: extern honesty keyed on what a crossing is

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** every name the tree declares as a crossing is refused at load when a
  program declares it with a spine that never crosses, whether or not a wrapper lowers
  it yet. `(extern time-mono (-> I64 I64))` is refused with E204's judgment under
  Phase 62, beside `E262`'s H rows (⚑ *read "Phase 37, beside L1 to L4" until 2026-11-07; §5 row 10*), and the set of names honesty reads covers every extern a
  `lib/ports/*.port` file declares, checked so that a port extern added later without
  a row reddens a gate.
- **Boundary:** a declaration's full type against the tree's is `E262`'s
  (`enforcement/N70`), and N71 reads its leaf. Which crossings a profile admits is
  `E261`'s (`syscall-custody/SC6`), and N71 makes the declared type that gate reads
  true for the thirteen. Lowering the twelve unlowered crossings is GAP-36's
  (`records/lenses/gaps.md:495-508`), whose owner cell (`:506`) names the clock call, the
  native-protocol arc and custody-executes. Moving the four non-port crossings into a
  `.port` is `tool-authority/TA15`'s (`docs/arcs/tool-authority-arc.md:219`).
- **Serves:** requirement 1 of [[arcs/enforcement-arc]], "A capability sits at
  ENFORCED, or its ledger row says why it does not" (`docs/arcs/enforcement-arc.md:43`),
  through the bug class "IO from something that reads as pure", which
  `docs/definitions/bug-classes.md:64` reads ENFORCED on the strength of
  `jg-extern-pure-crossing` and Phase 37, a claim PRB-136 measures false for thirteen
  port externs (`records/lenses/problems.md:1904-1917`).
- **Goal:** [[goals/enforcement]], condition 1 (`docs/goals/enforcement.md:27`).

## 2. What the tree holds

- **Bank:** [[banks/port]] carries the raw layer, and
  [[banks/attack-position]] Shard 7, "the crossing", reads **unswept**
  (`docs/banks/attack-position.md:119-123`) and names `enforcement/N70` as owner for
  the extern table. N71 designs a load-time law over declarations and no primitive
  that crosses, so the position sweep does not gate this run. The unswept shard is
  reported to the orchestrator.

Measured 2026-11-07 in the working tree. `lib/module/loader.chiral`,
`lib/lowering/tal/crossing-wraps.chiral`, `lib/typing/kernel.chiral` and
`lib/ports/` carry no working-tree edit (session git status).

| what exists | where | rung | reached by |
|---|---|---|---|
| E204's load refusal: a spine with no crossing seat whose name `cw-lookup crossing-wraps` finds is refused as `jg-extern-pure-crossing`; any other name passes to `load-extern-linear` | `load-extern-honest`, `lib/module/loader.chiral:467-474`, the lookup at `:472-473` | ENFORCED | `load-extern-seal` and `load-extern-buf` (`:617`, `:625`, `:635`); Phase 37, mutant M1 needling `:474` (`tools/test/extern-honesty.sh:214-221`) |
| the key honesty reads: 44 `(pair …)` rows, wrapper names as values | `lib/lowering/tal/crossing-wraps.chiral:13-57`, `cw-lookup` `:60-65` | IMPLEMENTED | erase, `sys-linkage` and the loader (`E262-one-table-every-compiler-known-SPEC.md:59`), H8 (`E261-port-gate-SPEC.md:79`) |
| the crossing predicate on a type: any seat whose row is non-empty crosses, region entries included | `ty-crosses`, `lib/typing/kernel.chiral:324-328`; `trow-crosses` `:320-321`; `row-crosses`, `lib/typing/effect-row.chiral:76-82` | IMPLEMENTED | `load-extern-honest` `:469`, `load-extern-linear` `:653`, `sig-prim-crosses` (`kernel.chiral:405-406`) |
| E159's rule: a linear result needs a crossing spine | `load-extern-linear`, `loader.chiral:648-655`, comment `:450-459` | ENFORCED | the honesty arm's two passing branches |
| E204's definition of a crossing: a `ti-sys` reached through `ti-call`, the arena's growth excluded as substrate; a `=>` extern over a pure route stays legal | `docs/elements/catalog.md:653`; `lib/lowering/compile-emit.chiral:205-211`; `E204-extern-honesty-pure-declared-extern-SPEC.md:26-27` | ENFORCED | Phase 37's E rows |
| the port externs: 52 distinct names under `lib/ports/*.port`, 13 with no `crossing-wraps` key, each declared with a `=>` spine at its port | `lib/ports/clock.port:32-34`, `:39-40`; `lib/ports/sock.port:64-65`, `:68`, `:71`; `lib/ports/pty.port:36-38`; `lib/ports/fd.port:32` | DESIGNED in the port, unchecked at a program's declaration | nothing reads the port's arrow when a program declares the name itself |
| `adopt-fd`, the one of the thirteen that lowers: a `prim2lib` row to `nb-id`, no syscall | `lib/lowering/tal/erase.chiral:120` | IMPLEMENTED | `erase-prim` |
| the other twelve: no lowering. A call refuses at `lower` | `lib/lowering/upper/lower.chiral:325`, `"extern does not lower: "` | IMPLEMENTED as a refusal | the skip chain |
| four more `=>` externs with no key and no lowering, declared outside `lib/ports/`: `secret-seal`, `secret-reveal`, `secret-wipe`, `notify` | `lib/capability/secret.chiral:36`, `:41`, `:45`; `lib/runtime/supervisor.chiral:78` | DESIGNED | GAP-36 (`records/lenses/gaps.md:503`); placement is `tool-authority/TA15`'s |
| the refusal text, one `Judg` arm whose only evidence is its subject | `lib/typing/diag.chiral:112`, rendered at `:477` as `"extern declared pure routes to a crossing (use => not ->): "`; the taxonomy rule `:12-18` | ENFORCED | `tools/test/extern-honesty.sh:31` pins it as `WANT_L` |
| `E262`'s leaf, specced: one row per name the lowering routes by spelling, `(kx-typed name text fam)` or `(kx-made name fam)`, families `kf-op`, `kf-lib`, `kf-cross`, `kf-pass`; `crossing-wraps` becomes the projection of the `kf-cross` rows | `docs/elements/specs/E262-one-table-every-compiler-known-SPEC.md:19-24`, `:59-61` | DESIGNED (`docs/elements/ledger.md:515`) | its SPEC places the comparison behind honesty's two passing arms (`:71`) and an unreadable row text as `fx-unread`, refused behind honesty (`:67`) |
| `E262`'s own residue names this row: "Extern honesty past the rows, `enforcement/N71`, for which the leaf is a candidate carrier" | `E262-one-table-every-compiler-known-SPEC.md:314-315`, non-goal at `:33` | DESIGNED | |
| `E261`'s port gate, specced: a crossing is a `t-prim` whose stored extern type answers `sig-prim-crosses`, the extern names "as the program declares them" | `E261-port-gate-SPEC.md:68`; `docs/arcs/parts/syscall-custody-SC6.md:318-321` | DESIGNED (`docs/elements/ledger.md:514`) | lists "judging the thirteen unwrapped port crossings (PRB-136, `enforcement/N71`, which writes no `crossing-wraps` row; their wiring is GAP-36's)" as a non-goal (`E261-port-gate-SPEC.md:39-41`), and the same in its residue (`:360-362`) |
| the raw-layer ruling: the prelude's pure primitives move into a `.port`, "and `enforcement/N27` keeps a `->` extern honest about issuing no syscall" | `docs/decisions/decision-program-kinds.md:129-132`, and `:78` | DECIDED | `enforcement/N46`, `N47` (`docs/arcs/enforcement-arc.md:600-601`) |
| the kernel's statement against a hand-written twin of the crossing table, "a second source of truth for it" | `lib/typing/kernel.chiral:161-165` | stated | |

**Probes, 2026-11-07, `bin/chirality` in the working tree**, files under the
session scratchpad `n71/`:

| probe | result |
|---|---|
| `(extern time-mono (-> I64 I64))` with no call and no `Clock` in scope, PRB-136's file | `check` OK; `run` exit 0 |
| the same, called from a `->` def | `check` and `run` exit 1: `compile-main <- f: extern does not lower: time-mono` |
| `(extern adopt-fd (-> I64 I64))`, `(adopt-fd 7)` from `compile-main` | `check` OK; `run` exit 7, identity through `nb-id` |
| `(extern print (-> Str Unit))`, control | refused: `load: extern declared pure routes to a crossing (use => not ->): print` |

**Count, 2026-11-07, by grep:** `grep -ho '(extern [^ ()]*' lib/ports/*.port | sort -u`
gives 52; the `(pair "…"` keys of `crossing-wraps.chiral` give 44; the port names
with no key are PRB-136's thirteen, and five keys, `close`, `poll`, `raw-proc-spawn`,
`run-elf` and `wait`, name no port extern. Over all of `lib/`, 39 `=>`-spined externs carry no key: the
thirteen, the four above, and 22 region and seal externs: 18 of
`lib/memory/buf.chiral:41-64` whose `=>` carries `(row (st s))`, and `seal-arr`,
`seal-bytes`, `seal-harr` (`:67-69`) and `seal` (`lib/memory/seal.chiral:18`) whose
`=>` carries the row variable `(row e)`. All 22 cross under `ty-crosses`
(`kernel.chiral:320-321`) and reach no syscall.

**Prior art.** [[records/findings]] FD-151 (`records/findings.md:5026-5043`) pins
the two forms this fork sits between. Rust's type table is keyed by name and
holds intrinsics codegen does not lower, which fall back to a body
(RUSTCGINTR:875, :878), so a name is typed before it is lowered. Rust also keeps a
safety list beside the type table and refuses a declaration whose safety differs
from the list (RUSTHIRINTR:203, :207), an honesty check keyed on the name's
membership. FD-151 (2) reads that list as hand-kept, N70's rejected Shape A. FD-154
(`records/findings.md:5142`) is E261's survey: the check-time systems key on the
authority's own name. Queried over `records/findings.md`: `unimplemented`,
`no codegen`, `declared but not`, one hit, FD-151's own (6) "NOT SETTLED" on
rustc's refusal site for an intrinsic with no codegen arm. Nothing below leans on
that open point.

## 3. The delta

1. **A key that holds a crossing with no wrapper.** Honesty's only key is
   `crossing-wraps`, and a row there names a wrapper (`crossing-wraps.chiral:13-57`).
   Twelve port crossings have no wrapper, so no key, so no honesty.
2. **A key that reads without the program's scope.** The probe declares
   `time-mono` with no `Clock` in scope. `E262`'s comparison would refuse it, behind
   honesty, with its own text, since the row's text fails to elaborate there
   (`E262-one-table-every-compiler-known-SPEC.md:67`). Honesty's text, which the row
   wants, needs a crossing bit decidable from the name alone.
3. **A forward check.** Nothing ties the key set to the ports. A port extern added
   tomorrow with no wrapper reopens PRB-136 with every gate green.
4. **A true sentence.** `"routes to a crossing"` is false for a name that routes
   nowhere (`diag.chiral:477`).
5. **The gate rows.** Phase 37 holds four L rows, all keyed names (`extern-honesty.sh:102-110`).

`adopt-fd` is outside the delta. By E204's definition it is no crossing: it
lowers to `nb-id` and reaches no `ti-sys` (`erase.chiral:120`), the case E204's
SPEC keeps legal (`:26-27`). Its port declares `=>` because E159 requires a
linear result to cross (`loader.chiral:450-459`). A `->` `adopt-fd` at
`(-> I64 Fd)` is refused today by E159, and at `(-> I64 I64)` by `E262`'s
`kf-lib` row once that builds. The 22 region and seal externs are the same: no
syscall, and `E262`'s rows fix their types.

**Verdict:** a real delta.

## 4. The shapes

### Shape A: the crossing rows of `E262`'s leaf, wired and unwired
- **Form:** `E262`'s `KFam` gains one constructor, `(kf-unwired)`: a port crossing
  the tree declares and no wrapper lowers. The twelve become `kx-typed` rows at it,
  each text its port's declaration, and the twelve types those texts name beyond
  `E262`'s pins become pins at their ports' texts: `Clock`, `Timer`, `Env`, `Pty`,
  `TimeR`, `SleepR`, `EnvR`, `PtyReadR`, `Poll2R`, `AccR`, `LisR`, `SendFdR`, since
  `E262`'s T5 wants a pin for every type a row's text spells
  (`E262-one-table-every-compiler-known-SPEC.md:288-289`). `load-extern-honest` replaces
  `cw-lookup crossing-wraps name` with one leaf query, true for a row at `kf-cross`
  or `kf-unwired`. The family is read off the row, so no elaboration runs and the
  probe without `Clock` is refused with honesty's text. `crossing-wraps` stays the
  projection of the `kf-cross` rows alone, so erase, `sys-linkage`, H8 and E261's
  entries see no new name. `E262`'s judge gains three totality rows read off source
  text: every extern a `lib/ports/*.port` declares has a row; no `kf-unwired` row's
  name is a lowering key; every `kf-cross` and `kf-unwired` row's text has a
  crossing spine. A row moves from `kf-unwired` to `kf-cross <wrap>` the day its
  wrapper lands.
- **Costs:** twelve rows, twelve pins, one constructor, and an arm for it in every
  `case` over `KFam` (`E262`'s projections, `erase-prim` and `lowerable-prim?`,
  `E262-one-table-every-compiler-known-SPEC.md:64`, `:65`). It
  amends `E262`'s "a row is a key" (`docs/arcs/parts/enforcement-N70.md:300`): a
  `kf-unwired` row is typed and keyless by definition, the form Rust's table takes
  for an intrinsic codegen lacks (FD-151 (2)). `E262`'s comparison then also pins
  the twelve's full types, so `(extern time-mono (=> I64 I64))` is refused too.
- **Forbids:** a pure declaration of any tree crossing, wrapped or not. A port
  extern with no row. A crossing row whose own text is pure. Wanted, each of them.

### Shape B: a port extern crosses by its file's kind
- **Form:** the loader refuses a pure spine on every extern declared in a `.port`,
  and `enforcement/N46` refuses an extern in a `.chiral`, so a program's
  redeclaration lands in a `.port` and meets the rule.
- **Costs:** it waits on `N46` (`docs/arcs/enforcement-arc.md:600`, open). It
  contradicts the raw-layer ruling, which puts the prelude's pure `->` primitives in
  a `.port` and keeps them honest by N27's rule
  (`docs/decisions/decision-program-kinds.md:129-132`); `N47` carries that move
  (`docs/arcs/enforcement-arc.md:601`).
- **Forbids:** every pure extern in a port, the 35 primitives `N47` moves among them.
  Unwanted, and settled against by the ruling.

### Shape C: a second list of crossing names beside `crossing-wraps`
- **Form:** a leaf list of the unwired names, honesty reads the union, a gate
  compares the list with `grep` over `lib/ports/`.
- **Costs:** two lists of one fact kept in step by a comparison, which is `N70`'s
  Shape A, rejected at `docs/arcs/parts/enforcement-N70.md:272-277` on Rust's
  drifted path (FD-151 (2)), and the twin `lib/typing/kernel.chiral:161-165`
  names as "a second source of truth".
- **Forbids:** what A forbids, less the full type of the twelve.

### Shape D: wire the twelve
- **Form:** a wrapper and a `crossing-wraps` row per crossing, so today's key
  covers them.
- **Costs:** twelve syscall wrappers and their lowering, GAP-36's work under three
  owners (`records/lenses/gaps.md:506`). Until the last lands, the hole stands, and
  the next port crossing declared ahead of its wrapper reopens it.
- **Forbids:** nothing at load that A leaves open. It closes the hole only by
  removing its population.

**The tree settles it.** B contradicts a ruling and C a stated rule; D is
another arc's work and leaves the key as it is. A is the shape the tree's
documents leave, and `E262`'s SPEC names its leaf as the candidate carrier
(`:314-315`).

## 5. The call

- **Chosen:** Shape A, because it keys honesty on the tree's own list of what a
  crossing is, the list `E262` already makes the one place a compiler-known name
  lives, and it decides the probe from the name alone.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Which definition of a crossing keys honesty | RESOLVED: E204's, a name whose lowering reaches a `ti-sys`, extended to a port crossing whose wrapper is unwritten | `docs/elements/catalog.md:653`; `compile-emit.chiral:205-211`. `ty-crosses` would sweep in the 22 region and seal externs, which reach no syscall (§2 count) |
| 2 | The carrier | RESOLVED: `E262`'s leaf, one constructor added | `E262-one-table-every-compiler-known-SPEC.md:314-315`; one list over two (`docs/arcs/parts/enforcement-N70.md:272-277`); `kernel.chiral:161-165` |
| 3 | Order with `E262` | RESOLVED: after `E262`'s build | the leaf is `E262`'s and unbuilt (`docs/elements/ledger.md:515`); a leaf of N71's own would be Shape C |
| 4 | `E262`'s "a row is a key" | RESOLVED: amended in N71's build, its judge's totality extended | the invariant is `docs/arcs/parts/enforcement-N70.md:300`; `E262`'s SPEC leaves honesty past the rows to this row (`:33`, `:314-315`), so `E262` builds as specced and needs no revisit |
| 5 | `adopt-fd` | RESOLVED: no crossing; `E262`'s `kf-lib` row fixes its type | §3; `erase.chiral:120`; `E204-extern-honesty-pure-declared-extern-SPEC.md:26-27` |
| 6 | `secret-seal`, `secret-reveal`, `secret-wipe`, `notify` | DEFERRED(`tool-authority/TA15`) | declared outside `lib/ports/`; whether each crosses is undecided in the tree, and `TA15` places each crossing in its `.port` or names it exempt (`docs/arcs/tool-authority-arc.md:219`). Placed in a port, each meets N71's port totality row and takes a row then |
| 7 | The refusal text | RESOLVED: one arm, worded "extern declared pure names a crossing (use => not ->): " | one judgment, evidence its subject alone, so one `Judg` arm (`diag.chiral:12-18`); "routes to" is false for an unwired name. `WANT_L` moves with it (`extern-honesty.sh:31`), and so do `E262`'s Phase 62 H rows, which read `E204`'s text (`E262-one-table-every-compiler-known-SPEC.md:280-282`) |
| 8 | Where the crossing bit is read | RESOLVED: the row's family, no elaboration | §3 item 2; `E262-one-table-every-compiler-known-SPEC.md:67` |
| 9 | `E261`'s non-goal naming this row for `crossing-wraps` rows | RESOLVED: N71 writes no `crossing-wraps` row | a `crossing-wraps` row names a wrapper, and under `E262` it is a `kf-cross` row's projection; wiring is GAP-36's. `E261`'s SPEC now reads the same: judging the thirteen is N71's, which writes no `crossing-wraps` row, and their wiring GAP-36's (`E261-port-gate-SPEC.md:39-41`, `:360-362`). N71 makes `sig-prim-crosses` (`kernel.chiral:405-406`) true for every loaded declaration of the twelve, the key `E261` reads (`E261-port-gate-SPEC.md:68`) |
| 10 | Phase | RESOLVED: every new honesty row, totality row and mutant in `E262`'s native Phase 62 judge; Phase 37 changes at `WANT_L` and M1's needle alone, M1's red set staying L1 to L4 | `records/author-calls.md:546`: no new gate is written in shell, and Phase 37 judges in shell (`extern-honesty.sh:66-75`, `:197-212`); Phase 62 already reads totality off the leaf's text (`docs/elements/ledger.md:515`) and holds L1 to L4's twins as H rows; `E269`'s SPEC kept its rows out of its shell phase on the same ruling (`E269-default-arm-SPEC.md:59`, `:80-81`). ⚑ *This row read "L rows in Phase 37, totality rows in `E262`'s Phase 62 judge", on the roster row's naming Phase 37, until 2026-11-07, when `E274`'s audited SPEC (§2, `:74`) placed them under `:546`.* |

No question goes to the author.

## 6. The mint packet

- **Elements:** one. The family, the honesty query, the rows and the totality rows
  constrain each other: the query reads the family, and the totality is what makes
  the family's population the ports'.
- **Band:** `UNASSIGNED`. The arc's `E184-E189` is spent, so the mint takes the
  next free number tree-wide (`docs/decisions/decision-lane-split.md`, as
  `docs/arcs/parts/enforcement-N70.md` §6 applied it).
- **Catalog row:**
  `| E<NN> | **Extern honesty keyed on the crossing rows**: a declaration with no crossing seat is refused when its name is a row of E262's leaf at kf-cross or at kf-unwired, a port crossing the tree declares and no wrapper lowers yet, decided from the family with no elaboration; the twelve unwired port crossings are rows at their ports' texts, and the twelve types those texts name beyond E262's pins are pins at theirs; E262's judge refuses a lib/ports extern with no row, a kf-unwired row that is a lowering key, and a crossing row whose text is pure; one Judg arm, worded "names a crossing" | law | Rust check_intrinsic_type's safety list and its typed intrinsics with no codegen arm (FD-151) | shape | requirement 1 of the enforcement arc; PRB-136; the bug class IO from something that reads as pure; E204, E262, E261 | SH |`
- **Ledger row:**
  `| E<NN> | extern-honesty | design | **A pure declaration of a tree crossing is refused, wrapped or not.** One KFam constructor, twelve rows and twelve pins in E262's leaf, load-extern-honest's lookup moved onto the leaf, one Judg text. Check: Phase 62 judge rows for a pure time-mono with no Clock in scope, a pure sleep-ms, a pure sock-listen, a pure pty-read, a => time-mono control loading at its port text, every lib/ports extern having a row, no kf-unwired row a lowering key, every crossing row's text crossing, and its H rows at the new text; Phase 37's L1 to L4 at the new text; mutants: honesty reading kf-cross alone reddening exactly the new rows, one unwired row dropped reddening the port totality row, M1 re-aimed with its red set L1 to L4; BUILD RULE C1 == C2 | enforcement/N71, PRB-136, E204, E262 | SH |` ⚑ *The check read Phase 37 rows for the four pure crossings and the control, and M1's red set grown by them, until 2026-11-07 (§5 row 10).*
- **Size:** about 140 lines: `lib/lowering/tal/known-externs.chiral`
  (`E262`'s leaf), twelve rows, twelve pins and a constructor, about 55; `lib/module/loader.chiral`,
  the query in `load-extern-honest`, about 6; one arm in each `case` over `KFam`
  across `E262`'s projections, `lib/lowering/tal/erase.chiral` and
  `lib/lowering/compile-back.chiral`, about 6; `lib/typing/diag.chiral`, one line;
  Phase 62, `prog/gate-known-extern.chiral` with its roots under `tools/test/samples/`
  and `tools/test/known-extern.sh`, five honesty rows, three totality rows, the H rows
  re-pinned and one mutant, about 67; `tools/test/extern-honesty.sh`, `WANT_L` and M1's
  needle, about 3. Basis: `E262`'s SPEC sizes per file and Phase 62's row form
  (`E262-one-table-every-compiler-known-SPEC.md:223-229`, `:280-306`). Compiler source, so the build rule
  applies; no emitter changes, so `C1 == C2` is expected. ⚑ *The size put five rows and one mutant in `extern-honesty.sh`, about 30, and three totality rows in the judge, about 40, over 6 files, until 2026-11-07 (§5 row 10); `E274`'s SPEC §3 step 1 sizes the build at about 75 lines of compiler and 125 of gate and roots, with three mutants more.*
- **Order:** after `E262` builds. `E261` edits `lib/typing/diag.chiral`, so the two
  builds take that file one at a time.
- **Related:** [[arcs/parts/enforcement-N70]], [[arcs/parts/enforcement-N27]],
  [[arcs/parts/syscall-custody-SC6]], `records/lenses/problems.md` PRB-136,
  `records/lenses/gaps.md` GAP-36.

Every `E#` named here is minted: `E204`, `E261`, `E262`.

## 7. Design audit, 2026-11-07

`pipeline-audit` at DESIGN level, the working tree at `33cba19e`. **Verdict:
PASS.** No blocking FLAG. The mint is the session's: this run does not write the
arc, the catalog or the ledger, so `python3 tools/pack/pack.py enforcement/N71
--mint` is owed, and it takes the next number free tree-wide, since the arc's
`E184-E189` is spent. The four `lib/` paths §2 names carry no working-tree edit
in the session's starting status, and every `lib/`, `tools/` and `docs/` citation
in §2 was re-opened in the working tree.

**What holds.** `load-extern-honest` `loader.chiral:467-474`, its lookup
`:472-473`, its three callers `:617`, `:625`, `:635`, `load-extern-linear`
`:648-655` and E159's comment `:450-459`; `crossing-wraps.chiral:13-57`, 44 keys,
`cw-lookup` `:60-65`; `trow-crosses`, `ty-crosses`, `sig-prim-crosses` at
`kernel.chiral:320-321`, `:324-328`, `:405-406`, and the twin sentence
`:161-165`; `row-crosses` `effect-row.chiral:76-82`; `diag.chiral:12-18`, `:112`,
`:477`; `erase.chiral:120`; `lower.chiral:325`; `compile-emit.chiral:205-211`;
`catalog.md:653`; Phase 37's `WANT_L` `:31`, L1 to L4 `:102-110`, M1
`:214-221`; every port line; the four non-port externs and the 22 region and
seal externs at their lines; `E262`'s SPEC at `:19-24`, `:33`, `:59-61`, `:67`,
`:71`, `:314-315`; `ledger.md:514-515`; `decision-program-kinds.md:78`,
`:129-132`; `enforcement-arc.md:43`, `:600-601`; `N70.md:272-277`, `:300`, with
N70's Shape A the hand-kept lists at `:174`; `tool-authority-arc.md:219`;
PRB-136 `:1904-1916`; GAP-36 `:495-507`, its owner `:506`, its list `:503`;
FD-151 `:5026-5043` and FD-154 `:5142`. The census re-ran by script: 52 port
names, 44 keys, the same thirteen, and 39 keyless `=>` externs over `lib/`.

**Probes re-run** with `bin/chirality` on copies of §2's four files, written to
the session scratchpad `n71-audit/`: `time-mono` uncalled, `check` OK, `run`
exit 0, `compile` 53,624 B; called from a `->` def, `check` exit 1, `extern does
not lower: time-mono`; `adopt-fd` `run` exit 7; `print` refused with honesty's
text.

**Composition with `E261`.** `E261`'s SPEC, audited, now names N71 as judging
the thirteen and writing no `crossing-wraps` row, their wiring GAP-36's
(`:39-41`, `:360-362`), which is §5 row 9's disposition. Its gate reads
`sig-prim-crosses` off the stored type (`:68`); after N71 no pure declaration of
the twelve loads, and `E262` pins `adopt-fd` at `=>`, so the key `E261` reads is
true for all thirteen. The two read different senses of a crossing, the route
for honesty and the type for the port set, and neither writes what the other
reads.

**The call, tested against doing nothing.** An unwired name cannot lower, so a
pure declaration of one never runs; the strongest case for no element is that
the hole closes itself when the wrapper and its key land together. It loses on
two counts: `check` admits the pure declaration today (probe one) and `E261`'s
check-time gate would read its stored type as pure, so a profile omitting the
crossing admits it; and a port extern declared ahead of its wrapper reopens the
hole with every gate green, which only the port totality row closes. Shape A
holds.

**Check 6** does not gate: the row is a load-time law over declarations and
designs no primitive in a position [[banks/attack-position]] lists. Shard 7, the
crossing, still reads unswept and names `enforcement/N70`.

**FIXes made here.**
- `E204`'s SPEC carries "a `=>` extern over a pure route stays legal" at
  `:26-27`, not `:27-28`, in §2, §3 and §5 row 5.
- The attack-position shard is `:119-123`, not `:116-120`.
- `crossing-wraps`' readers cited `E261-port-gate-SPEC.md:80`, its chokepoint
  row; erase, `sys-linkage` and the loader are at `E262`'s SPEC `:59`, H8 at
  `E261`'s `:79`.
- `E261`'s SPEC moved by a line: its crossing predicate is `:68`, and its
  non-goal now reads "judging the thirteen unwrapped port crossings (PRB-136,
  `enforcement/N71`, which writes no `crossing-wraps` row; their wiring is
  GAP-36's)" at `:39-41`, residue `:360-362`. §2 quotes it and §5 row 9 reads
  it.
- The count said 52 less 44 leaves thirteen; it is a set difference, and five
  keys name no port extern. Named.
- Shape A's bare `:64`, `:65` now name `E262`'s SPEC.
- `E262`'s T5 wants a pin for every type a row's text spells
  (`E262-one-table-every-compiler-known-SPEC.md:288-289`), and the twelve's
  texts name twelve types `E262` does not pin. Shape A, the catalog row, the
  ledger row and the size carry the twelve pins; the size reads about 140 lines.
- `E262`'s Phase 62 H rows read `E204`'s text (`:280-282`) and move with the new
  wording beside `WANT_L`. §5 row 7, the ledger row and the size say so.

**Residue for the SPEC and the session, none blocking.**
- **R1.** N70's §6 sentence "a row is a key" (`:300`) is false once N71 builds.
  §5 row 4 holds that `E262` builds as specced; the sentence takes a `revisit`
  with N71's build as trigger, the session's to schedule.
- **R2.** The Phase 37 control for a `=>` `time-mono` at its port text either
  declares `Clock` and `TimeR` at their pinned texts beside it or imports
  `ports/clock` and declares nothing, since a second declaration is
  `r-redeclared`. The SPEC picks the root.
- **R3.** FD-151 (6), rustc's refusal site for an intrinsic with no codegen
  arm, stays open; nothing here leans on it.
