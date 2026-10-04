---
row: crypto-primitives/K55
arc: crypto-primitives
title: the one-time key: key material a single use consumes. Poly1305's 32-byte `(r, s)` and a pad each hold their guarantee only while used once: RFC8439:771-772 *"The pair (r,s) should be unique, and MUST be unpredictable for each invocation"*, and RFC8439:1430-1433 states what a repeat loses, the XOR of two plaintexts. Today `poly1305-mac` takes its key as `Bytes` from any caller (`lib/crypto/poly1305.chiral:3-9`, `:183`), so a second call under one key constructs. The row makes the key unrepeatable by type, as `K30` makes a nonce unrepeatable: a linear datum of fixed length, produced only by a named generator (the ChaCha20 counter-0 block at `lib/crypto/poly1305.chiral:209-210`, a duplex squeeze, or `K18`'s source), and consumed by one MAC call or one XOR. A pad carries its message's length in its type. **No separate pad row is owed.** The XOR is `native-protocol/N6`'s word op and has no secret-dependent branch or index, so a pad's whole guarantee is this key's, and no row of this arc seals with a pad today; a consumer that does takes this carrier. Requirement 4 through `K18`'s source, requirement 8 through `K36`'s index. Build ownership is unchanged: the generator in the built AEAD is `N1`'s ⚑ **WIDENED 2026-10-04, CP-33.** `key-custody/KC31`'s masks are pads: storage keeps `mask_i = share_i ⊕ o_i` (`.planning/KEY-STALL-CONTENTS.md:77`), so the factor answer `o_i` is this row's key, at the share's length and used once, which B9's reseal under a fresh challenge supplies (`:79`). B7's *"a mask alone is uniformly random"* holds only while `o_i` is uniform. A device factor at full length gives that; a password factor's `o_i` is `K34`'s derivation and carries the password's entropy, so its mask beside `r` and the check value is an offline test, `K60`. The generator the type names for a factor answer is `K34` for a password and `K18`'s source or a device key's derivation for the rest
kind: primitive | law | port | decision | tool
origin: new | bind | connect
req: <the numbered arc requirements this row serves>
status: draft
updated: 2026-10-04
---

# crypto-primitives/K55: the one-time key: key material a single use consumes. Poly1305's 32-byte `(r, s)` and a pad each hold their guarantee only while used once: RFC8439:771-772 *"The pair (r,s) should be unique, and MUST be unpredictable for each invocation"*, and RFC8439:1430-1433 states what a repeat loses, the XOR of two plaintexts. Today `poly1305-mac` takes its key as `Bytes` from any caller (`lib/crypto/poly1305.chiral:3-9`, `:183`), so a second call under one key constructs. The row makes the key unrepeatable by type, as `K30` makes a nonce unrepeatable: a linear datum of fixed length, produced only by a named generator (the ChaCha20 counter-0 block at `lib/crypto/poly1305.chiral:209-210`, a duplex squeeze, or `K18`'s source), and consumed by one MAC call or one XOR. A pad carries its message's length in its type. **No separate pad row is owed.** The XOR is `native-protocol/N6`'s word op and has no secret-dependent branch or index, so a pad's whole guarantee is this key's, and no row of this arc seals with a pad today; a consumer that does takes this carrier. Requirement 4 through `K18`'s source, requirement 8 through `K36`'s index. Build ownership is unchanged: the generator in the built AEAD is `N1`'s ⚑ **WIDENED 2026-10-04, CP-33.** `key-custody/KC31`'s masks are pads: storage keeps `mask_i = share_i ⊕ o_i` (`.planning/KEY-STALL-CONTENTS.md:77`), so the factor answer `o_i` is this row's key, at the share's length and used once, which B9's reseal under a fresh challenge supplies (`:79`). B7's *"a mask alone is uniformly random"* holds only while `o_i` is uniform. A device factor at full length gives that; a password factor's `o_i` is `K34`'s derivation and carries the password's entropy, so its mask beside `r` and the check value is an offline test, `K60`. The generator the type names for a factor answer is `K34` for a password and `K18`'s source or a device key's derivation for the rest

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
