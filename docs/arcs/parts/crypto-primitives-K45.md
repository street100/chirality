---
row: crypto-primitives/K45
arc: crypto-primitives
title: the cache law, a cached fact as a 16-byte tag under its owner's cache key over a record of the object's identity, the verifier's identity and version, the epoch, the fact's use and the rung of the check that made it
kind: law
origin: new
req: 7, 8
status: blocked
needs-author: [N1]
updated: 2026-10-04
---

# crypto-primitives/K45: the cache law

The roster cell is at `docs/arcs/crypto-primitives-arc.md:701` and is not
copied here. It carries the tag-length ⚑ of 2026-10-03 against
`records/author-calls.md:637`.

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** every cache row in the tree cites one law. A fact a check
  established is reused only as a tag under its owner's key over the object's
  identity, the verifier's identity and version, the epoch, the fact's use and
  the rung of the check that made it. A changed field in any of these makes
  every older entry fail to verify. An entry is worth the check that made it
  and no more.
- **Serves:** requirement 8 of [[arcs/crypto-primitives-arc]], *"A keyed
  module's output is indexed by the key and the context that produced it, so
  use under the wrong key or in the wrong context does not construct"*
  (`docs/arcs/crypto-primitives-arc.md:162-163`). A cache entry is such an
  output, and its context is the record above. The row also serves requirement
  7 (`:145-146`), whose ⚑ of 2026-10-03 makes each cost a stated number: the
  tag's 16 B and one keyed call per use.
- **Goal:** [[goals/own-web]], condition 4, *"Every layer's crypto is
  chirality's own, post-quantum"* (`docs/goals/own-web.md:46`).

## 2. What the tree holds

Measured 2026-10-04.

- **Bank.** No bank names a cache, a memo or a cached verdict.
  [[banks/evidence-and-split]] holds the built inbound tag check, `bridge.verify`,
  struck 2026-09-04 (`docs/banks/evidence-and-split.md:460`), and the certificate
  tiering this law's rung reads (`docs/definitions/certificate-discipline.md:58-64`,
  *"name it, so a reused-signature is never mistaken for a fresh proof"*).
  [[banks/capability]] Shard E puts revocation on the effect system and the
  broker. Its third shape is the one this law meets: *"copied evidence is
  *re-keyed* (derive-not-store: the next derivation excludes the revoked
  holder)"* (`docs/banks/capability.md:236-238`). That shard is DESIGNED with no
  code (`:242`). The concept is a sum of the shards in the table below. No bank
  is built for it, since this row is the law that would make "cache" one
  concept, and nothing in the tree holds it yet.

| what exists | where | rung | reached by |
|---|---|---|---|
| the bind-and-check primitive set: `Use`, `Ctx c` with one injective encoding, `Key u`, a linear `Nonce`, and one `bind`/`check` pair in `mac`, `aead` and `sig` modes | `records/findings.md:2786-2794` (FD-72 §5) | a research finding | the row's own citation |
| a tag caches authenticity, not rightness | `records/findings.md:2764` | a research finding | `.planning/CRYPTO-OPTIMIZATION.md:185-191` |
| what a verdict binds: term digest, judgment, semiring set, *"the checker's measured identity and the run"*, from SLSA, RATS and DDC | `records/findings.md:2782` | a research finding | the verdict cache, unrostered (`docs/arcs/crypto-primitives-arc.md:784-791`) |
| a revoke advances the epoch, `ratchet : Key e ⊸ Key (e+1)` | `records/findings.md:2759` (FD-72 surface 8) | a research finding | A8, `.planning/CAPABILITY-USER-MODEL.md:79`, *"the epoch is in the tag, so a stale token fails"* |
| the rung is a grade, and composition takes the weaker | `records/author-calls.md:616`, ruled | ruling | requirement 9, `docs/arcs/crypto-primitives-arc.md:1168-1176` |
| tag everything, sign what travels, and a tag meets no requirement that names a signature | `records/author-calls.md:618`, ruled | ruling | `K46` |
| tag length by site: 8 B only where gathered pieces assemble nothing, else 16 B; the session's application puts *"a cached verdict"* at 16 | `records/author-calls.md:637`, ruled | ruling | `K27` |
| one keyed mode, the 12-round duplex, carries every tag | `records/author-calls.md:639`, ruled | ruling | `K19`, open |
| whether a cached verdict's tag outlives its checker's version: (a) no, (b) yes on a declared extension, (c) yes at a lower tier; recommended (a) canonical, (c) a lighter profile's | `records/author-calls.md:630` | **`unreviewed`**, a register row | this row; `.planning/CRYPTO-OPTIMIZATION.md:388-405` |
| `E207`, the use label: `DuplexUse` arms `x-seal` `0x80`, `x-tag t` `0x81`, `x-keystream`, `x-wrap`, and since 2026-10-04 `x-name` `0x84`. *"the cache law's use label (`K45`) each add their arm with their row"* | `docs/arcs/parts/crypto-primitives-K23.md:186-192`, `:220-223`; `docs/elements/specs/E207-domain-separator-SPEC.md:56-57`, `:97-98` | DESIGNED, SPEC written; ledger `design` (`docs/elements/ledger.md:478`) | every keyed module |
| `E212`, the site table: *"a cached verdict, `K45`; a converted signature, `K46`"* at `x-tag t128`, 128 bits | `docs/arcs/parts/crypto-primitives-K27.md:146`; `docs/elements/catalog.md:661` | DESIGNED; ledger `design` (`docs/elements/ledger.md:483`) | this row, `K46` |
| `E214`, the key-and-context index: `KeyIx` brand per opened root, `kd` per derivation, `DuplexUse` as the domain index, the send and receive exits | `docs/elements/catalog.md:663`; `docs/arcs/parts/crypto-primitives-K36.md:74-79` | DESIGNED; ledger `design` (`docs/elements/ledger.md:485`) | every keyed output |
| `E216`, the derivation hierarchy: `Node` beside `Key`, `derive-node`, `derive-key`, the edge table | `docs/elements/ledger.md:487`; `docs/arcs/parts/crypto-primitives-K35.md:236` | DESIGNED | a key a cache is owned under |
| the nonce site table, with no row for a tag-only call | `docs/arcs/parts/crypto-primitives-K30.md:264-269` | DESIGNED, row `designed` | `K30` |
| sealing outside registers under a custody key | `key-custody/KC81`, `docs/arcs/key-custody-arc.md:528` | row `open`, unminted | this row's persisted entries |
| rotate, and revoke in two steps | `key-custody/KC49`, `docs/arcs/key-custody-arc.md:330`; `records/author-calls.md:636` | row `open`, unminted | the epoch |
| the verified-subtree cache, *"tagged under `K45`'s law"*; its design holds S1, a per-fetch store with no tag, and S2, every entry tagged, and leaves the S2 fork to this row | `docs/arcs/crypto-primitives-arc.md:230`; `docs/arcs/parts/crypto-primitives-K29.md:177-221`, `:260-265`, `:294` | DESIGNED, `status: blocked` on its NEEDS-AUTHOR 4, `records/author-calls.md:717` | consumer |
| signature-to-tag conversion under this law, which closes into this row's element as the `use` arm `u-sig a s` and §5 clauses 7 to 9, the retention clause on `records/author-calls.md:723` (`unreviewed`) | `docs/arcs/crypto-primitives-arc.md:702`; `docs/arcs/parts/crypto-primitives-K46.md:194-215`, `:267-286` | DESIGNED, `status: blocked` on its N1, `records/author-calls.md:723` | consumer, folded by a `revisit` of this file |
| the keyed snapshot `K44`, a precomputed state the tag could run from | `docs/arcs/parts/crypto-primitives-K44.md:8`; `records/author-calls.md:686` | DESIGNED, `status: blocked` | the per-use cost |
| any cache module, any cache tag in `lib/` | `grep -rn 'K45\|cache' lib/crypto/` returns no line | absent | — |
| the grade carrier the rung would ride | queue row `GS2`, `docs/arcs/crypto-primitives-arc.md:1186` *"none of it built"* | absent | requirement 9 |

**Prior art.** FD-116 (`records/findings.md:4059-4070`, research `KO1`):

- **Linux EVM converts a verified signature.** After an asymmetric
  `security.evm` signature verifies on a writable inode, EVM overwrites it with
  an HMAC under the machine's single key. The HMAC binds the inode number,
  generation, uid, gid, mode and, when configured, the filesystem UUID
  (`:4063-4064`).
- **Portable signatures are never converted** (`:4063`). This is
  `records/author-calls.md:618`'s split, made in advance by the signer.
- **Invalidation comes only from a change to the object.** EVM recomputes its
  HMAC, and IMA's cached status per hook clears on an i_version change or an
  xattr change (`:4065`). The per-hook cache comes close to a use label. A new
  machine key kills every tag, and that is the only event that acts like an
  epoch (`:4064`).
- **What no pinned source binds** (`:4067`, `:4070`): the verifier's identity,
  its version, an epoch, or a revocation. EVM's converted tag also cannot say
  which check made it. A file whose signature verified and a file HMAC'd at
  creation carry the same type, which is the opposite of `:616`.
- **Conversion overwrites the original proof** (`:4070`).
- **DNSSEC is the time-bound counterpoint.** It keeps no tag, and the signer
  sets the bound (`:4066`).

The verifier-identity binding has adjacent precedent in a verdict: SLSA, RATS
and DDC (`records/findings.md:2782`). FD-121 (`records/findings.md:4131-4146`,
research **`KO2`**, `docs/arcs/crypto-primitives-arc.md:771`) finds it in a
cache too:

- **Every pinned checker cache names its checker and drops everything on an
  upgrade by default.** rustc's incremental cache and Rocq's object files
  refuse a file from any other compiler build. Lean does the same on its git
  hash, but only when built with the check. Bazel rebuilds whatever a changed
  tool fed. ccache hashes the compiler's mtime and size (`:4135-4137`).
  rustc's reason is `:630`'s own: a cache can always be dropped, so
  conservatism costs little (`:4135`, `:4146`).
- **Declared-compatible exists only as ccache's override.** The user swaps
  the compiler's identity for a string or for nothing. Nothing checks it,
  and the manual marks it as expert use (`:4139`). That is option (b), and
  it is the objection `:630` states.
- **No pinned source keeps an old verdict at a lower tier.** That is
  option (c) (`:4143`, `:4146`).
- **No pinned source authenticates the version field.** Every header is
  plaintext and checked by equality, so binding the version under the tag's
  key goes past precedent (`:4143`, `:4146`). Lean's check can be compiled
  out, which warns that a version binding can be switched off at build
  (`:4146`).
- These are compilers' and proof checkers' artifact caches, not a signature
  verifier's (`:4143`).

## 3. The delta

What §2 already settles, which this row does not redo:

- the tag's length, 16 B by `E212`'s site row;
- its construction, the keyed permutation's duplex tag by `:637` and `:639`;
- the key-and-use index, by `E214`;
- the label set and its extension rule, by `E207`.

What is missing:

1. **The entry's record.** Nothing in the tree states which fields a cache tag
   binds, how they are encoded, or how a check returns the fact. FD-72 §5 gives
   the shape, `bind` and `check` over a `Ctx c`. It does not give this
   context.
2. **The rung inside the entry.** `:616` rules that a cached fact composes at
   the weaker rung. No precedent records the rung (FD-116 §5), and no carrier
   exists for it (`GS2` unbuilt). So the entry must carry the rung under its own
   tag, or a reader can upgrade it by relabelling.
3. **The death rule.** Precedent invalidates on object change alone. This law
   must say that an entry dies when any bound field moves: the object, the
   verifier, its version, or the epoch a revoke or rotate advances. It must also
   say that no entry survives by any other route.
4. **The cache's use label.** `K23` reserved an arm for this row
   (`docs/arcs/parts/crypto-primitives-K23.md:220-222`), and none is written.
5. **The cache key's place.** The key is the owner's own key for this one use,
   and no edge of `E216`'s table names it.
6. **The law's reach**, which `K29`'s Q5 waits on: which stored facts count as
   cache entries and must be tagged.
7. **Whether the verifier's version is bound.** `:630` is open. Under its
   (a) the version is a bound field. Under (b) a declared extension would carry
   an entry across versions. Under (c) an older version's entry is readable at
   a lower rung.

**Verdict:** a real delta. A law, a record, one label arm and one key edge,
over three DESIGNED elements and nothing built. The verifier-version field
depends on N1.

## 4. The shapes

These hold in every shape below:

- The record's fields are the six the row names, with the rung added by `:616`.
- The tag is `E212`'s 128 bits, from `E214`'s keyed duplex.
- `check` returns the fact at its recorded rung, or a typed refusal, in FD-72
  §5's form.

The shapes differ in two places: where the epoch enters, and whether the cache
takes its own label.

### Shape A: the record as context under `x-tag t128`, epoch in the record

- **Form:** a `CacheRec` record with these fields:
  - `obj`, the object's name;
  - `vid`, the verifier's measured name;
  - `vver`, its version;
  - `ep`, the owner key's epoch;
  - `use`, which check's fact this is;
  - `rung`.

  The record is encoded TupleHash-style (`encode_string` on every field but the
  last, as `K23` does at `docs/arcs/parts/crypto-primitives-K23.md:174-175`) and
  absorbed as associated data under the existing `x-tag t128` label. `check`
  recomputes the record from the current state (the object's name now, the
  verifier now, the epoch now) and verifies.
- **Costs:**
  - one 16 B tag per entry, and one duplex call per use;
  - the record at about 68 B before the fact, at 24 + 16 + 8 + 8 + 1 + 1
    bytes of fields plus 2 B of length per field but the last. That is
    arithmetic and unmeasured;
  - no new arm.
- **Forbids:** an entry outliving any change to a bound field, and a relabelled
  rung. **It does not forbid** an answer tag and a cache tag sharing the
  `x-tag` label under one key. Only the encoding of the record separates them,
  which `E207`'s rule assigns to a label: *"a parameter rides in the label when
  two of its values can run over one input under one key"*
  (`docs/elements/catalog.md:656`).

### Shape B: Shape A under a cache arm of its own

- **Form:** Shape A's record, absorbed under a new `DuplexUse` arm, `x-cache`
  at the next free tag at mint (⚑ 2026-10-15, CP-71: this read "`0x85`"; `K6`'s three tags and `K26`'s peel arm also claim tags past `0x84`, each taking the next free in mint order), with 128 bits fixed and no field. The cache key
  is a `Key` leaf of `E216` under a new `DeriveUse` edge that names the cache's
  owner, so no other use runs under it.
- **Costs:** Shape A's costs, plus one `E207` arm and one `E216` edge, each by
  the extension rule both designs already state
  (`docs/arcs/parts/crypto-primitives-K23.md:220-223`). The label is 3 B,
  `85 01 80`, by the encoding `x-name` uses (`:192`).
- **Forbids:** what A forbids, plus a cache entry checking as any other tag, and
  any other tag checking as a cache entry. This holds by the label and by the
  key.

### Shape C: Shape B with the epoch in the key, not in the record

- **Form:** the cache key is derived per epoch, `kd` over the owner's node with
  the epoch as context, and each advance shreds the last key. `ep` leaves the
  record. This is EVM's one epoch-like event, a key change (FD-116 §2), made
  routine. It is also `:619`'s pattern, where the version enters the key and
  the unlocker alone holds it.
- **Costs:**
  - one derivation per advance, a 24-round call by `K35`'s gate
    (`docs/arcs/crypto-primitives-arc.md:161`, requirement 7's ⚑ 2026-10-04);
  - one key per live epoch, against requirement 5's 4 KB floor;
  - every entry under the owner dies at once on each advance.
- **Forbids:** a stale entry verifying even under a checker that forgot to read
  the current epoch. It also forbids per-capability epochs under one cache key.
  A8 keeps an epoch *"per capability"* (`.planning/CAPABILITY-USER-MODEL.md:79`),
  so Shape C needs one cache key per capability or a coarser epoch than A8's.

### Shape D: an untagged cache, DNSSEC's and IMA's form

- **Form:** the verdict is held as plain state in memory, keyed by object, and
  cleared on change. There is no tag.
- **Costs:** nothing per entry beyond the entry itself.
- **Forbids:** persistence, and any entry crossing a process. It contradicts
  `:628`, *"verification cached as tags"*, so it stands here only as the
  precedent's form, not as a candidate.

## 5. The call

- **Chosen: Shape B, with the record's fields and the verifier-version field
  fixed by N1's answer.**
  - **B over A:** the tree settles this. `K23` names this row as one that adds
    its own arm (`docs/arcs/parts/crypto-primitives-K23.md:220-222`), and
    `E207`'s rule puts a separating parameter in the label.
  - **B over C:** FD-72 surface 8 has a revoke advance the epoch
    (`records/findings.md:2759`). No settled doc fixes the epoch's grain, which
    is `KC49`'s (Q6). With the epoch in the record, any grain finer than the
    cache key fits. Shape C fixes the grain at one key per epoch. A grain as
    fine as the planning tier's A8, *"per capability"*, would then need one
    cache key per capability (Q5).
  - **Shape C remains a profile's hardening.** Nothing in B blocks it. It is
    recorded here and not taken.
- **The law, as the mint states it:**
  1. A cached fact is a `Cached u r` returned only by `check` over a 16 B
     `x-cache` tag. The key is the owner's own cache key, and the record is
     `(obj, vid, vver, ep, use, rung)`.
  2. `check` rebuilds the record from current state, never from the stored
     copy.
  3. The fact composes at its recorded rung (`:616`) and meets no requirement
     that names a signature (`:618`).
  4. An entry dies when any field moves. No other rule extends an entry.
  5. An entry held outside registers is sealed under a custody key
     (`key-custody/KC81`).
  6. Creating an entry never destroys the evidence it caches, where that
     evidence may travel on (`:618`; FD-116 bearing on `K46`).
- **Where this departs from precedent.** EVM's tag cannot say which check made
  it (FD-116 §5). This record carries `rung` and `use`, so a tag made at
  creation and a tag made after a signature verified differ in their bytes.
  The pinned checker caches compare a plaintext version by equality, and this
  record puts `vver` under the tag's key, which no pin shows (FD-121 §5,
  `records/findings.md:4143`). The binding is the same as theirs. The
  authentication of the version is this design's own.

**Requirement 9's four placements** (`docs/arcs/crypto-primitives-arc.md:1162-1167`):

| placement | here |
|---|---|
| type indices | `E214`'s key brand `i` with the `kd` path to the cache edge; `x-cache` as the `DuplexUse` index; the cached fact's `use` as a closed sum |
| grades | in: the rung of the check that made the fact. Out: the same rung, never higher. The tag length is fixed at 128 by the arm |
| witness | `Cached u r`, the fact at its use and rung, or a typed refusal naming the field that moved, where the field can be named without a second keyed call |
| effects | `bind` and `check` read the key. Nothing else. Death needs no effect, because a moved field makes the old tag fail |

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Is the verifier's version a bound field, so that an upgrade kills every entry it made? | **NEEDS-AUTHOR (N1)** | `records/author-calls.md:630`, `unreviewed`. FD-121 makes (a) the default of every pinned checker cache, finds (b) only as ccache's unchecked override, and finds no precedent for (c) (`records/findings.md:4146`). The shape does not depend on the answer, because the record keeps a `vver` field under every option (under (b), the name of a declared-compatible class). Law clauses 2 and 4, and the witness's out-grade, do depend on it. Under (b) `check` accepts any `vver` in a declared set. Under (c) it accepts an older `vver` and returns a lowered rung. So the catalog row's *"rebuilds the record from current state"* and *"dies when any bound field moves"* are (a)'s text, and the mint waits |
| 2 | Tag length | RESOLVED | 128 bits, `E212`'s site row `docs/arcs/parts/crypto-primitives-K27.md:146`, under `records/author-calls.md:637`. The row's length holds. Its label, `x-tag t128`, is superseded by Q4 and owed a revisit (Q15) |
| 3 | Construction | RESOLVED | the 12-round duplex tag, `records/author-calls.md:639`; never a shortened polynomial tag, `:637` |
| 4 | A label of its own, or `x-tag` | RESOLVED | its own arm, `docs/arcs/parts/crypto-primitives-K23.md:220-222`; `E207`'s parameter rule, `docs/elements/catalog.md:656` |
| 5 | Epoch in the record or in the key | RESOLVED, record | A revoke advances the epoch (`records/findings.md:2759`, FD-72 surface 8). A revoke also re-wraps under a fresh compartment key and shreds the old one (`records/author-calls.md:636`, ruled). So at compartment grain, a cache key derived under the compartment already dies on a revoke, and that is Shape C's effect for free. An epoch finer than the key needs a field in the record. Only the record keeps every grain open, and `KC49` owns the grain (Q6). Key-per-epoch remains a profile's option. A8's *"per capability"* is planning-tier context (`.planning/CAPABILITY-USER-MODEL.md:79`) and not this row's ground |
| 6 | Where the epoch lives, and what advances it | DEFERRED(`key-custody/KC49`) | the rotate row, with the two-step revoke of `records/author-calls.md:636` |
| 7 | Sealing of persisted entries | DEFERRED(`key-custody/KC81`) | the row cell's own assignment, `docs/arcs/crypto-primitives-arc.md:701` |
| 8 | Whether a tag-only call takes a nonce token | DEFERRED(`crypto-primitives/K30`) | its site table holds no tag-only row (`docs/arcs/parts/crypto-primitives-K30.md:264-269`). An `x-cache` tag is deterministic in its record, so a repeat reveals only that one fact was cached twice |
| 9 | Does the original proof survive conversion? | folded back: `K46` closes into this element | `K46`'s design returns the conversion's form to this row, as the `use` arm `u-sig a s` and §5 clauses 7 to 9 (`docs/arcs/parts/crypto-primitives-K46.md:267-286`). They land here through a `revisit` of this file. Its clause 9, retention, is `records/author-calls.md:723`, `unreviewed`. Where conversion may run is `:631`, `unreviewed`, and the receiver alone fits every option (`docs/arcs/parts/crypto-primitives-K46.md:231`) |
| 10 | The law's reach: is `K29`'s per-fetch store an entry? | RESOLVED, no | the law's saving is a check run once *"at the crossing"* (`docs/arcs/crypto-primitives-arc.md:701`). `K29`'s S1 forbids *"an entry that outlives its fetch"* (`docs/arcs/parts/crypto-primitives-K29.md:200`), so it crosses nothing. An S2 entry that persists or crosses a process is one. This answers `K29`'s Q5 on the row's own words |
| 11 | The verifier's measured name | DEFERRED(`crypto-primitives/K65`) | code trusted by its digest, row `designed`, `status: blocked` on its NEEDS-AUTHOR 4 |
| 12 | The rung's carrier as a grade | owed: no roster row, queue row `GS2` | no roster row holds the grade carrier. Until `GS2` lands, `rung` is a bound field returned as a value, and refusal by type waits on `GS2` (`docs/arcs/crypto-primitives-arc.md:1186`) |
| 13 | The verdict cache, the law's first consumer outside this arc | not this row's | unrostered, `docs/arcs/crypto-primitives-arc.md:784-791`. Its home is `independent-judgment` or `enforcement`, through queue row `AU1` |
| 14 | `0x85` claimed twice: this row's `x-cache` and `K6`'s `x-root` | reported; the tag is assigned at mint. ⚑ *2026-10-14, CP-51: under `:692` (c) `K6` claims three `DuplexUse` tags (`x-leaf`, `x-node`, `x-root b`), each assigned at mint, so no contest over `0x85` remains* | `K6` writes `x-root` only under its K-root option (`docs/arcs/parts/crypto-primitives-K6.md:212-215`, `:284-285`; `records/author-calls.md:692`, `unreviewed`). Both rows are unminted. Under `E207`'s extension rule (`docs/arcs/parts/crypto-primitives-K23.md:211-214`), each takes the next free `DuplexUse` tag when it mints, so the second to mint takes `0x86`. Only the tag byte moves. The shape does not |
| 15 | `E212`'s site row puts a cached verdict and a converted signature under `x-tag t128` | owed: a `revisit` of `docs/arcs/parts/crypto-primitives-K27.md:146` at this row's mint | Q4 puts both under `x-cache` at 128 bits. The length agrees. The label drifts, as `docs/arcs/parts/crypto-primitives-K46.md:230` also reports |

Q12 names no roster row. The grade carrier has none, and this run opens none,
since its home is outside the write surface. It is reported to the parent as
owed.

### NEEDS-AUTHOR N1, verbatim

> **Whether a cached fact's tag binds the verifier's version, so that a new
> verifier version invalidates every entry the old one made.** This is
> `records/author-calls.md:630` (from `.planning/CRYPTO-OPTIMIZATION.md` Q2),
> which stands `unreviewed`. **In plain words.** A check's result is kept as a
> tag so the check is skipped next time. When the checker is upgraded, do the
> old tags still count? **Options.** (a) no: the version is a bound field, and
> each fact is re-derived at first use under the new version; (b) yes, where the
> new version is declared an extension of the old, which nothing checks; (c)
> yes, at a named lower rung, accepted only where a requirement admits that
> rung. **Recommended:** (a) for the canonical profile, with (c) as a lighter
> profile's option, as `:630` recommends. FD-121 (research `KO2`) finds (a) the
> default of every pinned checker cache: rustc, Rocq, Lean when built with its
> check, Bazel and ccache. It finds (b) only as ccache's unchecked override,
> marked as expert use, and (c) nowhere. Every pinned cache checks its version
> as plaintext by equality, so binding the version under the tag's key is this
> design's own (`records/findings.md:4146`). **What changes with the answer.**
> The shape does not. The text of law clauses 2 and 4, and `check`'s
> out-grade, do.

## 6. The mint packet

- **Elements:** one. The record, the arm, the key edge and the `bind`/`check`
  pair constrain each other: the arm fixes the length, and the key edge fixes
  who may make a tag. So they mint together.
- **Band:** `UNASSIGNED`. The arc reserves no block, so the mint takes the next
  free number tree-wide.
- **Catalog row:**
  `| E<NN> | **The cache law: a cached fact is a 16-byte x-cache tag under its owner's cache key over (obj, vid, vver, ep, use, rung), and check rebuilds the record from current state.** A fact composes at its recorded rung (records/author-calls.md:616), meets no requirement naming a signature (:618), dies when any bound field moves, and is sealed under a custody key when held outside registers (key-custody/KC81). Creating an entry never destroys the evidence it caches. One DuplexUse arm, x-cache at the next free DuplexUse tag (0x85 unless K6's x-root mints first) at 128 bits, and one DeriveUse edge in E216's table. | law | OURS | Not built | FD-72 §5 bind-and-check (records/findings.md:2786-2794); Linux EVM's verify-then-HMAC, FD-116 (EVMMAIN, EVMCRYPTO), which binds no verifier, epoch or rung; checker caches that drop every entry on a checker upgrade, FD-121 (RUSTCINCFF, CCACHEMAN), each comparing a plaintext version by equality | SH |`
- **Ledger row:**
  `| E<NN> | cachelaw | design | the cache law: CacheRec and its encoding, the x-cache arm, the cache key's E216 edge, bind and check returning Cached u r, and the death-by-binding rule | E207, E212, E214, E216 | SH |`
- **Size:** an estimate, unmeasured. It is one new module of about 120 to 180
  lines: the record of six fields, its encoder, `bind`, `check` and the refusal
  sum. It adds one arm to `E207`'s module and one edge to `E216`'s table, a few
  lines each. Its gate fixtures run about 150 lines: one row per field showing
  that a moved field fails, plus a relabelled-rung mutant and a cross-label
  mutant. The basis is the size of `E207`'s SPEC, three sums and one encoder
  (`docs/elements/specs/E207-domain-separator-SPEC.md:97-98`). No row here has
  been built to compare against.
- **Blocked on:**
  - N1, for `vver`'s meaning and for the text of clauses 2 and 4;
  - the `revisit` that folds `K46`'s arm and clauses 7 to 9 into this packet,
    which waits in turn on `records/author-calls.md:723` for clause 9.

  The module waits on `E207`, `E212`, `E214` and `E216` being built. All four
  are `design`.
- **Related:** `K29` (Q5 answered at Q10), `K46`, `K27`, `K23`, `K6`, `K30`,
  `K44`, `K65`; `key-custody/KC49`, `KC81`; [[records/findings]] FD-72,
  FD-116, FD-121 (research `KO1` and `KO2`, both run).

Every `E#` named here is already minted.

## 7. Design audit, 2026-10-04

`pipeline-audit` at DESIGN level, at `9dfbc20`, with `K46`'s design read
beside this one. **Verdict: BLOCKED.** Nothing was minted. The status stays
`blocked` while `records/author-calls.md:630` is open.

**What holds.**

- Every §2 citation was opened. Apart from the FIXes below, each says what
  §2 says.
- **Shape B holds under every option of `:630`.** The record carries `vver`
  under (a), (b) and (c). The arm, the 128-bit length, the `E216` edge and
  the epoch in the record are untouched by the answer. What moves is law
  clauses 2 and 4 and `check`'s out-grade (Q1). So N1 blocks the mint text
  and not the shape.
- FD-116's quotes at `records/findings.md:4063-4070` say what §2 says.
- FD-121 confirms (a) as published default and leaves the MAC over `vver`
  as this design's own. The design now cites it in §2, at Q1, in N1 and in
  the catalog's precedent cell.
- The four `E#` dependencies are minted at `design`
  (`docs/elements/ledger.md:478`, `:483`, `:485`, `:487`).
- No band is reserved, so `UNASSIGNED` is correct.

**FIXes made here.**

- §2 claimed *"`KO2` … has not run. No `FD` row answers it"*. FD-121
  answers it. §2 now carries FD-121's findings, N1's precedent sentence is
  rewritten, and *"research `KO2` owed"* is struck from §6.
- §2's `K46` row read *"row `open`"*. The row is `designed` and its design
  closes into this element. Rows for `:723`, `K6`'s `0x85` and `E212`'s
  drift were added.
- `K29`'s S1 begins at `:177`, not `:195`.
- Shape C's 24-round citation pointed at `docs/arcs/crypto-primitives-arc.md:145`.
  The ⚑ sits in requirement 7's text at `:161`.
- Q5 and *"B over C"* rested on A8 at
  `.planning/CAPABILITY-USER-MODEL.md:79`, which is the agent tier and no
  settled doc. They now rest on FD-72 surface 8, on `:636`'s ruled re-wrap
  and on `KC49`'s ownership of the grain, with A8 kept as context.
- Q9 deferred to `K46`, but `K46` hands the form back
  (`docs/arcs/parts/crypto-primitives-K46.md:267-286`). It now reads as a
  fold.
- The catalog row fixed `0x85`, which `K6`'s `x-root` also claims
  (`docs/arcs/parts/crypto-primitives-K6.md:215`, `:285`). It now reads the
  next free tag (Q14).
- `E212`'s site row (`docs/arcs/parts/crypto-primitives-K27.md:146`) places
  both consumers under `x-tag t128`, against Q4. Q2 notes this, and Q15
  owes the revisit.

**FLAGs.**

- **F1, N1 blocks the mint text (blocking).** The question is
  `records/author-calls.md:630`, put verbatim at §5 N1: *whether a cached
  fact's tag binds the verifier's version, so that a new verifier version
  invalidates every entry the old one made.* The shape stands under every
  option. The catalog row's *"rebuilds the record from current state"* and
  *"dies when any bound field moves"* are (a)'s text. Under (b) or (c),
  clauses 2 and 4 change.
- **F2, `K46`'s clauses must enter this packet before mint (blocking).**
  `K46` closes into this element, adding `u-sig a s` and clauses 7 to 9
  (`docs/arcs/parts/crypto-primitives-K46.md:267-286`). Minting without them
  mints an element that the next revisit amends. Clause 9 is
  `records/author-calls.md:723`, verbatim: *whether the canonical profile
  keeps a signature after converting it to a tag at the receiver.* The
  revisit can write clause 9 as *"by `:723`"*, but the catalog row's
  retention sentence is (a)'s text.
- **F3, tier (non-blocking).** §2's *"reached by"* cells and Shape C still
  cite `.planning/` (`CRYPTO-OPTIMIZATION.md:185-191`, `:388-405`;
  `CAPABILITY-USER-MODEL.md:79`). The tree is clean and nothing dangles.
  None of these is the ground of a RESOLVED.

**Next step.** The author rules `:630` and `:723`. A `revisit` of this file
then folds `K46`'s arm and clauses 7 to 9 into §5 and §6, and a re-audit
mints.
