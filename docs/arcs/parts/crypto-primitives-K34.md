---
row: crypto-primitives/K34
arc: crypto-primitives
title: the memory-hard derivation: a key from a human-chosen secret at a deliberate memory and time cost, the cost parameters declared, and the refusal for a target that cannot pay them. `.planning/RUNG2-MICROVM-MAP.md:284-287` puts hash, signature and KDF on the critical path from install onward and names Argon2 and scrypt for the KDF, which is the password-hashing job and **not** the key-expansion job `K4` configures the sponge for: `.planning/REACH-MODEL.md:520` prices its KDF at *"per-layer and per-parcel keys from a link secret"*, 32 B out, riding whichever hash is chosen. One word, two primitives, and this arc held only the second. `.planning/RUNG2-SECURITY-MODEL.md:112` adds the property the construction has to carry: a static passphrase reaching the same bundle every time is what leaves T2 unenforceable, so the derivation is salted and session-scoped rather than a pure function of the secret. ⚑ **This row collides with requirement 5 and with `K20`.** A memory-hard function's whole mechanism is a large deliberate allocation, so "no allocation in an inner loop" cannot mean here what it means elsewhere and the declared budget is the only thing it can be measured against. Its position is the off-path case requirement 7 now names ⚑ **WIDENED 2026-10-04, CP-33.** Its first named consumer is `key-custody/KC31`'s factor answer, `o_i = F_i(r)` (`.planning/KEY-STALL-CONTENTS.md:76`), where the factor is a password: the challenge `r` is the salt, fresh at every open (`:79`), which is the salted, session-scoped property `.planning/RUNG2-SECURITY-MODEL.md:112` asks, and `key-custody/KC42` waits on this row (`docs/arcs/key-custody-arc.md:323`). The cost per guess is `K60`'s first candidate. **No construction is adopted**, so no row is owed for an inner primitive. If the row adopts Argon2 it imports BLAKE2b, and scrypt imports Salsa20/8 and PBKDF2-HMAC-SHA256, each a second machine against `records/author-calls.md:639`'s one permutation and owed a row then; BLAKE2s is closed to the machine's own hash (`records/author-calls.md:79`). A memory-hard construction generic over its hash, such as Balloon hashing (Boneh, Corrigan-Gibbs and Schechter, 2016, from memory and unpinned), runs over the sponge and imports nothing. Research owed: `KG3`
kind: primitive
origin: new
req: 1, 5, 7, 8
status: blocked
updated: 2026-10-04
---

# crypto-primitives/K34: the memory-hard derivation: a key from a human-chosen secret at a deliberate memory and time cost, the cost parameters declared, and the refusal for a target that cannot pay them. `.planning/RUNG2-MICROVM-MAP.md:284-287` puts hash, signature and KDF on the critical path from install onward and names Argon2 and scrypt for the KDF, which is the password-hashing job and **not** the key-expansion job `K4` configures the sponge for: `.planning/REACH-MODEL.md:520` prices its KDF at *"per-layer and per-parcel keys from a link secret"*, 32 B out, riding whichever hash is chosen. One word, two primitives, and this arc held only the second. `.planning/RUNG2-SECURITY-MODEL.md:112` adds the property the construction has to carry: a static passphrase reaching the same bundle every time is what leaves T2 unenforceable, so the derivation is salted and session-scoped rather than a pure function of the secret. ⚑ **This row collides with requirement 5 and with `K20`.** A memory-hard function's whole mechanism is a large deliberate allocation, so "no allocation in an inner loop" cannot mean here what it means elsewhere and the declared budget is the only thing it can be measured against. Its position is the off-path case requirement 7 now names ⚑ **WIDENED 2026-10-04, CP-33.** Its first named consumer is `key-custody/KC31`'s factor answer, `o_i = F_i(r)` (`.planning/KEY-STALL-CONTENTS.md:76`), where the factor is a password: the challenge `r` is the salt, fresh at every open (`:79`), which is the salted, session-scoped property `.planning/RUNG2-SECURITY-MODEL.md:112` asks, and `key-custody/KC42` waits on this row (`docs/arcs/key-custody-arc.md:323`). The cost per guess is `K60`'s first candidate. **No construction is adopted**, so no row is owed for an inner primitive. If the row adopts Argon2 it imports BLAKE2b, and scrypt imports Salsa20/8 and PBKDF2-HMAC-SHA256, each a second machine against `records/author-calls.md:639`'s one permutation and owed a row then; BLAKE2s is closed to the machine's own hash (`records/author-calls.md:79`). A memory-hard construction generic over its hash, such as Balloon hashing (Boneh, Corrigan-Gibbs and Schechter, 2016, from memory and unpinned), runs over the sponge and imports nothing. Research owed: `KG3`

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a password factor's answer `o_i` is derived from the password
  and a fresh salt at a memory cost and a time cost that are declared numbers,
  not constants read off the implementation. The memory is one buffer held for
  the whole derivation, and a target that cannot hold the declared buffer is
  refused before it runs. The derivation imports no primitive beside the one
  permutation.
- **Serves:** requirement 5 of [[arcs/crypto-primitives-arc]], *"A primitive
  runs at the floor its target declared"* (`docs/arcs/crypto-primitives-arc.md:139`).
  The declared memory cost is the resident cost that requirement measures, and
  it is the requirement this row collides with (§3 item 3). Requirement 7,
  *"Every primitive carries its position on the path"* (`:145`): the position is
  off-path. Requirement 8, *"A keyed module's output is indexed by the key and
  the context that produced it"* (`:162`): the derived key carries E214's index
  and the password's provenance. Requirement 1, *"Every primitive here is a
  translation before it is a module"* (`:98`): the construction is translated
  before it is built.
- **Goal:** [[goals/own-web]], condition 4, "The primitives"
  (`docs/goals/own-web.md:46`). The first consumer is `key-custody/KC31`'s
  factor answer, `o_i = F_i(r)` (`.planning/KEY-STALL-CONTENTS.md:76`;
  `docs/arcs/key-custody-arc.md:312`). `KC42`'s factor pipeline also waits on
  this row (`:323`).

## 2. What the tree holds

Measured on 2026-10-04 against the tree at `11fb9da`, the commit that carries
this row's `--start` roster change.

- **Bank:** none of the twelve names a password hash, a memory-hard function or
  a cost per guess. The nearest is [[banks/memory]], where allocation is a port
  that a program incurs by running (`docs/banks/memory.md:40-45`) and is a
  cursor bump over the arena (`:65-71`). Neither is an instrument or a refusal
  for a deliberate allocation. K60's design came to the same result for the
  adjacent concept (`docs/arcs/parts/crypto-primitives-K60.md:39-46`). No bank
  is built here. The concept is one primitive over the sponge, its shards are
  the rows below, and it has no refraction of its own.
- **Census:** a case-insensitive search of `lib/` and `prog/` for `balloon`,
  `argon`, `scrypt` and `memory-hard` finds one hit. It is a prose comment at
  `prog/prapanca/core/assemble.chiral:29` that names none of the four. No
  module exists.

| what exists | where | rung | reached by |
|---|---|---|---|
| the machine the derivation would run over: SHAKE256 over Keccak-p[1600, 24], rate 136 B | E206; `docs/elements/specs/E206-keccak-sponge-SPEC.md:30`; `docs/elements/catalog.md:655` "Not built"; `docs/elements/ledger.md:477` | DESIGNED. The SPEC is `status: blocked` (`:6`) | E216, E217 |
| the permutation under it | E205; `lib/crypto/keccak-p.chiral`, 61 lines, the constant generators alone (`:25-60`); `docs/definitions/status-ledger.md:227` | IMPLEMENTED, step 1 of 5 | E206 |
| the use label every sponge input opens with | E207; `docs/elements/catalog.md:656` | DESIGNED | E206 |
| the key-expansion job, one SHAKE256 call per edge at capacity 512, which is **not** this row | E216; `docs/elements/catalog.md:665` | DESIGNED | `ownership-and-trust/O14`, `key-custody/KC86` |
| the key-and-context index | E214; `docs/elements/catalog.md:663`; `docs/elements/ledger.md:485` | DESIGNED | every keyed module |
| the salt's source: a draw reachable from an off-path position | E215; `docs/elements/catalog.md:664` | DESIGNED | the challenge `r` |
| the salt: a fresh challenge `r` per bundle, every open resealed under a new one | `.planning/KEY-STALL-CONTENTS.md:76`, `:79` (B6, B9); `key-custody/KC31` (`docs/arcs/key-custody-arc.md:312`) | DESIGNED, a draft, row `open` | this row's consumer |
| the cost the consumer pays: *"a full derivation per bundle, so a person with many bundles pays that many times"* | `.planning/KEY-STALL-CONTENTS.md:82`; F49 at `.planning/KEY-STALL-AUDIT.md:77` | DESIGNED | `KC31` |
| salted and session-scoped, because a static passphrase reaching the same bundle every time leaves T2 unenforceable | `.planning/RUNG2-SECURITY-MODEL.md:112`. This is the agent tier, cited as support only | DESIGNED | the arc cell at `docs/arcs/crypto-primitives-arc.md:235` |
| the password's provenance: the source class `s-pwd` and the generator `otk-pwd`, *"`K34`'s derivation"* | `docs/arcs/parts/crypto-primitives-K55.md:237`, `:244` | designed, `status: blocked` (`:8`) on its carrier | `K60`, `KC31` |
| the cost per guess as a second line and *"no remedy"*. The remedy chosen is a factor of full entropy | `docs/arcs/parts/crypto-primitives-K60.md:132`, Shape B at `:154`, Q1 at `:222` | designed, `status: blocked` on `records/author-calls.md:710-711` | `KC31` |
| the reading offered for requirement 5: *"the memory-hard buffer is allocated once, before the loop, and is measured against the declared budget. The loop then writes into it in place (`M8`)"* | `docs/arcs/parts/crypto-primitives-K20.md:208` (Q6, DEFERRED to this row), carve-out at `:122-125` | designed, `status: blocked` on `records/author-calls.md:715` | this row |
| the in-place indexed write that reading needs | `memory-discipline/M8`, `docs/arcs/memory-discipline-arc.md:107` | `open`, `unminted` | `K20`, this row |
| the allocation instrument | `heap-allocated`, `lib/ports/process.port:36`, driven by `tools/bench/crypto-kernel.sh` | IMPLEMENTED | K20's probe |
| off-path, with a stated frequency, for install, boot and login | `docs/arcs/crypto-primitives-arc.md:154-161`; K33's design `docs/arcs/parts/crypto-primitives-K33.md:55`. A custody open at login is off-path (`:236`) | DESIGNED | `K33`'s `Pos` (`:99`) |
| the 4 KB floor | `records/author-calls.md:628`, ruled | ruled | requirement 5 (`docs/arcs/crypto-primitives-arc.md:139`) |
| one permutation and one keyed mode | `records/author-calls.md:639`, ruled. BLAKE2s closes to the machine's own hash at `:79` | ruled | every primitive here |
| the prior art, pinned | FD-113 (`records/findings.md:3974`), research `KG3`; pins `BALLOON`, `RFC9106`, `RFC7914`, `SP80063B4` in `.planning/sources/` | `OPEN` finding | this row |

**A refusal at load, measured.** On 2026-10-04 I ran a scratch `compile-main`
through `bin/chirality run`, outside the tree, with a def that takes
`(refine I64 (>= 64))` for the block count and `(refine I64 (>= 1))` for the
rounds.

- Called with the literals 128 and 3, it runs and exits 128, which is 384 mod
  256.
- Called with 32 blocks, or with 0 rounds, it fails `load: cannot prove
  refinement`, exit 1.
- Called with a run-time value, the same def fails with the same diagnostic.

So a declared cost that is a literal is refused at load below its floor. A cost
read at run time, such as one stored beside a bundle, reaches the def only
through a check that returns the refined value or a refusal.

**Prior art (FD-113).**

- **Balloon** is proven memory-hard in the random-oracle model for any hash,
  S·T ≥ n²/32 (`BALLOON:78`, with the equation at `:80`). The hash's state must
  be at least as large as its output (`:297-298`). The paper names the sponge
  case: a two-to-one compression function whose output is cut to the capacity
  (`:1675-1676`). Its access pattern is independent of the password (`:94`), and
  its whole algorithm is Fig. 1 (`:266-290`): expand, mix with δ = 3
  dependencies per block, extract.
- **Argon2.** Its compression function G is built on a BLAKE2b round with added
  multiplications (`RFC9106:443`, `:507`, `:547`). Its smallest legal memory is
  8 KiB (`:209`). Single-pass Argon2i is proven at S·T ≥ n²/1536, by the Balloon
  authors (`BALLOON:465`, `:468`).
- **scrypt** fixes Salsa20/8 inside (`RFC7914:181`) and PBKDF2-HMAC-SHA256
  outside (`:373`), and its memory access depends on the password
  (`BALLOON:678`).
- **What no pin gives:** no proof in an ideal-permutation model, and no
  published parameter set for Balloon over Keccak-p[1600] (FD-113 §5, items a
  and b). All three proofs are sequential, and the caveat on parallel attackers
  starts at `BALLOON:129`.
- **NIST.** The scheme takes *"a password, a salt, and a cost factor"*
  (`SP80063B4:953`). The salt is at least 32 bits, and the scheme and cost
  factor are stored with the hash (`:955`). A keyed extra iteration under a
  secret held apart from the hashes is recommended (`:957`). NIST names no
  memory-hard function and gives no memory figure (FD-113 §5d).
- **The 4 KB floor**, the session's reading in FD-113 §4 and not stated in any
  pin: no memory-hard function gives meaningful hardness at 4 KB, so on that
  target K34's refusal clause carries the weight.

## 3. The delta

Once §2 is subtracted, the salt, the position, the index, the provenance class
and the machine all have homes. Missing:

1. **The construction.** No module and no design hold a memory-hard function.
   E216 is the key-expansion job, one call per edge, and it costs a guess
   nothing. FD-113 leaves one candidate that keeps `:639`'s one machine.
2. **The declared cost.** No document states a memory cost, a time cost or
   their floor. No pin gives a parameter set for any memory-hard function over
   Keccak-p[1600] (FD-113 §5b). `SP80063B4:953-955` asks for a cost factor and
   names no figure.
3. **Requirement 5's reading for this row.** K20 offered one and left the call
   here (`docs/arcs/parts/crypto-primitives-K20.md:208`). The in-place write it
   leans on, `M8`, is `open`.
4. **The refusal.** Nothing refuses a target, or a stored cost, below the
   declared floor. The probe in §2 shows that a refined parameter refuses a
   literal at load, so the mechanism exists and the rule is what is missing.
5. **The floor collision.** Derived here from FD-113's 64 B block, which is the
   sponge's output cut to capacity 512: 64 blocks fill 4,096 B, which is the
   whole 4 KB floor before the 200 B state and the stack. A target at the floor
   cannot hold even a token buffer. FD-113 §4 reads that no memory-hard function
   gives meaningful hardness there. Whether that target loses the password
   factor or derives it elsewhere is ruled nowhere.

What this row cannot deliver: K60 rates the cost per guess as a second line and
*"no remedy"* (`docs/arcs/parts/crypto-primitives-K60.md:132`). A memory-hard
derivation only slows an offline oracle and does not remove it. The row is owed
because K60 keeps it on every guessable factor (`:213-214`), and not because it
closes the oracle.

**Verdict:** a real delta. It is one primitive (items 1, 2 and 4) with its
reading of requirement 5 (item 3). The floor collision (item 5) and the cost's
floor (item 2) go to the author.

## 4. The shapes

The tree does not settle the shape. `:639` rules out any shape that imports a
second machine, which leaves A and D, and between those two the choice is a
real one.

### Shape A: Balloon over SHAKE256, in one declared buffer
- **Form:** Fig. 1 of the paper (`BALLOON:266-290`) with `hash` read as E206's
  SHAKE256 at capacity 512 (`records/author-calls.md:670`), used two-to-one and
  read out to 64 B, the capacity (`BALLOON:1675-1676`). Each call opens with an
  E207 label. The salt is `KC31`'s challenge `r`. `s_cost` (blocks) and
  `t_cost` (rounds) are refined parameters with a declared floor, so a literal
  below it fails at load (§2's probe). A stored cost reaches the derivation only
  through a check that returns the refined value or a refusal. The buffer,
  `64 · s_cost` bytes, is allocated once before the mix and written in place,
  which is K20's offered reading (`docs/arcs/parts/crypto-primitives-K20.md:208`).
  The output is the factor answer `o_i`, under E214's index and `K55`'s
  `s-pwd` class.
- **Costs:** a hash call per expand step, and `1 + 2δ` calls per block per round
  in the mix, with δ = 3 (`BALLOON:268-288`). Derived here and not measured: 128
  B of input blocks plus an 8 B counter fill the 136 B rate, and the label and
  the padding spill into a second block. So each two-to-one call is two
  permutation calls. The resident cost is `64 · s_cost` B beside the 200 B
  state. The analysis it rests on is a random-oracle proof (`BALLOON:78`, `:294`).
  No pin holds a parameter set or third-party analysis at this instantiation
  (FD-113 §5b), and the parallel bound is the weaker one (`BALLOON:129`, `:665`).
- **Forbids:** any second primitive, which is wanted under `:639`. It also forbids
  a password-dependent access pattern (`BALLOON:94`), which is wanted for
  `native-protocol/N5`.

### Shape B: Argon2id as published
- **Form:** RFC 9106 unchanged, with its cost triple `(m, t, p)` declared.
- **Costs:** two rows for imported primitives: BLAKE2b as H and H'
  (`RFC9106:233`), and a modified BLAKE2b round with multiplications as G's
  permutation (`:507`, `:547`). `:79`'s closure of BLAKE2s does not reach
  either. The memory floor is 8 KiB (`:209`), twice the 4 KB floor. It does bring
  the published parameters (`:583`, `:587`) and the attack record (`:835-858`).
- **Forbids:** keeping one permutation. That breaks the ruling at
  `records/author-calls.md:639`, so this shape is out without a new ruling.

### Shape C: scrypt as published
- **Form:** RFC 7914, with `N`, `r` and `p` declared.
- **Costs:** Salsa20/8 (`RFC7914:181`), PBKDF2-HMAC-SHA256 and with it SHA-256
  (`:373`, `:379`), and memory access that depends on the password
  (`BALLOON:678`). The RFC warns against small memory (`RFC7914:780`).
- **Forbids:** the same as B, so it is out on the same ruling. It also leaves
  a cache-timing path that `N5` would have to name.

### Shape D: an iterated sponge with no memory cost
- **Form:** `t_cost` chained SHAKE256 calls over password and salt, in the shape
  of PBKDF2, with the time cost declared and no buffer.
- **Costs:** nothing against requirement 5. It fits the 4 KB floor.
- **Forbids:** memory hardness, which is the row's title. An attacker's cost per
  guess becomes time alone, cheapest on parallel hardware. It is a candidate
  only for the floor target of Q2, and never in place of A on a host.

## 5. The call

- **Chosen:** Shape A. Of the published memory-hard functions, it is the only one
  that keeps `records/author-calls.md:639`'s one permutation, and its paper names
  the sponge case (FD-113 §2). B and C each owe imported-primitive rows against
  that ruling. D gives up the row's whole property. Two numbers the shape needs
  are not derivable from any settled document. One is the cost floor on a host
  (Q1). The other is what a target at the 4 KB floor does instead (Q2). Both are
  the author's, so the row is `blocked`.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | What are the floor memory cost and floor time cost for a password factor on a host, `s_cost` blocks of 64 B and `t_cost` rounds, below which a declared cost is refused? | **NEEDS-AUTHOR** | No pin gives a parameter set for Balloon over Keccak-p[1600] (FD-113 §5b). `SP80063B4:953` asks for a cost factor *"as high as practical"* and names no figure. RFC 9106's two recommended settings are 2 GiB and 64 MiB (`RFC9106:583`, `:587`) and do not transfer to another function. The cost multiplies by the number of bundles a person opens (`.planning/KEY-STALL-CONTENTS.md:82`). **Recommended:** declare the floor per profile, with the canonical profile's floor at the largest buffer its declared hosts can hold during unlock, and refuse any lower declared cost. Leave the number open until a measured derivation time on a named host exists. |
| 2 | At the 4 KB floor, where no memory-hard function gives meaningful hardness (FD-113 §4, the session's reading), does a password factor (a) not exist on that target, (b) derive on a larger host and arrive as a full-length answer, or (c) run Shape D, time cost only, as a named limit? | **NEEDS-AUTHOR** | `records/author-calls.md:628` rules 4 KB the minimum, and the row's own refusal clause (`docs/arcs/crypto-primitives-arc.md:235`) covers a target that cannot pay. Which of the three replaces the derivation there is ruled nowhere. (b) moves the password to a second device, which is K60's Q2 territory (`records/author-calls.md:711`). **Recommended:** (a), refusal: the target states it holds no password factor, and the ceremony takes its factors from elsewhere. (c) only as a named limit that is never silent, as K60's Q1 frames it. |
| 3 | Which construction? | RESOLVED | Shape A, by `records/author-calls.md:639` (one permutation) read with FD-113 §2-3. The ruling decides it, so no author call is opened. A new ruling on `:639` reopens B. |
| 4 | Requirement 5's reading for this row: what is "no allocation in an inner loop"? | RESOLVED, with the in-place write DEFERRED(`memory-discipline/M8`) | Requirement 5 measures *"the resident cost ... against the declared budget"* (`docs/arcs/crypto-primitives-arc.md:139`). The one buffer is that resident cost, allocated before the loop. The mix writes into it in place, so the per-block allocation is zero. This is K20's offered reading (`docs/arcs/parts/crypto-primitives-K20.md:208`), taken. K20's own call on the built kernels (`records/author-calls.md:715`) is not answered here. Until `M8` lands, a gate row reads `heap-allocated` (`lib/ports/process.port:36`) around the mix and holds the delta to the buffer's size. |
| 5 | The salt | RESOLVED | `KC31`'s challenge `r`, fresh per bundle and per open (`.planning/KEY-STALL-CONTENTS.md:76`, `:79`), drawn through E215. It is at least 32 bits as `SP80063B4:955` requires. The cost is stored beside it, as `:955` recommends, under Q1's refusal. |
| 6 | Position | RESOLVED | Off-path, with frequency one per bundle per open. A custody open at login is off-path (`docs/arcs/crypto-primitives-arc.md:154-161`; `docs/arcs/parts/crypto-primitives-K33.md:236`). |
| 7 | The output's index and provenance | DEFERRED(E214; `crypto-primitives/K55`) | The derived key sits under E214's key-and-context index and E216's tree (requirements 6 and 8), and its source class is `s-pwd`, whose carrier is K55's open call (`docs/arcs/parts/crypto-primitives-K55.md:244`). |
| 8 | Does this derivation close the offline oracle at the check `c`? | DEFERRED(`crypto-primitives/K60`) | No. It slows the oracle and leaves it in place (`docs/arcs/parts/crypto-primitives-K60.md:132`). The remedy and its two author calls (`records/author-calls.md:710-711`) stay with K60 and are not answered here. |
| 9 | NIST's keyed extra iteration under a secret held apart (`SP80063B4:957`) | DEFERRED(`crypto-primitives/K60`) | That is K60's register-key candidate (Shape A there), not this row's construction. |
| 10 | Balloon's exposure to the Alwen-Blocki attacks, a proof in an ideal-permutation model, and known-answer vectors for this instance | research owed | FD-113 §5 (a), (b) and (c). No pin holds a known-answer vector for Balloon over SHAKE256 at capacity 512, so requirement 3's vectors are owed, or else the gate rests on the differential alone. This run opens no `KG` row: the arc file is outside its write surface. |
| 11 | The translation requirement 1 asks for | owed | `docs/translations/` holds no Balloon artifact. It is a `translate` run against the `BALLOON` pin, before implement. |

## 6. The mint packet

The packet is held: the row is `blocked` on Q1 and Q2. It can be executed once
they are ruled, with Q1's floor written into the catalog row's title.

- **Elements:** one. The construction, the declared cost and its refusal
  constrain each other: the refusal reads the declared floor, and the floor is
  priced in the construction's blocks. The in-place buffer is `M8`'s. The salt
  is `KC31`'s. The index is E214's.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/crypto-primitives-arc.md`, its header), so the mint takes the next
  free number tree-wide. That is E222 at this run, since
  `docs/elements/catalog.md:670` holds E221, the last.
- **Catalog row:**
  `| E<NN> | **The memory-hard derivation: a password factor's answer from the password and a fresh salt at a declared memory and time cost.** Balloon hashing (Fig. 1, δ = 3) over E206's SHAKE256 at capacity 512, used two-to-one and read out to 64 B, each call under an E207 label. The cost is two refined parameters, blocks and rounds, with a declared floor: a literal below it fails at load, and a stored cost passes a check that refuses it. One buffer of 64 B per block, allocated before the mix and written in place. The salt is the bundle's challenge. The output is an s-pwd key under E214's index. Off-path, once per bundle per open. A target that cannot hold the floor is refused. | primitive | Boneh, Corrigan-Gibbs, Schechter, Balloon hashing, ePrint 2016/027 (BALLOON:266-290, :1675-1676); NIST SP 800-63B-4 (SP80063B4:953-957); \`records/findings.md\` FD-113 | PAPER | FD-113: of Argon2, scrypt and Balloon, only Balloon is proven over a generic hash and names the sponge case, so it alone keeps records/author-calls.md:639's one permutation. The proof is random-oracle and sequential, and no parameter set at this instance is published | SH |`
- **Ledger row:**
  `| E<NN> | balloon | design | the memory-hard derivation: Balloon over SHAKE256, the refined cost pair and its floor, the one in-place buffer, the stored-cost check, and the floor-target refusal | E206, E207, E214, E215, M8 | SH |`
- **Size:** `unmeasured`. The estimate is one `lib/crypto/` module of about 80
  to 140 lines: Fig. 1 is 25 lines of pseudocode (`BALLOON:266-290`), plus the
  two-to-one framing, the cost check and the refusal. One gate fixture of
  similar size carries the refusal rows, the `heap-allocated` delta, the
  differential against a form written from Fig. 1, and mutants: δ changed, the
  counter dropped, the salt dropped from step 2b, and a read of a block in the
  output in place of the capacity. The basis is the pseudocode's line count and
  the E206 SPEC's shape. No probe beyond §2's refinement probe was run.
- **Related:** `crypto-primitives/K60`, `K55`, `K20`, `K33`, `K35` (E216), `K36`
  (E214), `K18` (E215), `K4` (E206), `K23` (E207); `memory-discipline/M8`;
  `key-custody/KC31`, `KC42`; `records/author-calls.md:628`, `:639`, `:670`,
  `:710-711`, `:715`; FD-113.

Every `E#` named here is already minted. Two things are owed and have no row:
the research in Q10, and the translation in Q11, which is a `translate` run and
needs no row. The session that carries this row opens the research as a `KG`
row.
