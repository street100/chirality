---
node: goal-alarm-response
layer: navigation
related: [goals/README, arcs/alarm-response-arc, goals/own-web, goals/key-custody, goals/enforcement, bug-classes, error-and-alarm, secure-datum-model, records/author-calls, status-ledger, index]
status: current
updated: 2026-11-22
---

# Goal: bad input and a detected failure are answered on one ladder, and every answer resets to safe

## The claim, and where the project makes it

This goal is the author's ruling of 2026-11-22, made in session at
[[records/author-calls]] `:823`, answering whether the alarm-response arc gets a
goal of its own whose conditions are parts of own-web condition 3, key-custody
condition 9 and enforcement condition 1, the last through two bug classes the
arc owns. The author's word: *"yes"*. The goal claims no ambition of its own
beyond those parts; each condition below is a part of a parent's condition, and
the parent's observation is the authority for what is seen.

The rulings that make the claim, each quoted on its own subject and no further:

- [[records/author-calls]] `:819`, whether the bad-input response ladder is one
  general primitive set in the alarm system, the supervisor its first consumer
  and shrednet next: *"golden"*.
- `:820`, how a port's evidence budget refills after bad input: *"rotate,
  manual, over time and etc. all as options. canonical gets rotate and manual is
  just constant and a triggered thing"*. The reading of the last clause that row
  gives, a manual refill in every profile, is marked there as the session's.
- `:821`, the response ladder of `:819`, every rung, choosing (b), both kinds of
  bad input climbing the whole ladder: *"b but this whole thing needs to built
  to handle being atomic enough to reset to safe on failure modes. We can't have
  shit shooting itself. I would rather cpu and ram work to brute force against
  attacker activity and ensuring safe state than what we have now"*.
- `:822`, whether a channel's forgery count survives rotation: yes, kept over
  the connection's whole life, rotation never refilling it.

Text already in the tree that the rulings stand on:

- [[error-and-alarm]] `:43-47`: an alarm's handler is a counter effect from a
  named set, re-key, re-derive, relocate, repair, quarantine, halt. The ladder
  lives in that set (`:819`).
- [[secure-datum-model]] `:114-116`: on detected tamper, a re-key, re-derive or
  relocate, claimed to invalidate an attacker's progress. PRB-234
  (`records/lenses/problems.md:3089`) names where the claim fails for tag
  forgery, and `:822` rules the consequence.
- `docs/arcs/errors-as-values-arc.md:315`: runtime alarm semantics has no arc.
  [[arcs/alarm-response-arc]] is its home for the response to bad input.

**Why it is not a neighbour's.** `:823` weighed a condition on
[[goals/enforcement]] and a condition on [[goals/own-web]] and ruled a goal of
its own. Each parent states one side of the work and none states the whole:
own-web condition 3 asks for reach and says nothing of a bad frame,
key-custody condition 9 observes one response, and enforcement condition 1
holds the arc only through [[bug-classes]] rows. `errors-as-values/EV21` owns
the counter-effect forms that answer a failed guard inside a program; the arc
draws that boundary (`docs/arcs/alarm-response-arc.md:118-129`) and this goal
claims only the response to input arriving at a port and the reset-to-safe
property of that response.

## What done means

Three conditions, one per parent. Each names the parent condition it is part of,
the part, and the arc rows that build the part. Its observation is the parent's,
cited by line and read on that part only; the measurement of the part is the
arc's requirement cited beside it. All three hold [[arcs/alarm-response-arc]].

1. **Part of own-web condition 3: shrednet's receive path enters the ladder.**
   Parent: [[goals/own-web]] condition 3 (`docs/goals/own-web.md:43-45`), whose
   observations are its §Shrednet (`:131-150`). The part: what the receiver
   does with a frame its codec refuses or its open fails, every rung that
   frame can reach on a connection, the budgets and forgery count the
   connection carries, and rotation over a connection. Rows `AR19` and `AR20`,
   over `AR5`, `AR6`, `AR7`, `AR8` to `AR11`, `AR13` to `AR15`, gated by
   `AR18`, with the crypto lane's `AR21` and `AR22` letting `AR6` count.
   Observed: the parent's observation 1 (`docs/goals/own-web.md:133-135`) read
   on that part, measured by the arc's requirements 2 to 5
   (`docs/arcs/alarm-response-arc.md:149-175`). [[arcs/alarm-response-arc]].
2. **Part of key-custody condition 9: the response to alteration.** Parent:
   [[goals/key-custody]] condition 9 (`docs/goals/key-custody.md:219-225`).
   The part: the answer, the alarm crossing and the quarantine, and the record
   it leaves. The detection (tags, shares, the reseal, the IOMMU) is not this
   goal's. Rows `AR1`, `AR2` and `AR12`, consumed by `key-custody/KC58`
   (`docs/arcs/key-custody-arc.md:339`). Observed: the parent's first
   observation (`docs/goals/key-custody.md:220-222`) read on its answer half,
   measured by the arc's requirements 1 to 3
   (`docs/arcs/alarm-response-arc.md:144-162`). [[arcs/alarm-response-arc]].
3. **Part of enforcement condition 1: two bug classes this arc owns.** Parent:
   [[goals/enforcement]] condition 1 (`docs/goals/enforcement.md:27-31`, the
   observed cells widened to M at `:33-39`). The part, two classes, neither yet
   a row in [[bug-classes]], both owed through `alarm-response/AR23`:
   (a) bad input or a detected failure dropped with no alarm event, its measured
   instance the supervisor's two discarded arms
   (`lib/runtime/supervisor.chiral:118`, `:125`), built by `AR1` to `AR4`;
   (b) a response that leaves partial state, the reset-to-safe direction of
   `:821` stated as a class, built by `AR14`, `AR16`, `AR17` and `AR24`.
   Observed: the parent's cascade (`docs/goals/enforcement.md:28-31`) read on
   those two rows, each row's `owner` naming this arc; measured by the arc's
   requirements 1, 2 and 6 (`docs/arcs/alarm-response-arc.md:144-155`,
   `:176-181`). [[arcs/alarm-response-arc]].

Every one of the arc's 24 rows falls under at least one condition.

## Arcs

[[arcs/alarm-response-arc]], opened 2026-11-22, all three conditions.

This section carries no element rows and no roster.

## State

2026-11-22. The arc is open with 24 rows and 6 requirements; no row is
started and none is minted. Against the conditions, from the arc's measured
table (`docs/arcs/alarm-response-arc.md:74-105`), with [[status-ledger]] the
authority on rungs:

- Condition 1: no row on [[arcs/shrednet-arc]] says what the receiver does with
  a refused parcel; `E354` is specced and the AEAD open has one `op-bad` arm for
  every failure, so no caller can count tag failures apart
  (`lib/crypto/poly1305.chiral:228`).
- Condition 2: `E26` is PARTIAL (`docs/elements/ledger.md:114`): `halt` is the
  one counter effect built and the typed alarm is designed only.
  `key-custody/KC58` waits on it.
- Condition 3: the supervisor (`E42`, SEEDED) discards `time-err` and
  `poll-err` today, and [[bug-classes]] holds neither class.

Not added to [[goals/README]]: that file held another session's uncommitted
edits when this goal was written, so its row waits.

## Honest limits

- **`AR23` names one class, the goal claims two.** The roster row
  (`docs/arcs/alarm-response-arc.md:209`) registers a [[bug-classes]] row for
  input or a divergence dropped with no alarm event. Class (b), a response that
  leaves partial state, is registered by no row; widening `AR23`, or a second
  enforcement-lane row, is an amendment to the arc, owed and not made here.
- **Condition 1 rests on the arc, not on its parent.** Own-web condition 3 and
  its five observations say nothing of a bad frame, so the measurement of the
  part is the arc's requirements 2 to 5, not a parent observation. `AR19` and
  `AR20` are registered on this arc only; no row on [[arcs/shrednet-arc]] holds
  them yet (`docs/arcs/alarm-response-arc.md:229-231`).
- **Condition 2 covers the answer half of an unscheduled parent.** Key-custody
  condition 9 holds no arc file, and its detection half has no row here or
  elsewhere beyond `KC58`, which waits on `KC2` and `E26`.
- **Four rows wait on others.** `AR4` on `:816`, open, how the supervisor's
  alarm gets its answer; `AR1` on `enforcement/N62`'s crossing entries; `AR10`
  and `AR20` on `enforcement/N89`, open and unminted.
- **`:820`'s manual refill in every profile is a session reading**, marked as
  such at its row; the arc's `AR5` builds on it.
