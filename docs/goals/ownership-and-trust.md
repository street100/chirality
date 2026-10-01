---
node: goal-ownership-and-trust
layer: navigation
related: [goals/README, arcs/ownership-and-trust-arc, secure-datum-model, bootstrap, trust-boundary, index]
status: current
updated: 2026-10-01
---

# Goal: the ownership and trust model

## The claim, and where the project makes it

- `docs/decisions/decision-scope.md`: the ownership and trust model is a
  separate track, deferred and built in its own lane, being the re-bootstrap
  climb, DDC, the secure datum model, the register root and the cascade.
- `PRINCIPLES.md` §5 and its rung table T0 through T3.
- [[secure-datum-model]], [[bootstrap]], [[trust-boundary]].
- Where the last three parts of the track are stated: the secure datum model in
  [[secure-datum-model]] §3 to §6; the register root in its §3, in
  [[bootstrap-sequence]] and in [[glossary]]; the cascade in
  [[bootstrap-sequence]], which calls itself "the cascade run once, from the
  bottom" (`docs/definitions/bootstrap-sequence.md:15-16`).

## What done means

**The track is deferred**, so these conditions state what done would mean if it
reopened. Every row in [[arcs/ownership-and-trust-arc]] is deferred by the same
author call, and the arc's coverage says so.

1. **A quorum has two legs of disjoint provenance.** Observed by
   `ddc-bad-quorum` firing on fewer than two live legs.
   [[arcs/ownership-and-trust-arc]] row `O1`.
2. **The golden object is settled.** The provisional ruling of E71, the kernel
   spec as the golden object with every executor first among executors, is
   confirmed or replaced. [[arcs/ownership-and-trust-arc]] row `O2`.
3. **The reference semantics is reached.** `lib/lowering/tal/spec.chiral` is
   imported by something on a shipping path. [[arcs/ownership-and-trust-arc]]
   row `O12`, which took over `GAP-08` on 2026-10-01.
4. **The shipped artifact carries its own re-derivation**, with no trusted
   binary in the forever story. [[arcs/ownership-and-trust-arc]] row `O3`.
5. **Each datum's type declares its layers and the compiler weaves them.**
   [[secure-datum-model]] §6 states it over the stack in §4
   (`docs/definitions/secure-datum-model.md:135-140`). Observed on a datum
   declared `confidential, register-keyed, integrity=mac`: a RAM image of the
   run holds only its ciphertext outside the declared clear window
   (`docs/definitions/secure-datum-model.md:71`), and a run mutant that flips
   one byte of it in RAM is refused on next use
   (`docs/definitions/secure-datum-model.md:103-107`). **No row on
   [[arcs/ownership-and-trust-arc]] serves this.** `E56`, which [[banks/memory]]
   assigns per-datum flow policy (`docs/banks/memory.md:223-226`), sits at
   `bridge/C4`, and that row reads it as evidence and takes no lowering
   (`docs/arcs/custody-executes-arc.md:238-241`).
6. **A split truth is one type, with a minimum rung per axis.** `PRINCIPLES.md`
   §5 and [[split-role]]: a split value whose only exit is a guarded combine,
   and a requirement naming its minimum rung per axis, with a shortfall visible
   in the type (`PRINCIPLES.md:184-196`). Observed by a run mutant that seats a
   value below its axis minimum and is refused as a typed gap, and by a
   reassembly outside the combine failing to check.
   [[arcs/ownership-and-trust-arc]] rows `O7` and `O8`.
7. **The master secret lives only in registers.** [[secure-datum-model]] §3
   and §5 (`docs/definitions/secure-datum-model.md:61-71`, `:123-126`),
   [[bootstrap-sequence]] (`docs/definitions/bootstrap-sequence.md:22-28`), and
   rung 2 of [[trust-boundary]] (`docs/definitions/trust-boundary.md:131-136`).
   Observed by a RAM image taken across a session that yields no master key
   schedule to an `aeskeyfind`-class scan, by per-layer keys derived under
   distinct labels, and by critical sections that run preemption-disabled so no
   register spill reaches RAM (`docs/definitions/secure-datum-model.md:152-153`).
   **No row on [[arcs/ownership-and-trust-arc]] serves this.** The register-root
   half of `E42` is named on this track and carried by no `OT` row
   (`docs/elements/catalog.md:172`), and `E56`'s share sits at `bridge/C4`.
   Rung 1 cannot hold it: under a preemptive kernel this tree does not control
   there is no register custody (`docs/definitions/trust-boundary.md:127-129`).
8. **The B mark is enforced by silicon, where CHERI is the target.**
   [[trust-boundary]] puts CHERI bounds in rung 2
   (`docs/definitions/trust-boundary.md:108-112`, `:131-136`), and [[glossary]]
   calls the CHERI floor optional and additive. Observed on CHERI hardware by a
   B access outside its granted bounds trapping with no software check in the
   path. [[arcs/ownership-and-trust-arc]] row `O11`.
9. **The cascade stages its judgment and freezes it.** [[bootstrap-sequence]]:
   each runtime is a compiler staging further runtimes, spawn stages a residual,
   and self-modifying code is bounded by the reflective floor
   (`docs/definitions/bootstrap-sequence.md:44-47`, `:54-55`).
   [[decisions/decision-reflective-floor]] draws the floor
   (`docs/decisions/decision-reflective-floor.md:27-35`, `:61-69`), and
   [[trust-boundary]] names it the last forgery hatch
   (`docs/definitions/trust-boundary.md:106-107`). Observed by a write to a
   runtime's judgment after install being refused, by a successor whose core
   fails certification against `kernel-spec` running only as a B-blob bounded
   by its granted ports, and by typed reflection reaching nothing below the
   floor. [[arcs/ownership-and-trust-arc]] rows `O5`, `O9` and `O10`.
10. **Each runtime carries its own broker over its own population.**
    [[bootstrap-sequence]] puts the component broker over the live population
    (`docs/definitions/bootstrap-sequence.md:52-53`), and
    [[decisions/decision-brokers]] makes it one per runtime with no global
    registry expressible (`docs/decisions/decision-brokers.md:55-64`). Observed
    by a grant to a live node lowering to a port move over an existing crossing,
    and by a global registry failing to check.
    [[arcs/ownership-and-trust-arc]] row `O4`.

The documents above carry the design. Conditions 5 to 10 were added
2026-10-01: the claim named the secure datum model, the register root and the
cascade, and no condition stated what done meant for them.

## State

**Deferred, by author call 2026-08-31.** Do not pull any of it into current
work, and do not audit its documents.

This file exists so the goal is visible without being worked. A deferred goal
with no entry reads as an abandoned one.

## Arcs

[[arcs/ownership-and-trust-arc]], opened 2026-09-02 and deferred whole. The
track's own sentence above points at three minted elements, `E53`, `E71` and
`E72`, and until now they had no place in the goal-arc-element chain to sit.
The arc holds them with the state each is actually in. Opening it schedules
nothing: every row says deferred and the arc's resume state says a session picks
it up nowhere. ⚑ **2026-10-01:** the arc's revisit homed `O4` to `O12`
([[records/ownership-and-trust]] OT-01), and its requirements still mirror
conditions 1 to 4 only.

## Honest limits

Parked with the track. Nothing below is being worked.

- Conditions 5 and 7 have no row. The track names the per-datum weave and the
  register root, and the elements that carry them sit on other arcs or on
  none.
- The arc's `O6`, the proof-presentation layer (`E46`), serves no condition
  here. Its open edge 10 makes "do what you can, named" legible to an auditor,
  and the claim's documents state the shortfall as a fact in the type
  (`PRINCIPLES.md:191-196`) and name no renderer. Where the row belongs is the
  arc's question.

- The datum-model threat split: DMA write is in scope and CPU code execution is
  out, and on no-IOMMU hardware write subsumes execution.
- `docs/definitions/bootstrap.md` (the re-bootstrap climb) and
  `bootstrap-sequence.md` (the runtime on-ramp) are two unrelated concepts
  sharing a word. `bootstrap.md` cites three paths that are stale post-hoist:
  `scaffold/lib/climb.chiral`, `examples/refs/`, and `docs/tal-spec.md` (four
  times, as the golden object; it is `docs/definitions/tal-spec.md`).
