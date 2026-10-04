---
row: crypto-primitives/K30
arc: crypto-primitives
title: the nonce discipline the keyed modes demand: whether the mode is misuse-resistant or an unrepeatable counter is structurally enforced, what a repeat costs, and where the counter lives. `.planning/REACH-MODEL.md` §16 raises nonce management across slices and under a long-lived key, and §9's cadence emits every slot busy or idle, so the nonce space is spent at a standing rate
kind: law
origin: new
req: 4, 9
status: blocked
needs-author: [Q2, Q3]
updated: 2026-10-04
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
  each key carries a budget whose exhaustion stops it.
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
| the built AEAD takes its nonce from the caller | `lib/crypto/poly1305.chiral:214`, `:235` | IMPLEMENTED | phase 31 |
| a session per packet opened from key, direction and counter; the receiver's table is the replay window; the counter starts at zero from pairing | `docs/arcs/parts/crypto-primitives-K47.md:188-195`, `:251-252` | DESIGNED, blocked on `records/author-calls.md:676` | nothing |
| one nonce per batch; a fresh nonce after the keyed snapshot | arc cells `K19` (`:220`) and `K44` (`:700`) | roster text | nothing |
| a record with a quantity-1 field lacks linearity | PRB-113, `records/lenses/problems.md:1588` | open problem | every linear state |
| a module exports every constructor | GAP-28, `records/lenses/gaps.md:383` | open gap | every guarded type |
| a `porttype` is linear and opaque: `is-linear` reads `sig-ldatas`, which only the `porttype` path fills | `lib/typing/kernel.chiral:243`, `lib/surface/parse.chiral:705-707`, as PRB-113 measured them | IMPLEMENTED | every port |
| a cap threaded back through a result sum | `lib/ports/clock.port:21-23`, `:32` | IMPLEMENTED | `lib/runtime/supervisor.chiral:117` |
| mutable state held behind a `porttype` and changed in place by a crossing | `lib/ports/pool.port:27`; `nb-pool-create` at `lib/lowering/tal/sys.chiral:1014` | IMPLEMENTED | `E22` |
| the native process is single-threaded | `lib/lowering/tal/sys.chiral:683` | IMPLEMENTED | the backend |
| a fork in the backend, named by no port | `nb-sys-fork` at `lib/lowering/tal/sys.chiral:423`; `lib/ports/process.port` names no fork | IMPLEMENTED, internal | the backend |
| the durable crossings: open an existing file, create with truncation, read, write | `lib/ports/file.port:14-15`, `lib/ports/fd.port:34-35` | IMPLEMENTED | `prog/scriba/file-io.chiral` |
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
`lib/protocol/grid.chiral:28-30` (`records/lenses/problems.md:1599`). A counter
built at zero by any module repeats every nonce, and GAP-28 exports every
constructor. A cell behind a crossing escapes both: the value lives in the
runtime, and a duplicated handle reaches the same cell, which advances once per
crossing on a single-threaded process.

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
- **Form:** today's built AEAD (`lib/crypto/poly1305.chiral:214`). The seal
  takes a nonce and the caller keeps the counter by convention.
- **Costs:** nothing new.
- **Forbids:** nothing. A caller who reuses a value repeats a nonce and the
  checker cannot see it.

**Shape B: a linear counter record threaded by the caller.**
- **Form:** a pure record holding the key's counter at quantity 1, built only by
  the module that installs the key, consumed by the seal and returned advanced.
- **Costs:** no runtime state. Waits on PRB-113's fix, GAP-28's export control
  and PRB-112's import scope, the same three pieces `records/author-calls.md:675`
  names for the sponge's state.
- **Forbids:** a copy and a hand-built counter, once the three land. A restart
  still needs the record written out and read back, and a record re-read from an
  old file restarts its count.

**Shape C: a counter cell behind a crossing, handing out linear tokens.**
- **Form:** a port on the pattern of `lib/ports/pool.port`. An open crossing
  creates a cell in the runtime holding the key's material and a 64-bit counter.
  A `next` crossing reads and advances the cell in one step and returns a
  `porttype` token, opaque and linear, bare so no result record carries it. The
  seal in `K19` takes the token and no nonce; it reads the session's value from
  the token, which consumes it. The cell's handle may be duplicated freely,
  since every copy advances the same cell.
- **Costs:** three or four crossings in the backend, each a TAL function beside
  `nb-pool-create` (`lib/lowering/tal/sys.chiral:1014`); one crossing per sealed
  message; the cell's bytes resident against requirement 5's floor. Sealing
  becomes an effect (`=>`), which requirement 9 asks the signature to state.
- **Forbids:** a nonce chosen by the caller, a reuse of a handed-out value, and
  a retransmission resealed under a used value, since no entry seals under a
  value the caller names. A retransmission resends the sealed bytes, which
  FD-95 §3 requires. It does not survive PRB-113 by luck: neither the token nor
  the cell passes through a record. Its limits: a cell copied with its process,
  by a fork or a restored memory image, repeats; a second open under the same
  key starts a second count unless the open itself makes the key fresh, which
  is Axis 2.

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
- **Form:** the open crossing draws a 16 B epoch from the entropy source and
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
  failure too, and how often that happens on the target radio is `unmeasured`.

### The sites

| site | nonce | where it is held |
|---|---|---|
| a link or route packet | one token per packet from the sending direction's cell | `K47` carries its value on air |
| a batch of items in one session | one token per batch | `K19` (`docs/arcs/crypto-primitives-arc.md:220`) |
| a message run from the keyed snapshot | one token after the snapshot | `K44` (`:700`); the snapshot is per epoch key |
| the at-rest lock | derived from key, binding and content, no counter | `key-custody/KC15`, priced above |

## 5. The call

- **Chosen:** Shape C with R2, recommended to the author for its second half.
  Shape C is the one form the tree builds today that hands each value out once
  without a linear record or an export control: the cell holds the count, the
  token is a bare `porttype`, and the seal names no nonce. R2 removes durable
  state from the counter's life, so neither the missing barrier (P2) nor the
  undetectable rollback (open edge 20) reaches it, and it gives each epoch its
  own failure budget. R1 needs a barrier the backend lacks and still repeats on
  any rollback of the file, so it is the weaker form and the design does not
  offer it as a stand-in. R2's epoch frame is an idea the tree does not hold for
  a link, so the restart rule goes to the author, Q2.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Misuse-resistant mode, or a counter structurally enforced? | RESOLVED | the counter. `records/author-calls.md:639` fixes the mode and KEYAKV2:1081 states its loss on a repeat |
| 2 | Across a restart, does the counter rest on an epoch drawn at every open, with the counter in RAM only (R2), or on a reserved mark written to disk (R1)? | NEEDS-AUTHOR | R2 puts 16 B of epoch on air per open and needs the entropy crossing; R1 needs a durability barrier the backend lacks (P2) and repeats on any rollback of its file (open edge 20). ⚑ FD-97 §3: R2 repeats its epoch on a VM image restored before the open where the kernel has not reseeded, and R1 repeats on every whole-VM restore, whose image carries the file (the run's reading). Recommended: R2 |
| 3 | What forgery probability per key does the canonical profile accept, which sets the cap on failed verifications? | NEEDS-AUTHOR | FD-95 §2: SP 800-232 caps at 2^32 for a 64-bit tag, which is 2^-32 per key; OSCORE caps at 2^14, which is 2^-50, the CFRG draft's target. Recommended: 2^-50 on the canonical profile, set per profile |
| 4 | The in-program home | RESOLVED | Shape C, the call above; the cell pattern is `lib/ports/pool.port:27` and a bare `porttype` is linear (`lib/surface/parse.chiral:705-707`) |
| 5 | Does a cell cross a fork? | RESOLVED | no: a child holds no parent cell and opens its own, since a copied cell repeats every value (KEYAKV2:1081). No port names a fork today (`lib/ports/process.port`); the mechanism is the SPEC's |
| 6 | A memory image restored with its cell, or a VM image restored before the open | DEFERRED(`key-custody/KC68`, `KC70`; the post-restore draw to `K13`) | a named limit under every shape; refused only by a hardware counter (`docs/definitions/open-edges.md:643-646`). ⚑ The row named the first half only. FD-97 §3 adds the second: an open after a restore the kernel has not reseeded draws the first run's epoch (KELWNVMFORK:88-89; KEVMGENID:21-22), and no hardware counter reaches that draw. The target declaration states whether its kernel and hypervisor reseed |
| 7 | The receiver accepting each nonce at most once | DEFERRED(`K47`) | its table is the replay window (`docs/arcs/parts/crypto-primitives-K47.md:195`); FD-95 §3 states the need |
| 8 | The epoch's frame on air and a receiver's recovery after its own restart | DEFERRED(`K47`) | how a value crosses the air is `K47`'s (`docs/arcs/parts/crypto-primitives-K47.md:274-277`) |
| 9 | The lock's derived nonce | DEFERRED(`key-custody/KC15`) | the price is in §4; the arrangement owes its evidence under `records/author-calls.md:621` |
| 10 | The token indexed by its key's term | DEFERRED(`K36`) | `K36` carries the index; a concrete index does not lower today (GAP-29, `records/lenses/gaps.md:397`) |
| 11 | The per-key data budget from the duplex's bound | DEFERRED(`K19`) | the bound's terms are the module's (`docs/arcs/parts/crypto-primitives-K3.md:313`) |

NEEDS-AUTHOR sets `status: blocked`. Q2 and Q3 earn rows in
[[records/author-calls]], which this run does not write.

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
- **Catalog row:**
  `| E<NN> | **The nonce cell: under each key the duplex's session value is handed out once and never named by a caller.** A port holds a per-key cell in the runtime; a crossing advances it and returns a linear, opaque token the seal consumes in place of a nonce. Each open draws a 16 B epoch and derives the epoch key from the link key, so the counter lives in RAM and a restart or a rolled-back disk starts a fresh key. Each epoch key carries a 64-bit range and a cap on failed verifications, and stops at either. | Not built | Keyak v2 Motorist nonce requirement and misuse leakage (KEYAKV2); keyed-duplex tag bound and deployed failure caps (FD-95) (\`SPEC\`) | SH |`
- **Ledger row:**
  `| E<NN> | nonce-cell | design | a per-key counter cell behind a crossing, handing out linear tokens, under an epoch key drawn at each open, with a range and a failure cap | K19, K47, N2 | SH |`
- **Size:** one `.port` file of about 30 lines, on the basis of
  `lib/ports/pool.port`'s 31; three or four TAL functions in
  `lib/lowering/tal/sys.chiral`, about 100 to 160 lines, on the basis of the
  pool crossings beside `:1014`; one module of 60 to 100 lines for the epoch
  derivation and the budget; a gate of 80 to 120 lines. All `unmeasured`. The
  gate carries two tokens from one cell differing, a duplicated handle still
  yielding distinct values, two opens of one link key yielding distinct epoch
  keys, the range refused at its top, the failure cap stopping the key, and
  three mutants: a `next` that returns before it advances, an open that skips
  the epoch draw, and a cap compared off by one.
- **Waits on:** Q2 and Q3; `native-protocol/N2`'s entropy crossing and `K18`;
  `K19`'s seal entry; `K4`'s derivation at 24 rounds.
- **Related:** [[arcs/crypto-primitives-arc]], [[records/findings]] FD-86,
  FD-94 and FD-95, [[definitions/open-edges]] edge 20.
