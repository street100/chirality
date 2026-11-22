---
node: arc-alarm-response
layer: navigation
related: [arcs/README, arcs/errors-as-values-arc, arcs/shrednet-arc, arcs/crypto-primitives-arc, arcs/enforcement-arc, arcs/lowering-and-emit-arc, banks/effect-and-alarm, banks/capability, error-and-alarm, secure-datum-model, records/author-calls, status-ledger, index]
status: current
updated: 2026-11-22
---

# Arc: alarm-response, the bad-input response ladder

- goals: [[goals/alarm-response]], conditions 1 to 3, the whole goal, opened
  2026-11-22 on the author's ruling at `records/author-calls.md:823`. Each
  condition is a part of a parent goal's condition: 1 of [[goals/own-web]]
  condition 3 (`docs/goals/own-web.md:43`), shrednet's receive path entering
  the ladder; 2 of [[goals/key-custody]] condition 9
  (`docs/goals/key-custody.md:219-225`), the response to alteration, which
  `AR1` and `AR12` serve; 3 of [[goals/enforcement]] condition 1
  (`docs/goals/enforcement.md:27-31`), through two [[bug-classes]] rows this
  arc owns, owed through `AR23`: bad input or a detected failure dropped with
  no alarm event, and a response that leaves partial state. The parents'
  observations stay theirs; the goal cites them by line.
- reserved element block: **none**. Rows carry arc-local ids `AR1` and up, per
  [[decisions/decision-work-ids]], and map to an element or to `unminted`. `AR`
  followed by digits occurs nowhere under `docs/`, `records/` or `.planning/`
  outside the pinned sources (`RFC9420.txt` and `PQANONCRED.txt` carry it as
  their own text), measured 2026-11-22.
- build-state authority: [[status-ledger]]
- checklist: none. No `records/` file holds this arc's history yet.

Opened 2026-11-22 from four rulings the author made that day in session, each
quoted here on its own subject and no further:

- `records/author-calls.md:819`, the ladder is one general primitive set in the
  alarm system's counter effects, used by every port, the supervisor (`E42`,
  `E26`) its first consumer and shrednet its next. The author's word: *"golden"*.
- `:820`, how a port's evidence budget refills: *"rotate, manual, over time and
  etc. all as options. canonical gets rotate and manual is just constant and a
  triggered thing"*. The row's own reading of the last clause, a manual refill
  present in every profile beside the automatic mode, is marked there as the
  session's, not the author's.
- `:821`, both kinds of bad input (a frame failing its authenticity check, and a
  frame that passes it and is wrong) climb the whole ladder, choosing (b), with a
  direction on every rung: *"b but this whole thing needs to built to handle
  being atomic enough to reset to safe on failure modes. We can't have shit
  shooting itself. I would rather cpu and ram work to brute force against
  attacker activity and ensuring safe state than what we have now"*.
- `:822`, a channel's forgery count lives the whole connection, rotation never
  refills it, its limit the cipher's published forgery bound, reaching it closes
  the connection; every other budget follows `:820`.

`:816`, ruled (d) 2026-11-22 after this arc opened: the supervisor writes
`E26`'s typed alarm to the resident's own socket and keeps looping, the answer
arriving through `poll`.

## Why this arc exists

The rulings make one primitive set of what each port would otherwise improvise:
when input at a port is bad, the response is scoped to what is proven bad and
climbs a ladder from smallest to largest. Drop the frame with the channel kept;
record it, every drop an alarm event; throttle; challenge, RFC 5961's (FD-245
§3); attenuate the peer's rights; rotate, a re-key or a fresh channel end with
the old end dead; quarantine; restart within a budget; halt. Each channel spends
evidence budgets as bad input arrives, and every rung is atomic enough that a
failure inside it lands the channel in a safe state (`:821`).

Runtime alarm semantics has no arc (`docs/arcs/errors-as-values-arc.md:315`),
and `:819` says its home is owed. This arc is that home for the response to bad
input and for the typed alarm it rides on (`E26`, PARTIAL). It holds when the
supervisor and shrednet's receive path both answer bad input through the one
set, every rung's post-state is a declared safe state under injected failure,
and the forgery count survives rotation under a gate that reddens when it does
not.

## What the tree already holds

Measured 2026-11-22, bank first: [[banks/effect-and-alarm]] and
[[banks/capability]] hold the shards.

| group | what exists today | where | rung |
|---|---|---|---|
| alarm | an alarm is a typed effect on the membrane, and its handler is a counter effect from a named set: re-key, re-derive, relocate, repair, quarantine, halt. Drop, count and challenge are not in the set (FD-245, "What this means for the tree") | `docs/definitions/error-and-alarm.md:17-23`, `:43-47` | DESIGNED |
| alarm | loudness is port-graph reachability, no ambient broadcast; an alarm reaches the holders of ports to N | `docs/definitions/error-and-alarm.md:83-88` | DESIGNED |
| alarm | recoverable or fatal is which `KontMsg` constructors the handler is offered | `docs/definitions/error-and-alarm.md:57-61`; `lib/runtime/supervisor.chiral:34` | SEEDED |
| alarm | the effect row on the Pi: carrier, `Region` kind, row variables, order, join | `E39`, ledger `docs/elements/ledger.md:116`; Phase 58 | GATED, UNPROVEN at the row; crossing entries and removal are `enforcement/N62`'s (`docs/arcs/enforcement-arc.md:616`), unbuilt |
| alarm | the typed alarm: unbuilt; `halt` is the one counter effect built, a crossing beside `exit` | `E26` PARTIAL, `docs/elements/ledger.md:114`; `lib/ports/process.port:14`; `docs/banks/effect-and-alarm.md:174-178` | `halt` IMPLEMENTED; the typed alarm DESIGNED |
| alarm | a handler is the process at the other end of the port; an abort discharges by a synthesized cancel over the captured inventory, checked by the linearity judgment | `docs/decisions/decision-effect-facets.md:53-71` | DESIGNED for handlers; the cancel's linearity check is the kernel's, built |
| supervisor | the supervised loop: one blocking point (`poll`'s timeout folds the nearest deadline), one unit per tick, `SockVec` and `Clock` threaded on every arm, `apply-kont` re-arms forward or cancels | `lib/runtime/supervisor.chiral:44-64`, `:84-88`, `:114-139`; `E42` built, `docs/elements/ledger.md:117` | SEEDED: reached only from fixtures (`docs/arcs/key-custody-arc.md:124`); `prog/samples/e42_supervisor_accept.prog` is on Phase 7's known-fail list (`tools/test/run-tests.sh:182`) |
| supervisor | three defects the ladder meets first. `supervise-step` discards `time-err` (`:118`) and `poll-err` (`:125`) while their comments say *"its own alarm"* and *"supervisor alarm"*; `fd->index` is identity (`:104`), so a ready fd is dispatched as a `SockVec` index; `notify` is a stub extern with no routine (`:78`), deleted under `:816` (d): `lowering-and-emit/LE84` element 3 lands the non-blocking write and `AR4` the rewrite (`docs/arcs/parts/lowering-and-emit-LE84.md` §4.2, LE-41) | `lib/runtime/supervisor.chiral` | SEEDED |
| supervisor | delivery prior art: Erlang, seL4 with Microkit, E and Linux deliver a fired timer one way and the owner re-arms; none has the firing side wait | FD-244, `records/findings.md:6879` | research |
| evidence | the ladder's published rungs: drop without reply keeping the association, count failures against an AEAD limit (DTLS 1.3 per key, QUIC per connection across keys), challenge ACK throttled, caretaker revocation of one facet, OTP's MaxR in MaxT then escalate, close | FD-245, `records/findings.md:6893` | research |
| evidence | a re-key is claimed to invalidate an attacker's progress; against tag forgery there is none, and `:822` ruled the count survives rotation | `docs/definitions/secure-datum-model.md:113-116`; PRB-234, `records/lenses/problems.md:3089` | DESIGNED; the claim is the open problem |
| evidence | the AEAD open: one `op-bad` arm for a short blob, a bad key or nonce, a tag mismatch and a length mismatch alike, so a caller cannot count tag failures apart; the tag comparison is shaped for constant time by `te-fold` | `lib/crypto/poly1305.chiral:228`, `:232-239`, `:245-258` | SEEDED, gated by `tools/test/crypto.sh`, no shipping importer |
| evidence | the failed-verification cap as a stated number per AEAD | `crypto-primitives/K58` (`docs/arcs/crypto-primitives-arc.md:1223`, AEADLIMITS:500); constant time is `K54`'s (`:1205`) | DESIGNED, both rows `designed`, unminted |
| evidence | a budget that ends a run: fuel, the time or fuel budget class | `docs/definitions/bug-classes.md:76`; [[arcs/unknown-program-arc]] | DESIGNED |
| rungs | revocation is a customer of the alarm system: a revoked port is dead and its next crossing raises an alarm | `docs/banks/capability.md:229-247`, C2 at `:329-339` | DESIGNED |
| rungs | attenuation is refinement entailment over a porttype's index, not yet wired to grant narrowing | `docs/banks/capability.md:341-349` | SEEDED (the entailment is built, the wiring is not) |
| rungs | the revocable capability through a caretaker forwarder its minter can cut | `enforcement/N89` (`docs/decisions/decision-capability-model.md:40-62`, `:119-123`) | open, unminted |
| rungs | the counter effects beyond `halt` for a failed guard: resume with a fallback, cancel a scope through `E82`, restart under `E42`, quarantine, each under `N76`'s one proof | `errors-as-values/EV21` (`docs/arcs/errors-as-values-arc.md:338`); `EV20` (`:337`); `enforcement/N76` designed (`docs/arcs/enforcement-arc.md:1676`) | open, unminted |
| rungs | a cleanup that completes on the refusal path as on the end path: a bounded run's cgroup removed by the surviving runner either way | `E257`, `docs/definitions/status-ledger.md:251`; Phase 59 | ENFORCED by its nineteen mutants |
| consumers | shrednet's parcel codec refuses a malformed parcel by arm, and nothing says what the receiver does with the refusal; the emission schedule sends one parcel per slot, real or idle; revocation by the endpoint ceasing to honour; the AEAD seal on the frame | `E354` SPEC (`docs/elements/specs/E354-parcel-codec-every-parcel-header-SPEC.md:64`), `shrednet/SN9` (`E347`), `SN26`, `SN30`, `SN48` (`docs/arcs/shrednet-arc.md:177`, `:194`, `:198`, `:217`) | specced (`SN9`, `SN10`), open (`SN26`, `SN30`, `SN48`) |
| consumers | the response to alteration in custody: refused, an alarm crossing, quarantined, rebuilt from shares | `key-custody/KC58` (`docs/arcs/key-custody-arc.md:339`), waits on `E26` | open |

No shard holds a per-channel evidence budget, a drop rung, a throttle, a
challenge, or a reset-to-safe property over a response. Those are new; every
other rung binds or connects a shard above.

## What is missing, and its structure

| group | owns |
|---|---|
| G1 alarm event | the typed alarm `E26` completed as a crossing, the record that makes every drop an event, and how an alarm reaches the resident (`:816`) |
| G2 evidence | per-channel budgets counted by kind, the forgery count over the connection's life, and refill as profile options |
| G3 rungs | drop, throttle, challenge, attenuate, rotate, quarantine, restart within a budget, halt, each a counter effect in the one set |
| G4 the climb and its law | one total function from budget state and input kind to the next rung, and the reset-to-safe law every rung satisfies |
| G5 consumers | the supervisor first, shrednet next; crypto's open telling tag failure apart; the bug class that makes the property owed |
| G6 gates | the ladder phase and the fault-injection phase, with mutants |

**The boundary with `errors-as-values/EV21`, decided here.** `EV21` owns the
counter-effect forms that answer a failed guard, a check inside the program
(`docs/arcs/errors-as-values-arc.md:338`): resume with a fallback, cancel a
scope, restart under `E42`, quarantine, each proved under `enforcement/N76`.
This arc owns the response to bad input at a port, evidence that arrives from
outside: the budgets, the climb, and the rungs `EV21` does not name (drop,
record, throttle, challenge, attenuate, rotate). Where both name a rung,
restart and quarantine, the form is `EV21`'s, defined once; this arc's `AR12`
and `AR13` call that form and add only the per-channel budget and the
escalation. `halt` is built and shared. This arc takes no `EV` row, and `EV20`
consumes `AR1`'s typed alarm as `EV21` consumes `AR16`'s law if `N76`'s proof
and this law turn out to be one statement, which `AR24` asks.

### The edges that run against the order

| edge | direction | what crosses |
|---|---|---|
| G4 -> G3 | against the numbering | the reset-to-safe law constrains every rung's form; a rung designed before `AR16` is redesigned against it, so `AR16` is designed first |
| G3 -> G2 | against the numbering | rotation is the canonical refill (`:820`), so a budget's refill is defined by a rung, and the forgery count is defined by what rotation does not touch (`:822`) |
| G5 -> G1 | against the numbering | the supervisor's discarded `time-err` and `poll-err` are the first events the record must hold, and `:816`'s ruling on delivery fixes the crossing's shape; the first consumer shapes the substrate |
| G5 -> G2 | against the numbering | the forgery count cannot count until the AEAD open tells a tag failure from malformed input (`AR21`) |
| outside -> G1 | from `enforcement/N62` | the typed alarm needs crossing entries in the row; `N62` holds them |
| outside -> G3 | from `enforcement/N89` | attenuate and rotate's dead old end rest on the revocable capability |

## REQUIREMENTS

1. **One set, every port.** The ladder is one module in the alarm system, and a
   port answers bad input only through it. Observed: the supervisor and
   shrednet's receive path both import it, a grep finds no second rung
   implementation under `lib/`, and no arm of `supervise-step` discards an error
   (today two do, `lib/runtime/supervisor.chiral:118`, `:125`).
2. **The bottom rungs: drop and record.** A bad frame is dropped with the
   channel kept, in constant time, with no reply the sender can tell from a good
   frame's, and every drop is an alarm event in the channel's record. Observed:
   a two-process phase sends a bad frame between good ones; the good frames
   after it arrive, the peer reads the same bytes it reads after a good frame,
   the record holds one event per bad frame, and a mutant that drops without
   recording reddens it.
3. **Every upper rung exists and lands its post-state.** Throttle, challenge,
   attenuate, rotate, quarantine, restart within a budget and halt are each a
   counter effect in the set. Observed: one fixture per rung shows its
   post-state (rate bounded, challenge sent and only the genuine answer acted
   on, facet narrowed, old end dead at its next crossing, channel quarantined,
   restarts stopped at the budget and escalated, process halted), each with a
   run mutant.
4. **Budgets climb, and refill as the profile says.** Each channel holds
   evidence budgets; input of both kinds climbs the whole ladder (`:821`);
   refill on rotation, by manual trigger, over time and the others are profile
   options, the canonical profile refills on rotation, and a manual refill is a
   triggered action present in every profile (`:820`, with the session reading
   it marks). Observed: the ladder phase drives N bad inputs of each kind and
   reads the rung reached at each threshold, once per refill profile.
5. **The forgery count lives the connection.** Tag failures are counted per
   connection across every key, rotation never refills the count, its limit is
   the cipher's published forgery bound, and reaching it closes the connection
   (`:822`). Observed: the ladder phase rotates mid-run and the count carries
   over; a mutant that refills it on rotation reddens; the limit is read from
   the AEAD's stated cap, not written in the ladder.
6. **Every rung resets to safe.** A failure at any step inside any rung leaves
   the channel in a declared safe state (its prior state, or a higher rung's),
   never a partial one; one channel's exhaustion changes no other channel's
   state; no rung blocks the supervisor's loop. Observed: a fault-injection
   phase fails each step of each rung in turn and checks the post-state against
   the declared set, with mutants.

## Roster

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `alarm-response/AR1` | the typed alarm, `E26` completed: an alarm value on the effect row carrying what diverged (the channel, the input's kind, the evidence `docs/definitions/error-and-alarm.md:31-37` names), recoverable or fatal by the `KontMsg` arms offered (`:57-61`), reaching only the holders of the port (`:83-88`). The home for runtime alarm semantics `docs/arcs/errors-as-values-arc.md:315` owes. Waits on `enforcement/N62`'s crossing entries | G1 | primitive | bind | 1, 2 | open | `unminted` |
| `alarm-response/AR2` | the record rung: every drop and every rung taken appends one `AR1` event to the channel's record; the record is bounded and its overflow is itself an event and a climb, so recording cannot be exhausted into silence | G1 | primitive | new | 2, 6 | open | `unminted` |
| `alarm-response/AR3` | the supervisor's own errors raise: `supervise-step`'s `time-err` and `poll-err` arms (`lib/runtime/supervisor.chiral:118`, `:125`) raise `AR1` alarms into the ladder in place of discarding them, and `fd->index` (`:104`) becomes the real map so evidence is charged to the channel it arrived on; the reattach after a service keeps the cap's index, since `mux-step` puts the serviced cap at the head (LE-41) | G5 | port | connect | 1, 4 | open | `unminted` |
| `alarm-response/AR4` | how an alarm reaches the resident and its answer returns, on `:816`'s ruling (d), 2026-11-22: the typed alarm written to the resident's own socket, no wait; silence, garbage and hangup in the answer are bad input on this ladder. This row's element rewrites `lib/runtime/supervisor.chiral`: the write in `fire-earliest`, the alarm in flight with an answer deadline, the ready arm's service step with a clock read after `poll` returns, each outcome's rung, over `AR1`'s frame and `AR3`'s address. `lowering-and-emit/LE84` element 3 lands its non-blocking send `sock-try-send` first (LE-41) | G1 | decision | bind | 1, 6 | open | `unminted` |
| `alarm-response/AR5` | the evidence budget: per channel, one count per input kind with a threshold per rung, held in the channel's state; refill a profile option over rotate, manual, over time and others; canonical refills on rotation; manual refill a triggered action in every profile (`:820`) | G2 | primitive | new | 4 | open | `unminted` |
| `alarm-response/AR6` | the forgery count: tag failures per connection across every key, never refilled by rotation, its limit the AEAD's stated failed-verification cap, reaching it closes the connection (`:822`; FD-245 §2, RFC9001:1822-1827). Closes PRB-234's ruled half | G2 | law | new | 5 | open | `unminted` |
| `alarm-response/AR7` | the drop rung: a bad frame discarded with the channel kept, the next frame read at its boundary, constant time under `crypto-primitives/K54`'s check, no reply (FD-245 §1, RFC6347:758). Where a medium's framing cannot survive the bad frame (a stream whose length field is the bad part), the row names the lowest rung that applies there | G3 | primitive | new | 2 | open | `unminted` |
| `alarm-response/AR8` | the throttle rung: the channel's accepted rate and any reply rate bounded by a profile figure indexed by the budget's state (RFC5961:664 as the published precedent, 10 per 5 s, tunable) | G3 | primitive | new | 3 | open | `unminted` |
| `alarm-response/AR9` | the challenge rung: an unverified request to tear down or resynchronise is answered by a challenge only the genuine peer can answer, throttled by `AR8`, and never acted on unanswered (RFC5961:402-408, :479-488; FD-245 §3) | G3 | primitive | new | 3 | open | `unminted` |
| `alarm-response/AR10` | the attenuate rung: the peer's held capability narrowed to a facet granting less through `enforcement/N89`'s caretaker, the narrowing discharged by refinement entailment (`docs/banks/capability.md:341-349`); the holder keeps every other capability (FD-245 §4) | G3 | port | connect | 3 | open | `unminted` |
| `alarm-response/AR11` | the rotate rung: a re-key, or a fresh channel end issued with the old end dead so its next crossing is an alarm (`docs/banks/capability.md:229-247`); refills every budget `AR5` names except `AR6`'s count | G3 | primitive | new | 3, 4, 5 | open | `unminted` |
| `alarm-response/AR12` | the quarantine rung: `EV21`'s quarantine form applied to a channel or a resident by the ladder, with the per-channel entry condition and the escalation out | G3 | port | connect | 3 | open | `unminted` |
| `alarm-response/AR13` | the restart rung: `EV21`'s restart under `E42` bounded per channel at MaxR restarts in MaxT, then escalating to the next rung (FD-245 §5, OTPSUPPRINC:251-256) | G3 | port | connect | 3 | open | `unminted` |
| `alarm-response/AR14` | the halt rung: the built `halt` (`lib/ports/process.port:14`) bound as the ladder's top, reached only after the state the reset-to-safe law declares is reached (open ends closed, secrets shredded) | G3 | port | bind | 3, 6 | open | `unminted` |
| `alarm-response/AR15` | the climb: one total function from a channel's budget state and an input's kind to the rung taken, both kinds climbing the whole ladder (`:821`), the canonical thresholds the most hardened (`:605`, `:612`), other thresholds profile options | G4 | law | new | 4 | open | `unminted` |
| `alarm-response/AR16` | the reset-to-safe law (`:821`'s direction): every rung a transaction over the channel's state, its failure at any step landing a declared safe state; no rung is a lever (one channel's exhaustion reaches no other channel, a rung's cost is bounded, no rung blocks the loop); stated and proved once over the rung form | G4 | law | new | 6 | open | `unminted` |
| `alarm-response/AR17` | the fault-injection phase: each step of each rung failed in turn, the post-state checked against `AR16`'s declared set, with run mutants | G6 | tool | new | 6 | open | `unminted` |
| `alarm-response/AR18` | the ladder phase: two processes, bad inputs of both kinds, the rung at each threshold, refill per profile, the forgery count across a rotation, the peer's view after a drop, with run mutants | G6 | tool | new | 2, 3, 4, 5 | open | `unminted` |
| `alarm-response/AR19` | **Lane: shrednet.** the receive path enters the ladder: `E354`'s decode refusals and, after `SN30`, AEAD open failures go to `AR7`; the connection (`E357`) carries `AR5`'s budgets and `AR6`'s count; `SN9`'s schedule keeps a drop invisible on the wire | G5 | port | connect | 1, 2 | open | `unminted` |
| `alarm-response/AR20` | **Lane: shrednet.** rotate on a connection: `AR11` over a shrednet connection, the old end revoked through `SN26` and the fresh end minted under `SN48` | G5 | port | connect | 3 | open | `unminted` |
| `alarm-response/AR21` | **Lane: crypto.** the AEAD open tells a tag failure from malformed input: `OpenR`'s single `op-bad` (`lib/crypto/poly1305.chiral:228`, `:245-258`) split so `AR6` counts tag failures alone, the peer seeing no difference between them | G5 | primitive | bind | 5 | open | `unminted` |
| `alarm-response/AR22` | **Lane: crypto.** the forgery bound as a value: `crypto-primitives/K58`'s stated failed-verification cap (AEADLIMITS:500) exported per AEAD for `AR6` to read | G5 | port | connect | 5 | open | `unminted` |
| `alarm-response/AR23` | **Lane: enforcement.** two [[bug-classes]] rows, `owner` naming this arc: bad input or a detected divergence dropped with no alarm event, the supervisor's two discarded arms its measured instance; and a response that leaves partial state, `:821`'s reset-to-safe direction stated as a class (`AR16`'s law, `AR17`'s phase). Both serve [[goals/alarm-response]] condition 3 | G5 | decision | new | 1, 2, 6 | open | `unminted` |
| `alarm-response/AR24` | **Lane: enforcement.** the rung form's soundness checked beside `enforcement/N76`'s guard proof: whether `AR16`'s law and `N76`'s one proof are one statement, and the kernel check either way | G5 | law | connect | 6 | open | `unminted` |

### Coverage

Run 2026-11-22.

- Every requirement is named by a row. 1: `AR1`, `AR3`, `AR4`, `AR19`, `AR23`.
  2: `AR1`, `AR2`, `AR7`, `AR18`, `AR19`, `AR23`. 3: `AR8` to `AR14`, `AR18`,
  `AR20`. 4: `AR3`, `AR5`, `AR11`, `AR15`, `AR18`. 5: `AR6`, `AR11`, `AR18`,
  `AR21`, `AR22`. 6: `AR2`, `AR4`, `AR14`, `AR16`, `AR17`, `AR23`, `AR24`.
- Every row names a requirement.
- Every `origin` is defensible from the table above. The `new` rows (`AR2`,
  `AR5` to `AR9`, `AR11`, `AR15` to `AR18`, `AR23`) are the shards the table
  shows absent. `bind` rows sit on built or partial things: `AR1` on `E26`,
  `AR4` on the `notify` stub, `AR14` on `halt`, `AR21` on `aead-open`.
  `connect` rows join built or rostered pieces: `AR3` the supervisor to `AR1`,
  `AR10` `N89` to the entailment, `AR12` and `AR13` `EV21`'s forms to the
  budget, `AR19` and `AR20` shrednet's specced codec and open rows to the
  ladder, `AR22` `K58` to `AR6`, `AR24` `N76` to `AR16`.
- Rows in other lanes (`AR19` to `AR24`) are registered here naming their lane.
  No note was written on those lanes' arc files; each lane's session opens the
  matching row in its own arc or takes these.

## Resume state

Opened 2026-11-22, 24 rows, none started, 6 requirements, every requirement
covered. The goal is [[goals/alarm-response]] (`records/author-calls.md:823`).
The [[arcs/README]] row landed in `67e25525`. PRB-234's `owner` points here.
Requirement 6 now also names `AR23`, whose second class is the partial-state
response. All three edits 2026-11-22, after the run that opened the arc. The first design is `AR16`, by the edge G4 -> G3; `AR4` waits on `:816`,
`AR1` on `enforcement/N62`, `AR10` and `AR20` on `enforcement/N89`.
