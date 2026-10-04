---
row: crypto-primitives/K26
arc: crypto-primitives
title: the wide-block payload cipher: a length-preserving strong pseudorandom permutation over the whole payload, so every payload bit changes and any modification invalidates all of it. `.planning/REACH-MODEL.md` §9 names it as one of the four mechanisms bitwise unlinkability needs, and it is not an AEAD: a 16 B tag beside a 12 B nonce expands what §9's fixed payload size forbids ⚑ **2026-10-03, against `records/author-calls.md:639`.** The construction is open. The wide-block instance the session priced, Kravatte-WBC at 2.17 and 1.28 cycles per byte (`.planning/ENCRYPTION-MAP.md:341`), is Farfalle's wide-block mode (`FARFALLE:566`) over Kravatte, and Farfalle is out unless a measured serial path needs it. Candidates, each from memory and unpinned: a Feistel network over the payload whose round function is the 12-round duplex, a strong pseudorandom permutation at four rounds under Luby and Rackoff's theorem if the round function is a PRF; a deck-based wide-block mode, such as Gunsing, Daemen and Mennink's Double-Decker, over a deck function built from the duplex; or Farfalle-WBC returned as the hop's profile option, whose measured need would be the per-hop peel and which brings FD-75's carriers with it. No solve is assumed. Research owed: `KM1`.
kind: primitive | law | port | decision | tool
origin: new | bind | connect
req: <the numbered arc requirements this row serves>
status: draft
updated: 2026-10-04
---

# crypto-primitives/K26: the wide-block payload cipher: a length-preserving strong pseudorandom permutation over the whole payload, so every payload bit changes and any modification invalidates all of it. `.planning/REACH-MODEL.md` §9 names it as one of the four mechanisms bitwise unlinkability needs, and it is not an AEAD: a 16 B tag beside a 12 B nonce expands what §9's fixed payload size forbids ⚑ **2026-10-03, against `records/author-calls.md:639`.** The construction is open. The wide-block instance the session priced, Kravatte-WBC at 2.17 and 1.28 cycles per byte (`.planning/ENCRYPTION-MAP.md:341`), is Farfalle's wide-block mode (`FARFALLE:566`) over Kravatte, and Farfalle is out unless a measured serial path needs it. Candidates, each from memory and unpinned: a Feistel network over the payload whose round function is the 12-round duplex, a strong pseudorandom permutation at four rounds under Luby and Rackoff's theorem if the round function is a PRF; a deck-based wide-block mode, such as Gunsing, Daemen and Mennink's Double-Decker, over a deck function built from the duplex; or Farfalle-WBC returned as the hop's profile option, whose measured need would be the per-hop peel and which brings FD-75's carriers with it. No solve is assumed. Research owed: `KM1`.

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
