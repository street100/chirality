---
row: crypto-primitives/K67
arc: crypto-primitives
title: byte order at every load and store of `Bits n`. **The problem it solves**: a lane read from bytes is little-endian by the published definition, RFC9861:1174 *"is interpreted as a 64-bit word in little-endian format."*, and that order lives in a sentence, so a big-endian load round-trips on its own host and fails every published vector (`docs/translations/keccak-p.md:193`). `records/author-calls.md:626` expansion 3 makes byte order a named, typed operation at every load and store of `Bits n`, so each load and store names its order. **First consumer**: `E206`'s byte layer, the lane load of translation row 15 (`docs/translations/keccak-sponge.md:271`), which waits on the family (`docs/elements/specs/E206-keccak-sponge-SPEC.md:74`); then every module that absorbs bytes into the state. **Gate**: the published vectors through the load, with a byte-reversed load as the mutant red at the first vector, and store over load as the identity at each width. **Security condition**: a load's offset and length are public, the length route UNS-54 lists, `KL1`. **Waits on** `K66`
kind: primitive
origin: new
req: 2, 3
status: draft
updated: 2026-10-14
---

# crypto-primitives/K67: byte order at every load and store of `Bits n`. **The problem it solves**: a lane read from bytes is little-endian by the published definition, RFC9861:1174 *"is interpreted as a 64-bit word in little-endian format."*, and that order lives in a sentence, so a big-endian load round-trips on its own host and fails every published vector (`docs/translations/keccak-p.md:193`). `records/author-calls.md:626` expansion 3 makes byte order a named, typed operation at every load and store of `Bits n`, so each load and store names its order. **First consumer**: `E206`'s byte layer, the lane load of translation row 15 (`docs/translations/keccak-sponge.md:271`), which waits on the family (`docs/elements/specs/E206-keccak-sponge-SPEC.md:74`); then every module that absorbs bytes into the state. **Gate**: the published vectors through the load, with a byte-reversed load as the mutant red at the first vector, and store over load as the identity at each width. **Security condition**: a load's offset and length are public, the length route UNS-54 lists, `KL1`. **Waits on** `K66`

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** every operation that moves a `Bits n` word between `Bytes` and
  the word names its byte order, at each width the family admits, so a lane
  read in the wrong order is a different operation with a different name, and
  a load never reads a byte outside its buffer.
- **Serves:** requirement 2 of [[arcs/crypto-primitives-arc]], *"The permutation is a family parameterized only where the mathematics is, and a target below its floor fails to construct"* (`docs/arcs/crypto-primitives-arc.md:102`), and requirement 3, *"Correctness is checked by laws and by a differential, beside the vectors"* (`:107`); the arc assigns both to this row at `:1368`. The ruling it carries out is `records/author-calls.md:626`, expansion 3: *"byte order as a named, typed operation at every load and store of `Bits n`"*.
- **Goal:** [[goals/own-web]], condition 4 (`docs/goals/own-web.md:46`).
- **Consumers.** At width 64, little-endian: `E206`'s byte layer, the lane
  load of translation row 15 (`docs/elements/specs/E206-keccak-sponge-SPEC.md:74`,
  `:143`; `docs/translations/keccak-sponge.md:271`), and `E244`'s core, whose
  step 1 waits on this row designed, minted and built
  (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:59`,
  `:109`, `:146`). At width 32, big-endian: `E248`'s SHA-256, which reads its
  message words and writes its digest words big-endian
  (`docs/elements/specs/E248-pin-reader-sha-256-that-SPEC.md:162-173`). At
  width 32, little-endian: ChaCha20 and Poly1305, whose words are read
  little-endian (RFC8439:420 "reading the bytes in little-endian order, in 4-byte chunks.")
  and which run on masked `I64` today (`lib/crypto/chacha.chiral:41-50`,
  `lib/crypto/poly1305.chiral:65-68`, `:138-139`), so they become consumers
  when `crypto-primitives/K57` and `K58` move them onto `Bits 32`.

## 2. What the tree holds

Measured 2026-10-14 at `7937318`. Probes P1 to P5 ran as `bin/chirality run`
or `bin/chirality compile` on scratch files in the session scratchpad, each
with a `compile-main` def; the files are not in the tree.

- **Bank:** none. No bank in [[banks/INDEX]] names byte order, a word's load
  or the machine word (searched `docs/banks/*.md` for `endian`, `byte order`,
  `pack-u32`, `bget` and `word`; the only hits are `docs/banks/erasure.md`'s
  erased word, a different concept). `docs/arcs/parts/crypto-primitives-K71.md:475`
  already lists *"a bank for words and the machine operation set"* as needed
  and unrostered. This run's write surface excludes `docs/banks/`, so the bank
  is owed to a bank-building run, and §2 below stands in as the census.

| what exists | where | rung | reached by |
|---|---|---|---|
| a little-endian 32-bit load on `I64`, `unpack-u32`, its order stated in a comment alone | extern `lib/prelude/prelude.chiral:102`; lowered to the TAL routine `nb-unpack32` (`lib/lowering/tal/erase.chiral:137`), four `ti-bget` reads folded by `* 256` (`lib/lowering/tal/bytes.chiral:225-243`); the order is the comment *"little-endian packing"* at `bytes.chiral:188` | IMPLEMENTED | ChaCha20's key and nonce words (`lib/crypto/chacha.chiral:46`), Poly1305's key and blocks (`lib/crypto/poly1305.chiral:65-68`, `:138-139`, `:174-177`), the runtime's pipe pair (`lib/lowering/tal/sys.chiral:835-837`). P1: `unpack-u32` over bytes `01 02 03 04` equals 67305985, `0x04030201`, exit 1 |
| a little-endian 32-bit store, `pack-u32`, and 16-bit forms | `prelude.chiral:101`, `:103-104`; `nb-pack32` writes four `ti-bput` bytes by `% 256` and `/ 256` (`bytes.chiral:189-208`), commented *"non-negative domain"* | IMPLEMENTED | ChaCha20's block out (`chacha.chiral:141-146`), Poly1305's tag (`poly1305.chiral:178-179`, `:190`), the emitter's rel32 and imm32 fields (`lib/lowering/compile-emit.chiral:30`, `:63-124`). P2: `pack-u32` of −1 gives bytes 0 and 1 both 255, so the comment's domain is conservative at −1 |
| the byte read, `bget`, inlined at erase to one `movzx` | `prelude.chiral:97`; `erase-prim` turns it into `n-bget` (`lib/lowering/tal/erase.chiral:163-166`); x64 `x-bgt`, `movzx rax, byte [rax+rcx+8]` (`lib/lowering/x64/mach.chiral:631-633`, `:703-711`). A byte cell holds its length at `[rax]` (`mach.chiral:619`) and its payload from `+8` | IMPLEMENTED, unguarded | every byte reader. P3: `(bget (str->bytes "ab") 40)` completes, exit 100; P3b: `(unpack-u32 (str->bytes "ab") 1)` reads two bytes past the end and completes, exit 100. `diagnostics/L7` and `L8` own the traps at `bget` and `nb-unpack32` (`docs/arcs/diagnostics-arc.md:281-282`), both open |
| a word built on `I64` from eight `bget` bytes | ChaCha's guarded `cc-u32` at width 32 (`chacha.chiral:41-50`); the 64-bit form is measured here only | IMPLEMENTED at 32 | P5: the eight bytes `01` to `07`, `C8` folded by `shl` and `bor` equal −4033248322675080703, `0xC807060504030201` as a signed `I64`, exit 1. P4: 10^7 such loads in a tail loop take 0.094 to 0.099 s against 0.025 to 0.032 s for the same loop with one `bget`, three runs each, so about 7 ns per 64-bit load beyond the loop |
| the trap form | `x-trap`, `jbe +2; ud2` (`mach.chiral:461`), the arena's alarm (`:493`) | IMPLEMENTED | heap exhaustion only. No byte access traps today |
| `Bits n`, its views and conversions | `E245`: the operations are one kernel table, the resolved names `"<op> <w>"` generated per admitted width by one generator (C3, `docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md:156`); a conversion's literal width argument is elaborated away (C5, `:158`); the views `bits->i64` and `i64->bits` at 64 alone and width 32 reached by `trunc` (C8, `:161`); an extern naming a `Bits` operation refused at load (R16, `:186`; step 3a, `:721`). Byte order is a non-goal handed to this row (`:36-40`) | DESIGNED (SPEC'd, unbuilt) | `E205`, `E248`, `E247` |
| the lowering | `E247`: a `Bits 32` word held zero-extended in a 64-bit slot, rule R1, *"R1 holds only if every producer keeps it"* (`docs/arcs/parts/crypto-primitives-K71.md:347`, `:473`); an extern whose type names `Bits 32` is refused where its signature lowers (C9 and X1, `docs/elements/specs/E247-bits-n-familys-lowering-width-SPEC.md:62`, `:81`, `:86`); `K67`'s 32-bit load left as residue (`:346`; `K71.md:560`) | DESIGNED (SPEC'd, unbuilt) | `E245`'s run rows, `E248` |
| the bounds ruling | `records/author-calls.md:96`, ruled 2026-10-01: *no access leaves its buffer* is ENFORCED once every access path traps and a gate with a run mutant shows it, and the clamp is ruled out at `nb-bslice` | ruled | `diagnostics/L5` to `L8`, `enforcement/N20` |
| the published order | RFC9861:1174 "is interpreted as a 64-bit word in little-endian format."; the translation's bug-class row (`docs/translations/keccak-p.md:193`) and carrier rows (`:213`, `:253`); FIPS202's byte order (`docs/translations/keccak-sponge.md:271`, row 15). The host is little-endian, X86SDMV1:1787 "Intel 64 and IA-32 processors are “little endian” machines; this means" | pinned | `E205`, `E206`, `E244` |
| the published vectors | Keccak: KECCAKIV1600:864-872 prints one permutation input as 200 bytes (`:865`) and as 25 lanes (`:868-872`), first lane `F1258F7940E1DDE7` from bytes `E7 DD E1 40 79 8F 25 F1`. SHA-256: SHA256EX:18-34, the block words of `"abc"`, W[0] `61626380` (`:19`). ChaCha20: RFC8439:528-529 the key bytes `00` to `1f`, and RFC8439:542 their words `03020100 07060504 0b0a0908 0f0e0d0c` | pinned | `E248`'s `pin-text` parses KECCAKIV lanes and 200-byte state lines and FIPS 180-4 words (`docs/elements/catalog.md:679`) |
| the x86 forms | `mov` loads, X86MOV:71-72 "8B /r" "MOV r32, r/m32" and X86MOV:78-79 "REX.W + 8B /r" "MOV r64, r/m64"; stores X86MOV:36-37 and :43-44 "REX.W + 89 /r"; a 32-bit write zero-extends, X86SDMV1:4338 (FD-129, `records/findings.md:4285`). `bswap`, X86SDMV1:10417 "The BSWAP (byte swap) instruction reverses the byte order in a 32-bit register operand." and its 64-bit form and encoding unpinned. `movbe`, X86SDMV1:7078 "Processor support of MOVBE is enumerated by CPUID.01H:ECX.MOVBE[22] = 1." | 32-bit `mov` pinned; `bswap` at 64 unpinned | nothing in `lib/` emits `bswap` or `movbe`; `docs/benchmarks/OPT-CANDIDATES-2026-09.md:122`, `:319` list the byte-swap idiom and instruction as absent |
| the ledger | `docs/definitions/status-ledger.md` names no rung for byte order or for `Bits n` (the bundle's §8 range) | none | |

**Prior art, from pins already in the tree.**

| system | where the order lives | pin |
|---|---|---|
| HACL* | named per algorithm at the word-sequence load: MD5 takes `uints_from_bytes_le`, SHA-2 `uints_from_bytes_be`, width and secrecy as type arguments, HACLHASHDEFS:293 "| MD5 -> Lib.ByteSequence.uints_from_bytes_le #U32 #SEC" and HACLHASHDEFS:294 "| SHA1 | SHA2_224 | SHA2_256 -> Lib.ByteSequence.uints_from_bytes_be #U32 #SEC" | pinned under FD-135 (`records/findings.md:4449`) |
| Jasmin | one order for the language, JASMINEXPR:143 "Note: Jasmin semantics specifies the conversion between bytes and words as little-endian." | pinned under FD-135 |
| Go | the host decides: on a big-endian host each lane goes through `byteorder.LEUint64`, and on a little-endian host the state's bytes are reinterpreted as words, HXGOSHA3:45 "if cpu.BigEndian {" and HXGOSHA3:56 "a = (*[25]uint64)(unsafe.Pointer(da))" | pinned under FD-76 |

HACL*'s form is the nearest: the order is part of the operation's name and the
width a type argument. Go's little-endian path is the bug class this row
exists for, a host-order read whose correctness rests on the host. No FD row
states the byte-order reading of these pins, and Rust's
`from_le_bytes`/`from_be_bytes`/`from_ne_bytes` and HACL*'s
`Lib.ByteSequence` signatures are from memory and unpinned. No external query
was run by this stage; both are research owed (§5, decision 11).

**Side measurement.** P4's first form referenced the buffer as a top-level
`Bytes` def inside the loop and took 9.9 to 11.9 s for 10^7 iterations, about
1 µs per reference, against 0.09 s with the buffer passed as an argument. The
reading that a top-level `Bytes` def is rebuilt at each reference is inferred
from the timing and was not checked against the lowering.

## 3. The delta

The tree holds a little-endian 32-bit load and store on `I64` whose order
lives in a comment (`bytes.chiral:188`), a byte read that does not trap, and
no operation at all between `Bytes` and `Bits n`. `E245` and `E247` leave the
operation to this row by name. Missing:

1. the operations: a load and a store per admitted width and per order, each
   naming its order, typed at the width, with no orderless and no host-order
   form;
2. the bounds rule at the load: an offset whose word does not lie inside the
   buffer traps, under `records/author-calls.md:96`;
3. the lowered form: one `mov` for the little-endian order, a `mov` and a
   `bswap` for the big-endian order, the 32-bit forms keeping R1;
4. the gate: the published vectors through the load at each width and order,
   the byte-reversed load as the mutant, store over load as the identity.

What is not missing: the published order (pinned), the host order (pinned),
the vectors (pinned, and parsed by `E248`), the trap form (`mach.chiral:461`).

**Verdict:** a real delta, one element.

## 4. The shapes

### Shape A: four operations in `E245`'s kernel table, lowered by this element
- **Form:** `load-le`, `load-be`, `store-le`, `store-be`, generated for each
  width in `bits-widths` beside C3's names, resolved `"load-le 64"`,
  `"store-be 32"`. A load takes the width as a literal first argument, as a
  conversion takes its target (C5), `(load-le 64 bs off)` at
  `(-> Bytes I64 (Bits w))` after the literal. A store reads the width from its
  operand, `(store-be x)` at `(-> (Bits w) Bytes)`, a fresh cell of `w/8`
  bytes. The erase seam inlines each, beside `bget`'s path
  (`erase.chiral:163-166`), into an instruction of its own whose x64 form is
  the guard, then `mov`, then `bswap` for the big-endian order.
- **Costs:** a kernel edit inside the compiler's closure (the generator, four
  types, one elaboration arm reusing the conversion's literal width), and a
  new lowered instruction through every file that carries `bget`'s: a census of
  `i-bget`, `ti-bget` and `n-bget` finds ten files under `lib/lowering/` and
  `lib/typing/erased-nf.chiral` (`grep -rn`, 2026-10-14). One BUILD RULE cycle.
- **Forbids:** a load with no order, a host-order load, and an extern taking
  any of the four names (R16's rule reads the table). Wanted: these are the
  ruling's refusals.

### Shape B: a library module of defs over `bget` and `E245`'s views
- **Form:** `lib/crypto/` defs `load-le64 (-> Bytes I64 (Bits 64))` and the
  rest, each folding eight or four `bget` bytes on `I64` by `shli` and `bori`
  and entering by `i64->bits` (and `trunc` at 32); stores by `bits->i64`, two
  `pack-u32` and `bcat`. No compiler change.
- **Costs:** P4's 7 ns per 64-bit load, eight `movzx` and fourteen shift and
  or instructions, against one `mov`; a store allocates three cells per word.
  It cannot trap: `bget` does not (P3), and a `(cat A)` module has no trap to
  call, so an out-of-range word either reads past the buffer, PRB-115's class,
  or is clamped, which `:96` rules out. A guard returning `(Maybe (Bits 64))`
  keeps the buffer but allocates a cell per lane against requirement 5's *"no
  allocation in an inner loop"* (`docs/arcs/crypto-primitives-arc.md:139-140`).
- **Forbids:** nothing a module could not write for itself; the order is a
  def's name and its index arithmetic.

### Shape C: prelude externs lowered to TAL routines, as `unpack-u32` is
- **Form:** `(extern load-le64 (-> Bytes I64 (Bits 64)))` and the rest, each
  mapped by `prim2lib` to a routine in `lib/lowering/tal/bytes.chiral`.
- **Costs:** at width 32 it is refused by `E247`'s own rule, an extern whose
  type names `Bits 32` (C9, X1), since its return is a word no arm produced, so
  it serves neither `E248` nor ChaCha. TAL has no trap instruction
  (`lib/lowering/tal/ir.chiral:20-35`), so the routine cannot trap either.
- **Forbids:** at 64, as Shape A; at 32, itself.

### Shape D: the order as a type index
- **Form:** a byte span typed by its order, `(Le Bytes)` or a word
  `(Bits 64 le)`, the load reading the index.
- **Costs:** a second index on a type former `E245` builds over one literal
  width, and on every operation's type; bytes carry no order, an
  interpretation of a span does, so one buffer read at two orders (none here)
  would need two types for one value.
- **Forbids:** nothing Shape A does not, at a type change across the family.

## 5. The call

- **Chosen:** Shape A. The ruling needs the order named at every load and
  store, and `:96` needs the load to trap. Only a lowered operation can trap
  (B and C cannot), only a kernel name keeps R1 at 32 (C is refused there),
  and A is the form `E245` already gives every other `Bits` operation, one
  generator and one table. HACL*'s per-algorithm `uints_from_bytes_le` and
  `_be` (HACLHASHDEFS:293-294) is the published form nearest to it.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Where a load lives | RESOLVED: Shape A, in `E245`'s kernel table, lowered by this element at the erase seam | §4. This element edits the generator after `E245` builds it, so `E245`'s SPEC keeps its twenty-one names and its non-goal at `:36-40`; the table stays the one place a `Bits` name is declared (`E245` SPEC §2, the paragraph *"A later extern"*) |
| 2 | One element for both widths and both orders | RESOLVED: yes. Four names per admitted width, generated with C3's names, so width 32 enters with `E247`'s admitted-set edit (C2) and needs no line of its own | C3 generates every conversion pair from `bits-widths` (`E245` SPEC:156). Consumers: 64 LE `E206`, `E244`; 32 BE `E248`; 32 LE ChaCha20 and Poly1305 after `K57`, `K58`. 64 BE has no consumer and is generated and gated with the rest, since a hole in the generator is a second rule |
| 3 | The spelling | RESOLVED: `(load-le w bs off)`, `(load-be w bs off)` with `w` a literal; `(store-le x)`, `(store-be x)`; stored as `"load-le 64"` and the rest | the conversion's literal width (C5, `:158`) and C3's name format. The offset is a run-time `I64`; a store yields `w/8` fresh bytes |
| 4 | How a load is refused when its order is unnamed | RESOLVED: no orderless and no host-order operation exists, so `(load 64 bs 0)` is refused at load as an unknown name, and an `(extern load-le …)` by R16's rule. Under `records/author-calls.md:739`'s (b3), dissolved 2026-10-14 and owing its adversarial check, the loader also refuses a data type, constructor or def that names a `Bits` operation, so no module declares its own `load-le`. A word folded on `I64` from `bget` bytes and entered by `i64->bits` is not refused: the view reads an `I64` and no bytes, so no type sees where the word came from | the ruling names an operation (`records/author-calls.md:626`, expansion 3), and this element supplies one per order. The `I64` route is a named limit, as HACL* leaves it (from memory, owed); the tree's consumers move onto the operations (§6, owed edits to `E248`, `E206`, `E244`), and each consumer's vectors convict a wrong order |
| 5 | A word outside its buffer | RESOLVED: the load traps, by `x-trap`'s `ud2` (`mach.chiral:461`), when the offset is negative or the word's last byte is past the cell's length. No clamp and no zero fill | `records/author-calls.md:96`: every access path traps, the clamp ruled out. ChaCha's zero-filling `cc-u32` (`chacha.chiral:41-50`) is that consumer's own guard and stays its own. The store writes a fresh cell of its own size and needs no guard. The trap's exit status and diagnostic are `diagnostics/L6` and `L7`'s, as for `bget` |
| 6 | The lowered form on x64 | RESOLVED: the little-endian load is one `mov`, `REX.W + 8B /r` at 64 and `8B /r` at 32 (X86MOV:71-72, :78-79), whose 32-bit write zero-extends and keeps R1 (X86SDMV1:4338, FD-129). The big-endian load is that `mov` and then `bswap`, `0F C8+rd`, with REX.W at 64. Stores are `bswap` for the big-endian order, then `89 /r` into a fresh cell (X86MOV:36-37, :43-44). Before the load, two compares of the offset against 0 and against the length less `w/8`, and the trap. `movbe` is not used | the host is little-endian (X86SDMV1:1787). `movbe` needs CPUID.01H:ECX.MOVBE[22] (X86SDMV1:7078), and no target declaration states its instruction set (`crypto-primitives/K13`). **`bswap`'s 64-bit form and the `0F C8+rd` encoding are unpinned**: X86SDMV1:10417 states the 32-bit semantics alone. Owed: an `X86BSWAP` pin by `tools/xlat/xlat.sh` and its FD row; until then the gate's big-endian rows convict a wrong byte |
| 7 | The lowered instruction | RESOLVED: an instruction of its own beside `n-bget`, `i-bget` and `ti-bget`, and no `Op` on `ti-prim` | `Op` is *"the CLOSED set of native binary machine ops"* over registers (`lib/prelude/prelude.chiral:31-35`); a load reads memory and traps. The SPEC measures its arms over the ten files of §4's census |
| 8 | Removal of an unused load | RESOLVED: the optimizer may drop it, as it drops an unused `i-bget` (`lib/lowering/upper/optimize.chiral:172`) | `:96`'s property is about the accesses that run; a dropped load reads nothing |
| 9 | The whole state load, or the word alone (`E244` SPEC:59) | RESOLVED: the word alone. The map from a state's bytes to its lanes, lane `x + 5y` at byte `8(x + 5y)`, is the permutation's and belongs beside `E205`'s `St`, imported by `E206` and `E244` | the map is FIPS202's state convention as the translation reads it (`docs/translations/keccak-p.md:268`) and holds no byte order of its own, and SHA-256 and ChaCha20 have no Keccak state. One statement of it serves both Keccak consumers. Its home is owed (§6): an `E205` SPEC step or a roster row |
| 10 | The zero-extended 32-bit word (`K71.md:473`) | RESOLVED by decision 6: the 32-bit `mov` writes a 32-bit register | X86SDMV1:4338. Gate row G6 and mutant M-SX |
| 11 | Prior art beyond the in-tree pins | DEFERRED(research, owed) | an FD row reading HACLHASHDEFS:287-295, JASMINEXPR:143 and HXGOSHA3:45-56 for byte order, with Rust's `from_le_bytes`, `from_be_bytes`, `from_ne_bytes` and HACL*'s `Lib.ByteSequence` pinned. The call in decision 1 does not rest on it: it rests on `:96`, C9 and C3 |
| 12 | The loaded word's secrecy; the offset and length as public | DEFERRED(`crypto-primitives/K68`, `KL1`) | the row's security condition. A load branches on the offset and the cell's length alone, and no branch or index reads a loaded byte. Whether a length is a sink is `KL1` (`docs/arcs/crypto-primitives-arc.md:1362`); the label is `K68`'s |
| 13 | The reference interpreter's arms for the four names | DEFERRED(`E218`) | as `E247` defers its resolved names to `E218`'s owed revisit (`docs/elements/specs/E247-bits-n-familys-lowering-width-SPEC.md:345-346`) |
| 14 | `eq` at `Bits` (`records/author-calls.md:739`) | RESOLVED: not needed | the gate compares through `bits->i64` and `=i`. `:739` dissolved 2026-10-14 to (b3), `Bits` keeping `eq` (`docs/decisions/decision-ord-verdict-names.md`, `draft`, adversarial check owed), so the gate could use `eq` once that lands; it does not wait on it |

No decision needs the author. Every disposition above derives from a ruling,
a SPEC'd constraint or a pinned fact cited beside it.

**Named limits.** A word folded on `I64` and entered by `i64->bits` carries
its order in index arithmetic, unrefused (decision 4). A store yields one
fresh cell per word, so a squeeze of seventeen lanes concatenates seventeen
cells; the cost is unmeasured and no row holds a many-word store.

## 6. The mint packet

- **Elements: one.** The names, their types and their lowering constrain each
  other: the generator writes the resolved names the erase seam reads, the
  32-bit arms keep R1 only if every producer does, and the trap and the `mov`
  are one instruction's lowering. Width 32 rides in on `E247`'s admitted-set
  edit and shares every site with 64.
- **Band:** `UNASSIGNED`. The arc holds no reserved block (the bundle's arc
  header), so the mint takes the next free number tree-wide.
- **Catalog row:**
  `| E<NN> | **Byte order at every load and store of Bits n: load-le, load-be, store-le and store-be at each admitted width, the order in the operation's name.** Four names generated per width in E245's kernel table beside its resolved names ("load-le 64", "store-be 32"); a load takes its width as a literal, (load-le 64 bs off), a store reads it from its operand and yields w/8 fresh bytes; no orderless and no host-order load or store exists, and an extern naming one is refused at load. The load traps by ud2 when its offset is negative or its word passes the cell's end (records/author-calls.md:96), with no clamp. On x64 the little-endian load is one mov, REX.W + 8B /r at 64 and 8B /r at 32, whose 32-bit write keeps E247's zero-extended form; the big-endian load adds bswap; movbe is not used, since a target declares no CPUID feature. Consumers: E206's byte layer and E244's core at 64 little-endian, E248's SHA-256 at 32 big-endian, ChaCha20 and Poly1305 at 32 little-endian once K57 and K58 move them onto Bits 32. Its code is in lib/typing/ and lib/lowering/, held on the crypto arc as K71 is | primitive | RFC9861:1174, FIPS202 (docs/translations/keccak-sponge.md:271), RFC8439:420, FIPS 180-4 (SHA256EX:18-34); Intel SDM MOV via felixcloutier (X86MOV:71-72, :78-79), BSWAP (X86SDMV1:10417), MOVBE (X86SDMV1:7078); HACL* uints_from_bytes_le and _be (HACLHASHDEFS:293-294) | OURS | records/author-calls.md:626 expansion 3 makes byte order a named, typed operation at every load and store of Bits n; E244 step 1 and E206's byte layer wait on it | SH |`
- **Ledger row:**
  `| E<NN> | bits-order | design | byte order at every load and store of Bits n: load-le, load-be, store-le, store-be per admitted width in E245's table, the trapping load, mov and mov with bswap on x64, the 32-bit load in the zero-extended form | E245, E247, E248, records/author-calls.md:626, :96, crypto-primitives/K67 | SH |`
- **Size:** about 190 `lib/` lines over twelve files, estimated, plus a gate of
  about 250 lines. `lib/typing/kernel.chiral`: the four names in the
  generator, their types and the load's literal-width arm, about 35, on
  `E245`'s C3 to C5. `lib/lowering/tal/erase.chiral`: four arms beside `bget`'s
  at `:163-166`, about 25. The instruction's constructor and arms in
  `lib/lowering/tal/ir.chiral`, `ssa.chiral`, `reify.chiral`, `eval.chiral`,
  `check.chiral`, `lib/lowering/upper/optimize.chiral` (four arms),
  `lib/lowering/mach/emit-core.chiral` and `lib/typing/erased-nf.chiral`,
  about 40, on the one-to-four lines `i-bget` takes in each (§4's census).
  `lib/lowering/x64/mach.chiral`: the guard, the two `mov` loads, the two
  stores after `x-bnw` (`:657`), and `bswap` at both widths, about 90,
  scaled from `x-bgt` and `x-bpt` (`:703-718`). Inside the compiler's closure,
  so one BUILD RULE cycle: build-new, test, promote, and the fixpoint at
  `C1 == C2`, since no compiler def applies the four names.
- **The gate, for the SPEC to fix.** Each row reads its vector through `E248`'s
  `evidence/pin`, so the gate waits on `E248` step 4.
  - **G1, 64 LE load:** KECCAKIV1600:865's 200 bytes, `load-le 64` at offsets
    0 to 192 by 8, against the 25 lanes at `:868-872`. Mutant **M-REV**, the
    little-endian load lowered with `bswap`: red at lane 0, `E7DDE140798F25F1`
    read for `F1258F7940E1DDE7`.
  - **G2, 64 LE store:** the 25 lanes stored and concatenated equal `:865`.
    Mutant **M-SREV**, the store with `bswap`: red at lane 0.
  - **G3, 32 BE:** the 64 padded bytes of `"abc"` under `load-be 32` against
    SHA256EX:19-34, and the store back. Mutant, `load-be` without `bswap`: red
    at W[0], `0x80636261` read for `0x61626380`.
  - **G4, 32 LE:** RFC8439:528-529's key bytes under `load-le 32` against
    RFC8439:542's words, and the store back. Mutant M-REV at 32: red at the
    first word.
  - **G5, store over load:** at each width and order, every offset of G1 to G4:
    `store(load(b, i))` equals `bslice b i (i + w/8)`, and `load(store x)`
    equals `x`; at 64 BE, the law that `load-be 64` of a lane's bytes reversed
    equals `load-le 64` of them, since no published vector reads 64 bits
    big-endian.
  - **G6, R1 at 32:** `bits->i64 (zext 32 64 w)` of `(load-le 32 b 0)` over
    bytes `00 00 00 80` is 2147483648. Mutant **M-SX**, the 32-bit load as
    `movsxd`: red, −2147483648.
  - **G7, the trap:** `load-le 64` at offset `blen − 7`, at −1 and over a
    7-byte buffer each ends at the trap; at `blen − 8` it returns. Mutant
    **M-NOGUARD**, the compares removed: the three rows complete and are red.
  - **G8, refusals at load:** `(load 64 bs 0)`; `(load-le 16 bs 0)`,
    `jg-bits-width`; `(load-le n bs 0)` with `n` bound; `(store-le i)` at
    `i : I64`, `type mismatch`; `(extern load-le (-> Bytes I64 I64))`,
    `jg-extern-bits-op`. Mutant, the four names left out of the generator: the
    extern row loads, red.
  - Every positive row compiles a fixture whose `compile-main` calls the
    operation, so it waits on `E247`'s lowering of `Bits` types; the 32-bit rows
    wait on `E247`'s width-32 entry.
- **Waits on:** `E245` (the table, the conversions' literal width, step 3a),
  `E247` (the `Bits` types lowered, width 32 admitted), `E248` step 4 (the pin
  reader for the gate).
- **Owed elsewhere, none written by this run:**
  - `E244` SPEC: §2's byte-layer row (`:59`) and step 1's wait (`:146`) read
    *"the lane load and read"* from `K67`'s home; under decision 9 the core
    imports this element's `load-le 64` and `store-le 64` and the state map
    from its owed home beside `E205`'s `St`. The note at `:465` is discharged
    by §1.
  - `E206` SPEC: the byte layer (`:74`, `:143`) waits on this element for the
    lane load and read, and on the state map's home.
  - `E205`, or a new roster row: the state map, lane `x + 5y` at byte
    `8(x + 5y)`, two defs, absorb-by-XOR of `n` lanes from bytes at an offset
    and the read of `n` lanes to bytes, one statement for `E206` and `E244`.
  - `E248` SPEC: its load builds each word on `I64` from four `bget` bytes and
    enters by `i64->bits` and `trunc`, and its store cuts bytes on `I64`
    (`:162-173`); under expansion 3 both move onto `load-be 32` and
    `store-be 32`. Either step 3 waits on this element, which waits on what
    `E248` step 2 already waits on, or a revisit moves them after it builds.
    The order of the two is the dispatching session's. `:290`'s *"a 32-bit load
    from bytes, which E247 defers and this element does not use"* is answered.
  - `E245` SPEC: a link in §5 that the generator gains this element's four
    names after step 4; C3's count of names at 64 then reads 22.
  - `E247` SPEC: the residue line at `:346` and `K71.md:473` discharged by
    decision 10.
  - `crypto-primitives/K57`, `K58`: when ChaCha20 and Poly1305 move onto
    `Bits 32`, their word reads and writes are `load-le 32` and `store-le 32`.
  - A bank for words and byte order (`K71.md:475`), and an `X86BSWAP` pin.
- **Related:** [[arcs/crypto-primitives-arc]], [[records/author-calls]],
  `docs/arcs/parts/crypto-primitives-K66.md`,
  `docs/arcs/parts/crypto-primitives-K71.md`, `docs/translations/keccak-p.md`,
  `docs/translations/keccak-sponge.md`.

Every `E#` named here is minted: E205, E206, E218, E244, E245, E247, E248.
Every roster row named exists: `crypto-primitives/K13`, `K57`, `K58`, `K68`,
`K71`, `KL1`, `diagnostics/L5` to `L8`.
