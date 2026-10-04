---
row: crypto-primitives/K24
arc: crypto-primitives
title: the vector tier: the published constants as declared data rather than 403 lines of shell, which is `.planning/CRYPTO-MODEL.md` `C7` ⚑ **RESCOPED 2026-09-30 onto rung 3 of requirement 3's ladder, and onto every rung's published numbers.** It declares the four XKCP intermediate-value files, `KECCAKIV200` to `KECCAKIV1600`, as data: round constants, ρ offsets and the 840 per-step state dumps. It also holds each rung's published numbers as declared rows, each carrying its `PIN:LINE`, so a gate cites a number from one place. XKCP publishes no such file at `b = 25`, `50` or `100`, FD-54 section 7 ⚑ **WIDENED 2026-10-03 against `records/author-calls.md:628` and `:118`.** Every constant `K2` computes at build is checked against its declared vector wherever one is published, so the derivation is the source and the vector its check, which holds under every option of `.planning/CRYPTO-OPTIMIZATION.md` Q1 at `:367-386`, unruled. **Saves** nothing at run time, and it is what lets a derived constant ship. **Costs** one comparison per constant at build. **Security condition:** a derived constant that disagrees with its vector fails the build. ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:621` and `:639`.** The declared vectors are the anchors': `KECCAKIV800` and `KECCAKIV1600`, 460 dumps, and each rung's numbers at `b = 800` and `1600`. `KECCAKIV200` and `KECCAKIV400` stay declared only if `T7` keeps their widths as instruments. The ladder cites no published vector for the permutation at 12 rounds or for the duplex, and both are owed here, pinned, before `K19` is gated. ⚑ **2026-10-03, against `records/author-calls.md:78`.** The declared vectors are `KECCAKIV1600` alone, 240 dumps, and each rung's numbers at `b = 1600`. `KECCAKIV800` is set aside with its width, and `KECCAKIV200` and `KECCAKIV400` were `records/author-calls.md:661`'s. ⚑ **2026-10-03, against `records/author-calls.md:661`.** The small members do not exist, and no row reads `KECCAKIV200`, `KECCAKIV400` or `KECCAKIV800`; the pins stay. The declared vectors are `KECCAKIV1600`'s 24 round constants, 25 ρ offsets and 240 dumps (checks 1, 4 and 5 of §The gate at Keccak-f[1600]), and the 12-round vectors check 10 names. A published vector for the duplex at 12 rounds stays owed here, pinned, before `K19` is gated. ⚑ **WIDENED 2026-10-04, CP-32.** The 403 lines of shell `C7` named are `tools/test/crypto.sh`, which gates the built pair on RFC 8439's vectors, and the row declared only Keccak's. RFC 8439's vectors for ChaCha20, Poly1305 and the AEAD are declared data here too, each carrying its `RFC8439:LINE`, for `K56`, `K57` and `K58`.
kind: primitive | law | port | decision | tool
origin: new | bind | connect
req: <the numbered arc requirements this row serves>
status: draft
updated: 2026-10-04
---

# crypto-primitives/K24: the vector tier: the published constants as declared data rather than 403 lines of shell, which is `.planning/CRYPTO-MODEL.md` `C7` ⚑ **RESCOPED 2026-09-30 onto rung 3 of requirement 3's ladder, and onto every rung's published numbers.** It declares the four XKCP intermediate-value files, `KECCAKIV200` to `KECCAKIV1600`, as data: round constants, ρ offsets and the 840 per-step state dumps. It also holds each rung's published numbers as declared rows, each carrying its `PIN:LINE`, so a gate cites a number from one place. XKCP publishes no such file at `b = 25`, `50` or `100`, FD-54 section 7 ⚑ **WIDENED 2026-10-03 against `records/author-calls.md:628` and `:118`.** Every constant `K2` computes at build is checked against its declared vector wherever one is published, so the derivation is the source and the vector its check, which holds under every option of `.planning/CRYPTO-OPTIMIZATION.md` Q1 at `:367-386`, unruled. **Saves** nothing at run time, and it is what lets a derived constant ship. **Costs** one comparison per constant at build. **Security condition:** a derived constant that disagrees with its vector fails the build. ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:621` and `:639`.** The declared vectors are the anchors': `KECCAKIV800` and `KECCAKIV1600`, 460 dumps, and each rung's numbers at `b = 800` and `1600`. `KECCAKIV200` and `KECCAKIV400` stay declared only if `T7` keeps their widths as instruments. The ladder cites no published vector for the permutation at 12 rounds or for the duplex, and both are owed here, pinned, before `K19` is gated. ⚑ **2026-10-03, against `records/author-calls.md:78`.** The declared vectors are `KECCAKIV1600` alone, 240 dumps, and each rung's numbers at `b = 1600`. `KECCAKIV800` is set aside with its width, and `KECCAKIV200` and `KECCAKIV400` were `records/author-calls.md:661`'s. ⚑ **2026-10-03, against `records/author-calls.md:661`.** The small members do not exist, and no row reads `KECCAKIV200`, `KECCAKIV400` or `KECCAKIV800`; the pins stay. The declared vectors are `KECCAKIV1600`'s 24 round constants, 25 ρ offsets and 240 dumps (checks 1, 4 and 5 of §The gate at Keccak-f[1600]), and the 12-round vectors check 10 names. A published vector for the duplex at 12 rounds stays owed here, pinned, before `K19` is gated. ⚑ **WIDENED 2026-10-04, CP-32.** The 403 lines of shell `C7` named are `tools/test/crypto.sh`, which gates the built pair on RFC 8439's vectors, and the row declared only Keccak's. RFC 8439's vectors for ChaCha20, Poly1305 and the AEAD are declared data here too, each carrying its `RFC8439:LINE`, for `K56`, `K57` and `K58`.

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
