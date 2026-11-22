---
row: shrednet/SN15
arc: shrednet
title: the narrowing gate, folded into E379's conformance gate: per-protocol refusal fixtures with accept twins, a drop-one census through E261, and the union census
kind: tool
origin: new
req: 2
status: draft
updated: 2026-11-22
---

# shrednet/SN15: the narrowing gate

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.
>
> Scaffolded by `pack.py shrednet/SN15 --start` on 2026-11-22; the roster row
> reads `designed` at `docs/arcs/shrednet-arc.md:183`. Citations are to the
> working tree at `a4af78fb`. `E379`'s SPEC is being drafted at
> `docs/elements/specs/E379-shrednet-protocols-four-profile-forms-SPEC.md`; at
> this run it held the empty scaffold (`:16-63`), so nothing here cites it.

## 1. The obligation

- **The row** (`docs/arcs/shrednet-arc.md:183`): per protocol, a program
  reaching one crossing outside its set is refused at check in Phase 4's
  manner, and a program importing every kind still compiles under the union,
  so narrowing loses no feature.
- **What must become true:** a gate that goes red when any of `E379`'s four
  forms admits a crossing its kind's modules do not name, refuses one they do
  name, or lets the three kinds' union drift from `connection-protocol`; and a
  refusal per protocol, each beside a twin showing the set alone refuses it.
- **Serves:** requirement 2 of [[arcs/shrednet-arc]], *"A protocol is a
  narrowing … Observed: per protocol, a mutant fixture goes red at check, and
  the union of the protocols' crossing sets equals the base connection's"*
  (`docs/arcs/shrednet-arc.md:142-145`). `SN14` assigns this row both
  observations (`docs/arcs/parts/shrednet-SN14.md:48-49`), and `SN13`'s item 3
  lists the rows (`docs/arcs/parts/shrednet-SN13.md:397-405`).
- **Goal:** [[goals/own-web]], condition 3, observation 2: *"a protocol that
  reaches an operation outside its set fails to compile, by the same profile
  gate `canvas/G3` instantiates"* (`docs/goals/own-web.md:136-138`); the
  author's *"further narrow without losing features"* (`:117-119`).

## 2. What the tree holds

Measured 2026-11-22.

**The bank.** [[banks/profile]]: a profile is a name, a manifest, a frozen
port set and a target (`docs/banks/profile.md:31-36`). [[banks/port]] Shard 8
holds `Sock` and `LSock`. No bank names a narrowing gate; the concept is
`E261` plus the fixtures that read it, which `SN13` measured
(`docs/arcs/parts/shrednet-SN13.md:58-64`).

| what exists | where | rung | reached by |
|---|---|---|---|
| `E261`: every crossing a stored def names, judged against every declared form; the first form lacking it is named | `lib/typing/port-gate.chiral:17-25` | ENFORCED, Phase 4 | every `chirality check` and compile |
| one direction only: a listed crossing no def names is admitted (`cap-use` listed, no def calls it) | `tools/test/profile-target.sh:78-79` | ENFORCED | Phase 4 |
| Phase 4's manner: `check desc want-exit want-substring source`, through `chirality check` | `tools/test/profile-target.sh:47-60` | ENFORCED | Phase 4, `tools/test/run-tests.sh:153` |
| only `E261`'s Reason names the def; H8's emit refusal does not, so a row grepping the def's name reads `E261` | `tools/test/profile-target.sh:125-131` | ENFORCED | Phase 4 rows at `:132-161` |
| `check` compiles and discards the ELF, so H8 at emit runs in it too | `bin/chirality:160-185` | IMPLEMENTED | every phase on `check` |
| the compiler mutant that turns `E261` off, pinned against Phase 4's four refusals | `tools/test/profile-target.sh:340-348`; `mutant_build` at `tools/test/mutant.sh:130` | ENFORCED | Phase 4 |
| a library mutant run with no compiler build: a copy of `lib` resolved first | `tools/test/crypto.sh:225-228` | ENFORCED | Phase 31 |
| the accept-twin pattern: each refused fixture beside a twin that loads and runs | `docs/elements/specs/E354-parcel-codec-every-parcel-header-SPEC.md:80`; `E357` SPEC step 4 (`docs/elements/specs/E357-connection-type-over-hop-table-SPEC.md:257-264`) | SPEC'd | `E354`, `E357` |
| `E357`'s `l5-stream`: a stream root under its own `(profile P …)` at `SN13`'s stream column, refused when it imports `pool-bus.chiral` | `E357` SPEC `:262-266` | SPEC'd | Phase 159 |
| `E357`'s P7: `hop-table-step` at `Unit` answering an open-built bus arm untouched; `node-link-bus` typed at `(BusHandlesVec …)` | `E357` SPEC `:194`, `:346-347` | SPEC'd | Phase 159 |
| `E379`: the four forms, the target, `stream-link.chiral`; its gate: each file loads, a stream round trip, tether and pool-bus fixtures compile, rows bound to defs, a heads census, a crossing census of `stream-link` | `docs/elements/catalog.md:810`; design `docs/arcs/parts/shrednet-SN14.md:368-390` | design, minted | nothing yet |
| `SN14` decision 12: the census reads the tether column's `nb-sock-connect-in` against the column until `SN29`'s module lands | `docs/arcs/parts/shrednet-SN14.md:311` | designed | this row |

**This run's probes.** Sources under
`/tmp/claude-0/-workspace-chirality/74287982-7738-46f4-b880-89fe29afb9cc/scratchpad/sn15-design/`,
an overlay `ov/sn15p/` resolved by `chirality_blob_file` over `ov:lib:prog`,
compiled by a copy of `bin/chirality-bin` (sha256 prefix `7aa1941e`) under
`tools/contain/contain.sh -m 1024`. Module `sn15p/kmod` holds one def naming
`put` and `trace`; `sn15p/kprot` imports it with a target and
`(profile sn15p-protocol (ports put trace) …)`; `sn15p/kprotx` is the same
form listing `print` too. **Measured, unpinned.**

| # | root | result |
|---|---|---|
| D1 | imports `kprot`; declares `(profile sn15p-drop (ports put) …)`, the list less `trace` | `profile (ports): def sn15p-use names crossing trace outside the port set of profile sn15p-drop` |
| D2 | imports `kprot`; `sn15p-drop` at the full list | compiles, exit 0 |
| X0 | imports `kprotx`, the form over-listing `print` | compiles, exit 0 |
| X1 | imports `kprotx`; `sn15p-drop` at `kprotx`'s list less `print` | compiles, exit 0 |
| R1 | imports `kprot`; `compile-main` calls `print` | `def compile-main names crossing print outside the port set of profile sn15p-protocol` |

D1 and D2: a root's narrower form beside an imported protocol form is the
one named, so dropping one listed crossing is refused exactly when some
loaded def names it. X0 is the gap: `E261` admits an over-listed form. X1 is
the gap caught: the drop of the surplus crossing is admitted. R1 is
`SN13`'s mutant shape. A `check` over a 5320-line blob
(`lib/typing/port-gate.chiral`) took 439 ms, over 1938 lines 338 ms.

**Prior art.** FD-65 (`records/findings.md:2114`): a requirement set where
*"a smaller set is accepted where a larger one is required"*, the direction
`E261` checks. The other direction, a declared permission no code uses, is
Android's over-privilege analysis (Felt and others, *Android Permissions
Demystified*, CCS 2011, the Stowaway tool), unpinned and owed. `pledge(2)`
stays `SN13`'s owed research (`docs/arcs/parts/shrednet-SN13.md:455`).
Queries of `records/findings.md` for `stowaway`, `overprivilege`,
`over-privilege`, `least privilege`, `pledge`: no match on a declared set
checked for surplus.

## 3. The delta

1. **The surplus direction.** Nothing refuses a form listing a crossing its
   modules never name (X0). Requirement 2's equality needs it.
2. **The union.** No check compares the three kinds' lists with
   `connection-protocol`'s.
3. **The refusals per protocol.** `E379`'s gate holds no fixture any of its
   four forms refuses. A form whose list were the whole union passes every
   row of it (`docs/elements/catalog.md:810`): the gate cannot fail on the
   element's own claim. `E357`'s `l5-stream` refuses under a profile it
   declares, never under `stream-protocol`.
4. **The every-kind program** compiled under `connection-protocol`, calling
   into every kind module, so emit runs over all of them.

The bus maker at `Unit` refused at load (`SN13` item 3) is a type `E357`
fixes (`E357` SPEC `:194`); it needs one fixture here and no mechanism.

**Verdict:** a real delta, a gate with no shape choice outside the census
mechanism and the element question.

## 4. The shapes

Two questions. The tree settles the rows (`SN13` item 3, Phase 4's `check`,
the accept twin); it leaves open how the surplus census is read and which
element owns the gate.

### The census

**Shape A: drop-one through `E261`.** For each crossing a form lists, a root
importing that protocol file declares a form at the list less that crossing;
`E261` must refuse it (D1). The protocol file loading is the other half: every
crossing named is listed (R1). Both halves are `E261`'s own judgment.
- **Costs:** one `check` per listed crossing, about 62 over the four forms
  (`SN13`'s columns, `docs/arcs/parts/shrednet-SN13.md:329-337`), at about
  0.5 s each by the timings above; the lists are read from the files'
  `(ports …)` clauses, which `E379`'s heads census keeps to `import` and
  `profile` heads.
- **Forbids:** a surplus crossing (X1 caught), and a dropped one (load).
  Each later joiner (`N3`, `SN43`, `TI2`) is read from the file when it lands,
  with no gate edit.

**Shape B: the compiler prints the crossings a composite names.** A mode of
`chirality check` emitting `pg-names` over `sig-globals`, compared with each
list, four runs.
- **Costs:** an edit to compiler source (`lib/typing/port-gate.chiral` or the
  front end), a promotion and its generations, for a test-only output.
- **Forbids:** what A forbids.

**Shape C: grep each kind module's source for crossing names.**
- **Costs:** a second reader of what a def names, beside `E261`'s walk over
  stored bodies (`port-gate.chiral:47-67`); a name in a comment or a string
  counts, and a crossing reached through an imported helper module, such as
  `nb-poll` through `runtime/poll` (`SN13` §2, `:137`), does not.
- **Forbids:** less than A, and it can disagree with the gate it audits.

### The element

**Shape E1: its own element.** A gate element after `E379`, with its own
phase, SPEC and audit, as `SN11` minted `E355` apart from `SN10`'s `E354`
(`docs/elements/catalog.md:786`).
- **Costs:** `E379` ships with a gate that no non-narrowing form fails
  (delta 3) until a second element builds; two phases import the same
  protocol files; two SPECs state the same columns.
- **Forbids:** nothing E2 allows. `E355` differs: it judges `E354`'s fields
  against an authority outside both, the budget table of [[banks/wire]]
  Shard 6, which crypto rows also answer to (requirement 3). This gate has no
  authority outside `E379`'s files and `E261`.

**Shape E2: folded into `E379`'s conformance gate.** The rows join
`E379`'s phase; the row maps to `E379` and mints nothing.
- **Costs:** `E379`'s SPEC carries about 300 more lines of plan and gate;
  its catalog row's gate text grows; `SN14` assigned these rows away from
  `E379` (`shrednet-SN14.md:48-49`, decision 12 at `:311`), so the fold is a
  revisit of `E379`'s SPEC and catalog row with this design the trigger.
- **Forbids:** an `E379` build whose forms do not narrow.

## 5. The call

**Shape A, folded by E2.**

A, because it measures the surplus direction with the gate the row names,
the way requirement 2 states it (*"refused at check time by `E261`"*), at no
compiler edit; B buys the same answer with a promotion of compiler source for
a test output, and C reads a second account of what a def names.

E2, because [[decisions/decision-design-before-mint]] places *"the
conformance gate"* in the post-mint SPEC of the element it gates
(`docs/decisions/decision-design-before-mint.md:108-116`), and the refusal
rows and the census are the conformance of `E379`'s four forms and nothing
else. The census and the forms constrain each other, so one element covers
both (`.claude/skills/element-design/SKILL.md` §6). Without the fold, `E379`'s
gate cannot fail on narrowing, the case `docs/definitions/working-discipline.md:97-100`
names: a check that passes by looking at nothing.

### The rows, in Phase 4's manner

Every row is `check`'s form (`tools/test/profile-target.sh:47-60`): exit and a
substring. A refusal greps `E261`'s Reason with the def's name where the def is
fixed by the fixture, and the profile's name alone where the def is a kind
module's, since `E261` names the first offending def in stored order
(`port-gate.chiral:22-25`), which `E357`'s layout fixes and this gate must not.

| # | fixture | want |
|---|---|---|
| NG1 | under `stream-protocol`, `compile-main` calls `nb-sock-connect-in` | 1, `def compile-main names crossing nb-sock-connect-in outside the port set of profile stream-protocol` |
| NG2 | under `tether-protocol`, `compile-main` calls `sock-connect` | 1, the same text at `sock-connect`, `tether-protocol` |
| NG3 | under `stream-protocol`, `compile-main` calls `pool-create` | 1, at `pool-create`, `stream-protocol` |
| NG4 | under `pool-bus-protocol`, `compile-main` calls `nb-sock-connect-in` | 1, at `nb-sock-connect-in`, `pool-bus-protocol` |
| NG5 | under `connection-protocol`, `compile-main` calls `socketpair` | 1, at `socketpair`, `connection-protocol` |
| NG6 | `stream-protocol` beside an import of `pool-bus.chiral` | 1, `outside the port set of profile stream-protocol` |
| NG7 | `tether-protocol` beside an import of `stream-link.chiral` | 1, `outside the port set of profile tether-protocol` |
| NG8 | a stream root applying `node-link-bus` to its table at `Unit` | 1, `load:` |
| NW1 | under `connection-protocol`, `compile-main` calls one def of `sock-link`, `stream-link` and `pool-bus` (and `SN29`'s module when it lands) | 0 |

Twins: NG1 to NG4 each have a twin with the same body under
`connection-protocol`, exit 0; NG5's twin declares no form, exit 0; NG6 and
NG7's twins are NW1. NG8's twin applies the bus maker to a table at
`(BusHandlesVec …)`, exit 0.

### The censuses

- **Drop-one.** For each of the four protocol files and each crossing its
  `(ports …)` clause lists, a root importing the file and declaring
  `(profile <p> (ports <list less c>) (target base-connection))` is refused
  naming `c` and `<p>`. **One pinned exception:** `nb-sock-connect-in` in
  `tether-protocol` and `connection-protocol` is admitted until `SN29`'s
  module lands (`SN14` decision 12); the pin names it, so its flip to refused
  is a red row `SN29` turns green by editing the pin.
- **Load.** Each protocol file checks, exit 0: every crossing its modules name
  is listed. `E379`'s own row (`docs/elements/catalog.md:810`, *"each file
  loads"*), cited and not repeated.
- **Union.** The set of the three kind files' lists equals
  `connection-protocol`'s; each side's surplus named on a red.
- **No kind module declares a form**: no `(profile` head in `hop-table`,
  `sock-link`, `stream-link`, `pool-bus` (`SN13` decision 11, `:372`).

### The mutants that run

| # | mutant | reddens |
|---|---|---|
| M1 | a `lib` copy whose `stream-protocol.chiral` lists `pool-create` too | NG3, and the drop-one row for `pool-create` under `stream-protocol`; the union stays green, `pool-create` being in `connection-protocol`'s list |
| M2 | a `lib` copy whose `pool-bus-protocol.chiral` drops `fd-dup` | the `pool-bus-protocol` load row, every row importing it, and the union (`fd-dup` in `connection-protocol`'s list alone) |
| M3 | a `lib` copy whose `connection-protocol.chiral` drops its `pool-bus` import | its drop-one rows for the twelve pool-bus crossings; NW1 at load |
| M4 | the compiler leg `port-gate-off` of `tools/test/profile-target.sh:344` | NG1 to NG7, every drop-one row; NG8 and the twins stay green |

M1 to M3 run as `crypto.sh` runs its library copy, with no compiler build;
M4 is one `mutant_build`. Each pins its full red set, Phase 4's rule
(`tools/test/profile-target.sh:223-231`).

### Decisions

| # | decision | disposition | basis |
|---|---|---|---|
| 1 | the row folds into `E379`'s conformance gate; it mints nothing and maps to `E379` | RESOLVED | `docs/decisions/decision-design-before-mint.md:108-116`; the skill's §6 rule on parts that constrain each other; `docs/definitions/working-discipline.md:97-100`; §4's E1 against `E355`'s outside authority |
| 2 | the surplus census is drop-one through `E261`, beside each file's load | RESOLVED | probes D1, D2, X0, X1; §4 Shape A |
| 3 | the lists are read from the protocol files, never restated in the gate | RESOLVED | `SN13` decision 12 (`shrednet-SN13.md:373`): the base is fixed by its modules' census and never as the union, so a second copy of the columns would be a third statement; `E379`'s heads census keeps each file to `import` and `profile` |
| 4 | the refusals are `SN13` item 3's four, plus `connection-protocol` reaching `socketpair`, plus two at module grain | RESOLVED | `shrednet-SN13.md:397-405`; decision 6 (`:367`) puts `socketpair` in no set, so the base form has an outside crossing too; K1 and F3 (`:86`, `:110`) are the module-grain shape |
| 5 | every refusal has an accept twin that differs only in the form | RESOLVED | `E354` SPEC `:80`; `E357` SPEC `:257-264` |
| 6 | `nb-sock-connect-in`'s drop-one rows are admitted and pinned until `SN29`; the flip is `SN29`'s | RESOLVED; the flip DEFERRED(`shrednet/SN29`) | `SN14` decision 12 (`shrednet-SN14.md:311`), decision 7 (`:306`) |
| 7 | `N3`'s, `SN43`'s and `TI2`'s crossings need no gate edit when they join a column | RESOLVED | decision 3: the gate reads the file; `SN14` decision 6 (`:305`) |
| 8 | "compiles" is `check`, which emits, with NW1 calling into every kind module so emit lowers each | RESOLVED | `bin/chirality:160-185` |
| 9 | M4 reuses Phase 4's `port-gate-off` edit; no new compiler mutant | RESOLVED | `tools/test/profile-target.sh:340-348`; only `E261`'s Reason names a def (`:125-131`) |
| 10 | the module-grain rows grep the profile's name alone | RESOLVED | `port-gate.chiral:22-25`: the first def in stored order is named, fixed by `E357`'s layout |

### What the call fixes for other rows

1. **`E379`:** its SPEC's gate gains §5's rows, censuses and mutants, and its
   catalog row's gate text grows (§6). The SPEC was a scaffold at this run.
2. **`SN14`:** *"The mutants and the union census are `SN15`'s"*
   (`shrednet-SN14.md:48-49`) and decision 12 (`:311`) read as `E379`'s gate.
3. **`SN29`:** when its module lands, it joins NW1's calls and flips decision
   6's pin, in `E379`'s phase.

## The position

This row adds no crossing, parser, index or decoder in a program. It is the
gate holding [[banks/attack-position]] Shard 7's class *"a call the program's
effect row did not grant"*, CWE 862 (`docs/banks/attack-position.md:238`), for the four
protocols, in both directions: a crossing outside a form is refused (NG1 to
NG7), and a form granting more than its modules name is refused (drop-one, M1).
The second direction, a grant wider than the code's use, is CWE 250's
neighbourhood, execution with unnecessary privileges; the bank's Shard 7 names
862 alone. No sweep is owed, since no primitive in an exposed position is
designed.

## 6. The mint packet

- **Elements:** none. The row folds into `E379` (decision 1). After the design
  audit passes, the roster row's `element` reads `E379` and its state follows
  `E379`'s; `--mint` does not run.
- **Band:** none drawn.
- **Catalog row:** no new row. `E379`'s row (`docs/elements/catalog.md:810`)
  gains, after *"a crossing census of stream-link"*:
  `; the narrowing gate (shrednet/SN15): per protocol a fixture reaching one crossing outside its form refused by E261 in Phase 4's check form (stream reaching nb-sock-connect-in and pool-create, tether reaching sock-connect, pool bus reaching nb-sock-connect-in, connection reaching socketpair; stream importing pool-bus, tether importing stream-link), each beside an accept twin; a stream root applying node-link-bus at Unit refused at load; a program under connection-protocol calling into every kind module compiles; a drop-one census, each listed crossing removed in a narrower form refused by E261, nb-sock-connect-in pinned admitted until SN29; the union of the three kind forms' lists equal to connection-protocol's; no kind module declares a form; mutants: a form over-listing, a form under-listing, connection-protocol missing a kind import, and Phase 4's port-gate-off`
- **Ledger row:** none new; `E379`'s (`docs/elements/ledger.md:632`) stands.
- **Size:** about 300 lines added to `E379`'s build. Eighteen fixtures (NG1 to
  NG8, NW1, nine twins) at about 8 lines each, about 150 lines, on Phase 4's
  fixtures' size (`tools/test/profile-target.sh:132-161`); about 100 lines of
  gate rows, drop-one loop, list reader and union, on `check`'s form; about
  50 lines of mutant legs on `crypto.sh`'s copy (`:225-228`) and
  `profile-target.sh`'s `mut_row` (`:270-288`). About 62 drop-one checks at
  about 0.5 s each, measured above.
- **Build order:** `E379`'s, after `E357`.
- **Related:** [[arcs/shrednet-arc]], [[banks/profile]], `shrednet/SN13`,
  `shrednet/SN14`, `shrednet/SN29`, `E261`, `E357`, `E379`.

Every `E#` named is minted: `E261`, `E354`, `E355`, `E357`, `E379`. Every
roster row named exists: `SN10`, `SN11`, `SN13`, `SN14`, `SN29`, `SN43` in
`docs/arcs/shrednet-arc.md`; `native-protocol/N3`; `clock/TI2`; `canvas/G3`.

### Residue for the orchestrating session

This run wrote only this file and moved the roster row to `designed` through
`pack.py --start`.

1. **`E379`'s SPEC** is being drafted with these rows assigned away. Hand
   this design to that run before its audit, or run a revisit of the SPEC
   with this design the trigger once it lands.
2. **`E379`'s catalog row** gains §6's gate text, and **`SN14`**'s `:48-49`
   and decision 12 read as `E379`'s gate: one revisit of `SN14`, this design
   the trigger, AMEND.
3. **The roster row**, after the audit: `element` `E379`, state following
   `E379`'s. Clerical.
4. **Owed research:** the over-privilege precedent (Felt and others, CCS
   2011, Stowaway), unpinned; `pledge(2)` stays `SN13`'s.
5. **The register:** the surplus direction, a form granting a crossing no
   loaded def names (CWE 250's neighbourhood), is absent from
   [[banks/attack-position]] Shard 7, which names CWE 862 alone; offered for
   the bank and [[bug-classes]], unpinned against the CWE view.
