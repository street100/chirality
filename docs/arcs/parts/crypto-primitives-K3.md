---
row: crypto-primitives/K3
arc: crypto-primitives
title: translate the sponge: absorb, squeeze, padding, domain separation, and the keyed against unkeyed capacity bound ⚑ **WIDENED 2026-10-03 against `records/author-calls.md:639`.** The one keyed mode is the 12-round duplex as Keyak arranges it, so the translation carries the duplex beside the sponge, with the keyed capacity bound the duplex rests on. `K19` reads it before it is a module, requirement 1.
kind: law
origin: new
req: 1
status: draft
updated: 2026-10-03
---

# crypto-primitives/K3: translate the sponge: absorb, squeeze, padding, domain separation, and the keyed against unkeyed capacity bound ⚑ **WIDENED 2026-10-03 against `records/author-calls.md:639`.** The one keyed mode is the 12-round duplex as Keyak arranges it, so the translation carries the duplex beside the sponge, with the keyed capacity bound the duplex rests on. `K19` reads it before it is a module, requirement 1.

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** the sponge and the 12-round keyed duplex, each as published,
  are rendered into the translation tier's nine sections with every quote
  resolving into a pinned source, so that `crypto-primitives/K4`, `K50` and
  `K19` build against written objects. The keyed capacity bound stands beside
  the unkeyed claim, each with its preconditions.
- **Serves:** requirement 1 of [[arcs/crypto-primitives-arc]], "**Every
  primitive here is a translation before it is a module.** Its artifact sits in
  `docs/translations/`, `tools/xlat/xlat.sh check` exits 0 on it, and
  `pipeline-audit` at TRANSLATE level passes" (`docs/arcs/crypto-primitives-arc.md:98-101`).
  It supplies three premises beside it: the capacity precondition requirement 2's
  refusal reads (`:102-106`), the key and context a keyed output is indexed by
  under requirement 8, and the four placements requirement 9 asks of a keyed
  mode (`:1150-1195`).
- **Goal:** [[goals/own-web]], condition 4.

The roster cell at `docs/arcs/crypto-primitives-arc.md:204` fixes the group
`translation`, `kind: law`, `origin: new` and `req` 1.

The arc's dispatch note at `docs/arcs/crypto-primitives-arc.md:373-380` routes
translation rows, `K3` among them, into `translate`, and warns that a design run
on one "would produce a design for an object nobody has read". Half of that
objection is discharged for this row. [[records/findings]] FD-61
(`records/findings.md:1884`) read the sponge's bound, the full-state keyed
duplex's bound and the indifferentiability proof against their pins, and its
element line at `:1960` names this row as the one to translate them. FD-54
read the keyed margin (`records/findings.md:1423`, `:1428`). The other half
stands: no finding has read Keyak's own specification, and no pin holds it
(§2). This design scopes both halves and names the research the unread half
owes. ⚑ Audit 2026-10-03: [[records/findings]] FD-86 (`records/findings.md:3444`) has since read Keyak v2 and pinned it with its one published vector, so no half stands unread.

## 2. What the tree holds

Measured 2026-10-03 against the working tree at `a51f04a`. ⚑ Audit 2026-10-03: re-measured at `2d96200`. FD-86's eight pins landed between, and each paragraph they move carries its own ⚑.

**Bank: none names this concept, and none is owed for it.** The sponge and the
duplex are published external objects, and `docs/translations/README.md:18`
states the tier that holds one: "A translation sits **upstream of a roster
row**." The carriers this row reports on have banks: [[banks/erasure]] for an
erased key or context index, [[banks/memory]] for the resident state against
the floor, and [[banks/capability]] for custody of key material, whose one
built form is the opaque porttype at `lib/capability/secret.chiral:21`.

### The permutation's translation, and what it hands this row

| what exists | where | rung | reached by |
|---|---|---|---|
| Keccak-p[1600, nr], `status: current` | `docs/translations/keccak-p.md:5` | IMPLEMENTED, TRANSLATE audit PASS at `20389fc` | check AL |
| its deferral of `KECCAKREF`'s two sponge duties and of `RFC9861`'s seven binding lines to the row that translates a mode | `docs/translations/keccak-p.md:59-69`, `:174-182` | stated | this row |
| the push it hands the mode rows: tying a round count to its use | `docs/translations/keccak-p.md:344-348` | stated | `K4`, `K19` |
| its limit for a Keyak vector, owed to `K24` | `docs/translations/keccak-p.md:360` | stated | `K24` |
| the gather manifest form, seven slots, all run | `.planning/sources/keccak-p.gather` | IMPLEMENTED | `xlat bundle` |
| gate check 10, the 12-round member, whose *Owed* line names the duplex vector | `docs/arcs/crypto-primitives-arc.md:1072-1078` | DESIGNED | `K24`, `K2` |

### The pins, and what each holds for this row

`tools/xlat/xlat.sh sources` lists them. Every one below except `RFC9861` and
`KECCAKCRYPT` is `transcribed`.

| pin | holds | lines read |
|---|---|---|
| `FIPS202` | the sponge, its padding, Keccak[c], the SHA-3 and SHAKE suffixes, the strength table | `:27-33` |
| `KECCAKREF` | the sponge's algorithm, the root state, the flat sponge claim | `:215-262` |
| `SPONGEFUNCS` | the duplex construction, domain separation, keying, state precomputation, SpongeWrap, key wrapping, keyed generic attacks, the duplexing-sponge lemma | `:20-60`, `:391-445`, `:566-612`, `:858-925`, `:982-990`, `:1914-1990`, `:2637` |
| `FSKDUPLEX` | the full-state keyed duplex, its bound, Keyak's parameters in a third-party table | `:60-110`, `:170-262`, `:348-435`, `:1828` |
| `SPONGEINDIFF` | the sponge's indifferentiability proof, read by FD-61 | head only |
| `AUSP800185` | SP 800-185, cSHAKE and KMAC, a published keyed sponge at 24 rounds | head only |
| `DUPLEXGENATK` | a generic attack on duplex-based AEAD below the birthday bound's known tightness | head only |
| `FARFLRDUPLEX` | leakage resilience of the duplex | head only |
| `KECCAKCRYPT`, `KECCAKTRAILS`, `RFC9861` | the keyed attack record, the 12-round trail bound, TurboSHAKE | as `docs/translations/keccak-p.md` quotes them |

The sponge is defined over the permutation by FIPS202:29 "KECCAK[c] = SPONGE[KECCAK-p[1600, 24], pad10*1, 1600 c]." with the subtraction lost in transcription.
Its rate is bounded by FIPS202:27 "The rate r is a positive integer that is strictly less than the width b."
Its output prefix is fixed by FIPS202:28 "Note that the input d determines the number of bits that Algorithm 8 returns, but it does not affect their values."
The duplex differs in one respect, SPONGEFUNCS:394 "Unlike a sponge function that is stateless in between calls, the" duplex object keeps its state, and SPONGEFUNCS:2637 "The duplexing-sponge lemma states that the output of a duplexing call is the output of a" sponge.
The keyed duplex initialises from the key, FSKDUPLEX:419 "s←f(K[δ]||iv)", under FSKDUPLEX:408 "Require: r<b , k≤b".
Its authors prefer it for keyed use, FSKDUPLEX:106 "duplex is preferred as basic building block over the sponge."

**Keyak's own specification has no pin.** ⚑ Audit 2026-10-03: pinned since as `KEYAKV2`, with `KEYAKPAGE` beside it, FD-86; this paragraph is the state at `a51f04a`. `xlat sources` filtered on `keyak`,
`duplex`, `sponge`, `cshake` and `sp800` returns ten IDs, and none of them is
Keyak's. The pins name it from outside: FSKDUPLEX:95 "Motorist mode of the CAESAR submission Keyak [16]." with the reference at FSKDUPLEX:1828 "submission: Keyak v2, document version 2.2 (September 2016)".
Keyak's parameters at this width are pinned only through that third-party table,
FSKDUPLEX:230 "Lake 1600 256 1344 255 (3) 267 −a", read under its header as
`b`, `c`, `r` and the nonce-respecting strength.

**No pin holds SHA-3 or SHAKE known-answer values.** ⚑ Audit 2026-10-03: pinned since as `KATSHA3256`, `KATSHA3512`, `KATSHAKE128` and `KATSHAKE256`, FD-86; this paragraph is the state at `a51f04a`. The four candidates were
read by `grep`: `HXGOSHA3` and `HXXKCP` are permutation sources with no
`SHAKE256` line; `SHA3AVR` is a README that names a test file it does not carry,
`SHA3AVR:27`; and `SHA3JASMIN` is a paper that names SHAKE256 and prints no
vector. The vectors gate check
10 cites run the 12-round member inside TurboSHAKE, a sponge this tree builds
at no count in use.

**Obligation scans.** `xlat obligations` reads 0 binding and 0 weaker lines in
`SPONGEFUNCS`, `FSKDUPLEX`, `AUSP800185` and `SPONGEINDIFF`, each a
transcription, so an upper-case keyword absent there may sit in the source.
Lower-case duties exist by hand: SPONGEFUNCS:422 "shall be short" binds the duplex's input to one padded block, and `SPONGEFUNCS:1010` binds a PRG mode this tree builds nowhere. ⚑ Audit 2026-10-03: `xlat obligations` reads 0 binding and 0 weaker lines in `KEYAKV2`, a transcription, and in `KEYAKPAGE`. By hand, KEYAKV2:173 "must be secret and (globally)" binds the key and nonce Motorist starts from, the first lower-case duty `keyak` owes a disposition.

### The built precedent for a keyed open

| what exists | where | rung | reached by |
|---|---|---|---|
| seal: ciphertext, then a 16-byte tag appended | `lib/crypto/poly1305.chiral:212-216` | GATED, UNPROVEN ⚑ Audit 2026-10-03: was ENFORCED. Row G4 runs, and phase 31's two mutants are asserted against G1, G2 and G3 alone (`tools/test/crypto.sh:26-53`) | phase 31 |
| open's result as a closed sum, a bad tag a value the caller cases on | `lib/crypto/poly1305.chiral:218-219` | GATED, UNPROVEN ⚑ Audit 2026-10-03: was ENFORCED. Row G6 runs, and no mutant reaches it | phase 31 |
| the tag compare, sixteen byte pairs folded into one test | `lib/crypto/poly1305.chiral:221-230` | GATED, UNPROVEN ⚑ Audit 2026-10-03: was ENFORCED. G6 flips byte 0 alone, and no mutant touches `te-fold` | `aead-open` |
| open: decrypts only on a matching tag | `lib/crypto/poly1305.chiral:232-245` | GATED, UNPROVEN ⚑ Audit 2026-10-03: was ENFORCED. Rows G5 and G6 run, and no mutant reaches the branch | phase 31 |
| the erased index idiom, a quantity-0 index beside a runtime witness | `lib/memory/mem-region.chiral:23-24` | SEEDED ⚑ Audit 2026-10-03: was ENFORCED. `docs/definitions/status-ledger.md:225` finds the file with no importer | none; `region-open` at `:27` is its constructor |

### The arc's state for the carriers

| what exists | where | rung |
|---|---|---|
| requirement 2's refusal for "a state that cannot hold its capacity" | `docs/arcs/crypto-primitives-arc.md:102-106` | stated |
| the revisit of requirement 2 for the row that carries that refusal, owed | `records/crypto-primitives.md:146` | owed |
| requirement 9's four placements, and the carriers it rests on, none built | `docs/arcs/crypto-primitives-arc.md:1150-1195`, `:1186-1189` | stated |
| whether the sponge state is linear, `C12` | `.planning/CRYPTO-MODEL.md:518` | open, `K4` and `K19` |

### What is absent

No file under `lib/`, `prog/` or `tools/test/` names a sponge, a duplex, Keccak
or Keyak (`grep -rli`, 0 files, 2026-10-03). `docs/translations/` holds the AEAD,
`keccak-p.md` and the README.

## 3. The delta

Six things, two of them pins the gather has to fetch. ⚑ Audit 2026-10-03: both pin items are fetched, FD-86, so items 1 and 2 are no longer delta.

**1. Two pins for the keyed half, both owed.** The construction slot needs
Keyak's specification, which §2 finds cited and unpinned. The vectors slot needs
Keyak's published known-answer values, which gate check 10 already owes
(`docs/arcs/crypto-primitives-arc.md:1078`). Until both land, a translation of
the keyed half rests on the full-state keyed duplex and SpongeWrap, which are
pinned, and on a table naming Keyak's parameters, and it renders Keyak's own
layering of key, nonce, associated data, plaintext and tag from nothing. ⚑ Audit 2026-10-03: pinned at FD-86. `KEYAKV2` holds the construction. `KEYAKLAKEKAT` holds the one published Lake Keyak vector, one input with no intermediate duplex states, which FD-86 names as the vector `:1078` owes. `KEYAKUNIT` gives two global tags over a session file no pin holds.

**2. One pin for the unkeyed half, owed.** A vectors slot holding SHA-3 or SHAKE
values at 24 rounds. The construction, properties, limits and known-gaps slots
are pinned today. ⚑ Audit 2026-10-03: pinned at FD-86 as `KATSHA3256`, `KATSHA3512`, `KATSHAKE128` and `KATSHAKE256`. Each SHAKE entry reads 512 bytes, so SHAKE256 at the commitment's 512-bit output has an answer at every message length from 0 to 2047 bits.

**3. The artifacts and their manifests.** None exists.

**4. Five scoping decisions**, which a `translate` run would otherwise take
silently: how many artifacts; the parameters each use runs at; which published
arrangement the duplex follows; which of the deferred obligations each artifact
takes; and where requirement 2's capacity precondition is rendered. §5 takes
each.

**5. Requirement 9's placements for a keyed mode.** The permutation's were
stated at `docs/arcs/parts/crypto-primitives-K1.md:311-318` and hold no key,
context, secrecy or witness. A keyed mode holds all four.

**6. A drift, found and left to its row.** `K50`'s cell at
`docs/arcs/crypto-primitives-arc.md:848` names SHA3-512 as the published instance
at the commitment's level. FIPS202:29 "SHA3-512(M) = KECCAK[1024] (M || 01, 512)" gives it a capacity of 1024.
The capacity `records/author-calls.md:667` and `:78` carry for the commitment is
512, which is FIPS202:30 "SHAKE256(M, d) = KECCAK[512] (M || 1111, d)" at a 512-bit output. ⚑ Audit 2026-10-03: closed. `records/author-calls.md:670` rules 512, and `K50`'s cell carries the correction at its end, SHA3-512 set aside.

**Verdict:** a real delta. Nothing renders either object, two pins are owed
before the keyed half can be translated, and one parameter waits on the author. ⚑ Audit 2026-10-03: both spent. The pins landed at FD-86 and the parameter is ruled at `records/author-calls.md:670`. The delta left is item 3, the two artifacts and their manifests, with items 4 and 5 made in §5.

## 4. The shapes

The axis is how many published objects the row's words name. FIPS 202 publishes
the sponge as Keccak[c]; SPONGEFUNCS publishes the sponge and the duplex
together; FSKDUPLEX publishes the keyed duplex and its bound; Keyak publishes
the arrangement `records/author-calls.md:639` adopts.

### Shape A: one artifact, sponge and keyed duplex together
- **Form:** one file and one manifest. §2 states the sponge, then the duplex
  as its stateful form under the duplexing-sponge lemma, then the keyed
  duplex. §7 carries the keyed bound beside the flat claim in one table.
- **Costs:** two vector sets and two consumers at two round counts in one
  §6, so the invariant core names two byte-identical surfaces. The file cannot
  reach `current` until Keyak's pins land (⚑ Audit 2026-10-03: landed, FD-86, so this cost is spent), so the unkeyed half, which `K4` and
  `K50` read, waits on research it does not need.
- **Forbids:** an audit of the unkeyed half alone.

### Shape B: two artifacts, the sponge and Keyak
- **Form:** `docs/translations/keccak-sponge.md`, the object Keccak[c] over
  Keccak-p[1600, 24], with the sponge keyed by its input as the key
  derivation's form; and `docs/translations/keyak.md`, the duplex as Keyak
  arranges it over Keccak-p[1600, 12], carrying the duplex construction, the
  full-state keyed duplex and its bound. Each has its own manifest.
- **Costs:** two manifests, two `translate` runs, two TRANSLATE audits. The
  keyed-against-unkeyed comparison the row names sits in `keyak.md`'s §2 and
  §7 and cites the sponge artifact's claim across files.
- **Forbids:** one table holding both bounds with their preconditions side by
  side in one file.

### Shape C: three artifacts, splitting the duplex construction from Keyak
- **Form:** Shape B with the unkeyed duplex of SPONGEFUNCS §2.3 and SpongeWrap
  in a third file.
- **Costs:** a third audit for an object no row builds. Keyak is the only
  consumer of the duplex construction under `:639`.
- **Forbids:** nothing a row needs.

## 5. The call

- **Chosen:** **Shape B**, two artifacts from this one row.

Three reasons, the first carrying the weight. The tier's first rule is
`docs/translations/README.md:11`, "One file per published external object", and
the `translate` skill turns one object into one artifact. Keccak[c] and Keyak are
two publications with two vector sets, two consumers and two round counts.
Second, the unkeyed half is pinned today and the keyed half is not, so Shape B
lets `keccak-sponge` translate now while `keyak` waits on its gather (⚑ Audit 2026-10-03: spent, both gathers are pinned at FD-86, and the first reason carries the call). Third, the
comparison the row asks for survives the split, since the keyed bound is stated
against the flat claim and a citation reaches across files. The roster cell's
singular "the translation" is the session's widening of 2026-10-03 and quotes no
author on artifact count; `:639` says nothing on it.

### The parameters in use

| use | object | nr | c | rate | traced to |
|---|---|---|---|---|---|
| sealing, tags, keystream, key wraps | `keyak` | 12 | 256 | 1344 bits, 168 B | the count and the mode, `records/author-calls.md:639`. The capacity is Lake Keyak's published parameter, FSKDUPLEX:230, adopted unchanged under `:621`, and `:78`'s cost text works at 168 B a call. No ruling states 256 in words. ⚑ Audit 2026-10-03: KEYAKV2:987 "For all ﬁve instances, we have nr = 12, c = 256 and τ = 128." confirms the parameter at its source. The 256 stays the session's reading matching a published parameter, standing for the author's veto (`records/author-calls.md:670`) |
| the collision commitment | `keccak-sponge` | 24 | 512, ⚑ ruled 2026-10-03 (`records/author-calls.md:670`) | 1088 bits, 136 B | the count, `:639`. The 64 bytes and 256-bit collision resistance, `:638`. The capacity is the session's arithmetic at `:667` and `:78`. Question 2. ⚑ Audit 2026-10-03: the capacity is now the author's, `records/author-calls.md:670`, and question 2 is ruled |
| key derivation | `keccak-sponge`, the sponge keyed by its input | 24 | `K4`'s | | the count, `:639`; the module, `K4`'s cell at `docs/arcs/crypto-primitives-arc.md:205` |

The keyed bound holds at that capacity only under its preconditions. FSKDUPLEX's
strength column applies to FSKDUPLEX:232 "respect the nonce requirement and do not release unveriﬁed plain-" text, and its case for a middle range of data carries a width floor, FSKDUPLEX:215 "This bound is valid for permutation widths of 200 and above."
The data a key may see is bounded by FSKDUPLEX:249 "By taking c>k + log2 Mmax with Mmax some upper bound on the" data an adversary obtains.
The unkeyed claim is KECCAKREF:257 "shall be smaller than or equal to that for a random" oracle plus a term in `N` and `c`, and SPONGEFUNCS:1981 "expected data complexity of this is2c/2 blocks." for an inner collision in a keyed sponge.

### The arrangement the duplex follows

Keyak's, as `records/author-calls.md:639` rules, with its text unpinned when this was written (⚑ Audit 2026-10-03: pinned since, FD-86). What
`keyak.md` can quote today: the duplex construction (SPONGEFUNCS:394), the
lemma that makes it a sponge (SPONGEFUNCS:2637), the full-state keyed duplex and
its initialisation (FSKDUPLEX:419), SpongeWrap's open, SPONGEFUNCS:905 "Interface: B = W.unwrap(A, C, T) with A, C ∈Z∗" which ends in SPONGEFUNCS:925 "return Error" on a mismatched tag, and Keyak's parameters at FSKDUPLEX:230.
What it cannot: Motorist's own layering, its key, nonce and tag lengths, which
of its instances this tree carries beyond the one FSKDUPLEX tabulates at
`b = 1600`, and its vectors. Those are the construction and vectors slots of
`.planning/sources/keyak.gather`, and two `research` runs owe them before the
`translate` run for `keyak`. ⚑ Audit 2026-10-03: pinned at FD-86, so `keyak.md` can quote all of it. KEYAKV2:276 "We specify Motorist in three layers" carries the layering, KEYAKV2:987 the instances' shared parameters, KEYAKV2:1017 "with a minimum of 128 bits for the targeted security" the key, and `KEYAKLAKEKAT` the vector. Lake Keyak, one piston at `b = 1600`, KEYAKV2:996 "is the primary recommendation"; Sea, Ocean and Lunar Keyak run 2, 4 and 8 pistons at the same width (FD-86).

### The deferred obligations, disposed

`docs/translations/keccak-p.md` deferred these to this row. Each lands in one
artifact or passes on.

| obligation | disposition | reason |
|---|---|---|
| `RFC9861:178`, the RFC 2119 boilerplate | neither artifact | it defines keywords and binds nothing |
| RFC9861:259 "not support a domain separation byte, D MUST be the" | passes, unreachable | it binds TurboSHAKE's default byte, and no use runs a 12-round sponge (`:639`). The tree's domain bytes are `K23`'s |
| RFC9861:270 "output MUST be the same as if the function was called with M equal to" | `keccak-sponge`, as the reference shape in §3 | it binds TurboSHAKE's incremental input. The same equivalence is a law of Keccak[c]'s own absorb, which §7 states from the published algorithm |
| RFC9861:275 "in the requested order, it MUST be the same as if the function was" | `keccak-sponge`, as RFC9861:270 | the incremental output law, which FIPS202:28 states for the sponge directly |
| RFC9861:369 "that does not support a customization string parameter, C MUST be the" | passes, unreachable | it binds KangarooTwelve, a tree hash this tree adopts nowhere. `K6` reads it if its tree mode takes that form |
| RFC9861:994 "security strength, L, the chosen output length, MUST be large enough" | `keccak-sponge` §2, with the per-site length passed to `K27` | the generic floor is FIPS202:33 "A random function whose output length is d bits cannot provide more than d/2 bits of security against collision attacks" |
| RFC9861:1005 "achieve 256-bit security strength, L, the chosen output length, MUST" | as RFC9861:994 | the 256-bit form of the same floor |
| KECCAKREF:223 "shall never be considered as an input." | `keccak-sponge` §2 and §4; `keyak` states its keyed counterpart | the unkeyed state starts at zero and is never input. The keyed state starts from the key (FSKDUPLEX:419), so the duty there is that the key never leaves as output |
| `KECCAKREF:257`, the flat sponge claim | `keccak-sponge` §2 and §9; `keyak` cites it as the unkeyed comparison | a claim bounds an attacker's success, and no carrier reaches it |
| `FIPS202:5`, `FIPS202:6`, the federal duties | both artifacts' §9, outside this tree's scope as written | they bind federal agencies and exporters. FIPS202:5 names the 24-round modes, and Keyak is a CAESAR submission. ⚑ Audit 2026-10-03: `docs/translations/keccak-p.md` carried these four in its own §9 (`:65`, `:354-355`) and deferred none of them. They recur in `keccak-sponge` because `FIPS202` is its construction pin; `keyak`'s construction pin is `KEYAKV2`, and its §9 cites keccak-p's rows for the permutation it runs |
| SPONGEFUNCS:422 "shall be short" | `keyak` §2 and §4 | the duplex input pads into one block |

### Requirement 2's capacity refusal

**This translation is where its precondition is rendered.** The permutation
takes no capacity (`docs/translations/keccak-p.md:73`), and the capacity is a
parameter of the sponge (FIPS202:27) and of the keyed duplex (FSKDUPLEX:408).
`keccak-sponge` states `0 < c < 1600` and the unkeyed floor from the flat
claim; `keyak` states the keyed floor from FSKDUPLEX:249. Each §4 names the
carrier and each §5 lists the refusal as owed by its module, `K4` or `K19`,
whose gate rows show it. At one width with the capacities above, a state too
small for its capacity never arises; the refusal that bites is a capacity
below its use's floor, a commitment at 256 among them. Requirement 2's text
still places the refusal on the permutation, and moving it is the revisit
`records/crypto-primitives.md:146` names, outside this run.

### Requirement 9's four placements

Five carriers below are unbuilt: the `Bits n` family
(`records/author-calls.md:626`), the secrecy label on it (`:626`, expansion 4),
the grade carrier (queue row GS2), the key-and-context index (`K36`,
`docs/arcs/crypto-primitives-arc.md:237`), and a tag length carried in a type
(`:637`, `K27` at `:228`). A placement resting on one is owed.

| placement | `keyak`, the keyed duplex | `keccak-sponge` |
|---|---|---|
| type indices | the round count, 12. The key and the context as erased terms (`K36`, unbuilt). A use label among sealing, tags, keystream and key wraps (`:639`; its encoding `K23`). The tag length, 8 or 16 bytes (`:637`, unbuilt). The nonce is a value under `K30`'s discipline, and no peer or channel index enters the published object | the round count, 24. The capacity per use. A use label separating commitment, hash and key derivation (`K23`). The output length (`K27`). On a derived key, its key and context (`K36`, unbuilt) |
| grades in and out | key, state, plaintext and keystream carry the secrecy label in; ciphertext and tag carry it out lowered, so the seal is where a secret's label drops and the grade carrier must admit that (GS2, unbuilt). An opened plaintext carries the rung of the tag check that released it (`records/author-calls.md:616`). A key's data budget is the bound's data term, FSKDUPLEX:249. The precomputed keyed state is key material (`K44`) | commitment and hash: public in, public out. Key derivation: the label in on the key and out on the derived key |
| witness | a verified tag, and the opened plaintext is constructible only with it. SpongeWrap computes the plaintext before the compare (SPONGEFUNCS:905 to :925), so the witness gates release where the built open gates decryption (`lib/crypto/poly1305.chiral:232-245`). The closed sum at `lib/crypto/poly1305.chiral:218-219` is the precedent shape. ⚑ Audit 2026-10-03: Keyak's own text now carries the release rule, its nominal case being the one that KEYAKV2:1070 "only releases decrypted ciphertext upon unwrapping" with a valid tag, so `keyak.md` places the witness on Motorist's unwrap with SpongeWrap beside it | none. The sponge makes no check, and comparing a recomputed commitment is `K50`'s |
| effects | none in the published object beyond its own state, which persists between calls (SPONGEFUNCS:394), so the state threads as a value, linear if `C12` rules so (`.planning/CRYPTO-MODEL.md:518`). A random nonce is a draw under `K18`; a counter nonce is state under `K30` | none. The sponge is stateless between calls (SPONGEFUNCS:394) |

**The tag compare is the first place the constant-time judgment bites in a
keyed mode.** Where that judgment lives is `records/author-calls.md:660`,
`unreviewed`. The built compare folds every byte pair before one test
(`lib/crypto/poly1305.chiral:221-230`), and SpongeWrap's open holds the
plaintext through the compare. This design settles nothing on either.

### Rows this design leaves room for

| row | where | what the translations hand it | what stays its own |
|---|---|---|---|
| `K4`, the sponge module | `docs/arcs/crypto-primitives-arc.md:205` | Keccak[c], the keyed sponge, the flat claim, the capacity precondition | the key derivation's capacity, the module, its gate row for the refusal |
| `K19`, the 12-round duplex module | `:220` | the keyed duplex, its bound and preconditions, the witness placement | the module, batching, release of unverified plaintext against the bound's `Ω` term |
| `K30`, the nonce discipline | `:231` | the nonce precondition, FSKDUPLEX:232, and the global-nonce option at FSKDUPLEX:244 "requiring iv to be a global nonce" | the counter, where it lives, what a repeat costs |
| `K36`, the key-and-context index | `:237` | the key and context a keyed output depends on | the carrier |
| `K23`, the domain separator | `:224` | SPONGEFUNCS:584 "FNS[ns](data) , F(UTF8(ns)||08||encodens(data))," and FIPS 202's suffixes as published | the encoding of the prefix. ⚑ 2026-10-03: was "and whether the published suffix stays". Each use keeps its published suffix and `K23` separates by a prefix inside the message, `records/author-calls.md:673` |
| `K28`, the `alg` field | `:229` | one construction per carrier, as the two artifacts name them | the closed sum |
| `K44`, the keyed snapshot | `:700` | SPONGEFUNCS:605 "one can start directly from the stored state value, saving a call tof" | the snapshot's custody and index |
| `K50`, the commitment | `:848` | Keccak[c] at the capacity question 2 settles, ⚑ Audit 2026-10-03: 512, `records/author-calls.md:670` | the type, the record, the witnesses |
| `K24`, the vector tier | `:225` | which vectors each artifact's §6 pins | declaring them as data |
| `K27`, output and tag length | `:228` | the generic floors | the length per site |

### Dispositions

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | One artifact or two | RESOLVED | Shape B, on `docs/translations/README.md:11` and the three reasons above |
| 2 | **The commitment's capacity: 512 or 1024** | ⚑ **RESOLVED** 2026-10-03, having been NEEDS-AUTHOR: 512, `records/author-calls.md:670` | Put below. `:638` fixes 64 bytes and 256-bit collision resistance and fixes no capacity; `:667`'s 512 is session arithmetic; `K50`'s cell names SHA3-512, whose capacity is 1024 (§3 item 6) |
| 3 | The keyed capacity | RESOLVED | 256, Lake Keyak's published parameter (FSKDUPLEX:230), adopted unchanged under `:639` and `:621`. Any other value is an arrangement owing its own evidence (`:621`). ⚑ Audit 2026-10-03: KEYAKV2:987 confirms c = 256 for every named instance. The 256 is the session's reading of `:639` against that parameter, standing for the author's veto at `records/author-calls.md:670`; no ruling states it in words |
| 4 | The key derivation's construction | RESOLVED | the sponge keyed by its input (SPONGEFUNCS:598), since `:639` runs key derivation at 24 rounds and `K4`'s cell keeps it in the sponge module. Its capacity is DEFERRED to `K4` |
| 5 | Which arrangement the duplex follows | RESOLVED, text owed | Keyak's, `:639`. Its specification and vectors are unpinned, and two `research` runs owe them before `keyak` is translated. ⚑ Audit 2026-10-03: the text is pinned, `KEYAKV2`, `KEYAKLAKEKAT` and `KEYAKUNIT` at FD-86, and nothing is owed before `keyak` translates. Keyak's standing since XKCP removed it on 2023-09-13 is unresearched (FD-86) |
| 6 | Whether each use keeps FIPS 202's published suffix | ⚑ **RESOLVED** 2026-10-03, having been DEFERRED to `K23`: yes, `records/author-calls.md:673` | The commitment is exactly SHAKE256 read out to 64 bytes, suffix included, and a use label rides inside the message as a prefix (SPONGEFUNCS:584). So the published vectors pin the bytes each use ships, and `keccak-sponge` §6 says so since CP-18. `K23` keeps the prefix's encoding (`docs/arcs/parts/crypto-primitives-K23.md:254`) |
| 7 | Where requirement 2's capacity precondition is rendered | RESOLVED | here, in both artifacts; the gate rows are `K4`'s and `K19`'s; the arc text's move is the revisit at `records/crypto-primitives.md:146` |
| 8 | The tag compare's timing | open at `records/author-calls.md:660` | settled nowhere here |
| 9 | Whether `:637`'s 8-byte tag is Keyak's tag truncated | DEFERRED, `K27` | answerable once Keyak's tag length is pinned; a truncation is an arrangement owing evidence under `:621`. ⚑ Audit 2026-10-03: pinned. Keyak's instances KEYAKV2:1015 "produce a 128-bit MAC, which can be truncated by the user if" desired, and the security claim is stated in the tag's length, KEYAKV2:1048 "is the tag size", so a truncation sits inside the published claim and owes no evidence of its own. Whether `:637`'s 8 bytes is that truncation stays `K27`'s |
| 10 | Does a translation row mint an element | RESOLVED | no, per `docs/arcs/parts/crypto-primitives-K1.md:243` |

**Question 2, for the author.** Should the 64-byte collision commitment run at a
capacity of 512, as SHAKE256 at a 512-bit output, or at 1024, as SHA3-512? At
512 the collision and preimage strengths are both 256 bits,
FIPS202:33 "up to the security strength of 128 bits for SHAKE128, and 256 bits for SHAKE256.", and a call absorbs 136 B.
At 1024 preimage resistance rises to 512 bits, which no ruling asks for, and a
call absorbs 72 B, FIPS202:31 "Block Size (bytes) 144 136 104 72", nearly half the
throughput. **Recommended: 512.** `:638` sizes the commitment by collision alone
and `:639` asks for small. Either answer leaves `K50`'s cell to be brought into
line by its own design. Only the `keccak-sponge` artifact waits on this; `keyak`
does not. ⚑ Audit 2026-10-03: ruled (a), 512, `records/author-calls.md:670`, and `K50`'s cell carries the correction (`docs/arcs/crypto-primitives-arc.md:848`). Nothing waits on it.

The frontmatter reads `blocked` on question 2. The orchestrator owes its row in
[[records/author-calls]]. ⚑ Audit 2026-10-03: spent. The row is `records/author-calls.md:670`, ruled, and the frontmatter reads `draft`.

## 6. The mint packet

- **Elements: none.** Its products are `docs/translations/keccak-sponge.md` and
  `docs/translations/keyak.md`, and each is complete when `tools/xlat/xlat.sh
  check` exits 0 on it and a TRANSLATE-level `pipeline-audit` passes,
  requirement 1's observable. The modules are `K4` and `K19`, both `unminted`.
- **Band:** `UNASSIGNED`, per `docs/arcs/crypto-primitives-arc.md:14-16`.
- **Catalog row:** none. A translation is a document, and the catalog holds
  implementations.
- **Ledger row:** none, for the same reason.
- **The gather manifests**, in the tab-separated form of
  `.planning/sources/keccak-p.gather`:

  `.planning/sources/keccak-sponge.gather`

  | slot | source | state | note |
  |---|---|---|---|
  | `construction` | `FIPS202` | run | the sponge, pad10*1, Keccak[c], the suffixes; transcribed, minus signs lost |
  | `properties` | `SPONGEFUNCS` | run | domain separation, keying, precomputation, the generic attacks of chapter 5; transcribed |
  | `limits` | `KECCAKREF` | run | the flat sponge claim at §1.5; `SPONGEINDIFF` beside it for the proof |
  | `known-gaps` | `KECCAKCRYPT` | run | the unkeyed attack record on Keccak-f[1600] |
  | `vectors` | `KATSHAKE256` | run | the Keccak team's SHAKE256 known answers, raw, every message length from 0 to 2047 bits with 512 bytes squeezed, so the commitment's 512-bit output is covered; `KATSHA3256`, `KATSHA3512` and `KATSHAKE128` beside it; FD-86. ⚑ Audit 2026-10-03: was `-`, UNRUN, when written |

  `.planning/sources/keyak.gather`

  | slot | source | state | note |
  |---|---|---|---|
  | `construction` | `KEYAKV2` | run | Keyak v2, document version 2.2, cited at FSKDUPLEX:1828; transcribed, small capitals lost, so each instance name reads as its initial; `KEYAKPAGE` beside it, raw, for the names; FD-86. ⚑ Audit 2026-10-03: was `-`, UNRUN, when written |
  | `properties` | `SPONGEFUNCS` | run | the duplex construction, SpongeWrap, key wrapping, the duplexing-sponge lemma |
  | `limits` | `FSKDUPLEX` | run | the full-state keyed duplex's bound, its preconditions and its width floor |
  | `known-gaps` | `KECCAKCRYPT` | run | Lake Keyak and the full-state keyed duplex at 9 rounds; `DUPLEXGENATK` and `FARFLRDUPLEX` beside it |
  | `margin` | `KECCAKTRAILS` | run | KECCAKTRAILS:1141 "which is the number of iterations used in Keyak." |
  | `vectors` | `KEYAKLAKEKAT` | run | the one published Lake Keyak vector, raw, from the self-test XKCP carried until it removed Keyak on 2023-09-13: one key, nonce, associated data, plaintext and tagged ciphertext, with no intermediate duplex states; `KEYAKUNIT` beside it, two global tags over a session file no pin holds; FD-86. `K24` owes the same pin. ⚑ Audit 2026-10-03: was `-`, UNRUN, when written |

- **Research owed, in order, one run per slot:** `keyak` construction, `keyak`
  vectors, `keccak-sponge` vectors. Then `translate keccak-sponge`, which waits
  on question 2 alone, and `translate keyak`, which waits on its two pins. ⚑ Audit 2026-10-03: the three runs are done, FD-86, and question 2 is ruled at `records/author-calls.md:670`, so neither translation waits on anything in this part. Keyak's standing since its removal from XKCP is unresearched, and FD-86 found one published Lake Keyak vector with no intermediate states.
- **Size:** two manifests of five and six lines, two artifacts of nine
  sections. The basis: `docs/translations/keccak-p.md` is 361 lines with 86
  citations over nine pins for one object with a long property enumeration,
  and `docs/translations/aead-chacha20-poly1305.md` is 142 lines. Each
  artifact here sits between them; no figure is claimed beyond that order. No
  `lib/` or `prog/` file is touched.
- **Related:** [[arcs/crypto-primitives-arc]], [[goals/own-web]],
  [[translations/README]], [[translations/keccak-p]], [[records/findings]],
  [[banks/erasure]], [[banks/memory]], [[banks/capability]],
  [[decisions/decision-design-before-mint]].

Every `E#` named here is already minted. Where one is owed, this names a roster
row instead.
