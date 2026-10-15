---
row: crypto-primitives/K73
arc: crypto-primitives
title: the Keccak state map: a state's 200 bytes and its 25 lanes, lane `x + 5y` at byte `8(x + 5y)` (FIPS202:17; `docs/translations/keccak-p.md:85`). **The problem it solves**: `E206`'s byte layer and `E244`'s core each need the map, and each would state it. **Shape**: two defs beside `E205`'s `St`, absorb-by-XOR of `n` lanes from bytes at an offset and the read of `n` lanes back to bytes, over `K67`'s `load-le 64` and `store-le 64`. **First consumer**: `E206` step 1, then `E244` step 1. **Gate**: KECCAKIV1600:865 absorbed into the zero state equals `:868-872`, and the read gives `:865` back; the mutant takes lanes as `5x + y`, red at lane 1. Waits on `K67`
kind: primitive
origin: new
req: 2, 3
status: draft
needs-author: []
updated: 2026-10-15
---

# crypto-primitives/K73: the Keccak state map: a state's 200 bytes and its 25 lanes, lane `x + 5y` at byte `8(x + 5y)` (FIPS202:17; `docs/translations/keccak-p.md:85`). **The problem it solves**: `E206`'s byte layer and `E244`'s core each need the map, and each would state it. **Shape**: two defs beside `E205`'s `St`, absorb-by-XOR of `n` lanes from bytes at an offset and the read of `n` lanes back to bytes, over `K67`'s `load-le 64` and `store-le 64`. **First consumer**: `E206` step 1, then `E244` step 1. **Gate**: KECCAKIV1600:865 absorbed into the zero state equals `:868-872`, and the read gives `:865` back; the mutant takes lanes as `5x + y`, red at lane 1. Waits on `K67`

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** one module states FIPS202:17's map between a Keccak-f[1600]
  state's 200 bytes and `E205`'s 25 named lanes, and every module that moves
  bytes into or out of the state goes through it, so the map has one statement
  in `lib/` and one gate.
- **Serves:** requirement 2 of [[arcs/crypto-primitives-arc]], *"The permutation is a family parameterized only where the mathematics is, and a target below its floor fails to construct"* (`docs/arcs/crypto-primitives-arc.md:102`), and requirement 3, *"Correctness is checked by laws and by a differential, beside the vectors"* (`:107`); the roster assigns both (`:1435`). Requirement 5's no-allocation clause (`:139`) binds the absorb, since `E244`'s R5a runs it once per block (§2).
- **Goal:** [[goals/own-web]], condition 4.
- **Consumers.** `E206` step 1, whose byte-to-lane load and read follow
  FIPS202:35-36 inside the sponge's module
  (`docs/elements/specs/E206-keccak-sponge-SPEC.md:74`, `:143`), and `E244`
  step 1, whose core waits on the lane load and read and on this row
  (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:59`,
  `:109`, `:146`).

## 2. What the tree holds

Measured 2026-10-14 at `1bf1cba0`, by reading. No probe ran: every fact this
design needs from the live code is a declaration or a cited measurement.

- **Bank:** none. No bank in [[banks/INDEX]] names the Keccak state, a lane or
  byte order; the bundle's twelve hits are on the words *map*, *state* and
  *module* in other senses. `K67`'s design found the same for byte order and
  left a words-and-byte-order bank owed (`docs/arcs/parts/crypto-primitives-K67.md:45-51`).
  This run's write surface excludes `docs/banks/`, so the census below stands
  in.

| what exists | where | rung | reached by |
|---|---|---|---|
| E205's module, step 1 alone: `rho-walk`, `rho-off`, `RC-POLY`, `rc-step`, `rc-walk`, `rc-bit`, 61 lines, `(cat A)` with no extern | `lib/crypto/keccak-p.chiral:14`, `:25`, `:31`, `:42`, `:44`, `:51`, `:60` | ENFORCED (phase 38, M1 to M3) | phase 38's fixture. **No `KeccakSt` exists yet** |
| `KeccakSt`, constructor `keccak-st`, specced: *"25 fields of `Bits 64` named by coordinate, no index"* ⚑ *2026-10-15, CP-62, PRB-121: this row read `St`, with no constructor, cited at `:165-167`* | E205 SPEC step 2 (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:165-174`) | DESIGNED | E205 steps 2 to 5 |
| one gate per module | E205's phase 38 is the module's one native gate, *"K16's Shape A forbids a second gate over this module"* (E205 SPEC:134; `docs/arcs/parts/crypto-primitives-K16.md:183-186`) | settled | |
| the lane load and store | `E250`, `K67`'s element: `(load-le 64 bs off)` and `(store-le x)`, the store's width read from its operand's type, resolved `"load-le 64"` and `"store-le 64"`, typed `(-> Bytes I64 (Bits 64))` and `(-> (Bits 64) Bytes)`, pure (`docs/elements/specs/E250-byte-order-at-every-load-SPEC.md:18-24`, `:188-189`). The load's guard is two signed compares and an out-of-line jump to the bounds class's one fail routine, `E176`'s (`:33-36`; `docs/decisions/decision-bounds-trap-form.md` §4). The stores build at its step 2, ahead of the routine, and the loads at step 3, after the routine's own commit (`:159-170`). ⚑ *Audit 2026-10-15: the types were cited at `:167-183` and the step order at `:143-154`* ⚑ *Revisit 2026-10-14, CP-60: this row read `K67`'s design, `load-le 64 bs off` and `store-le 64 x`, its DESIGN audit BLOCKED on F1; `K67`'s re-audit passed (`K67.md` §8) and it minted as `E250`* | SPECCED (phase 51), SPEC audited (`9bc61d7e`), its step 1 waiting on `E245`'s F1 revisit | `E206`, `E244`, `E248` |
| the byte read | `bget`, unguarded: a read past the end returns the heap's byte (`K67.md:57`, probes P3 and P3b); its trap is `diagnostics/L7`'s, open | IMPLEMENTED, unguarded | every byte reader |
| a shift count at `Bits` | a closed pure term only; a count naming a variable the def binds is refused (`docs/arcs/parts/crypto-primitives-K66.md:236`, decision 3); a run-time public count waits on `K68` (decision 4) | DESIGNED (E245) | E205 writes literal counts alone (E205 SPEC:174, `:186`) |
| refinements | constant bounds alone, `(refine I64 (>= 0) (< 5))`; *"the prover does not carry a bound through (+ j (* 7 ir))"* (`lib/crypto/keccak-p.chiral:56-58`) | built | `rho-off`, `rc-bit` |
| a pure def that ends the process | none. The halting externs are `=>` (`lib/ports/process.port:13-14`); `K67` found *"a `(cat A)` module has no trap to call"* (`K67.md:148`, Shape B) and put its trap in a kernel operation | absent | |
| a pure module's refusal | as a value: `E244`'s start refuses a key or nonce length (`E244` SPEC:120-121); `E220` refuses a colliding x before it inverts (`lib/crypto/prim.chiral:16-17`) | built (E220), specced (E244) | |
| the state parameter's quantity | a field bound at quantity 1 passes only to a quantity-1 parameter or a case; *"inside the argument of a quantity-ω function ... refused"* (E206 SPEC:70, probe P3); E244's session holds the state in a quantity-1 field (`E244` SPEC:119) | measured | `E206`, `E244` |
| per-block allocation | `E244`'s R5a requires the heap delta of a metadata-only wrap over N and 2N blocks of 192 B to be 0, with R5p naming E205's share; a `bcat` per block is R5a's mutant (`E244` SPEC:135-140) | specced | `E244` step 1 |
| names in one blob | names are global across the blob by order (`enforcement/N53`, `docs/arcs/enforcement-arc.md:607`); a data type redeclared is refused (`lib/module/loader.chiral:586`, `:607`). `St` is already declared by `lib/crypto/chacha.chiral:66`, `lib/lowering/upper/lower.chiral:124` and `prog/demo/tomodachi.chiral:47`, each with constructor `st`, and `st-add` and `st-bytes` sit at `chacha.chiral:125`, `:137`. Constructors are global too: probed 2026-10-15 on the tracked binary, a second `St` beside `crypto/chacha` is refused `load: data redeclared: St`, and a constructor `st` of another type is refused `load: st checked against a different data type`. No def in `lib/`, `prog/` or `tools/test/samples/` begins `ks-` (grep, 2026-10-14) | measured | |
| the import refusals | `N53`, a name its module neither defines nor imports refused at load; `N54`, a type exported with its constructors kept, default and form open (`docs/arcs/enforcement-arc.md:607-608`) | open, unminted | |
| the `Bits` names | the twenty-one stand, the colliding `I64` externs become `bandi`, `bori`, `bxori`, `shli`, `shri`, `sari` (`docs/decisions/decision-bits-op-names.md` §4); no declaration may take a `Bits` operation's name (`docs/decisions/decision-ord-verdict-names.md`, settled, veto open); `K67` adds `load-le`, `load-be`, `store-le`, `store-be` | ruled / settled | |

**The consumers' byte positions**, read at their pins and SPECs.

| consumer | rate | positions it writes or reads | pin |
|---|---|---|---|
| `E206`, SHAKE256 | 136 B, 17 lanes, `KECCAK[512]` (FIPS202:30; `E206` SPEC:135) | each block at byte 0; the message tail at 0 for any length; the pad byte `0x1F` at the tail's end and `0x80` at byte 135, `0x9F` when they meet (FIPS202:37 *"M \|\| 0x9F"*); the squeeze from byte 0 for any length | FIPS202:30, :37 |
| `E244`, Lake Keyak | Rs 168 B (21 lanes), Ra 192 B (24 lanes) (`E244` SPEC:113) | Crypt from ωC, the last tag's length or 0 (KEYAKV2:416; KEYAKMOTOR:351; ⚑ 2026-10-15, E244 SPEC §8: this read "from byte 0"), ωC < Rs at a message's last block; Inject from byte 0 or Rs to any length below Ra; four frame bytes at Ra to Ra+3, bytes 192 to 195, inside lane 24, every call; the tag from byte 0 for τ/8 B | KEYAKV2:383 *"(EOM, Crypt End, Inject Start, Inject End) ← ( R a , R a + 1, R a + 2, R a + 3)"*; KEYAKV2:386-405; KEYAKMOTOR:22-25 |
| E205 check 10(c), TurboSHAKE128 | 168 B | homed outside E205 (E205 SPEC:239-241) | |

Every rate is a whole number of lanes: Keyak's by definition, KEYAKV2:561 *"the squeezing byte rate Rs , the largest multiple of W"* and KEYAKV2:565 *"the absorbing byte rate R a , the largest multiple of W"*, and SHAKE256's 136 and the 168 of SHAKE128 and TurboSHAKE128 as `8 · 17` and `8 · 21`. **No trailing partial lane comes from a rate.** Partial lanes come from data lengths, a tail of any length in both consumers, and single bytes come from the pads and Keyak's frame bytes. The map reaches all 25 lanes: Keyak's Inject runs to lane 23 and its frame bytes sit in lane 24, so a map bounded at 21 lanes falls short; Ra is 24 lanes.

**Prior art, from pins already in the tree.**

| system | the map's surface | pin |
|---|---|---|
| XKCP, the Keccak team's reference | the state in the implementation's own representation, reached through a byte interface at a state offset and a length: `AddByte(state, byte, offset)`, `AddBytes(state, data, offset, length)`, `OverwriteBytes`, `ExtractBytes(state, data, offset, length)`, `ExtractAndAddBytes(state, input, output, offset, length)`, in the same file as the permutation; lane `x + 5y` (HXXKCP:42 *"#define index(x, y) (((x)%5)+5*((y)%5))"*). The bound is a debug assertion, HXXKCP:167-170 `assert(offset+length <= 200)` under `#if DEBUG` ⚑ *cited as `:166-169` before 2026-10-14, CP-60* | HXXKCP:42, :153-187, :355-375, pinned under FD-76 |
| XKCP's Motorist, the Keyak reference | reaches the state through those calls alone: whole rates by `AddBytes(…, 0, Rs)` and `ExtractAndAddBytes` (KEYAKMOTOR:225-226, :244-245), lane-aligned fast paths `AddLanesAll` and `ExtractLanesAll` (:222-223), partial Crypt at an offset and length (:367-368, :396-397), Inject from `offsetInject` (:488), the frame bytes by `AddByte` at `OffsetEOM` to `OffsetInjectEnd` (:22-25, :160, :378, :474, :497), the tag by `ExtractBytes(…, 0, length)` (:630) | KEYAKMOTOR, pinned under FD-132 |
| Go's `crypto/sha3` | the state held as 200 bytes, the 25 lanes loaded and stored around each permutation call by `byteorder.LEUint64(da[i*8:])` on a big-endian host (HXGOSHA3:48, :52) and reinterpreted in place on a little-endian one (:56) | HXGOSHA3:43-56, FD-76 |

XKCP's interface is the nearest form and the one the Keyak reference is
written against: byte positions and lengths into the state, one entry for a
single byte, and the read beside a read-and-XOR. FD-139 (`records/findings.md:4508`)
reads their bound handling, which decision 5 rests on. No FD row reads these
pins as the state map's surface; that reading is research owed (§5, decision 9). ⚑ *Revisit 2026-10-14, CP-60: this read that no FD row states the bound handling either.*

## 3. The delta

The tree holds the lane order (FIPS202:17, `keccak-p.md:85`), the lane word's
byte order as a specced operation (`E250`, `K67`'s element), and a specced `KeccakSt`. Missing:

1. the map itself, in one module: bytes into the state by XOR at a state
   position and length, a single byte into the state, and the state's bytes
   out at a position and length, alone and XORed with a source;
2. the partial lane, at a tail or a single byte, placed without a shift at a
   computed count, which `K66` decision 3 refuses at `Bits`;
3. the bound: a request past the state's byte 200 or past the source's end.
   The tree holds no trap a pure def can call; decision 5 puts `K74`'s range
   guard at each def's entry. ⚑ *Revisit 2026-10-14, CP-60: this read that the choice between a trap and a refusal value is open (decision 5);*
4. the gate: the published state through both directions, partial and
   misaligned ranges, the XOR law, single bytes, the allocation per call, each
   with a named mutant.

What is not missing: the lane load and store (`E250`, built ahead of it), the lane
order (pinned), the vectors (KECCAKIV1600:865, `:868-872`, `:1666`), the pin
reader (`E248`), the judge floor (`E208`).

**Verdict:** a real delta, one element.

## 4. The shapes

Two axes: what the map's entries count in, and where the module lives.

### Shape A: lanes, as the row reads
- **Form:** `n` whole lanes from bytes at a source offset into lanes 0 to
  `n − 1`, and `n` lanes out to `8n` bytes.
- **Costs:** a consumer turns every tail, pad and frame byte into whole lanes
  itself. Keyak's Inject starts at lane 21 and its frame bytes are bytes 0 to
  3 of lane 24, so its core either builds a zero-padded `Bytes` block per call,
  a `bcat` per block that is R5a's own mutant (`E244` SPEC:139-140), or cases
  `KeccakSt` and XORs lane 24 by name, a second statement of the map.
- **Forbids:** a byte position, which every consumer needs.

### Shape B: byte positions and lengths, XKCP's surface
- **Form:** four defs in `crypto/keccak-state`. `ks-xor-in` XORs `len` source
  bytes from `src-off` into the state's bytes from `pos`. `ks-xor-byte` XORs one
  byte at `pos`. `ks-out` returns the state's bytes `[pos, pos + len)`.
  `ks-out-xor` returns those bytes XORed with `len` source bytes from
  `src-off`. Each absorb builds `KeccakSt` once: field `(x, y)` is
  `(ks-lane-in a K src src-off pos len)` with `K = x + 5y` a literal, which
  takes the whole lane by one `load-le 64` when `[8K, 8K + 8)` lies inside the
  range, folds the overlapping bytes by `bget` into literal shifts 0, 8, …, 56
  when it lies across an end, and returns the lane unchanged otherwise. A
  single byte lands by an eight-arm case on `pos mod 8`, each arm a literal
  shift. Reads store each overlapping lane by `store-le 64`, slice the
  overlap, and concatenate.
- **Costs:** every branch reads `pos`, `len` and `src-off` alone, which are
  public; no branch or index reads a loaded byte. One `KeccakSt` construction per
  absorb and one per read, as many as a permutation step makes. A read allocates its output,
  one 8-byte cell per lane and the concatenation, `K67`'s named many-word
  limit (`K67.md:209-212`), which this row now holds and measures (G9). A read cases the quantity-1 state to reach its lanes and returns it rebuilt from the binders (E251 SPEC:30, probed). ⚑ *2026-10-15, E251 SPEC §2: this counted one construction per absorb and none per read.*
- **Forbids:** a shift at a computed count, which `K66` decision 3 forbids
  already; any lane access by index, since `KeccakSt` has none.

### Shape C: the state as 200 bytes, Go's form
- **Form:** the consumer holds 200 `Bytes`, XORs into them, and converts to
  `KeccakSt` and back around each permutation, 25 loads and 25 stores.
- **Costs:** `Bytes` has no indexed write (`E244` SPEC:64), so each absorb
  rebuilds the 200 bytes: an allocation per block, red at R5a. Two conversions
  per permutation call.
- **Forbids:** nothing a consumer needs; it fails requirement 5.

### The home, H1 against H2
- **H1, in `lib/crypto/keccak-p.chiral` beside `KeccakSt`.** One import for each
  consumer, and the map keeps reaching `KeccakSt` if `N54` later keeps its
  constructor. It is a second gate over E205's module, which K16's Shape A
  forbids (E205 SPEC:134), so its rows join phase 38: a revisit of E205's
  audited SPEC, and phase 38 gains `K67`'s wait and, through it, `E176`'s fail routine,
  though none of E205's checks reads a byte.
- **H2, `lib/crypto/keccak-state.chiral` importing `crypto/keccak-p`.** E205,
  its SPEC and phase 38 are untouched. Its own phase and judge. Each
  importer names both modules, which `N53` will require of anything that also
  calls the permutation or names `KeccakSt`. The map builds and cases `KeccakSt`, so it
  needs `KeccakSt`'s constructor exported to it. `N54`'s form and default are open
  (`docs/arcs/enforcement-arc.md:608`, questions 1 and 3), and no consumer
  needs `KeccakSt` kept: no guarantee rides a bare state, and the guarantees that do
  ride a state sit in the wrappers `E206` and `E244` keep (the sponge's state,
  the session, `K44`'s snapshot).

## 5. The call

- **Chosen:** Shape B in H2. B is the only shape that serves both consumers'
  measured positions with no allocation in the absorb, and it is the surface
  the Keyak reference is written against (KEYAKMOTOR:58-62). H2 keeps E205's
  audited SPEC and phase 38 off `K67`'s wait, as `K67`'s audited decision 9
  already reasoned in capturing the map as a row of its own *"since `E205` is
  `audited` and the map has its own gate"* (`K67.md:197`), and K16's one-gate
  rule leaves H1 no gate of its own.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Lanes or bytes | RESOLVED: bytes, Shape B | §2's position table: tails of any length, pads at byte 135 and at the tail's end, Keyak's frame bytes at 192 to 195 and Inject from 168. Shape A puts a `bcat` per block into `E244`'s Inject loop, R5a's mutant (`E244` SPEC:139-140), or a second statement of the map in the core. XKCP's interface is bytes at an offset (HXXKCP:153-187) |
| 2 | The surface | RESOLVED: four defs, `ks-xor-in`, `ks-xor-byte`, `ks-out`, `ks-out-xor`. The row's two become four. `ks-xor-byte` places the low byte of its `I64` argument, `(i64->bits (bandi b 255))` ⚑ *2026-10-15, E251 SPEC:34: this named no byte value* | `ks-xor-byte` is the frame byte and the pad byte with no one-byte `Bytes` allocated per call (R5a). `ks-out-xor` is Keyak's Crypt, `O = s ⊕ I` (KEYAKV2:389), which XKCP calls as `ExtractAndAddBytes` (KEYAKMOTOR:396); without it the core XORs output bytes one cell at a time or cases `KeccakSt`. Keyak's overwrite on unwrap, `s[ωC] ← x`, is the XOR of `O`, as XKCP does it (KEYAKMOTOR:396-397), so no overwrite entry. The low byte is the tree's one-byte writers' reading, `bput-u8` and `cc-b1`, and XKCP's, HXXKCP:153 *"unsigned char byte"*; unmasked, bits 8 and up of a value past 255 land in the lane's next byte (E251 SPEC:34) |
| 3 | The home | RESOLVED: H2, `lib/crypto/keccak-state.chiral`, `(module crypto/keccak-state (cat A) (alt upper))`, importing `prelude/prelude` and `crypto/keccak-p` | §4's H1 against H2: K16's Shape A (E205 SPEC:134) and `K67.md:197`, whose *"belongs beside `E205`'s `St`"* names the map's owner as the permutation's side, which a module over `crypto/keccak-p` keeps. **Buildable before `N54`:** probed 2026-10-15 on the tracked binary, a `(cat A)` module importing another builds and cases the other's constructor, through a quantity-1 parameter and a record with a quantity-1 field, and runs, exit 42; every constructor leaves its module today (`lib/module/loader.chiral:207-212`). **E205's gate:** unchanged. **Importers:** `E206`'s module and `E244`'s core import it beside `crypto/keccak-p`; the fixture imports both; the judge imports neither (`docs/arcs/parts/enforcement-N10.md:222`) |
| 3a | `KeccakSt`'s constructor under `N54` | DEFERRED(`enforcement/N54`) | H2 needs the constructor exported to this module. `N54`'s design owes the constraint: its form either keeps export-all as the default (its question 3) or lets `crypto/keccak-p` export `KeccakSt` with its constructor. If E205 ever keeps it, the map moves into E205's module by a revisit, and K16's rule then puts its rows in phase 38 |
| 4 | The partial lane | RESOLVED: in place. A lane across a range end folds its overlapping bytes by `bget` into literal shifts 0 to 56; a single byte lands by an eight-arm case on `pos mod 8`. No zero-padded copy and no computed count. **Written out per byte offset:** the lane helper holds eight arms, `j` from 0 to 7 as literals, each a compare of `8K + j` against `[pos, pos + len)` and, when inside, `(shl (i64->bits (bget src (+ src-off (- (+ (* 8 K) j) pos)))) 8j)` with `8j` written as its literal; `K` enters only a byte index, never a count, so one helper serves all 25 fields. A fold walked over `j` names a binder of its def in its count and is refused (`docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md:160`, C7). **Cost:** per absorb two compares per field to classify it, and at most two crossing lanes of eight arms each, at most 16 `bget` beside at most 25 `load-le 64`; unmeasured | `K66` decision 3 refuses a computed count at `Bits` (`K66.md:236`). Every rate is whole lanes (KEYAKV2:561, :565; 136 and 168 as 17 and 21 lanes), so the partial lane arises only at a data tail or a single byte |
| 5 | A range past the state's byte 200, or past the source's end | RESOLVED: a range guard, `crypto-primitives/K74`'s `(range-guard lim pos len)`, at each def's entry, under `docs/decisions/decision-state-map-range-guard.md` (`records/author-calls.md:742`, dissolved 2026-10-14, its adversarial check held at `714c0df8`; author veto open). The state range is checked against 200 in all four, `ks-xor-byte` at length 1, and the source range against `(blen src)` in `ks-xor-in` and `ks-out-xor`, the state's first. Each guard returns the length and the def uses it: the state guard's result is the source guard's length, the source guard's result the length the walk reads, and `ks-xor-byte` reads its guard's `1` into the byte's position, the form the SPEC's. A failing check ends through `E176`'s fail routine, naming the guard and the bound that failed | No access leaves the state by form: `KeccakSt` has no lane 25. The note's §1: the source half is read by `E250`'s load and by `bget`, access paths in the bounds class; the state half reads no byte past a buffer, and regularity carries it, since `(ks-out st 190 20)` looks like `(bslice bs 190 210)`, whose third argument is the end (`lib/prelude/prelude.chiral:97`; `lib/lowering/tal/bytes.chiral:150-159`), and `nb-bslice` checks its request before it copies a byte (`docs/arcs/parts/diagnostics-L5.md:743-747`; `docs/definitions/design-principles.md:22-23`). A refusal value, XKCP's debug-only assert, refinement, a general `Bool` guard, a dummy access, Go's reporting clamp, `=>` defs and a fail-only extern fall in its §3. The length is consumed so the guard stays if `E17`'s `dead` is wired: `dead`'s `droppable?` drops an unread prim (`lib/lowering/upper/optimize.chiral:170`), and the shipping path runs `fold` alone (`lib/lowering/compile-back.chiral:243-247`; PRB-122), so today the guard runs read or unread (`K74` decision 3). That this row's own partial-lane `bget` reads fall inside a checked request is a consequence and discharges nothing of `diagnostics/L7`. The guard is `K74`'s `range-guard`, arguments `lim pos len`, returning `len`, lowered inline as four signed compares, `pos ≥ 0`, `len ≥ 0`, `pos ≤ lim` and `len ≤ lim − pos` (`K74` decisions 1, 2 and 5); its inputs are public by decision 10. ⚑ *Revisit 2026-10-14, CP-60: was NEEDS-AUTHOR, the row text below* ⚑ *2026-10-15, `K74.md` §5 and PRB-122: this read "The length is consumed because an unread prim is dropped" and "The guard's name and lowering are `K74`'s, after `E176`'s SPEC settles `E204` against the class's routine (note §5)"* |
| 6 | The state parameter's quantity | RESOLVED: quantity 1 on all four; the two reads return the bytes beside the state in a record whose state field is quantity 1, `(data KsOut () (ks-o (b Bytes) (1 s KeccakSt)))` | E206 SPEC:70, probe P3: a quantity-1 field binder passes only to a quantity-1 parameter, and both consumers hold the state in one (`E244` SPEC:119; E206's `Sq`). A read at quantity ω forces each caller to unpack and rebuild 25 lanes |
| 7 | Names | RESOLVED: the `ks-` prefix, `KsOut` and `ks-o` | No `ks-` name exists in `lib/`, `prog/` or `tools/test/samples/` (§2), no `Bits` operation or `K67` name is taken (`decision-ord-verdict-names.md`), and `chacha.chiral:125`, `:137` hold `st-add` and `st-bytes`, so an `st-` prefix collides in any blob holding both modules. `I64` operations in the module and the gate are spelled `bandi`, `bori`, `shli` and the rest (`decision-bits-op-names.md` §4) |
| 8 | Allocation per call | RESOLVED: the absorbs allocate no `Bytes` and build `KeccakSt` once per call; the reads allocate their output and rebuild `KeccakSt` once per call. G9 measures both and sets the absorb's bar. ⚑ *2026-10-15, E251 SPEC audit: a 25-field `KeccakSt` construction moves `heap-allocated` by 208 B, `8(1 + fields)` (`lib/lowering/x64/mach.chiral:517`), about 1,272 B a Keyak block carrying plaintext with `KsOut`, 624 B a metadata-only block (CP-64); the zero belongs to `crypto-primitives/K20`* | requirement 5 (`docs/arcs/crypto-primitives-arc.md:139`); `E244`'s R5a and R5p (`E244` SPEC:135-140). Whether one `KeccakSt` construction allocates is E205's to measure (R5p); G9 counts the map's constructions so a red R5a names its owner ⚑ *2026-10-15, E251 SPEC:30: the reads were counted by their output alone* |
| 9 | Prior art beyond the in-tree pins | RESOLVED 2026-10-15 in part, FD-142 (`records/findings.md:4572`): the surface is XKCP's documented SnP (XKCPSNPDOC:23-24, :80, :85-107, :143-170; the one lane entry :173), the state opaque (XKCPMOTORDOC:39-40), the four defs its `AddBytes`, `AddByte`, `ExtractBytes` and `ExtractAndAddBytes`; the partial-lane body stays unpinned under Tier O (KECCAKIMPL:2109-2110, :2671-2683 say why the state is opaque); the HXXKCP and KEYAKMOTOR reads below are under `records/author-calls.md:743` ⚑ *was DEFERRED(research, owed in part)* | FD-139 (`records/findings.md:4508`) reads the bound: XKCP's asserts under `#if DEBUG` at each state-byte entry and its unbounded release loop (HXXKCP:155-157, :167-170, :172, :179-182, :357-360, :370-373), libkeccak's contract, HACL\*'s refinement, Jasmin's proof and Go's trapping slice, which decision 5 rests on. Still owed: an FD row reading HXXKCP:153-187, :355-375 and KEYAKMOTOR:58-65, :222-245, :367-397, :474-497, :630 as the state map's surface, and XKCP's 64-bit optimized `AddBytes` partial-lane handling, unpinned (FD-139 §6; from memory: a partial lane assembled and XORed lane-wide). The call rests on §2's consumer positions and R5a, and holds without it. ⚑ *Revisit 2026-10-14, CP-60: the bound was owed here too* |
| 10 | The loaded bytes' secrecy | DEFERRED(`crypto-primitives/K68`, `KL1`) | as `K67` decision 12: every branch reads `pos`, `len`, `src-off` and a buffer's length; `KL1` holds whether a length is a sink |
| 11 | A second representation's map | DEFERRED(`crypto-primitives/K14`, `K51`) | XKCP gives each representation its own interface (HXXKCP is one). `K51`'s byte-wide state is 200 bytes in place, where the map is the identity; each admitted representation states its map in its own admission rows |

**Named limits.** Each absorb and each read builds one `KeccakSt` per call, so Keyak's Crypt and
Inject per block make two absorbs, three single bytes and the Crypt read, six constructions
beside the permutation's; whether that allocates (⚑ *2026-10-15: it does, 208 B a construction, E251 SPEC audit*) was unmeasured until E205's
R5p. A read concatenates up to 25 cells; the order of concatenation is the
SPEC's, and the cost is G9's to record. Each def adds one or two guard calls of four signed compares each, unmeasured (`docs/decisions/decision-state-map-range-guard.md` §2; `K74` decision 5). ⚑ *2026-10-15, E251 SPEC:30 and `K74.md` §3: this read "two absorbs and three single bytes, five constructions" and "three signed compares".*

### Decision 5's row text, as the design run wrote it; now `records/author-calls.md:742`, dissolved 2026-10-14

**Whether a Keccak state-map call whose byte range runs past the state's 200 bytes ends the process, or refuses as a value** · Opened 2026-10-14 from `crypto-primitives/K73`'s design, decision 5 (`docs/arcs/parts/crypto-primitives-K73.md` §5). **In plain words.** The state map XORs bytes into a Keccak state at a byte position and length, and reads them back. Its state has 200 bytes and its lanes are named fields, so nothing can be read or written outside it. A call asking for bytes 190 to 209 can only be cut short or stopped. Every consumer bounds its ranges by its own rate, so such a call is a consumer's bug. The tree has two ways to answer a bad request from a pure module and neither fits cleanly: a kernel operation that traps, which only `K67`'s load and `bslice` are, and a refusal returned as a value, which `E244`'s start and `E220` use. **Options.** (a) the call ends the process through the bounds class's one fail routine (`docs/decisions/decision-bounds-trap-form.md` (a), settled, author veto open), reached by a pure guard operation the tree does not hold: a new kernel operation, typed pure, that checks a condition and ends through that routine; the same guard checks the source range, so the partial lane's `bget` is covered before `diagnostics/L7`. (b) each of the four defs returns a sum with a refusal arm; no new surface, a case at every call site on an arm no correct consumer reaches, and a wrapper per call that `E244`'s R5a may count. (c) XKCP's form, the bound a caller's contract checked only in a debug build (HXXKCP:167-170); the result is silently short, the clamp `records/author-calls.md:97` ruled out at `nb-bslice`. (d) the positions and lengths refined by type: the checker carries constant bounds only and no bound through `+` (`lib/crypto/keccak-p.chiral:56-58`), so every computed length at a call site is refused, and both consumers compute theirs. **Recommended, for a `reconcile` run before the author.** (a), by regularity with the bounds class (`:96`; `docs/definitions/design-principles.md:22-23`): every request past a buffer ends one way. It adds one operation to the language's pure surface, owed as a roster row if ruled; its ending waits on `E176`'s fail routine as `K67`'s load does. Whether `:96`'s row text, which reads the class ENFORCED once every access path traps, reaches a request that leaves no buffer is the scope of a ruling whose words are only *"(c) Two properties"*, so the reconcile run states that reading and the author's veto stands. ⚑ *Revisit 2026-10-14, CP-60: this set "every access path traps" in quotation as `:96`'s ruling, a phrase of the row's own text, and cited XKCP's assert as HXXKCP:166-169.*

## 6. The mint packet

- **Elements: one.** The four defs share one lane walk and one bound, the
  record type is the reads' return, and the gate's rows each read two of them.
- **Band:** `UNASSIGNED`. The arc holds no reserved block (the bundle's arc
  header), so the mint takes the next free number tree-wide.
- **Catalog row:**
  `| E<NN> | **The Keccak state map: a Keccak-f[1600] state's 200 bytes and E205's 25 named lanes, lane x + 5y at byte 8(x + 5y), in one module.** crypto/keccak-state over crypto/keccak-p: ks-xor-in XORs len source bytes from src-off into the state from byte pos, ks-xor-byte XORs one byte at pos, ks-out returns the state's bytes [pos, pos + len), ks-out-xor returns them XORed with a source. A whole lane moves by E250's load-le 64 or store-le 64; a lane across a range end folds its bytes into literal shifts; each absorb builds KeccakSt once and allocates no Bytes. The state is taken at quantity 1, and the reads return it beside their bytes in KsOut. At entry each def checks its state range against 200, and ks-xor-in and ks-out-xor their source range against its length, by K74's range guard, which ends through the bounds class's one fail routine, E176's, naming itself and the bound. Consumers: E206's byte layer and E244's core | Not built | FIPS 202 (FIPS202:17, :35-37); XKCP KeccakP-1600 reference SnP interface (HXXKCP:42, :153-187, :355-375) and Keyak Motorist (KEYAKMOTOR); KECCAKIV1600:865, :868-872, :1666 (OURS) | SH |`
- **Ledger row:**
  `| E<NN> | keccak-state | design | the Keccak state map over E205's KeccakSt: bytes in by XOR at a position and length, one byte in, bytes out alone and XORed, E250's load-le 64 and store-le 64 at whole lanes, the partial lane at literal shifts, one KeccakSt per absorb, K74's range guard at each def's entry | E205, E250, E245, E247, E248, E176, crypto-primitives/K74, records/author-calls.md:742, docs/decisions/decision-state-map-range-guard.md, crypto-primitives/K73 | SH |`
- **Size:** about 170 module lines in one new file,
  `lib/crypto/keccak-state.chiral`: two 25-field constructions of about 30
  lines each, the lane and byte helpers about 50, the two reads about 40, the
  header, record and constants about 20; estimated from
  `lib/crypto/chacha.chiral`'s 163 lines for a 16-word state and E205 step 2's
  estimate for a 25-field rebuild (E205 SPEC:175). The gate, about 570 lines:
  new `tools/test/keccak-state.sh` (about 70), new
  `tools/test/samples/e<NN>_keccak_state_fixture.chiral` (about 180), new
  `prog/gate-keccak-state.chiral` (about 320, on `prog/gate-shamir.chiral`'s
  684 for a gate of twice the rows), and one `run_phase` line at the next free
  number. Outside the compiler's closure: no generation.
- **The gate, for the SPEC to fix.** E208's native floor: the front end
  `tools/test/keccak-state.sh` builds and never judges
  (`tools/test/gate-judge.sh`); the judge, a raw entry module on
  `prog/gate-shamir.chiral`'s shape, imports `evidence/gate-judge`,
  `evidence/expect` and `E248`'s `evidence/pin` and no crypto module, reads
  every vector from its pin line, and runs the fixture root through `gj-run`;
  the fixture imports `crypto/keccak-p` and `crypto/keccak-state` and makes
  every call. Each mutant is the fixture built over a scratch `lib/` with one
  edit to `lib/crypto/keccak-state.chiral`, `JB_LIB` set and
  `CHIRALITY_NO_CACHE=1` (`tools/test/gate-judge.sh:88-98`), its red set
  pinned whole. Each 200-byte read prints as one 400-hex line; the fixture's
  output is about twenty such lines, about 8 KB, estimated, and the SPEC
  measures it and routes it through `gj-write-path` if it passes the few
  lines PRB-118 allows (`records/lenses/problems.md:1658`;
  `lib/evidence/gate-judge.chiral:375`). The fixture's own lane order, a
  case on `KeccakSt` by field name printed in pin order, is the oracle the map is
  checked against; the SPEC fixes whether the lanes reach the fixture from
  the judge by path (E205 step 5's route) or as literals under CP-39.
  - **G1, absorb whole:** the zero state, `ks-xor-in` of KECCAKIV1600:865 at
    0 for 200 bytes; the 25 lanes printed by field name equal `:868-872`.
    Mutant **M-5XY**, the absorb's field `(x, y)` read at byte `8(5x + y)`: red
    at lane 1, `FF97A42D7F8E6FD4` (bytes 40 to 47) for `84D5CCF933C0478A`;
    lanes 0, 6, 12, 18 and 24 stay green, since `x + 5y = 5x + y` on the
    diagonal. Mutant **M-BE**, the absorb through `load-be 64`: red at lane 0,
    `E7DDE140798F25F1` for `F1258F7940E1DDE7`.
  - **G2, read whole:** a state built by the fixture's constructor from
    `:868-872`'s lanes, independent of the absorb; `ks-out` at 0 for 200
    equals `:865`. Mutant **M-5XY-OUT**, the read's field `(x, y)` written at
    byte `8(5x + y)`: red at byte 8. Mutant **M-SBE**, the read through
    `store-be 64`: red at byte 0.
  - **G3, the round trip:** `ks-out` of G1's state gives `:865`. Mutant
    **M-5XY-BOTH**, the transpose in every def: red at G1 and G2, green here;
    it is why the row's gate reads the pin in both directions and never the
    round trip alone.
  - **G4, partial and misaligned ranges:** the zero state, `ks-xor-in` of
    `:865` at `(pos, src-off, len)` for (0, 0, 0), (0, 0, 1), (0, 0, 7),
    (0, 0, 9), (3, 3, 5), (5, 5, 13), (135, 135, 1), (136, 136, 64),
    (168, 0, 24), (192, 192, 4), (199, 199, 1); the 200-byte read equals the
    judge's expected bytes, `:865`'s span placed at `pos` with zeros
    elsewhere. Mutant **M-TAIL**, the trailing partial lane left out: red at
    (0, 0, 7) and (0, 0, 9). Mutant **M-HEAD**, the leading partial lane left
    out: red at (3, 3, 5) and (5, 5, 13). Mutant **M-JSHIFT**, a one-arm edit, the
    fold's arm 0 shift made 8: red at (0, 0, 1) (E251 SPEC:38). ⚑ *2026-10-15: this read "byte `j` of a partial lane at shift `8(j + 1)`", eight edits.* Mutant **M-OFF**, the
    source read at `pos` in place of `src-off`: red at (168, 0, 24).
  - **G5, the XOR law:** a state from `:868-872`'s lanes, `ks-xor-in` of
    `:865` at 0 for 200: every byte 0. The same state at (3, 3, 5): bytes 3
    to 7 are 0 and every other byte is `:865`'s. Mutant **M-NOX**, the absorb
    overwrites: red at the first. Mutant **M-CLOBBER**, a partial lane
    replacing its lane: red at the second.
  - **G6, single bytes:** the zero state, `ks-xor-byte` of `:865`'s byte at
    `p` for `p` in 0, 7, 8, 135, 167, 192, 193, 194, 195 and 199; the read is
    zero but at `p`. The pad law: `0x1F` then `0x80` at 135 give `0x9F`
    (FIPS202:37). Mutant **M-BREV**, a one-arm edit, the byte helper's arm 0 shift made 56: red
    at 0, 8 and 192 (E251 SPEC:38). ⚑ *2026-10-15: this read "the byte at shift `8(7 − p mod 8)`: red at 0 and 7", eight edits.* Mutant **M-BX**, the byte overwriting: red at the pad law.
  - **G7, read and XOR:** a state from `:868-872`'s lanes, `ks-out-xor`
    against KECCAKIV1600:1666, the second example's output, at
    `(pos, src-off, len)` (0, 0, 200), (0, 0, 13), (3, 3, 5), (168, 0, 24);
    the judge computes `:865` XOR `:1666` over each span. Mutant
    **M-OXN**, the state's bytes returned without the XOR: red at each.
    Mutant **M-OXOFF**, the source read at `pos`: red at (168, 0, 24).
  - **G8, the bound**, decision 5. Each failing row is a run of its own, since the call ends the process, and reads the class's line and status as `E176`'s SPEC fixes them, naming `K74`'s guard and the bound that failed, and never `load-le 64`, `bget` or `bslice`. **The state range**, in `ks-xor-in`, `ks-out` and `ks-out-xor` with any source in range, at `(pos, len)` (193, 8), `pos + len` 201, the upper bound; (−1, 8), the lower bound on `pos`; and (0, −1), the lower bound on `len`, which the state guard names since it runs first. In `ks-xor-byte`, `pos` 200, the upper bound, and −1, the lower.
    **The source range**, in `ks-xor-in` and `ks-out-xor` with the state range in bounds, at `(pos, src-off, len)`: (0, −1, 8) over 200 bytes, the lower bound on `src-off`; a short source over a whole lane, (0, 0, 8) over 7 bytes, and over a partial lane, (3, 0, 5) over 4 bytes, which `ks-xor-in`'s walk would otherwise read by `load-le 64` and by an unguarded `bget` (§2). No `K73` call reaches the source guard's own `len` compare, since it receives the length the state guard returned.
    **In range, each returns:** `pos + len` 200 at (192, 192, 8), a source of exactly `src-off + len` bytes at (0, 0, 8) over 8 and (3, 0, 5) over 5, `len` 0 at `pos` 200, and `ks-xor-byte` at 199 (G6). Each row's fixture uses the result, since an unused call may be dropped (`K67` decision 8).
    Mutants, one per range per def, each the guard's call removed and the raw length passed on: **M-NOGUARD-XI**, **M-NOGUARD-O**, **M-NOGUARD-OX** and **M-NOGUARD-XB**, the state guard out of `ks-xor-in`, `ks-out`, `ks-out-xor` and `ks-xor-byte`, each red at its def's state rows, except that **M-NOGUARD-XI** and **M-NOGUARD-OX** are red at (193, 8) and (−1, 8) alone: at (0, −1) the source guard then receives `len` −1 and ends naming the same guard and the same bound, green unless `E176`'s SPEC's line tells the two ranges apart; **M-NOSRC-XI** and **M-NOSRC-OX**, the source guard out of `ks-xor-in` and `ks-out-xor`, each red at its def's source rows.
    **M-SWAP**, `ks-out`'s state guard given `len` for `pos`: red at `ks-out`'s (−1, 8) and (0, −1), the line naming the other bound. **M-LIM**, the module's one state-size constant 200 made 201: red at every def's `pos + len` 201 row and at `ks-xor-byte`'s `pos` 200. **M-SRCPOS**, `ks-xor-in`'s source guard given `pos` for `src-off`: red at its (0, −1, 8), where `E250`'s load ends naming `load-le 64`; green at the short-source rows, where `pos` equals `src-off` or the same bound fails. **M-DROP** is removed as equivalent: the shipping path runs `fold` alone (`lib/lowering/compile-back.chiral:243-247`), so an unread guard still runs, and `K74`'s G7 shows the guard surviving the optimizer read or unread (`K74` decision 3); `E17` wiring `dead` reopens it (PRB-122). ⚑ *2026-10-15, `K74`'s G7, E251 SPEC:37: M-DROP was `ks-xor-in`'s source guard's result unread, read as dropped by `optimize.chiral:170` with the state guard after it by `dead-fix`, red at that def's rows.* A mutant per compare inside the guard is `K74`'s gate, since this row's mutants edit `lib/crypto/keccak-state.chiral` alone.
    The rows wait on `K74` built, and through it on `E176`'s routine. ⚑ *Revisit 2026-10-14, CP-60: G8 read `pos + len` 201, `pos` −1 and a 7-byte source with `len` 8, each "answered as decision 5 rules", one M-NOGUARD red at all three, and the rows waiting on decision 5.*
  - **G9, allocation:** the fixture reads `heap-allocated`
    (`lib/ports/process.port:36`) around N and 2N calls of `ks-xor-in` over a
    192-byte block and of `ks-xor-byte`, and around N and 2N bare `KeccakSt`
    constructions; the judge requires each absorb's delta per call to equal
    one construction's. The reads' deltas over 8, 16, 136, 168 and 200 bytes
    are printed and recorded, with no bar. Mutant **M-BCAT**, a `bcat` of the
    source block into an accumulator in `ks-xor-in`: red.
- **Waits on:** `E205` step 2 (`KeccakSt`, `keccak-st`); `E250` built, `K67`'s element, SPEC audited at phase 51 (`9bc61d7e`), its step 1 waiting on `E245`'s F1 revisit: its stores at its step 2 and its loads at
  its step 3, which waits on `E176`'s fail routine's own commit (`E250` SPEC:163-170), and through it `E245` and `E247`; `crypto-primitives/K74`, the range guard (decision 5), which
  waits on that routine's commit too; `E248` step 4 for the judge's pin reads. ⚑ *Revisit 2026-10-14, CP-60: this named `K67`'s element with its audit BLOCKED on `:741`, and decision 5, ruled, where `K74` stands.*
  G1 to G7 and G9 need no permutation, so this element
  waits on no E205 step past 2.
- **Owed elsewhere, none written by this run:**
  - `E206` SPEC: §2's byte-layer row (`:74`) and step 1's change (`:143`):
    the load and read move to this element's `ks-xor-in`, `ks-xor-byte` and
    `ks-out`; `finish` writes `0x1F` and `0x80` by `ks-xor-byte`; the module
    imports `crypto/keccak-state`.
  - `E244` SPEC: §2's byte-layer row (`:59`) and step 1's wait (`:146`): the
    core imports this element; Crypt is `ks-out-xor` then `ks-xor-in` of
    the output on unwrap or the input on wrap, Inject is `ks-xor-in` from 0 or
    Rs, the frame bytes are `ks-xor-byte` at Ra to Ra+3, the tag is `ks-out`.
    R5a gains a sub-row beside R5p for this element's share, read from G9.
  - `K67`'s design and `E250`'s SPEC: the named limit on the many-word store (`K67.md:209-212`;
    `E250` SPEC:43, a non-goal) now has a row, this one.
  - `enforcement/N54`'s design: the constraint of decision 3a.
  - E205: its state, specced as `St`, and its constructor collided with `lib/crypto/chacha.chiral:66`'s
    `St` in any blob that holds both modules, refused as a data type
    redeclared (`lib/module/loader.chiral:586`). E205's SPEC did not name
    the collision; a stack carrying the ChaCha20-Poly1305 profile (`K58`) and
    Keyak in one program would meet it. Registered as PRB-121 (`records/lenses/problems.md:1700`), owner an E205 revisit or `records/author-calls.md:740`; the constructor `st` collides as well (§2). This element widens no reach, since each importer already imports `crypto/keccak-p`, but it builds and cases the state by its constructor, so the rename landed before this element's SPEC: `KeccakSt`, constructor `keccak-st` (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:165-174`, CP-62). ⚑ *2026-10-15: this read "`St` and its constructor collide" and "a rename lands before this element's SPEC".*
    ⚑ *Audit 2026-10-15: this read "Owed as a problems-lens row or an E205 revisit; this run does not decide which."*
  - Research, one `FD` row: decision 9.
  - The guard's roster row is `crypto-primitives/K74`, on this arc beside its one consumer (`docs/decisions/decision-primitive-with-consumer.md`; `docs/arcs/crypto-primitives-arc.md:1446`), written.
    ⚑ *Revisit 2026-10-14, CP-60: this read "If decision 5 rules (a): a roster row for the pure guard operation, on the lane that owns the kernel's operation set"; the note §5 seats the guard as a site that ends through the class's routine, as `E250`'s load is.*
- **Related:** [[arcs/crypto-primitives-arc]], [[records/author-calls]],
  `docs/arcs/parts/crypto-primitives-K67.md`,
  `docs/arcs/parts/crypto-primitives-K16.md`,
  `docs/arcs/parts/crypto-primitives-K66.md`, `docs/translations/keccak-p.md`,
  `docs/decisions/decision-bounds-trap-form.md`, `docs/decisions/decision-state-map-range-guard.md`.

Every `E#` named here is minted: E176, E204, E205, E206, E208, E220, E244, E245, E247,
E248, E250. Every roster row named exists: `crypto-primitives/K14`, `K16`, `K51`,
`K58`, `K66`, `K67`, `K68`, `K74`, `KL1`, `enforcement/N53`, `N54`,
`diagnostics/L7`.

## 7. Design audit, 2026-10-15

`pipeline-audit` at DESIGN level over the whole artifact, after the revisit
against `records/author-calls.md:742` (CP-60, `13e3ff75`). Bundle:
`python3 tools/pack/pack.py crypto-primitives/K73 --audit design`. Two probes
ran on the tracked `bin/chirality-bin`, in a scratch `lib/` outside the tree.
**Verdict: PASS.** No FLAG. Every fix is in place on its own line, and no
cited line moved.

**Check 1, citation truth.** Each pin line opened on its claim. KECCAKIV1600:865
is 200 bytes; `:868-872` its 25 lanes, lane 0 `F1258F7940E1DDE7` and lane 1
`84D5CCF933C0478A`; bytes 40 to 47 read `D4 6F 8E 7F 2D A4 97 FF`, lane 5
`FF97A42D7F8E6FD4`, so M-5XY's and M-BE's red values hold; `:1666` is the
second example's output. FIPS202:17 carries *"A[x, y, z] = S [w(5y + x) + z]"*,
FIPS202:37 *"XOF q = 1 M || 0x9F"*. KEYAKV2:383 the four frame offsets,
`:389` *"O.P B ( s [ ωC ] ⊕ x )"*, `:561` and `:565` the two rates as the
largest multiple of W. HXXKCP:167-170 the two asserts under `#if DEBUG`,
`:42` the index macro. KEYAKMOTOR:58-62 the five state calls, `:396-397` the
unwrap's extract-and-add then add. Six tree citations were wrong and are
fixed: `E250` SPEC `:167-183` for the types reads `:188-189`, and `:143-154`
for the step order reads `:159-170` (§2) and `:163-170` (Waits on), and the
SPEC is now audited (`9bc61d7e`), not under audit; `lower.chiral:158` is a
use of `St`, its declaration `:124`, and `prog/demo/tomodachi.chiral:47` is a
third `St`; decision 3 cited `K67.md:200`, decision 12, for `:197`, decision 9;
decision 5's comparand read `(bslice bs 190 20)`, and `bslice`'s third
argument is the end (`lib/prelude/prelude.chiral:97`, `bytes.chiral:150-159`),
so the same-looking request is `(bslice bs 190 210)`.

**Check 2, phantom feature.** No bank names the state map. No `ks-` def,
`KsOut`, `ks-o` or `keccak-state` exists in `lib/`, `prog/`,
`tools/test/samples/` or `docs/elements/`. `E205`'s module holds step 1
alone, 61 lines and no `KeccakSt`. The delta is real.

**Check 3, shape honesty.** A, B and C differ in what an entry counts and
where the state lives, and H1 and H2 in the home. **H2 against H1:** K16's
Shape A forbids *"a second gate over the same module"*
(`crypto-primitives-K16.md:183-186`), and `E205` SPEC:134 applies it to
phase 38. H2's gate is over `crypto/keccak-state`: its mutants edit that
file alone (§6), and its fixture imports `crypto/keccak-p` as `E206`'s and
`E244`'s gates will, so it is no second gate over E205's module. The rule
does not forbid H1; it puts H1's rows in phase 38 through a revisit of an
audited SPEC, which §4 says. Read correctly. One sharpening, no fix: under H1
the rows could land as a later E205 step, so phase 38's completion takes
`E250`'s and `K74`'s waits and E205 steps 2 to 5 need not. `K67.md:197`
reads *"belongs beside `E205`'s `St`"*, which decision 3 now reads as the
owner's side, kept by a module over `crypto/keccak-p`.

**Decision 3a, buildable before `N54`.** Probed: module `pk/kp` declares a
two-field type; module `pk/ks`, importing it, takes it at quantity 1, cases
its constructor and returns it in a record with a quantity-1 field; a root
importing both builds and runs, exit 42. Every constructor leaves its module
today (`loader.chiral:207-212`), so H2 builds now. 3a is a constraint on
`N54`'s design, and a correct deferral to a rostered row. Added to
decision 3.

**PRB-121.** Probed: a second `St` beside `crypto/chacha` is refused
`load: data redeclared: St`, and a constructor `st` of another type
`load: st checked against a different data type`. So the collision reaches
the constructor too, and `E205`'s specced state, then `St`, named no constructor. This
element widens no reach: each importer, `E206` and `E244`, already imports
`crypto/keccak-p` for the permutation, and a program holding `E244` and
`K58` meets the collision with or without it. It deepens the cost of the
fix: it is the first module outside E205 to build and case `KeccakSt` by its
constructor. The owed bullet named a row still to write; PRB-121 is it.
Fixed, with the constructor face and the order, rename before this
element's SPEC. ⚑ *2026-10-15, CP-62: "`E205`'s specced `St` names no constructor" read in the present; the state is now `KeccakSt`, constructor `keccak-st` (`E205` SPEC:165-174).*

**The partial lane under the closed count.** `ks-lane-in` takes `K` as a
parameter, so a fold walked over the byte offset would name a binder in its
count, refused by `E245` C7 (`E245` SPEC:160; `K66.md:236`). Shape B's text
allows that reading. Decision 4 now writes the fold out per byte offset:
eight arms, `j` a literal, each a public compare of `8K + j` against the range
and a `shl` by the literal `8j`. `K` enters only a byte index, so one helper
serves all 25 fields and nothing unrolls per lane. Price: two compares per
field, at most two crossing lanes of eight arms, at most 16 `bget` beside at
most 25 `load-le 64` per absorb, unmeasured.

**G8, per range per def.** Each failing row was traced through its mutant.
Two red sets were overstated and four mutants named no def. With
`ks-xor-in`'s or `ks-out-xor`'s state guard removed, (0, −1) hands `len` −1 to
the source guard, which ends naming the same guard and bound: green unless
`E176`'s line tells the ranges apart. M-NOGUARD-XI and -OX now read red at
(193, 8) and (−1, 8). M-SWAP is `ks-out`'s; M-LIM is the module's one
constant; M-SRCPOS is `ks-xor-in`'s, red at (0, −1, 8) by `E250`'s load
naming `load-le 64`, green at the short sources. M-DROP had no site and its
kill rested on `K74`. Unread, a `->` prelude extern is an `i-prim` that
`optimize.chiral:170` drops, and `dead-fix` (`:178-180`) then drops the state
guard that fed it. So M-DROP at `ks-xor-in`'s source guard is red at that
def's state and source rows, while `K74`'s row keeps that form
(`crypto-primitives-arc.md:1446`). If `K74` lowers a kept operation, M-DROP
is equivalent and the SPEC drops it. Killing rows traced: M-NOGUARD-O at all
three of `ks-out`'s state rows; M-NOGUARD-XB at 200 and −1, each a no-op
today; M-NOSRC-XI and -OX at all three source rows, (0, −1, 8) and (0, 0, 8)
by `E250`'s load and (3, 0, 5) by an unguarded `bget`.

**The thirteen call sites** (`decision-state-map-range-guard.md` §2) map onto
the four defs: `ks-xor-in` four (`E206`'s block and tail, `E244`'s Crypt
absorb and Inject), `ks-xor-byte` six (`0x80`, `0x1F`, four frame bytes),
`ks-out` two (`E206`'s squeeze, `E244`'s tag), `ks-out-xor` one (Crypt).
Every def has a consumer, and §6's owed lines say the same. Crypt as
`ks-out-xor` then `ks-xor-in` of P is correct both ways: wrap leaves `s ⊕ P`
= O, unwrap `s ⊕ P` = C. XKCP's wrap writes `AddBytes` then `ExtractBytes`
(KEYAKMOTOR:367-368), an equal order.

**Check 4, decision discipline.** Decision 5 cites a settled note, author
veto open, which is not a blocking FLAG. Decision 7 rests on
`decision-ord-verdict-names.md`, veto open likewise. Decision 6 on `E206`
SPEC:70's probe, and decisions 3a, 10 and 11 defer to rostered rows. No
NEEDS-AUTHOR.

**Check 5, mint packet.** The band is `UNASSIGNED` and the arc holds none.
The catalog row has five cells, the catalog's header form
(`docs/elements/catalog.md:93`), as `E246`'s; the ledger row has six, as
`E250`'s (`docs/elements/ledger.md:503`). Every `E#` either names is minted,
and `K74` is a rostered row. Exactly two lines open `| E<NN>`. `keccak-state`
is unused. The roster row reads `designed`. One element holds: the four defs
share one walk and one bound.

**Prior art.** FD-76, FD-132 and FD-139 pin XKCP's interface, the Motorist
and the bounds handling of five systems. Still owed, as decision 9 says: an
FD row reading XKCP and the Motorist as the map's surface, and XKCP's
optimized 64-bit `AddBytes` partial-lane path, unpinned.

**Outside this file, none written.**
`docs/decisions/decision-state-map-range-guard.md` §1 makes the same
`(bslice bs 190 20)` comparison with `bslice` read as a position and a length;
the request bytes 190 to 209 is `(bslice bs 190 210)`, and the argument stands.
`E205`'s SPEC step 2 named `St` and no constructor, and `st` was taken
(PRB-121). ⚑ *2026-10-15, CP-62: this read "names" and "is taken"; step 2 now names `KeccakSt`, constructor `keccak-st` (`E205` SPEC:165-174).*
