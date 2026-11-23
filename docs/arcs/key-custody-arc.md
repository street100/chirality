---
node: arc-key-custody
layer: navigation
related: [arcs/README, goals/key-custody, status-ledger, index, arcs/crypto-primitives-arc, arcs/custody-executes-arc, arcs/memory-discipline-arc, arcs/native-protocol-arc, arcs/ownership-and-trust-arc, arcs/chirality-machine-arc, banks/evidence-and-split, banks/memory, banks/capability, banks/effect-and-alarm, decisions/decision-deployment-custody, decisions/decision-grade-factors, decisions/decision-effect-facets, decisions/decision-quorum-store, decisions/decision-scope, decisions/decision-work-ids, split-role, modules-custody, trust-boundary, secure-datum-model, records/author-calls]
status: current
updated: 2026-10-03
---

# Arc: key-custody

- goals: [[goals/key-custody]], all twelve conditions in the parts no standing
  arc holds, under the shape condition's five tests
  (`docs/goals/key-custody.md:103-137`): **1** "The model is consistent with
  its own rulings before any piece mints" (`:145`), **2** "Access granted is
  successful decryption under a seal that commits to its key and its binding"
  (`:152`), **3** "No whole key exists at rest, and an open is shredded at
  once" (`:164`), **4** "Factors are the unlock, and the split names its rung"
  (`:175`), **5** "Expiry is the stall's alone and is enforced by shredding"
  (`:188`), **6** "Revocation and rotation reach every lock that meets a
  stall, and a stall moves securely" (`:195`), **7** "A stall is one person on
  one device, and two stalls on one device reach nothing of each other's"
  (`:202`), **8** "Memory is compartments, sealed whenever no view is open, and
  a view is a typed crossing gated on a capability" (`:209`), **9** "Memory is
  unreadable without every crypto step, and alteration is caught and answered"
  (`:219`), **10** "The register root is one spec with two implementations held
  by one differential gate" (`:226`), **11** "A factor reaches the stall
  through its own pipeline, and every interaction process is written" (`:237`),
  and **12** "Each layer of guarantee holds what it claims and names where it
  stops" (`:244`).
- reserved element block: **none**. Rows carry arc-local ids per
  [[decisions/decision-work-ids]] spelling `KC`, for key custody:
  `key-custody/KC1` upward. `K` is taken by `crypto-primitives` and by
  `file-types`, `CU` by `custody-executes`, and the relay already spends `A`,
  `B`, `C`, `E`, `F`, `G`, `I`, `K`, `L`, `M`, `P`, `Q`, `S`, `T`, `W` and `X`
  on rulings, drafts and findings. A grep for `KC` followed by a digit over
  `docs/arcs/*.md`, `docs/goals/*.md` and `records/*.md` returns nothing,
  measured 2026-10-01 at `8abab5c`.
- build-state authority: [[status-ledger]]
- checklist: [[records/key-custody]], prefix `KS`. The findings this arc's
  first `revisit` folds in are its sixty rows, `KS-01` to `KS-60`, which carry
  the F1 to F60 of `.planning/KEY-STALL-AUDIT.md` in order: 14 `breaks`, 21
  `stale` and 25 `gap`, counted 2026-10-01 by severity cell.

**The boundary.** Five conditions lean on rows that sit on other goals' arcs,
and this arc rosters none of them. It cites them and waits on them.

| condition | the row | where | state |
|---|---|---|---|
| 2 | the AEAD, `crypto-primitives/K19` | `docs/arcs/crypto-primitives-arc.md:220` | open, `unminted` |
| 2 | the nonce discipline, `crypto-primitives/K30` | `:231` | open, `unminted` ⚑ *2026-11-22: `audited` (`docs/arcs/parts/crypto-primitives-K30.md:8`) and minted as `E414` (`docs/elements/ledger.md:667`)* |
| 2 | the key-and-context index, `crypto-primitives/K36`, and requirement 8 | `:237`, `:162-180` | open, `unminted` |
| 3 | the wipe body, `custody-executes/CU4` | `docs/arcs/custody-executes-arc.md:166` | open, `E40` |
| 3 | the zero contract pinned, `memory-discipline/M10` | `docs/arcs/memory-discipline-arc.md:109` | open, `unminted` |
| 4 | Shamir over GF(256), `native-protocol/N7` | `docs/arcs/native-protocol-arc.md:66` | open, `unminted`, example reviewed |
| 4 | the memory-hard derivation, `crypto-primitives/K34` | `docs/arcs/crypto-primitives-arc.md:235` | open, `unminted` |
| 8 | the region-indexed buffer `memory-discipline/M8` and the sandboxed seal `M9` | `docs/arcs/memory-discipline-arc.md:107-108` | open, `unminted` |
| 10 | the permutation module `crypto-primitives/K2` and the differential pattern `K15` | `docs/arcs/crypto-primitives-arc.md:203`, `:216` | `designed`; open |

`ownership-and-trust/O14` (`docs/arcs/ownership-and-trust-arc.md:67`) holds a
register root this arc's register group collides with, and `KC10` carries the
call that decides which reading stands. [[decisions/decision-scope]] defers
that track's build (`docs/decisions/decision-scope.md:32-34`) and leaves its
planning open (`:52-70`), so every row here may be designed and specced, and
every row that builds waits on `records/author-calls.md:53`.

## Why this arc exists

The spine is `PRINCIPLES.md:184-189`: *"declaring a split should be as cheap as
declaring a variable"*, and in chirality *"one type by design, a split value
whose only exit is a guarded combine-process, whose shares are move-only and
zeroed on drop, whose reconstruction is an effect, and whose verification is in
the type"*. A person's key that is born split, recombined for one operation and
shredded is that type applied to custody. The tracked decisions already rule its
shape: custody is *"per-instance `derive-not-store` with a single guarded exit"*
(`docs/decisions/decision-deployment-custody.md:55-58`), where a centre is
inexpressible (`:19-24`), and the split is a role the substrate provides whose
only exit is the guarded combine (`docs/definitions/split-role.md:21-28`). The
author's rulings carry that shape down to a lock, a key and a stall, and the goal
states them as twelve conditions under five tests (`docs/goals/key-custody.md:103-137`).

The rest of the arc follows three more principles. §3 makes a view of memory a
port: *"The port-check is the type-check"* (`PRINCIPLES.md:84-85`), with
possession and exercise as two facets (`docs/decisions/decision-effect-facets.md:90-95`)
and authority bounded by a linear capability value
(`docs/decisions/decision-grade-factors.md:155-163`). §5's ladder makes the split
name its rung and makes every shortfall a visible fact
(`PRINCIPLES.md:164-178`, `:191-198`), and §5's verb honesty keeps prevention
and detection apart (`:159-162`). §4 keeps the person's steps cheap only where
security is untouched (`:125-132`). The arc holds what no arc holds today: the
lock, the key's states, the stall's works, the factors, the bundles, expiry,
reach, compartments and views, the register root, the layers and the
interaction processes, with the research each of them owes.

## What the tree already holds

Measured 2026-10-01 at `8abab5c`. Bank first: [[banks/INDEX]] holds thirteen,
and four name this concept. [[banks/evidence-and-split]] holds the split-role
and the register root, [[banks/memory]] the zeroing and memory custody,
[[banks/capability]] revocation and the broker, and [[banks/effect-and-alarm]]
the alarm. Rungs are [[status-ledger]]'s. Where a shard has no ledger row, the
cell says so.

| group | what exists today | where | rung |
|---|---|---|---|
| the split type | the construct is a design: *"The construct itself is a seed rather than a built thing"*, and the custody-split row reads *"Vapor beyond secret seed"* | `PRINCIPLES.md:204-207`; `records/conformance-map.md:127` | DESIGNED |
| the split type | custody-split, redundancy and datum-policy are unbuilt intent | `docs/modules/modules-custody.md:13-14`, `:21-26`, `:37-43` | DESIGNED |
| the split type | the split-role, `E54`, docs-only, gated on tier auto-selection and independence. Its tier carrier is unchosen | `docs/banks/evidence-and-split.md:195-214`; `docs/arcs/ownership-and-trust-arc.md:60-61` (`O7`, `O8`) | DESIGNED |
| key | the linear `Secret`: an opaque porttype, three externs that seal, reveal and wipe it, and one greppable exit | `lib/capability/secret.chiral:21`, `:36-45` | SEEDED (`docs/definitions/status-ledger.md:207`) |
| key | `secret-seal` does no encryption: *"No crypto here: seal takes already-plaintext bytes"* | `lib/capability/secret.chiral:12-13` | SEEDED |
| key | `Secret` type-checks and does not lower. `custody-executes/CU1` to `CU7` carry the work | `docs/definitions/status-ledger.md:207`; `docs/arcs/custody-executes-arc.md:163-169` | SEEDED |
| key | zero-fill over a pool, `nb-pool-zero`, which `CU4` names as the wipe body's base | `lib/lowering/tal/sys.chiral:1109-1118`; `docs/arcs/custody-executes-arc.md:166` | zeroize-to-floor BUILD (`docs/banks/memory.md:211`, `:219-226`) |
| key | the fresh-cell zero contract is stated and its pin was cut | `lib/lowering/x64/mach.chiral:649-655`; `docs/arcs/memory-discipline-arc.md:109` | unpinned |
| lock | ChaCha20 and the Poly1305 AEAD composition, 163 and 245 lines, gated by Phase 31. The lock asks for a seal over the tree's own permutation (`.planning/KEY-STALL-LOCK.md:15`) | `lib/crypto/chacha.chiral`, `lib/crypto/poly1305.chiral`; `docs/arcs/crypto-primitives-arc.md:52-54`; `tools/test/run-tests.sh:367` | no ledger row; gated |
| lock | the permutation module is designed, and a collision-resistant digest and every layer below it are absent | `docs/arcs/crypto-primitives-arc.md:203`, `:62-64`; `docs/arcs/parts/crypto-primitives-K2.md` | DESIGNED |
| factor | Shamir over GF(256) is a reviewed example with no module. `git ls-files lib/crypto` lists two files. Plain Shamir authenticates nothing, detection takes more than the threshold of shares, and naming the share that lied takes verifiable sharing, which a decision makes residue | `docs/examples/INDEX.md:197`; `docs/examples/N07-shamir-gf256.md:55-59`, `:312-313`; `docs/decisions/decision-quorum-store.md:44-45` | example `reviewed`, no code |
| factor | the memory-hard derivation is an open row | `docs/arcs/crypto-primitives-arc.md:235` | open |
| reach | the broker builds spawn and teardown, and grant, revoke and audit have no code | `docs/definitions/status-ledger.md:205`; `docs/elements/ledger.md:237` (`E43`, `design`) | SEEDED for spawn; grant and revoke absent |
| reach | revocation as a dead port whose next crossing raises an alarm, and copied evidence re-keyed by `derive-not-store` | `docs/banks/capability.md:229-246` | DESIGNED |
| reach | nine published capability models revoke by a run-time search or a forwarder | `records/findings.md:2687` (FD-71 §2.1) | external, pinned |
| compartment | the region-indexed buffer and the sandboxed seal are open rows, and `mem-region` is reached by nothing | `docs/arcs/memory-discipline-arc.md:105`, `:107-108` | open, `unminted` |
| compartment | possession and exercise are two facets, and an alarm is a crossing | `docs/decisions/decision-effect-facets.md:30-38`, `:72-76`, `:90-95` | settled decision; the row unbuilt |
| compartment | the effect row is checked as the authority factor, bounded by a linear capability value, minted only from a port value the profile hands down. The width is reopened by M1 | `docs/decisions/decision-grade-factors.md:150-163`, `:11-20`; `E38` unbuilt (`:36-38`) | DESIGNED |
| compartment | the alarm as a typed effect is BUILD on `E26`, gated on `E39`, and *"The alarm is still not on the algebra"* | `docs/banks/effect-and-alarm.md:154-172` | BUILD |
| register | register-root custody is listed docs-only. `E42`'s supervisor is built and reached only from fixtures, and its register-root half is on the deferred track | `docs/definitions/status-ledger.md:221`; `docs/elements/catalog.md:172` | DESIGNED |
| register | the register root as *"One master secret lives only in registers"*, every per-datum key derived from it | `docs/definitions/secure-datum-model.md:61-71`; `docs/banks/evidence-and-split.md:216-238`; `docs/arcs/ownership-and-trust-arc.md:67` (`O14`) | DESIGNED |
| register | per-request-family `ioctl` crossings, the form the bridge would take | `docs/elements/ledger.md:203` (`E99`) | built |
| layer | rung 1 keeps the secret root degraded, and rung 2 moves it onto silicon | `docs/definitions/trust-boundary.md:127-136`; `docs/decisions/decision-deployment-custody.md:61-66`, `:85-88` | DESIGNED |
| model | settled: A1 to A18, L1 to L6, K1 to K8, T1 to T5. T3 settles the works list W1 to W10 | `.planning/KEY-STALL-DISCUSSION.md:23-44`; `.planning/KEY-STALL-LOCK.md:6-15`; `.planning/KEY-STALL-KEY.md:7-18`; `.planning/KEY-STALL-STALL.md:9-17`, `.planning/KEY-STALL-STALL.md:40-53` | relay, settled |
| model | proposals: the key's works, parts, states and per-work steps; drafts B1 to B20; the clock draft; the adversary list X1 to X9; the factor table F1 to F3 | `.planning/KEY-STALL-KEY.md:20-79`; `.planning/KEY-STALL-CONTENTS.md:56-114`, `.planning/KEY-STALL-CONTENTS.md:96-102`; `.planning/KEY-STALL-DISCUSSION.md:66-81`; `.planning/KEY-STALL-STALL.md:26-38`, `.planning/KEY-STALL-STALL.md:70` | relay, draft |
| model | the audit: 60 findings and 17 author questions, of which 1 and 2 are answered as K8 and L6 | `.planning/KEY-STALL-AUDIT.md:9-88`, `.planning/KEY-STALL-AUDIT.md:94-110` | relay |
| model | three open calls: `E40`'s custody build, one master secret or no root, RR-C at rung 1 | `records/author-calls.md:53`, `:79`, `:80` | `unreviewed` |

Four facts govern the roster. **No mechanism of the model is built**, and the
nearest built shard, `Secret`, seals nothing (`lib/capability/secret.chiral:12-13`).
**The model disagrees with its own rulings in fourteen places**, so a row that
rests on a draft names the draft and the audit finding beside it. **Tracked
text reads the register root as one master secret** (`docs/definitions/secure-datum-model.md:66-68`)
where A8 rules out a root (`.planning/KEY-STALL-DISCUSSION.md:34`,
`.planning/KEY-STALL-DISCUSSION.md:52`), and
`records/author-calls.md:599` ⚑ ruled it 2026-10-02: no root, with a split root handled only in ceremony. **The split's rung is
unnamed**: plain Shamir with one commitment over the recombined key sits
between T2 and T3 (`.planning/KEY-STALL-AUDIT.md:85-86`), and the tree's only
Shamir makes the T3 half residue (`docs/decisions/decision-quorum-store.md:44-45`).

## What is missing, and its structure

The order is A11's, lock then key then stall (`.planning/KEY-STALL-DISCUSSION.md:37`),
with the research and the model's consistency pass ahead of it and the
mechanisms the stall's works surfaced after it. The edges after the table are
what stop it reading as a build sequence.

| group | owns |
|---|---|
| research | a pinned `FD` row for each outside claim the goal lists as unpinned (`docs/goals/key-custody.md:375-391`), and for share refresh |
| model | the relay brought into agreement with its rulings, the adversary list ruled, the no-root reading ruled, and the stranger's scope |
| lock | sealed data holding a handle, a nonce, a ciphertext and a tag, opened under a seal that commits to its key and binding |
| key | the key's states and parts restated under K7, K8 and L6, the opened key as a linear value, and the shred that ends every work |
| stall | the works W1 to W5 and W10 on one device, what the stall holds between operations, and the gate that keeps every work local |
| bundle | the bundle as a lock, the forest of nested bundles, size classes, and an atomic reseal |
| factor | the factor set, challenge and mask, anchors, the split's rung, the factor pipeline, and the seven forks the audit left on factors |
| expiry | W8 expire and W6 extend under the stall's schedule, and the four forks the audit left on time |
| reach | W7 rotate, W9 drop, a lock brought to a stall, a stall moved, recovery, and the shared lock |
| compartment | the sealed compartment, the view as a crossing, the response to alteration, structure hiding, and DMA by direction |
| register | RR-spec, then RR-C behind its bridge and RR-native, each held to RR-spec by one gate |
| layer | G1 to G4, each holding what it claims and naming where it stops |
| interaction | I1 to I10 written with their marked steps, and the review that holds the marks |

### The edges that run against the order

| edge | direction | what crosses |
|---|---|---|
| register to key, bundle, compartment, through `KC10` | against | the no-root call is answered where the register root's text lives, `docs/definitions/secure-datum-model.md:66-68` and `ownership-and-trust/O14`, and it gates every row that derives a key: the operation subkey `KDF(m, b)` (`.planning/KEY-STALL-KEY.md:52`) in `KC16`, each compartment key derived in registers (`.planning/KEY-STALL-DISCUSSION.md:178`) in `KC56`, RR-spec's derive operation (`.planning/KEY-STALL-DISCUSSION.md:229`) in `KC62`, and revocation by re-keying (`docs/banks/capability.md:237-238`) in `KC49`. A key group designed before `KC10` is ruled derives under a reading the author may refuse |
| factor to stall | against | the factor rows constrain the unlock rows. T2 resolved a conflict the works surfaced (`.planning/KEY-STALL-STALL.md:19-38`), and B6 to B10 then replaced shares sealed under factors with masks answered per open (`.planning/KEY-STALL-CONTENTS.md:72`). So `KC31` to `KC42` decide what W1 enroll and W2 unlock are (`KC19`, `KC20`), and `KC22`'s answer on what the stall holds between operations rests on the factor set |
| every group to model, through `KC12` | against | the adversary list constrains every row's refusal, and it is a draft that grows: *"A piece design tests itself against each row and may add a row, which it states"* (`.planning/KEY-STALL-DISCUSSION.md:68-69`). X9 was added 2026-10-01 (`.planning/KEY-STALL-DISCUSSION.md:81`), after L1 to L5 and K1 to K7 were settled, and it reopened G1 (`.planning/KEY-STALL-DISCUSSION.md:40`). A row designed late can add an adversary that every earlier row's refusal must then meet |
| bundle to key | against | K8 moved the split from each lock key to the top-level bundle keys (`.planning/KEY-STALL-KEY.md:18`), so the bundle group decides which key states exist. The draft key tables still split every lock key (audit F6, `.planning/KEY-STALL-AUDIT.md:16`) |
| expiry to bundle | against | which bundle holds the time mark, and when entries off the opened path expire, constrain the forest's shape (audit F33, `.planning/KEY-STALL-AUDIT.md:43`; question 14, `.planning/KEY-STALL-AUDIT.md:107`) |
| reach to bundle | against | B9 reseals every open under a fresh bundle key and fresh masks, so a share held on another device dies at the first open it missed (audit F19, `.planning/KEY-STALL-AUDIT.md:29`). The recovery path in `KC55` constrains how `KC27` and `KC31` reseal |
| interaction to stall, factor | against | a step marked irremovable in I1 to I10 binds the work it documents (`.planning/KEY-STALL-INTERACTION.md:8-10`). G4 asks for confirmation on the device's own input and display (`.planning/KEY-STALL-DISCUSSION.md:97`), which a work designed for the host alone would lack |
| layer to register | against | the first device decides what RR-spec may assume. ARM has no `DR0` to `DR3` (`.planning/KEY-STALL-DISCUSSION.md:254`), so RR-spec is written so either a debug-register or a secure-world implementation can meet it |
| outside the arc, into lock, key, factor, compartment, register | against | `KC14` waits on `crypto-primitives/K19`, `K30` and `K36`; `KC18` on `custody-executes/CU4` and `memory-discipline/M10`; `KC31` on `native-protocol/N7` and `crypto-primitives/K34`; `KC56` on `memory-discipline/M8` and `M9`; `KC41` on `ownership-and-trust/O8`; `KC66` on `crypto-primitives/K2`. Every row that builds waits on `records/author-calls.md:53` |

## REQUIREMENTS

Six, each traced to a principle or a tracked decision, each with its observation
beside it, measured 2026-10-01.

1. **The model agrees with its own rulings and with the five shape tests before
   any piece mints.** Traced to `docs/decisions/decision-deployment-custody.md:19-24`,
   custody as the per-instance form in which a centre is inexpressible, which is
   the ground A8 and A9 stand on, and to `PRINCIPLES.md:191-198`, do what you
   can and name it. Observed as condition 1 states: a re-audit of the seven relay
   files counting zero `breaks` where `.planning/KEY-STALL-AUDIT.md` counts 14,
   every `stale` row carrying its supersession mark where it counts 21, each of
   its 25 `gap` rows closed or standing as a decision row, and each piece's
   design audit recording a verdict on A8, A9, A6, A12 and A14
   (`docs/goals/key-custody.md:108-137`). Today the counts stand and
   `records/author-calls.md:599` reads `unreviewed`.

2. **A key is whole only inside one work, and access is a successful open under
   a seal that commits to its key and binding.** Traced to `PRINCIPLES.md:184-188`,
   a split value whose only exit is a guarded combine, its shares move-only and
   zeroed on drop and its reconstruction an effect, to
   `docs/definitions/split-role.md:21-28`, linearity making the combine the only
   exit, and to `docs/decisions/decision-deployment-custody.md:55-58`, a single
   guarded exit. Observed as conditions 2 and 3 state: a lock holding only the
   opaque handle, the nonce, the ciphertext and the tag; a gate row in which an
   open under any other key or any other binding fails the tag; a scan of a
   stall's storage at rest finding no key byte outside a sealed bundle; a test
   reading a key's cells as zero after each serve; and an opened bundle built
   outside the combine failing to typecheck. Today `secret-seal` does no
   encryption (`lib/capability/secret.chiral:12-13`) and `Secret` does not lower
   (`docs/definitions/status-ledger.md:207`).

3. **Factors are the only unlock, the split names its rung, and every step a
   person takes is written with what it protects.** Traced to
   `PRINCIPLES.md:164-178`, the rung table and its rule that silent corruption
   never sits at T2, to `:191-198` and `docs/definitions/split-role.md:66-72`, a
   minimum rung per axis with a shortfall carried as a typed gap, to
   `docs/decisions/decision-grade-factors.md:160-163`, authority minted only from
   a linear port value the profile hands down, and to `PRINCIPLES.md:125-132`,
   the safe path made the cheap path. Observed as conditions 4 and 11 state: a
   top-level bundle opening only from K factor answers, a wrong answer refused
   by the commitment, the split's rung stated in its type, a password typed on
   the host held sealed from the moment it is read and derived at once, I1 to
   I10 each written with its marked steps, and a change that removes a marked
   step failing review against that mark. Today how a factor answers is the
   unsettled B6 to B15 (`.planning/KEY-STALL-CONTENTS.md:70-94`).

4. **Every work of the stall runs on its own device and reaches every lock that
   meets it.** Traced to `docs/decisions/decision-deployment-custody.md:19-31`,
   custody per instance with no centre for a work to wait on, to `:77-79`, auth
   as linear ports with no ambient authority, and to `PRINCIPLES.md:186-187`,
   shares zeroed on drop. Observed as conditions 5, 6 and 7 and shape test 2
   state: each work's effect row carrying no network crossing on the path that
   grants, refuses or shreds, so a stall with its network port absent opens,
   rotates, expires and drops exactly as it does with one; the binding and the
   commitment carrying no time; an entry past its expiry shredded at the next
   unlock before anything is served; a rotation resealing a lock brought to a
   stall and dropping the old key; a dropped key leaving every copy of its lock
   unopenable; and two people's stalls on one device reaching nothing of each
   other's. Today grant and revoke have no code
   (`docs/definitions/status-ledger.md:205`).

5. **Memory is compartments sealed between views, a view is a typed crossing
   gated on a capability, and alteration is caught and answered.** Traced to
   `PRINCIPLES.md:78-85`, the port-check is the type-check, to
   `docs/decisions/decision-effect-facets.md:90-95`, possession and exercise as two facets, to
   `docs/decisions/decision-grade-factors.md:150-159`, the row checked as the
   authority factor and bounded by a linear capability value, and to
   `PRINCIPLES.md:159-162`, the IOMMU prevents and agreement detects. Observed
   as conditions 8 and 9 state: a fixture in which code holding no capability
   for a compartment fails to typecheck when it reads it, a memory image taken
   between views holding only sealed compartments, one view unsealing one
   compartment, a run mutant that flips one byte refused at the next view with
   an alarm crossing and the compartment quarantined, every reseal changing
   every byte, and a DMA read finding sealed compartments. Today no row holds a
   sealed compartment or a view capability
   (`.planning/KEY-STALL-DISCUSSION.md:163-164`).

6. **Each layer of guarantee holds what it claims and names where it stops, and
   the register root is one spec held by one differential gate.** Traced to
   `PRINCIPLES.md:191-198`, a shortfall as a visible fact, to `:200-207`, the
   zeroing promise the machine can break, to
   `docs/decisions/decision-deployment-custody.md:61-66` and `:85-88`, register
   custody on rung 2 and rung 1 as discipline until metal, and to
   `docs/definitions/trust-boundary.md:127-136`. Observed as conditions 10 and
   12 state: at G1 a memory dump taken before or after an open, swap, a crash
   dump and another person's stall on the machine all finding sealed data;
   each layer's design carrying its does-not-hold-against cell; RR-spec
   complete before either implementation; and a gate comparing every RR
   operation's output against `crypto-primitives/K2` on the same inputs. Today
   register-root custody is DESIGNED (`docs/definitions/status-ledger.md:221`)
   and `records/author-calls.md:600` reads `unreviewed`.

## Roster

Rows that rest on a draft say so in `what` and cite the audit finding. The
fifteen open audit questions are decision rows, each in the group it governs.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `key-custody/KC1` | a `research` run: whether a duplex AEAD over the tree's permutation commits to its key and its binding, and what each of the sealed-data candidates S1 to S4 buys (`.planning/KEY-STALL-LOCK.md:15`, `.planning/KEY-STALL-LOCK.md:25-32`). Condition 2 | research | decision | new | 2 | open | `unminted` |
| `key-custody/KC2` | a `research` run: robust decoding of shares, how it names a tampered share and how many bad shares it tolerates (`.planning/KEY-STALL-DISCUSSION.md:190`, `.planning/KEY-STALL-DISCUSSION.md:205-208`; `PRINCIPLES.md:174`). Conditions 4 and 9 | research | decision | new | 3, 5 | open | `unminted` |
| `key-custody/KC3` | a `research` run: TRESOR, the x86 debug registers `DR0` to `DR3`, the cipher run in registers with interrupts off, and whether a kernel module alone keeps Linux from reading them (`.planning/KEY-STALL-DISCUSSION.md:170-183`, `.planning/KEY-STALL-DISCUSSION.md:235-239`). Condition 10 | research | decision | new | 6 | open | `unminted` |
| `key-custody/KC4` | a `research` run: what an IOMMU prevents for a device read and for a device write (`.planning/KEY-STALL-DISCUSSION.md:185-190`). Condition 9 | research | decision | new | 5 | open | `unminted` |
| `key-custody/KC5` | a `research` run: oblivious access in the ORAM family and its cost per access against the compartment count (`.planning/KEY-STALL-DISCUSSION.md:203`). Condition 9 | research | decision | new | 5 | open | `unminted` |
| `key-custody/KC6` | a `research` run: multi-key total memory encryption and SEV-SNP, what each keeps from the host (`.planning/KEY-STALL-DISCUSSION.md:154-158`). Conditions 8 and 12 | research | decision | new | 6 | open | `unminted` |
| `key-custody/KC7` | a `research` run: FIDO2's `hmac-secret` as a token's answer to a challenge (`.planning/KEY-STALL-CONTENTS.md:82`). Condition 4 | research | decision | new | 3 | open | `unminted` |
| `key-custody/KC8` | a `research` run: the Sige7 and the RK3588, its boot blob, its IOMMUs and its fit as a first device (`.planning/KEY-STALL-DISCUSSION.md:246-257`). Condition 12 | research | decision | new | 6 | open | `unminted` |
| `key-custody/KC9` | a `research` run: published schemes for refreshing or re-issuing shares so a share held on another device survives a reseal it missed, which the relay names none of (`docs/goals/key-custody.md:363-367`; audit F19, F20). Condition 6 | research | decision | new | 4 | open | `unminted` |
| `key-custody/KC10` | the no-root reading, carried from `records/author-calls.md:599`. ⚑ Ruled 2026-10-02: no root, and whatever encrypts everything is a split root handled only in ceremony, with `.planning/ROOT-AUDIT.md` listing what the ruling reaches. The question was whether `derive-not-store` means one master secret at the base (`docs/definitions/secure-datum-model.md:66-68`) or no root with each key drawn fresh (A8, `.planning/KEY-STALL-DISCUSSION.md:34`, `.planning/KEY-STALL-DISCUSSION.md:52`). One ruling closes this row and decides `ownership-and-trust/O14`. Shape test 1, condition 1. **Waits on** the author | model | decision | connect | 1 | open | `unminted` |
| `key-custody/KC11` | the consistency pass: a `revisit` of the seven relay files against A1 to A18, L1 to L6, K1 to K8 and T1 to T5 that clears the 14 `breaks`, marks the 21 `stale` rows superseded and leaves each of the 25 `gap` rows closed or standing as a decision row here (`.planning/KEY-STALL-AUDIT.md:9-88`). Condition 1 | model | law | bind | 1 | open | `unminted` |
| `key-custody/KC12` | the adversary list ruled: X1 to X9 moved from session draft to author ruling, with each row's controls fixed and every row a piece design adds recorded (`.planning/KEY-STALL-DISCUSSION.md:66-81`). Every row's refusal is checked against it. Condition 1. **Waits on** the author | model | decision | new | 1 | open | `unminted` |
| `key-custody/KC13` | audit question 16: whether A1, A2 and A4's shorter public mark and the stranger X8 stay in this model's scope or park with `crypto-primitives/K22` and R24 (`.planning/KEY-STALL-AUDIT.md:109`; F40, F46). The goal's honest limit that the coercer and the stranger have no defence (`docs/goals/key-custody.md:305-309`). **Waits on** the author | model | decision | new | 1 | open | `unminted` |
| `key-custody/KC14` | the lock: sealed data carrying an opaque handle, the nonce, the ciphertext and the tag, its binding and commitment kept in its entry in the bundle and given to the seal as associated data at open, and rotation drawing a fresh handle (L1, L3, L6, `.planning/KEY-STALL-LOCK.md:10`, `.planning/KEY-STALL-LOCK.md:12`, `.planning/KEY-STALL-LOCK.md:15`). An open under any other key or binding fails the tag. Condition 2. **Waits on** `KC1`, `crypto-primitives/K19`, `K36` | lock | primitive | new | 2 | open | `unminted` |
| `key-custody/KC15` | the lock's nonce: derived from the key, the binding and the content so no counter exists for X6 to reuse, priced against the repeat a derived nonce makes on equal content under one key. Rests on draft S4 (`.planning/KEY-STALL-LOCK.md:32`), audit F48 (`.planning/KEY-STALL-AUDIT.md:76`). Condition 2. **Waits on** `KC1`, `crypto-primitives/K30` | lock | law | new | 2 | open | `unminted` |
| `key-custody/KC16` | the key's states and parts restated under K1, K7, K8 and L6: drawn, bound, open and dropped, an inner key held whole as an entry inside its sealed parent, the binding `(p, L, e)` with no time in it, the commitment in the bundle entry, and the operation subkey's derivation. Supersedes the draft tables (`.planning/KEY-STALL-KEY.md:20-79`), audit F3, F5 to F9 and F23 (`.planning/KEY-STALL-AUDIT.md:13-19`, `.planning/KEY-STALL-AUDIT.md:33`). Condition 3. **Waits on** `KC10` for the subkey | key | law | new | 2 | open | `unminted` |
| `key-custody/KC17` | the opened key as a linear value: an opened bundle is a type only the guarded combine constructs, from K factor answers held as linear values and only on a commitment match, and every serve requires it (`PRINCIPLES.md:184-188`). Built over the `Secret` porttype (`lib/capability/secret.chiral:21`). Rests on draft B10 (`.planning/KEY-STALL-CONTENTS.md:80`), audit F52 (`.planning/KEY-STALL-AUDIT.md:80`). Conditions 3 and 4. **Owns** `records/lenses/gaps.md` GAP-31: custody's `Secret` lowers natively, so a drawn secret has a carrier that runs. Measured 2026-10-04 by `crypto-primitives/K18` probe P5, `extern does not lower: secret-seal`; the lowering itself is `custody-executes/CU1` to `CU7`'s, and this row closes the gap when its carrier runs on it. A record holding a `Secret` in a quantity-1 field is duplicable today (PRB-113), so the opened bundle is linear only once `checker-core/CK31` registers such a record linear at load. **Consumers**: `K18`'s randomness law part 4, the secret draw (`docs/arcs/parts/crypto-primitives-K18.md:228`, `:312`); `E214` and `E215`'s root key; `K55`'s one-time key carrier (`records/author-calls.md:704`). **Waits on** `custody-executes/CU1`, `ownership-and-trust/O7`, `checker-core/CK31`. ⚑ *2026-10-06: this read "Waits on `custody-executes/CU1`, `ownership-and-trust/O7`" and owned no gap until `records/author-calls.md:708` put GAP-31 into this row.* ⚑ *2026-11-22, `crypto-primitives/K63` (`E415`): the audit record's writer reopens its chain from custody at each restart, so this row owes a `Ratchet` opener over custody's sealed carrier. An opener in `keyix` from bare `Bytes` to a `Ratchet` is `E216`'s mutant MT13, which T13 refuses, and would open a chain outside any ceremony (`docs/arcs/parts/crypto-primitives-K63.md:568-572`).* | key | primitive | bind | 2, 3 | open | `unminted` |
| `key-custody/KC18` | the shred that ends every work: each work that makes a key whole zeroes its cells whatever the outcome, through `secret-wipe` (`lib/capability/secret.chiral:45`), so a test reads the key's cells as zero after each serve (K3, `.planning/KEY-STALL-KEY.md:13`; Q5, `.planning/KEY-STALL-STALL.md:63`). Condition 3. **Waits on** `custody-executes/CU4`, `memory-discipline/M10` ⚑ *2026-11-22, `crypto-primitives/K63` (`E415`): this shred reaches works that make a key whole, and the audit record's step leaves the step's `Node`, `K_i`, `M_i` and the unkept tag `t_i` as plain `Bytes` in no key type. A captor who reads the heap reads `M_j` and `t_j`, recomputes `μ_j` and cuts the tail to `j`, so the wipe of all four inside `work` is owed with `crypto-primitives/K68` and `custody-executes/CU4` (`docs/arcs/parts/crypto-primitives-K63.md:453`, `:803-805`).* | key | law | bind | 2 | open | `unminted` |
| `key-custody/KC19` | W1 enroll: create the person's stall on this device and set up its custody factors (`.planning/KEY-STALL-STALL.md:44`), one bundle forest and one factor set per person. Its mechanics are open (`.planning/KEY-STALL-STALL.md:71`). Conditions 4 and 7. **Waits on** `KC32`, `KC38` | stall | law | new | 3, 4 | open | `unminted` |
| `key-custody/KC20` | W2 unlock: K factor answers strip the masks and recombine each top-level bundle key, the commitment is checked, and expiry runs before anything is served (`.planning/KEY-STALL-STALL.md:45`, `.planning/KEY-STALL-STALL.md:51`). Rests on drafts B6 to B9, audit F36 (`.planning/KEY-STALL-AUDIT.md:46`). Condition 4. **Waits on** `KC22`, `KC31`. ⚑ 2026-10-03: the row recombined from factor answers alone. Under `records/author-calls.md:605` an unlock is a ceremony (`KC82`) whose factors are always required and include the capabilities it names (`:611`, `KC83`), and under `:617` each share it recombines sits sealed in its own compartment behind encrypted navigation (`KC31`) | stall | law | new | 3, 4 | open | `unminted` |
| `key-custody/KC21` | W3 mint: draw `m`, bind it, seal the lock, write the entry into its parent bundle, reseal the parent, and shred the whole key, with no split for an inner key under K8 (`.planning/KEY-STALL-STALL.md:46`). Rests on the draft step table (`.planning/KEY-STALL-KEY.md:71`), audit F3 (`.planning/KEY-STALL-AUDIT.md:13`). Conditions 2 and 3 | stall | law | new | 2, 4 | open | `unminted` |
| `key-custody/KC22` | audit question 11: what the stall holds between operations after unlock, nothing, factor answers for a bounded window, or the opened bundle for a bounded window (`.planning/KEY-STALL-AUDIT.md:104`; F36). Condition 3. **Waits on** the author, at `records/author-calls.md:589`. ⚑ 2026-10-03: the row offered three answers. The session proposes a fourth, awaiting the author: between operations the open compartment's key sits in the register vault and nothing of any bundle is held, each operation unwrapping down the chain in registers and shredding at its end (`.planning/ENCRYPTION-MAP.md:125-130`, `:184`; `KC89`). Under `:634` how long a compartment's key stays is a setting of its own, its availability class (`KC87`) | stall | decision | new | 2, 3 | open | `unminted` |
| `key-custody/KC23` | W4 hold: storage at rest holds sealed top-level bundles and their masks and nothing else, so a scan finds no key byte outside a sealed bundle (K2, `.planning/KEY-STALL-KEY.md:12`; `.planning/KEY-STALL-STALL.md:47`). Rests on drafts B1 to B3 and B7, audit F16 (`.planning/KEY-STALL-AUDIT.md:26`). Condition 3 | stall | law | new | 2 | open | `unminted` |
| `key-custody/KC24` | W5 serve: open the bundles on one lock's path, run one seal or open, shred whatever the outcome, and reseal what was opened (`.planning/KEY-STALL-STALL.md:48`; Q5, `.planning/KEY-STALL-STALL.md:63`). Rests on the draft step table (`.planning/KEY-STALL-KEY.md:72`), audit F4 (`.planning/KEY-STALL-AUDIT.md:14`). Conditions 2 and 3 | stall | law | new | 2, 4 | open | `unminted` |
| `key-custody/KC25` | W10 isolate: two people's stalls on one device reach nothing of each other's bundles, factors or operations, observed by a two-person test (`.planning/KEY-STALL-STALL.md:53`). The mechanism is unruled: a person field checked in the stall's code stops nothing that controls the code, audit F12 (`.planning/KEY-STALL-AUDIT.md:22`), and no author-call row holds the fork. Condition 7. **Waits on** the author | stall | law | new | 4 | open | `unminted` |
| `key-custody/KC26` | the locality gate: every work's effect row read on the path that grants, refuses or shreds, failing on any network crossing, and each work run with the stall's network port absent and compared with a run that holds it (`docs/goals/key-custody.md:115-119`). Shape test 2 | stall | tool | new | 4 | open | `unminted` |
| `key-custody/KC27` | the bundle as a lock: sealed under a bundle key, every share header and every lock's entry inside it, storage showing one sealed blob, and where a top-level bundle's own binding and commitment rest. Rests on drafts B1 to B3 (`.planning/KEY-STALL-CONTENTS.md:62-64`), audit F22 and F30 (`.planning/KEY-STALL-AUDIT.md:32`, `.planning/KEY-STALL-AUDIT.md:40`). Condition 3 | bundle | primitive | new | 2 | open | `unminted` |
| `key-custody/KC28` | the forest: bundles nest, several independent top-level bundles sit with nothing above them, the split sits at each top (K8, `.planning/KEY-STALL-KEY.md:18`), and one open touches only its path. Rests on drafts B16 and B17 (`.planning/KEY-STALL-CONTENTS.md:108-109`), audit F37 (`.planning/KEY-STALL-AUDIT.md:47`). Conditions 3 and 4. **Waits on** `KC10`, `KC38` | bundle | primitive | new | 2, 3 | open | `unminted` |
| `key-custody/KC29` | bundle shape: padding to a size class, splitting a full bundle, merging thin ones, and grouping entries by expiry so one shred takes a bundle. Rests on drafts B4 and B18 to B20 (`.planning/KEY-STALL-CONTENTS.md:65`, `.planning/KEY-STALL-CONTENTS.md:110-112`), audit F33 (`.planning/KEY-STALL-AUDIT.md:43`). Condition 3 | bundle | law | new | 2 | open | `unminted` |
| `key-custody/KC30` | the atomic reseal: a crash between writing a new bundle and shredding the old leaves exactly one bundle standing, and that bundle holds no entry W8 or W9 shredded. Audit F38 (`.planning/KEY-STALL-AUDIT.md:48`), a gap with no draft. Conditions 3 and 6 | bundle | law | new | 2, 4 | open | `unminted` |
| `key-custody/KC31` | challenge and mask: each top-level bundle holds a fresh challenge `r`, each factor answers it, storage keeps only `mask_i = share_i ⊕ o_i`, K answers strip the masks and recombine through Shamir, the commitment refuses a wrong answer, and every open reseals under a fresh key, challenge and masks. Rests on drafts B6 to B9 (`.planning/KEY-STALL-CONTENTS.md:76-79`), audit F20 (`.planning/KEY-STALL-AUDIT.md:30`). Condition 4. **Waits on** `native-protocol/N7`, `crypto-primitives/K34`, `KC33`. ⚑ 2026-10-03: the row kept only masks in storage beside the challenge. `records/author-calls.md:617` composes the split in three layers: the Shamir shares, each share sealed in its own compartment under its own key, and the navigation to a share derived under a navigation key held in registers (`KC81`, `KC62`). The session's reading, for the author to veto: a share's seal binds its id, owner, version and place, so a tampered share fails its own seal and is named, and per-share commitments become a profile choice (`records/findings.md` FD-72 surface 2). Where the masks sit in that composition is this row's to settle, and under `:605` the recombination runs inside the ceremony (`KC82`) | factor | primitive | new | 3 | open | `unminted` |
| `key-custody/KC32` | the person's factors from rung 1 to rung 2, as diverse as T2 asks (`.planning/KEY-STALL-STALL.md:15`, `.planning/KEY-STALL-STALL.md:70`), over the author's options of a memory password, a second password, a hardware token and a 2FA code. Rests on the draft table F1 to F3 (`.planning/KEY-STALL-STALL.md:30-34`), audit F18 (`.planning/KEY-STALL-AUDIT.md:28`). ⚑ Narrowed 2026-10-02: the row read as the whole factor set, and `records/author-calls.md:611` makes a ceremony's factors the person's plus the capabilities it names, so this row is the person's half and `KC83` is the set. Condition 4. **Waits on** the author | factor | decision | new | 3 | open | `unminted` |
| `key-custody/KC33` | audit question 4: what happens at a reseal to a factor that is absent, K equal to N, an absent factor dropping out, or recovery shares in a separate bundle (`.planning/KEY-STALL-AUDIT.md:97`; F20). Condition 4. **Waits on** the author | factor | decision | new | 3, 4 | open | `unminted` |
| `key-custody/KC34` | audit question 5: whether a secure element on the stolen device is an anchor (`.planning/KEY-STALL-AUDIT.md:98`; F21). Condition 4. **Waits on** the author | factor | decision | new | 3 | open | `unminted` |
| `key-custody/KC35` | audit question 6: at rung 1 with no anchor, generated passwords, a required token, or a memorable password with its offline oracle named (`.planning/KEY-STALL-AUDIT.md:99`). Condition 4. **Waits on** the author | factor | decision | new | 3 | open | `unminted` |
| `key-custody/KC36` | audit question 7: how a short, time-based 2FA code serves as a factor (`.planning/KEY-STALL-AUDIT.md:100`; F35). Condition 4. **Waits on** the author | factor | decision | new | 3 | open | `unminted` |
| `key-custody/KC37` | audit question 8: whether a factor from elsewhere may ever be required to unlock, against A9 and A12 (`.planning/KEY-STALL-AUDIT.md:101`; F34). Condition 4. **Waits on** the author | factor | decision | new | 3, 4 | open | `unminted` |
| `key-custody/KC38` | audit question 10: whether one factor set that answers every top-level bundle is a root under A8 (`.planning/KEY-STALL-AUDIT.md:103`; F37). Shape test 1. **Waits on** the author, and on `KC10`'s reading | factor | decision | new | 1, 3 | open | `unminted` |
| `key-custody/KC39` | audit question 17: which rung of `PRINCIPLES.md` §5 the stall's split sits on, plain Shamir with a whole-key commitment named as such, or per-share commitments reaching T3 (`.planning/KEY-STALL-AUDIT.md:110`; F57, F58). Condition 4. ⚑ Ruled 2026-10-03 at `records/author-calls.md:617`, registered at `:595`, where the row waited on the author: none of the options as put. The split is Shamir shares, each sealed in its own compartment under its own key, with the navigation to a share derived under a key held in registers TRESOR-style, so the split's own rung bears much less of the load (`KC31`, `KC81`). What a seal leaves is rollback, which `KC47` holds under `:619`, and the rung the type states stays `KC41`'s | factor | decision | new | 3 | open | `unminted` |
| `key-custody/KC40` | the anchor: a factor an attacker cannot produce, whose answer every check takes so nothing at rest confirms a guessed password, gated by its own retry limit where `KC34` says so. Rests on drafts B12 and B13 (`.planning/KEY-STALL-CONTENTS.md:91-92`), audit F21 (`.planning/KEY-STALL-AUDIT.md:31`). Condition 4. **Waits on** `KC34`, `KC7` | factor | law | new | 3 | open | `unminted` |
| `key-custody/KC41` | the split's rung in its type: the minimum rung per axis declared on the split value and a shortfall carried as a typed gap (`PRINCIPLES.md:191-198`; `docs/definitions/split-role.md:66-72`). Condition 4. **Waits on** `KC39`, `KC2`, `ownership-and-trust/O8` | factor | law | new | 3 | open | `unminted` |
| `key-custody/KC42` | the factor pipeline: for each factor, where its input is entered and what the host can see, with a password typed on the host held sealed from the moment it is read and derived at once (`.planning/KEY-STALL-DISCUSSION.md:102-113`). Condition 11. **Waits on** `KC32`, `KC56`, `crypto-primitives/K34`. ⚑ 2026-10-03: the row took every factor as input someone enters. `records/author-calls.md:611` makes the capabilities a ceremony names factors too, each presented as a typed key match with nothing entered (`:620`, `KC83`), so this pipeline carries the person's factors (`KC32`), and under `:605` each ends inside the ceremony's handling, register custody and an atomic section (`KC82`, `KC62`) | factor | primitive | new | 3, 5 | open | `unminted` |
| `key-custody/KC43` | W8 expire: at every unlock and before anything is served, refuse a clock earlier than the time high-water mark kept inside the sealed bundle, raise the mark, and shred every entry past its expiry, with the binding and the commitment carrying no time (K7, T5; `.planning/KEY-STALL-STALL.md:51`). Rests on the clock draft (`.planning/KEY-STALL-CONTENTS.md:96-102`), audit F10 and F11 (`.planning/KEY-STALL-AUDIT.md:20-21`). Condition 5. **Waits on** `KC46`, `KC47`, `KC48` | expiry | law | new | 4 | open | `unminted` |
| `key-custody/KC44` | W6 extend: before expiry, move the entry's expiry later in the stall's schedule with no new material, the key and the lock untouched (K7; `.planning/KEY-STALL-STALL.md:49`). Audit F13 (`.planning/KEY-STALL-AUDIT.md:23`). Condition 5. **Waits on** `KC45` | expiry | law | new | 4 | open | `unminted` |
| `key-custody/KC45` | audit question 9: what makes an extension legitimate and who may make one (`.planning/KEY-STALL-AUDIT.md:102`; F13). Condition 5. **Waits on** the author | expiry | decision | new | 4 | open | `unminted` |
| `key-custody/KC46` | audit question 12: a clock moved forward shreds everything and pins the mark (`.planning/KEY-STALL-AUDIT.md:105`; F32). Condition 5. **Waits on** the author | expiry | decision | new | 4 | open | `unminted` |
| `key-custody/KC47` | audit question 13: a whole-device restore at rung 1 undoes drop, rotation and expiry (`.planning/KEY-STALL-AUDIT.md:106`; F27). Conditions 5, 6 and 12. ⚑ Ruled 2026-10-03, where the row waited on the author: a whole-device restore is a named limit at rung 1, converted at rung 2 (`records/author-calls.md:591`). A single share put back is caught inside the system, since only the piece that unlocks knows the current freshness and unlocking requires hard-to-forge knowledge of it (`:619`). The session's reading, for the author to veto: the current version enters the key derivation inside the ceremony, and each update derives the next key and shreds the last, so an older share is sealed under a key that no longer exists (`records/findings.md` FD-72 surface 8). What a restore rolls back is the unlocker's own state, the named limit, and the session's note at `:591` names what that reopens: a factor or dedication revoked after the backup is valid again on the restored device | expiry | decision | new | 4, 6 | open | `unminted` |
| `key-custody/KC48` | audit question 14: with nested bundles, when entries off the opened path expire (`.planning/KEY-STALL-AUDIT.md:107`; F33). Condition 5. **Waits on** the author | expiry | decision | new | 4 | open | `unminted` |
| `key-custody/KC49` | W7 rotate: open under the old key, seal under a new one with a fresh handle, and drop the old (`.planning/KEY-STALL-STALL.md:50`; L6). Audit F5 and F28 (`.planning/KEY-STALL-AUDIT.md:15`, `.planning/KEY-STALL-AUDIT.md:38`). Condition 6. **Waits on** `KC10` where rotation re-keys by derivation (`docs/banks/capability.md:237-238`). ⚑ 2026-10-03: the row rotated by opening and resealing each lock. A revoke under `records/author-calls.md:636` rotates in two steps: the per-item keys re-wrapped at once under a fresh compartment key and the old one shredded, with no data rewritten, then the data re-sealed under fresh per-item keys in the background, high-value first (`KC91`) | reach | law | new | 4 | open | `unminted` |
| `key-custody/KC50` | W9 drop: from any state, shred the key's entry and any copy in memory, leaving every copy of its lock unopenable wherever it sits (`.planning/KEY-STALL-STALL.md:52`; `.planning/KEY-STALL-LOCK.md:21`). Audit F27 (`.planning/KEY-STALL-AUDIT.md:37`). Condition 6. **Waits on** `KC47` | reach | law | new | 4 | open | `unminted` |
| `key-custody/KC51` | a lock brought to a stall: the meeting at which a lock is resealed under a new key, stated so L5's "lock can talk to a stall" agrees with L3's lock as sealed data with no code (`.planning/KEY-STALL-LOCK.md:12`, `.planning/KEY-STALL-LOCK.md:14`). Audit F41 (`.planning/KEY-STALL-AUDIT.md:51`). Condition 6 | reach | port | new | 4 | open | `unminted` |
| `key-custody/KC52` | a stall moved securely: the structure a move keeps under T4 and A7, its channel carrying only what symmetric keys established in person protect (A12; `.planning/KEY-STALL-STALL.md:16`). The channel itself is later work. Condition 6, shape test 4. **Waits on** `KC54` | reach | port | new | 4 | open | `unminted` |
| `key-custody/KC53` | audit question 3: a shared lock, and one person on two devices, one key per lock, one key per person per lock, or one content key wrapped per person (`.planning/KEY-STALL-AUDIT.md:96`; F26). Conditions 6 and 7. **Waits on** the author | reach | decision | new | 4 | open | `unminted` |
| `key-custody/KC54` | audit question 15: A5's confirming with other stalls, and A7's rehome and revoke a stall, which have no mechanism (`.planning/KEY-STALL-AUDIT.md:108`; F39, F60). Condition 6. **Waits on** the author | reach | decision | new | 4 | open | `unminted` |
| `key-custody/KC55` | recovery: a path by which a person's locks survive the loss of one device, given that B9's reseal kills a share held elsewhere at the first open it missed (`.planning/KEY-STALL-STALL.md:37-38`). Audit F19 (`.planning/KEY-STALL-AUDIT.md:29`). Condition 6. **Waits on** `KC9`, `KC33` | reach | law | new | 4 | open | `unminted` |
| `key-custody/KC56` | the sealed compartment: a region whose state is sealed whenever no view is open, nesting as a hull holds decks and a deck holds compartments, each under a key of its own that the stall holds, and shredded when that key drops (A15, A16; `.planning/KEY-STALL-DISCUSSION.md:135-146`). Built over `memory-discipline/M8` and `M9`, which it does not restate. Condition 8. **Waits on** `memory-discipline/M8`, `M9`, `KC10` | compartment | primitive | new | 5 | open | `unminted` |
| `key-custody/KC57` | the view: a crossing in the effect row that unseals one compartment for one operation, gated on a capability whose grade is view, write or neither, so code holding no capability for a compartment fails to typecheck when it reads it (`.planning/KEY-STALL-DISCUSSION.md:125-131`, `.planning/KEY-STALL-DISCUSSION.md:140`; `docs/decisions/decision-effect-facets.md:90-95`; `docs/decisions/decision-grade-factors.md:150-163`). Condition 8. ⚑ 2026-10-03: the row gated a view on one capability. Under `records/author-calls.md:614` and `:620` an access passes only when the typed key match and the user's allowance both verify (`KC92`), and under `:634` a service acting for a user from outside holds a view by dedication and never the user's key | compartment | port | new | 5 | open | `unminted` |
| `key-custody/KC58` | the response to alteration: a failed tag, a share robust decoding names, or a type a run-time witness contradicts, each refused, raised as an alarm crossing, quarantined, and rebuilt from shares where shares exist, with a run mutant that flips one byte (`.planning/KEY-STALL-DISCUSSION.md:205-208`). Condition 9. **Waits on** `KC2`, and on `E26` for the alarm as a typed effect (`docs/banks/effect-and-alarm.md:161-172`) | compartment | law | new | 5 | open | `unminted` |
| `key-custody/KC59` | structure hiding: a fresh nonce at every reseal so each write changes every byte, padding to size classes, placement shuffled at reseal, and oblivious access priced (`.planning/KEY-STALL-DISCUSSION.md:195-203`). Condition 9. **Waits on** `KC5` | compartment | law | new | 5 | open | `unminted` |
| `key-custody/KC60` | DMA by direction: the IOMMU mapping no compartment to any device, and a device write caught by the compartment's tag at its next view (`.planning/KEY-STALL-DISCUSSION.md:185-193`; `PRINCIPLES.md:159-162`). Condition 9. **Waits on** `KC4` | compartment | law | new | 5 | open | `unminted` |
| `key-custody/KC61` | whether the register root comes forward to rung 1 as RR-C or stays rung 2, carried from `records/author-calls.md:600`, against `docs/definitions/trust-boundary.md:127-129`. Condition 10. **Waits on** the author ⚑ **2026-11-22: `:600` ruled.** Real register keys are rung 2 only; Linux gets a fake of RR-spec the real one swaps into. The fake's form is `records/author-calls.md:826` | register | decision | connect | 6 | open | `unminted` |
| `key-custody/KC62` | RR-spec: the register root's obligations, the first key of one unlock and the permutation state in registers only, an atomic section with interrupts off around every use, immediate overwrite, and the operations load from factor answers, seal, view, derive and shred with what each guarantees, written complete before either implementation and so either a debug-register or a secure-world implementation can meet it (`.planning/KEY-STALL-DISCUSSION.md:229`, `.planning/KEY-STALL-DISCUSSION.md:241-244`, `.planning/KEY-STALL-DISCUSSION.md:254`). Collides with `ownership-and-trust/O14`. Condition 10. **Waits on** `KC10`, `KC3` | register | law | new | 6 | open | `unminted` |
| `key-custody/KC63` | RR-C: a Linux kernel module in C on x86-64 implementing RR-spec, `DR0` to `DR3` for the key, vector registers for the state, a section with preemption and interrupts disabled (`.planning/KEY-STALL-DISCUSSION.md:230`). Condition 10. **Waits on** `KC61`, `KC62`, `KC3`, `records/author-calls.md:53` | register | port | new | 6 | open | `unminted` |
| `key-custody/KC64` | the bridge: each RR operation its own typed crossing in the per-request-family form `E99` settled (`docs/elements/ledger.md:203`), with the module a named category B hole (`.planning/KEY-STALL-DISCUSSION.md:231`). Condition 10. **Waits on** `KC63` | register | port | new | 6 | open | `unminted` |
| `key-custody/KC65` | RR-native: chirality's own kernel implementing RR-spec on metal at rung 2, after which RR-C retires (`.planning/KEY-STALL-DISCUSSION.md:232`). Condition 10. **Waits on** `KC62` and rung 2 | register | primitive | new | 6 | open | `unminted` |
| `key-custody/KC66` | the RR conformance gate: one differential gate run against each implementation, every RR operation's output equal to `crypto-primitives/K2`'s on the same inputs, on the pattern `K15` states, with a run mutant convicted (`.planning/KEY-STALL-DISCUSSION.md:233`). Condition 10. **Waits on** `crypto-primitives/K2`, and `KC63` or `KC65` | register | tool | new | 6 | open | `unminted` |
| `key-custody/KC67` | G1, the host in software: everything in host memory sealed except one operation's plaintext in the smallest buffer for the shortest window on pages never swapped, observed by a dump before or after an open, swap, a crash dump and another person's stall finding sealed data, with X9 at the moment of an open named as where it stops (`.planning/KEY-STALL-DISCUSSION.md:90`). Condition 12 | layer | law | new | 6 | open | `unminted` |
| `key-custody/KC68` | G2, the host's secure element: holds against X2 and X6 for its counter, and counts toward K for the machine owner's own stall only (`.planning/KEY-STALL-DISCUSSION.md:91`). Conditions 4 and 12. **Waits on** `KC6`, `KC34` | layer | law | new | 6 | open | `unminted` |
| `key-custody/KC69` | G3, a token the person carries: the anchor answers inside the token and keeps per-bundle freshness, and X9 still reads what is opened in host memory (`.planning/KEY-STALL-DISCUSSION.md:92`). Conditions 4 and 12. **Waits on** `KC7` | layer | law | new | 6 | open | `unminted` |
| `key-custody/KC70` | G4, a chirality stall device the person carries: storage, factors, every seal and every open on the device, open hardware, firmware from the tree's own reproducible build, its own input and display, and a monotonic counter (`.planning/KEY-STALL-DISCUSSION.md:93-100`). Sits beside [[goals/chirality-machine]] condition 12. Condition 12. **Waits on** `KC8` | layer | port | new | 6 | open | `unminted` |
| `key-custody/KC71` | I1 to I10 written in one tracked file, each process with what the person does, what each device shows, the property each step carries, and the steps that cannot be removed without losing a property marked so (`.planning/KEY-STALL-INTERACTION.md:8-25`). Each process is written once the work it documents is designed. Condition 11, shape test 5 | interaction | law | new | 3 | open | `unminted` |
| `key-custody/KC72` | the marked-step review: a check over `KC71`'s file that fails a change removing a marked step, and passes one that removes only unmarked steps (`docs/goals/key-custody.md:131-137`). Shape test 5 | interaction | tool | new | 3 | open | `unminted` |

### Coverage

Run 2026-10-01 over 72 rows and six requirements.

- **Every requirement is named by a row.** 1: `KC10` to `KC13`, `KC38`. 2:
  `KC1`, `KC14` to `KC18`, `KC21` to `KC24`, `KC27` to `KC30`. 3: `KC2`, `KC7`,
  `KC17`, `KC19`, `KC20`, `KC22`, `KC28`, `KC31` to `KC42`, `KC71`, `KC72`. 4:
  `KC9`, `KC19` to `KC21`, `KC24` to `KC26`, `KC30`, `KC33`, `KC37`, `KC43` to
  `KC55`. 5: `KC2`, `KC4`, `KC5`, `KC42`, `KC56` to `KC60`. 6: `KC3`, `KC6`,
  `KC8`, `KC47`, `KC61` to `KC70`. None is unscheduled.
- **Every row names a requirement.** Each row's `req` cell holds one, and each
  `what` cell names the goal condition or shape test it serves.
- **Every `origin` is defensible from §3.** The `new` rows each name something
  §3 measures absent: a seal over the tree's permutation, a lock form, a key
  state table under K8, a stall work, a bundle, a factor mechanism, an expiry
  mark, a reach mechanism, a compartment, a view crossing, a register-root spec
  and its implementations, a layer statement, an interaction file, and nine
  pins that have no `FD` row. `KC11` binds the audit that exists. `KC17` binds
  the `Secret` porttype and `KC18` binds the `secret-wipe` extern, both SEEDED.
  `KC10` and `KC61` connect a settled tracked text to an author ruling that
  disagrees with it. The fifteen question rows and `KC12`, `KC25` and `KC32`
  are forks the relay holds and no tracked text answers. No row restates a row
  in the boundary table.

## Needed elsewhere

Named with evidence. This run writes into no other arc's file.

1. **`crypto-primitives/K19`** (`docs/arcs/crypto-primitives-arc.md:220`). It
   states no key commitment, and `KC14` needs a seal whose successful open
   names its key and binding (audit F56, `.planning/KEY-STALL-AUDIT.md:84`;
   `.planning/KEY-STALL-LOCK.md:15`).
2. **`crypto-primitives/K30`** (`docs/arcs/crypto-primitives-arc.md:231`). A
   derived nonce for stall seals and the repeat it makes on equal content
   (F48, `.planning/KEY-STALL-AUDIT.md:76`).
3. **`crypto-primitives/K34`** (`docs/arcs/crypto-primitives-arc.md:235`). Its
   derivation is session-scoped where B6 answers per bundle per open, and B15
   lets the stall generate the password (F49, `.planning/KEY-STALL-AUDIT.md:77`).
4. **`crypto-primitives/K35`** (`docs/arcs/crypto-primitives-arc.md:236`). A
   single-seed hierarchy cannot source a stall's keys under A8 (F43,
   `.planning/KEY-STALL-AUDIT.md:71`). It waits on `KC10`.
5. **`crypto-primitives/K36`** and requirement 8
   (`docs/arcs/crypto-primitives-arc.md:237`, `docs/arcs/crypto-primitives-arc.md:162-180`).
   The binding it indexes carries no time (F50, `.planning/KEY-STALL-AUDIT.md:78`).
6. **`crypto-primitives/K18`**, **`K23`** and requirement 4
   (`docs/arcs/crypto-primitives-arc.md:219`, `docs/arcs/crypto-primitives-arc.md:224`,
   `docs/arcs/crypto-primitives-arc.md:135-138`). Challenges and masks join
   `K18`'s consumers, the domains `"commit"`, `"op"`, `"nonce"`, the bundle keys
   and the factor challenges join `K23`'s, and the reproduction clause covers
   derived subkeys only (F44, F45, F47, `.planning/KEY-STALL-AUDIT.md:72-75`).
7. **`crypto-primitives/K22`** (`docs/arcs/crypto-primitives-arc.md:223`). What
   a stranger verifies, with `KC13` (F46, `.planning/KEY-STALL-AUDIT.md:74`).
8. **`native-protocol/N7`** (`docs/arcs/native-protocol-arc.md:66`). If `KC39`
   rules per-share commitments, the T3 half
   `docs/decisions/decision-quorum-store.md:44-45` makes residue becomes owed
   work, and `docs/examples/N07-shamir-gf256.md:312-313` omits it.
9. **`memory-discipline/M8`, `M9`, `M10`** and **`custody-executes/CU4`**
   (`docs/arcs/memory-discipline-arc.md:107-109`;
   `docs/arcs/custody-executes-arc.md:166`). `KC56` builds on the first two and
   `KC18` on the last two. The need is order.
10. **`ownership-and-trust/O14`** (`docs/arcs/ownership-and-trust-arc.md:67`).
    It holds one master secret in registers, and `KC62` holds the first key of
    one unlock at a time. One ruling of `KC10` has to settle both rows, or two
    arcs own one register root. **`O7` and `O8`** (`:60-61`) are the combine and
    the tier carrier `KC17` and `KC41` wait on. **`O4`** (`:57`, `E43`) holds
    revocation with audit, and `KC49` to `KC51` hold revocation at the meeting
    of a lock and a stall (L5).
11. **`chirality-machine/CM15`** (`docs/arcs/chirality-machine-arc.md:237`)
    names the step at which the register root is established as `O14`'s. It
    moves with `KC10`.
12. **[[goals/password-manager]] conditions 2 and 3**
    (`docs/goals/password-manager.md:71-83`). `K26` grants nothing under L3, and
    the vault key's derivation from one secret collides with A8 (F55, F56,
    `.planning/KEY-STALL-AUDIT.md:83-84`).
13. **`records/author-calls.md`**. Rows for audit questions 3 to 17 (`KC13`,
    `KC22`, `KC33` to `KC39`, `KC45` to `KC48`, `KC53`, `KC54`), for the
    adversary list (`KC12`), for the factor set (`KC32`) and for W10's
    isolation mechanism (`KC25`). Opening them is clerical, and this run's write
    limit excludes the file.
14. **`docs/goals/key-custody.md`** cites `.planning/KEY-STALL-DISCUSSION.md`
    three to five lines early after the correction block at `:214-220`. The
    tension over the master secret, cited at `:236-239`, sits at `:241-244`.
    RR-C at rung 1, cited at `:225`, sits at `:230`. What RR-C converts, cited at
    `:233-234`, sits at `:238-239`. A kernel module alone, cited at `:230-234`,
    sits at `:235-239`. The Sige7, cited at `:243-252`, sits at `:246-257`. A
    `revisit` of the goal owes them.
15. **Tracked text read on the master-secret side**:
    `docs/definitions/secure-datum-model.md:66-68`,
    `docs/banks/evidence-and-split.md:217-218`, `docs/banks/memory.md:227-228`
    and `docs/banks/capability.md:237-238`. A `doc-audit` of each follows
    `KC10`'s ruling. `docs/definitions/trust-boundary.md:127-129` follows
    `KC61`'s.
16. **`PRINCIPLES.md:209-211`**. Its three-tier lock is a tiered unlock where
    L3's lock is sealed data (F59, `.planning/KEY-STALL-AUDIT.md:87`). The
    principles are the author's text.
17. **The planning tier**: `.planning/AI-RESIDENT-AND-CAPABILITY-RUNG.md:511-514`
    items 7 and 8, and `.planning/RUNG2-SECURITY-MODEL.md:112-113` (F51 to F54,
    `.planning/KEY-STALL-AUDIT.md:79-82`).
18. **`docs/arcs/README.md`**'s count paragraph reads forty-one arcs and thirty
    without a band, measured before this arc's row. This run adds the row only.

## Resume state

Dated 2026-10-01. Opened by one `arc-open` run at `8abab5c`. No row is designed
and nothing is minted.

| rows | next stage | blocked by |
|---|---|---|
| `KC1` to `KC9` | `research`, one run each, each writing one `FD` row | none |
| `KC10`, `KC61` | `reconcile` over `records/author-calls.md:599` and `:600`, then the author's batch if each stands | the author |
| `KC11` | `revisit` of the relay against the settled rows, folding in the audit's 60 findings | the decision rows it leaves standing |
| `KC12`, `KC13`, `KC22`, `KC25`, `KC32` to `KC39`, `KC45` to `KC48`, `KC53`, `KC54` | an author-calls row each, then `reconcile`, then the author's batch | the author |
| `KC14`, `KC15` | `element-design` | `KC1`; `crypto-primitives/K19`, `K30`, `K36` for the build |
| `KC16` to `KC18` | `element-design` | `KC10` for `KC16`'s subkey; `custody-executes/CU1`, `CU4` and `memory-discipline/M10` for the build |
| `KC19` to `KC24` | `element-design`, after `KC11` | `KC22`, `KC31`, `KC32`, `KC38` |
| `KC26` | `element-design` | none |
| `KC27` to `KC30` | `element-design`, after `KC11` | `KC10`, `KC38`, `KC48` |
| `KC31`, `KC40` to `KC42` | `element-design` | `KC33`, `KC34`, `KC39`; `native-protocol/N7`, `crypto-primitives/K34`, `ownership-and-trust/O8` |
| `KC43`, `KC44` | `element-design` | `KC45` to `KC48` |
| `KC49` to `KC52`, `KC55` | `element-design` | `KC10`, `KC47`, `KC54`, `KC9`, `KC33` |
| `KC56` to `KC60` | `element-design` | `memory-discipline/M8`, `M9`; `KC2`, `KC4`, `KC5`; `KC10` |
| `KC62` | `element-design` | `KC10`, `KC3` |
| `KC63` to `KC66` | waits | `KC61`, `records/author-calls.md:53`, rung 2 for `KC65` |
| `KC67` to `KC70` | `element-design` | `KC6`, `KC7`, `KC8`, `KC34` |
| `KC71`, `KC72` | `element-design` once the works they document are designed | the works |

The first wave that needs nothing from the author is the nine `research` runs,
`KC11`'s consistency pass, and `KC26`'s locality gate.

## Roster, rows added 2026-10-02

The author, on the security gaps the session listed after the root audit: *"Lets
note them because most are trivial ngl. Full chirality system means ceremony to
change time, audit trail is trivial, coercion is later, input and display can be
typed at seams and we can make it impossible to use ceremony where it shouldnt be
able to be used. Many are just little features to premint and cover"*. The rows
are appended here so no line another file cites moves. The root logic they
answer to is `records/author-calls.md:606`: verification built into the
structure, with the capability and user model on top of the type system.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `key-custody/KC73` | the clock changes only through the ceremony: setting time is a crossing that requires factors and the ceremony's handling (`records/author-calls.md:605`), so neither a rolled-back clock nor one moved forward reaches the stall's expiry. It answers audit findings F32 and F10 (`records/key-custody.md` `KS-32`, `KS-10`) | expiry | law | new | 4 | open | `unminted` |
| `key-custody/KC74` | the audit trail: an append-only record of every grant, revocation, ceremony and shred, each entry chained to the one before by a digest over the permutation and sealed in the stall, so a removed or altered entry is detected. Detection beside prevention, `PRINCIPLES.md` §5's verb honesty. ⚑ Restated 2026-10-03 under `records/author-calls.md:612`, where the row set detection beside prevention: prevention comes first, and reaching a broken record is made very hard because its causes are handled before it. Only this row's holder appends, the record is append-only by type, and an anchor outside the record answers alteration and truncation (`KC82`'s RQ2). The record is a split truth and sealed: copies held by independent writers disagree when one is altered (T1, which one device's stall lacks, `records/key-custody.md` KS-60), and each entry is sealed under a working key with a 16-byte tag (`:637`, the session's application for the author to veto). The response to a broken record is set by profile, the canonical one the full handling; the session's reading, for the author to veto, is to refuse the use, raise the alarm, record the break, and recover only through a re-genesis ceremony, which stays unrostered ⚑ *2026-11-22, `crypto-primitives/K63` (`E415`): the record's store opens with `rid`, its identity, 8 bytes, distinct among the records under one ceremony root and assigned by this row; the same identity is the chain's start context (`docs/arcs/parts/crypto-primitives-K63.md:845`, `:425`, `:1080-1082`). An entry's sealed body is at most `log-entry-limit`, 4096 bytes, `unmeasured` against this row's events, for this row to confirm or lower (`docs/arcs/parts/crypto-primitives-K63.md:873-879`). This row owes the writer's response to a tail past the sealed `n`, set by profile with the full handling canonical, and an entry recording a tail that was cut back (`docs/arcs/parts/crypto-primitives-K63.md:1221-1223`).* | model | primitive | new | 1 | open | `unminted` |
| `key-custody/KC75` | input and display typed at their seams: a factor's input and a ceremony's prompt cross only a seam whose type names the trusted device and the caller that asked, so another process's window cannot pose as a ceremony or read its input. ⚑ Widened 2026-10-02: the seam named the stall that asked, and `records/author-calls.md:610` runs every grant and succession start through a ceremony too, so the caller may be an instance starting a succession ⚑ **2026-11-19, from `E359`'s revisit against FD-224, registered from 5ac3cc62:** the early-use prompt asks whether anyone is directing the person (Chrome: "Attackers may ask you to turn off or ignore warnings", CHROMEDL:259), and the seam's type excludes a remote-control session on the trusted device | factor | law | new | 3 | open | `unminted` |
| `key-custody/KC76` | the ceremony is reachable only where the types permit it: invoking a ceremony needs a capability that only the works its profile names hold, and that capability is one of its factors, and a call from anywhere else does not typecheck. ⚑ Widened 2026-10-02: the row named the stall's own works alone. `records/author-calls.md:610` runs grants and succession starts through a ceremony, and `:611` makes a held capability a ceremony factor (`KC83`) | factor | law | new | 3 | open | `unminted` |
| `key-custody/KC77` | structural verification applied to the authority roots `.planning/ROOT-AUDIT.md` names: the grade decision's root grant (R1), the component broker as each runtime's grantor (R5), and the machine's reset privilege (R41, `chirality-machine/CM15`), each split by facet with a check at every seam (`records/author-calls.md:606`) | model | decision | new | 1 | open | `unminted` |
| `key-custody/KC78` | crypto agility for locks: each lock's entry names its seal's algorithm and version, and a primitive's retirement moves every lock through `KC49`'s rotation. `crypto-primitives/K28` covers marks only | lock | law | new | 2 | open | `unminted` |
| `key-custody/KC79` | denial of custody: an attacker who reads nothing can still destroy shares or trigger a shred. The stall detects a missing or altered share at unlock (`KC2`'s robust decoding) and rebuilds through recovery (`KC55`), and `KC73` closes the shred triggered by the clock | reach | law | new | 4 | open | `unminted` |
| `key-custody/KC80` | coercion, X7: duress factors, deniable compartments, time locks. Noted, and scheduled later by the author ⚑ **2026-11-19, FD-224, registered from 5ac3cc62:** Android's 2026 advanced flow (a not-coached check, a restart cutting remote sessions, a one-day wait before the grant) is the first published instance of this row's coercion and time-lock checks | model | decision | new | 1 | open | `unminted` |

**Already named elsewhere in the tree, pointed to and left in place:**

| gap | where it lives |
|---|---|
| the secrecy lattice and its declassification rule | `docs/definitions/open-edges.md` edge 2, the information-flow grade |
| timing, cache and speculation channels | `PRINCIPLES.md` §3's honest limit, `native-protocol/N5` |
| zeroing guaranteed to the typed-assembly floor | `PRINCIPLES.md` §5's honest limit, `chirality-machine/CM11` |
| state handover across a succession | open edge 5, the reflective floor |
| bootstrap independence | open edge 11 |
| bridge guarantees for opaque drivers | open edges 12 and 13 |
| live port semantics, and unowned substrate | open edges 14 and 15 |
| a counter that survives power loss | open edge 20 |
| cross-node alarms and ordering | open edges 17 and 19, the route layer's |

**What a root may still be.** The author, 2026-10-02: *"we need to be clear on
how we keep the roots not bad roots. Need to compartmentalize and use capability
and user model well enough that having root just means things like, you can see
the structure under ecrypted memory but its still just a mess of separately
encrypted things and access is all their own guarded things"*.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `key-custody/KC81` | no layer of plaintext is a bad root. ⚑ Restated 2026-10-02 by the author: *"if someone gets memory encryption key and can get the first layer of "plaintext" its handled securely anyway ... Im thinking if we make the navigational means itself crypto we can just tresor style that part too? ... device owner should be a position through holding capability access as individual keys and users and capabilities are separate in a way that yeah owner can delete but they cant read another users stuff"*. Three parts. **Layered:** whoever obtains the outer memory key and opens the first layer finds only separately sealed compartments under their own keys, so each layer is handled as securely as if the one outside it held. **The navigation is crypto:** where each compartment sits and how one is found is itself derived under a navigation key, by a keyed permutation as names are, so a dump or DMA shows no structure to discern. The navigation key is held in registers TRESOR-style under the register root's spec (`KC62`), with its limits. **Owner is a position held through capabilities:** the device owner holds capability access as individual keys, users and capabilities are separate, and the owner's capabilities reach structure (delete, move, back up ciphertext) and reach no other user's contents. A gate shows an owner-held process deleting another user's compartment and failing to view it ⚑ *2026-11-22, `crypto-primitives/K63` (`E415`): the audit record's writer state crosses this row's carrier. Its plaintext is the sealed state, 128 bytes exactly, and the carrier's length is checked before its key is used (`docs/arcs/parts/crypto-primitives-K63.md:893-905`, `:1083-1084`). The sealing call takes the successor `Ratchet` at quantity 1 and hands it back beside the sealed carrier, and the carrier names the record, so one record's state does not reopen another's store (`docs/arcs/parts/crypto-primitives-K63.md:566`). The state is replaced only after its frame lands, and replaced whole, written beside and then renamed, so a torn state never opens (`docs/arcs/parts/crypto-primitives-K63.md:581`, `:1218-1220`).* | compartment | law | new | 5 | open | `unminted` |

## Roster, rows added 2026-10-02, the ceremony

The author ruled on 2026-10-02 what the ceremony is and who reaches it. Every
recombination runs its handling, factors are always required, and what it asks
is set only through a named, checked profile whose canonical form is the most
hardened (`records/author-calls.md:605`). Authority starts in parts that verify
each other (`:607`). The canonical profile starts a succession only through a
grant the dedication issues, and the (a) capability is a factor in configuring
who may (`:610`). A held capability is a ceremony factor, for every ceremony
(`:611`). On its weight, at `:610`: *"The ceremony and factors bit needs to be
really fleshed out and secure because its going to be used everywhere quick"*.

Before these rows the ceremony had parts and no whole. `KC62` holds the
section, the derive and the shred, `KC76` who may invoke, `KC75` the trusted
input and prompt, and `KC74` the chained record, the four seams
`.planning/ROOT-AUDIT.md:212` (R20) names. `KC31` and `KC32` hold the person's
factors and `KC42` their pipeline. `KC20` and `KC73` are two of its uses.
`KC82` is the whole those rows compose.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `key-custody/KC82` | the ceremony as one whole, configured by profile: the handling every recombination runs, factors present, register custody, an atomic section, derive what the operation needs, shred the whole (`records/author-calls.md:605`), composed from `KC62`, `KC74`, `KC75`, `KC76` and the factor set `KC83`, each checking its own seam (`:607`). Factors are always required, so no profile opens anything without them. What a ceremony asks is set only by a named profile checked by conformance, its composite type satisfying the target's requirement type (`docs/decisions/decision-profiles.md:79-82`), and the canonical profile is the most hardened. Its uses are every recombination, unlock (`KC20`), grant, succession start and clock change (`KC73`) (`:610`). Conditions 3, 4 and 11 ⚑ **2026-11-19, from `E359`'s revisit, registered from 5ac3cc62:** whether a cooling wait holds one run open or splits a request from a later confirming run ⚑ **2026-11-19, registered from 5ac3cc62:** `E359` adds three uses, `admit`, `early-use` and `release` (`docs/banks/ceremony.md` Shard 2); stale cites in `docs/arcs/parts/key-custody-KC82.md` for this lane: `:189` and `:312` cite `status-ledger.md:177` (now `:223`), `:310` cites `parse.chiral:855-857` and `:872` (now `:961-962`, `:870`) | factor | law | new | 2, 3 | designed | `unminted` |
| `key-custody/KC83` | the factor set of each ceremony: the person's factors (`KC32`) plus the capabilities the ceremony names, so a forger has to forge an unforgeable capability on top of the person's factors (`records/author-calls.md:611`). The profile sets each ceremony's set, the set is never empty, and the canonical profile's is the most hardened (`:605`). The (a) capability of `:610`, the instance person's linear capability (`:608`), is one such factor. How a held capability counts beside `KC31`'s masked answers and `KC42`'s pipeline is this row's to settle. Condition 4. **Waits on** `KC32` ⚑ **2026-11-19, FD-224, registered from 5ac3cc62:** candidate factors for `E359`'s early-use ceremony: a fresh factor taken after every remote session to the trusted device is cut; a cooling wait between the ask and the close, read from the instance clock with its trust state, failing closed | factor | law | new | 3 | open | `unminted` |
| `key-custody/KC84` | the dedication: the act that issues an unforgeable grant to start a succession, under an unforgeable access manifest a ceremony configured, so "any holder" starts nothing and a person starts one only through such a grant (`records/author-calls.md:610`). It is its own small core by position, a distinct piece at its own seam checked by the others (`:607`), and owed a design as one. The succession it opens onto is unrostered here (`.planning/ROOT-AUDIT.md` R9, R30). Shape test 1. **Waits on** `KC82`, `KC83`. ⚑ Generalized 2026-10-03, where the row held the succession dedication alone: under `records/author-calls.md:614` a typed dedication is what a user needs to use any capability it is allowed, made through a ceremony that requires a key and factors under the canonical profile, and which capabilities is set per profile. A service on its own opens under its own dedication, a service acting for a user holds a view by one (`:634`), and a share across compartments is one (`:635`), so the succession grant is one case. The session's reading, for the author to veto: the key the ceremony requires is a held capability (`:611`), and each use checks the dedication's witness and runs no ceremony of its own unless the profile asks; when a use runs one is owed a later planning pass (the author, at `:614`) | model | primitive | new | 1 | open | `unminted` |

Where these rows resume:

| rows | next stage | blocked by |
|---|---|---|
| `KC82` | `element-design` | none |
| `KC83` | `element-design`, after `KC82` | `KC32` for the person's half |
| `KC84` | `element-design`, after `KC82` and `KC83` | none beyond them |

**Needed and unrostered.** Named with evidence. This arc writes none of them.

1. **A decision note on the ceremony and its factors**, proposed as
   `docs/decisions/decision-ceremony.md`: the handling, factors always
   required, the profile as the only configuration, the canonical profile as
   the most hardened, and a held capability as a factor of every ceremony
   (`records/author-calls.md:605`, `:610`, `:611`). The rows above design
   under it.
2. **Succession**: who may start one and how a successor is admitted, each set
   per instance by its profile (`records/author-calls.md:608`, `:609`;
   `.planning/ROOT-AUDIT.md` R9, R30), unrostered while the
   ownership-and-trust track is deferred. `KC84` holds the dedication alone.
3. **The profile's guarantees field** carries the canonical choices as typed
   guarantees (`records/author-calls.md:608`). The ceremony's ask and the
   succession pick of `:610` join it.
4. **The replacement for `docs/decisions/decision-grade-factors.md`**
   (`enforcement/N30`, `records/author-calls.md:603`). Its "authority as a
   factor" (`:55`) is a grade factor, and `:611`'s held capability is a
   ceremony factor. The new decision names both senses so neither is read as
   the other.
5. **`.planning/ROOT-AUDIT.md:212`**, R20, names four seams that guard the
   combine. The factor set `KC83` and the dedication `KC84` are seams it does
   not name. ⚑ 2026-10-02: R20 now names both.

## Roster, rows added 2026-10-03, services, sharing and the user

The author ruled on 2026-10-03 where a service's compartment sits, *"a service
would be able to be on its own or inside a user compartment"*, and how it
starts, *"We need true verification for autorun stuff and configurations for
handlings for secure typed chirality services so you can have stuff autorun with
security or not autorun and require credentials + services will need full
security anyway"*, refined the same day with *"manual start for bg run too not
only manual run once"* (`records/author-calls.md:634`). Nothing crosses a
compartment by coincidence, and under the canonical profile sharing takes a key
and a dedication (`:635`). A revoke re-wraps keys at once and re-seals data in
the background (`:636`). A user holds nothing and is a typed verifier beside
possession (`:614`), and a capability is the yes a typed key match returns
(`:620`).

Before these rows the arc named no service, and the outer layer stood only in
`KC81`'s restatement (`:528`). The layers were worked with the author in
`.planning/ENCRYPTION-MAP.md`, and three things there are the session's
proposals awaiting the author: the register vault and the masked window as the
mechanism for no clear byte in RAM (`KC89`), the four availability classes as a
set (`KC87`), and `KC22`'s answer. Each row says which of its parts are ruled.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `key-custody/KC85` | the service compartment: a kind of compartment whose place is its parent in the key chain (`records/author-calls.md:634`). On its own, its key is wrapped under the outer layer (`KC86`) and it opens under its own dedication (`KC84`). Inside a user, its key is wrapped under that user's key, so it cannot open while the user is closed and it seals when the user locks. A service acting for a user from outside holds a view by dedication and never the user's key (`:614`, `:620`), and the owner's position deletes either and reads neither (`KC81`). Every service is sealed in full whether it autoruns or not, and how it starts and how long its key stays are two settings (`KC87`). Condition 8. **Waits on** `KC56`, `KC86`, `KC87` | compartment | law | new | 5 | open | `unminted` |
| `key-custody/KC86` | the outer layer: full encryption of memory and storage, seen into only through register custody, and the parent in the key chain of every user's compartment and of a service on its own (`KC81`'s layered part; `records/author-calls.md:634`). Whoever opens it finds only compartments sealed under their own keys. Under `:599` what encrypts everything is a root split into pieces never whole outside a ceremony, which makes this layer's key one recombined only in the ceremony (`KC82`). How a layer whose key is whole only in a ceremony serves each operation between ceremonies is this row's design question, with `KC22`. On disk the same chain runs per compartment, each key wrapped by its parent and unsealed on demand, each block sealed with a tag bound to its compartment, index and version, and block places derived under the navigation key, the session's proposal (`.planning/ENCRYPTION-MAP.md:178-189`). Conditions 8 and 9. **Waits on** `KC62`, `KC82`, `KC10` | compartment | law | new | 5 | open | `unminted` |
| `key-custody/KC87` | availability classes: how a compartment starts and how long its key stays, two settings declared per compartment (`records/author-calls.md:634`). Ruled: autorun is a per-service configuration, an autorun service is truly verified before it runs (`KC88`), a service that does not autorun requires credentials, and a manual start for the background is a class of its own, its key unwrapped once at a person's ceremony and held in custody until the service stops, its dedication expires, or power-off. The person locking leaves it up, and what stays open on a locked device is that service's compartment and the views dedicated to it at start. Proposed by the session and awaiting the author as a set: A after verified boot, B that manual start, C while the user is unlocked and the default, D one run in ceremony, with one service able to hold compartments of several classes and a service that declares nothing sitting at C and not autorunning (`.planning/ENCRYPTION-MAP.md:160-172`). Open in the ruling's own text: `:634` seals a service inside a user when the user locks, and the background start runs on after the person locks, so which governs a background service inside a user is unsettled. Condition 8. **Waits on** the author for the set, `KC85` | compartment | law | new | 5 | open | `unminted` |
| `key-custody/KC88` | the measured key chain: an autorun compartment's key derived down the measured chain, each stage's secret from its own and the next stage's measurement, the hierarchy of `crypto-primitives/K35` (`docs/arcs/crypto-primitives-arc.md:236`), so a changed service derives a different key. Its factors are all capabilities (`records/author-calls.md:611`): the stack's measurements, the service's mark, its certificate, its dedication (`.planning/ENCRYPTION-MAP.md:167-170`). The limit: a measured chain protects a powered-off device only from a secret a thief cannot read, a hardware anchor, so without one autorun buys tamper resistance and no theft resistance, the key recomputable from the disk and the genuine measurements, and class A is typed at a lower rung there. This is the session's reading of `:634`'s *"true verification"*, for the author to veto. `K35` descends from one seed, and what seeds this chain under `:599`'s no root is this row's to settle (`KC38`; audit F43). Conditions 4 and 12. **Waits on** `crypto-primitives/K35`, `KC34`, `KC87`, `KC93` | factor | law | new | 3, 6 | open | `unminted` |
| `key-custody/KC89` | the register vault and the masked window, the session's proposal awaiting the author as the mechanism for the author's canonical aim, a TRESOR style that *"never puts clear in memory and instead it outputs as it calculates into a field with another layer of obfuscation that shreds after use"* (`.planning/ENCRYPTION-MAP.md:110-149`). The working vault is the vector registers, wrapped on preemption under a key in the debug registers, which a context switch never saves. Working data sits in RAM under a keystream whose key lives only in registers: a load unmasks into a register, a store masks on the way out, and destroying the key erases the window in one step. One operation enters a critical section, unwraps down the chain in registers, computes there, sends results out sealed or masked, and shreds the key slots and the mask key. Its limits: a masked window is malleable, so what outlives an operation goes back sealed with a tag; the pattern of lines touched is visible; code on the CPU reads registers (`docs/definitions/secure-datum-model.md:147-158`). It sits beside `KC62`, whose spec it would extend. Conditions 8, 9 and 10. **Waits on** the author for the mechanism, `KC62`, `KC3`, `KC94` ⚑ **2026-11-19, FD-223, registered from 5ac3cc62:** a Linux hibernation image is plaintext (no encryption option at v6.12, an unkeyed CRC32 only), and `memfd_secret`'s inhibit is checked once before the freeze, so a hibernation already past its check writes registers, memory and secretmem pages to disk | register | primitive | new | 5, 6 | open | `unminted` |
| `key-custody/KC90` | sharing across compartments: nothing crosses a compartment by coincidence. A block is stored once and referenced from two compartments only where a dedication says they share it, so equal bytes in two compartments stay separate, and deduplication by keyed mark runs within a compartment (`records/author-calls.md:635`). Sharing is a dedication from one user to another (`KC84`), and the profile sets whether the other also needs a key; the canonical profile requires both. The session's reading of the two modes, for the author to veto: with a key, the content key is wrapped for the other user, who opens the thing unaided, and a revoke re-keys (`KC91`); with a dedication alone, the other holds no key and reads through something of the sharer's that is running, a background service while the sharer is locked (`KC87`), and a revoke drops the dedication. It bears on `KC53` toward one content key wrapped per person and leaves that row's second half, one person on two devices, open at `:581`. Conditions 6 and 8. **Waits on** `KC84`, `KC85` | reach | law | new | 4, 5 | open | `unminted` |
| `key-custody/KC91` | revocation of a user who held a key, canonical in three parts (`records/author-calls.md:636`). The per-item keys are re-wrapped under a fresh compartment key at once and the old one shredded, so the revoked key opens nothing, at one small call per item with no data rewritten (`KC49`). The data is then re-sealed under fresh per-item keys in the background, high-value first, which closes the case of a user who saved the per-item keys while they had access. The most sensitive things are shared by dedication alone (`KC90`). Lazy re-sealing, new writes only, is a lighter profile's option and no default, since it leaves a revoked user able to open what they held a key for while the old sealed bytes exist. What was already opened or copied no scheme undoes (`.planning/ROOT-AUDIT.md` R7). Condition 6. **Waits on** `KC49`, `KC90` | reach | law | new | 4 | open | `unminted` |
| `key-custody/KC92` | the user as a typed access verifier: a person is a user, and a user holds nothing (`records/author-calls.md:614`). A capability is the yes a typed key match returns and names no holder (`:620`), so a position is the set of keys a process can present (`KC81`), and a user is its own access layer, a typed verifier of what that user may use, checked beside possession. An access passes only when the key match and the user's allowance both verify, one more axis to forge, and the author's standing preference is *"The more axis of verification the better"*. Which capabilities a user may use is set per profile, and the canonical profile requires `KC84`'s typed dedication. A stolen key is a bearer key and matches, so the other axes stop it: the user's dedication, the ceremony's factors and the seal's bound context (the session's note at `:620`). Condition 8. **Waits on** `KC84`, `KC57` | compartment | law | new | 5 | open | `unminted` |
| `key-custody/KC93` | a `research` run: published designs that derive a key down measured boot stages and declare when a key is available, DICE's layered derivation for the first and Android's Direct Boot and iOS's data protection classes for the second, each named from memory and owed a pin (`.planning/ENCRYPTION-MAP.md:175-176`). Conditions 8 and 12 | research | decision | new | 5, 6 | open | `unminted` |
| `key-custody/KC94` | a `research` run: where clear data may live during an operation besides TRESOR's registers, the CPU cache as a window in Copker 2014 and Mimosa 2015, named from memory and owed a pin, and any published design that masks a RAM window under a key held in registers (`.planning/ENCRYPTION-MAP.md:119-123`). Beside `KC3`. Conditions 9 and 10 | research | decision | new | 5, 6 | open | `unminted` |

Where these rows resume:

| rows | next stage | blocked by |
|---|---|---|
| `KC93`, `KC94` | `research`, one run each, on the author's pick | none |
| `KC87`, `KC89` | `reconcile` over the proposal, then the author's batch | the author |
| `KC86`, then `KC85` | `element-design` | `KC62`; `KC82`, whose design the author holds; `KC87` for `KC85` |
| `KC92` | `element-design`, after `KC84` | `KC84` |
| `KC90`, `KC91` | `element-design` | `KC84`, `KC49` |
| `KC88` | `element-design`, after `KC93` | `crypto-primitives/K35`, `KC34` |

**Needed and unrostered.** Named with evidence. This arc writes none of them.

1. **[[goals/key-custody]]** names neither a service nor an outer layer, and
   holds no sharing across compartments: a grep for "service" over
   `docs/goals/key-custody.md` returns nothing, measured 2026-10-03. Its
   conditions 6, 7 and 8 are where `records/author-calls.md:634` to `:636`
   reach, and a `revisit` of the goal owes them.
2. **`docs/decisions/decision-ceremony.md`** settled 2026-10-02, before
   `records/author-calls.md:614`, and holds the dedication as succession's
   (`:80-83`, `:95`). `KC84` now holds it for every capability a user is allowed,
   and a `revisit` of the decision owes that. ⚑ Done 2026-10-03, KS-63.
3. **Re-genesis**, the recovery the session reads into `:612`'s full handling,
   stays unrostered, as the ruling records (`KC82`'s U4).
4. **`crypto-primitives/K35`** (`docs/arcs/crypto-primitives-arc.md:236`) gains
   `KC88` as a consumer, a chain seeded by measurements, beside the need F43
   names at §"Needed elsewhere" item 4 (`:393-395`).

## Resume, 2026-10-03

A new session picks this arc up here. Read `.planning/CRYPTO-COVERAGE.md`
§"Against keys and custody" first, which matches each attack on keys and
custody, C1 to C10, to what covers it, then `.planning/ENCRYPTION-MAP.md`
§Memory, §Services, §Storage and §Sharing, where the layers were worked with the
author. The 2026-10-01 table (`:456-482`) and the 2026-10-02 table (`:555-561`)
still place the rows they list, as their ⚑ lines amend them.

**Open calls.** `records/author-calls.md:589`, what the stall holds between
operations (`KC22`); `:597`, the factor set (`KC32`); `:598`, two stalls on one
device (`KC25`); `:600`, the register root's rung (`KC61`); and `:581`'s second
half, one person on two devices (`KC53`), whose first half `:635` bears on.

**Proposals awaiting the author**, registered 2026-10-03: the register vault and
the masked window (`KC89`, `records/author-calls.md:662`); the four availability
classes as a set, the second refined by the author (`KC87`, `:663`); and `KC22`'s
answer, the open compartment's key in registers and nothing of any bundle (`:589`).

**Designs owed, in order.** `KC93` and `KC94` join the research rows that need
nothing from the author. `KC82` is designed and held by the author, and `KC83`
and `KC84` follow it. Then the outer layer `KC86` and the service compartment
`KC85`, over `KC56` and `KC57`; the user as verifier `KC92` after `KC84`;
sharing `KC90` and revocation `KC91` with `KC49`; the record `KC74` as restated;
the measured chain `KC88` after `KC93`; and, once the author confirms them, the
classes `KC87` and the vault `KC89` beside `KC62`.

**Owed and left.** The queue row for this run also homes `records/findings.md`
FD-72's surfaces in this arc (`.planning/DISPATCH-QUEUE.md:496`). Surfaces 2 and
8 are homed through `KC31`, `KC39` and `KC47`, and the rest is owed. `KC25`
says no register row holds its fork, which `records/author-calls.md:598` now
holds. The ceremony decision that the 2026-10-02 list names as owed (`:565-570`)
is written, `docs/decisions/decision-ceremony.md`, settled 2026-10-02. Which
of `:634`'s two texts governs a background service inside a user (`KC87`) is
registered at `records/author-calls.md:640`.

## Roster, rows added 2026-11-18

One row, from the author's question of 2026-11-18 on whether the model carries to an attacker who sees every CPU happening from hostile hardware.

| row | what | group | kind | origin | req | state | element |
|---|---|---|---|---|---|---|---|
| `key-custody/KC95` | the observer of every CPU happening, registers included: the rung where the register-held key of `docs/definitions/secure-datum-model.md:78-80` and TRESOR's registers (`KC94`) stop holding, since a hardware observer reads the register the key sits in. What still holds at that rung, each seated at its honest rung under `PRINCIPLES.md` §5: shares held on independent devices and operated on without reassembly (T2, T3), computation on ciphertext, and hardware whose interior the observer cannot see, which moves the trust to that hardware. A `research` run pins each with its cost, then the design names which secret classes need which. Until a crypto layer covers a datum, every value is plaintext to this observer, the checker's stamps (`records/author-calls.md:773`) and every program value alike; `docs/definitions/bug-classes.md:477` names cold boot and DMA below the language and names no row for this observer. Beside `KC81`, `KC6`, `ownership-and-trust/O11`. Conditions 9 and 10 ⚑ **2026-11-18, FD-212 pins the research this row owed.** At this rung only shares across devices and computation on ciphertext hold on the device that computes. SGX, TDX, SEV-SNP, CCA and TrustZone compute in the clear on the watched CPU, and bus interposers under $1000 broke all three server TEEs (TEE.fail, Battering RAM, WireTap). A separate chip (TPM, secure element, HSM) keeps a stored key, but what it returns crosses a readable bus (BitLocker's volume master key, sniffable by default) and its own computation leaks (TPM-Fail, EUCLEAK). So a key must be used inside the chip and never returned. Measured costs: FROST 2 rounds, DKLs23 3, DKLs19 at 55.6 ms 2-of-2 on a Raspberry Pi; a TFHE-rs bootstrap 4.55 ms at 2 bits and 773 ms at 8; a CKKS bootstrap 18 s. The design names which secret classes need which | research | decision | new | 5, 6 | open | `unminted` |
| `key-custody/KC96` | the big key: a large secret region of storage, filled once from physical noise, read per use at unpredictable positions and the reads hashed into a key or a seed, so an attacker who has exfiltrated part of it still cannot derive the output, and full exfiltration is slow and visible. From the author, 2026-11-18 (`crypto-primitives/K18`'s ⚑, verbatim there): unpredictable arrangements of different parts of the storage. Precedents: big-key symmetric encryption (Bellare, Kane, Rogaway, CRYPTO 2016) and the bounded-retrieval model (Dziembowski, TCC 2006), unpinned, owed to a `research` run. The design states: the region's size against the leakage it tolerates; how positions are chosen and whether they may be public; why public files are excluded (an attacker computes over them too); the combiner with fresh physical draws (`crypto-primitives/K11`, `K18`); its rung against `KC95`'s full hardware observer, which reads the probes as they happen; and where the full OS's storage layout seats the region once that layout is written. ⚑ **2026-11-18, the author, verbatim:** *"Back to big key, how performant? we need randomness beforehand as well to deal with the routing and then loop the big key onto that again. And i dont think the seed has to be random and meaningless bites remember that this is a small part of a large system. And i think it should be a randomness primitive optimized enough to just be the under the hood"* Directions for the design: (1) a fresh seed from physical noise drives the selector that routes the probes, the probe reads and that seed are hashed together, and the output seeds the next round's selector, so the big key loops onto the routing; (2) the region need not be dedicated random filler: system state the attacker does not hold counts, credited by its estimated min-entropy, and in a system whose storage is encrypted at rest the stored ciphertext is that region, minus anything that has crossed a public port; a reproducible key needs a stable region, a randomness draw does not; (3) the cost is measured: probe count times random-read latency plus the hash, in RAM against on disk, and the big key reseeds a fast generator so no per-draw read is paid; (4) the reads cross a port under a capability whose data may flow only into the conditioner. The randomness primitive itself is `crypto-primitives/K18`'s ⚑ **2026-11-18, FD-212 pins BKR16 and DZI06.** Both bound what leaks before the probe positions are drawn, so the big key resists bounded exfiltration and does not resist an observer who sees the probed bits as they load (`KC95`'s rung) | research | decision | new | 5, 6 | open | `unminted` |

| `key-custody/KC97` | the unvetted-result mark at an instance seam: `E359` (`unknown-program/UP25` §5a, early-use) marks every output of a stage-2 use run unvetted and a canonical instance refuses marked input, yet no row says how the mark crosses from a lighter instance to a canonical one, where the seam carries the profile difference (`docs/decisions/decision-ceremony.md`, `records/author-calls.md:609`). Opened 2026-11-19 from UP25's re-audit, registered from 5ac3cc62 for the key-custody lane. **Blocking condition**: `E359` minted | research | decision | new | 2, 3 | open | `unminted` |
| `key-custody/KC98` | a profile constraint between two ceremony asks: `E359` needs the `early-use` ask held at or above `admit`'s on every profile, and `KC82`'s profile conformance states each use's ask alone, with no form for an ordering between two (`docs/arcs/parts/unknown-program-UP25.md` question 13). Opened 2026-11-19 from UP25's re-audit, registered from 5ac3cc62 for the key-custody lane. **Blocking condition**: `KC82` designed | factor | law | new | 3 | open | `unminted` |
| `key-custody/KC99` | the boot chain's stage set: the closed list of stages a measured chain steps through, which `crypto-primitives/K35`'s serial stage edge (`d-stage s`) indexes and `E207` holds its label for with no row owning the set (`docs/elements/specs/E207-domain-separator-SPEC.md`, `d-stage s` held; `docs/arcs/parts/crypto-primitives-K35.md` Q6 and §7). `KC88` derives a key down the chain and names no stage list. **Wanted**: the set as a closed sum per profile, who may add a stage, and what a stage's measurement is. Under `records/author-calls.md:684` (ruled, serial edges, boot stages first). Opened 2026-11-22 from `K35`'s revisit (CP-89) | factor | law | new | 3, 6 | open | `unminted` |
| `key-custody/KC100` | the profile's guarantees clause, rostered: `KC82`'s U1 to U3 (`docs/arcs/key-custody-arc.md:575-577`) held no row, and five designs wait on them. What a profile states about keys and how each statement reaches the code that must obey it: which edges of the derivation tree are serial (`crypto-primitives/K35` §8, under `records/author-calls.md:684`), which kind a label's child takes where a `Key`, a `Node` and a `Ratchet` under one label and context are byte-equal (`docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md`, rows L2 and L3, the SPEC's one flag), what a ceremony asks (`docs/decisions/decision-ceremony.md`, decision 3), and the conformance check that holds a profile to them (`docs/decisions/decision-profiles.md:79-82`). **Wanted**: the clause as a typed field of the profile and the route by which `crypto/keyix` reads it, with a refusal for a tree that uses an edge its profile does not name. Opened 2026-11-22 from the `E216` SPEC | factor | law | new | 3 | open | `unminted` |
