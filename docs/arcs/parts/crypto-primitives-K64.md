---
row: crypto-primitives/K64
arc: crypto-primitives
title: the layered seal: the outer layer, the compartment and the datum. **The problem**: `key-custody/KC86` encrypts memory and storage under a root recombined only in a ceremony, with each compartment key wrapped by its parent and each block sealed with a tag bound to its compartment, index and version (`docs/arcs/key-custody-arc.md:612`; `.planning/ENCRYPTION-MAP.md:178-189`); `key-custody/KC56` seals a compartment whenever no view is open (`:337`); and `ownership-and-trust/O13` weaves derive, decrypt, verify against a root and re-encrypt per datum, with `O14` deriving every per-datum key from a register root (`docs/arcs/ownership-and-trust-arc.md:66-67`). The rows here hold each part, `K19`'s seal and wrap, `K35`'s derivation, `K36`'s index and `K6`'s tree, and none states the composition: what a block's seal binds, what a wrap binds, how a version reaches a block so a block rolled back to an older valid seal is refused (`records/author-calls.md:619`), and what each layer costs per access. Candidates: per block an AEAD under the compartment key with compartment, index and version as associated data, which assumes a nonce never repeats under one key (`K30`) and leaves rollback to a keyed tree over the blocks whose root's version sits in the unlocker (`.planning/ENCRYPTION-MAP.md:187`); a wide-block cipher per sector with no tag, length-preserving as `K26` is, which assumes integrity carried elsewhere; and a key per datum derived from the register root (`K35`), which assumes the derivation runs in registers each access. Requirement 8 is the whole row: a block opens only under its compartment's key, index and version. Requirement 6: a compartment is a place, and a user is the key chain's parent in `KC86`'s words, never a type here. Requirement 5 prices each layer per access against the 4 KB floor. Research owed: `KG7`
kind: law
origin: new
req: 2, 5, 8; reads 6
status: blocked
blocked-on: NEEDS-AUTHOR N1, the grain at which a version enters a key, for a block rolled back while its compartment stays open or at one version
updated: 2026-10-04
---

# crypto-primitives/K64: the layered seal: the outer layer, the compartment and the datum

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** the tree states one composition law for sealed storage and
  memory, and something checks it. A key wrap binds the parent, the child and
  the child's epoch. A block seal binds its compartment, its place and its
  version. A version reaches every block, so that an older validly sealed
  block, a whole compartment put back, a block moved to another place or a
  block from another compartment each fail to open. Each layer states its cost
  per access in calls of the one machine. What each layer *is for*, meaning
  when a compartment opens, who dedicates a view and what the outer key does
  between ceremonies, belongs to `key-custody/KC86`, `KC56`, `KC85`, `KC87` and
  `KC22`. It is not this row's.
- **Serves:** requirement 8 of [[arcs/crypto-primitives-arc]]
  (`docs/arcs/crypto-primitives-arc.md:162`), *"A keyed module's output is
  indexed by the key and the context that produced it, so use under the wrong
  key or in the wrong context does not construct."* This is the whole row: a
  block opens only under its compartment's key, place and version.
  Requirement 2 (`:102`): the composition is a configuration of the one
  machine, and no entry point takes a rate, a capacity or a round count.
  Requirement 5 (`:139`): each layer is priced per access against the 4 KB
  floor. Requirement 6 (`:142`) is read and not served: a compartment is a
  place, and a user is never a type here.
- **Goal:** [[goals/own-web]], condition 4 (`docs/goals/own-web.md:46`),
  *"The primitives"*.

### The line between this row and its consumers

| `K64`, the law | the consumer's policy |
|---|---|
| the wrap frame: parent, child, child epoch, `x-wrap` | which compartments exist and where each sits in the chain (`key-custody/KC85`, `KC86`; `records/author-calls.md:634`) |
| the block frame: compartment, place, version, `x-seal` | block size, layout and the navigation key that hides places (`key-custody/KC81`, `docs/arcs/key-custody-arc.md:528`) |
| how a version reaches a block, and what the unlocker must hold for it | when a compartment opens and closes (`KC56`, `:337`; `KC87`, `:613`) |
| the verdict on open: `opened`, `wrong key`, `wrong place`, `stale`, `forged` | the response to a failed open: re-key, relocate, alarm (`docs/definitions/secure-datum-model.md:114-116`) |
| the cost per access, per layer, in machine calls | the window a clear block lives in (`key-custody/KC89`, `:615`) |
| the limits no seal reaches, stated | the rung those limits sit at (`records/author-calls.md:591`) |

## 2. What the tree holds

Measured 2026-10-04 against the working tree.

- **Bank:** none names sealed storage, layered encryption or rollback.
  [[banks/memory]] Shard 9 (`docs/banks/memory.md:210-227`) is the nearest
  refraction. It names the register root, derive-not-store and *"RAM holds only
  ciphertext + redundancy"*. It rates the built part as the opaque linear
  `Secret` with `seal/reveal/wipe` (`lib/capability/secret.chiral:36`), and
  memory custody and per-datum policy as BUILD, not built. [[banks/evidence-and-split]]
  Shard 2 (`docs/banks/evidence-and-split.md:126-132`) holds outbound
  confinement, *"encrypted if it must not be read"*, as not built. The concept
  has no bank of its own. This run's write surface is this artifact alone, so
  the bank is **owed** and is not built here. Its shards are the rows below.

| what exists | where | rung | reached by |
|---|---|---|---|
| the outer layer: full encryption of memory and storage, the parent of every compartment; on disk each key wrapped by its parent and each block sealed with a tag bound to compartment, index and version (the session's proposal) | `docs/arcs/key-custody-arc.md:612` (`KC86`) | DESIGNED (row `open`) | `KC85`, `KC56` |
| the sealed compartment, sealed whenever no view is open, nesting, a key of its own, shredded when it drops | `docs/arcs/key-custody-arc.md:337` (`KC56`) | DESIGNED (row `open`), waits on `memory-discipline/M8`, `M9`, `KC10` | — |
| layered: whoever opens the outer layer finds only separately sealed compartments; navigation derived under a key held in registers | `docs/arcs/key-custody-arc.md:528` (`KC81`) | DESIGNED (row `open`) | — |
| the per-datum weave, and the register root deriving every per-datum key | `docs/arcs/ownership-and-trust-arc.md:66-67` (`O13`, `O14`); `docs/definitions/secure-datum-model.md:61-71` | DESIGNED, blocked on `bridge/C4` and `E42` | — |
| integrity anchored in registers, *"Anchor it in RAM and the attacker rewrites data + MAC together"*; a version counter in registers against replay | `docs/definitions/secure-datum-model.md:103-112` | docs-only | — |
| layers wrap keys and leave data sealed once: one 24-round call to derive a layer's key below, two 12-round calls to unwrap it | `docs/arcs/crypto-primitives-arc.md:161` (requirement 7, amended 2026-10-04) | the arc's reading | this row |
| ruling: freshness lives only in the piece that unlocks, and unlocking needs hard-to-forge knowledge of it; the session's reading puts the version in the key derivation and shreds the last key | `records/author-calls.md:619` | ruled (reading open to veto) | `KC47` (`docs/arcs/key-custody-arc.md:328`) |
| ruling: shares sealed each in its own compartment, the seal binding id, owner, version and place | `records/author-calls.md:617` | ruled (reading open to veto) | `K61` |
| ruling: a whole-device restore is a named limit at rung 1 | `records/author-calls.md:591` | ruled | `KC47` |
| ruling: a service's compartment sits on its own or inside a user's, its place its parent in the key chain | `records/author-calls.md:634` | ruled | `KC85` |
| ruling: one keyed mode, the 12-round duplex for seals, tags and key wraps; 24 rounds for derivation | `records/author-calls.md:639` | ruled | `K19` (`docs/arcs/crypto-primitives-arc.md:220`, `open`, `unminted`) |
| ruling: the built ChaCha20-Poly1305 is the working seal for a long first stretch | `records/author-calls.md:80`; `lib/crypto/poly1305.chiral:213`, `:234` | ruled; built, gated by phase 31 | `K58` (`docs/arcs/crypto-primitives-arc.md:1223`) |
| tag length per site: 16 B for a compartment and a disk block, 8 B for a datum in memory bound to its address and version (the session's application) | `records/author-calls.md:637` | ruled (application open to veto) | E212 |
| the use labels `x-seal` and `x-wrap` | `docs/elements/specs/E207-domain-separator-SPEC.md:97-98` | SPEC audited | E207 |
| the key-and-context index | `docs/elements/catalog.md:663`, `docs/elements/ledger.md:485` (E214) | design | — |
| the derivation tree, with a `d-epoch` arm whose context is 16 B; a wrapped key opens as a root of its own and is no edge | `docs/elements/ledger.md:487` (E216); `docs/arcs/parts/crypto-primitives-K35.md:250-258` | design | — |
| a serial edge, each step erasing its parent | `records/author-calls.md:684` | `unreviewed`, no recommendation | `K63` |
| the nonce discipline: a counter cell, an epoch per open, the restart rule open | `docs/arcs/parts/crypto-primitives-K30.md:264-269`, `:286-288`; `records/author-calls.md:682-683` | design, `status: blocked` | — |
| the tree mode, keyed by layer (`:692` ruled (c) 2026-10-14, CP-51) | `docs/arcs/parts/crypto-primitives-K6.md`; `records/author-calls.md:692-693` | design, `status: blocked` on `:693` alone | — |
| the wide-block payload cipher, construction open | `docs/arcs/crypto-primitives-arc.md:227` (`K26`) | `open` | — |
| the precomputed keyed state, 200 B per live key | `docs/arcs/crypto-primitives-arc.md:700` (`K44`) | design, `status: blocked` | — |
| neither built AEAD nor the Keyak duplex commits to its key; the lock and compartment seals are the recommended sites for a commitment | `records/findings.md:3737` (FD-101); `records/author-calls.md:701` | OPEN; call `unreviewed` | `K19`, `K58` |
| any value at rest under a guessable key is an offline oracle | `records/findings.md:3853` (FD-107); `records/author-calls.md:710-711` | OPEN; calls `unreviewed` | `K60` |
| the masked window and the register vault | `records/author-calls.md:662`; `docs/arcs/key-custody-arc.md:615` (`KC89`) | `unreviewed` | — |
| register custody does not exist at rung 1 | `docs/definitions/trust-boundary.md:127-129` | stated | every register anchor |
| a seal, wrap, layered-store or version module in `lib/` | `lib/crypto/` holds `chacha.chiral` (163 lines), `keccak-p.chiral` (61), `poly1305.chiral` (245); no file in `lib/` names `x-wrap` or a layered seal | absent | — |

### Prior art, from FD-111 (`records/findings.md:3919`)

The research the row owed, `KG7`, has run. Seven pins: `DMINTEGRITY`,
`DMCRYPT`, `DMVERITY`, `FSCRYPTDOC`, `ADIANTUM18`, `MEE16` and `BROZ18`.

| construction | stops alteration | stops move or swap | stops rollback | carries a tag | held outside the store | cost |
|---|---|---|---|---|---|---|
| per-block AEAD, sector number and IV as associated data (dm-crypt over dm-integrity; BROZ18:510-511) | yes | yes, by the sector in the AD and a per-volume salt (DMINTEGRITY:219) | **no**: BROZ18:198-199 needs *"an additional trusted metadata store"*, and :207 builds none | yes, per sector | nothing | writes twice under the journal (DMINTEGRITY:84); a compile workload under 10% (BROZ18:891) |
| wide-block or tweaked, length-preserving (Adiantum, XTS; ADIANTUM18:22-23, :436) | **no**: garbles, detects nothing | place by the tweak, undetected | no | no, *"there is no space for a MAC"* | nothing | 10.6 cycles per byte at 4096 B on Cortex-A7 (ADIANTUM18:11) |
| hash tree, trusted root, read-only (dm-verity; DMVERITY:7, :64, :188) | yes | yes | yes, because the root is held outside | per block hash | the root | one path per cold read, unmeasured in the pin |
| counter tree, on-die root, read-write (SGX MEE; MEE16:337, :387, :494) | yes | yes | **yes** | 56-bit tag per unit (MEE16:486) | the root, on the die | 2.2% to 14%, average 5.5%, one workload (MEE16:1115) |

The finding's own reading (`records/findings.md:3938`): the datum seal binds
the place, which is cheap and stops swap and move. It cannot stop rollback
alone, so the seal owes a freshness anchor held outside the sealed store.
`records/author-calls.md:619`'s version in the derivation is the tree's own
form of that anchor, and **no pin precedes it** (FD-111, *Not settled* (f)).
A length-preserving outer layer carries no integrity and leans on the inner
seals.

**Not settled by FD-111, owed as research:**
- a writable on-disk tree with a version bound into each block's seal (fs-verity,
  dm-x, ZFS or Btrfs under a signed root, SGX-protected file systems), *Not
  settled* (a);
- HCTR2 and IEEE 1619 XTS, (b);
- whether TME or TDX keeps a freshness tree, (e);
- any published scheme that holds freshness by re-deriving the key at each
  version and shredding the last, rather than in a counter or a root, (f).

## 3. The delta

§2 subtracted leaves five things missing.

1. **No composition is stated.** Every part has a row: the seal and the wrap
   are `K19`'s, the derivation E216's, the index E214's, the tree `K6`'s and
   the nonce `K30`'s. No row says what the wrap frame and the block frame
   bind, so `KC86`'s *"compartment, index and version"* and `:617`'s *"id,
   owner, version, place"* are two lists that do not agree. `owner` is a
   holder, which requirement 6 keeps out of a crypto module.
2. **The version has no route to the block.** FD-111 shows that a version
   in the associated data stops nothing unless something outside the store
   knows the current one. `:619` puts that knowledge in the unlocker and, on
   the session's reading, in the key. No document says at what grain:
   one key per compartment epoch, one per block version, or a new epoch per
   write. Each prices the per-access cost differently. This is the open fork.
3. **What the outer layer seals is not stated.** Requirement 7's reading,
   that layers wrap keys and data is sealed once (`docs/arcs/crypto-primitives-arc.md:161`),
   and `KC86`'s *"full encryption of memory and storage"* are both in the
   tree. Read together, the outer layer seals compartment keys, the
   navigation and whatever sits outside every compartment. It does not
   re-encrypt sealed blocks. No document writes that down.
4. **The nonce under a compartment key has no site.** `K30`'s site table
   (`docs/arcs/parts/crypto-primitives-K30.md:264-269`) holds a packet, a
   batch, a snapshot and the lock. A stored block is not among them. A
   block's place and version are unique under one epoch key, so they can
   serve as its nonce. That arrangement owes its evidence under
   `records/author-calls.md:621`.
5. **No cost per layer is stated.** The arc's reading gives a layer's key at
   one 24-round derivation plus two 12-round unwrap calls
   (`docs/arcs/crypto-primitives-arc.md:161`). No row gives the per-block cost
   or what the unlocker holds resident against the 4 KB floor.

**Verdict:** a real delta. One law is missing, composing E207, E214, E216 and
the open rows `K19` and `K30`. It waits on one author call, N1.

## 4. The shapes

All shapes use only the ruled machine: the 12-round duplex for seals and wraps,
SHAKE256 at 24 rounds for derivation (`:639`, `:670`), and the ruled tag
lengths (`:637`). Every shape shares the frames below. They differ in where
the version enters a key, which decides what rollback costs and what the
unlocker holds.

**The common frames.** These are the session's composition, and each field is
a place or a count, never a holder:

| frame | key | context, in E207's 98 B budget | output |
|---|---|---|---|
| wrap | the parent's key | `x-wrap`, parent place, child place, child epoch | the child key sealed, 32 B plus a 16 B tag |
| block | the compartment's epoch key | `x-seal`, compartment place, block place, block version | the block sealed, plus a 16 B tag at rest and 8 B in memory (`:637`) |
| version table | the compartment's epoch key | `x-seal`, compartment place, the table's own place, the epoch | each block's current version, sealed as one datum |

`:617`'s `owner` drops from the frame. A compartment's place in the key chain
already says whose it is (`:634`), and requirement 6 keeps the holder out.

### Shape A: the version in the compartment's key, and the table's digest held by the unlocker while open

- **Form:** the compartment's key at epoch `e` is an E216 edge,
  `d-epoch` over the unwrapped compartment root with `e` in its 16 B context
  (`docs/arcs/parts/crypto-primitives-K35.md:250-251`). This is `:619`'s
  version in the derivation, at compartment grain. While the compartment is
  open, the unlocker holds the epoch key and a 64 B digest of the version
  table. Each block's version sits in its seal's context, and the version
  table supplies the current one. On close (`KC56`), the table is resealed
  under the key for `e + 1` and the key for `e` is shredded. A block's nonce
  is its place and version, unique under one epoch key.
- **Costs:**
  - **per block read:** one duplex open over the block, about 25 calls of
    168 B for a 4 KiB block (`docs/arcs/crypto-primitives-arc.md:700`), plus
    one table lookup.
  - **per block write:** the same seal, a version bump in the table, and the
    held digest updated. The digest is a flat hash over the table, linear in
    its size, or `K6`'s tree at about log2 n.
  - **per open or close:** one unwrap (two 12-round calls), one derivation
    (one 24-round call), and one table seal.
  - **resident in the unlocker:** a 32 B epoch key, a 64 B digest and 200 B
    per live keyed state (`K44`). That fits the 4 KB floor at a few open
    compartments. All counts are derived from the rate, and every cycle figure
    is `unmeasured`.
- **Forbids:**
  - a block from another compartment, place or version opening, by the
    context;
  - a block put back from an older version while the compartment is open,
    since its version disagrees with the table and the table's digest is held
    outside the store (the MEE16 shape);
  - a whole compartment or its table put back from an earlier epoch, since
    its key was shredded (`:619`).

  It does not forbid a whole-device restore that takes the unlocker's state
  with it (`:591`). At rung 1 the unlocker's digest sits in OS-trusted memory,
  not registers (`docs/definitions/trust-boundary.md:127-129`).

### Shape B: the version in each block's key

- **Form:** each block's key is derived per access from the compartment key,
  the block's place and its version, one 24-round call. This is `O14`'s
  per-datum derivation (`docs/definitions/secure-datum-model.md:61-71`) and
  `:619` at block grain. Each key seals once, so the nonce is fixed and no
  counter is kept.
- **Costs:** Shape A's costs, plus one 24-round derivation per block read and
  per block write. That is about 25 duplex calls against one derivation for a
  4 KiB block, `unmeasured`, and more at the 8 B in-memory datum grain, where
  the derivation outweighs the seal. The current version still has to come
  from somewhere, so the table and its held digest stay as in A.
- **Forbids:** what A forbids, plus key reuse across blocks: a leaked block
  key opens one version of one block. That buys little at rest, because the
  attacker of a block key in this model holds the compartment key it derives
  from. It removes `K30`'s counter from the block site.

### Shape C: a new epoch on every write

- **Form:** as A, except the epoch advances on every write. Each write
  re-derives the key, reseals the table under it and shreds the last key, so
  no digest is held while open. The unlocker holds the epoch number alone.
- **Costs:** per write, one derivation, one table reseal, and every block
  sealed under the old epoch key either resealed or its key kept. Keeping it
  defeats the shred. Resealing makes a write linear in the compartment's
  size. This is the price A avoids by holding the digest.
- **Forbids:** what A forbids, at rest and open, with no digest outside the
  store. It is the strictest literal reading of `:619`.

### Shape D: a length-preserving outer pass over the whole store, with no tag

- **Form:** `K26`'s wide-block cipher, tweaked by place, over every sector,
  under or instead of the inner seals.
- **Costs:** no expansion, one pass per sector per access. The construction is
  open (`K26`), and Farfalle-WBC is out under `:639`.
- **Forbids:** nothing by detection (ADIANTUM18:22-23; FSCRYPTDOC:65). It
  hides structure in a dump (`docs/definitions/secure-datum-model.md:81-84`),
  which the navigation already does (`KC81`). Under data sealed once it
  double-encrypts every block. Its only place is the free space and metadata
  outside every compartment, and that is `KC86`'s design. So D is not a shape
  for this law. It is noted so §5 can say why.

**The tree does not settle the grain.** `:619` settles that the unlocker alone
holds freshness, and FD-111 settles that a version in the associated data
needs an anchor outside the store. A, B and C all satisfy both, at different
costs per access and with different things held while open. No settled
document chooses among them.

## 5. The call

- **Chosen, conditional on N1: Shape A, with the common frames.** The reasons:
  - It is `:619` applied at the grain `KC56` already seals at, and it holds
    the one published shape that stops rollback on a writable store, a root
    held outside it (MEE16:387).
  - It costs one derivation per open, where B costs one per access and C
    costs a reseal per write.
  - B's gain, no nonce counter at the block, is matched by A's place and
    version nonce, which is unique under one epoch key while the table
    holds.
  - D carries no integrity and is not this law.
- **If N1 rules (b) or (c),** §6's element holds the same frames and changes
  only its key schedule and its stated cost.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| N1 | At what grain does the version enter the key: the compartment's epoch with the table's digest held while open (A), each block's version (B), or a new epoch per write (C)? | **NEEDS-AUTHOR** | `:619`'s reading is the session's, open to veto, and was written for shares. Extending it to blocks has no pinned precedent (FD-111 (f)). See below |
| 2 | What a wrap binds | RESOLVED: parent place, child place, child epoch, `x-wrap` | `:634`, a place is its parent in the chain; E207 `x-wrap` (`docs/elements/specs/E207-domain-separator-SPEC.md:98`); E216 holds a wrapped key as a root of its own (`docs/arcs/parts/crypto-primitives-K35.md:256-258`) |
| 3 | What a block's seal binds | RESOLVED: compartment place, block place, version, `x-seal` | requirement 8; FD-111 §1 shows place in the AD stops move and swap; `:617`'s `owner` drops under requirement 6, since the place already carries it (`:634`) |
| 4 | Tag length | RESOLVED: 16 B at rest and for a compartment, 8 B for a datum in memory bound to its address and version | `:637`, the session's application, open to veto; E212 carries the length in the type |
| 5 | Whether the outer layer re-encrypts sealed blocks | RESOLVED: no; it wraps keys and seals what lies outside every compartment | `docs/arcs/crypto-primitives-arc.md:161`, data sealed once; `KC81` (`docs/arcs/key-custody-arc.md:528`) |
| 6 | What the outer key does between ceremonies | DEFERRED(`key-custody/KC86`, `KC22`) | `docs/arcs/key-custody-arc.md:612` names it that row's design question, with `KC22` (`:303`) |
| 7 | A length-preserving pass over free space and metadata | DEFERRED(`crypto-primitives/K26`, `key-custody/KC86`) | `K26` is open (`docs/arcs/crypto-primitives-arc.md:227`); FD-111 §3 shows it detects nothing |
| 8 | The construction of seal and wrap | DEFERRED(`crypto-primitives/K19`) | `open`, `unminted`. Until it lands the working seal is the built pair (`:80`), `K58` |
| 9 | Key commitment at the compartment seal | DEFERRED(`crypto-primitives/K19`, `K58`) | FD-101; `records/author-calls.md:701` recommends commitment at lock and compartment seals and is `unreviewed`. This run does not answer it |
| 10 | A compartment sealed under a guessable key is an oracle | DEFERRED(`crypto-primitives/K60`) | FD-107; `records/author-calls.md:710-711`, `unreviewed`. The law takes its key from the chain and judges no factor |
| 11 | The block's nonce as its place and version | DEFERRED(`crypto-primitives/K30`) | `K30`'s site table owes a stored-block row. The arrangement owes its evidence under `:621` |
| 12 | The digest held while open: flat over the table, or `K6`'s tree | DEFERRED(`crypto-primitives/K6`) | `K6` is blocked on `:693` alone (`:692` ruled, CP-51); a flat digest serves until it lands, at a cost linear in the table |
| 13 | Where the epoch key and digest live while open | DEFERRED(`key-custody/KC62`, `KC89`) | register custody is rung 2 (`docs/definitions/trust-boundary.md:127-129`); the vault is `:662`, `unreviewed` |
| 14 | A whole-device restore with the unlocker's state | DEFERRED(`key-custody/KC47`) | `:591`, a named limit at rung 1 |
| 15 | A nonce repeated after a restore of the unlocker's table | DEFERRED(`crypto-primitives/K30`) | the same restore leaves a place and version reused under one epoch key: `K30`'s Q6 limit (`docs/arcs/parts/crypto-primitives-K30.md`, §5) |
| 16 | Each output indexed by key and use | RESOLVED | requirement 8, E214. The accepted case's gate row waits on GAP-29 (`records/lenses/gaps.md:397`) |
| 17 | No user in a frame or the module | RESOLVED | requirement 6, E219's census |
| 18 | The response to a failed open | RESOLVED: not this row's | the law returns `opened`, `wrong key`, `wrong place`, `stale` or `forged` and decides nothing; the response is `docs/definitions/secure-datum-model.md:114-116`'s, through the consumer |

### NEEDS-AUTHOR

**N1. At what grain does a version enter a sealed block's key?** A sealed
block put back from an older version must fail to open. The ruling at
`records/author-calls.md:619` keeps the current version only in the piece that
unlocks. The session read that as the version entering the key. That reading
was written for shares, and no published system was found that holds
freshness this way (FD-111, *Not settled* (f)).

- **In plain words.** A sealed block can be swapped back for an older copy of
  itself, and the old copy's seal is still valid. Something must know which
  copy is current. The options differ in how often a new key is made.
- **Options.**
  - (a) Per compartment. The compartment gets a new key each time it closes,
    and the old key is destroyed. While it is open, the unlocker holds a short
    fingerprint of the list of current block versions. An old block is caught
    against that list while open, and by the destroyed key once closed. Cost:
    one key derivation per open, and a version list per compartment. This is
    the published memory-encryption shape (MEE16) with `:619` at the
    compartment.
  - (b) Per block. Each block's key is derived from its place and current
    version on every read and write. That is one extra full-strength hash call
    per access, and the version list is still needed to know which version is
    current.
  - (c) Per write. The compartment's key changes on every write, so the
    unlocker holds only a number. Every write then either reseals the whole
    compartment or keeps old keys alive.
- **The session's recommendation, which does not answer it:** (a). It is the
  cheapest per access, it matches the grain `KC56` already seals at, and it
  has a published precedent for the open state.
- **Owed, not written here:** a row in `records/author-calls.md` carrying N1.
  That file is outside this run's write surface.

## 6. The mint packet

Not executable until N1 rules. Under (b) or (c) the element keeps its frames
and changes its key schedule and stated cost.

- **Elements:** one. The wrap frame, the block frame, the version table and
  its held digest constrain each other. The table is sealed in the block
  frame under the key the wrap delivers, the digest checks the table, and the
  epoch in the wrap's context is the table's version. Splitting them would
  leave the rollback claim in one element and its anchor in another.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/crypto-primitives-arc.md`, header), so the mint takes the next
  free number tree-wide.
- **Catalog row:**
  `| E<NN> | **The layered seal: a sealed block opens only under its compartment's epoch key, at its own place and at the version its compartment's table holds; a wrapped key opens only under its parent, at its own place and epoch.** A wrap is the 12-round duplex under x-wrap over the child key with parent place, child place and child epoch as context; a block seal is the duplex under x-seal with compartment place, block place and version, its nonce the place and version, its tag 16 bytes at rest and 8 in memory; a compartment's epoch key is E216's d-epoch edge over its unwrapped root; the version table is sealed in the block frame and its 64-byte digest is held by the unlocker while open; on close the table is resealed under the next epoch and the last key shredded. Open returns opened, wrong key, wrong place, stale or forged. Limits: a whole-device restore with the unlocker's state (records/author-calls.md:591), and register custody absent at rung 1 | law | FD-111: DMINTEGRITY, BROZ18:510-511 and :198-199, MEE16:387 and :494; records/author-calls.md:619 | arrangement of published formulas, evidence owed under records/author-calls.md:621 | KC86, KC56, O13 and O14 each name the parts and none the composition; per-block AEAD with place in the associated data stops move and swap and not rollback, and a root held outside the store is the one published remedy | SH |`
- **Ledger row:**
  `| E<NN> | layered-seal | design | the layered seal: wrap frame, block frame, version table and held digest, the d-epoch key per compartment epoch, the close step that reseals and shreds, open's five verdicts, the cost per layer stated | E207, E212, E214, E216, K19, K30, E219 | SH |`
- **Size:** every figure is `unmeasured`.
  - `lib/crypto/layered.chiral`, about 110 lines: three frame records and the
    verdict sum at about 25, `wrap` and `unwrap` at about 20, `seal-block` and
    `open-block` at about 30, and the table, its digest and `close` at about
    35. Scaled from `K63`'s 90-line estimate for a chain of one frame and a
    step (`docs/arcs/parts/crypto-primitives-K63.md`, §6).
  - E207 needs no new arm, since `x-seal`, `x-wrap` and `d-epoch` exist. The
    context fields fit its 98 B budget: three places and a version or epoch.
  - The judge is about 150 lines, with seven fixtures of about 20: a block
    moved to another place, a block from another compartment, a block put back
    at an older version while open, a table put back from an older epoch after
    close, a wrap opened under a sibling parent, a tag cut from 16 B to 8 B at
    a rest site, and an `owner` field added to a frame, which must fail E219.
    These follow `K50`'s basis (`docs/arcs/parts/crypto-primitives-K50.md:336-342`).
  - One `run_phase` line, its number the suite owner's.
- **Research owed:** one `research` run, one FD row, for FD-111's *Not
  settled* (a), (b), (e) and (f). That means a writable on-disk tree with a
  version bound per block, HCTR2 and IEEE 1619, TME and TDX freshness, and any
  published precedent for freshness held by re-derivation and shredding. It
  should also cover the evidence `:621` asks for the place and version nonce.
  No `KG` row holds these yet. Opening one is the arc's, and this run does not
  edit the arc.
- **Owed and not written by this run:**
  - a bank for sealed storage (§2);
  - N1's row in `records/author-calls.md`;
  - a stored-block row in `K30`'s site table;
  - `KC86`'s cell naming E<NN> as its composition once minted, and `:617`'s
    `owner` field read against requirement 6.
- **Related:** [[arcs/key-custody-arc]] (`KC86`, `KC56`, `KC81`, `KC85`,
  `KC47`, `KC62`, `KC89`), [[arcs/ownership-and-trust-arc]] (`O13`, `O14`),
  [[records/findings]] FD-111, FD-101, FD-107, FD-108, [[records/author-calls]]
  `:591`, `:617`, `:619`, `:634`, `:637`, `:639`, `:701`, `:710-711`,
  `docs/arcs/parts/crypto-primitives-K35.md`,
  `docs/arcs/parts/crypto-primitives-K30.md`,
  `docs/arcs/parts/crypto-primitives-K6.md`,
  `docs/arcs/parts/crypto-primitives-K63.md`.

Every `E#` named here is minted. `K19`, `K30`, `K6`, `K26` and `K60` are
existing roster rows. The research has no `KG` row yet, as stated above.
