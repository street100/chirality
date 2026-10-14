---
row: crypto-primitives/K59
arc: crypto-primitives
title: Shamir over GF(256). **The problem it solves**: a secret split so any k of n shares rebuild it and fewer than k learn nothing, a bound that rests on no computational assumption once the polynomial's coefficients are uniform and drawn fresh for each split. `native-protocol/N7` owns the build (`docs/arcs/native-protocol-arc.md:66`), and no module exists in `lib/`. The row holds it to this arc's requirements. **Its coefficients** are `K55`'s one-time key material from `K18`'s source (requirement 4); what reused coefficients leak across two splits is `KP3`'s to pin. **Its field arithmetic**, multiplication and inversion in GF(256), is a named site of `K54`, and a log or exponent table indexed by a secret byte is the form `K54` refuses. **Requirement 3**: the field's laws over all 65,536 pairs, a table form against a carry-less form reduced by the field polynomial, a published vector set, which `KP3` finds or reports absent, and mutants that must go red, a wrong reduction polynomial, a share at index zero, and a rebuild from k − 1 shares. **Requirement 8**: a share indexed by the split it came from under `K36`'s index, so shares of two splits do not combine. Requirement 1: a translation before the module. Build ownership is unchanged: `N7` builds it ⚑ **WIDENED 2026-10-04, CP-33.** The row splits and rebuilds and holds no defence against a bad share. Naming a tampered share is `K61`, and refreshing shares a device missed is `K62`; both consume this row's field and its split index
kind: tool
origin: new
req: 1, 3, 4, 8
status: audited
updated: 2026-10-04
---

# crypto-primitives/K59: Shamir over GF(256). **The problem it solves**: a secret split so any k of n shares rebuild it and fewer than k learn nothing, a bound that rests on no computational assumption once the polynomial's coefficients are uniform and drawn fresh for each split. `native-protocol/N7` owns the build (`docs/arcs/native-protocol-arc.md:66`), and no module exists in `lib/`. The row holds it to this arc's requirements. **Its coefficients** are `K55`'s one-time key material from `K18`'s source (requirement 4); what reused coefficients leak across two splits is `KP3`'s to pin. **Its field arithmetic**, multiplication and inversion in GF(256), is a named site of `K54`, and a log or exponent table indexed by a secret byte is the form `K54` refuses. **Requirement 3**: the field's laws over all 65,536 pairs, a table form against a carry-less form reduced by the field polynomial, a published vector set, which `KP3` finds or reports absent, and mutants that must go red, a wrong reduction polynomial, a share at index zero, and a rebuild from k − 1 shares. **Requirement 8**: a share indexed by the split it came from under `K36`'s index, so shares of two splits do not combine. Requirement 1: a translation before the module. Build ownership is unchanged: `N7` builds it ⚑ **WIDENED 2026-10-04, CP-33.** The row splits and rebuilds and holds no defence against a bad share. Naming a tampered share is `K61`, and refreshing shares a device missed is `K62`; both consume this row's field and its split index

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** Shamir's split and join over GF(256), the field under them, and
  the native gate that holds both to requirement 3, exist as one element. Its
  translation comes first. Its coefficients arrive as an argument drawn under
  requirement 4's discipline. Its shares carry the split they came from under
  requirement 8's index. `native-protocol/N7` builds the module. This design
  fixes what the build answers to.
- **Serves:** requirement 3 of [[arcs/crypto-primitives-arc]] (`:107`),
  *"Correctness is checked by laws and by a differential, beside the vectors."*
  Also requirement 1 (`:98`), *"Every primitive here is a translation before it
  is a module."*; requirement 4 (`:135`), *"Randomness enters through one
  discipline and everything downstream of it is deterministic and
  reproducible."*; and requirement 8 (`:162`), *"A keyed module's output is
  indexed by the key and the context that produced it"*. §5 disposes 1, 4 and
  8, each of which has a carrier owned elsewhere.
- **Goal:** [[goals/own-web]], condition 4 (`docs/goals/own-web.md:46`).

## 2. What the tree holds

Measured. The bank comes first: a feature that is one thing elsewhere is here a
sum of shards, each in its own home, usually mostly built.

- **Bank:** [[banks/verification]] (`docs/banks/INDEX.md:33`), since the row's
  new work is a gate. Shard 7 (`docs/banks/verification.md:260`) ranks an
  expected side (`lib/evidence/expect.chiral:21-30`): `pv-fixed`, a
  committed published artifact, ranks above `pv-meaning`, a law, and
  `pv-derived`, an implementation-derived number, ranks last. Rules 1 and 2 of
  `docs/definitions/testing-floors.md:108-124` price a differential: it covers
  only what sits below its branch point, and it pays only when it is much
  smaller than what it tests. No bank covers secret sharing. The nearest
  catalog entry is E54, split-provider (`docs/elements/catalog.md:196`), which
  is docs-only and cites *"Shamir, VSS, robust reconstruction"* as a reference
  class. Sharing is one kernel plus routed carriers, so it needs no bank of its
  own.

**The shards, read 2026-10-04.**

| what exists | where | rung | reached by |
|---|---|---|---|
| a Shamir module | none: `grep -ril shamir lib/ prog/` returns nothing | absent | — |
| the worked example: field ops in `crypto/prim` (N6), `sh-split` with coefficients as an argument, `sh-join` by Lagrange at zero, `sh-agree` for surplus-share disagreement, refusals for short sets, duplicate x and x = 0 | `docs/examples/N07-shamir-gf256.md:137-296`; EXAMPLE audit PASS `0bd65dd` (`docs/arcs/native-protocol-arc.md:66`, `:97-99`) | DESIGNED. The SPEC is not written | nothing |
| its field form: the peasant loop, eight steps that branch on secret bits (`:172-182`), chosen over log/exp tables (`:118-125`); the branches *"are N5's workload"* (`:171`) | `docs/examples/N07-shamir-gf256.md:121-125` | example only | — |
| its planned gate: G7 to G11 and mutant M3 (283 → 27) as rows in `tools/test/crypto.sh` | `:342-354` | planned in shell, which `records/author-calls.md:546` has since barred | — |
| the field polynomial 0x11B (283) | `:161-163`; FD-106 items 3 to 5 (`records/findings.md:3842-3846`): TSSDRAFT, SLIP-0039, Vault and ssss all use it | example only | — |
| the build row | `native-protocol/N7`, `open`, `unminted`, whose scope includes *"quorum agreement, corrupted-share detection"* | roster | — |
| the coefficients as a draw: `k − 1` per secret byte, secret | `docs/arcs/parts/crypto-primitives-K18.md:262`; E215's consumer table (`docs/elements/ledger.md:486`) | E215 minted, `design` | — |
| the one-time carrier coefficients would ride | `crypto-primitives/K55` (`docs/arcs/crypto-primitives-arc.md:1220`) | designed, blocked on `records/author-calls.md:704` | — |
| the index a share is branded by | `E214` (`docs/elements/catalog.md:663`); the arc names *"a Shamir share under the split it came from"* at `K36`'s cell (`docs/arcs/crypto-primitives-arc.md:237`) | minted, `design`; lowering at a concrete index waits on GAP-29 (`records/lenses/gaps.md:397`) | — |
| the constant-time judgment, with Shamir's field arithmetic a named site | `crypto-primitives/K54` (`:1205`), last in the arc by `records/author-calls.md:672` | open | — |
| the Lagrange coefficients fixed per public factor set | `docs/arcs/crypto-primitives-arc.md:825-831`, Shamir's public precomputation: fixed per `key-custody/KC83`'s factor set, a join goes from `t²` to `t` products per byte. Supporting only, agent tier: `.planning/CRYPTO-OPTIMIZATION.md:118` (72 iterations to 24 at `t = 3`) | estimate, *"Neither has a row"* | — |
| the table that goes | `docs/arcs/crypto-primitives-arc.md:826-828`: GF(256) by bit operations *"drops the log and antilog tables and the secret-indexed lookup with them"*. Supporting only, agent tier: `.planning/CRYPTO-TRANSLATION.md:491` | reading | — |
| the custody composition | `records/author-calls.md:617`: Shamir shares, each sealed in its own compartment, navigation encrypted; `key-custody/KC39` (`docs/arcs/key-custody-arc.md:320`) | ruled | — |
| a translation | `docs/translations/` holds `README.md`, `aead-chacha20-poly1305.md`, `keccak-p.md` and `keccak-sponge.md`, and no Shamir artifact | absent | — |
| the pins | `.planning/sources/SHAMIR79`, `TSSDRAFT`, `SLIP39`, `SLIP39VEC`, `VAULTSHAMIR`, `VAULTSHAMIRT`, `SSSSC` (FD-106 evidence) | pinned 2026-10-04 | — |

**Prior art, FD-106 (`records/findings.md:3834`, answering `KP3`).** Shamir
states that k − 1 pieces leave every value of D equally likely (SHAMIR79:97-99),
over Z/p with uniform coefficients (SHAMIR79:143-145). GF(256) is the tree's
reading of it. Coefficient reuse leaks s ⊕ s′ from one share of each split; that
result is derived and appears in no pin. The only bare GF(256) known answer is
TSSDRAFT §9's single reconstruction case at k = 2 under 0x11B
(TSSDRAFT:1093-1099), and the draft says share generation *"cannot be directly
tested using a KAT"* (TSSDRAFT:1021). The draft also publishes its EXP and LOG
tables in full (TSSDRAFT:290-321, :340-371). SLIP39VEC's 45 cases test the whole
mnemonic format and do not isolate the split. Vault's multiply reduces
branch-free, VAULTSHAMIR:122 `(-(r >> 7) & 0x1B)`, and publishes no split KATs.
FD-107 (`records/findings.md:3853`, `KG1`) finds that a stored per-share Feldman
commitment is an offline guessing oracle and a Pedersen one is not. That bears
on `K61`'s verifiable sharing and not on this row.

**Measured 2026-10-04, this run.** Probes are in
`/root/.claude/hermes/cache/scratch/k59/`, `gf.prog` and `sj.prog`, run with
`bin/chirality run --entry`. Two multiply forms, each parameterized by the
polynomial: the example's peasant loop (`mulp-go`, branching as at N07:172-182),
and a masked form (`mulm-go`) that has no branch on data and reduces by
`band (- 0 hi) p` as VAULTSHAMIR:122 does. The checks, each a bit that is set
when the check holds:

- bit 0, **differential**: the form under test at polynomial p against the other
  form at 283, over all 65,536 pairs.
- bit 1, commutativity, over all 65,536 pairs.
- bit 2, `a · a^254 = 1` for all 255 nonzero a.
- bits 3 and 4, distributivity and associativity, over 65,536 triples whose
  third operand is a fixed function of the pair. This is not all 2^24 triples.
- bit 5, the FIPS-197 anchors carried by the example (87 · 131 = 193 and
  83 · 202 = 1, N07:52-54). FIPS-197 itself is not pinned.
- bit 6, TSSDRAFT §9 reconstruction at 0, all five bytes.
- bit 7, TSSDRAFT §9 split with the coefficient as an input: a1 = s ⊕ y1 is read
  back, and y2 = s ⊕ 2·a1 is required, all five bytes.

| form, polynomial | exit | red |
|---|---|---|
| masked, 0x11B | 255 | none |
| peasant, 0x11B | 255 | none |
| masked or peasant, **0x11D** (285, irreducible, a different field) | 30 | differential, anchors, both TSS rows. **Every law holds** |
| masked or peasant, 0x101 (257, x^8 + 1, reducible) | 26 | differential, inverse, anchors, both TSS rows. Commutativity, distributivity and associativity hold |
| peasant, 27 (the x^8 bit dropped, N07's M3) | 8 | all but distributivity |
| **masked, 27** | **255** | **none: equivalent**, since the masked form reads only `p & 255` |

The exhaustive compile and run of all eight checks at 0x11B took 0.129 s of wall
time on this machine.

**Audit note, 2026-10-04.** The design-gate audit did not reproduce these runs.
They were not refuted either: one re-run failed to compile because the entry
was misnamed, and the corrected re-run was held unrun. Only one row is
confirmed, and it is confirmed by reading the source and not by running it:
the masked-27 row. `mulm-go` reduces by `band p 255` (`gf.prog:23-25`), and
283 & 255 = 27, so a polynomial of 27 computes exactly what 283 does. The
other rows stand on this design's own run. The mathematics agrees with them.
0x11D is irreducible, so every law holds under it. 0x101 = (x + 1)^8, so the
quotient ring has zero divisors and no inverse for some elements.

- **Secrecy at k = 2, exhaustive per byte.** For every index x in 1..255 the map
  a1 ↦ s ⊕ x·a1 is a bijection (`sec1`: 0 failures). One share therefore leaves
  every s equally likely, which is SHAMIR79:97-99 checked over GF(256) at k = 2.
  At x = 0 it is not a bijection (`sec0`): the share is the secret.
- **Split and join at k = 3**, coefficients as inputs, masked form. The round
  trip holds on all 65,536 (s, a1) at a2 = 83 with x ∈ {1, 2, 3}, and at a2 = 1
  with x ∈ {5, 9, 200}: 0 failures each (`rtA`, `rtB`).
- **Rebuild from k − 1.** A join over two shares of a degree-2 polynomial
  returns s on **0 of 65,536** rows at either nonzero a2 (`k1A`, `k1B`) and on
  **all 65,536** at a2 = 0 (`k1Z`). The error is a2·x1·x2. The mutant is
  therefore convicted exactly when the top coefficient is nonzero.
- **Coefficient reuse at k = 2.** With one a1 = 177 and one index x = 42, the
  two shares XOR to s ⊕ s′ on all 65,536 (s, s′) (`ru`: 0 failures). This is
  FD-106 item 2's derived leak, reproduced natively.

## 3. The delta

1. **No module exists.** The example is audited and unspecced. The module is
   `N7`'s to build and this row does not change that. It is in the delta
   because the gate and the module constrain each other, measured: the polynomial
   mutant the example plans, M3, is red in the peasant form and **equivalent in
   the masked form**. A gate's mutant list therefore cannot be fixed without the
   module's form. §6 covers both parts with one element for that reason.
2. **The field's form is unsettled against `K54`.** The example's peasant loop
   branches on secret bits (N07:176-178). The masked form computes the same
   product on all 65,536 pairs with no branch on data. Its loop counter and the
   exponent 254 are public, and the Lagrange weights read only the public x
   values (`docs/arcs/crypto-primitives-arc.md:825-831`). The table form is
   the one `K54` refuses (`K54`'s cell, `:1205`; the arc at `:826-828`). Which
   form this element's SPEC fixes, for `N7` to build, decides whether Shamir
   stays a named limit under `K54`.
3. **No gate exists, and the planned one is in the barred tier.** G7 to G11 and
   M3 are shell rows (N07:342-354), against `records/author-calls.md:546` and
   `:698`. Measured, the gate's three instruments reach different mutants:
   - The **laws convict no wrong irreducible polynomial**. 0x11D is a field, and
     every law holds under it.
   - The **differential** convicts 0x11D and 0x101, but only if its reference
     holds its polynomial independently of the module. Two forms that read one
     shared `R283` would be common-mode by Rule 1 (`testing-floors.md:108`).
     TSSDRAFT's published EXP and LOG tables are such a reference, ranked
     `pv-fixed`. They are the cell's "table form", and they live in the gate and
     never in the module.
   - The **published vectors** are TSSDRAFT §9, one case at k = 2. Read with
     its coefficient as an input, it checks the split as well as the
     reconstruction, which TSSDRAFT:1021 says a KAT cannot do for randomized
     generation.
   - The **cell's three mutants** are all convictable: a wrong polynomial (by
     the differential, the anchors and TSS); a share at index zero (by the
     secrecy law, and by the example's `px-bad` refusal, N07:210-213); and a
     rebuild from k − 1 (by the round trip, but only on samples whose top
     coefficient is nonzero, a rule the gate must state).
4. **No translation exists** (requirement 1). `docs/translations/` holds no
   Shamir artifact. The pins it would quote are in place (FD-106).
5. **Exhaustive associativity and distributivity are unmeasured.** The cell
   asks for laws over all pairs, and those two laws take three operands. This
   run covered 65,536 triples. All 2^24 is about 256 times that work, roughly
   30 s by extrapolating the 0.129 s run. That figure is not measured.

Routed, and not this row's delta: the coefficients' one-use carrier (`K55`, on
`:704`); the draw (E215); the share's brand (E214, lowering on GAP-29); the
constant-time judgment (`K54`, last by `:672`); reading pins in place (`K24`,
on `:700`); a bad share, robust decoding and VSS (`K61`, with FD-107); refresh
(`K62`); serialization and the return track (`native-protocol/N8`).

**Verdict:** a real delta: one element, Shamir's field, split and join with
their native gate, which `N7` builds. Items 1 to 3 and 5 are that element, and
item 4 is a `translate` run owed before it.

## 4. The shapes

The tree settles where a gate lives, in its element's SPEC (E205 SPEC §4,
`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:221-237`), and that it
is native (`records/author-calls.md:546`, `:698`). The tree does not settle
whether this row's element is the gate alone or the module with its gate, or
what the gate's reference is.

### Shape A: one element, the field, split and join with their gate in its SPEC; `N7` builds it
- **Form:** one element. Its SPEC carries the module the example drafts
  (field, `sh-split`, `sh-join` and the refusals) and §4, a native judge with
  four check groups:
  1. **The differential.** The module's multiply against TSSDRAFT's EXP and LOG
     tables, read in place, on all 65,536 pairs, and its inverse on all 255.
     The tables are checked as well: EXP[i+1] = 3 · EXP[i] under the module,
     and LOG is EXP's inverse.
  2. **The laws** over all 65,536 pairs: commutativity, identity, the zero
     product, the inverse. Associativity and distributivity run over every
     triple or over a declared triple set, whichever the SPEC measures as
     affordable (§3 item 5). Secrecy at k = 2: every index in 1..255 is a
     bijection on a1.
  3. **The vectors.** TSSDRAFT §9's reconstruction and its split with a1 read
     back. Round trips at (k, n) in {(2, 3), (3, 5), (5, 8)} with declared
     coefficients whose top term is nonzero, the example's G8 shape.
  4. **The mutants**, each with the row measured to convict it: 0x11D (the
     differential and TSS); 0x101 (the inverse and the differential); a share
     emitted at x = 0 (the secrecy law and the refusal row); a join over k − 1
     shares (the round trip); and a join that skips the duplicate-x refusal
     (G11's row). N07's M3 is listed **only if the module keeps the peasant
     form**, since it is equivalent in the masked one.
- **Costs:** one element spanning two arcs: minted here, built by `N7`, whose
  row then cites the number. It waits on `K24`'s reader (`:700`) for reading in
  place, and on E208's floor.
- **Forbids:** a gate written before its module's form is fixed, which item 1
  of §3 measured as unsound. It also forbids a split KAT whose expected shares
  are computed by the module itself.

### Shape B: one element, the gate alone, against `N7`'s separately minted module (the K56 pattern)
- **Form:** as `crypto-primitives/K56` (`docs/arcs/parts/crypto-primitives-K56.md:198-218`):
  a gate element over a kernel another row builds.
- **Costs:** K56's kernel is built and fixed. Here the kernel is unspecced, so
  the gate's mutant list waits on a form another element settles, and M3's
  equivalence shows the list changes with it. Two elements for one module of
  about 160 lines (N07:137-296).
- **Forbids:** nothing Shape A allows. It adds a seam.

### Shape C: no element; the row's obligations pass to `N7`'s SPEC
- **Form:** `K59` closes as routed, and `N7`'s SPEC, when written, carries the
  gate and the requirements.
- **Costs:** `N7` sits in another arc whose re-scope row `N10` is open
  (`docs/arcs/native-protocol-arc.md:69`), and its SPEC would answer to
  requirements of an arc it does not read. This arc's requirements 1, 3, 4 and
  8 would then have no owner here. The design cannot write `N7`'s SPEC, so
  closing is a hand-off with no receiver.
- **Forbids:** this arc's gate for Shamir.

### Shape D: own deterministic split KATs as the "vector set"
- **Form:** Shape A, with a table of (secret, coefficients, shares) rows this
  tree computes and declares as vectors, which FD-106 calls *"this tree's own"*.
- **Costs:** expected values from the module are `pv-derived`, the lowest rank
  (`lib/evidence/expect.chiral:30`). Expected values from the table
  reference duplicate check group 1. Measured, every mutant here is already
  convicted by groups 1 to 3.
- **Forbids:** nothing. It buys a published-looking table with no publication
  behind it.

## 5. The call

- **Chosen:** Shape A. The gate and the module constrain each other (§3 item 1,
  measured on M3), and parts that constrain each other mint as one element, as
  the K56 and K57 designs apply it (`docs/arcs/parts/crypto-primitives-K56.md:356`,
  `docs/arcs/parts/crypto-primitives-K57.md:374`). E205's form puts the gate in that element's SPEC. B adds a seam
  around a module nobody has specced. C hands the row to a SPEC this run cannot
  write, in an arc that does not read these requirements. D's vectors rank
  below the laws they repeat. Build ownership stays `N7`'s, as the cell states.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | One element or two, and who builds it | RESOLVED: one element, minted here; `N7` builds it | the gate's mutant set depends on the module's form (§2, M3 red in the peasant form and equivalent in the masked form), and two parts that constrain each other are one element: the mint packet decides one element or several (`docs/decisions/decision-design-before-mint.md:83`), and the K56 and K57 designs mint gate and kernel together on that ground (`docs/arcs/parts/crypto-primitives-K56.md:356`, `docs/arcs/parts/crypto-primitives-K57.md:374`). Supporting only, agent tier: `.claude/skills/element-design/SKILL.md:134`. The cell keeps the build with `N7` (`docs/arcs/crypto-primitives-arc.md:1224`). `N7`'s row taking the number is owed outside this file |
| 2 | The field's form: peasant, masked or table | DEFERRED(this element's SPEC, written by `design-to-spec` after the mint and built by `native-protocol/N7`), with the measured lean: **masked** | the table is refused (`K54`'s cell, `:1205`; the arc at `docs/arcs/crypto-primitives-arc.md:826-828`. Supporting only: `.planning/CRYPTO-TRANSLATION.md:491`). Masked and peasant agree on all 65,536 pairs (§2), and only the masked form has no branch on data, the removal-by-form mechanism of `K54`. The example chose peasant before `K54` existed (N07:121-125). The gate passes either form, and only the M3 row changes |
| 3 | The differential's reference | RESOLVED: TSSDRAFT's EXP and LOG tables, read in place, in the gate only | they are a published reference (`pv-fixed`, Shard 7) that holds 0x11B independently of the module, so the comparison is not common-mode (`docs/definitions/testing-floors.md:108`). This is the cell's "table form against a carry-less form". A secret-indexed lookup in the gate is no `K54` site, because the gate's inputs are public |
| 4 | The field polynomial | RESOLVED: 0x11B | N07:161-163, and every published GF(256) sharing read uses it (FD-106 items 3 to 5) |
| 5 | Which vectors | RESOLVED: TSSDRAFT §9, reconstruction and the split with a1 read back; no own KAT table (Shape D rejected) | FD-106 item 3 and item 6. The split row is measured to hold (§2, bit 7) |
| 6 | The mutant set | RESOLVED: §4 Shape A group 4. N07's M3 only under the peasant form; round-trip samples keep a nonzero top coefficient | measured, §2. A mutant that no check convicts is a finding (requirement 3, `:107`). M3's equivalence in the masked form is recorded here as that finding |
| 7 | Reading the vectors in place, and the pin's integrity | DEFERRED(`crypto-primitives/K24`) | `docs/arcs/parts/crypto-primitives-K24.md:155-171`, its call `:197`. The reader waits on `records/author-calls.md:700`, which this row cites and does not answer |
| 8 | The judge's floor and file kind | DEFERRED(`E208`) | raw `.chiral` plus `.port`, `records/author-calls.md:698`, and native, `:546` |
| 9 | Whether a differential is worth building, as `:702` and `:707` ask at Keccak and Poly1305 | not this row's question to put. This row's evidence: here it convicts what the laws miss | the reference is published data, not a second program, so Rule 2's ratio (`testing-floors.md:115-124`) is near zero code against the field. It alone among the laws convicts 0x11D. Cited for those rulings, not answering them |
| 10 | Coefficients as one-time material (requirement 4) | DEFERRED(`crypto-primitives/K55`; `E215`) | `K55` is blocked on `records/author-calls.md:704`. Until its carrier lands, `sh-split` takes coefficients as `Bytes`, the example's shape (N07:106-110, :228-231), and stays pure. The reuse leak is measured (§2, `ru`) and the carrier refuses it. No gate row of this element tests reuse |
| 11 | A share indexed by its split (requirement 8) | DEFERRED(`E214`) | the arc widened `K36` to Shamir shares (`:237`). The type-level refusal lowers on GAP-29 (`records/lenses/gaps.md:397`). A runtime split identifier on the wire, TSSDRAFT's 16 octets (TSSDRAFT:540-546) or SLIP-0039's 15-bit id (SLIP39:100), is serialization: `native-protocol/N8` and `K61`, under `records/author-calls.md:617`'s per-share seal |
| 12 | The translation (requirement 1) | owed: a `translate` run writing `docs/translations/shamir-gf256.md` before the module | quoting SHAMIR79, TSSDRAFT and SLIP39. Its known-gaps slot carries GF(256) as the tree's reading of a Z/p paper, and the derived reuse leak (FD-106 items 1 and 2) |
| 13 | Constant time | DEFERRED(`crypto-primitives/K54`) | last by `records/author-calls.md:672`. Under Q2's lean the field has no secret branch. Under the peasant form it stays a named limit, and no `LIM` row records it yet |
| 14 | Lagrange weights fixed per public factor set (`KC83`) | DEFERRED(this element's SPEC, built by `native-protocol/N7`) | `docs/arcs/crypto-primitives-arc.md:825-831`, which says *"Neither has a row"*. Supporting only: `.planning/CRYPTO-OPTIMIZATION.md:118`. The weights read only public x, so the SPEC may precompute them. The gate's round trip covers both forms |
| 15 | Surplus-share agreement (`sh-agree`, N07:267-295) | DEFERRED(`native-protocol/N7`) | the cell holds *"no defence against a bad share"*, so `ag-off` stays out of this element. `N7`'s scope keeps it, beside `K61` |
| 16 | A bad share, robust decoding, VSS; refresh | not this row's: `K61`, `K62` | FD-107 (Feldman a per-share oracle, Pedersen not) is `K61`'s. Both consume this element's field and index |
| 17 | Position (requirement 7) | not claimed | the cell's requirements are 1, 3, 4 and 8. Shamir runs per ceremony (`KC82`) and declares there under `K33` |

No question here is the author's. Every RESOLVED row rests on a cited document
or a measurement made in this run.

**Drift, reported and not edited** (the arc file is outside this run's surface):

- `K61`'s cell (`docs/arcs/crypto-primitives-arc.md:1256`) says *"recombination
  alone neither detects it nor names it"*. The example's `sh-agree` detects one
  corrupted share among k ≥ t + 1 (N07:267-281), and `N7`'s row names
  *"corrupted-share detection"*. What recombination over exactly t shares cannot
  do is detect. What surplus shares give is detection without naming.
- `K54`'s cell names *"Shamir's field arithmetic"* as a limit. It is one only
  if `N7` keeps the peasant form (Q2).
- N07's planned M3 (283 → 27) is equivalent under a masked multiply. A wrong
  irreducible polynomial (0x11D) passes every field law, so the cell's *"the
  field's laws"* never convict the *"wrong reduction polynomial"* mutant it
  names. Only the differential and the vectors do.

## 6. The mint packet

- **Elements:** one: Shamir's field, split and join with their native gate in
  the SPEC's §4. Agreement (`sh-agree`), robust decoding, refresh, the carrier
  and the brand stay with their owners (§5, Q10, Q11, Q15, Q16).
- **Band:** `UNASSIGNED`. The arc holds no reserved block (bundle, *"reserved
  element block: **none**"*), so the mint takes the next free number tree-wide.
- **Catalog row:**
  `| E<NN> | **Shamir over GF(256), held to requirement 3: split and join by Lagrange at zero under 0x11B, coefficients as an argument, x = 0, duplicate x and short sets refused as values; its native gate compares the multiply with TSSDRAFT's published EXP and LOG tables on all 65,536 pairs, checks the field's laws and k = 2 secrecy exhaustively, reproduces TSSDRAFT §9's reconstruction and split, and turns red under every named mutant.** Mutants: polynomial 0x11D, polynomial 0x101, a share at x = 0, a join from k − 1, the duplicate-x refusal skipped, and 283 → 27 under any form that reads bit 8 of the polynomial (equivalent under a form that drops it, as the masked form's `band p 255` does) | tool | Shamir 1979 (SHAMIR79:97-99, :143-145); draft-mcgrew-tss-03 §3.1 and §9 (TSSDRAFT:290-371, :1093-1099) | SPEC | No module and no gate exist. The laws convict no wrong irreducible polynomial (measured), so the differential against the published tables carries it. N7 builds it; the field's form is this element's SPEC call, with the masked form measured as branch-free and equal | SH |`
- **Ledger row:**
  `| E<NN> | shamir-gf256 | design | Shamir over GF(256): field, split, join and refusals, built by native-protocol/N7; its native gate holds the table differential, the exhaustive laws and k = 2 secrecy, TSSDRAFT §9 read in place, and five named mutants; coefficients K55's, the share's brand E214's, constant time K54's | N7, E208, E214, E215, K24, K54, K55 | SH |`
- **Size:** the module is about 160 lines, from the example's spine (N07:137-296,
  bodies elided at `; …`). The judge and its fixture are about 200 to 300
  lines: the probes here run eight check groups in 153 lines (`gf.prog`) and
  split, join and mutants in 70 (`sj.prog`), and reading the tables in place
  under `K24` costs no literal data. Two `lib/` files per the example
  (`lib/crypto/prim.chiral` for the field, `lib/crypto/shamir.chiral`;
  N07:320-327), one judge module and one fixture. The SPEC stage measures this.
- **Waits on:** `docs/translations/shamir-gf256.md` (requirement 1, a
  `translate` run); `K24`'s reader (`records/author-calls.md:700`); E208's
  floor. `K55` (`:704`) and GAP-29 gate only the carrier and the brand, not the
  module or its gate.
- **Owed outside this file:** `N7`'s row cites the minted number, and this
  element's SPEC, which `N7` builds, takes Q2 and Q14. There is a drift note for `K61`'s and `K54`'s cells. A `LIM`
  row is owed for the peasant form's branches if `N7` keeps them. None is
  written here, since this run's write surface is this artifact alone.
- **Research owed:** none blocks the mint. Unpinned, owed a `research` run
  before the SPEC ranks the anchors `pv-fixed`: FIPS-197, for the anchors
  87 · 131 = 193 and 83 · 202 = 1 the example cites (`.planning/sources/` holds
  no FIPS197 pin; until pinned they are the example's reading, not a pin); any published statement of the coefficient-reuse leak (FD-106
  item 6, not found); and later threshold-sharing standards (NIST's threshold
  work, not consulted).
- **Related:** [[arcs/crypto-primitives-arc]], [[arcs/native-protocol-arc]],
  `docs/examples/N07-shamir-gf256.md`, `docs/arcs/parts/crypto-primitives-K56.md`,
  `docs/arcs/parts/crypto-primitives-K55.md`, `docs/arcs/parts/crypto-primitives-K24.md`,
  [[banks/verification]], [[records/findings]] FD-106, FD-107.

Every `E#` named here is already minted. Where one is owed, this names a roster
row instead.
