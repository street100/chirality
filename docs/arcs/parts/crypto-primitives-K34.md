---
row: crypto-primitives/K34
arc: crypto-primitives
title: the memory-hard derivation: a key from a human-chosen secret at a deliberate memory and time cost, the cost parameters declared, and the refusal for a target that cannot pay them. `.planning/RUNG2-MICROVM-MAP.md:284-287` puts hash, signature and KDF on the critical path from install onward and names Argon2 and scrypt for the KDF, which is the password-hashing job and **not** the key-expansion job `K4` configures the sponge for: `.planning/REACH-MODEL.md:520` prices its KDF at *"per-layer and per-parcel keys from a link secret"*, 32 B out, riding whichever hash is chosen. One word, two primitives, and this arc held only the second. `.planning/RUNG2-SECURITY-MODEL.md:112` adds the property the construction has to carry: a static passphrase reaching the same bundle every time is what leaves T2 unenforceable, so the derivation is salted and session-scoped rather than a pure function of the secret. ⚑ **This row collides with requirement 5 and with `K20`.** A memory-hard function's whole mechanism is a large deliberate allocation, so "no allocation in an inner loop" cannot mean here what it means elsewhere and the declared budget is the only thing it can be measured against. Its position is the off-path case requirement 7 now names ⚑ **WIDENED 2026-10-04, CP-33.** Its first named consumer is `key-custody/KC31`'s factor answer, `o_i = F_i(r)` (`.planning/KEY-STALL-CONTENTS.md:76`), where the factor is a password: the challenge `r` is the salt, fresh at every open (`:79`), which is the salted, session-scoped property `.planning/RUNG2-SECURITY-MODEL.md:112` asks, and `key-custody/KC42` waits on this row (`docs/arcs/key-custody-arc.md:323`). The cost per guess is `K60`'s first candidate. **No construction is adopted**, so no row is owed for an inner primitive. If the row adopts Argon2 it imports BLAKE2b, and scrypt imports Salsa20/8 and PBKDF2-HMAC-SHA256, each a second machine against `records/author-calls.md:639`'s one permutation and owed a row then; BLAKE2s is closed to the machine's own hash (`records/author-calls.md:79`). A memory-hard construction generic over its hash, such as Balloon hashing (Boneh, Corrigan-Gibbs and Schechter, 2016, from memory and unpinned), runs over the sponge and imports nothing. Research owed: `KG3`
kind: primitive | law | port | decision | tool
origin: new | bind | connect
req: <the numbered arc requirements this row serves>
status: draft
updated: 2026-10-04
---

# crypto-primitives/K34: the memory-hard derivation: a key from a human-chosen secret at a deliberate memory and time cost, the cost parameters declared, and the refusal for a target that cannot pay them. `.planning/RUNG2-MICROVM-MAP.md:284-287` puts hash, signature and KDF on the critical path from install onward and names Argon2 and scrypt for the KDF, which is the password-hashing job and **not** the key-expansion job `K4` configures the sponge for: `.planning/REACH-MODEL.md:520` prices its KDF at *"per-layer and per-parcel keys from a link secret"*, 32 B out, riding whichever hash is chosen. One word, two primitives, and this arc held only the second. `.planning/RUNG2-SECURITY-MODEL.md:112` adds the property the construction has to carry: a static passphrase reaching the same bundle every time is what leaves T2 unenforceable, so the derivation is salted and session-scoped rather than a pure function of the secret. ⚑ **This row collides with requirement 5 and with `K20`.** A memory-hard function's whole mechanism is a large deliberate allocation, so "no allocation in an inner loop" cannot mean here what it means elsewhere and the declared budget is the only thing it can be measured against. Its position is the off-path case requirement 7 now names ⚑ **WIDENED 2026-10-04, CP-33.** Its first named consumer is `key-custody/KC31`'s factor answer, `o_i = F_i(r)` (`.planning/KEY-STALL-CONTENTS.md:76`), where the factor is a password: the challenge `r` is the salt, fresh at every open (`:79`), which is the salted, session-scoped property `.planning/RUNG2-SECURITY-MODEL.md:112` asks, and `key-custody/KC42` waits on this row (`docs/arcs/key-custody-arc.md:323`). The cost per guess is `K60`'s first candidate. **No construction is adopted**, so no row is owed for an inner primitive. If the row adopts Argon2 it imports BLAKE2b, and scrypt imports Salsa20/8 and PBKDF2-HMAC-SHA256, each a second machine against `records/author-calls.md:639`'s one permutation and owed a row then; BLAKE2s is closed to the machine's own hash (`records/author-calls.md:79`). A memory-hard construction generic over its hash, such as Balloon hashing (Boneh, Corrigan-Gibbs and Schechter, 2016, from memory and unpinned), runs over the sponge and imports nothing. Research owed: `KG3`

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** <one line, what must become true>.
- **Serves:** requirement <N> of [[arcs/crypto-primitives-arc]], "<the requirement, quoted>".
- **Goal:** [[goals/<name>]], condition <N>.

## 2. What the tree holds

Measured. The bank comes first: a feature that is one thing elsewhere is here a
sum of shards, each in its own home, usually mostly built.

- **Bank:** [[banks/<name>]], <the refraction, and which shards touch this row.
  If the concept has no bank, say so and build one before continuing>.

| what exists | where | rung | reached by |
|---|---|---|---|
| <shard> | `file:line` | DESIGNED / SEEDED / IMPLEMENTED / ENFORCED | <what calls it, or nothing> |

## 3. The delta

<What is missing once §2 is subtracted. Not a restatement of §1.>

**Verdict:** <a real delta, or `closed`>.

> An empty delta is a real result and the most valuable one this stage produces.
> If §2 finds the work built, say so here, write `closed by §3` into §4 and §5,
> mint nothing, and name the shards that cover it.

## 4. The shapes

<At least two candidate forms, unless the tree settles it.>

### Shape A: <name>
- **Form:** <what it looks like>
- **Costs:** <what it spends>
- **Forbids:** <what it makes impossible, and whether that is wanted>

### Shape B: <name>
- …

**Or, the tree settles it:** <the citation showing the shape is forced. The row
is `direct`: it mints and goes to implement with no SPEC, because the defect is
the blueprint.>

## 5. The call

- **Chosen:** <Shape X>, because <the reason>.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | <q> | RESOLVED / DEFERRED(row or minted E#) / NEEDS-AUTHOR | <the settled doc cited, the row it waits on, or the author call owed> |

RESOLVED cites a settled doc. DEFERRED points at something that already exists.
NEEDS-AUTHOR sets `status: blocked` and earns a row in [[records/author-calls]].

## 6. The mint packet

- **Elements:** <one, or several with the reason they split. Where two parts
  constrain each other, one element covers both>.
- **Band:** <`E<a>-E<b>` per [[decisions/decision-lane-split]], or `UNASSIGNED`>.
- **Catalog row:**
  `| E<NN> | <title> | <kind> | <ref> | <refclass> | <rationale> | <track> |`
- **Ledger row:**
  `| E<NN> | <category> | <module> | design | <track> |`
- **Size:** <files touched, lines, and the basis for the estimate>.
- **Related:** [[links]].

Every `E#` named here is already minted. Where one is owed, this names a roster
row instead.
