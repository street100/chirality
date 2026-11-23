---
row: crypto-primitives/K27
arc: crypto-primitives
title: the output length as a security parameter: what a truncated tag, a shortened digest and an expanded seed each buy and cost, with the refusal below a declared floor. `.planning/REACH-MODEL.md` §12 offers three, an 8 B per-hop MAC at a stated cost in forgery resistance, a 24 B digest at 96-bit collision resistance instead of 128, and 16 B of per-hop key material where the hop expands a seed, and this arc priced none of them ⚑ **RESCOPED 2026-10-03 against `records/author-calls.md:637` and `:638`.** A tag is 8 bytes only where an attacker who gathers pieces over time can assemble nothing meaningful from them, and 16 bytes for anything that breaks that: a profile guarantee per kind of site, changed by legitimate means and carried in the type so a thing tagged at 8 cannot pass where 16 is required (`:616`). A short tag is always the keyed permutation's, whose forgery odds do not fall as pairs are gathered, and `:637` bars a shortened polynomial tag. A name is 16 bytes keyed in a domain and 24 at the seam, and collision is the 64-byte commitment's, `K50`, so §12's 24 B digest is the seam name and its 2^96 a collision on the name alone. The session's per-site application at `:637` stands for the author to veto.
kind: law
origin: new
req: 2, 7; reads 9
status: draft
updated: 2026-11-22
---

# crypto-primitives/K27: the output length as a security parameter

The full row is the frontmatter's `title`, as rescoped 2026-10-03 at
`docs/arcs/crypto-primitives-arc.md:228`.

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** every output the stack emits has a stated length per kind of
  site, read from the use label that produced it. An authenticator is 64 or
  128 bits by `records/author-calls.md:637`'s rule and is always the keyed
  duplex's; nothing below 64 bits authenticates; a name is 128 bits keyed in a
  domain and 192 at the seam (`:638`); the commitment is 512 (`K50`); and a
  value checked at 64 bits fails to typecheck at a site that requires 128.
- **Serves:** requirement 2 of [[arcs/crypto-primitives-arc]], "carries no
  parameter the published family lacks" (the tag length is Motorist's own
  `τ`, below), and requirement 7, "each primitive's wire output is a stated
  number checked against §12's budget table rather than read off the
  implementation". It reads requirement 9, whose by-profile part names
  "the tag length of `records/author-calls.md:637`" as a minimum
  (`docs/arcs/crypto-primitives-arc.md:1168-1176`).
- **Goal:** [[goals/own-web]], condition 4.

## 2. What the tree holds

Measured 2026-10-03 and 2026-10-04 at `0c4c956`.

- **Bank:** no bank names an output length, a tag or a security parameter
  (`docs/banks/INDEX.md`, the bundle's census). The concept is three shards in
  three homes: the length the label carries (`E207`), the index a keyed output
  carries (`K36`, requirement 8), and the minimum a profile sets
  (requirement 9). The nearest banks are [[banks/erasure]], since the index is
  a quantity-0 term, and [[banks/profile]], since the minimum is set there. A
  bank for this concept is owed and this run, which writes one file, does not
  build it.

### The rulings this row reads

| ruling | what it fixes here | where |
|---|---|---|
| tag length per site | 8 B only where gathered pieces assemble nothing; 16 B otherwise; a profile guarantee per kind of site, changeable legitimately, carried in the type. The per-site application is the session's, for the author's veto. A short tag is the keyed permutation's, and a shortened polynomial tag is barred | `records/author-calls.md:637` |
| name against collision | a name is 16 B keyed in a domain and 24 B at the stranger seam; collision is a 64 B commitment held once per published value, its own type | `records/author-calls.md:638` |
| the rung is a grade | composition takes the weaker; a requirement names its rung | `records/author-calls.md:616` |
| arrangement owes evidence | step formulas as published; each change of arrangement owes its own evidence. `K39` lists "the key and tag lengths" among the arrangements | `records/author-calls.md:621`; `docs/arcs/crypto-primitives-arc.md` row `K39` |
| change on an OS instance | a changed minimum runs the instance ceremony | `records/author-calls.md:623`; `docs/arcs/crypto-primitives-arc.md:1177-1180` |

### The shards

| what exists | where | rung | reached by |
|---|---|---|---|
| the label encodes its output length in bits, `T \|\| left_encode(L) \|\| F` | `docs/arcs/parts/crypto-primitives-K23.md:151-160` | DESIGNED, `E207` specced | `E206` steps 2, 3, 5; `K19` |
| the nine arms and their working `L` values | `docs/arcs/parts/crypto-primitives-K23.md:177-189`, "`K27`'s to confirm per site" at `:191-192` | DESIGNED | this row |
| `TagLen`, `t64` and `t128`, as `x-tag`'s one field, entering only through the length function | `docs/elements/specs/E207-domain-separator-SPEC.md:57` | SPEC | `K19` |
| a length function per sum, `digest-bits`, `derive-bits`, `duplex-bits` | `docs/elements/specs/E207-domain-separator-SPEC.md:102` | SPEC | `E206`'s `digest` |
| two lengths over one input are prefix-related, so the length rides the label | `docs/arcs/parts/crypto-primitives-K23.md:196-198`; FIPS202:33-34 | DESIGNED | `E207` |
| the sponge reads the output length as fixed by the label | `docs/arcs/parts/crypto-primitives-K4.md:283`; "`K27`'s length index" at `:348`; deferred to this row at `:309` | DESIGNED, `E206` | `E206` step 2 |
| Motorist takes the tag length as a parameter of its security level | KEYAKV2:559 "determine the security level: the capacity c and the tag length τ"; KEYAKV2:659 "τ is the tag length in bits, a multiple of W" | published | `K19` |
| Keyak's named instances fix `τ = 128` | KEYAKV2:986-987 "nr = 12, c = 256 and τ = 128" | published | `K19` |
| forgery odds in `τ` alone | KEYAKV2:1300 "S attempts of forging a tag have a probability of success S/2τ"; a forged cryptogram yields its keystream, KEYAKV2:1300-1302 | published | this row |
| a published floor on a sponge MAC's length | AUSP800185:1227-1229, KMAC: no `L` below 32 bits, and below 64 only after a careful risk analysis; SP800107:675, HMAC: no tag below 32 bits | published | this row |
| a truncated digest's collision resistance is half its length | SP800107:497-498 | published | `K5`, `K50` |
| §12's three offers and their savings | `.planning/REACH-MODEL.md:622` (per-hop MAC 16 B, 8 B truncated), `:645` (a hop expands a seed, ~128 B at `H` of 8), `:646` (8 B per-hop MAC, ~64 B at `H` of 8), `:650` (a 24 B digest, 96-bit) | design text | requirement 7 |
| the per-packet frame tag at 8 B, the parcel's end-to-end tag at 16 B | `docs/arcs/parts/crypto-primitives-K47.md:219-233`; owned here, `:280`, `:320` | DESIGNED, `K47` in design | `K47` |
| an `m`-bit identifier drawn from a per-packet setup tag, at 16 bits | `docs/arcs/parts/crypto-primitives-K47.md:186-196`, width rule `m ≥ log2 N + s` at `:204-205` | DESIGNED | `K47` |
| a cache entry's tag, "32 B unless `K27` sets a shorter one", then 16 B for a cached verdict | `docs/arcs/crypto-primitives-arc.md:701`, row `K45` | roster text | `K45`, `K46` |
| per-hop key material derived from the route key and a nonce, so no element is carried | `docs/arcs/parts/crypto-primitives-K47.md:238-242`; arc row `K47` | DESIGNED | `K47` |
| a module exports every constructor | `records/lenses/gaps.md:383`, GAP-28 | open | every typed guarantee here |
| a record with a quantity-1 field loses its linearity | `records/lenses/problems.md:1588`, PRB-113 | open | nothing here: a tag and a check's witness are unrestricted values |
| an upper type lowers only from a primitive, a type constructor over lowered arguments, or an erased variable; anything else is `u-other` and the def stays upper | `lib/lowering/upper/lower.chiral:37-50` | IMPLEMENTED | every def |
| a value-indexed type at a concrete literal index in a `->` signature does not lower; the row it owes is unrostered | `docs/arcs/parts/display-calculus-R10.md:105`, `:353` | measured | nothing |

### Probes, 2026-10-03

Seven scratch programs in the scratchpad, compiled with `bin/chirality-bin`
over `chirality_blob_file "lib:prog"` (`bin/chirality-resolve.sh:269`), and
deleted afterwards. `Tag` is a one-field record over `Bytes`.

| # | form | result |
|---|---|---|
| P1 | `(data Tag ((n I64)) …)`; a site `(=> (Tag 16) I64)` handed `(Tag 8)` | `load: type mismatch`. Its twin handed `(Tag 16)` loads and does not lower: `call target not lowered: need16` |
| P2 | `(data TagLen () (t64) (t128))`, `(data Tag ((t TagLen)) …)`; a site `(=> (Tag t128) I64)` handed `(Tag t64)` | `load: type mismatch`. Its twin handed `(Tag t128)` loads and does not lower, the same message |
| P3 | two types, `Tag8` and `Tag16`, no index | the twin handed `Tag16` lowers; handed `Tag8`, `load: type mismatch` |
| P4 | `tag-at : (-> (0 t TagLen) (=> Bytes (Tag t)))` and `tlen : (-> (0 t TagLen) (=> (Tag t) I64))`, called `(tlen t128 (tag-at t128 …))` | lowers and runs, exit 4. `(tlen t128 (tag-at t64 …))`: `load: type mismatch` |
| P5 | P4's `tlen t128` handed the bare constructor `(tag <4 bytes>)` | lowers and runs, exit 4 |
| probe 6 | a record `(data Frame () (frame (tg (Tag t128)) (body Bytes)))` | `load: data-group: unknown name t128`, both twins |
| probe 7 | the same record over P1's `(Tag 16)` | handed `(Tag 8)`, `load: type mismatch`; handed `(Tag 16)`, it loads and does not lower: `con: unknown data` |

So the checker already holds an index over a data term and refuses a
mismatch at it (P2, P4), which `docs/arcs/parts/crypto-primitives-K23.md:67`
records as unbuilt: what is unbuilt is its use in `lib/`
(`docs/arcs/parts/crypto-primitives-K2.md:96-101`). Code generic in a bare index
lowers (P4), and code generic in a label's field does not (§4, Shape B). A concrete index in a signature does not lower (P1, P2, probe 7,
`lib/lowering/upper/lower.chiral:45-49`), and a concrete data-term index in a
record field does not load (probe 6). Any importer builds a `Tag` at any index over
any bytes (P5, GAP-28).

## 3. The delta

Five things, once §2 is subtracted.

1. **No site table.** The rulings state a rule and an application; nothing
   states, per kind of site, which label and which length, against which the
   consumers already designed (`K47`, `K45`, `K46`) can be checked.
2. **No evidence for 64 bits on the keyed duplex.** `K47` hands it here,
   "64 is an arrangement owing evidence under `:621` and is `K27`'s"
   (`docs/arcs/parts/crypto-primitives-K47.md:221-223`).
3. **Two drifts in `E207`'s table.** `x-seal` is fixed at 128 with no
   `TagLen` field, while `:637`'s application puts the per-hop check on a packet
   at 8 B and `K47`'s frame opens a per-packet duplex session that wraps the
   header. And no arm carries the 16 B keyed name of `:638`. ⚑ **2026-11-22, CP-81:** the second drift is closed, `x-name` at 128 in `E207`'s SPEC (`docs/elements/specs/E207-domain-separator-SPEC.md:278`); the first is settled in design by `K19` Q9 (`docs/arcs/parts/crypto-primitives-K19.md:253`) and still open in `E207`'s SPEC, which writes `x-seal` field-free (`:97-98`).
4. **The type carrier is half built.** The check holds (P2, P4); a strict
   site cannot be lowered (P1, P2), a wire record cannot name its minimum on a
   field (probe 6, probe 7), and a witness can be forged by construction (P5).
5. **§12's third offer is gone.** `K47` derives the per-hop key and carries
   none of it (`docs/arcs/parts/crypto-primitives-K47.md:238-242`), so the 16 B
   seed costs no wire byte, and the derived key keeps its 256 bits.

**Verdict:** a delta.

### The site table

The canonical profile's entries, by `:637`'s rule. Every 8 B entry below is
the session's application at `:637`, which stands for the author's veto; this
row restates it and decides none of it.

| kind of site | label | `L`, bits | basis |
|---|---|---|---|
| an answer between two pieces bound to its run | `x-tag t64` | 64 | `:637` application |
| the per-hop check on a packet, `K47`'s frame | `x-seal t64` | 64 | `:637` application; `docs/arcs/parts/crypto-primitives-K47.md:233`; `docs/arcs/parts/crypto-primitives-K19.md:253` ⚑ **AMENDED 2026-11-22 against `E212`'s SPEC §2, recorded as CP-81.** The label read "`x-seal` at 64, see drift 1 below", with `x-seal` fixed at 128 and no field. `K19` Q9 put `x-seal` on `TagLen`, run as Motorist's τ ∈ {64, 128}, so this row is `x-seal t64` and the two 128-bit seal rows below are `x-seal t128` |
| a datum in memory bound to its address and version | `x-tag t64` | 64 | `:637` application |
| a datum in memory with no version | `x-tag t128` | 128 | `:637` application |
| a compartment; a disk block; the record | `x-seal t128` | 128 | `:637` application |
| a cached verdict, `K45`; a converted signature, `K46` | `x-tag t128` | 128 | `:637` application; arc rows `K45`, `K46` |
| a parcel's payload end to end | `x-seal t128` | 128 | `:637` application; `docs/arcs/parts/crypto-primitives-K47.md:219` |
| a wrapped key | `x-wrap` | 128 | `:637`'s rule: a key opens everything it wraps, so gathered wraps are never meaningless |
| a keyed name inside a domain | `x-name` | 128 | `:638`; `docs/elements/specs/E207-domain-separator-SPEC.md:278`, tag 132, from `E217` ⚑ **AMENDED 2026-11-22, CP-81.** The label read "none in `E207`, see drift 2"; `E207`'s SPEC has held `x-name` at 128 since 2026-10-15 (CP-72) |
| the seam name | `g-seam-name` | 192 | `:638` |
| the commitment | `g-commit` | 512 | `:638`, `:670`; `K50` |
| a derived key; the key-committing block | `d-link`, `d-route`, `d-slice a`, `d-epoch`, `d-commit` | 256 | goal condition 4's post-quantum key; `K4`'s 32 B out; `d-epoch` at `docs/elements/specs/E207-domain-separator-SPEC.md:279`; `d-commit`, the 32 B block at the lock and compartment seals, at `docs/arcs/parts/crypto-primitives-K19.md:204-206` ⚑ **AMENDED 2026-11-22, CP-81.** The row held three labels and predated `d-epoch` and `d-commit`. `d-stage s`, at 256, is held in `E207`'s SPEC (`:280`) and joins this row when it lands |
| a keystream | `x-keystream` | 0 | a stream; `docs/arcs/parts/crypto-primitives-K23.md:198-199` |
| `K47`'s window identifier | its own label, `L = m` | 16, `K47`'s working value | an identifier that authenticates nothing; the frame tag decides (`docs/arcs/parts/crypto-primitives-K47.md:194-195`) |

**The floor.** No authenticator runs below 64 bits. `TagLen` has two arms
(`E207`, SPEC `:57`), so a shorter `x-tag` or `x-seal` has no spelling, and an arm added below
64 turns check 2 of §6 red. `x-wrap` and `x-name` carry no `TagLen`: their 128 is a constant of `duplex-bits`, so their floor is check 1's table value. ⚑ **AMENDED 2026-11-22, CP-81:** this read "`x-seal` and `x-wrap` carry no `TagLen`", with the keyed name's label still to come; `K19` Q9 (`docs/arcs/parts/crypto-primitives-K19.md:253`) moved `x-seal` onto `TagLen` and `E207`'s SPEC gave the name `x-name` (`:278`). The published floors sit
under it: KMAC asks a risk analysis below 64 (AUSP800185:1227-1229) and
forbids below 32, as SP800107:675 forbids for HMAC.

**The evidence for 64.** Motorist states the tag length as one of the two
parameters that set its security level (KEYAKV2:559) and admits any multiple
of the lane width, 64 bits at `b = 1600` (KEYAKV2:659); its nominal case
prices forgery as `S/2^τ` for `S` attempts (KEYAKV2:1300). So 64 bits is a
parameter value the publication defines and analyses, at which no named
instance sits (KEYAKV2:986-987). Each forgery attempt is a live packet to a
classical check, which is `:637`'s 585 years at 10^9 attempts a second. Two
limits stay open. A forged cryptogram yields its keystream
(KEYAKV2:1300-1302), so an 8 B seal is admissible only where one session
covers one piece, which `K47`'s session per packet does. And no published
analysis of the duplex at `τ = 64` was searched for in this run: that is a
`research` row owed before `K19` is gated at 64. ⚑ **2026-11-22, CP-81:** that row is FD-95 (`records/findings.md:3629`, `OPEN`): the mode theorems carry the tag only as `S/2^τ` with τ free, and no source analyses a Keccak-p duplex at τ = 64; its two unpinned proofs stay `K19`'s before its gate reads 64.

**The identifier.** `K47`'s 16-bit identifier is drawn under its own label at
`L = m` and typed apart from a tag, so it is never a prefix of a tag on the
wire and the floor does not read it. That is a condition on `K23`'s next label
and on `K47`.

## 4. The shapes

What carries "a thing tagged at 8 cannot pass where 16 is required".

### Shape A: the length as its own index

- **Form:** `(Tag t)` and the check's witness `(Checked t a)` indexed by a
  `TagLen` term. A strict site names `t128`; a site that accepts either length
  is generic in `(0 t TagLen)`. `K36` later adds its key and domain indices.
- **Costs:** the lowering of a concrete index (P1, P2) and a record field at
  one (probe 6), both owed outside this arc. A tag then carries `t` twice, in its
  length index and inside `K36`'s domain index `(x-tag t)`, and nothing forces
  the two to agree.
- **Forbids:** a 64-bit witness at a 128-bit site (P2). Composition of two
  lengths into the shorter: an exact index has no meet.

### Shape B: the label is the index, the length is read from it

- **Form:** a keyed output and its check's witness carry the `DuplexUse` label
  as `K36`'s domain index, `(Tag k (x-tag t128))`; the length is `duplex-bits`
  of that label (`E207` SPEC `:102`) and is never indexed on its own. A strict
  site names its label at `t128`; a lax site is generic in `t`.
- **Costs:** everything Shape A costs in lowering, plus a dependency on `K36`'s
  carrier, which is unminted. A label with a field as an index refuses a mismatch and lowers only at a site generic in the whole label, by the audit's probe of 2026-10-04 over `(data Tag ((u DuplexUse)) …)`:
  `(Tag (x-tag t64))` handed to a site naming `(Tag (x-tag t128))`, or to a site generic in `t` over `(Tag (x-tag t))`, fails `load: type mismatch`, and so does `x-seal` at the generic site; that generic site handed `(x-tag t128)` loads and does not lower, `call target not lowered`; a site over `(0 u DuplexUse)` lowers and runs, exit 4. So Shape B's lax site waits on the same lowering row as its strict one, and Shape A's lax site lowers today (P4).
- **Forbids:** what Shape A forbids, and a tag whose length and domain
  disagree, since one term states both. It agrees with `K4`'s "the output
  length, fixed by the label" (`docs/arcs/parts/crypto-primitives-K4.md:283`)
  and with `E207`, where `t` enters only through the length function (SPEC
  `:57`).

### Shape C: one named type per length

- **Form:** `Tag64` and `Tag128`, and a witness type for each.
- **Costs:** two copies of every function over a tag; and nothing ties
  `Tag128` to a label at `t128`, since the bytes come from a label passed as a
  value. It lowers today (P3).
- **Forbids:** the mismatch (P3), and generic code over the length.

### Shape D: the length as a grade

- **Form:** requirement 9's reading: the length is a grade on the witness in
  the chain 64 below 128, composition takes the weaker (`:616`), a site states
  its minimum.
- **Costs:** the grade carrier, unbuilt (`K3`'s design cites it, GS2,
  `docs/arcs/parts/crypto-primitives-K3.md:298`).
- **Forbids:** the mismatch, and gives the meet that Shapes A to C lack.

An `I64` index, `(Tag 64)`, is the built idiom (`lib/memory/mem-region.chiral:23`)
and has no closed set, so `(Tag 7)` spells and the floor has no refusal. It is
dropped.

## 5. The call

- **Chosen:** Shape B. One term states the length and the domain, so they
  cannot drift, which is the defect Shape A carries; the tree's two settled
  designs already read the length as a function of the label (`docs/arcs/parts/crypto-primitives-K4.md:283`,
  `E207` SPEC `:57`); and the floor is `TagLen`'s closed set for `x-tag` and the site table's value for each fixed arm. The carrier is
  `K36`'s, and this row adds no index of its own. Shape C is buildable today
  and leaves the label and the type tied by hand; Shape D needs a carrier
  nothing schedules, and no consumer designed so far composes two tag lengths
  (`K45` composes the rung, `docs/arcs/crypto-primitives-arc.md:701`). Shape B has no meet, as Shape A has none, so requirement 9's "composition takes the weaker" (`docs/arcs/crypto-primitives-arc.md:1174-1175`) does not reach a tag's length: a value carries its exact label.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Each label's `L` | RESOLVED | the site table in §3, from `:637`, `:638`, `:670`; drifts in rows 2 and 3 |
| 2 | `x-seal` at a fixed 128 against an 8 B sealed hop frame | RESOLVED by `K19` Q9 | `x-seal` takes `TagLen` as `x-tag` does (`docs/arcs/parts/crypto-primitives-K19.md:253`), the first branch below; the frame is `x-seal t64`. The amendment to `E207`'s SPEC is owed by `revisit` ⚑ **AMENDED 2026-11-22, CP-81:** read DEFERRED(`K19`), with the two branches: either `x-seal` takes `TagLen` as `x-tag` does, an amendment to `E207` by `revisit`, or `K47`'s frame is keystream plus `x-tag t64`; the session construction is `K19`'s (`docs/arcs/parts/crypto-primitives-K47.md:278-280`) |
| 3 | The keyed name's label at 128 | RESOLVED | `x-name`, tag 132, `L` 128, in `E207`'s SPEC (`docs/elements/specs/E207-domain-separator-SPEC.md:278`), owned by `E217` (`K5`) ⚑ **AMENDED 2026-11-22, CP-81:** read DEFERRED(`K5`), "`E207`'s table holds none; which name a sealed value carries waits on `R24` at `K22`" |
| 4 | The floor | RESOLVED | 64 bits, `:637`'s 8 B; `TagLen`'s two arms (`E207` SPEC `:57`) for `x-tag` and `x-seal`, and check 1's table value for `x-wrap` and `x-name` ⚑ **AMENDED 2026-11-22, CP-81:** read `TagLen` for `x-tag` alone and the table value for `x-seal`, `x-wrap` and the keyed name's arm once `K5` adds it |
| 5 | Evidence for `τ = 64` under `:621` | RESOLVED, with research owed | KEYAKV2:559, :659, :1300; a published analysis at `τ = 64` is a `research` row owed before `K19` gates at 64 ⚑ **2026-11-22, CP-81:** answered by FD-95 (`records/findings.md:3629`, `OPEN`), τ-generic support and no Keccak-p duplex analysed at 64 |
| 6 | The type carrier | DEFERRED(`K36`) | Shape B; the label as an erased index on keyed output. A condition on `K36`'s design: its domain term is the use label, which `docs/arcs/parts/crypto-primitives-K4.md:283` lists as a type index beside `K36`'s key and context |
| 7 | Lowering a concrete index in a signature, a concrete term index in a record field, and a constructor over an erased variable as an index, `(Tag (x-tag t))` | rostered: `lowering-and-emit/LE34`, minted `E243`, for the signature forms; the record field is not its | P1, P2, probe 6, probe 7, and the audit's probe at §4, Shape B. `docs/arcs/lowering-and-emit-arc.md:311` names `E212`'s strict sites as consumers; `E243` steps 1 and 2 are committed (`aff047bc`, `e81a2950`) and its gate is `run_phase 46` (`tools/test/run-tests.sh:410`), its front end and judge untracked, its ledger row `design` (`docs/elements/ledger.md:496`). The record field at a concrete term index (probe 6) is out of `E243`'s scope (`docs/elements/specs/E243-lowering-at-concrete-type-index-SPEC.md:38-40`), homed as a [[arcs/checker-core-arc]] row beside `CK16`; the nearest open row, `checker-core/CK60` (`docs/arcs/checker-core-arc.md:678`), names a global and not a constructor ⚑ **AMENDED 2026-11-22, CP-81:** read "owed, unrostered", with `display-calculus-R10.md:353` owing the literal case and a row in [[arcs/lowering-and-emit-arc]] owed |
| 8 | A forged witness | limit, GAP-28 | P5; the refusal holds for every value made through the module's check, and an importer that calls the constructor bypasses it, the limit `E207` already carries (SPEC `:59`) |
| 9 | `E206` step 2's "`K27`'s length index" | RESOLVED | it is `digest-bits` of the label, `E207` SPEC `:102`, at the values in §3; this row adds no index and leans on no answer to `:675` |
| 10 | §12's 24 B digest | RESOLVED | the seam name at 192, a collision on the name alone at 2^96 (SP800107:497-498); collision is `K50`'s (`:638`) |
| 11 | §12's 16 B per-hop seed | RESOLVED | erased by `K47`; the derived key stays 256 |
| 12 | The per-site application at `:637` | stands for the author's veto | already registered at `:637`; this row decides none of it |

No NEEDS-AUTHOR question opens here.

## 6. The mint packet

- **Elements:** one, the law and its gate. The carrier is `K36`'s, the label
  values are `E207`'s, the tags are `K19`'s; this element checks that they
  meet the site table. It does not split: the floor, the table and the refusal
  are one law over one sum.
- **Band:** `UNASSIGNED`; the arc reserves none, so it takes the next free
  number tree-wide.
- **Catalog row:**
  `| E<NN> | **The output length as a security parameter: every keyed output's length is read from its use label, 64 or 128 bits for a tag by the site rule of records/author-calls.md:637, 128 and 192 for a name and 512 for the commitment by :638, and nothing below 64 bits authenticates.** The site table states each kind of site's label and length; TagLen's two arms are the floor for x-tag, and the site table's value for each fixed arm; a witness checked at 64 fails to typecheck where 128 is required, through K36's label index. 64 bits is Motorist's own τ (KEYAKV2:659) at forgery odds S/2^τ (KEYAKV2:1300). | law | OURS | Not built | Motorist (KEYAKV2), NIST SP 800-185 §8.4.2, SP 800-107 §5.1 and §5.3.3 | SH |`
- **Ledger row:**
  `| E<NN> | taglen | design | the output length as a security parameter: the site table, the 64-bit floor as TagLen's closed set and the fixed arms' table values, and the refusal of a 64-bit witness at a 128-bit site through the label index | E207 | SH |`
- **The gate**, one phase, each check with the mutant it convicts:
  1. each arm's `L` equals the site table's, printed from `duplex-bits`,
     `digest-bits` and `derive-bits`. Mutant: `x-wrap` at 64.
  2. an exhaustive `case` over `TagLen` prints two arms, each at 64 or more.
     Mutant: a third arm `t32`, which the exhaustive case refuses at load.
  3. a negative compile: a witness at `x-tag t64` handed to a site that names
     `x-tag t128` fails to load, with its twin at `t128` compiling. Mutant: the
     site made generic in `t`.
  4. over one key and one message, `x-tag t64`'s output is no prefix of
     `x-tag t128`'s. Mutant: the length dropped from the label.
- **Waits on:** `K19` for the tags of check 4, `K36` for the index of check 3,
  and the lowering row of §5 question 7 for check 3's positive twin and every lax site generic in `t` (§4, Shape B).
- **Size:** S. A gate script of about 120 lines and a fixture of about 60, by
  `tools/test/crypto.sh`'s shape (`:225-234`), plus one `run_phase` line; no
  `lib/` module, since the label values are `E207`'s.
- **Rows this run would add, and did not:**
  - [[arcs/lowering-and-emit-arc]]: a concrete value or data-term index in a
    signature and in a record field, P1, P2, probe 6, probe 7, and a constructor over an erased variable as an index, §4's Shape B probe; ⚑ 2026-11-22, CP-81: the signature forms are `LE34` (`E243`), and the record field stays owed in [[arcs/checker-core-arc]] (§5 question 7);
  - a `revisit` of `E207` for `x-seal`'s length and the keyed name's arm; ⚑ 2026-11-22, CP-81: the name's arm landed (CP-72), and `x-seal`'s `TagLen` stays owed, as `K19` also owes it (`docs/arcs/parts/crypto-primitives-K19.md:366-367`);
  - a `research` row: the published record on the keyed duplex at `τ = 64`; ⚑ 2026-11-22, CP-81: FD-95;
  - a bank for the output length as a security parameter.
- **Related:** [[arcs/crypto-primitives-arc]] rows `K5`, `K19`, `K22`, `K23`
  (`E207`), `K36`, `K45`, `K46`, `K47`, `K50`; `E206`.
