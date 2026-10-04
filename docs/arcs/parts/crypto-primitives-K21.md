---
row: crypto-primitives/K21
arc: crypto-primitives
title: materialization as the third memory dial beside `budget` and `access`: how much of a derivable structure is stored against recomputed, and whether the schedule is written or derived from the target
kind: decision
origin: new
req: 5
status: audited
updated: 2026-10-04
---

# crypto-primitives/K21: materialization as the third memory dial beside `budget` and `access`: how much of a derivable structure is stored against recomputed, and whether the schedule is written or derived from the target

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** for each structure the stack can derive by a total function
  from something smaller, a stated choice of stored or recomputed, its resident
  cost counted against the declared RAM, and the rule that makes that choice:
  written per device class or derived from the target's declaration
  (`docs/arcs/crypto-primitives-arc.md:222`; the open question is
  `.planning/CRYPTO-TRANSLATION.md:597`, `T16`).
- **Serves:** requirement 5 of [[arcs/crypto-primitives-arc]], "A primitive
  runs at the floor its target declared", with its observable that "the
  resident cost measured against the declared budget rather than assumed", and
  the floor of 4 KB of RAM ruled at `records/author-calls.md:628`
  (`docs/arcs/crypto-primitives-arc.md:141`).
- **Goal:** [[goals/own-web]], condition 4, "with the configuration derived from
  the target".

## 2. What the tree holds

Measured 2026-10-04 against the working tree. The counts below come from
`grep` over `lib/`, `docs/arcs/` and the named files. The two operation counts
in the census are derived from the source and run nowhere.

- **Bank:** [[banks/memory]], "space as a port; disciplines as profile choices"
  (`docs/banks/INDEX.md`). It carries the discipline clause `(memory linear)` /
  `(memory region)` and has no line on stored against derived: `grep` for
  `materializ`, `derived` and `recompute` in `docs/banks/memory.md` returns
  nothing. No bank holds the concept. The run does not build one, because what
  follows finds no mechanism to bank. Every instance sits in the row that owns
  its structure.

### The dial the row stands beside

| what exists | where | rung | reached by |
|---|---|---|---|
| two memory dials, `budget` (bytes, `planes` derived from it) and `access` (`full` or `windowed k`) | `.planning/CRYPTO-MODEL.md:199-204` | DESIGNED, agent tier only | nothing |
| a third, `materialization`, beside them, all three independent | `.planning/CRYPTO-TRANSLATION.md:496-504` | DESIGNED, agent tier only | nothing |
| `access = windowed` as "the genuine footprint dial" | `.planning/CRYPTO-TRANSLATION.md:124` | DESIGNED | no roster row in the arc names `windowed` |
| `budget` through `planes` | `.planning/CRYPTO-MODEL.md:203` | **withdrawn**. Requirement 2 refuses a plane count and `records/author-calls.md:661` leaves no width index, so a lane is 64 bits and the one state is Keccak-f[1600]'s 200 B (`docs/arcs/crypto-primitives-arc.md:203`; the ruling at `records/author-calls.md:78`) | nothing |
| the profile's memory clause | `lib/surface/parse.chiral:717-721`, `:773-774` | parsed and judged, Phase 4 | admits `linear` and `region` alone. No budget, access or materialization term |
| `budget` anywhere in `lib/` | `lib/lowering/mach/emit-core.chiral:171`, `:425-426` (register budget); `lib/text/matcher.chiral:51`; `lib/crypto/poly1305.chiral:72`, `:82` (limb bounds) | n/a | no hit is a memory dial. `windowed`: zero hits in `lib/` |
| the memory-discipline arc | `docs/arcs/memory-discipline-arc.md` | n/a | zero hits for `budget`, `access` or `materializ` |
| the emitted-speed arc | `docs/arcs/emitted-speed-arc.md:316`, `:336`, `:453-454` | n/a | `budget` there is the inliner's size budget and condition 4's tool budget. Zero hits for `materializ` |

Of the row's two neighbours, `budget` is ruled out and `access` has no row and
no consumer: one 200 B state fits the 4 KB floor (`records/author-calls.md:628`),
and `K52` holds that state in place (`docs/arcs/crypto-primitives-arc.md:937`).
No dial exists in the tree for `materialization` to sit beside.

### What the crypto tree stores and what it recomputes

| structure | known | where it lives today | stored or recomputed | owner |
|---|---|---|---|---|
| ι's 24 round constants | at build | `rc-bit`, `lib/crypto/keccak-p.chiral:42-60` | recomputed from the LFSR at run time. E205's SPEC says so until a pass evaluates it early (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:63`). **E**, derived from `:60`: bit `j` of round `ir` walks `j + 7ir` steps, so one 24-round permutation that assembles each constant per round walks 14,028 LFSR steps, and 10,542 at the last twelve rounds | `K2` (E205), `K24`; who evaluates it is `records/author-calls.md:629`, open |
| ρ's 25 offsets | at build | `rho-off`, `lib/crypto/keccak-p.chiral:25-35` | recomputed at run time by a walk of up to 24 steps per lane (`:25-29`) | `K2` (E205), `K24`, `:629` |
| π | at build | a reindexing of named lanes, no operation (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:168-169`) | neither: no table and no work | `K2` |
| ChaCha20's four constant words | published literals | `lib/crypto/chacha.chiral:83-86` | stored. Not derived: they are the ASCII of a fixed string | `N1`, `K57` |
| GF(256) log and antilog | at build, public | absent | **refused** as a form, since the lookup is indexed by a secret byte (`docs/elements/specs/E220-shamir-over-gf-256-held-SPEC.md:48-55`; the secret-indexed lookup dropped at `docs/arcs/crypto-primitives-arc.md:826-828`, under `K54` at `:1205`). E220 multiplies in the masked form | `K59` (E220), `K54` |
| a 64 KiB GF(256) product table | at build | the gate's judge only, built once per run (`docs/elements/specs/E220-shamir-over-gf-256-held-SPEC.md:115`, 0.19 s for associativity over 2^24) | stored on the judge's side, and never in the module | E220's gate |
| Lagrange weights for one join | at run time, public x-set | `sh-join`, computed once per call (`docs/elements/specs/E220-shamir-over-gf-256-held-SPEC.md:63-67`) | recomputed per join, `t²` to `t` products per byte inside the join | E220 |
| Lagrange weights across joins, per fixed factor set | at run time, public | absent | — | "`key-custody/KC83`'s use, with no row" (`docs/elements/specs/E220-shamir-over-gf-256-held-SPEC.md:450`; `docs/arcs/crypto-primitives-arc.md:825-831`) |
| the keyed state after the key's absorption | at run time, secret | absent | — | `K44` (`docs/arcs/crypto-primitives-arc.md:700`), design `blocked` on `records/author-calls.md:686-687` |
| a working key derived once and kept across operations | at run time, secret | absent | — | unrostered, the ceremony-to-registers level (`docs/arcs/crypto-primitives-arc.md:802-808`) |
| a verified subtree node | at run time | absent | — | `K29`, under `K45`'s law (`docs/arcs/crypto-primitives-arc.md:230`, `:701`) |
| ML-KEM's matrix `Â`, and an expanded decapsulation key | at run time, per public key and per seed | absent | — | `K7`, `K10`, `K25`, open and no focus (`docs/arcs/crypto-primitives-arc.md:208`, `:211`, `:226`) |
| a hash-based scheme's one-time keys and authentication path | at run time, per seed | absent | — | `K9`, open (`docs/arcs/crypto-primitives-arc.md:210`) |

### The rows that would read a dial

| row | what it says about K21 | where | state |
|---|---|---|---|
| `K13`, the cost model | Shape M2: selection "runs at build over the representations `K14` admits for the declared facts and the choices `K21`'s dial offers". Question 9, the candidates it ranks, is DEFERRED to `K14` and `K21` | `docs/arcs/parts/crypto-primitives-K13.md:214-226`, `:261` | design `blocked` (`:8`) on `records/author-calls.md:688-691` |
| `K14`, the registry | a `representation` is "the same object encoded differently per target, proven equivalent" (`docs/arcs/crypto-primitives-arc.md:78`), admitted by agreement under `K15` | `docs/arcs/crypto-primitives-arc.md:215` | open |
| `K2` and `K24` | constants derived at build from their formulas and checked against their vectors | `docs/arcs/crypto-primitives-arc.md:203`, `:225` | E205 building; `K24` designed |
| `.planning/CRYPTO-OPTIMIZATION.md` Q1 | option (c) splits by when a value is known: the compiler for anything known at build, and "the library's materialization dial (`crypto-primitives/K21`)" for anything known only at run time | `.planning/CRYPTO-OPTIMIZATION.md:378-386`; `records/author-calls.md:629` | `unreviewed`, open |
| the seven levels of caching | "derivation to materialization: `K21`; the Lagrange coefficient cache is unrostered" | `docs/arcs/crypto-primitives-arc.md:728` | — |
| requirement 5 | each row states its own resident cost against the floor: the state, each keyed snapshot (`K44`), the cache entries held (`K45`), the KEM where linked | `docs/arcs/crypto-primitives-arc.md:141` | ruled at `records/author-calls.md:628` |

**Prior art.** FIPS 203 treats each storable derivation as a choice made per
object, with its own safeguard. The seed `(d, z)` "can be stored for later
expansion" and is "sensitive data" (`FIPS203:2128-2138`). The matrix `Â` "can
be stored so that it need not be recomputed in later operations" (`:2147`),
since it "is data that is easily computed from the public encapsulation key"
(`:2162`). The NTT's ζ powers "may be precomputed and stored in an array"
(`:3458`). The published 8-bit Keccak keeps ι's constants in full at 8 B per
round (`records/findings.md` FD-83, quoted in `K51`'s cell at
`docs/arcs/crypto-primitives-arc.md:936`). pqm4's three ML-KEM-1024 builds,
20,352 B, 7,484 B and 3,356 B, are the one published memory range, and they are
three separate implementations, each picked by its build
(`.planning/CRYPTO-TRANSLATION.md:505-507`). **That figure has no pin.**
`.planning/sources/` holds no pqm4 file and `records/findings.md` names pqm4
once, at `:1075`, for another purpose. The pin is owed as research, and it
matters only once `K10` is live. No published system the session found keeps
one materialization parameter across all of its structures. The search was the
pins already read here: FIPS 203, FD-83, and the precedent at `:505-507`.

## 3. The delta

Subtracting §2 from §1 leaves three things the row named, and none of them is
missing work that belongs to it:

1. **The dial.** No dial exists for the third one to stand beside. `budget` is
   withdrawn with `planes` (`:661`), `access` has no row, and the tree's only
   memory clause is the discipline (`lib/surface/parse.chiral:717-721`). A
   general `materialization` parameter would have no structure in ruled scope
   that reads it, because every derivable structure in the census already has
   an owner that makes its own choice, under its own security condition:
   - **Known at build, public.** ι and ρ go to `K2`/`K24` and to `:629`'s
     compiler-or-library question. π costs nothing. GF(256)'s tables are
     refused, which is a security refusal (`K54`) and no memory trade.
   - **Known at run time, public.** The per-join Lagrange weights are E220's,
     already chosen. The cross-join cache is `key-custody/KC83`'s use and is
     unrostered by the arc's own account (`:825-831`). `Â` belongs to `K10`.
   - **Known at run time, secret.** The keyed snapshot is `K44`'s and carries
     its custody condition. The cached working key is unrostered (`:802-808`).
     The expanded decapsulation key belongs to `K10`.

   The three kinds differ in what a stored copy demands: none for a public
   constant, custody and a shred for a secret, and an invalidation for a value
   keyed to a factor set. One dial cannot carry those conditions. Each owner's
   SPEC states its own choice, as E220 did at Q14.
2. **The schedule, written or derived (`T16`).** "Derived from the target" is
   `K13`'s Shape M2: a lexicographic objective over measured costs, run at
   build over the candidates the declaration admits
   (`docs/arcs/parts/crypto-primitives-K13.md:214-226`). A stored form and a
   recomputed form of one structure are two representations of one object
   whose agreement is the correspondence the translation owes
   (`.planning/CRYPTO-TRANSLATION.md:509-511`), which is `K14`'s admission test
   under `K15`. Once both exist, the choice between them is a `K13` selection
   among `K14` candidates, and no third mechanism is needed.
3. **The resident count.** Requirement 5 already puts the resident cost on each
   row that holds something (`:141`). No row is short of the obligation to
   count a stored derivation, so nothing is left here for a dial to count.

**Verdict:** `closed`. The row names a mechanism the tree does not need. The
build-time half is `K2`/`K24` under `:629`. Selection is `K13`'s M2 over
`K14`'s candidates. Each run-time stored form belongs to its owner (`K44`,
`K10`, E220) or to a structure the arc already lists as needed and unrostered
(`:802-808`, `:825-831`). Requirement 5 counts every stored form at its owning
row. The census leaves this row no structure of its own to hold.

## 4. The shapes

`closed by §3`.

The shapes weighed before §3 closed the row, kept for the audit:

### Shape A: a declared dial, read by every derivable structure
- **Form:** a profile or machine term `materialization` with levels, which
  each module's derivable structures read to choose stored or recomputed.
- **Costs:** a carrier no structure in ruled scope reads, beside two dials the
  tree does not hold. One level per profile overrides choices that differ by
  security condition: a stored secret needs custody (`K44`'s condition) and a
  stored public constant does not.
- **Forbids:** a per-structure choice under a per-structure condition, which is
  what FIPS 203 does (`FIPS203:2128-2163`). That is unwanted.

### Shape B: a materialization law every stored derivation cites, after `K45`
- **Form:** one law row. A stored derivation is byte-identical to its
  derivation under `K15`, a secret one inherits its parent's custody and shred,
  its resident cost is stated against the floor, and it dies with its source.
- **Costs:** a second statement of four rules that already have homes: `K15`
  and `K14`'s admission, `K44`'s and `K36`'s custody, requirement 5's count, and
  the `KC81` seal for anything held outside registers. A second statement
  drifts from the first, which is the defect `CLAUDE.md` names.
- **Forbids:** nothing these homes do not already forbid.

### Shape C: close into `K13`'s cost model, `K14`'s registry and each owner's SPEC
- **Form:** no element. A stored form enters as a `K14` candidate, `K13`'s M2
  selects it, and each owning row's design or SPEC states its stored-or-derived
  choice, its resident bytes and its custody.
- **Costs:** two pointers into this row have to be moved (§6). The two
  unrostered stores stay unrostered until their own arcs take them.
- **Forbids:** one global switch over every structure, which no ruled structure
  needs.

## 5. The call

- **Chosen:** `closed by §3`. Of the shapes weighed, C, because every clause A
  or B would carry already has a home in §2 and the tree holds no dial for A to
  join.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Is materialization a mechanism of its own, a dial or a law? | RESOLVED: no | §2's census. `budget` is withdrawn by requirement 2 and `records/author-calls.md:661`. `access` has no row. Every derivable structure has an owner. A law would restate `K15`, `K14`, `K44`/`K36` and requirement 5 (`docs/arcs/crypto-primitives-arc.md:141`, `:215`, `:700`) |
| 2 | Is the schedule written per device class or derived from the target (`T16`)? | DEFERRED(`crypto-primitives/K13`) | Derived is `K13`'s Shape M2 (`docs/arcs/parts/crypto-primitives-K13.md:214-226`). That design is `blocked`, so this run cites it and does not settle it |
| 3 | Whether code bytes count, since a stored constant table on a small device costs flash rather than RAM | DEFERRED(`crypto-primitives/K13`) | `K13`'s question 5, `records/author-calls.md:691`, open and not answered here |
| 4 | Who evaluates the constants known at build, ι and ρ, a compiler pass or the module | DEFERRED(`crypto-primitives/K2`) | `records/author-calls.md:629`, open and not answered here. E205 recomputes at run time until it is ruled (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:63`). The derived 14,028 and 10,542 LFSR steps per permutation in §2 are that call's evidence, and unmeasured |
| 5 | Whether a representation, a stored form included, is fixed per target or picked at run time | DEFERRED(`crypto-primitives/K14`) | `records/author-calls.md:632` (Q4, and `T8`), open and not answered here |
| 6 | The keyed snapshot as a stored derivation | DEFERRED(`crypto-primitives/K44`) | `records/author-calls.md:686-687`, open |
| 7 | GF(256) tables in the module | RESOLVED: refused | `docs/elements/specs/E220-shamir-over-gf-256-held-SPEC.md:48-55`; the secret-indexed lookup dropped at `docs/arcs/crypto-primitives-arc.md:826-828`, under `K54` (`:1205`) |
| 8 | The Lagrange weight cache across joins, and the cached working key | not this row's | Both are listed as needed and unrostered at `docs/arcs/crypto-primitives-arc.md:802-808` and `:825-831`, with homes outside this arc (`key-custody/KC83`, and `KC62`/`KC82`). No row is opened here |
| 9 | `Â` and the expanded decapsulation key | DEFERRED(`crypto-primitives/K10`) | `FIPS203:2128-2163` makes each one a storable choice per object, which is `K10`'s to state. pqm4's figures are owed a pin before that row cites them |

No NEEDS-AUTHOR. Questions 2 to 6 rest on open calls, `:629`, `:632`,
`:686-687` and `:691`, and this run answers none of them.

## 6. The mint packet

- **Elements:** none. §3 closes the row.
- **Band:** none drawn.
- **Catalog row:** none.
- **Ledger row:** none.
- **Roster:** the row's `state` moves `designed` to `closed`, with no element
  named. That is an edit to the arc, and this run does not write it.
- **Pointers the close owes, each outside this run's write surface:**
  - `docs/arcs/crypto-primitives-arc.md:728`. The derivation-to-materialization
    level reads `K21`. It moves to "each owning row's choice, selected by `K13`
    over `K14`", and the Lagrange cache stays unrostered.
  - `docs/arcs/parts/crypto-primitives-K13.md:222` and `:261` (question 9)
    defer candidates to `K21`. A revisit of the K13 design moves them to `K14`
    and to the owning rows' SPECs.
  - `.planning/CRYPTO-TRANSLATION.md:597` (`T16`) points at this design, and
    `.planning/CRYPTO-OPTIMIZATION.md:379` and `records/author-calls.md:629`
    option (c) name "the library's materialization dial (`K21`)". The option's
    content is unchanged, since the run-time half is each library module's
    choice. Only its referent has closed. That is clerical work for the session
    that owns those files, and it is no ruling.
- **Research owed:** a pin for pqm4's ML-KEM-1024 stack figures, which
  `.planning/CRYPTO-TRANSLATION.md:505-507` quotes unpinned, before `K10`'s
  design cites them. No row is opened, because the arc is unchanged.
- **Size:** zero files under `lib/` and `prog/`. The close is three edits to
  existing rows and one roster cell.
- **Related:** [[arcs/crypto-primitives-arc]], `crypto-primitives/K2`, `K13`,
  `K14`, `K15`, `K24`, `K44`, `K10`, E205, E220, [[banks/memory]].

Every `E#` named here is already minted.
