---
row: crypto-primitives/K19
arc: crypto-primitives
title: the AEAD over the machine: a Farfalle or duplex mode at the keyed round count, which is the bulk path and the largest throughput lever in the stack ⚑ **WIDENED 2026-10-03 against `records/author-calls.md:628`.** Batching under a duplex: many small items absorbed in one duplex session under one nonce, one tag for the batch, each item's boundary and the batch's count in the domain separator (`K23`). **Saves** each item's initialization and finalization, `unmeasured` and uncounted at `.planning/CRYPTO-OPTIMIZATION.md:216`. **Costs** the whole batch when one item is bad, and locating that item takes an intermediate tag per item, at its bytes on the wire, or a tree (`K6`). **Security condition:** one nonce per batch (`K30`); the boundaries absorbed, so a batch cannot be re-split into another valid one; and an item acted on before the batch's tag verifies is authenticated only as far as its own intermediate tag. Research owed: `KO7`. ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:639`.** The construction is settled: the 12-round duplex as published, Keyak's arrangement, is the stack's one keyed mode and carries sealing, tags, keystream and key wraps, and the masked window takes its keystream from it keyed per segment. Its margin is 3 rounds: the deepest keyed attack reaches 9 of 12, Lake Keyak at 2^137 and the full-state keyed duplex at 2^90 (`records/findings.md:1423`, `:1428`). The speed path is several streams sealed at once, where 12 rounds costs what 6-round Farfalle costs, 1.63 against 1.50 cycles per byte on AVX2 at four streams and 0.82 against 0.92 on AVX-512 at eight (pin `FARFSWPERF`, `.planning/ENCRYPTION-MAP.md:317-320`). Those streams are independent states in SIMD lanes, `K14`'s multi-stream form, and the batch above is items inside one session, a second lever. Farfalle is out and returns only as a profile's option on a measured serial need, under FD-75's limits: neither designer claim caps data per key or per input (`records/findings.md:2935`), the expansion class reads known output of one input with no chosen input (`:2910`), six rounds are a stated belief (`:3005`), and a return owes a round count per permutation as a type index, two budget counters and a floor on `pe` (`:3022-3024`). ⚑ **WIDENED 2026-10-04, CP-33.** Key commitment is a property this AEAD owes and the cell never named. `key-custody/KC14`'s lock rests on it: L6 has *"the seal itself commits to its key and binding"* and marks that unpinned (`.planning/KEY-STALL-LOCK.md:15`), and `key-custody/KC1` is the research run it waits on (`docs/arcs/key-custody-arc.md:282`, `:295`). The problem: a ciphertext and tag that open under two keys let whoever knows both hand two openers two plaintexts, and let a key-guessing attacker test many keys in one query, the partitioning oracle named and left unfetched at `records/findings.md:2808`. Candidates: the duplex tag as published, if Keyak's claim covers the key, which is `KG2`'s to pin; a commitment to the key and binding absorbed or carried beside the tag, `K60`'s check value, which assumes that value is no offline oracle; a published key-committing transform, from memory and unpinned. A key wrap, which `:639` puts on this mode, is one of its sites, and `K64` states the wrap chain that consumes it. Research owed: `KG2`
kind: primitive | law | port | decision | tool
origin: new | bind | connect
req: <the numbered arc requirements this row serves>
status: draft
updated: 2026-10-04
---

# crypto-primitives/K19: the AEAD over the machine: a Farfalle or duplex mode at the keyed round count, which is the bulk path and the largest throughput lever in the stack ⚑ **WIDENED 2026-10-03 against `records/author-calls.md:628`.** Batching under a duplex: many small items absorbed in one duplex session under one nonce, one tag for the batch, each item's boundary and the batch's count in the domain separator (`K23`). **Saves** each item's initialization and finalization, `unmeasured` and uncounted at `.planning/CRYPTO-OPTIMIZATION.md:216`. **Costs** the whole batch when one item is bad, and locating that item takes an intermediate tag per item, at its bytes on the wire, or a tree (`K6`). **Security condition:** one nonce per batch (`K30`); the boundaries absorbed, so a batch cannot be re-split into another valid one; and an item acted on before the batch's tag verifies is authenticated only as far as its own intermediate tag. Research owed: `KO7`. ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:639`.** The construction is settled: the 12-round duplex as published, Keyak's arrangement, is the stack's one keyed mode and carries sealing, tags, keystream and key wraps, and the masked window takes its keystream from it keyed per segment. Its margin is 3 rounds: the deepest keyed attack reaches 9 of 12, Lake Keyak at 2^137 and the full-state keyed duplex at 2^90 (`records/findings.md:1423`, `:1428`). The speed path is several streams sealed at once, where 12 rounds costs what 6-round Farfalle costs, 1.63 against 1.50 cycles per byte on AVX2 at four streams and 0.82 against 0.92 on AVX-512 at eight (pin `FARFSWPERF`, `.planning/ENCRYPTION-MAP.md:317-320`). Those streams are independent states in SIMD lanes, `K14`'s multi-stream form, and the batch above is items inside one session, a second lever. Farfalle is out and returns only as a profile's option on a measured serial need, under FD-75's limits: neither designer claim caps data per key or per input (`records/findings.md:2935`), the expansion class reads known output of one input with no chosen input (`:2910`), six rounds are a stated belief (`:3005`), and a return owes a round count per permutation as a type index, two budget counters and a floor on `pe` (`:3022-3024`). ⚑ **WIDENED 2026-10-04, CP-33.** Key commitment is a property this AEAD owes and the cell never named. `key-custody/KC14`'s lock rests on it: L6 has *"the seal itself commits to its key and binding"* and marks that unpinned (`.planning/KEY-STALL-LOCK.md:15`), and `key-custody/KC1` is the research run it waits on (`docs/arcs/key-custody-arc.md:282`, `:295`). The problem: a ciphertext and tag that open under two keys let whoever knows both hand two openers two plaintexts, and let a key-guessing attacker test many keys in one query, the partitioning oracle named and left unfetched at `records/findings.md:2808`. Candidates: the duplex tag as published, if Keyak's claim covers the key, which is `KG2`'s to pin; a commitment to the key and binding absorbed or carried beside the tag, `K60`'s check value, which assumes that value is no offline oracle; a published key-committing transform, from memory and unpinned. A key wrap, which `:639` puts on this mode, is one of its sites, and `K64` states the wrap chain that consumes it. Research owed: `KG2`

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
