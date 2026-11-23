---
row: crypto-primitives/K30
arc: crypto-primitives
title: the nonce discipline the keyed modes demand: whether the mode is misuse-resistant or an unrepeatable counter is structurally enforced, what a repeat costs, and where the counter lives. `.planning/REACH-MODEL.md` §16 raises nonce management across slices and under a long-lived key, and §9's cadence emits every slot busy or idle, so the nonce space is spent at a standing rate
kind: law
origin: new
req: 4, 9
status: audited
needs-author: []
updated: 2026-11-23
---

# crypto-primitives/K30: the nonce discipline

The roster cell is at `docs/arcs/crypto-primitives-arc.md:231`. `K47`
(`docs/arcs/parts/crypto-primitives-K47.md:274-277`) hands this row the counter
itself: that it never repeats under a key, where it lives, how it survives a
restart, and what a repeat costs. `K47` keeps how the counter's value crosses
the air. This design leans on neither answer to `records/author-calls.md:676`.

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** under every key the 12-round duplex seals with, the secret and
  unique value never repeats over the key's life: across copies of the program's
  values, across a fork of the process, and across a restart. Where the tree
  cannot refuse a repeat, the design names the case. The counter has one home,
  the seal takes its nonce from that home alone, a repeat's cost is stated, and
  each key carries a budget whose exhaustion stops it. ⚑ *2026-11-22, CP-101: and under every key ChaCha20-Poly1305 seals with, the site the roster cell widened to at `docs/arcs/crypto-primitives-arc.md:231` (CP-32) and the token `docs/elements/specs/E246-one-time-key-key-material-SPEC.md:229-234` spends; read "the 12-round duplex" alone until this line; §7*
- **Serves:** requirement 4 of [[arcs/crypto-primitives-arc]]
  (`docs/arcs/crypto-primitives-arc.md:135-138`), "everything downstream of it is
  deterministic and reproducible", since a counter is the deterministic value
  that stands where a per-message draw would; and requirement 9 (`:1159`), whose
  placements include "a key's data budget" as a grade and the effects a
  primitive has. The row's `req` cell names 2 and 4. Requirement 2 is the
  permutation's refusal (`:102`) and no part of this row reads it; the cell
  correction is reported in the return.
- **Goal:** [[goals/own-web]], condition 4 (`docs/goals/own-web.md:46`).

## 2. What the tree holds

Measured 2026-10-04.

- **Bank:** none. `docs/banks/INDEX.md` lists twelve and none names a nonce, a
  counter or a key's budget. The shards sit in four homes: the time note's
  monotonic anchor and open edge 20 (`docs/definitions/time-and-clocks.md:32-35`,
  `docs/definitions/open-edges.md:631-649`), the port floor (`lib/ports/`),
  key custody's lock and hardware rows (`docs/arcs/key-custody-arc.md:296`,
  `:349`, `:351`), and `K47`'s carrier paragraph
  (`docs/arcs/parts/crypto-primitives-K47.md:285-296`). That is a bank gap,
  reported in the return and left unbuilt here, since this run writes one file.

| what exists | where | rung | reached by |
|---|---|---|---|
| one keyed mode, the 12-round duplex as Keyak arranges it | `records/author-calls.md:639`; `K19` at `docs/arcs/crypto-primitives-arc.md:220` | ruled; module an open row | nothing |
| the mode's nonce requirement: the session's value is secret and globally unique, and a key unique to its session needs no nonce | KEYAKV2:173-174, KEYAKV2:101; FD-86 (`records/findings.md:3444`) | pinned | `K3`, `K19` |
| the misuse leakage: in-sync sessions leak equality up to the first differing block and the bitwise difference of that block; integrity and key survive | KEYAKV2:1081-1090, KEYAKV2:1094-1096 | pinned | nothing |
| multi-target erosion under one nonce across keys, avoided at `|K| ≥ 128 + log2 n` or by a global nonce | KEYAKV2:1052-1058, KEYAKV2:1060-1064; FSKDUPLEX:243-245 | pinned | `K3`'s hand-off, `docs/arcs/parts/crypto-primitives-K3.md:314` |
| the duplex key is 32 B | `docs/arcs/parts/crypto-primitives-K23.md:170-171` | SPEC, `E207` | `K19` when built |
| a 64-bit tag holds as `S/2^τ` under unique nonces and withheld unverified plaintext; deployed caps on failed verifications per key, 2^32 and 2^14 | FD-95 §1 and §2 (`records/findings.md:3633`, `:3635`) | pinned research, OPEN | `K27`, `K47` |
| a forgery releases the keystream of its own path; the receiver accepts each nonce at most once, and a retransmission under a used nonce is byte-identical | FD-95 §3 (`records/findings.md:3637`) | pinned research, OPEN | `K47` |
| a reconstructed counter enters the AEAD, so a wrong decode is a drop | FD-94 §9 (`records/findings.md:3620`) | pinned research, OPEN | `K47` |
| the keyed margin, 3 of 12 rounds | FD-54 (`records/findings.md:1409`) | pinned | `K19` |
| the built AEAD takes its nonce from the caller | `lib/crypto/poly1305.chiral:214`, `:235` ⚑ *audit 2026-11-22: `aead-seal` at `:217`, `aead-open` at `:245`* | IMPLEMENTED | phase 31 |
| a session per packet opened from key, direction and counter; the receiver's table is the replay window; the counter starts at zero from pairing | `docs/arcs/parts/crypto-primitives-K47.md:188-195`, `:251-252` | DESIGNED, blocked on `records/author-calls.md:676` | nothing |
| one nonce per batch; a fresh nonce after the keyed snapshot | arc cells `K19` (`:220`) and `K44` (`:700`) | roster text | nothing |
| a record with a quantity-1 field lacks linearity | PRB-113, `records/lenses/problems.md:1588` | open problem ⚑ *audit 2026-11-22: FIXED 2026-10-10 by `E242` (`records/lenses/problems.md:1590`, `:1592`, `:1599`; `docs/elements/ledger.md:495`): every `data` with a quantity-1 field is registered linear at load* | every linear state |
| a module exports every constructor | GAP-28, `records/lenses/gaps.md:383` | open gap | every guarded type |
| a `porttype` is linear and opaque: `is-linear` reads `sig-ldatas`, which only the `porttype` path fills | `lib/typing/kernel.chiral:243`, `lib/surface/parse.chiral:705-707`, as PRB-113 measured them ⚑ *audit 2026-11-22: `is-linear` at `lib/typing/kernel.chiral:343`; the indexed `porttype` path at `lib/surface/parse.chiral:803-813`, `sig-add-linear-data` at `:812`; `E242` fills `sig-ldatas` for records too. An indexed `porttype` is installed before any `data` name exists (`lib/module/load-batch.chiral:103`), so its index can only be a built-in type (§8, probe 2)* | IMPLEMENTED | every port |
| a cap threaded back through a result sum | `lib/ports/clock.port:21-23`, `:32` | IMPLEMENTED | `lib/runtime/supervisor.chiral:117` |
| mutable state held behind a `porttype` and changed in place by a crossing | `lib/ports/pool.port:27`; `nb-pool-create` at `lib/lowering/tal/sys.chiral:1014` ⚑ *audit 2026-11-22: at `:1646-1647`* | IMPLEMENTED | `E22` |
| the native process is single-threaded | `lib/lowering/tal/sys.chiral:683` ⚑ *audit 2026-11-22: at `:858`* | IMPLEMENTED | the backend |
| a fork in the backend, named by no port | `nb-sys-fork` at `lib/lowering/tal/sys.chiral:423` ⚑ *audit 2026-11-22: at `:476-477`; its one caller, `nb-spawn-in-pty`, runs no surface code in the child and execs or exits (`:854-866`)*; `lib/ports/process.port` names no fork | IMPLEMENTED, internal | the backend |
| the durable crossings: open an existing file, create with truncation, read, write | `lib/ports/file.port:14-15`, `lib/ports/fd.port:34-35` ⚑ *audit 2026-11-22: `read` and `write-fd` at `:35-36`* | IMPLEMENTED | `prog/scriba/file-io.chiral` |
| the in-boot monotonic anchor | `time-mono` at `lib/ports/clock.port:32`; `docs/definitions/time-and-clocks.md:32-35` | IMPLEMENTED | the supervisor |
| cross-boot rollback-proofness, a named hardware tier the CPU and RAM model lacks | open edge 20, `docs/definitions/open-edges.md:631-649` | named limit | `docs/arcs/key-custody-arc.md:517` |
| a restorer that rolls a device back, refused only by a monotonic counter in hardware | X6 at `.planning/KEY-STALL-DISCUSSION.md:78`, `:98`; `key-custody/KC68` and `KC70` (`docs/arcs/key-custody-arc.md:349`, `:351`) | open rows | nothing |
| the lock's nonce derived from key, binding and content, waiting on this row | `key-custody/KC15` (`docs/arcs/key-custody-arc.md:296`); F48 at `.planning/KEY-STALL-AUDIT.md:76` | open row | nothing |
| an entropy crossing | none in `lib/`; `native-protocol/N2` open (`docs/arcs/native-protocol-arc.md:61`); `.planning/REACH-MODEL.md:523` | absent | nothing |
| the standing rate: every slot emits, busy or idle, at 100 ms or 10 ms a slot | `.planning/REACH-MODEL.md:583`, `:446-451` | design text | requirement 7 |

No status-ledger rung exists for this row, since it is unminted.

**Durable state, measured by scratch compiles (2026-10-04, deleted after).**

- *P1, a mark persisted in place.* A program opens a 4-byte file with
  `open-rw`, reads the stored mark, writes the mark plus 16 back at offset 0
  with `write-fd`, and exits with the old mark, creating the file with
  `open-create` on the first run. Three runs exited 0, 16 and 32, and the file
  held 48. A mark survives a process restart through the crossings the tree
  holds, and `open-rw` writes in place with no truncation.
- *P2, a durability barrier.* A program declaring `(extern fsync (=> I64 I64))`
  and calling it fails: `extern does not lower: fsync`. No `fsync`, `fdatasync`
  or `rename` appears under `lib/lowering/`. So a write the program has made
  reaches the kernel's cache with no crossing that waits for the disk, and a
  power loss can lose it. `open-create` truncates first (`lib/ports/file.port:15`),
  so a crash between its truncation and its write leaves an empty file.

**What the carriers reach for a counter.** A counter that is a plain value can
be copied, and a copy advanced twice repeats a nonce (KEYAKV2:1081). A linear
record would stop the copy in the program, and PRB-113 leaves a record with a
quantity-1 field duplicable at ω, measured on the `porttype` precedent at
`lib/protocol/grid.chiral:28-30` (`records/lenses/problems.md:1599`). ⚑ *audit 2026-11-22: PRB-113 is FIXED by `E242`, so a record with a quantity-1 field is linear and cannot be copied (§2's row above)* A counter
built at zero by any module repeats every nonce, and GAP-28 exports every
constructor. A cell behind a crossing escapes both: the value lives in the
runtime, and a duplicated handle reaches the same cell, which advances once per
crossing on a single-threaded process. ⚑ *audit 2026-11-22: a handle cannot be duplicated. A `porttype` or a record holding one is linear, and a parameter taking it at ω is refused at load (§8, probe 10), so the cell's handle threads through each crossing*

## 3. The delta

1. **No home for the counter.** Nothing advances a per-key value, hands each
   value out once, and refuses a second start at zero under one key. The only
   built seal takes its nonce from its caller.
2. **No rule for a restart.** The tree can persist a mark (P1) and cannot wait
   for the disk (P2), and open edge 20 makes a rollback across a reboot
   undetectable without hardware the model lacks. Nothing states which of
   these a counter rests on.
3. **No stated cost of a repeat and no stop.** No row turns KEYAKV2:1081-1096
   and FD-95 §3 into a cost per site, and no key carries a budget: the counter's
   range, and the failed verifications FD-95's bound counts.
4. **No disposition per site.** The link packet, the batch (`K19`), the
   keyed snapshot (`K44`) and the at-rest lock (`KC15`) each need a nonce, and
   no document says which form each takes.

**Verdict:** a real delta, all four items this row's.

## 4. The shapes

### Misuse resistance: the tree settles it

`records/author-calls.md:639` fixes the 12-round duplex as the one keyed mode,
and the mode loses part of its confidentiality on a repeated nonce
(KEYAKV2:1081), with the designers' advice to "respect the nonce requirement on
N at all times" (KEYAKV2:1079). The mode lacks misuse resistance, and no second
construction is admitted to make it so. The counter is therefore what this row
enforces. A nonce derived from the content, as `KC15` designs for the lock, is
an arrangement of the one mode's tag and seal under `records/author-calls.md:621`;
it belongs to `KC15`, and its price is stated below.

### Axis 1: where the counter lives in the program

**Shape A: the nonce a caller argument.**
- **Form:** today's built AEAD (`lib/crypto/poly1305.chiral:214`) ⚑ *audit 2026-11-22: `aead-seal` at `:217`*. The seal
  takes a nonce and the caller keeps the counter by convention.
- **Costs:** nothing new.
- **Forbids:** nothing. A caller who reuses a value repeats a nonce and the
  checker cannot see it.

**Shape B: a linear counter record threaded by the caller.**
- **Form:** a pure record holding the key's counter at quantity 1, built only by
  the module that installs the key, consumed by the seal and returned advanced.
- **Costs:** no runtime state. Waits on PRB-113's fix, GAP-28's export control
  and PRB-112's import scope, the same three pieces `records/author-calls.md:675`
  names for the sponge's state. ⚑ *audit 2026-11-22: PRB-113 is FIXED by `E242`; Shape B waits on `enforcement/N54` (GAP-28) and `N53` (`E331`, PRB-112) alone*
- **Forbids:** a copy and a hand-built counter, once the three land. A restart
  still needs the record written out and read back, and a record re-read from an
  old file restarts its count.

**Shape C: a counter cell behind a crossing, handing out linear tokens.**
- **Form:** a port on the pattern of `lib/ports/pool.port`. An open crossing
  creates a cell in the runtime holding the key's material and a 64-bit counter. ⚑ *audit 2026-11-22: the cell holds the counter alone, and a receiving key's cell the failure count; the key stays in `E214`'s `(Key j)`, tied to the cell by the index (§7 item 3), so no key byte is resident twice (Shard 9 of [[banks/attack-position]], §8)*
  A `next` crossing reads and advances the cell in one step and returns a
  `porttype` token, opaque and linear, bare so no result record carries it. ⚑ *audit 2026-11-22: the token is a record indexed by its open and its mode over a bare unindexed `porttype`, `(NonceTok j m)`, linear by `E242`, its constructor kept by `enforcement/N54`; an indexed `porttype` cannot take a `KeyIx` index (§8, probe 2)* The
  seal in `K19` takes the token and no nonce; it reads the session's value from
  the token, which consumes it. The cell's handle may be duplicated freely,
  since every copy advances the same cell. ⚑ *audit 2026-11-22: false; the cell is linear (§8, probe 10) and threads through `next`'s result record, `(NextR j m)`, linear by `E242`.* ⚑ *2026-11-22, CP-101: the cell and its tokens carry a fresh index per open, so a token spends only under its own open's key (§7 item 3); the value's byte form per mode is §7 item 4*
- **Costs:** three or four crossings in the backend, each a TAL function beside
  `nb-pool-create` (`lib/lowering/tal/sys.chiral:1014` ⚑ *audit 2026-11-22: `:1646-1647`*); one crossing per sealed
  message; the cell's bytes resident against requirement 5's floor. Sealing
  becomes an effect (`=>`), which requirement 9 asks the signature to state.
- **Forbids:** a nonce chosen by the caller, a reuse of a handed-out value, and
  a retransmission resealed under a used value, since no entry seals under a
  value the caller names. A retransmission resends the sealed bytes, which
  FD-95 §3 requires. It does not survive PRB-113 by luck: neither the token nor
  the cell passes through a record. ⚑ *audit 2026-11-22: both now pass through linear records, sound since `E242`; the token's tie and opacity rest on `enforcement/N54` keeping its constructor, the rung `E214`'s own `Key` rests on (§8)* Its limits: a cell copied with its process,
  by a fork or a restored memory image, repeats; a second open under the same
  key starts a second count unless the open itself makes the key fresh, which
  is Axis 2. ⚑ *2026-11-22, CP-101: the forbids hold at the seal entries. ChaCha20's raw stream `chacha-xor` stays open to every importer of `crypto/chacha` and takes a `ChaNonce` that `cha-nonce-of` builds from any 12 B (`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:638-649`), so a caller names a nonce there; §7 item 9*

### Axis 2: how the counter survives a restart

**Shape R1: a reserved mark on disk.**
- **Form:** the cell persists a mark `n + R` before it hands out any value up to
  it, and an open resumes from the stored mark. A crash skips at most `R`
  values, which costs nothing. Two opens of one key in one process share a cell
  through a table in the runtime keyed by the key's identity.
- **Costs:** one durable write per `R` values; a durability barrier the backend
  lacks (P2), owed outside this arc; a file per key; the table.
- **Forbids:** a repeat after a clean restart (P1 shows the mechanism). It
  repeats after a power loss that drops an unflushed mark while values past the
  old mark went on air, which P2 leaves open today, and after any rollback of
  the file, a backup restored or a disk image copied, which open edge 20 calls
  undetectable without a hardware counter (`docs/definitions/open-edges.md:643-646`).

**Shape R2: an epoch drawn at every open, the counter in RAM only.**
- **Form:** the open crossing draws a 16 B epoch from the entropy source and ⚑ *audit 2026-11-22: the open takes the 16 B epoch as an argument, drawn by its one caller through `E215`'s cap at a per-open position. `E215`'s law 2 bars a crypto module from importing the entropy registry (`docs/arcs/parts/crypto-primitives-K18.md:286-287`; `docs/elements/specs/E215-randomness-discipline-draw-happens-once-SPEC.md:135-141`), and the open's reach is kept to that caller so no epoch is passed twice (§7 item 7, §8)*
  derives the epoch key from the long-lived link key and the epoch, one call of
  the 24-round derivation `records/author-calls.md:639` assigns. The counter
  starts at zero under the epoch key and never touches disk. A key unique to its
  session needs no nonce beyond that (KEYAKV2:101), and the link key itself
  seals nothing, which answers §16's "under a long-lived key"
  (`.planning/REACH-MODEL.md:812-813`). The epoch crosses the air once per open,
  by a frame `K47` carries.
- **Costs:** the entropy crossing, unbuilt (`native-protocol/N2`, `K18`); one
  derivation per open; per open, 16 B of epoch plus a tag on air, `unmeasured`;
  a receiver that restarts loses its window and must learn the sender's epoch
  again, which is `K47`'s frame.
- **Forbids:** a repeat after any restart or any rollback of stored state on
  disk, since nothing is stored: a restored disk or a rebooted device draws a
  new epoch. Two opens of one link key in one process draw two epochs, so no
  table is needed. Epoch collisions under one link key reach one half at about
  2^64 opens. Its limits are two. A live memory image restored with its cell
  repeats under every shape here, and only a hardware counter refuses it
  (`key-custody/KC68`, `KC70`). A VM image restored before the open repeats the
  first run's epoch where the kernel has not reseeded, under the ⚑ below.
  ⚑ **AMENDED 2026-10-04 against FD-97 (`records/findings.md:3665`).** This
  text said a restore draws a new epoch and named one limit, an image restored
  with its cell. A VM image carries the kernel's generator, so an open after its
  restore draws the first run's epoch on a kernel before 5.18, under a
  hypervisor without VM Generation ID, or before the vmgenid notification is
  handled (KELWNVMFORK:88-89, :115-118; KEVMFORK:6-10; KEVMGENID:21-22,
  :28-31). The epoch key repeats, and every nonce under it. No cell exists
  before the open, so no hardware counter on a cell reaches that draw. Whether
  a target's kernel and hypervisor deliver the reseed is its entropy source,
  which `K13`'s target declaration states, as `K18`'s Q9 sends it
  (`docs/arcs/parts/crypto-primitives-K18.md:314`).

### What a repeat costs

| event | what is lost | source |
|---|---|---|
| two messages sealed under one key and one counter | equality of the two inputs up to the first differing block, and the bitwise difference of that block; at Π = 1 a block carries up to 168 B of plaintext, so a radio packet's first differing block is exposed as a difference | KEYAKV2:1081-1090; FD-95 §3 (`records/findings.md:3637`) |
| the same, where one of the pair is a cover packet whose plaintext an observer can predict | that block of the other packet, in clear | the row above, read against §9's cadence (`.planning/REACH-MODEL.md:583`) |
| either case, for integrity and the key | nothing: the tag claims and the key stand | KEYAKV2:1094-1096 |
| a forgery accepted | the keystream of the forged path, so the genuine packet under the same key, nonce and metadata prefix is exposed; a session under a fresh nonce is untouched | FD-95 §3 (`records/findings.md:3637`) |
| one counter value used under many keys | exhaustive key search erodes by log2 of the key count; at a 32 B key it stays above 128 bits | KEYAKV2:1052-1058; `docs/arcs/parts/crypto-primitives-K23.md:170-171` |
| a nonce derived from content, `KC15`'s form | equality of two seals of equal key, binding and content, and the misuse leakage above if two different contents derive one nonce, at birthday odds over the nonce's length | KEYAKV2:1082-1085; F48 at `.planning/KEY-STALL-AUDIT.md:76` |

### The key's budget

Each epoch key carries two counts, held in its cell at the sender and in the
receiver's table, and the key stops when either reaches its cap.

- **The counter's range.** 64 bits, refused at the top and never wrapped. At
  §9's 10 ms slot one direction spends 100 values a second busy or idle, so the
  range lasts about 5.8 × 10^9 years; the standing rate never reaches it, and
  the refusal is there so no arithmetic wraps silently.
- **Failed verifications.** FD-95's bound is `S/2^τ`, with `S` the forgery
  attempts over the key's life, and the deployed profiles cap `S` per key
  (`records/findings.md:3635`). The cap is the forgery probability the profile
  accepts per key times `2^τ`. At an 8 B tag, 2^-50 gives 2^14 and 2^-32 gives
  2^32. Under R2 a key that hits its cap ends its epoch and the next open draws
  another. On `K47`'s Shape C a foreign frame reaches the tag check only on an
  identifier match, about one in 240 at its working values
  (`docs/arcs/parts/crypto-primitives-K47.md:205-207`), so 2^14 failures cost a
  forger about 4 × 10^6 frames, roughly eleven hours at one frame per 10 ms
  slot. A genuine frame corrupted by noise whose identifier survives counts as a
  failure too, and how often that happens on the target radio is `unmeasured`. ⚑ *2026-11-22, CP-101: `records/author-calls.md:683` ruled 2^-50 per key on the canonical profile, set per profile, which gives the 2^14 above at an 8 B duplex tag. The receiver's count is a handle a receiving entry takes, and the cap per mode and tag is §7 item 5*

### The sites

| site | nonce | where it is held |
|---|---|---|
| a link or route packet | one token per packet from the sending direction's cell | `K47` carries its value on air |
| a batch of items in one session | one token per batch | `K19` (`docs/arcs/crypto-primitives-arc.md:220`) |
| a message run from the keyed snapshot | one token after the snapshot | `K44` (`:700`); the snapshot is per epoch key |
| the at-rest lock | derived from key, binding and content, no counter | `key-custody/KC15`, priced above. ⚑ *2026-11-22, CP-101: the row stands under `records/author-calls.md:682`, its construction the open fork at `:736`; the table gains a parcel's payload under ChaCha20-Poly1305 and the open of a derived key, §7 item 7* |

## 5. The call

- **Chosen:** Shape C with R2, recommended to the author for its second half. ⚑ *2026-11-22, CP-101: R2 ruled for a wire session at `records/author-calls.md:682` (2026-10-14)*
  Shape C is the one form the tree builds today that hands each value out once
  without a linear record or an export control: the cell holds the count, the ⚑ *audit 2026-11-22: since `E242` both shapes rest on `N54` alone; the call stands on the ground §8 FIX 2 states*
  token is a bare `porttype`, and the seal names no nonce. R2 removes durable
  state from the counter's life, so neither the missing barrier (P2) nor the
  undetectable rollback (open edge 20) reaches it, and it gives each epoch its
  own failure budget. R1 needs a barrier the backend lacks and still repeats on
  any rollback of the file, so it is the weaker form and the design does not
  offer it as a stand-in. R2's epoch frame is an idea the tree does not hold for
  a link, so the restart rule goes to the author, Q2. ⚑ *2026-11-22, CP-101: ruled, §7 item 1*

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Misuse-resistant mode, or a counter structurally enforced? | RESOLVED | the counter. `records/author-calls.md:639` fixes the mode and KEYAKV2:1081 states its loss on a repeat. ⚑ *2026-11-22, CP-101: read the duplex alone until this line. ChaCha20-Poly1305 seals a parcel's payload (`records/author-calls.md:696`) and is no misuse-resistant mode either: a repeat gives the XOR of the plaintexts and one one-time key twice (RFC8439:1430-1433), so the counter holds for it too; §7 items 4 and 6* |
| 2 | Across a restart, does the counter rest on an epoch drawn at every open, with the counter in RAM only (R2), or on a reserved mark written to disk (R1)? | RESOLVED ⚑ | R2 puts 16 B of epoch on air per open and needs the entropy crossing; R1 needs a durability barrier the backend lacks (P2) and repeats on any rollback of its file (open edge 20). ⚑ FD-97 §3: R2 repeats its epoch on a VM image restored before the open where the kernel has not reseeded, and R1 repeats on every whole-VM restore, whose image carries the file (the run's reading). Recommended: R2. ⚑ *2026-11-22, CP-101: RESOLVED, read NEEDS-AUTHOR until this line. `records/author-calls.md:682`, ruled 2026-10-14: a wire session takes a fresh epoch per open (R2), its counter within the boot; a seal at rest takes a nonce derived from content and context; a persistent mark only on a hardware tier with a forward-only counter; §7 items 1 and 8* |
| 3 | What forgery probability per key does the canonical profile accept, which sets the cap on failed verifications? | RESOLVED ⚑ | FD-95 §2: SP 800-232 caps at 2^32 for a 64-bit tag, which is 2^-32 per key; OSCORE caps at 2^14, which is 2^-50, the CFRG draft's target. Recommended: 2^-50 on the canonical profile, set per profile. ⚑ *2026-11-22, CP-101: RESOLVED, read NEEDS-AUTHOR until this line. `records/author-calls.md:683`, ruled 2026-10-14: 2^-50 per key on the canonical profile, set per profile, a harder profile free to set it lower later; §7 item 5* |
| 4 | The in-program home | RESOLVED | Shape C, the call above; the cell pattern is `lib/ports/pool.port:27` and a bare `porttype` is linear (`lib/surface/parse.chiral:705-707` ⚑ *audit 2026-11-22: `:812`; the token is a linear record over a bare `porttype` (§8)*) |
| 5 | Does a cell cross a fork? | RESOLVED | no: a child holds no parent cell and opens its own, since a copied cell repeats every value (KEYAKV2:1081). No port names a fork today (`lib/ports/process.port`); the mechanism is the SPEC's ⚑ *audit 2026-11-22: and today no cell reaches a child that runs program code: the backend's one forking crossing, `nb-spawn-in-pty`, runs no surface code in the child and execs or exits (`lib/lowering/tal/sys.chiral:854-866`). A port that names a fork owes this rule* |
| 6 | A memory image restored with its cell, or a VM image restored before the open | DEFERRED(`key-custody/KC68`, `KC70`; the post-restore draw to `K13`) | a named limit under every shape; refused only by a hardware counter (`docs/definitions/open-edges.md:643-646`). ⚑ The row named the first half only. FD-97 §3 adds the second: an open after a restore the kernel has not reseeded draws the first run's epoch (KELWNVMFORK:88-89; KEVMGENID:21-22), and no hardware counter reaches that draw. The target declaration states whether its kernel and hypervisor reseed |
| 7 | The receiver accepting each nonce at most once | DEFERRED(`K47`) | its table is the replay window (`docs/arcs/parts/crypto-primitives-K47.md:195`); FD-95 §3 states the need |
| 8 | The epoch's frame on air and a receiver's recovery after its own restart | DEFERRED(`K47`) | how a value crosses the air is `K47`'s (`docs/arcs/parts/crypto-primitives-K47.md:274-277`) |
| 9 | The lock's derived nonce | DEFERRED(`key-custody/KC15`) | the price is in §4; the arrangement owes its evidence under `records/author-calls.md:621` |
| 10 | The token indexed by its key's term | DEFERRED(`K36`) | `K36` carries the index; a concrete index does not lower today (GAP-29, `records/lenses/gaps.md:397`). ⚑ *2026-11-22, CP-101: RESOLVED, read DEFERRED until this line. `K36` is `E214`, specced; the token takes a fresh erased index per open on `E214`'s callback form, §7 item 3* |
| 11 | The per-key data budget from the duplex's bound | DEFERRED(`K19`) | the bound's terms are the module's (`docs/arcs/parts/crypto-primitives-K3.md:313`) |

NEEDS-AUTHOR sets `status: blocked`. Q2 and Q3 earn rows in
[[records/author-calls]], which this run does not write. ⚑ *2026-11-22, CP-101: they are `records/author-calls.md:682` and `:683`, both ruled; no question stays NEEDS-AUTHOR, so `status: draft`*

**Boundaries.**
- **`K47`** takes the token's value as given and owns the decode, the window,
  the resynchronisation, the replay window and the epoch's frame. `K30` owns
  the cell, the token, the epoch, the budget, and the rule that the seal names
  no nonce.
- **`K19`** owns the seal entry that consumes a token, the session, the batch
  and the data budget its bound sets. It takes a token where the built AEAD
  takes a nonce.
- **`K36`** owns the key-and-context index. That index equates terms and
  leaves bytes unchecked (`docs/arcs/crypto-primitives-arc.md:237`), and a
  nonce repeats over bytes, so uniqueness stays here; the token may carry
  `K36`'s index once GAP-29 lowers it.

## 6. The mint packet

- **Elements:** one. The cell, the token, the epoch and the budget constrain
  each other: the epoch makes a second open safe, and the budget lives in the
  cell.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/crypto-primitives-arc.md:14`), so the mint takes the next free
  number tree-wide.
- **Catalog row:** ⚑ *audit 2026-11-22: the audited row, the one `pack.py --mint` reads, since it reads §6 alone; it replaces both the 2026-10-04 row and §7 item 10's (§8, FIX 10)* ⚑ *2026-11-23, CP-107: minted as `E414` (`docs/elements/catalog.md:845`); the row is history*
  `| E<NN> | **The nonce cell: under each key either keyed mode seals with, the session value is handed out once and no seal names it.** A port holds a per-open counter cell in the runtime and no key bytes; a crossing advances it and returns a linear token, a record indexed by its open and its mode over a bare porttype with its constructor kept, which that mode's seal consumes in place of a nonce: the counter as 8 B little-endian in the duplex's N, and a 12 B ChaNonce of four zero bytes then the counter as 8 B little-endian for ChaCha20-Poly1305. A sending open on a long-lived key takes a 16 B epoch its one caller draws through E215's cap and derives the epoch key; a sending open on a derived key spends a parent token in its context and draws nothing; a receiving open takes received bytes and gives a failure-cap handle and no cell. Each key carries a 64-bit range and a cap on failed verifications from 2^-50 per key, and stops at either. | Not built | Keyak v2 Motorist nonce requirement and misuse leakage (KEYAKV2); RFC 8439 nonce rule and byte order (RFC8439); keyed-duplex tag bound and deployed failure caps (FD-95); ChaCha20-Poly1305 forgery bound (FD-102) (\`SPEC\`) | SH |`
- **Ledger row:** ⚑ *audit 2026-11-22: the audited row, read by `pack.py --mint` as the catalog row above is* ⚑ *2026-11-23, CP-107: minted as `E414` (`docs/elements/ledger.md:667`); the row is history*
  `| E<NN> | nonce-cell | design | a per-open counter cell behind a crossing, handing out linear tokens indexed by open and mode, each a record over a bare porttype with its constructor kept; a sending open by a caller-drawn epoch on a long-lived key or by a parent token on a derived key, a receiving open with no cell; a range and a failure cap per mode | E206, E214, E215, E242, E243, K47, N2, N54, N91 | SH |`
- **Size:** one `.port` file of about 30 lines, on the basis of
  `lib/ports/pool.port`'s 31; three or four TAL functions in
  `lib/lowering/tal/sys.chiral`, about 100 to 160 lines, on the basis of the
  pool crossings beside `:1014`; one module of 60 to 100 lines for the epoch
  derivation and the budget; a gate of 80 to 120 lines. All `unmeasured`. ⚑ *2026-11-23, CP-107: history since the mint. The tree holds no C runtime, so the cell's far side is hand-TAL `TIFn`s below the checker until `E410` types them; `E414`'s SPEC measures seven crossings, six `TIFn`s and one `nb-id` peel, about 330 lines in step 1 and 520 in step 2, and step 3 small (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:73-74`, `:249`, `:321`, `:345`)* The
  gate carries two tokens from one cell differing, a duplicated handle still
  yielding distinct values ⚑ *audit 2026-11-22: read "a cell used twice refused at load"; a handle cannot be duplicated (§8, probe 10)*, two opens of one link key yielding distinct epoch
  keys, the range refused at its top, the failure cap stopping the key, and
  three mutants: a `next` that returns before it advances, an open that skips
  the epoch draw, and a cap compared off by one.
- **Waits on:** Q2 and Q3; `native-protocol/N2`'s entropy crossing and `K18`;
  `K19`'s seal entry; `K4`'s derivation at 24 rounds. ⚑ *2026-11-22, CP-101: Q2 and Q3 are ruled; `K18` is `E215`, `K19` is `E244`, and `K4`'s derivation is `E206`'s `derive` under `E207`'s `d-epoch` (`docs/elements/specs/E207-domain-separator-SPEC.md:279`); the waits in full are §7 item 10*. ⚑ *2026-11-23, CP-107: the opens derive under `d-epoch-mode m` and `d-child m`, two `DeriveUse` arms `E207` gains by revisit (§9); `d-epoch` stays the compartment's* ⚑ *audit 2026-11-22: and `enforcement/N54` for the token's and the cell's kept constructors, `enforcement/N91` for the raw port's importer list and the epoch open's one caller, `E242` (built) for the linear records, and `E243`'s gate for an entry naming a concrete mode index (§8)*
- **Related:** [[arcs/crypto-primitives-arc]], [[records/findings]] FD-86,
  FD-94 and FD-95, [[definitions/open-edges]] edge 20.

## 7. Revisit against the E246 SPEC, 2026-11-22

`revisit`, CP-101. **Trigger:** `docs/elements/specs/E246-one-time-key-key-material-SPEC.md`
(`status: audited`). Its step 4 spends one token of this row in `otk-chacha0`
(`:229-234`) and its step 5 takes this row's failure-cap handle (`:247-252`).
`docs/arcs/parts/crypto-primitives-K58.md:854-860` puts the AEAD's part 5 after
that step, and `docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:631`
puts ChaCha20's step 4 after part 5, so this row is a wait on that path. Read
beside `docs/elements/specs/E215-randomness-discipline-draw-happens-once-SPEC.md`
and `docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md`.
**Verdict: AMEND.** Shape C with R2 and the one element stand. Both questions
are ruled, so the design is `status: draft` and goes to its audit. The
obligation covers the second keyed mode; the token carries its open's index; an
open on a derived key spends a parent token where an open on a long-lived key
draws; the value gets a byte form per mode; the receiver's count becomes a
handle with a cap per mode.

### 1. The two questions

| question | row | state |
|---|---|---|
| Q2, the restart rule (`:287`) | `records/author-calls.md:682` | ruled 2026-10-14, a direction on the session's reframing. A wire session takes a fresh epoch per open (R2), its counter held within the boot; a seal at rest takes a nonce derived from its content and context, the SIV pattern; a persistent mark only on a hardware tier with a forward-only counter. Provisional on a research run, which FD-128 (`records/findings.md:4266`) returned confirming, with three refinements |
| Q3, the failure probability (`:288`) | `records/author-calls.md:683` | ruled 2026-10-14: 2^-50 per key on the canonical profile, set per profile; a harder profile may set a stricter bound later |

Four open rows touch the design and none blocks it.
`records/author-calls.md:695` (`unreviewed`) asks which position class a link
open sits at; both its options keep the epoch draw legal, and `E215`'s
`per-open` fixture passes under either answer to `:829`
(`docs/elements/specs/E215-randomness-discipline-draw-happens-once-SPEC.md:304-320`).
It is `K33`'s. `:736` (`unreviewed`) asks which construction carries a seal at
rest under a derived nonce, which is `key-custody/KC15`'s site. `:829`
(`unreviewed`) keeps "counters as nonces" under both its options. `:738`
(`unreviewed`) sets `E244`'s start-tag flag and moves no token
(`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:195-208`).

### 2. What E246 asks of the token

| E246 asks | where | this design | reading |
|---|---|---|---|
| one token of this row, spent by `otk-chacha0` in `crypto/otk` | `:229-230` | a `next` crossing on the key's cell returns it (`:162-165`) | agrees |
| a bare linear `porttype` | `:89` | `:165` | agrees; item 3 adds an index, on `lib/ports/pool.port:13`'s indexed form ⚑ *audit 2026-11-22: that form takes no `KeyIx` index (§8, probe 2); the token is a linear record over a bare `porttype`, and `E246`'s "bare" owes that* |
| reading the nonce consumes the token; the read is a crossing, so `otk-chacha0` is an effect | `:89`, `:230-234` | `:166-167`, `:171-172` | agrees |
| the nonce returned as a `ChaNonce` | `:232` | a 64-bit counter, no byte form | the design was short; item 4 |
| the receiver takes a received `ChaNonce` and no token | `:250-252` | the receiver's acceptance at most once is `K47`'s (Q7) | agrees |
| a failure-cap handle `otk-chacha0-open` takes | `:247-252` | the count sat in the receiver's table (`:243-244`) with no handle | the design was short; item 5 |
| the session key a `ChaKey` "under its index `i`" | `:229-230` | a token named no key (Q10 at `:295`) | both short; item 3 ⚑ *audit 2026-11-22: `E253`'s `ChaKey` carries no index (`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:194`), so `otk-chacha0` takes `E214`'s `(Key j)` and the token at `j`, and builds its `ChaKey` from `key-bytes` inside `crypto/otk`* |

The SPEC is right on the token's linearity, its minter, its consumer and the
crossing. It is short in one place. `otk-chacha0` takes a `ChaKey` and a token
with nothing tying one to the other, so a token from one key's cell spends
under a second key whose own cell hands out the same value, a repeat. Item 3
gives the tie, and `E246` step 4 owes the key's index.

### 3. The token carries its open's index

Two opens of one link key derive two epoch keys under one `E214` index term,
`kd i d-epoch` ⚑ *2026-11-23, CP-107: `kd i (d-epoch-mode m)`, the mode now in the term; two opens in one mode still share it (§9)* (`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:156-158`;
`docs/elements/specs/E207-domain-separator-SPEC.md:279`), and each cell counts
from zero. A token indexed by that term spends under the other open's key at a
value that key's cell also hands out. So each open introduces a fresh erased
index by callback, on `with-root`'s form
(`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:184`): the
callback receives the key as `(Key j)`, the cell as `(NonceCell j)`, and each
`next` returns `(NonceTok j)`, with `j` erased and named by nothing outside the
callback. A seal entry takes `(0 j KeyIx)`, the key at `j` and a token at `j`. ⚑ *audit 2026-11-22: and the token's mode, `(NonceTok j m)`, each mode's entry naming its own arm (§8, FIX 6).*
A callback generic over an erased `KeyIx` lowers (`records/lenses/gaps.md:447`).
A `porttype` indexed by a `KeyIx` term loading is `unmeasured`; the tree's one
indexed `porttype` takes an `I64` (`lib/ports/pool.port:13`). The SPEC probes
it first. Q10 resolves here: `K36` is `E214`, specced, and uniqueness over ⚑ *audit 2026-11-22, measured (§8): it does not load. `(porttype NonceTok (i KeyIx))` fails `load: unknown name KeyIx` (probe 2), since `load-source` installs every `porttype` against the base environment before any `data` name exists (`lib/module/load-batch.chiral:103`; `lib/surface/parse.chiral:1552`). The design builds on `(data NonceTok ((i KeyIx) (m NonceMode)) (ntk (1 h RawTok)))` over a bare `(porttype RawTok)`, and the cell the same over `RawCell`: that form loads and runs through a callback generic in `j` (probe 4, exit 3), a token of one index refused under a key of another (probe 7, `load: type mismatch`; its twin, probe 8, exit 3). Rewrapping a token at another index loads (probe 9), so the tie holds once `enforcement/N54` keeps `ntk` and `ncl`, the rung `E214`'s `key` and `kr` already rest on.*
bytes stays this row's (`:309-312`).

### 4. The value's byte form in each mode

The token's value is the 64-bit counter. Each mode's entry encodes it.

| mode | nonce | encoding | source |
|---|---|---|---|
| ChaCha20-Poly1305 | `ChaNonce`, exactly 12 B (`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:195`, `:200`) | a 4 B fixed part of zero, then the counter as 8 B little-endian | RFC8439:996-1006: the nonce unique per key and never random, a counter named as a good way, and a 32-bit constant ahead of a 64-bit value, per sender where several share a key. Under R2 each sending direction opens its own cell under its own epoch key, so the fixed part separates nothing and is zero ⚑ *audit 2026-11-22: the RFC fixes the constant-first layout and leaves the 64-bit part's byte order to the protocol. Little-endian is this design's choice: ChaCha20 reads nonce words little-endian (RFC8439:424-427), and the AEAD's length fields are 64-bit little-endian (RFC8439:1149-1150)* |
| the keyed duplex | `v` in N = `enc(u) ‖ v` | the counter as 8 B | `docs/arcs/parts/crypto-primitives-K19.md:187-191` ⚑ *audit 2026-11-22: that span sizes `v` at "a 16 to 24 B value" (`:191`) and fixes no byte order. Under a per-open key the counter alone is `v`: 8 B, little-endian as the ChaCha20 row, so one function encodes the counter for both modes. `K19`'s line owes the correction*; the core takes N of 0 to 150 B (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:120`); the SUV must be secret and globally unique (KEYAKV2:173-174) |

`otk-chacha0` builds the `ChaNonce` from the token's 8 B by a total def in
`crypto/otk`, so `cha-nonce-of`'s `nr-len` arm is never reached on this path.
ChaCha20's block counter is a second counter: one nonce's blocks, block 0 the
one-time key, the stream from 1, refused at 2^32
(`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:205`, `:215`).
This row's counter picks the nonce and the two never meet. RFC 8439 §2.8.2's
sample nonce carries the fixed part `07 00 00 00` (RFC8439:1280-1284), outside
every token, which agrees with `E246` leaving the seal-side vector unbuilt
(`docs/elements/specs/E246-one-time-key-key-material-SPEC.md:372-373`).

### 5. The failure-cap handle and the cap per mode

The open of a receiving key, under the same callback, also gives
`(FailCap j)`, a linear `porttype` over a cell in the runtime. ⚑ *audit 2026-11-22: a linear record over a bare `porttype`, as the token (item 3); the stopped arm returns the handle so it can be closed* A crossing counts
one failed check and returns live or stopped; a stopped key opens nothing more,
and under R2 the sender's next open draws another epoch. `E246` step 5 takes
this handle. The cap is `records/author-calls.md:683`'s 2^-50 per key divided by
the mode's per-attempt forgery bound.

| mode and tag | forgery bound per key | cap |
|---|---|---|
| duplex, 8 B | `S/2^64`, FD-95 §1 (`records/findings.md:3633`) | 2^14 |
| duplex, 16 B | `S/2^128`, the same | 2^78 ⚑ *2026-11-23, CP-107: 2^14 at both tags. `FailCap` carries no tag length and no type ties the open's τ to the verifier's `x-seal t`, so every duplex cap is the 8 B tag's, 2^-114 at 16 B, and it binds per receiving open (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:85`, `:678`; §9 item 5)* |
| ChaCha20-Poly1305, 16 B | `q_v(ℓ+1)/2^103` plus ChaCha20's PRF advantage, FD-102 §3 (`records/findings.md:3760`), `ℓ` a query's length in 16 B blocks ⚑ *audit 2026-11-22: the associated data and the ciphertext, each padded to 16 B, before the one length block that makes `ℓ + 1` (RFC8439:1131-1153; FD-102 §3, `records/findings.md:3768`)* | `2^53/(ℓ_m+1)`, `ℓ_m` the profile's longest accepted message |

At a payload of at most 16 KiB, `ℓ_m + 1 ≤ 1025` and the cap is about 2^43 ⚑ *audit 2026-11-22: with no associated data; `⌊2^53/1025⌋`, just under 2^43*, by
arithmetic; the parcel's payload length is the profile's and `unmeasured` here.
The PRF term carries no number in any pin, so the cap bounds the hash's share
alone.

### 6. What a repeat costs under ChaCha20-Poly1305

| event | what is lost | source |
|---|---|---|
| two seals under one key and one nonce | one keystream and one one-time key for both; the XOR of the two plaintexts over their common length | RFC8439:1430-1433 |
| integrity under that repeat | `unpinned`. FD-102's bound needs a uniform one-time key per message (`records/findings.md:3760`, §1); what two tags under one Poly1305 key let a forger do is owed research | none pinned |

The duplex keeps integrity and leaks to the first differing block (§4's cost
table). This mode loses the whole common length and has no pinned integrity
claim, which is why item 9's raw stream matters.

### 7. The sites, and the open of a derived key

| site | mode | nonce | open |
|---|---|---|---|
| a parcel's payload sealed end to end | ChaCha20-Poly1305 (`records/author-calls.md:696`; `docs/arcs/parts/crypto-primitives-K58.md:551`) | one token per seal, 12 B on the wire | the key's open, by one of the two below |

A per-parcel or per-hop key cannot draw an epoch. `E215`'s law 3 refuses a draw
from either position (`docs/arcs/parts/crypto-primitives-K18.md:288-290`), and
such keys are derived with no draw (`:254`). A derived key reproduces byte for
byte (law 5), so a cell opened on it twice counts from zero twice. The design
therefore admits two opens.

- **An epoch open,** on a long-lived key at a per-open or per-pairing position:
  R2 as ruled, one public draw of 16 B ⚑ *audit 2026-11-22: taken as an argument from its one caller, which draws it through `E215`'s cap; the open's reach is that caller alone, by `enforcement/N91`'s importer list or `N54`'s kept def as `E246` keeps its kernel (`docs/elements/specs/E246-one-time-key-key-material-SPEC.md:86`), and a gate row convicts a path to the open that spends no draw* and the epoch key derived under
  `d-epoch`. ⚑ *2026-11-23, CP-107: under `d-epoch-mode m`, tag 72, the mode in the label and the 16 B epoch the whole context; `d-epoch` stays the compartment epoch key's, which has no mode (`docs/arcs/parts/crypto-primitives-K64.md:186`); §9 item 1*
- **A child open,** on a key derived from a parent key with a parent token's
  value in its derivation context. The parent's cell hands each value out once,
  so each child key is fresh and its cell starts at zero. It spends the
  parent's token and draws nothing. KEYAKV2:101 is the precedent: a key unique
  to its session needs no nonce. ⚑ *2026-11-23, CP-107: the parent is a `(Node p)`, since only a `Node` derives (`docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:176-177`); the epoch open's parent form hands it out beside a cell at `nm-parent`, and the child derives under `d-child m`, tag 73, with the parent token's 8 B as the whole context (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:83`); §9 items 1 and 2*

An open of any other kind does not exist in the port. ⚑ *audit 2026-11-22: item 5's receiving open is the third kind: it takes received bytes (an epoch from `K47`'s frame, or a received parent value), derives the same key and gives `(Key j)` and `(FailCap j)` and no cell, so no token at its `j` exists and no seal entry accepts its key. Each open names its mode (§8, FIX 6).* Which key seals the
payload and which parent derives it is `K35`'s and requirement 7's. ⚑ *2026-11-23, CP-107: the two arms' names, tags and field are this design's (§9 item 3); which node of the tree feeds the parent form stays `K35`'s and requirement 7's*

### 8. Where the counter lives across a restart

- **The design:** R2, the counter in RAM and nothing durable (`:197-217`), ruled
  at `records/author-calls.md:682`. A restart opens a new epoch or a new child,
  so no counter value outlives its process.
- **The register root.** The ruling holds the counter "in the register root
  within the boot" (`docs/definitions/secure-datum-model.md:108-109`). The cell
  sits in the runtime's memory beside the key it counts for. A writer in that
  memory who rolls the counter back can read the key there, so the counter's
  tier is its key's custody rung and moves into registers when custody moves
  the key (`key-custody/KC94`, `docs/arcs/key-custody-arc.md:620`). No row of
  its own is owed.
- **What the tree holds for persistence.** No durability barrier:
  `grep -rln 'fsync\|fdatasync' lib/` prints nothing (2026-11-22), and under R2
  that no longer reaches the wire. The forward-only hardware counters a
  persistent mark would need are `key-custody/KC68` and `KC70`
  (`docs/arcs/key-custody-arc.md:349`, `:351`), both `open`. `key-custody/KC81`
  (`:528`) is the layered custody root and says nothing on nonces; the arc's
  nonce lines are the lock's (`:296`), the reseal's (`:340`) and its boundary
  row for this design (`:50`).
- **Owed:** the construction at rest (`records/author-calls.md:736`, `KC15`).
  `records/author-calls.md:689`'s option (a) gives a device with no kernel
  generator a reserved counter mark, R1, which `:682` admits only on a hardware
  tier with a forward-only counter; an answer of (a) carries that tier with it.
  A memory image restored with its cell, and a VM image restored before the
  open, stay Q6's limits.

### 9. ChaCha20's raw stream takes a caller's nonce

Shape C's forbids (`:173-180`) hold at the seal entries. `crypto/chacha` keeps
`chacha-xor` open to its importers, and `crypto/chacha-key` keeps `ChaNonce` and
`cha-nonce-of` open to every importer
(`docs/elements/specs/E253-chacha20-held-requirements-2-3-SPEC.md:638-649`). An
importer encrypts under a nonce it names, and a repeat there costs item 6's
loss. The duplex's raw start sits in `crypto/keyak-core` behind a named importer
list (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:250-256`).
Confining `chacha-xor` to the AEAD's module and the gates belongs to `E253`'s
step 4 and `enforcement/N91`, and is owed there.

### 10. Waits and the packet

- **Waits on:** `native-protocol/N2`'s crossing through `E215` (SPEC
  `audited`); `E206`'s `derive` under `E207`'s `d-epoch` ⚑ *2026-11-23, CP-107: under `d-epoch-mode m` and `d-child m`, which `E207` gains by revisit (§9)* (both SPECs
  `audited`); `E214`'s `KeyIx` and its callback form (SPEC `audited`); `K47`
  for the epoch's frame, the window and the receiver's recovery. `E244` step 4
  and `E246` steps 4 and 5 consume the token and the handle and wait on this
  row's build.
- **Catalog row:** ⚑ *audit 2026-11-22: superseded by the audited row at §6 (`:323`), which minting reads*
  `| E<NN> | **The nonce cell: under each key either keyed mode seals with, the session value is handed out once and no seal names it.** A port holds a per-key cell in the runtime; a crossing advances it and returns a linear, opaque token indexed by its open, which a seal consumes in place of a nonce: 8 B into the duplex's N, a 12 B ChaNonce for ChaCha20-Poly1305. An open on a long-lived key draws a 16 B epoch and derives the epoch key; an open on a derived key spends a parent token in its context and draws nothing. Each key carries a 64-bit range and a cap on failed verifications from 2^-50 per key, and stops at either. | Not built | Keyak v2 Motorist nonce requirement and misuse leakage (KEYAKV2); RFC 8439 nonce rule (RFC8439); keyed-duplex tag bound and deployed failure caps (FD-95); ChaCha20-Poly1305 forgery bound (FD-102) (\`SPEC\`) | SH |`
- **Ledger row:** ⚑ *audit 2026-11-22: superseded by the audited row at §6 (`:325`)*
  `| E<NN> | nonce-cell | design | a per-key counter cell behind a crossing, handing out linear tokens under a fresh per-open index, opened by an epoch draw on a long-lived key or by a parent token on a derived key, with a range and a failure cap per mode | E206, E214, E215, K47, N2 | SH |`
- **Gate, added to §6's:** a token of one open refused at load under another
  open's key; a child open without a parent token not constructing; the
  ChaCha20 encoding equal to a zero fixed part and the counter little-endian at
  three values; the ChaCha20-Poly1305 cap stopping the key at the profile's
  `ℓ_m`. Mutants: a child open that skips the parent token; the cap computed at
  `ℓ_m` in place of `ℓ_m + 1`. Size `unmeasured`.

**Prior art.** RFC 8439's counter rule (RFC8439:996-1006) and Keyak's SUV rule
(KEYAKV2:173-174, KEYAKV2:101) are the published forms items 4 and 7 follow;
FD-128 (`records/findings.md:4266`) carries the seal at rest and FD-102 the
cap. The fresh per-open index is the rank-2 region of Launchbury and Peyton
Jones's state threads, named from memory and unpinned; it is owed as research
only if the SPEC leans past `E214`'s own form. No query ran.

## 8. Design audit, 2026-11-22

**Verdict: PASS**, fourteen FIXes, no FLAG; `status: audited`. The flip,
`pack.py crypto-primitives/K30 --mint`, writes the arc's roster row, the
catalog and the ledger, which this audit's dispatch left to the session holding
the queue; it is the next step. It reads §6 alone, so the rows it appends are
`:323` and `:325`.

**Probes.** Ten scratch programs, one at a time, through `bin/chirality run` in
its contained cgroup at 512 MB, peak 29 MB, at HEAD `9f5c4152`. Each declares
its own `DU`, `KeyIx` and `Key` in `E214`'s form
(`docs/elements/specs/E214-key-context-index-every-keyed-SPEC.md:156-158`).
Sources stay in the session's scratch, unarchived, since this run writes one
file.

| probe | the program | the loader |
|---|---|---|
| 1 | the cell and the token as `porttype`s indexed by `KeyIx`, a seal and an open in `with-root`'s callback form | `load: unknown name KeyIx` |
| 2 | `(porttype NonceTok (i KeyIx))` alone, after `KeyIx`'s declaration | `load: unknown name KeyIx` |
| 3 | the cell and the token as records indexed by `KeyIx` over bare `porttype`s, with unbuilt raw crossings | loads; lowering stops at `extern does not lower`, the crossings this element builds |
| 4 | probe 3 over `Fd` as the raw handle, minted by `adopt-fd` and spent by `fd-close`, which lower (`lib/ports/fd.port:23`, `:33`): open, `next`, seal, close in a callback generic in `j` | runs, exit 3 |
| 5 | an outer open's token carried into an inner open's callback and sealed under the inner key | `load: type mismatch` |
| 6 | probe 5's shape, the inner open sealing its own token | `load: a closure captures a linear value into an arrow at quantity omega` |
| 7 | a def generic in two indices sealing a key at `a` with a token at `b` | `load: type mismatch` |
| 8 | probe 7 with the token at `a` | runs, exit 3 |
| 9 | a token cased and rebuilt at another index | runs, exit 3 |
| 10 | a cell taken at ω | `load: function parameter of a linear type at quantity omega` |

Probe 6 shows a token cannot reach another open's callback through an ω
callback at all, so probes 7 and 8 are the clean pair for the index. Probe 2
is structural: `load-source-batched` installs every `porttype` against the base
environment before it collects any `data` (`lib/module/load-batch.chiral:103-108`;
`load-source` the same at `lib/surface/parse.chiral:1552`), so an indexed
`porttype` takes only a built-in index such as `pool.port`'s `I64`.

**FIXes.**

1. **Citation drift, §2, §4, §5.** Eleven spans moved since 2026-10-04, each
   corrected on its line (`:66`, `:71`, `:73`, `:74`, `:75`, `:76`, `:145`,
   `:170`, `:289`, and PRB-113's two lines below).
2. **PRB-113 is FIXED** by `E242` (`:69`, `:105`, `:156`, `:177`). Shape B now
   waits on `N54` and `N53` alone, and C's token rests on `N54` too (FIX 3), so
   §5's ground "without a linear record or an export control" (`:274-275`) no
   longer separates them. The call stands on what remains: once `N54` lands
   neither shape admits a repeat the other refuses, C is what `E244` step 4 and
   `E246` steps 4 and 5 consume (`docs/elements/specs/E246-one-time-key-key-material-SPEC.md:89`,
   `:229-234`), and C keeps the count out of every program value, so no value a
   program holds or reads back from a file seeds a cell. That is a reading of
   the tree, and no fork.
3. **The index form** (`:165`, `:381`, `:405`, `:409`). The indexed `porttype`
   does not load (probes 1, 2). The token is
   `(data NonceTok ((i KeyIx) (m NonceMode)) (ntk (1 h RawTok)))` over a bare
   `(porttype RawTok)`, the cell `NonceCell` the same over `RawCell`, `next`'s
   result `(NextR j m)` holding both: linear by `E242`, measured to load, lower
   and refuse a cross-index seal (probes 4, 7, 8). The tree's precedent is a
   record holding a `porttype` at quantity 1 (`lib/ports/pool.port:15`,
   `lib/protocol/grid.chiral:28-30`). A token rebuilt at another index loads
   (probe 9), so `enforcement/N54` keeps `ntk` and `ncl` in the nonce module.
   That is the rung `E214`'s `key` and `kr` rest on, so the token's tie is
   never weaker than the key it ties to; a loader change admitting a `KeyIx`
   index on a `porttype` would buy nothing while `(key b)` can be built at any
   index. The raw `porttype`s have no constructor, and their crossings are kept
   to the nonce module by `enforcement/N91`, as `E244`'s core is
   (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:250-256`).
4. **The cell is linear** (`:109`, `:168`, `:332`). A handle cannot be
   duplicated (probe 10); it threads through `next`. The gate row "a duplicated
   handle still yielding distinct values" becomes "a cell used twice refused at
   load".
5. **The cell holds no key** (`:163`). The tie is the index, so the cell holds
   the counter, and a receiving cell the failure count.
6. **One open, one mode** (`:405`, `:483`). `E214`'s `(Key j)` is one type for
   both modes, so a key's tokens could feed the duplex's `start` and
   `otk-chacha0` alike, one key under two byte forms. Each open names its mode
   from `(data NonceMode () (nm-duplex) (nm-chacha))` ⚑ *2026-11-23, CP-107: three arms, `nm-parent` the third, declared in `crypto/domain` so the label's encoder cases over it (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:265`); §9 item 1*; the token and the cell
   carry it, and each mode's entry names its own arm, a concrete index that
   lowers since `E243` steps 1 and 2 (`docs/arcs/parts/crypto-primitives-K36.md:68`).
   The epoch open puts the mode byte in `derive`'s context, so two modes never
   share key bytes. ⚑ *2026-11-23, CP-107: the mode rides in the label, `d-epoch-mode m` and `d-child m`, by the configuration rule (`docs/arcs/parts/crypto-primitives-K23.md:196`), as `docs/elements/specs/E207-domain-separator-SPEC.md:961-978` decided; the context holds the epoch or the parent value alone; §9* Named limit: `E244`'s tokenless `tag` and `name` take a key
   with no token, and the key's mode is in no type; that is `E214`'s and
   `E244`'s to state.
7. **Byte forms** (`:418`, `:419`). `docs/arcs/parts/crypto-primitives-K19.md:191`
   sizes `v` at 16 to 24 B, and §7 cited it for 8 B. Both modes take the counter
   as 8 B little-endian: ChaCha20 as `00 00 00 00 ‖ le64(n)`, whose word 13 is
   zero and words 14 and 15 the counter's halves (RFC8439:424-427,
   RFC8439:996-1006); the duplex as `v = le64(n)` in `N = enc(u) ‖ v`, inside
   the core's 0 to 150 B (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:120`).
   With FIX 6 no key sees both forms. Two keys sharing a counter value is the
   multi-target case §4 prices at a 32 B key (`:238`).
8. **The cap's arithmetic** (`:444`, `:446`). Redone from the pins. Duplex:
   `S/2^τ ≤ 2^-50` gives `S ≤ 2^14` at τ = 64 and `2^78` at τ = 128 (FD-95 §1,
   `records/findings.md:3633`; the 2^14 is OSCORE's at `.planning/sources/OSCOREKEYLIM.txt:264-266`).
   ChaCha20-Poly1305: `q_v(ℓ_m+1)/2^103 ≤ 2^-50` gives `q_v ≤ 2^53/(ℓ_m+1)`
   (FD-102 §3, `records/findings.md:3768`, DGGP's Theorem 4.1 with
   ε(ℓ) = 2^25(ℓ+1) at t = 128). `ℓ_m` counts the padded associated data and
   the padded ciphertext in 16 B blocks (RFC8439:1131-1153). At 16 KiB and no
   associated data the cap is `⌊2^53/1025⌋`, just under 2^43. Every cap has a
   pinned bound; the PRF term has no number in any pin, a limit §7 item 5
   already states, so no research is owed for the cap.
9. **The epoch draw** (`:198`, `:475`). `E215`'s law 2 bars a crypto module
   from the entropy registry (`docs/arcs/parts/crypto-primitives-K18.md:286-287`;
   `docs/elements/specs/E215-randomness-discipline-draw-happens-once-SPEC.md:135-141`),
   so the open takes its 16 B as an argument. Plain `Bytes` can be passed
   twice, which would repeat the epoch key and every nonce under it, so the
   open's reach is its one caller, which draws through `E215`'s cap per open:
   `enforcement/N91`'s importer list or `N54`'s kept def, the two forms `E246`
   names for its kernel
   (`docs/elements/specs/E246-one-time-key-key-material-SPEC.md:86`). Gate row:
   a fixture importing the epoch open from outside that list fails to load;
   mutant: the list widened.
10. **The receiving open** (`:434`, `:483`). Item 5 had a receiving key's open
    and item 7 said two kinds exist. A receiving open with a cell would count
    from zero under the sender's key. It is the third kind: received bytes in,
    `(Key j)` and `(FailCap j)` out, no cell, so no token at its `j`
    exists. Gate row: a seal under a receiving open's key does not construct.
11. **The restart rule's fourth case.** Below.
12. **The fork** (`:75`, `:290`). Q5's mechanism today: the backend's one
    forking crossing runs no surface code in the child
    (`lib/lowering/tal/sys.chiral:854-866`); a port that names a fork owes the
    rule.
13. **The mint packet** (`:322-325`, `:337`, `:533`, `:535`). `pack.py`'s mint
    reads the first two `| E<NN> |` rows inside §6 (`tools/pack/pack.py:1385-1391`),
    which were the 2026-10-04 rows; §7 item 10's rows would never have minted.
    §6 now carries the audited rows, and the waits gain `N54`, `N91`, `E242`
    and `E243`.
14. **The position sweep**, check 6. Below.

**Uniqueness, attempted.**

| attempt | refused by |
|---|---|
| copy a token | linear record, `E242` (`docs/elements/ledger.md:495`). CWE 323's pinned incident is this case: "reuses a nonce/key pair when an object is cloned" (CVCWECSV:281) |
| copy the cell | linear (probe 10) |
| spend a token under another open's key | the index (probe 7; twin probe 8) |
| carry a token into another open's callback | the ω callback refuses the capture (probe 6) |
| rebuild a token at another index, or build one | `N54` keeps `ntk`; the raw `porttype` has no constructor and `N91` keeps its crossings. Open today (probe 9) |
| spend a token under the other mode | the mode index (FIX 6) |
| two opens of one long-lived key | two draws, kept to the one drawing caller (FIX 9); collision at about 2^64 opens (`:213-214`) |
| two child opens from one parent value | the child open consumes the parent token |
| a receiving open seals | no cell (FIX 10) |
| fork | no port names one (`lib/ports/process.port`); the backend's fork runs no surface code in the child (FIX 12) |
| restart | nothing durable under R2; every cell starts at zero under a key no earlier cell counted under |
| a counter that wraps | refused at 2^64 − 1 inside the crossing, at the word's full width (Shard 7 below) |
| a token outliving its key or its cell | no repeat: its value was handed out once, and no other cell counts under its key; it leaves its callback only beside that key at the same erased `j` |
| a VM image restored before the open; a memory image with its cell | Q6's limits: `K13`'s target declaration; `key-custody/KC68`, `KC70` |
| a caller-named nonce at `chacha-xor` | §7 item 9, owed to `E253` step 4 and `enforcement/N91` |

**The restart rule against `records/author-calls.md:682`.** A wire session
re-keys: the epoch open. A seal at rest takes a derived nonce: `KC15`'s site,
outside this element (`:269`). A persistent mark only on the forward-only
hardware tier: no open resumes from a mark, and a hardware-tier open would be
a fourth kind arriving with `KC68` or `KC70`, as `records/author-calls.md:689`
option (a) would need. A software counter persisted to a file is refused by the
port's surface: no crossing sets a cell's count or takes a stored mark, so a
counter value a program reads off a `ChaNonce` and writes to disk reaches no
cell. Gate row: the port's census lists every crossing and none takes a count.

**`E215`.** The epoch open sits at a per-open or per-pairing position
(`docs/arcs/parts/crypto-primitives-K18.md:253`), its draw in the caller, read
by law 3 against `K33`'s declaration
(`docs/elements/specs/E215-randomness-discipline-draw-happens-once-SPEC.md:304-320`);
`records/author-calls.md:695` keeps it legal under both options. The child and
receiving opens draw nothing (`docs/arcs/parts/crypto-primitives-K18.md:254`).
No draw sits at a per-parcel or per-hop position. It agrees, after FIX 9.

**Position sweep, check 6.** The row designs a crossing, Shard 7 of
[[banks/attack-position]] (`docs/banks/attack-position.md:224-263`). Shard 9
falls away after FIX 5: the cell holds a counter that crosses the air in
clear (`K47`) and no key byte.

| class | CWE | held by |
|---|---|---|
| a nonce reused under one key | 323 | this design: the uniqueness table above |
| an extern declared at a type other than what its routine does | 686, 843 | `E262`'s fixed-type table for compiler-known names; `enforcement/N70` for the raw crossings |
| a handle forged from an integer | 822, 843 | the raw `porttype`s have no constructor and no `adopt` crossing; `N91` keeps the crossings; `N54` keeps the wrappers |
| an argument truncated at the crossing | 197, 681 | the counter crosses at a full 64-bit word, refused at 2^64 − 1 inside the crossing, encoded by `le64` of the word's bits; the SPEC names the width |
| an error read as a value | 393, 252 | the range's end and the cap's stop are sum arms; no exit code or errno carries them |
| a result built at the wrong tag | 843 | `lowering-and-emit/LE41`: tags read from the declaration at emit |
| a call the effect row did not grant | 862 | each crossing is `=>` (`E39`) |
| an error arm consuming a handle without closing it | 772, 775 | the stopped arm returns the cell or `FailCap` handle for its close crossing, which zeroes the cell ⚑ *2026-11-23, CP-107: which writes the refusing state, −1 into a counter cell and the cap into a failure cell, so a stale or forged handle meets the end; a zeroed counter would read as a fresh cell at 0. The stopped arms carry `CellDead` and `CapDead`, typed apart from live handles (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:81-82`)* |
| a value read twice from shared memory | 367 | the cell is private runtime memory, never `pool-create`'s `MAP_SHARED` mapping; the SPEC states the allocation |
| the kernel writing past or into a cell; a string's terminator; every descriptor row | 787, 471, 170, 772 | not reached: no syscall, string or descriptor crosses this port |

**Charter.** 1: every cited span was opened at HEAD; eleven moved (FIX 1) and
two said other than claimed (`K19:191`, FIX 7; §6's rows, FIX 13). 2: no
phantom; nothing under `lib/` holds a per-key counter, and no bank names one
(`:46`). 3: shapes A, B, C and R1, R2 are distinct, and misuse resistance is
settled by `records/author-calls.md:639`; FIX 2 re-grounds the call. 4: Q2 and
Q3 cite their rulings; every DEFERRED names a minted element or a roster row.
5: band `UNASSIGNED`, the arc holding none (`docs/arcs/crypto-primitives-arc.md:14`);
one element, its parts constraining each other (`:316-318`); the packet can be
specced now against audited SPECs, and the build waits as listed. 6: swept.

**Prior art.** RFC 8439's counter rule and byte order (RFC8439:996-1006,
RFC8439:424-427), Keyak's SUV rule (KEYAKV2:173-174, KEYAKV2:101), FD-95 and
FD-102 for the caps, FD-128 for the seal at rest, and CWE 323 with its pinned
incident (CVCWECSV:281). Query run over `records/findings.md` headings:
"nonce" (FD-72, FD-86, FD-95, FD-99, FD-115, FD-127, FD-128, FD-132, FD-133;
none prices a per-open counter cell beyond those cited). The record over a
bare `porttype` is the tree's own form, so nothing new is owed.

**Owed in other files.**
- `docs/elements/specs/E246-one-time-key-key-material-SPEC.md:89`: the token
  is a linear record over a bare `porttype`, its constructor kept by `N54`.
- `docs/elements/specs/E246-one-time-key-key-material-SPEC.md:229-230`:
  `otk-chacha0` takes `(Key j)` and `(NonceTok j nm-chacha)`, building its
  `ChaKey` from `key-bytes`; and step 5 (`:247-252`) takes `(FailCap j)`.
- `docs/arcs/parts/crypto-primitives-K19.md:191`: `v` is the counter, 8 B
  little-endian.
- `docs/arcs/enforcement-arc.md:1698` (`N91`) and `:608` (`N54`): `K30` as a
  consumer.

## 9. Revisit against the domain separator SPEC's re-audit, 2026-11-23

`revisit`, CP-107. **Trigger:** `docs/elements/specs/E207-domain-separator-SPEC.md:961-978`,
inside that SPEC's §9 (`:874-994`), `audited`. It decided by the configuration
rule (`docs/arcs/parts/crypto-primitives-K23.md:196`) that the nonce cell's mode
rides in the derivation label, since both modes run over one link key and one
epoch under `derive`; that `:627-628` here loses; and, by the extension rule
(`docs/arcs/parts/crypto-primitives-K23.md:211-214`), that the mode takes an arm
of its own at tag 72 (`0x48`), leaving `d-epoch`'s bytes to its modeless
consumer (`docs/arcs/parts/crypto-primitives-K64.md:186`). Read beside
`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md` (`audited`), whose
§2 row (`:80`) and §6 fix 1 (`:626-630`) record the same refusal: `NonceMode` in
`crypto/domain` with a third value `nm-parent`, an epoch-mode arm and a child
arm spelled here, contexts the epoch and the parent value alone, step 2 waiting
on both.

**Verdict: AMEND.** Shape C with R2, the three kinds of open and the one element
stand. The mode leaves the context for the label as two `DeriveUse` arms, item 1.
The parent form, the refusing close, the duplex cap and the size come level with
the audited SPEC, ⚑ on their lines. The receiving cap's per-open reading is
stated with its owner, item 4. `status: audited` stays: the call and the shape
are unchanged, and the arms follow from the separator's rules with no fork.

### 1. The two arms

The field is `(data NonceMode () (nm-duplex) (nm-chacha) (nm-parent))`, declared
in `crypto/domain`, which imports `prelude/prelude` alone
(`docs/elements/specs/E207-domain-separator-SPEC.md:91-92`). Its index `nm-ix`
follows declaration order, and it is encoded as `RStep` and `LogKey` are, one `F`
byte (`docs/elements/specs/E207-domain-separator-SPEC.md:93`, `:107`).

| sum | arm | T | L | F | bytes, decimal | hex | made by | consumer |
|---|---|---|---|---|---|---|---|---|
| `DeriveUse` | `d-epoch-mode m` | 72 (`0x48`) | 256 | `m : NonceMode`, `nm-duplex` 0, `nm-chacha` 1, `nm-parent` 2 | `72 2 1 0 0`, `72 2 1 0 1`, `72 2 1 0 2` | `48 02 01 00 00`, `48 02 01 00 01`, `48 02 01 00 02` | `E414`'s `open-epoch` at `m`, `open-epoch-parent` at `nm-parent`, and their receiving twins `recv-epoch-duplex`, `recv-epoch-chacha`, `recv-epoch-parent` (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:284-289`) | the epoch key, `derive-key` over the link `Node` with the 16 B epoch as the whole context; the parent node, `derive-node` the same at `nm-parent` (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:300-303`) |
| `DeriveUse` | `d-child m` | 73 (`0x49`) | 256 | `m`, the same sum and index | `73 2 1 0 0`, `73 2 1 0 1`, `73 2 1 0 2` | `49 02 01 00 00`, `49 02 01 00 01`, `49 02 01 00 02` | `open-child` at `m`, `recv-child-duplex`, `recv-child-chacha` (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:286-288`) | the child key, `derive-key` over the parent form's `(Node p)` with the parent token's 8 B, `nonce-le64` of its word, as the whole context (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:303-305`) |

The three derivations land so: an epoch open under a mode is
`d-epoch-mode nm-duplex` or `nm-chacha`; the parent form is
`d-epoch-mode nm-parent`; a child open is `d-child nm-duplex` or `nm-chacha`.
`d-child nm-parent` is written and no open reaches it. It is the label a
second-level parent form would derive under, the deeper chain `E414` leaves to
`K35` (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:506-508`).
`open-child` called at `nm-parent` hands out a `Key` and a cell whose tokens no
open spends, since a child open takes a `Node` and none exists at that index, so
no repeat follows from it.

- **The tags.** `DeriveUse` writes 64 to 66 and 68 to 71, with 67 held for
  `d-stage s` (`docs/elements/specs/E207-domain-separator-SPEC.md:108`), so 72
  and 73 are the next two free. Both sit in 64 to 127, and the held set, 2 to 4
  and 67, is untouched. A grep of `docs/`, `records/` and `.planning/` on
  2026-11-23 finds `0x48` once, at
  `docs/elements/specs/E207-domain-separator-SPEC.md:975`, naming it for this
  arm, and `0x49` nowhere. `K45`'s cache key names a new `DeriveUse` edge with no
  tag (`docs/arcs/parts/crypto-primitives-K45.md:211`), so it takes the next free
  tag after these.
- **Injectivity.** Each label fixes `F` at one byte, so `enc(u)` delimits itself
  (`docs/arcs/parts/crypto-primitives-K23.md:164-167`). The 32 B parent follows,
  its width a type since CP-104 (`Bytes32`,
  `docs/arcs/parts/crypto-primitives-K35.md:783-947`), then the context, one field
  and last: an `Epoch` of exactly 16 B or a `PVal` of exactly 8 B, each length
  checked once by `epoch-of` and `pval-of`
  (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:84`). Both fit
  the 98 B `derive` admits (`docs/elements/specs/E206-keccak-sponge-SPEC.md:360`).
- **The configuration rule**
  (`docs/arcs/parts/crypto-primitives-K23.md:196`). Two mode values run over one
  input under `derive` and one parent: `open-epoch` at `nm-duplex` and at
  `nm-chacha` over one link node and one `Epoch`, which is ω and passes twice
  inside `E414`'s window
  (`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:152`);
  `recv-epoch-duplex` and `recv-epoch-chacha` over one received epoch;
  `recv-child-duplex` and `recv-child-chacha` over one received parent value.
  `open-epoch-parent` beside `open-epoch` over one node and one epoch makes the
  same bytes from one label, parent and context, since `derive-node` and
  `derive-key` each make one call of `derive`
  (`docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:176-181`),
  so `nm-parent` is the value that keeps a parent node apart from either sealing
  key. The mode rides in the label in both arms. `NonceMode` is a closed set
  known at build, the reading `docs/arcs/parts/crypto-primitives-K35.md:245-248`
  gives, and the two agree.
- **The extension rule**
  (`docs/arcs/parts/crypto-primitives-K23.md:209-214`). Each is a use with a field
  of its own, one arm in `DeriveUse`, the sum of the entry it calls, and N2
  refuses the module until each is cased. A field on `d-epoch` would move
  `68 2 1 0` under the compartment epoch key, which has no mode to give. The
  child is its own use: its parent is a nonce parent node where the epoch's is a
  link node, its context is a token's value where the epoch's is a draw, and
  `E214`'s index term `kd p (d-child m)` then names that edge, since `kd` carries
  the label value (`docs/arcs/parts/crypto-primitives-K36.md:74`). The same
  reading puts the mode into the epoch key's term, `kd i (d-epoch-mode m)`.
- **Measured.** A scratch enumeration of every string from AUSP800185:458-466,
  on `docs/elements/specs/E207-domain-separator-SPEC.md` §8's script with the two
  arms added: `DigestUse` 4 arms and 4 strings, `DeriveUse` 9 and 18, `DuplexUse`
  5 and 7; eighteen arms, twenty-nine strings, 29 × 28 = 812 ordered pairs, none
  equal and none a prefix of another, 3 to 5 B, every tag in its quarter, none at
  a held tag. With `d-stage s` at 256 values, nineteen arms and 285 strings; with
  `K6`'s three `DigestUse` arms at a 64 B chaining value, twenty-one arms and 32
  strings; both clean. The sums are eight: three use sums and five field sums,
  `Aud`, `RStep`, `LogKey`, `TagLen` and `NonceMode`. Probes one to four, at
  `6b0b6c86`, through `bin/chirality run` at 512 MB, peak 20 MB, over a scratch
  module of `RStep`, `LogKey`, `NonceMode`, five `DeriveUse` arms and a total
  `case` returning the tag plus the field index: probe one, `(d-child nm-parent)`,
  exits 75, which is 73 plus 2; probe two, `(d-epoch-mode 2)`, fails
  `load: type mismatch`; probe three, `(d-child lk-mac)`, fails
  `load: lk-mac checked against a different data type`; probe four,
  `(d-epoch-mode nm-chacha)`, exits 73, which is 72 plus 1. No def or data under
  `lib/`, `prog/` or `tools/` is named `NonceMode`, `nm-duplex`, `nm-chacha`,
  `nm-parent`, `nm-ix`, `d-epoch-mode` or `d-child` (word grep, 2026-11-23).
- **Mutants the separator SPEC can take,** each one token, from the same
  enumeration: `d-child`'s tag 73 made 72 prints three strings equal to
  `d-epoch-mode`'s, so a child key and an epoch key over one parent and one
  context length meet (G3 and G1); `nm-ix`'s `nm-parent` case returning 0 makes
  the parent node equal the duplex sealing key in both arms, two equal pairs
  (G3 and G1); `d-child`'s tag made 68 puts `d-epoch`'s `68 2 1 0` at the head of
  all three `d-child` strings, three prefix pairs, the first mutant that reddens
  G3's prefix half over a field-free arm (G3 and G1); the field declared `I64`,
  M20's form, scored on N3 alone.

### 2. The parent form

A `Key` never feeds a derivation: `derive-key` and `derive-node` take a
`(Node i)` (`docs/elements/specs/E216-derivation-hierarchy-key-held-by-SPEC.md:176-177`),
and `crypto/keyix` keeps `key`. The design's "parent key" (`:477-478`) is
therefore the parent form of the epoch open, which hands its callback a
`(Node j)` and a cell at `nm-parent`, whose tokens a child open alone accepts
(`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:83`, probes 18
and 19 there). The design takes that shape; `nm-parent` keeps a parent's
values out of every seal by type, and its label value keeps a parent node's
bytes apart from a sealing key's (item 1).

### 3. Who owns which arm

Both arms are this design's. Each is made by an open of `E414` and nowhere else,
its field is this design's mode sum, and the separator SPEC hands the epoch arm
to `K30` by name (`docs/elements/specs/E207-domain-separator-SPEC.md:973-978`).
The child derivation is an edge of the hierarchy, a `derive-key` from a `Node`,
so `K35`'s edge table lists it, as it lists the duplex-use edge with its arms
owned by `K19` (`docs/arcs/parts/crypto-primitives-K35.md:243`). Which node of the
tree the parent form opens on, and which key seals a parcel, stay `K35`'s and
requirement 7's (`:483-484`). `E414`'s "the child's with `K35` and requirement 7"
reads so: `K35` owes the rows, item 6, and the bytes are here.

### 4. The receiving side

**The limit.** Each receiving open starts a failure count at zero
(`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:314-315`), so two
receiving opens over one received epoch or parent value count apart under one
key, a replayed frame among the ways. The ruled 2^-50 per key
(`records/author-calls.md:683`) holds per receiving open. Over `r` receiving
opens under one key the bound is `r · 2^-50`, and at an 8 B duplex tag each
replay of an epoch frame grants a forger 2^14 further attempts. Owner: `K47`,
whose window accepts each value once
(`docs/arcs/parts/crypto-primitives-K47.md:195`), with the epoch's frame and
the receiver's recovery (Q7 and Q8 at `:292-293`).

**This design cannot close it with what the language carries.** Linearity binds
a program value, and a received epoch is ω bytes off the air. Probe five, a
linear `(data REpoch () (repoch (1 eb Bytes)))` minted twice from one received
`Bytes` and opened twice, loads and runs, exit 4; probe six, one such value
opened twice, fails `load: let binds a linear value at quantity omega -- a
linear value must be bound at 1`. A linear receiving open refuses a second open
of one wrapper and admits a second wrapper over the same bytes. Keeping the
wrapper's constructor to the frame decoder by `N54` moves the door to the
decoder, and a replayed frame decodes twice. The refusal needs a memory of the
epochs and parent values a link key has accepted that outlives each receiving
open and the receiver's restart, which is window state. A table here keyed by
the link key is the R1 table this design refused on the sending side
(`:187-188`), and a restart empties it.

**What `K47` owes.** The receiver accepts each epoch and each parent value at
most once per link key, across its own restart. Once that window exists, the
receiving opens can take its linear acceptance in place of an ω `Epoch` or
`PVal`, the acceptance's constructor kept by `N54`, so each accepted value opens
once by type; that is a revisit of `E414` against `K47`'s design.

**Prior art.** QUIC counts received packets that fail authentication "within the
connection, across all keys" against one integrity limit (RFC9001:1821-1825),
read under FD-75 (`records/findings.md:2910`, the row at `:2960`): the count
lives in the connection's state, which outlives each key, as `K47`'s link state
does here.

### 5. The cap per tag

`E414` caps every duplex receiving open at 2^14: `FailCap` carries no tag length
and no type ties the open's τ to the verifier's `x-seal t`
(`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:85`). At a 16 B tag
2^14 bounds forgery at 2^-114 per receiving open, stricter than the ruling asks,
and admits no forgery the bound does not. The design took 2^78 at 16 B (`:443`,
⚑). The higher cap returns only when a type ties τ to the verifier
(`docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md:516-517`).

### 6. Owed in other files, left unedited

- `docs/elements/specs/E207-domain-separator-SPEC.md`: two arms and one field sum
  by revisit, with item 1's table, strings and checks. Step 1: `:93`, a fifth
  field sum `NonceMode` with `nm-ix` giving 0, 1, 2; `:95-97`, `DeriveUse` gains
  `d-epoch-mode (m NonceMode)` and `d-child (m NonceMode)`; `:103`, nine 256s for
  `derive-bits`; `:107`, one byte of `nm-ix` for each; `:108`, tags 72 and 73
  written; `:111` and `:22`, twenty-nine blocks. Gate: `:150`, G1 over
  twenty-nine; `:152`, G3 over twenty-nine and 812 ordered pairs; `:156` and
  `:131-134`, N2 at 4 + 18 + 7 = 29, N3 gaining the two arms' programs; `:181`,
  M8's block count twenty-nine; `:190`, twenty-eight mutants with the four of
  item 1. Counts after: eighteen
  arms, twenty-nine strings, eight sums.
- `docs/elements/specs/E212-output-length-security-parameter-every-SPEC.md`: on
  top of CP-103's five values, which take it from eighteen to twenty-three,
  twenty-nine values. `:110-113`, the list gains `d-epoch-mode nm-duplex`,
  `nm-chacha`, `nm-parent` and `d-child nm-duplex`, `nm-chacha`, `nm-parent`;
  `:128`, the derived-key row gains those six at 256, a derived key or node held
  as `Bytes32`, basis this section; `:200` and `:202`, G1's lines and G3's total
  at 29; `:55` and `:314`, the counts; `:115`, no `NonceMode` case, since the
  `DeriveUse` case returns 3 for each new arm as for `d-slice` and `d-log`.
- `docs/elements/specs/E414-nonce-cell-under-each-key-SPEC.md`: `:253-254`,
  step 2 rests on `d-epoch-mode m` and `d-child m` with `NonceMode` and `nm-ix`;
  `:300-305`, the bodies name `d-epoch-mode m` for `open-epoch`, `d-epoch-mode
  nm-parent` for `open-epoch-parent` and `recv-epoch-parent`, `d-child m` for
  `open-child`, and each receiving open the arm and mode of its sending twin;
  `:449`, ME3 names `d-epoch-mode nm-duplex`; `:80`, `:106` and `:627`, the
  citation `docs/elements/specs/E207-domain-separator-SPEC.md:923-940` reads
  `:961-978`; `:578-583`, the owed line to this design is met; step 2's
  re-audit for the spelling, its standing trigger.
- `docs/arcs/parts/crypto-primitives-K35.md:242`: the epoch row's label column
  reads `d-epoch-mode m`, tag 72, `m : NonceMode` an `F` byte; its child column
  `Key` at `nm-duplex` and `nm-chacha`, `Node` at `nm-parent`; its context the
  16 B epoch alone. A child edge row beside it: parent the parent form's `Node`,
  child the child key, label `d-child m`, tag 73, context the parent token's 8 B,
  child `Key`. `d-epoch` stays an edge for the compartment epoch key alone
  (`docs/arcs/parts/crypto-primitives-K64.md:186`).

**Prior art.** TLS 1.3 derives with `HKDF-Expand-Label(Secret, Label, Context,
Length)`, the label and the context separate fields (RFC8446:5053-5060), and
takes a sender's write key and write IV from one secret under the labels "key"
and "iv" with an empty context (RFC8446:5285-5286): the purpose rides in the
label, as the mode does here. RFC8446 is pinned and read by FD-75
(`records/findings.md:2960`). NIST SP 800-108's label and context, named by the
separator SPEC from memory, stay unpinned and owed to `research`. Query run over
`records/findings.md` for `800-108`, `HKDF` and `5869`: FD-75's TLS 1.3 line and
FD-120's combiner, which prices no label.

Lines 1 to 760 keep their numbers; `:10` carries the date. ⚑ in place at `:322`, `:324`, `:330`,
`:337`, `:397`, `:443`, `:476`, `:481`, `:484`, `:528`, `:624`, `:628`, `:729`.
