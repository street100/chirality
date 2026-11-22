---
node: goal-key-custody
layer: navigation
related: [goals/README, goals/password-manager, goals/ownership-and-trust, goals/own-web, goals/native-stack, goals/chirality-machine, arcs/crypto-primitives-arc, arcs/native-protocol-arc, arcs/memory-discipline-arc, arcs/ownership-and-trust-arc, arcs/custody-executes-arc, decisions/decision-deployment-custody, decisions/decision-scope, decisions/decision-effect-facets, decisions/decision-grade-factors, split-role, modules-custody, trust-boundary, secure-datum-model, status-ledger, records/author-calls, index]
status: current
updated: 2026-10-01
---

# Goal: key custody, a person's keys guarded up to the machine's owner

Stated by the author 2026-09-30 and 2026-10-01, in session. It is an
author-stated ambition and a derivation at once: `PRINCIPLES.md` §5 already
promises its core, and the tracked decisions below already rule its custody
shape and its two rungs. This section cites the principles and the tracked text
first and the relay second.

A person's keys are made, held, used and destroyed by chirality's own custody.
That custody is built from locks, keys and stalls, with factors as the unlock,
sealed memory compartments, and a register root. It is safe against everyone up
to and including the owner of the machine it runs on, as far as each layer of
hardware allows, and it names exactly where each layer stops.

## The claim, and where the project makes it

**The principles.**

- `PRINCIPLES.md:184-189`, §5: *"declaring a split should be as cheap as
  declaring a variable"*, and in chirality *"one type by design, a split value
  whose only exit is a guarded combine-process, whose shares are move-only and
  zeroed on drop, whose reconstruction is an effect, and whose verification is
  in the type"*. A key born split, recombined for one operation and shredded is
  that type applied to a person's keys.
- `PRINCIPLES.md:164-174`, §5's three goals of a split and its rung table T0 to
  T3. Plain Shamir at T2 carries the catch *"Not tamper-evident"* (`:173`), and anything where
  silent corruption matters *"lives at T1 or T3, never T2"* (`:176-178`). A key
  custody names which rung its split sits on.
- `PRINCIPLES.md:191-198`, *"Do what you can, and name it"*: a requirement names
  its minimum rung per axis, and a shortfall *"is a visible fact in the type"*.
  That is the clause behind naming where each layer of hardware stops.
- `PRINCIPLES.md:200-207`, the honest limit: *"zeroed on drop" is a
  language-semantics promise the machine can break*, through register spills,
  compiler copies, swap and dead-store elimination, and the custody-split row is
  *"vapor beyond the secret seed"* (`records/conformance-map.md:127`).
- `PRINCIPLES.md:151-162`, §5's ground: DMA has no single provable source of
  truth, and *"the actual safety comes from the IOMMU *denying* the write"*
  while the split only notices. A17's DMA table keeps that verb split.
- `PRINCIPLES.md:78-85`, §3: *"The port-check is the type-check."* A view of
  memory as a crossing with an effect is a port. `:107-112` is §3's honest
  limit, timing, cache pressure and speculation with no explicit port.
- `PRINCIPLES.md:125-132`, §4: the safe path is the cheap path. The author's
  rule that experience is optimized only where security is untouched is §4 read
  from the person's side.
- `PRINCIPLES.md:25-32`, §1: what the framework cannot express is ungoverned. A
  memory read that holds no capability and still succeeds is that hole.

**The tracked decisions and definitions.**

- `docs/decisions/decision-deployment-custody.md:55-58`: secret custody is
  *"per-instance `derive-not-store` with a single guarded exit"*, and
  `:61-66` lands software key levels on rung 1 and hardware key levels,
  register custody among them, on rung 2. [[decisions/decision-deployment-custody]].
- `docs/decisions/decision-deployment-custody.md:87-88`: at rung 1 the whole model
  is discipline on a Linux the tree does not control, and only metal converts it.
- `docs/definitions/split-role.md:21-28` makes the split a typed role the
  substrate provides, whose only exit is the guarded combine. [[split-role]].
- `docs/modules/modules-custody.md:21-26` holds `custody-split`, and `:37-43`
  holds `datum-policy`, which weaves *"derive in register, decrypt into a
  bounded window, verify against the root"*. `:13-14` marks it DESIGNED.
  [[modules-custody]].
- `docs/definitions/trust-boundary.md:127-136`: at rung 1 the secret root stays
  degraded because keys spill to RAM on a context switch, and rung 2 moves it
  onto silicon. [[trust-boundary]].
- `docs/decisions/decision-effect-facets.md:90-95`: *"holding is not
  crossing"*. Holding a capability for a compartment and viewing it are
  possession and exercise, two facets with different referents.
  [[decisions/decision-effect-facets]].
- `docs/decisions/decision-grade-factors.md:150-163`: the authority factor is
  what the effect row checks at an arrow, a linear capability value bounds it,
  and an authority grade is minted only from a linear port value the profile
  hands down. A view capability is such a value. That note is reopened in part
  (`:11-20`) and its authority ruling stands as the ruling of record.
  [[decisions/decision-grade-factors]].

**The relay, settled rows only.**

- `.planning/KEY-STALL-DISCUSSION.md:23-44`, the author's rulings A1 to A18,
  with the rejected list at `:46-59` and the lesson at `:61-64` that each
  mechanism is checked against every ruling and every adversary before it is
  written. A13 at `:39` states the goal: *"even if owner of machine running
  chirality is attacker, someone's stuff is still just as guarded"*.
- `.planning/KEY-STALL-LOCK.md:8-15`, rulings L1 to L6.
- `.planning/KEY-STALL-KEY.md:9-18`, rulings K1 to K8.
- `.planning/KEY-STALL-STALL.md:11-17`, rulings T1 to T5.
- `.planning/KEY-STALL-INTERACTION.md:3-10`, the author's instruction that the
  interaction processes are written down so experience is optimized without
  giving up security.

Drafts B1 to B20 in `.planning/KEY-STALL-CONTENTS.md:56-114`, the draft
adversary table at `.planning/KEY-STALL-DISCUSSION.md:66-81`, and the draft
works tables in the key file are cited below only where a condition depends on
them, and each such condition says so.

## The shape condition

The author's rulings carry constraints on every mechanism as well as the
mechanisms themselves. Five govern every arc this goal opens, each with its test.

1. **There is no root (A8).** `.planning/KEY-STALL-DISCUSSION.md:34`: *"each
   stall instance is per keyring on device, no root"*, corrected to per person,
   and `:52` rejects *"a per-person root, with lock keys derived from it"*.
   Observed by a design audit refusing any mechanism in which two top-level
   bundle keys derive from one secret. Whether one factor set that answers every
   top-level bundle counts as a root is open as audit question 10
   (`.planning/KEY-STALL-AUDIT.md:103`).
2. **No security property waits on another party (A9).**
   `.planning/KEY-STALL-DISCUSSION.md:35`. Observed by each stall work's effect
   row carrying no network crossing on the path that grants, refuses or
   shreds, so a stall with its network port absent opens, rotates, expires and
   drops exactly as it does with one.
3. **Nothing is bound to a stall (A6).** `.planning/KEY-STALL-DISCUSSION.md:32`,
   with `:51` rejecting names that carry the issuing stall. Observed by a lock
   carrying only an opaque handle, the nonce, the ciphertext and the tag
   (`.planning/KEY-STALL-LOCK.md:15`), so a lock moved to another stall of the
   same person opens unchanged.
4. **Nothing sent is fundamentally exploitable over the wire (A12).**
   `.planning/KEY-STALL-DISCUSSION.md:38`: the wire carries only what symmetric
   keys established in person protect. Observed by every stall crossing that
   leaves the device accepting only a value sealed under such a key, and by
   `crypto-primitives` requirement 7's gate showing no asymmetric call on a
   per-hop or per-parcel path (`docs/arcs/crypto-primitives-arc.md:145-161`).
5. **Experience is optimized only where security is untouched (A14).**
   `.planning/KEY-STALL-DISCUSSION.md:40` and
   `.planning/KEY-STALL-INTERACTION.md:8-10`: a step that cannot be removed
   without losing a property is marked so, and an optimization may only remove
   the rest. Observed by each interaction process I1 to I10 carrying its marked
   steps, and by a change that removes a marked step failing review against
   that mark.

## What done means

Twelve conditions. **None holds an arc file under this goal.** Five lean on rows
that sit on other goals' arcs, and each one names those rows and stays
unopened here, on the precedent `docs/goals/password-manager.md:71-76` sets.

1. **The model is consistent with its own rulings before any piece mints.**
   Observed by a re-audit of the key-stall files counting zero `breaks` where
   `.planning/KEY-STALL-AUDIT.md` counts 14, every `stale` row carrying its
   supersession mark where it counts 21, and each of its 25 `gap` rows closed or
   standing as an author-call row. Audit questions 1 and 2 are answered
   (`:94-95`, settled as K8 and L6) and questions 3 to 17 (`:96-110`) are open.
   **Unopened, and it holds no arc file.**
2. **Access granted is successful decryption under a seal that commits to its
   key and its binding.** L1, L3 and L6 (`.planning/KEY-STALL-LOCK.md:10`,
   `:12`, `:15`). Observed by a lock holding only the opaque handle, the nonce,
   the ciphertext and the tag, with its binding and commitment in its entry in
   the bundle, and by a gate row in which an open under any other key or any
   other binding fails the tag. The seal is `crypto-primitives/K19`, the AEAD
   (`docs/arcs/crypto-primitives-arc.md:220`), indexed per
   `crypto-primitives/K36` (`:237`) and requirement 8 (`:162-180`), with the
   nonce discipline `crypto-primitives/K30` (`:231`). All three read `open` and
   `unminted` and serve [[goals/own-web]] condition 4. That a duplex AEAD over
   the tree's permutation commits to its key is unpinned (`.planning/KEY-STALL-LOCK.md:15`).
   **Unopened, and it holds no arc file under this goal.**
3. **No whole key exists at rest, and an open is shredded at once.** K2, K3
   and K8 (`.planning/KEY-STALL-KEY.md:12`, `:13`, `:18`): the stall keeps a key
   at rest, an open is shredded from memory as soon as possible, each lock key
   sits whole only as an entry inside its sealed parent bundle, and the split
   sits at the top of each tree. Observed by a scan of a stall's storage at rest
   finding no key byte outside a sealed bundle, and by a test reading a key's
   cells as zero after each serve. The zeroing primitive the tree has is
   `secret-wipe`'s body, `custody-executes/CU4`
   (`docs/arcs/custody-executes-arc.md:166`), and the fresh-cell zero contract
   is `memory-discipline/M10` (`docs/arcs/memory-discipline-arc.md:109`).
   **Unopened, and it holds no arc file under this goal.**
4. **Factors are the unlock, and the split names its rung.** K4 and T2
   (`.planning/KEY-STALL-KEY.md:14`, `.planning/KEY-STALL-STALL.md:15`): split
   is Shamir over the key, and the stall holds K shares on its own device under
   different custody factors, so a thief holding the device alone falls short of
   K (`.planning/KEY-STALL-STALL.md:36`). Observed by a top-level bundle opening
   only from K factor answers, a wrong answer refused by the commitment, and the
   split's rung on `PRINCIPLES.md:169-174` stated in its type. Shamir is
   `native-protocol/N7` (`docs/arcs/native-protocol-arc.md:66`) and the
   person's-secret derivation is `crypto-primitives/K34`
   (`docs/arcs/crypto-primitives-arc.md:235`). How a factor answers is the
   unsettled draft B6 to B15 (`.planning/KEY-STALL-CONTENTS.md:70-94`), and the
   rung is audit question 17 (`.planning/KEY-STALL-AUDIT.md:110`).
   **Unopened, and it holds no arc file under this goal.**
5. **Expiry is the stall's alone and is enforced by shredding.** K5, K7 and T5
   (`.planning/KEY-STALL-KEY.md:15`, `:17`, `.planning/KEY-STALL-STALL.md:17`).
   Observed by the binding and the commitment carrying no time, and by a test in
   which an entry past its expiry is shredded at the next unlock before anything
   is served. The clock defence is the unsettled draft at
   `.planning/KEY-STALL-CONTENTS.md:96-102`. **Unopened, and it holds no arc
   file.**
6. **Revocation and rotation reach every lock that meets a stall, and a stall
   moves securely.** L5, T4 and A7 (`.planning/KEY-STALL-LOCK.md:14`,
   `.planning/KEY-STALL-STALL.md:16`, `.planning/KEY-STALL-DISCUSSION.md:33`).
   Observed by a rotation resealing a lock brought to a stall under a new key and
   dropping the old, and by a dropped key leaving every copy of its lock
   unopenable. The move's channel is later work (`.planning/KEY-STALL-STALL.md:16`).
   **Unopened, and it holds no arc file.**
7. **A stall is one person on one device, and two stalls on one device reach
   nothing of each other's.** A8 (`.planning/KEY-STALL-DISCUSSION.md:34`).
   Observed by a test with two people's stalls on one device in which neither
   reaches the other's bundle, factors or operations. The mechanism is unruled:
   audit `F12` finds a person field checked in the stall's code stops nothing
   that controls the code (`.planning/KEY-STALL-AUDIT.md:22`). **Unopened, and
   it holds no arc file.**
8. **Memory is compartments, sealed whenever no view is open, and a view is a
   typed crossing gated on a capability.** A15 and A16
   (`.planning/KEY-STALL-DISCUSSION.md:41-42`), worked at `:125-146`. Observed
   by a fixture in which code holding no capability for a compartment fails to
   typecheck when it reads it, by a memory image taken between views holding
   only sealed compartments, and by one view unsealing one compartment.
   `memory-discipline/M8` and `M9` hold the region-indexed buffer and the
   sandboxed seal (`docs/arcs/memory-discipline-arc.md:107-108`), and
   `.planning/KEY-STALL-DISCUSSION.md:163-164` records that no row holds a sealed
   compartment or a view capability. **Unopened, and it holds no arc file.**
9. **Memory is unreadable without every crypto step, and alteration is caught
   and answered.** A17 (`.planning/KEY-STALL-DISCUSSION.md:43`). Observed by a
   run mutant that flips one byte of a compartment in RAM and is refused at the
   next view with an alarm crossing and the compartment quarantined
   (`:205-208`), by every reseal changing every byte (`:200`), and by a DMA
   read finding sealed compartments (`:189`). The IOMMU prevents and the tags
   and shares detect (`:192-193`). **Unopened, and it holds no arc file.**
10. **The register root is one spec with two implementations held by one
    differential gate.** A18 (`.planning/KEY-STALL-DISCUSSION.md:44`), worked at
    `:217-228`. Observed by RR-spec existing complete before either
    implementation, by RR-C's operations reached only through typed crossings in
    the per-request-family form `E99` settled (`docs/elements/ledger.md:203`),
    and by a gate comparing every RR operation's output against the permutation
    module `crypto-primitives/K2` on the same inputs, on the pattern
    `crypto-primitives/K15` states (`docs/arcs/crypto-primitives-arc.md:203`,
    `:216`). Read against A8, it holds the first key of one unlock at a time and
    no master secret (`.planning/KEY-STALL-DISCUSSION.md:241-244`).
    **Unopened, and it holds no arc file.** ⚑ 2026-11-22, `records/author-calls.md:600` ruled: the real register root is rung 2, and until a chirality OS exists Linux carries a fake of the same spec that the real one swaps into; its form is `:826`.
11. **A factor reaches the stall through its own pipeline, and every
    interaction process is written.** A14 (`.planning/KEY-STALL-DISCUSSION.md:40`),
    worked at `:104-113`. Observed by a password typed on the host held sealed
    from the moment it is read and derived at once, and by I1 to I10
    (`.planning/KEY-STALL-INTERACTION.md:14-25`) each written with what the
    person does, what each device shows and the property each step carries.
    **Unopened, and it holds no arc file.**
12. **Each layer of guarantee holds what it claims and names where it stops.**
    A13 and A14, the layers G1 to G4 (`.planning/KEY-STALL-DISCUSSION.md:88-93`).
    Observed at G1 by a memory dump taken before or after an open, swap, a crash
    dump and another person's stall on the machine all finding sealed data
    (`:90`), and at G4 by a person-carried device with open hardware, firmware
    from the tree's own reproducible build, its own input and display, and a
    monotonic counter (`:95-98`). The G4 device sits beside
    [[goals/chirality-machine]] condition 12, whose sealed compartment reads only
    through its key (`docs/goals/chirality-machine.md:258-268`).
    **Unopened, and it holds no arc file.**

## Arcs

No arc names this goal in its goal field, so `ledger-lint` check V reads it as a
goal with no arc until one opens. The rows conditions 2, 3, 4, 8 and 10 lean on
sit on five standing arcs:

- [[arcs/crypto-primitives-arc]], the seal, the index, the nonce discipline, the
  memory-hard derivation and the permutation. Its goal field names
  [[goals/own-web]] (`docs/arcs/crypto-primitives-arc.md:11-13`).
- [[arcs/native-protocol-arc]], Shamir at `N7`. Its goal field names
  [[goals/native-stack]] (`docs/arcs/native-protocol-arc.md:11`).
- [[arcs/memory-discipline-arc]], the regions and the zero contract. Its goal
  fields name [[goals/local-ai]] and [[goals/enforcement]]
  (`docs/arcs/memory-discipline-arc.md:11-17`).
- [[arcs/custody-executes-arc]], the wipe body. Its goal field names
  [[goals/password-manager]] (`docs/arcs/custody-executes-arc.md:11-12`).
- [[arcs/ownership-and-trust-arc]], whose `O14` holds a register root this goal
  collides with (honest limits). Its goal field names [[goals/ownership-and-trust]].

This section carries no element rows and no roster.

## State

Dated 2026-10-01. **Nothing of this model is built.**

| what | where it stands |
|---|---|
| the linear `Secret` | SEEDED: type-level discipline only, it type-checks and does not lower, and memory custody is absent (`docs/definitions/status-ledger.md:207`). `docs/elements/ledger.md:236` files `E40` coarse `built` on the `OT` track |
| `secret-seal` | does no encryption. Its header reads *"No crypto here: seal takes already-plaintext bytes"* (`lib/capability/secret.chiral:12-13`) |
| custody redundancy, datum-policy, memory custody | `E56`, `design` (`docs/elements/ledger.md:245`), *"Vapor beyond secret seed"* (`records/conformance-map.md:127`) |
| the broker's grant and revoke | `E43`, `design` (`docs/elements/ledger.md:237`) |
| register-root custody | DESIGNED, docs only (`docs/definitions/status-ledger.md:210`, `:221`). `E42`'s register-root half is named on the deferred track (`docs/elements/catalog.md:172`) |
| the crypto rows the lock and the key need | `K19`, `K30`, `K34`, `K35` and `K36` read `open` and `unminted`, and `K2` reads `designed` (`docs/arcs/crypto-primitives-arc.md:203`, `:220`, `:231`, `:235-237`) |
| Shamir | `native-protocol/N7`, example reviewed, SPEC unwritten, `unminted` (`docs/arcs/native-protocol-arc.md:66`) |
| the model | rulings A1 to A18, L1 to L6, K1 to K8 and T1 to T5 settled. Drafts B1 to B20 unsettled. The audit counts 14 breaks, 21 stale and 25 gaps, and 15 author questions open |

**The scope reading.** `E40`, `E43` and `E56` are filed `OT`
(`docs/elements/ledger.md:236-237`, `:245`), and
`docs/decisions/decision-scope.md:32-34` defers the ownership and trust track,
the secure datum model and the register root among it. Its 2026-09-13 amendment
defers the build and leaves planning open (`:52-70`), so this goal may be opened
and its conditions designed and specced. Whether `E40`'s remaining custody build
comes forward is the `unreviewed` row at `records/author-calls.md:53`, and it
governs every condition here that builds.

## Honest limits

- **Nothing of the model is built, and the model disagrees with its own rulings.**
  `.planning/KEY-STALL-AUDIT.md` lists 60 findings: 14 `breaks`, 21 `stale` and
  25 `gap`, counted 2026-10-01 by severity cell. Condition 1 closes it.
- **The coercer and the stranger have no defence.** The audit's adversary table
  reads *"nothing yet"* for X7 (`.planning/KEY-STALL-AUDIT.md:64`) and *"nothing
  yet (F40)"* for X8 (`:65`). A coerced person presents their factors and every
  key opens. The shorter public mark A1, A2 and A4 asked for, which X8 would
  verify, is audit question 16 (`:109`).
- **At G1 the machine owner sees one operation in the clear.** The G1 row's
  *"does not hold against"* cell: *"X9 instrumenting the stall live at the
  moment of an open, which sees that one operation's plaintext and keys"*
  (`.planning/KEY-STALL-DISCUSSION.md:90`). The compartment table repeats it for
  a key read from registers at the moment of a view
  (`.planning/KEY-STALL-DISCUSSION.md:150`).
- **At rung 1 the model is discipline, enforced by nothing, until metal.**
  `docs/decisions/decision-deployment-custody.md:87-88`, and
  `docs/definitions/trust-boundary.md:83-84`: *"While chirality runs on CPython, its
  security properties are compile-time discipline"*.
- **The register root at rung 1 contradicts a tracked definition and sits on a
  deferred track.** A18 brings RR-C, a Linux kernel module, forward to rung 1
  (`.planning/KEY-STALL-DISCUSSION.md:230`), where
  `docs/definitions/trust-boundary.md:127-129` states rung 1 has no register
  custody. RR-C *"converts cold boot, DMA, swap and dumps, and leaves ring 0"*,
  both unpinned (`.planning/KEY-STALL-DISCUSSION.md:235-239`). The register root
  is on the track `docs/decisions/decision-scope.md:32-34` defers, so its build
  waits on the author call at `records/author-calls.md:53` or on the track.
- **`derive-not-store` and A8 pull apart.** The custody decision rules
  *"per-instance `derive-not-store`"*
  (`docs/decisions/decision-deployment-custody.md:55`), and the secure datum
  model defines it as *"One master secret lives only in registers"* with
  *"Everything per-datum is derived from it"*
  (`docs/definitions/secure-datum-model.md:65-68`). A8 rules out a root and the
  stall draws each key fresh (`.planning/KEY-STALL-DISCUSSION.md:34`, `:52`).
  The *not store* half holds under K2 and K8. The *derive* half, read as
  derivation from one root, does not, and no tracked decision says which reading
  governs.
- **Four tracked rows collide with A8 or L3, and none is edited from here.**
  - `docs/goals/password-manager.md:77-83`, condition 3, derives the vault key
    from the person's secret through `K35`'s hierarchy. A8 rules out the root,
    and under T2 the person's secret is one factor among K. Audit `F55`
    (`.planning/KEY-STALL-AUDIT.md:83`).
  - `docs/goals/password-manager.md:71-76`, condition 2, allows `K26`, a
    length-preserving cipher with no tag (`docs/arcs/crypto-primitives-arc.md:227`).
    L3 makes access successful decryption, and a decryption that always yields
    bytes grants nothing. Audit `F56` (`.planning/KEY-STALL-AUDIT.md:84`).
  - `crypto-primitives/K35`, *"keys descend from one seed"*
    (`docs/arcs/crypto-primitives-arc.md:236`), is a single-seed hierarchy, and
    A8 rules out a root for a stall's keys. Its boot-stage use stands outside
    key custody. Audit `F43` (`.planning/KEY-STALL-AUDIT.md:71`).
  - `ownership-and-trust/O14`, *"one master secret held only in registers,
    every per-datum key derived from it on demand"*
    (`docs/arcs/ownership-and-trust-arc.md:67`), and that goal's condition 7,
    *"The master secret lives only in registers"*
    (`docs/goals/ownership-and-trust.md:60`). A8 and
    `.planning/KEY-STALL-DISCUSSION.md:241-244` hold the first key of one
    unlock and no master secret. The audit did not read this row.
- **The split does not name its rung.** It reassembles at every open and shreds
  after, which is the weaker path `PRINCIPLES.md:179-180` warns of, and a plain
  Shamir split with one commitment over the recombined key sits between T2 and
  T3 without saying so. Audit `F57` and `F58`
  (`.planning/KEY-STALL-AUDIT.md:85-86`). Condition 4 owes it.
- **Recovery has no path.** Each open reseals under a fresh bundle key and fresh
  masks, so a share held on another device is dead after the first open it
  missed (`F19`, `.planning/KEY-STALL-AUDIT.md:29`), and an absent factor falls
  out at each reseal (`F20`, `:30`). The relay names no outside scheme for
  refreshing shares and pins none.
- **Three words collide with standing tree text.** *Seal* in `secret-seal` does
  no encryption (`lib/capability/secret.chiral:12-13`), where the model's
  sealed means encrypted and tagged (`.planning/KEY-STALL-CONTENTS.md:18`).
  *Factor* names a seat of the grade product in
  [[decisions/decision-grade-factors]] and an unlock here. *Lock* in
  `PRINCIPLES.md:209-211` is a tiered unlock, where L3's lock is sealed data
  (audit `F59`, `.planning/KEY-STALL-AUDIT.md:87`).
- **Research owed.** Every outside claim below is marked unpinned in the relay,
  and none has an `FD` row in [[records/findings]].
  - that a duplex AEAD over the tree's permutation commits to its key and
    binding (`.planning/KEY-STALL-LOCK.md:15`), and the four sealed-data
    candidates S1 to S4 (`:25`);
  - robust decoding of shares and its naming of a tampered share
    (`.planning/KEY-STALL-DISCUSSION.md:168`, `:190`, `:207`);
  - TRESOR, the x86 debug registers `DR0` to `DR3` and running the cipher in
    registers with interrupts off (`:168-183`), and whether a kernel module
    alone keeps Linux from reading them (`:230-234`);
  - the IOMMU's prevention of a device read and a device write (`:187-190`);
  - ORAM's cost per access (`:203`);
  - multi-key total memory encryption and SEV-SNP (`:154-157`);
  - FIDO2's `hmac-secret` as a token's answer to a challenge
    (`.planning/KEY-STALL-CONTENTS.md:82`);
  - the Sige7 and the RK3588's boot blob, IOMMUs and fit as a first device
    (`.planning/KEY-STALL-DISCUSSION.md:246-257`).
- **The adversary list is a draft.** `.planning/KEY-STALL-DISCUSSION.md:66-69`
  marks X1 to X9 drafted by the session and open to the author's correction, so
  the defence each condition is checked against can still move.

## State, 2026-10-02

Rulings since this goal was opened, each at the end of `records/author-calls.md`:
- **no root** (`:599`): whatever encrypts everything is a split root handled only in ceremony;
- **the root whole only inside the ceremony, for one derivation** (`:604`);
- **every recombination under the ceremony's handling** (`:605`): factors always required, configurable through named profiles, canonical the most hardened;
- **root logic replaced by verification built into the structure** (`:606`), with the capability and user model on top of the type system.

[[arcs/key-custody-arc]] gained `KC73` to `KC81` at its end. `KC81` is the
author's worked example: layered compartments, navigation derived under a
register-held key, and the owner as a position held through capabilities that
reach structure and never another user's contents. `.planning/ROOT-AUDIT.md`
holds 42 places the tree implies a root, with their resolutions in progress.
Q4 (where authority originates) and Q5 (who may start a succession) stay open.
