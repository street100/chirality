---
row: crypto-primitives/K44
arc: crypto-primitives
title: the precomputed keyed state, a key absorbed once and each message run from the kept state with its own nonce
kind: primitive
origin: new
req: 5, 8
status: blocked
needs-author: [Q1, Q2]
updated: 2026-10-04
---

# crypto-primitives/K44: the precomputed keyed state

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

The row's full text is the cell at `docs/arcs/crypto-primitives-arc.md:700`.

## 1. The obligation

- **The row:** a keyed duplex key is absorbed once, the state after that call is
  kept, and each message starts from that state with a fresh nonce, so the key's
  absorption leaves the per-message cost. The kept state is key material: it is
  copied into a running state once per message begun and at no other point, and it
  dies with its key.
- **Serves:** requirement 5 of [[arcs/crypto-primitives-arc]], "A primitive runs
  at the floor its target declared" (`docs/arcs/crypto-primitives-arc.md:141`),
  which names "each precomputed keyed state (`K44`)" among the resident costs; and
  requirement 8, "A keyed module's output is indexed by the key and the context
  that produced it" (`docs/arcs/crypto-primitives-arc.md:700` names `K36` for the
  snapshot's index). Requirement 7's per-layer price leans on it at
  `docs/arcs/crypto-primitives-arc.md:161`: "each run from a precomputed keyed
  state (`K44`) so the layer's own key costs no call per message".
- **Goal:** [[goals/own-web]], condition 4.

## 2. What the tree holds

Measured 2026-10-04.

- **Bank:** no bank names a keyed state, a snapshot or a precomputed state.
  [[banks/memory]] holds the linear `(Pool n)` region, and [[banks/capability]]
  holds the linear `porttype`. Those are the two shards this row touches, and
  both are carriers rather than this concept. No bank is built here: the concept
  is one def and one type inside the keyed duplex module, and the shards it
  reads are the carriers in the table below.

### The published object

| what | where |
|---|---|
| precomputation is published for the keyed sponge: a key padded to a full block, the state after it stored, one call to f saved per evaluation | SPONGEFUNCS:602-605, carried as fact 20 of `docs/translations/keccak-sponge.md:185` |
| the full-state keyed duplex initializes in one call over the key and an iv of `b − k` bits, and returns an `r`-bit output in that same call | FSKDUPLEX:356-358, FSKDUPLEX:419 |
| the iv can carry the nonce: "security erosion can be avoided altogether by requiring iv to be a global nonce" | FSKDUPLEX:244-245 |
| the bound's key-guessing term is `qiv·N/2^k`, `qiv` the most initializations sharing one iv across keys, a loss of `log2 qiv` bits of key search | FSKDUPLEX:186-189, :242-243, :607-608 |
| `L` counts queries whose path repeats a prior one, and enters the term `(L + Ω)·N/2^c` | FSKDUPLEX:187, :610-611 |
| Keyak's Motorist injects key and nonce together as the SUV, key first | KEYAKV2:174-175 |
| Keyak amortizes the SUV over a session: one SUV, then messages in sequence, each tag covering all before it | KEYAKV2:160-164 |

**What this measures.** Both pinned keyed duplexes put the key and the nonce in
the same first call, and that call already yields the first output block. A
snapshot after the key alone is a reordering the pins describe for the keyed
sponge (SPONGEFUNCS:605) and that neither keyed duplex holds as published. Inside
FSKD's model it is an iv fixed per key, with the nonce absorbed in the first
duplexing call, so its generic bound is the published one with `qiv` counting
keys that share the fixed iv and `L` gaining one repeated initialization per
message.

**The saving, counted.** The session's arithmetic from the definitions above,
`unmeasured` in code. At `b = 1600` and a 32 B key the published init absorbs
the key and up to `b − k` bits of per-message input and yields the first
keystream block in one call. The snapshot frees the key's 32 B in that call and
spends one call after the nonce to yield the same first block, because the key
call's own output repeats on every message and is never read. Per message the
two forms run the same number of calls, except where the first call's
per-message input exceeds `b − k` and fits in `b`. Over messages longer than
one block that is a call saved where the extra 32 B would cross a block
boundary, about 32 B in each 168 B; on a message whose first-call input fits
`b − k` it saves nothing. The row's own cell says the same at
`docs/arcs/crypto-primitives-arc.md:700`: "the snapshot saves the key's call
only where a 32 B key and the message's input exceed that block together, or
where a call runs on the key alone". No ruled construction runs a call on the
key alone: Farfalle is out (`records/author-calls.md:639`), and key derivation
absorbs key and label in one 136 B block (`docs/arcs/parts/crypto-primitives-K4.md:264-265`).

### The neighbouring designs

| what exists | where | rung | reached by |
|---|---|---|---|
| a keyed output is indexed `(… i u)`, key term then use label; "a session or keyed state that holds a key is a record parameterized by `i`" | `docs/arcs/parts/crypto-primitives-K36.md:172-173`; probe Q12 lowers and runs (`:96`) | DESIGNED, `E214` | nothing in `lib/` |
| a root opens as a `Node`, so every keyed output sits below a `derive-key`; the leaf's 24-round derivation is "once per root opening and amortized by `K44`'s snapshot" | `docs/arcs/parts/crypto-primitives-K35.md:156-165` | DESIGNED, `E216` | nothing |
| C4: a node that derives is never a keyed module's key, and a leaf never derives | `docs/arcs/parts/crypto-primitives-K35.md:217-218` | DESIGNED | nothing |
| a message run from the keyed snapshot takes one counter token after the snapshot | `docs/arcs/parts/crypto-primitives-K30.md:268` | DESIGNED, blocked on `records/author-calls.md:682-683` | nothing |
| the token is a bare `porttype` held from a cell, the cell pattern at `lib/ports/pool.port:27` | `docs/arcs/parts/crypto-primitives-K30.md:274-276`, `:290` | DESIGNED | nothing |
| the keyed state is key material (`K44`), and the precomputed keyed state is named in the keyed mode's grades | `docs/arcs/parts/crypto-primitives-K3.md:298`, `:318` | DESIGNED | nothing |
| a snapshot is a second 200 B state per live key, and a message run from it copies it once | `docs/arcs/crypto-primitives-arc.md:937` (`K52`) | open | nothing |
| C12, linear state, decided at the designs of `K4` and `K19` | `docs/arcs/crypto-primitives-arc.md:1147` | `K4` blocked on `records/author-calls.md:675`; `K19` undesigned | nothing |
| rung 5 lists "the precomputed keyed state" among arrangements that each owe their own evidence, and `K39` holds every arrangement but the two of `:639` until one is proposed, which brings `K37` back | `docs/arcs/crypto-primitives-arc.md:196`, `:240` | held | nothing |
| the register root keeps "the permutation state in registers only" | `docs/arcs/key-custody-arc.md:343` (`KC62`) | open | nothing |

### The carriers, and the probes

The prompt's tension: a snapshot is copied once per message, a linear value
cannot be copied, and a copyable one leaks the key's state.

| carrier | where | what it gives a snapshot |
|---|---|---|
| a record with a quantity-1 field | `lib/surface/data.chiral:325-330` | nothing today: the record copies freely when bound at ω and cased twice, `records/lenses/problems.md` PRB-113 (`:1588-1600`) |
| a module-private constructor | `lib/module/loader.chiral:198-206` | nothing today: every constructor is exported, `records/lenses/gaps.md` GAP-28 (`:383-395`), and a name reaches later modules by blob order, PRB-112 (`records/lenses/problems.md:1574`) |
| a bare `porttype` | `lib/surface/parse.chiral:705-707` | linear and opaque, backed by an extern with no pure value, and barred from a `.chiral` file (`docs/decisions/decision-program-kinds.md:137-140`); every threaded crossing returns a record, which PRB-113 reaches (`lib/ports/pool.port:29`) |
| a `(Pool n)` region, zeroized on close | `lib/memory/mem-linear.chiral:30-32` | a resident 200 B with a shred; any holder reads it whole through the exported `pool-read` (`lib/ports/pool.port:29`) |
| custody's `Secret` | `lib/capability/secret.chiral:17-21` | does not lower, `records/lenses/gaps.md` GAP-31 (`:425-436`) |

Nine scratch programs, run with `bin/chirality run` on 2026-10-04 and deleted
afterwards. The common form: a record `Snap` of two `I64` lanes; one def
`snap-begin (=> (1 s Snap) I64 (=> (1 s2 Snap) I64 I64) I64)` that cases the
snapshot, rebuilds it, and hands the rebuilt snapshot and a value derived from
the lanes and the nonce to a continuation, so the copy happens inside the one
def that takes a nonce; one def `snap-shred (=> (1 s Snap) I64)`; and an
opening `with-snap` that calls a callback generic in the snapshot's type,
`(-> (0 S (type 0)) (=> (1 s S) <begin at S> <shred at S> I64))`, at `Snap`.

| # | the caller's body | result |
|---|---|---|
| P1 | begin twice, threading the snapshot, then shred | loads; does not lower, `call target not lowered: with-snap` |
| P2 | shred the snapshot twice | `load: linear binder usage mismatch` |
| P3 | drop the snapshot | `load: linear binder usage mismatch` |
| P4 | case the snapshot to read its lanes | `load: case scrutinee has a non-data type` |
| P5 | put the snapshot in a generic record at ω and take it out twice | `load: linear binder usage mismatch` |
| P6 | P1 with the ops passed as inline lambdas | loads; does not lower, `call target not lowered: with-snap` |
| P7 | P1 at the concrete type, no generic callback, continuations inline | loads; does not lower, `lambda stays upper` |
| P8 | the generic callback alone, consuming the snapshot by shred | loads; does not lower, `call target not lowered: with-snap` |
| P9 | P8 at the concrete type, a def passed as a value | lowers and runs, exit 10 |

**What the probes measure.** The checker already holds a value that is copied
once per message and never otherwise, at load: a type held abstract by a
callback generic in it, passed only at quantity 1. The copy, the drop, the read
and the escape into a copyable record are each refused (P2 to P5), and no
record carries the snapshot, so PRB-113 does not reach it, and no constructor
is in the caller's scope, so GAP-28 and PRB-112 do not either. It does not run:
a callback generic in `(type 0)` applied at a concrete type does not lower
(P1, P6, P8), and a continuation that captures its context stays upper (P7).
`E214`'s generic callback over a `KeyIx` index lowers
(`docs/arcs/parts/crypto-primitives-K36.md:85`); over a type it does not, and
no lens row states that today.

## 3. The delta

1. **The arrangement.** No ruled keyed form holds a state after the key alone.
   The pinned keyed duplexes put key and nonce in one call that already yields
   output (§2), so the snapshot is a reordering, and rung 5 says such an
   arrangement owes its own evidence (`docs/arcs/crypto-primitives-arc.md:196`).
   Its generic bound is FSKD's with a fixed iv per key; the 12-round attack
   record `:639` rests on was measured on the published order, and research
   `KO3` (`docs/arcs/crypto-primitives-arc.md:772`) is owed.
2. **The saving is narrow.** Counted in §2: one call in about 168 B of
   per-message input crossing a boundary, and nothing on a short message.
   Requirement 7's line at `:161` reads the layer's key as costing a call per
   message without `K44`, and under the published order it costs none of its
   own.
3. **The carrier.** Nothing in the tree runs a value copied once per message and
   never otherwise. Two language pieces each would: PRB-113's linear record with
   GAP-28's kept constructors and PRB-112's import scope (`records/author-calls.md:675`,
   option L), or the abstract callback form, whose refusals hold at load today
   and whose lowering is missing (§2, P1 to P8).
4. **The surface.** The def that builds a snapshot from a leaf key, the one def
   that begins a message from it under a token, and the shred, with the index
   and the label placement fixed.

**Verdict:** a real delta, with its premise open to the author at Q1.

## 4. The shapes

Two axes. The first decides whether the row exists; the second is its carrier.

### Shape P: the published order, no snapshot

- **Form:** key and nonce in the first call as FSKD and Keyak publish them; the
  live leaf key is kept, 32 B, and the row closes.
- **Costs:** the call §2 counts, on long messages only.
- **Forbids:** nothing new; no 200 B resident per key, no reordering to evidence,
  no carrier owed by this row.

### Shape S: Keyak's session

- **Form:** one SUV per session and messages chained in it (KEYAKV2:160-164),
  which is `K19`'s batch at `docs/arcs/crypto-primitives-arc.md:220`.
- **Costs:** the key's call is paid once per session, and each message depends
  on the delivery and order of every message before it, so a lost packet ends
  the session.
- **Forbids:** independent messages under one session. It belongs to `K19`
  already, so it is no shape for this row; it is listed because it is the
  published way to amortize the key's call.

### Shape K: the snapshot, an iv fixed per key

- **Form:** `S = f(K ‖ iv_K)` computed once, iv the key's domain under `K23`; the
  key call's output is never read; each message adds its nonce and its first
  bytes to a copy of `S` and calls f.
- **Costs:** 200 B resident per live key in place of the 32 B key; `log2 qiv`
  bits of key search where `qiv` keys share an iv (FSKDUPLEX:242-243); `L`
  growing one per message (FSKDUPLEX:610-611); evidence for the reordering
  under rung 5, which brings `K37` and `K39` back from held
  (`docs/arcs/crypto-primitives-arc.md:240`).
- **Forbids:** given its carrier, a snapshot read, copied outside a begin,
  dropped without shred, or begun without a token.

Carrier for Shape K:

#### Carrier L: a linear record with kept constructors

- **Form:** `(Snap i)` a record holding the lanes at quantity 1, linear once
  PRB-113 is fixed, its constructor kept to the duplex module by GAP-28 and
  PRB-112. `begin` takes `(1 (Snap i))` and a `(1 (Tok i))` and returns both
  the snapshot and a running state; a record holding two linear values is linear
  under the same fix.
- **Costs:** the three pieces of `records/author-calls.md:675`, owed already by
  `K4` and `K19` (`docs/arcs/parts/crypto-primitives-K4.md:194`).
- **Forbids:** P2 to P5's four misuses, by type and by scope.

#### Carrier R: a type held abstract by a callback generic in it

- **Form:** P1's shape. One opening, in `E214`'s continuation style, introduces
  the snapshot at a type the caller cannot name and passes `begin` and `shred`.
- **Costs:** two lowering pieces: a callback generic in `(type 0)` applied at a
  concrete type (P8), and a capturing continuation (P7). Every caller writes in
  continuation style through every message.
- **Forbids:** the same four misuses at load today (P2 to P5), with no linear
  record and no export control.

## 5. The call

- **Chosen:** none taken. Shape P against Shape K is the author's, Q1, because
  Shape K is an arrangement no publication holds for the keyed duplex and
  requirement 7 leans on it. Recommended: Shape P. The window §2 counts is
  narrow, and Shape K's costs in residency, key-search margin, evidence and
  carrier are fixed. If Shape K is kept, its carrier is Q2, recommended L,
  because `K4` and `K19` need the same three pieces, and R adds two lowering
  pieces and continuation style at every call site.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Keep the snapshot as a reordered keyed duplex, or close the row on the published order? | NEEDS-AUTHOR | §2's count and FSKDUPLEX:244-245, :356-358; rung 5 at `docs/arcs/crypto-primitives-arc.md:196`. Recommended: close (Shape P) |
| 2 | If kept, the carrier: a linear record with kept constructors, or a type held abstract by a generic callback? | NEEDS-AUTHOR | P1 to P9; `records/author-calls.md:675`. Recommended: L |
| 3 | Where the use label enters | RESOLVED | after the snapshot, beside the nonce: a leaf keys one construction (`docs/arcs/parts/crypto-primitives-K35.md:217-218`) and a keyed output is indexed key then label (`docs/arcs/parts/crypto-primitives-K36.md:172-173`), so one snapshot serves every label of its key |
| 4 | The snapshot's index | RESOLVED | `(Snap i)`, the record parameterized by the key's term (`docs/arcs/parts/crypto-primitives-K36.md:173`, probe Q12 at `:96`) |
| 5 | Snapshot of a node or a leaf | RESOLVED | a leaf: C4 at `docs/arcs/parts/crypto-primitives-K35.md:217-218` |
| 6 | Hold the key beside the snapshot | RESOLVED | no: the snapshot is the key in another encoding, since f is public and invertible (`docs/arcs/crypto-primitives-arc.md:700`), so building it consumes the `(Key i)` |
| 7 | The key call's output | RESOLVED | never read: with an iv fixed per key it repeats on every message, so the first output read follows the nonce (FSKDUPLEX:358) |
| 8 | The iv | RESOLVED | the key's domain under `K23` (`docs/arcs/crypto-primitives-arc.md:700`), at a stated loss of `log2 qiv` bits of key search (FSKDUPLEX:242-243) |
| 9 | One token per message begun | DEFERRED(`K30`) | `docs/arcs/parts/crypto-primitives-K30.md:268`. The snapshot is per leaf key under either answer to `records/author-calls.md:682`: an epoch key there is a leaf, and its snapshot dies with it |
| 10 | Residency against the 4 KB floor | DEFERRED(`K52`) | 200 B per live key, `docs/arcs/crypto-primitives-arc.md:937` |
| 11 | Overwrite on shred, and a resident snapshot outside registers | DEFERRED(`key-custody/KC62`) | `docs/arcs/key-custody-arc.md:343` holds the register root's state in registers; a snapshot lives across messages, so it sits in memory under the custody of the key it replaces |
| 12 | The reordering's evidence | DEFERRED(`KO3`, `K39`) | `docs/arcs/crypto-primitives-arc.md:772`, `:240`; live only if Q1 keeps Shape K |

## 6. The mint packet

Under Q1's recommended answer the row closes and mints nothing. The packet
below runs only if Q1 keeps Shape K.

- **Elements:** one. The snapshot, its begin and its shred constrain each
  other, and all three sit inside the keyed duplex module of
  `crypto-primitives/K19`, which is unminted, so the element is a part of that
  module and waits on its design.
- **Band:** `UNASSIGNED`; the arc reserves none
  (`docs/arcs/crypto-primitives-arc.md`, bundle §the arc).
- **Catalog row:**
  `| E<NN> | **The precomputed keyed state: a leaf key absorbed alone at an iv fixed by its domain, kept as a linear (Snap i), each message begun from it under one counter token with its nonce and first bytes, the key call's output never read, shredded with its key.** | primitive | FSKDUPLEX (iv fixed per key); SPONGEFUNCS:602-605 | arrangement owing evidence | Saves a call where a 32 B key and the first call's input exceed b − k; 200 B resident per key | crypto |`
- **Ledger row:**
  `| E<NN> | crypto | lib/crypto (K19's duplex module) | design | crypto |`
- **Size:** about 60 to 100 lines inside `K19`'s module and one gate file of
  rows, from P1's shape (about 15 lines for snapshot, begin and shred at two
  lanes) scaled to 25 lanes and a label; unmeasured until `K19` exists.
- **Related:** [[arcs/crypto-primitives-arc]] `K19`, `K30`, `K35` (`E216`),
  `K36` (`E214`), `K52`; [[translations/keccak-sponge]].
