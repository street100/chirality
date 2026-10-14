# Capability and user model as the semiring's input

Report only, written 2026-10-03 to prepare an in-session discussion with the
author, the way `.planning/ROOT-AUDIT.md` prepared the root rulings. It edits no
other file. Every citation below was opened at the line given on 2026-10-03.
Tags in §2: **S** stated in the tree, **R** implied by a ruling, **P** proposed
here and unruled.

⚑ **2026-10-14:** the author's direction on how access is configured (one user model, a manifest view over these algebras, tags declared by modules and granted from the user model) is `records/author-calls.md:735`. A2, A5, A8 and A9 below take the manifest as their authoring form.

## 1. The direction

The author, 2026-10-03, verbatim:

> *"Yeah i think we can simplify a lot because the best way to universalize
> this would be the new semiring stuff we need to fully integrate with this.
> Basically we can have semiring need to get proper input from user and
> capability model and then the build is pretty semantically straightforward
> and probably pretty small overall"*

> *"This is where we need the highest level of security outside judgement core
> right? Im thinking full rounded cryptographic verification of responses.
> Needs to be wildly hard to forge. And also become the precedent we can upgrade
> core with"*

The first answers the session's proposal to inventory the capability and user
model with crypto and Shamir. It reads with M1 to M3
(`.planning/SEMIRING-MODELS-DISCUSSION.md:7-13`) and the draft layers D0 to D4
(`:30-45`): the judgment is parametric over an algebra signature (D0), each
algebra a named module with carrier, operations, order and laws (D1), an
interpreter checks the laws at staging (D2), the capability model and the user
model are named profiles over those algebras (D3), and the program carries the
grades its types imply with no ownership code of its own (D4). The thread
continues in `.planning/GRADE-ARCHITECTURE.md`, and its two open queue rows are
`GS1`, the research on the grade families, and `GS2`, the decision that
supersedes `docs/decisions/decision-grade-factors.md`
(`.planning/DISPATCH-QUEUE.md:350-351`; ruled at `records/author-calls.md:603`).

The second makes every answer the models give a cryptographically verified
answer. §5 carries it.

**The question.** What must the user and capability model hand the semiring, so
that the semiring does the enforcing and the build stays small? Where do crypto
(M3, verification primitives supplied to types) and Shamir (split values)
attach?

**The short answer this file reaches.** The models hand over two things. The
first is algebras: carriers, operations, orders and laws, with a safe default
each. The second is facts the algebras range over: the closed set of porttypes
and where each is minted, the holders, the profile's bound, the ask of each
ceremony use, and the epoch. Most of what the tree calls the capability model
is already one algebra, the authority set lattice, plus linear possession. The
user model needs no algebra of its own if a person is a holder and a position
is the set of capabilities that holder carries, which is `key-custody/KC81`'s
wording. Revocation, the wire and the ceremony's run stay outside the semiring
as events, and each answer they give the semiring carries a witness.

## 2. The input interface

### What every algebra hands the semiring

| item | why | from |
|---|---|---|
| carrier, `+`, `·`, `0`, `1`, order | D1's module contents | S `.planning/SEMIRING-MODELS-DISCUSSION.md:35` |
| the laws, checked at staging | an algebra failing its laws does not stage | S `:36`; the product of semirings is a semiring, `:40-45` |
| a safe default for code that never mentions it | the basic semiring embeds with the rest left at their defaults, and a pattern with no safe default makes every term mention it | S `.planning/GRADE-ARCHITECTURE.md:85-111` |
| a map from the coarser instance into the finer one | conservative extension. `{0, 1, ω}` into intervals keeps `·`, `0` and `1` and breaks `+`, so the map is lax and monotone | S `.planning/SEMIRING-MODELS-DISCUSSION.md:93-99`; `.planning/GRADE-ARCHITECTURE.md:308-309` |
| a run-time witness, where the grade carries security | the type and the witness both enforce it and must agree | R M3, `.planning/SEMIRING-MODELS-DISCUSSION.md:13`, `:114-118` |

### The algebras

| # | algebra | carrier, operations, order | what the models supply | run-time witness | tag |
|---|---|---|---|---|---|
| A1 | usage, possession | `{0, 1, ω}` with `qadd`, `qmul`, `qjoin`, `qfits` (`lib/typing/qtt.chiral:14-45`), the seat `kernel.chiral:17` imports. Intervals are the proposed refinement | which types are linear: every porttype, judged by `is-linear` (`docs/banks/capability.md:145-150`). The capability model names the porttypes; nothing else | a one-use nonce or a counter sealed in the stall | S carrier; P intervals, `GS1` |
| A2 | authority, exercise | sets of capabilities, `⊇` order, `∪` as `+`, `∩` as `·`, `∅` as `0`, all as `1`. The effect row at an arrow is checked as it | the closed universe of capabilities (the port set), the capability each crossing takes, and the profile's bound. A profile already narrows by intersection (`lib/lowering/compile-front.chiral:275-285`) | the binary's measured identity, and a token tag where a capability crosses a process | S `docs/decisions/decision-grade-factors.md:55-58`, `:77`, `:155-159`, content kept by `records/author-calls.md:603` |
| A3 | compartment view | `none < view < write`, a three-point chain | per compartment, a view and a write capability, write containing view | the compartment's seal tag | S grade values at `docs/arcs/key-custody-arc.md:338` (`KC57`); P the chain, and that it sits inside A2 as two capability kinds per compartment |
| A4 | ownership, whose | the holder of a compartment's contents capability | the boundary where a compartment's contents capability is first minted, and the move that hands it on | the seal binds the compartment's holder index as associated data | S `.planning/SEMIRING-MODELS-DISCUSSION.md:51-56`; P reading "whose" off A1 and A2 |
| A5 | user model, who | principals: one person on one device is one stall (`docs/goals/key-custody.md:202-207`). A position is the set of capability kinds a principal holds. Structure capabilities (delete, move, back up ciphertext) and contents capabilities are separate kinds | the principals, and for each the position. The owner's position holds structure kinds over every compartment and contents kinds over its own alone | the token's tag covers the principal index | R `docs/arcs/key-custody-arc.md:528` (`KC81`); R M-position, `.planning/ROOT-AUDIT.md:182`; P principal as an erased index, §8 Q1 |
| A6 | secrecy | a label lattice, `{L, H}` first; meet as `+`, join as `·`, `0 = H`, `1 = L` | the lattice, and a declassification capability with no constructor | the level in the seal's associated data | S `docs/decisions/decision-grade-factors.md:76`, `:172`; default open, `:193-197` |
| A7 | rung | the ladder T0 to T3 per axis, a chain. Composition takes the weaker | the minimum rung per axis each requirement names, and each provider's rung | the verdict is typed evidence whose grade names its rung | R `.planning/ROOT-AUDIT.md:219` (R27); S `docs/definitions/split-role.md:66-79`; S `ownership-and-trust/O8` lists *a grade factor* as one carrier (`docs/arcs/ownership-and-trust-arc.md:61`); P as a grade, §8 Q3 |
| A8 | epoch | per capability, a counter the stall advances at each revoke and rotate | where the epoch lives, and that revoke advances it | the epoch is in the tag, so a stale token fails | S `.planning/SEMIRING-MODELS-DISCUSSION.md:126`; R revoke is re-key, `.planning/ROOT-AUDIT.md:199` (R7), `key-custody/KC49`; P epoch as a run-time index only |
| A9 | origin | the declaring crossing of each porttype | that each porttype is minted only at its declaring crossing into a holder of that porttype alone, and no origin holds another's | the minting piece's tag on the first instance | R `records/author-calls.md:607`; R R1 and R2 words, `.planning/ROOT-AUDIT.md:193-194`; P a static index, checked by disjointness |

Time, space and availability stay as `docs/decisions/decision-grade-factors.md:74-78`
states them. The models supply nothing to them.

**Two of the structures fail the semiring signature.** A fractional share has no
`0` and is a partial algebra (`.planning/GRADE-ARCHITECTURE.md:310`). Origin
(A9) is disjointness of holders, which is a partial operation of the same kind,
and split-role's provenance check is the same shape
(`docs/definitions/split-role.md:46-53`). The proposal above keeps the
signature to semirings: the compartment view becomes the A3 chain inside A2,
and origin becomes a static index checked by disjointness in the combine's type,
where split-role already puts it. §8 Q2 puts the fork.

### Facts the models hand over beside the algebras

| fact | where it is today | state |
|---|---|---|
| the port set, the closed universe of A2 | 51 externs and 8 porttypes in the nine `lib/ports/*.port` sheets; `Secret` at `lib/capability/secret.chiral:21` | built; 67 crossings sit outside the floor (`docs/arcs/tool-authority-arc.md:213`, `TA15`) |
| the hand-down of capabilities to `main` | `docs/decisions/decision-effect-facets.md:44-46`; `lib/ports/clock.port:35-38` names the interim | unbuilt. No crossing returns a `Clock` or a `Timer`, measured by grep: `lib/ports/clock.port:32` consumes one and nothing yields one |
| where each porttype is minted | `adopt-fd` from any `I64` (`lib/ports/fd.port:32`), `adopt-pty` (`lib/ports/pty.port:36`), `env-open` from `Unit` (`lib/ports/clock.port:39`), `secret-seal` from any `Bytes` (`lib/capability/secret.chiral:36`) | each one mints from a plain value; `TA14` owns the rule (`docs/arcs/tool-authority-arc.md:212`) |
| the profile as the only configuration | four clause heads, any other refused (`lib/surface/parse.chiral:855-872`) | the guarantees field is required (`docs/decisions/decision-program-kinds.md:79`) and unparsed |
| `ask(u)` per ceremony use | a total function from the closed `Use` type in the profile's guarantees (`docs/arcs/parts/key-custody-KC82.md:184-185`, question 4 at `:249`) | designed; order at `:251` |
| conformance of a model profile | requirement against provided subtyping (`docs/decisions/decision-profiles.md:79-85`) | unbuilt (`docs/definitions/status-ledger.md:177`) |
| a model frozen after staging | `SigB`, `Frozen`, one linear `freeze` (`lib/typing/reflect-floor.chiral:6-15`) | seeded at the type level; the floor `E45` is unbuilt (`docs/banks/capability.md:151-164`) |

`lib/` holds no principal, user or owner type. A grep for those words across
`lib/` finds comments only.

## 3. The inventory

Verdicts: **input** becomes a semiring input; **subsumed** is carried by one;
**conflict** collides with the direction; **outside** stays outside it, with
the reason.

| # | where | defines, assumes or leaves room for | verdict | why |
|---|---|---|---|---|
| 1 | `docs/decisions/decision-grade-factors.md:55-62`, `:77`, `:131-151` | authority as a set lattice, superset order, the root rule, the Adhikara laws | input | A2's content. The note is superseded (`records/author-calls.md:603`) and parts 1 to 6 stay as the built-in algebras (`:23-25`) |
| 2 | `docs/decisions/decision-grade-factors.md:62` | revocation and delegation stay with the brokers | outside | FD-65 finds revocation a run-time forwarder everywhere and no static grade that revokes (`:146-151`). A8 carries its witness |
| 3 | `docs/decisions/decision-graded-kernel.md:39-49`, `:114-125` | the factor width frozen, at four then six | conflict | M1 reopens it; `GS2` replaces the freeze (`records/author-calls.md:603`) |
| 4 | `docs/decisions/decision-effect-facets.md:30-49` | possession and exercise, joined by signatures | input | A1 and A2. The join by construction becomes A2's check that held values supply the row (`:211-215`) |
| 5 | `docs/decisions/decision-effect-facets.md:44-46` | the profile hands `main` its capabilities | input | A9's origin. R3 adds that the spawner keeps nothing (`.planning/ROOT-AUDIT.md:195`) |
| 6 | `docs/decisions/decision-effect-facets.md:77-86` | the Pi's seat count, frozen | conflict | the seat count moves with `GS2` (`records/author-calls.md:603`) |
| 7 | `docs/decisions/decision-profiles.md:26-28` | the port set is profile-invariant | input | A2's closed universe. R4 asks that instances land in disjoint holders (`.planning/ROOT-AUDIT.md:196`) |
| 8 | `docs/decisions/decision-profiles.md:68-91` | requirement type, composite type, conformance by subtyping | subsumed | D3's law that a modified model is a new profile passing the same check |
| 9 | `lib/lowering/compile-front.chiral:275-285` | several profiles intersect: *"A profile is an ATTENUATION of that closed set"* | input | already A2's `·` at the profile layer, in live code |
| 10 | `lib/surface/parse.chiral:855-872`; `docs/decisions/decision-program-kinds.md:79` | four profile clauses; the guarantees field required and absent | input | the carrier for `ask(u)` and the succession picks (`KC82` U1, `docs/arcs/parts/key-custody-KC82.md:310`) |
| 11 | `docs/decisions/decision-brokers.md:23-25` | the emergent broker | subsumed | it is A2 checked at each arrow (`:88-90`) |
| 12 | `docs/decisions/decision-brokers.md:26-32`; `docs/modules/modules-broker.md:28-40` | the component broker: lifecycle, grant, revoke, audit | outside | run-time events. R5 splits it into four pieces, each its own holder (`.planning/ROOT-AUDIT.md:197`). Each answer it gives carries a witness, §5 |
| 13 | `docs/modules/modules-broker.md:52-60` | Adhikara's four invariants | subsumed | three are A2 laws (`docs/decisions/decision-grade-factors.md:138-143`); revocation transitivity keeps its event |
| 14 | `docs/decisions/decision-brokers.md:75-80` | E61: home-referenced authority or attenuation chains | outside | the wire's shape. Its witness is §5's travelling signature, and R6 bears on its root key (`.planning/ROOT-AUDIT.md:198`) |
| 15 | `docs/decisions/decision-tool-capability.md:41-65` | naming authority: may a holder turn a name into a descriptor | input | two capability kinds in A2, naming and descriptor |
| 16 | `docs/decisions/decision-tool-capability.md:67-97` | narrowing is structural because refinement is numeric | input | A5's principal index and A3's compartment index need an erased index over data terms, which `crypto-primitives/K36` measures absent (`docs/arcs/crypto-primitives-arc.md:237`) |
| 17 | `docs/decisions/decision-tool-capability.md:185-207` | attenuation exists and is unwired | subsumed | it becomes A2's order check, built once in the kernel |
| 18 | `docs/definitions/permission-model.md:28-34` | a grant is an authority; holding it is the authority | subsumed | A1 possession |
| 19 | `docs/definitions/permission-model.md:36-57` | authority stratified by altitude; a guard must lower | subsumed | the monotone translation law (`docs/decisions/decision-grade-factors.md:143`) and `preserve-check` |
| 20 | `docs/definitions/permission-model.md:59-83` | permission as agreement; a split is the same shape | outside | split-role's evidence. A7 carries its rung |
| 21 | `docs/definitions/permission-model.md:85-96` | Move, Attenuate, Delegate | subsumed | Move is A1, Attenuate is A2's order, Delegate is a *may pass on* capability kind in A2 |
| 22 | `docs/definitions/permission-model.md:97-101` | revoke by reclaim, expiry or re-key from derive-not-store | conflict | re-key from a surviving input reads as a root (R7, `.planning/ROOT-AUDIT.md:59`, `:199`). The draft is dated 2026-07-23 (`:7`) and predates every ruling at `records/author-calls.md:599-613` |
| 23 | `docs/banks/capability.md:131-179` | non-forgeability as four mechanisms | input | no constructor and linearity are A1; the frozen port set is A2's universe; the reflective floor guards the models themselves |
| 24 | `docs/banks/capability.md:205-227`, `:229-246`, `:263-275` | delegation over the wire, revocation, broker custody | outside | events and the wire, as rows 2, 12 and 14 |
| 25 | `docs/banks/capability.md:248-261` | the trust tier in the type | input | A7 |
| 26 | `docs/banks/capability.md:279-312` | display rides a 0-quantity binding of the cap | subsumed | A1's `0`. Its prerequisite, `erased-allow` at `lib/typing/effects.chiral:39`, has no caller (`docs/banks/capability.md:295-305`) |
| 27 | `docs/definitions/split-role.md:19-28` | a split is a role the profile supplies | input | `KC82` Shape C rides it (`docs/arcs/parts/key-custody-KC82.md:174-197`) |
| 28 | `PRINCIPLES.md:184-189` | the split value: one type, shares move-only, reconstruction an effect | input | A1 for shares, A2 for the combine crossing, A7 for its rung, §4 |
| 29 | `.planning/ROOT-AUDIT.md:193-196`, R1 to R4 | every authority grade traced to one holder of the whole port set | input | A9. Closed by `records/author-calls.md:607`; the words land in `GS2`'s decision |
| 30 | `.planning/ROOT-AUDIT.md:233`, R41; `docs/arcs/chirality-machine-arc.md:237` (`CM15`) | a privilege field and the reset capability | outside | the silicon's mode becomes capability tags; deferred hardware, its rows owned there |
| 31 | `docs/arcs/key-custody-arc.md:501` (`KC77`) | structural verification of R1, R5 and R41 | subsumed in part | R1 lands in `GS2`. R5 and R41 remain |
| 32 | `docs/arcs/key-custody-arc.md:528` (`KC81`) | owner as a position held through capabilities; structure apart from contents | input | A5 |
| 33 | `docs/arcs/key-custody-arc.md:337-338` (`KC56`, `KC57`) | compartments; the view as a crossing gated on view, write or neither | input | A3 and A4. The boundary is where A4's capability is minted (`.planning/SEMIRING-MODELS-DISCUSSION.md:56`) |
| 34 | `docs/arcs/key-custody-arc.md:306` (`KC25`); `docs/goals/key-custody.md:202-207` | two people's stalls on one device; a person field in code stops nothing | input | A5's principal index, checked by type and by seal. The mechanism is the author's (`records/author-calls.md:598`) |
| 35 | `docs/arcs/key-custody-arc.md:500` (`KC76`) | the ceremony reachable only where types permit | subsumed | an invoke capability is one A2 kind, held by the works the profile names |
| 36 | `docs/arcs/key-custody-arc.md:552` (`KC83`); `docs/decisions/decision-ceremony.md:67-71` | a held capability is a ceremony factor | subsumed in part | the capability half is A2 parameters on the ceremony's crossing. The person half is `KC32`'s (`records/author-calls.md:597`) |
| 37 | `docs/arcs/key-custody-arc.md:551` (`KC82`) | the witness-bound run; `ask(u)` and its order | outside | the run is events. Its witnesses are linear porttypes, so A1 checks them. `ask(u)` is checked by profile conformance at load, outside the per-term grade |
| 38 | `docs/arcs/key-custody-arc.md:553` (`KC84`) | the dedication, an unforgeable grant under an access manifest | outside | its own core by position (`records/author-calls.md:610`). The grant it issues is an A2 capability |
| 39 | `docs/arcs/key-custody-arc.md:498` (`KC74`) | the chained record | outside | the log every witness lands in; a split truth and sealed (`records/author-calls.md:612`) |
| 40 | `docs/decisions/decision-reflective-floor.md:68-69` | succession initiation a linear capability | input | an A2 kind; who holds it is profile-set (`records/author-calls.md:608-610`) |
| 41 | `docs/arcs/tool-authority-arc.md:211-212` (`TA13`, `TA14`) | the capability mints at the open; no mint from a raw word | input | the code half of A9 and the root rule. `TA14`'s mint class is A9's declaration |
| 42 | `docs/arcs/tool-authority-arc.md:213` (`TA15`) | 67 crossings outside the floor | input | A2's universe is complete only when every crossing is declared in a sheet |
| 43 | `docs/arcs/tool-authority-arc.md:214` (`TA16`) | `run-filter` ignores its input | outside | a primitive defect with no authority content |
| 44 | `docs/arcs/tool-authority-arc.md:56-61` | a spawned child inherits the parent's principal | outside | the host's principal at rung 1. A5's principal is chirality's own and binds nothing in the host |
| 45 | `lib/ports/fd.port:32`, `lib/ports/pty.port:36`, `lib/ports/clock.port:39`, `lib/capability/secret.chiral:36` | four mints from a plain value | conflict | with the root rule at `docs/decisions/decision-grade-factors.md:58`; `TA14` and the profile hand-down retire them |
| 46 | `lib/typing/qtt.chiral:7-14`; `lib/typing/kernel.chiral:17` | the grade instance as the swappable seat | input | D0's seat, live in the native kernel |
| 47 | `lib/typing/effects.chiral:32`, `:35-44` | a second quantity type `Qtt`; on-apply, erased-allow, on-binder | input | A2's containment and A1's linear binder. Two quantity types exist in `lib/` |
| 48 | `lib/typing/reflect-floor.chiral:1-15` | the judgment staged in and frozen | outside | the guard that keeps D3 from changing at run time |
| 49 | `docs/arcs/crypto-primitives-arc.md:142-144`, `:218` (`K17`) | the crypto modules carry no identity, principal or permission type | outside | by design. A5's index enters a seal only as associated-data bytes |
| 50 | `docs/arcs/crypto-primitives-arc.md:232` (`K31`) | bearer capability or membership proof; permission proved without identity | input | the witness shape for a capability that travels; collides with a principal-named token, §7 |
| 51 | `docs/arcs/crypto-primitives-arc.md:237` (`K36`) | ciphertext indexed by erased key and context terms | input | the carrier A3, A4 and A5's indices need |
| 52 | `docs/arcs/crypto-primitives-arc.md:236` (`K35`) | keys descend from one seed | conflict | a seed root (R15); resolved by the boot ceremony (`.planning/ROOT-AUDIT.md:207`) |
| 53 | `docs/definitions/secure-datum-model.md:66-71` | one master secret in registers | conflict | `records/author-calls.md:599`, `:604`; amendment owed (`.planning/DISPATCH-QUEUE.md:356`, `RA-2`) |
| 54 | `docs/arcs/native-protocol-arc.md:66` (`N7`) | Shamir over GF(256), example reviewed, SPEC unwritten | outside | the arithmetic the split type calls; no module in `lib/`, measured by grep |
| 55 | `docs/arcs/key-custody-arc.md:320`, `:322` (`KC39`, `KC41`) | the split's rung, and the rung in its type | input | A7 |
| 56 | `docs/elements/catalog.md:170`, `:173`, `:175`, `:196`, `:203` | `E40`, `E43`, `E45`, `E54`, `E61` filed `OT` | conflict | the direction integrates the model now; the track is build-deferred (`docs/decisions/decision-scope.md:32-34`; `records/author-calls.md:53`) |

## 4. Crypto and Shamir

### Where M3's witnesses attach

| grade | witness | keyed by | verified by |
|---|---|---|---|
| A1 multiplicity | a one-use nonce the stall marks spent (`.planning/SEMIRING-MODELS-DISCUSSION.md:122`) | the stall's working key | the stall, at the next open |
| A2 authority | the binary's measured identity (`:128`); a token tag over the capability, holder, epoch | a working key the ceremony derives under the issuing piece's label | the piece at the far end of the crossing |
| A3 view | a caveat that narrows a token (`:123`) | the same key, chained | whoever opens the compartment |
| A4, A5 whose, who | the principal and holder index inside the tag (`:124`) | the stall's working key | the stall that holds the compartment |
| A6 secrecy | the level in the seal's associated data (`:125`) | the seal's key | the open |
| A7 rung | the verdict's grade names its rung (`.planning/ROOT-AUDIT.md:219`) | the provenance piece's attestation key (R33, `:225`) | the consumer of the verdict |
| A8 epoch | the epoch in the tag (`.planning/SEMIRING-MODELS-DISCUSSION.md:126`) | the stall's working key | the stall; revoke advances it |
| erased indices | each security-bearing index bound into associated data (`:127`) | the seal's key | the open |

Every key above is a working key: the ceremony recombines the split root, derives
each working key under its own label, and shreds the whole
(`records/author-calls.md:604`; `docs/decisions/decision-ceremony.md:52-54`). A
witness bites only where its verifier sits out of the attacker's reach
(`.planning/SEMIRING-MODELS-DISCUSSION.md:130-135`).

### The split value as a type the semiring carries

`PRINCIPLES.md:184-189` states it: one type, shares move-only and zeroed on drop,
reconstruction an effect, verification in the type. Under §2 it is three grades
and one crossing:

- each share is linear (A1 at `1`), so a share is never copied or dropped;
- the combine is a crossing in the row (A2), and its capability is the
  ceremony's invoke capability (`KC76`), so code that does not hold it cannot
  name the combine;
- the share's rung is T2 or T3 (A7), so a requirement that names T3 refuses a
  T2 split at typecheck, its shortfall a typed gap
  (`docs/definitions/split-role.md:66-72`);
- the combine's output is `KC82`'s `Derived(n, labels(u))`, linear and carrying
  only the labels the use needs (`docs/arcs/parts/key-custody-KC82.md:207`).

The arithmetic beneath it is `native-protocol/N7`, an example with no module
(`docs/arcs/native-protocol-arc.md:66`). Robust decoding is `KC2`
(`docs/arcs/key-custody-arc.md:283`), the masks and commitment `KC31` (`:312`).
The record of `:612` is itself a split truth: copies held by independent
writers (T1), which one device's stall lacks (`records/author-calls.md:612`).

### `KC39`'s rung question

`KC39` asks whether the stall's split is plain Shamir with a whole-key
commitment, named as such, or per-share commitments that reach T3
(`docs/arcs/key-custody-arc.md:320`). With A7 a grade, the answer is a
requirement the profile states and the semiring checks. Three texts lean on it.
`PRINCIPLES.md:176-178` puts anything where silent corruption matters at T1 or
T3. The canonical profile is the most hardened (`records/author-calls.md:605`).
`KC41` puts the rung in the type and waits on `KC39` (`:322`). §8 Q4 puts it.

### What of the crypto arc this needs

| row | why the models need it |
|---|---|
| `K4`, the sponge as hash, MAC and KDF (`docs/arcs/crypto-primitives-arc.md:205`) | every witness tag, and each working key's derivation |
| `K19`, the AEAD (`:220`) | seals whose associated data binds A4 to A8 |
| `K23`, the domain separator (`:224`) | `labels(u)` and each piece's key label |
| `K30`, the nonce discipline (`:231`) | A1's one-use nonce and the run id |
| `K18`, randomness (`:219`) | fresh draws for the run id and for re-key |
| `K36`, the key-and-context index (`:237`) | the carrier for every erased index above |
| `K8`, `K9`, the signature (`:209-210`) | only for a witness checked by a third party, §5 |
| `K31`, the grant (`:232`) | the witness shape for a capability that travels |
| `K17`, the user-naming refusal (`:218`) | keeps the principal out of the crypto layer, so it enters as bytes |

**Live crypto, measured.** `lib/crypto/chacha.chiral` (163 lines) and
`lib/crypto/poly1305.chiral` (245 lines) are RFC 8439: `poly1305-mac` at `:183`,
`aead-seal` at `:213`, `aead-open` at `:234`. Both are pure, bind no extern,
and state their length preconditions in comments with no type behind them
(`lib/crypto/chacha.chiral:3-9`). Neither is the arc's Keccak machine. The
`Secret` porttype seals with *"No crypto here"* (`lib/capability/secret.chiral:12-13`).

## 5. Verified responses

### The rule

Every answer the user and capability model gives the semiring carries a
cryptographic witness, and a piece apart from the one that produced it checks
it (`records/author-calls.md:607`). The answers:

| answer | produced by | example |
|---|---|---|
| possession or position | the holder's stall | principal `p` holds view of compartment `c` at epoch `e` |
| ownership grade | the stall that holds the contents capability | compartment `c` is `p`'s |
| attenuation | the piece that narrows | token `t'` is `t` with write dropped |
| grant | the grant piece of R5 | the ports for one grant, moved |
| revocation | the revoke piece of R5 | epoch of `c` advanced to `e + 1` |

Static answers need no tag. The models as profiles are checked once at staging
and frozen (D2; `lib/typing/reflect-floor.chiral:1-15`). What the run sees of
them is the measured identity of the build
(`.planning/SEMIRING-MODELS-DISCUSSION.md:128`). Only run-time answers are
signed.

**What the witness binds.** One canonical encoding of:

1. the query: the use `u`, the capability kind, the compartment and the
   principal index;
2. the run: `KC82`'s run id `n` drawn from the record's head
   (`docs/arcs/parts/key-custody-KC82.md:176-180`), or a fresh nonce outside a
   ceremony run;
3. the answering piece: its label, the same label its working key is derived
   under;
4. the grade answered, in its algebra's carrier;
5. the epoch.

**What keys it.** A working key the ceremony derives under the answering
piece's label, one key per piece, so a captured piece forges only its own
answers (`docs/decisions/decision-ceremony.md:52-54`, `:72-75`).

**The rung.** The type and the witness are two representations of one fact,
compared, which is T1 on `PRINCIPLES.md:172`. T1 holds only while the writers
are independent: the compiler wrote the type and the run-time piece wrote the
tag, and on one device they share a machine (`records/author-calls.md:612`,
KS-60). The key itself sits at T2 or T3 through the ceremony's split. On
`docs/definitions/certificate-discipline.md:58-62`'s ladder a signed answer is the
weakest tier, *"a signature over a prior check reused by content hash"*.

**Tag or signature.** A tag under a key the producer and verifier share
convinces the verifier and no one else, and the verifier can forge answers to
itself, which gains it nothing. An answer that travels, to another runtime, a
copy of the record (`KC74`) or across the wire (`E61`), needs a signature a third
party can check (`K8`, `K9`). §8 Q5 puts the split.

### What the tree already holds toward it

| what | where |
|---|---|
| M3: crypto supplies verification primitives to the types | `.planning/SEMIRING-MODELS-DISCUSSION.md:13` |
| the witness per axis and where it bites | `.planning/SEMIRING-MODELS-DISCUSSION.md:101-136` |
| producer trusted for nothing, a small checker re-runs | `docs/definitions/certificate-discipline.md:9-31` |
| a verdict is typed evidence whose grade names its rung | `.planning/ROOT-AUDIT.md:219`, R27 |
| the attestation key is a ceremony working key, signing a typed crossing only the provenance piece holds | `.planning/ROOT-AUDIT.md:225`, R33 |
| the witness-bound run: each piece mints a linear witness carrying the run id, and the combine refuses a mixed product | `docs/arcs/parts/key-custody-KC82.md:174-215` |
| a held capability as a ceremony factor, a second thing to forge | `records/author-calls.md:611` |
| a type a run-time witness contradicts is refused, alarmed, quarantined | `docs/arcs/key-custody-arc.md:339`, `KC58` |
| the chained record every run lands in | `docs/arcs/key-custody-arc.md:498`, `KC74` |

`KC82`'s witnesses are linear porttypes, checked by the type. None of them is
cryptographic yet. The rule above adds the tag beside each one.

### Honest limits

- **A witness proves who answered and that the answer is unaltered.** It does
  not prove the answer right. A captured piece signs wrong answers with a valid
  key. What bounds the damage is structure: one key per piece, and each answer
  checked by another piece (`records/author-calls.md:606`). Only re-derivation
  proves an answer right (`docs/definitions/certificate-discipline.md:25-29`).
- **Ring 0 at rung 1 reads the working keys.** It reads the debug registers
  beneath every crossing (`.planning/ROOT-AUDIT.md:105`, `:230`, R38), so a
  ring-0 attacker at rung 1 forges any tag. Rung 2 converts it through `KC65`.
- **Register custody is on the deferred track** (`docs/decisions/decision-scope.md:32-34`),
  so the working keys the rule needs have no built home.
- **Cost.** A grade check at compile time signs nothing. The run-time cost is
  one tag per dynamic answer, and the count of dynamic answers per operation is
  unmeasured. A signature costs far more than a tag, and its position class is
  the crypto arc's (`docs/arcs/crypto-primitives-arc.md:145-161`). Against
  *"pretty small"*, the build adds one canonical encoding, one tag call per
  answer kind, and one check per consuming piece. The bytes and cycles are owed
  a measurement.

### The precedent for the judgment core, a later upgrade

The same scheme upgrades the core's verdicts later. R28 splits `kernel-core`
into its judgments, each a checker over its own seam: QTT typing, grade
accounting, NbE conversion, positivity and totality, the certificate verifier
(`.planning/ROOT-AUDIT.md:220`; `docs/decisions/decision-split-checker.md:49-55`).
Each judgment's verdict would carry a witness binding the term's digest, the
judgment, the piece and the run, keyed by that piece's working key and checked
by another piece or by the tiny proof-checkers of
`docs/decisions/decision-split-checker.md:81-85`. The signature carries a
verdict between pieces and lets it be reused. Re-derivation still decides it,
since a signature is the lowest certificate tier. This file names the upgrade
and designs none of it.

## 6. What collapses

Counted against the texts and rows in §3.

| text or row | before | under the direction | count |
|---|---|---|---|
| `docs/definitions/permission-model.md:85-101`, the four grant operations | four operations, one built | Move, Attenuate and Delegate become A1 and A2; Revoke stays | 3 of 4 subsumed |
| `docs/banks/capability.md` Shards A to H | eight shards | A, B (three of four mechanisms), C and H subsumed; F becomes A7; D, E and G stay outside | 4 subsumed, 1 input, 3 outside |
| Adhikara's invariants (`docs/modules/modules-broker.md:53-55`) | four protocol invariants | three are A2 laws; revocation keeps its event | 3 of 4 |
| `docs/decisions/decision-brokers.md` | two brokers | the emergent broker is A2; the component broker stays, split by R5 | 1 of 2 dissolved |
| `key-custody/KC77` | R1, R5, R41 | R1 lands in `GS2`'s text | 1 of 3 |
| `key-custody/KC76` | its own mechanism | an A2 kind on the ceremony's crossing | smaller |
| `key-custody/KC83` | person and capability factors | the capability half is A2 | half |
| `key-custody/KC57` | a view grade of its own | two A2 kinds per compartment | smaller |
| `key-custody/KC25`, A5 | a mechanism unruled | a principal index checked twice | smaller, if Q1 takes (a) |
| the user model | a model to design | principals, positions, two capability kinds | no new algebra, if Q1 takes (a) |

**Nothing becomes unnecessary outright** except texts already superseded:
`docs/decisions/decision-grade-factors.md` and the freeze at
`docs/decisions/decision-graded-kernel.md:44-46`. Ten texts or rows shrink.

**What still has to be built**, ten pieces:

1. D0 and D2: the signature and the law checker at staging, the `GS2` decision then `enforcement/N30` (`docs/arcs/enforcement-arc.md:574`). The seat exists (`lib/typing/qtt.chiral:7-10`).
2. A2 in the kernel: the row as the set lattice, `enforcement/N25` (`:569`).
3. The mint rule: `TA13` and `TA14` (`docs/arcs/tool-authority-arc.md:211-212`), retiring the four mints of inventory row 45.
4. The hand-down of capabilities to `main`, without which `Clock` and `Timer` have no source.
5. The guarantees clause and requirement-against-provided subtyping (`KC82` U1 and U3, `docs/arcs/parts/key-custody-KC82.md:310`, `:312`).
6. The model profiles themselves, a capability model and a user model, and a canonical profile. No file names one (`docs/arcs/parts/key-custody-KC82.md:105`).
7. The erased index over data terms (`K36`).
8. The witness: the tag, the canonical encoding, the working keys (`K4`, `K19`, `K23`, `K30`; `KC82`, `KC74`).
9. A caller for `erased-allow` (`E171`).
10. The split value type and its Shamir module (`N7`'s SPEC, unwritten).

No line count is claimed. The direction's *"pretty small"* is plausible for 1,
2, 3 and 9, which change existing code. Items 6 to 8 and 10 are new.

## 7. Conflicts

| # | the conflict | the settled line |
|---|---|---|
| X1 | the frozen factor width against M1's extensible set | `docs/decisions/decision-graded-kernel.md:44-46`, `:121-122`; superseded by `records/author-calls.md:603`, decision owed (`GS2`) |
| X2 | the Pi's frozen seat count | `docs/decisions/decision-effect-facets.md:82-83`; moves with `GS2` (`records/author-calls.md:603`) |
| X3 | a law checker in the trusted base against *"grows the data ... not the judgment logic"* | `docs/decisions/decision-graded-kernel.md:32-34`; D2 makes the law checker trusted (`.planning/SEMIRING-MODELS-DISCUSSION.md:42-43`) |
| X4 | *"the semiring does the enforcing"* against revocation as an event no grade decides | `docs/decisions/decision-grade-factors.md:62`, `:146-151`; `docs/decisions/decision-brokers.md:96-100` |
| X5 | integrating the model now against the deferred track | `docs/decisions/decision-scope.md:32-34`; `E40` at `docs/elements/catalog.md:170`; the open row `records/author-calls.md:53` |
| X6 | revocation by re-key from derive-not-store against no root | `docs/definitions/permission-model.md:97-101`; `records/author-calls.md:599` (R7) |
| X7 | one master secret against no root | `docs/definitions/secure-datum-model.md:66-71`; `records/author-calls.md:599`, `:604` |
| X8 | one seed hierarchy against no root | `docs/arcs/crypto-primitives-arc.md:236` (`K35`); `records/author-calls.md:599` (R15) |
| X9 | four mints from plain values against the root rule | `lib/ports/fd.port:32`, `lib/ports/pty.port:36`, `lib/ports/clock.port:39`, `lib/capability/secret.chiral:36`; `docs/decisions/decision-grade-factors.md:58` |
| X10 | a token that names its principal against permission proved without identity | `.planning/SEMIRING-MODELS-DISCUSSION.md:124`; `docs/arcs/crypto-primitives-arc.md:232` (`K31`) |
| X11 | a principal in the witness against the crypto layer naming no user | `docs/arcs/crypto-primitives-arc.md:142-144`; resolved if the principal enters only as associated-data bytes |

## 8. Questions for the author

**Q1. Is a person an algebra, or a holder?** ⚑ **Ruled 2026-10-03, neither: a user is its own typed access verifier, checked beside possession, allowed a capability through a typed dedication made in a ceremony (`records/author-calls.md:614`).**
The user model can be a grade axis of its own, with sets of principals as values
the checker computes with. Or a person can be a holder: a principal is an index
on the capabilities it carries, and its position is the set it holds. The first
needs principals known at compile time, and people enroll at run time. The second
uses the capability algebra already planned and matches the words of `KC81`,
*"a position through holding capability access as individual keys"*.
Options: (a) a holder, the principal an erased index on capability types and
bound into each seal; (b) a principal algebra beside the others; (c) both, the
index first and an algebra later if a rule needs it.
Recommendation: (a). It adds no algebra, and the type and the seal check the
same index twice.
*Ids: A4, A5; `.planning/SEMIRING-MODELS-DISCUSSION.md:52`, `:67`, `:139`;
`key-custody/KC81`, `KC25`; `records/author-calls.md:598`.*

**Q2. Does the semiring accept partial algebras?** ⚑ **Ruled 2026-10-03: (a), semirings only, with partial structures handled outside by their own mechanisms (`records/author-calls.md:615`).**
Two needed structures have no zero: fractional shares, and disjoint origins of
authority. A semiring-only signature keeps the trusted checker small and the
product law simple. Accepting partial algebras admits separation-logic shares
and needs a second law kit.
Options: (a) semirings only, views as the `none < view < write` chain inside the
authority algebra and origin a static index checked by disjointness in the
combine's type; (b) admit partial commutative monoids beside semirings.
Recommendation: (a). `KC57` asks for three values, which the chain gives
exactly, and split-role already checks disjointness.
*Ids: A3, A9; `.planning/GRADE-ARCHITECTURE.md:310`; EN-42
(`records/enforcement-arc.md:473`); `key-custody/KC57`;
`docs/definitions/split-role.md:46-53`.*

**Q3. Does the rung ride the grade?** ⚑ **Ruled 2026-10-03: (a), a grade (`records/author-calls.md:616`).**
How strongly a fact is held (T0 to T3) can be a grade, so the checker refuses a
composition that falls below the rung a requirement names. Otherwise it stays a
label the auditor reads. `O8` lists a grade factor as one carrier, and R27 wants
every verdict's grade to name its rung.
Options: (a) a grade, a chain where composition takes the weaker; (b) a
refinement predicate; (c) a classification kind.
Recommendation: (a). It is the one carrier the semiring enforces.
*Ids: A7; `ownership-and-trust/O8`; `key-custody/KC41`; R27;
`docs/definitions/split-role.md:74-79`.*

**Q4. Which rung does the stall's split sit on?** ⚑ **Ruled 2026-10-03: Shamir plus each share sealed in a compartment plus encrypted navigation, so the rung bears less (`records/author-calls.md:617`).**
Plain Shamir hides the secret and reconstructs a tampered share into a wrong
value with no signal. Per-share commitments catch and name the tampered share.
Options: (a) per-share commitments, T3, in every profile; (b) T3 canonical, and
T2 with a whole-key commitment allowed in a lighter profile as a typed gap;
(c) T2 with the commitment everywhere.
Recommendation: (b). It follows *"canonical is going to go most hardened"* and
keeps the lighter path visible in the type.
*Ids: `key-custody/KC39`, `KC41`; `PRINCIPLES.md:176-178`;
`records/author-calls.md:605`.*

**Q5. Which verified responses are signed, and which are tagged?** ⚑ **Ruled 2026-10-03: canonical tags everything, signs what travels, and signs actions under a careful scheme (`records/author-calls.md:618`).**
A tag under a shared key convinces only the piece that checks it. A signature
convinces anyone, at far higher cost. Answers that stay on one device between two
pieces need only the first. Answers that travel need the second.
Options: (a) a signature on every answer; (b) a tag between two pieces on one
device, a signature on every answer that travels (another runtime, a record copy,
the wire); (c) tags only, until the wire exists.
Recommendation: (b). Every answer is checked, and the expensive primitive is
spent only where a third party must check.
*Ids: §5; `crypto-primitives/K8`, `K9`, `K4`; `E61`; `key-custody/KC74`.*

**Q6. Does the static half of the model come forward now?** ⚑ **Set aside by the author 2026-10-03: *"Dont worry about this one in going to have one agent working on dispatching everything pre crypto while this track is going to center back on crypto itself"*. The pre-crypto work goes to a separate dispatching session.**
The ownership and trust track is build-deferred, and `E40`, the capability
model, is filed there. The authority algebra already moved onto the
self-hosting track with `N30`. The direction integrates the rest.
Options: (a) the static half (the algebras, the principal index, the model
profiles) comes forward with `GS2` and `N30`, and the run-time pieces
(ceremony, register custody, broker events) stay deferred; (b) everything
waits for the track; (c) everything comes forward.
Recommendation: (a). The type-level half needs no register custody, and §6's
items 1 to 7 and 9 are type-level.
*Ids: X5; `docs/decisions/decision-scope.md:32-34`; `records/author-calls.md:53`;
`E40`, `E43`.*

**Q7. Does a capability token name its holder?** ⚑ **Dissolved 2026-10-03: a capability is the yes from a typed key match and names no holder (`records/author-calls.md:620`).**
On one device, binding the person into the token stops one person's token
opening another's compartment. Across the wire, `K31` asks for permission proved
without identity, so a relay learns nothing about who holds what.
Options: (a) name the holder on device and carry a bearer or membership proof
across the wire; (b) never name the holder; (c) always name it.
Recommendation: (a). It keeps the two-stall isolation of `KC25` and the
anonymity `K31` requires.
*Ids: X10, X11; `.planning/SEMIRING-MODELS-DISCUSSION.md:124`;
`crypto-primitives/K31`, `K17`.*

## 9. Added by the author, 2026-10-03, after this file returned

Verbatim, three messages in one turn: *"Can we make sure all of these needing coverage are pre minted for research with a bit of pre pre minting research to expand? How much can we add to simiring? What new capabilities and primitives are needed?"*, then *"Also semiring itself needs to be fully cryptographically verified too right? Sheesh"*, then *"We need to make it really straightforward to do with better primitives ngl"*.

- **The semiring is verified too.** The staged algebra set, its law check at staging (D2) and the composed product the kernel runs on are themselves under verification, so a grade is trusted only under a semiring whose identity is checked. Changing the semiring is then a succession (`docs/decisions/decision-reflective-floor.md`), with the same precedent §5 names for the judgment core.
- **Better primitives.** Verification has to be the cheap path (`PRINCIPLES.md` §4): a small set of typed primitives where a verified response, a context-bound seal or a labeled tag is one construct, built on the crypto arc's rows in §4.
- Both go to the authenticity scout, `AU0` in `.planning/DISPATCH-QUEUE.md`.
