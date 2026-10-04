---
row: crypto-primitives/K45
arc: crypto-primitives
title: the cache law, which every cache row cites: a cached fact is a tag under its owner's key over the object's identity, the verifier's identity and version, the epoch and the use label, in the bind-and-check shape of `records/findings.md:2786-2794`. **Saves** each later check at the outer cost: the check runs once at the crossing and a tag check at the inner cost replaces it, `unmeasured` on both sides (`.planning/CRYPTO-OPTIMIZATION.md:197-199`). **Costs** one tag per entry, 32 B unless `K27` sets a shorter one, one tag check per use, and the owner's key in custody. **Security condition:** a tag caches authenticity and leaves rightness behind (`records/findings.md:2764`), so an entry carries the rung of the check that made it and composes at the weaker rung (`records/author-calls.md:616`), and it meets no requirement that names a signature (`:618`). A tag convinces only its key's holders and every holder can make one (`.planning/CRYPTO-OPTIMIZATION.md:192-196`), so the owner's key stays with its owner. Entries die with the epoch, which a revoke or a rotate advances (`.planning/CAPABILITY-USER-MODEL.md:79`, A8), and an entry held outside registers is sealed under a custody key (`key-custody/KC81`). Binding the verifier's version is option (a) of `.planning/CRYPTO-OPTIMIZATION.md` Q2 at `:388-405`, unruled. Research owed: `KO1`, `KO2` ⚑ **2026-10-03, against `records/author-calls.md:637`.** An entry's tag follows `K27`'s rule, 16 bytes for a cached verdict in the session's application and 8 only where gathered entries assemble nothing, and it is the keyed permutation's in every case.
kind: primitive | law | port | decision | tool
origin: new | bind | connect
req: <the numbered arc requirements this row serves>
status: draft
updated: 2026-10-04
---

# crypto-primitives/K45: the cache law, which every cache row cites: a cached fact is a tag under its owner's key over the object's identity, the verifier's identity and version, the epoch and the use label, in the bind-and-check shape of `records/findings.md:2786-2794`. **Saves** each later check at the outer cost: the check runs once at the crossing and a tag check at the inner cost replaces it, `unmeasured` on both sides (`.planning/CRYPTO-OPTIMIZATION.md:197-199`). **Costs** one tag per entry, 32 B unless `K27` sets a shorter one, one tag check per use, and the owner's key in custody. **Security condition:** a tag caches authenticity and leaves rightness behind (`records/findings.md:2764`), so an entry carries the rung of the check that made it and composes at the weaker rung (`records/author-calls.md:616`), and it meets no requirement that names a signature (`:618`). A tag convinces only its key's holders and every holder can make one (`.planning/CRYPTO-OPTIMIZATION.md:192-196`), so the owner's key stays with its owner. Entries die with the epoch, which a revoke or a rotate advances (`.planning/CAPABILITY-USER-MODEL.md:79`, A8), and an entry held outside registers is sealed under a custody key (`key-custody/KC81`). Binding the verifier's version is option (a) of `.planning/CRYPTO-OPTIMIZATION.md` Q2 at `:388-405`, unruled. Research owed: `KO1`, `KO2` ⚑ **2026-10-03, against `records/author-calls.md:637`.** An entry's tag follows `K27`'s rule, 16 bytes for a cached verdict in the session's application and 8 only where gathered entries assemble nothing, and it is the keyed permutation's in every case.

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
