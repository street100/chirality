---
node: decision-fixpoint-phase
layer: decision
related: [records/author-calls, arcs/lowering-and-emit-arc, goals/self-hosting, goals/enforcement, working-discipline, decisions/decision-census-gates, index]
status: draft
updated: 2026-10-03
---

# Decision: the fixpoint compare's phase is `lowering-and-emit/LE24`, in Phase 11's slot

Derived 2026-10-03 under `.planning/protocol/reconcile.md`, verdict `DISSOLVED`.
It is `draft` until the check run that follows every dissolution has tried to
revive an eliminated option, and the author keeps a veto
([[records/author-calls]], the row titled *"Where the fixpoint compare's phase
sits"*).

## 0. The fork

**Which arc's requirement does the phase serve that runs the BUILD RULE's
fixpoint compare?** The compare is the command block at
`docs/definitions/working-discipline.md:23-45`: regenerate the blob, build two
generations, check each non-empty, `cmp` them, and iterate when emission
changed. No phase runs it. `tools/test/run-tests.sh:433` lists Phase 11 as not
ported, with the reason *"no committed blob artifact to cmp against"*, and the
compare takes no committed blob. `1ee6990` drew `LE24` to hold it and left the
placement to the author.

The run did not find the 2026-09-28 reading the queue records
(`.planning/DISPATCH-QUEUE.md:338`, *"the author read the compare as a manual
step of the BUILD RULE"*, unconfirmed) in the author's words. `records/`,
`.planning/` and `git log` were searched for it, so the verdict is not `RULED`.

## 1. The options

| | option |
|---|---|
| a | `lowering-and-emit/LE24` holds it, serving that arc's requirements 1 and 3 |
| b | a new arc holds it, either over self-hosting conditions 1 to 3 or over the emitted artifact as a fifth subject |
| c | `enforcement` holds it, under a requirement added for it |
| d | no phase. The compare stays a step a person runs under the BUILD RULE |
| e | a phase in `tools/test/run-tests.sh` that no roster row owns |

## 2. The eliminations

**(d) is out on three standing rulings and one principle.**

- `records/author-calls.md:106`, ruled 2026-09-17: *"the compare owes a phase"*,
  and *"a phase that builds two generations from one blob and compares them is
  what moves these conditions to gate-held"*.
- `records/author-calls.md:549`, ruled 2026-10-03: an ungated check sits below
  *"the first basic layer of verification"*, and cost picks a tier and never
  whether a check runs. Measured today, cost is no objection anyway (§3).
- `records/author-calls.md:541`, 2026-10-03: *"We need nothing checking
  itself"*. Under (d) the one witness that the compare ran is the session that
  changed the compiler and promotes it.
- P4 (`PRINCIPLES.md:123-131`) asks that code be safe *"not because the author
  was careful"*. A step a person must remember is the careful-author path.
  [[decisions/decision-census-gates]] reaches the same place: the author would
  *"block outright"* over leaving an iffy thing to be noticed.

**(e) is out on the arc invariant.** A phase is built under an element, and
*"An element belongs to at least one arc"* (`docs/goals/README.md:27`). The
gate row needs a requirement to serve, which is the fork itself.

**(c) is out on the enforcement goal's own words.** Its condition 1 observes
that each capability *"sits at ENFORCED, or its row says why it does not"*, with
the row's `owner` cell naming *"an existing row that builds it"* in *"the arcs
each row's `owner` cell names"* (`docs/goals/enforcement.md:27-32`). Enforcement
reads the owner. It does not build the subject arcs' phases. None of its five
conditions (`:25-39`) names the compare.

**(b) is out both ways it can be read.**

- As an arc over self-hosting conditions 1 to 3: the goal states *"Conditions 1
  to 3 carry no arc, and that is their finished shape"*
  (`docs/goals/self-hosting.md:86-90`), and the 2026-09-17 ruling held that
  vocabulary as written (`records/author-calls.md:106`). Changing it is a change
  to what a goal claims, which is the author's. `26bf3be` measured that claiming
  them raises three check AF violations.
- As a fifth subject arc: the goal's four subject arcs each roster *"the
  elements of that subject that no other arc rosters"*, and *"The seam is
  subject"* (`docs/goals/self-hosting.md:92-96`). The emitted ELF is
  `lowering-and-emit`'s subject, *"surface to ELF"* (`:105`). A second arc over
  it states one requirement twice.

**(a) survives on three facts.**

- `lowering-and-emit`'s requirement 3 is the compare word for word: *"The
  emitted artifact's identity is re-derived by a phase. Observed as a phase
  building two generations from one regenerated blob and comparing them"*
  (`docs/arcs/lowering-and-emit-arc.md:185-191`). Requirement 1 is goal
  condition 4(b)'s observation over this arc's roots (`:168-170`), and
  `prog/compiler.prog` is one.
- Phase 11 is *"resolver + build state"* (`tools/test/run-tests.sh:433`). Its
  resolver half is `E155`, rostered here as `LE17`
  (`docs/arcs/lowering-and-emit-arc.md:262`), so the slot is already this arc's.
- `LE24` claims none of conditions 1 to 3 (`:19`, `:446-454`). That the phase
  moves them to gate-held is a consequence, which is what the 2026-09-17 ruling
  asked of it.

## 3. The measurement

Run 2026-10-03 at `3ab2b57`, the command block of
`docs/definitions/working-discipline.md:26-33` into a scratch directory: blob
1.23 s at 18,091 lines, `C1` 0.74 s, `C2` 0.73 s, both 1,261,944 B, `C1 == C2`,
and `C1` byte-identical to `bin/chirality-bin`. Under three seconds.

## 4. The inspiration test

No published system has arcs, so no source tells (a) from (b) or (c). GCC,
Rust and the reproducible-builds work all run the stage compare inside the
build, which agrees with the rulings that removed (d). The verdict leans on no
outside source, so no research run is owed.

## 5. What it leaves open

- **P5's limit** (`PRINCIPLES.md:172`): `C1` and `C2` share one writer, the
  compiler's own lineage. Their agreement detects a non-converging or empty
  build. It says nothing about a fault the compiler reproduces in itself. That
  is diverse double-compilation's job, `E53` (`records/conformance-map.md:88`).
- **Promotion and commit**, gated or by hand, is its own call
  (`records/author-calls.md:557`). This note places the compare and nothing
  after it.
- **The 2026-09-28 reading.** If the author holds that the compare is a manual
  step, that is a veto of this note, and it reopens the 2026-09-17 ruling at
  `records/author-calls.md:106`.
- `LE24` is `unminted` and owes a design. Phase 11's printed blocker at
  `tools/test/run-tests.sh:433` is wrong and is that design's to replace.
