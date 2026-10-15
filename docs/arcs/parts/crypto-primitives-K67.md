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
| the byte read, `bget`, inlined at erase to one `movzx` | `prelude.chiral:97`; `erase-prim` turns it into `n-bget` (`lib/lowering/tal/erase.chiral:163-166`); x64 `x-bgt`, `movzx rax, byte [rax+rcx+8]` (`lib/lowering/x64/mach.chiral:631-633`, `:703-711`). A byte cell holds its length at `[rax]` (`mach.chiral:619`) and its payload from `+8` | IMPLEMENTED, unguarded | every byte reader. P3: `(bget (str->bytes "ab") 40)` completes, exit 100; P3b: `(unpack-u32 (str->bytes "ab") 1)` reads two bytes past the end and completes, exit 100. `diagnostics/L7` and `L8` own the traps at `bget` and `nb-unpack32` (`docs/arcs/diagnostics-arc.md:281-282`), both open. Re-run at audit, 2026-10-14: P3 exits 1 and P3b 98, so the byte read past the end is whatever the heap holds there; both complete, and a form comparing the read against a constant exits on the `false` arm in both |
| a word built on `I64` from eight `bget` bytes | ChaCha's guarded `cc-u32` at width 32 (`chacha.chiral:41-50`); the 64-bit form is measured here only | IMPLEMENTED at 32 | P5: the eight bytes `01` to `07`, `C8` folded by `shl` and `bor` equal −4033248322675080703, `0xC807060504030201` as a signed `I64`, exit 1. P4: 10^7 such loads in a tail loop take 0.094 to 0.099 s against 0.025 to 0.032 s for the same loop with one `bget`, three runs each, so about 7 ns per 64-bit load beyond the loop |
| the trap forms | inline: `x-trap`, `jbe +2; ud2` (`mach.chiral:461`), the arena's alarm (`:493`, `:671`), and `x-trap-if-zero`, `jnz +2; ud2` (`:259`), the division guard D3 (`:173`), each a SIGILL with no line written. In a TAL routine: `nb-arena-fail`, `exit_group` of its code (`lib/lowering/tal/sys.chiral:118-122`), the file's doctrine for *"a real bounds violation"* (`:1073-1076`), which `nb-pool-read-t` takes at an offset below zero and at a read past the pool's size (`:1171`). The trap at `nb-bslice` is ruled (`records/author-calls.md:97`, *"E: trap"*); its one stderr line naming the routine and the failed bound is `L5`'s design, and its fail routine and status are `E176`'s SPEC's to fix (`docs/arcs/parts/diagnostics-L5.md:756-764`), unbuilt | IMPLEMENTED (the inline forms, `nb-pool-read-t`); DESIGNED (`E176`) | heap exhaustion and a zero divisor inline; a pool read out of range. No `Bytes` access traps today. ⚑ *Audit 2026-10-14: this row read the arena alarm alone and "no byte access traps today"* ⚑ *Revisit 2026-10-14: this row read "the ruled trap … writes one stderr line"; the ruling's words are "E: trap", and the line is `L5`'s design (`docs/decisions/decision-bounds-trap-form.md` §1)* |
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
was run by this stage; both are research owed (§5, decision 11). ⚑ *2026-10-15: pinned, FD-140 (`records/findings.md:4529`; X86SDMV2:11682-11683, X86BSWAP:15, :22, :61-68; X86SDMV2:29413, :29419; ModRM/SIB X86SDMV2:2055, :2059, :2081, :2106) and FD-141 (`:4553`; RUSTU64:1240, :1251, :1262); every byte confirmed.*

**Side measurement.** P4's first form referenced the buffer as a top-level
`Bytes` def inside the loop and took 9.9 to 11.9 s for 10^7 iterations, about
1 µs per reference, against 0.09 s with the buffer passed as an argument. The
reading that a top-level `Bytes` def is rebuilt at each reference is inferred
from the timing and was not checked against the lowering. Re-probed at audit,
10^6 iterations of `(bget buf (% i 8))`, three runs each: `buf` a top-level
`(bcat (bcat (str->bytes "abcd") (str->bytes "efgh")) (str->bytes "ijkl"))`
takes 0.065 to 0.069 s, the same bytes passed as an argument 0.003 to 0.004 s,
and a top-level `(str->bytes "abcdefgh")` 0.004 to 0.007 s. The cost follows
the def's construction, about 60 ns a reference for two `bcat`s, which fits a
top-level def evaluated at each reference; the lowering is still unread.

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
the vectors (pinned, and parsed by `E248`). The trap's ending is the bounds
class's fail routine, `E176`'s and unbuilt (`docs/decisions/decision-bounds-trap-form.md`
§4), so it is a wait of this element (decision 5, §6) and no part of its delta.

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
  it serves neither `E248` nor ChaCha. At 64 the routine can trap: TAL holds
  no trap instruction (`lib/lowering/tal/ir.chiral:20-35`), but a routine ends
  the process through `ti-call` to `nb-arena-fail`, as `nb-pool-read-t` does
  (`lib/lowering/tal/sys.chiral:1171`). Each word costs a call. ⚑ *Audit
  2026-10-14: this read "the routine cannot trap either".*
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
  store, and `:96` needs the load to trap. B cannot trap, since the halting
  externs are `=>` (`lib/ports/process.port:13-14`) and a load is pure; C can
  trap at 64 and is refused at 32; only a kernel name keeps R1 at 32,
  and A is the form `E245` already gives every other `Bits` operation, one
  generator and one table. HACL*'s per-algorithm `uints_from_bytes_le` and
  `_be` (HACLHASHDEFS:293-294) is the published form nearest to it.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Where a load lives | RESOLVED: Shape A, in `E245`'s kernel table, lowered by this element at the erase seam | §4. This element edits the generator after `E245` builds it, so `E245`'s SPEC keeps its twenty-one names and its non-goal at `:36-40`; the table stays the one place a `Bits` name is declared (`E245` SPEC §2, the paragraph *"A later extern"*) |
| 2 | One element for both widths and both orders | RESOLVED: yes. Four names per admitted width, generated with C3's names, so width 32 enters with `E247`'s admitted-set edit (C2) and needs no line of its own | C3 generates every conversion pair from `bits-widths` (`E245` SPEC:156). Consumers: 64 LE `E206`, `E244`; 32 BE `E248`; 32 LE ChaCha20 and Poly1305 after `K57`, `K58`. 64 BE has no consumer and is generated and gated with the rest, since a hole in the generator is a second rule |
| 3 | The spelling | RESOLVED: `(load-le w bs off)`, `(load-be w bs off)` with `w` a literal; `(store-le x)`, `(store-be x)`; stored as `"load-le 64"` and the rest | the conversion's literal width (C5, `:158`) and C3's name format. The offset is a run-time `I64`; a store yields `w/8` fresh bytes |
| 4 | How a load is refused when its order is unnamed | RESOLVED: no orderless and no host-order operation exists, so `(load 64 bs 0)` is refused at load as an unknown name, and an `(extern load-le …)` by R16's rule. **A wait, not a fact of the tree:** under `records/author-calls.md:739`'s (b3), dissolved 2026-10-14, its adversarial check holding (`9571a092`, `docs/decisions/decision-ord-verdict-names.md:11-12`, `status: settled`) and the author's veto open, the loader is to refuse a data type, constructor or def that names a `Bits` operation, reading the table (`:116`), so no module could declare its own `load-le`. That refusal is unbuilt: it rides `E245`'s step 3 as the note amends it, and until it builds a `def` of a `Bits` name shadows the prim (`E245` SPEC step 3a's order note). No def, data or constructor in `lib/`, `prog/` or `tools/` is named `load-le`, `load-be`, `store-le` or `store-be` (`grep -rn`, at audit), so the four names enter no shadowing today. A word folded on `I64` from `bget` bytes and entered by `i64->bits` is not refused: the view reads an `I64` and no bytes, so no type sees where the word came from | the ruling names an operation (`records/author-calls.md:626`, expansion 3), and this element supplies one per order. The `I64` route is a named limit, as HACL* leaves it (from memory, owed); the tree's consumers move onto the operations (§6, owed edits to `E248`, `E206`, `E244`), and each consumer's vectors convict a wrong order |
| 5 | A word outside its buffer | RESOLVED: the load traps when the offset is negative or the word's last byte is past the cell's length, with no clamp and no zero fill. Its guard jumps out of line to the bounds class's one fail routine, the routine `E176` builds for `nb-bslice`, so a load past its buffer ends as a slice past its buffer does: one stderr line naming the operation and the failed bound, as `L5` designs it, under the class's own exit status. The load builds after that routine's own commit (§6, Waits on). Left to the SPEC: the jump's encoding, this element's; and how the site names its operation and bound, which `E176`'s SPEC fixes once for the class, among three: an entry per operation and bound, the jump's target naming both, 6 B a bound for a rel32 `jcc` or 7 B for `jbe` and a `call`; an argument set at the site, 12 B in the `call` form; or one entry reading a per-site table at the return address, Go's amd64 form, which needs a table this image lacks. The eliminated `jbe +2; ud2` costs 4 B a bound (`mach.chiral:461`). ⚑ *Revisit 2026-10-14: this cell read "RESOLVED in part … The form of the trap is FLAG F1 (§7), open", F1 since closed by `docs/decisions/decision-bounds-trap-form.md`* | `docs/decisions/decision-bounds-trap-form.md` (`status: settled`, the author's veto open), dissolving `records/author-calls.md:741` to (a): `:96` makes the load an access path of one class, and regularity gives one class one ending; `ud2`, a fail of the load's own and a SIGILL handler are eliminated there (§3), the byte counts at §2 (`lib/lowering/x64/mach.chiral:397`, `:399`), the three naming forms at §5 (GORTPANIC:208, :211-213; FD-137, `records/findings.md:4473`). The clamp is ruled out at `nb-bslice`, and a clamp at the load would leave the class short of ENFORCED by `:96`'s reading. ChaCha's zero-filling `cc-u32` (`chacha.chiral:41-50`) is that consumer's own guard and stays its own. The store writes a fresh cell of its own size and needs no guard. What the line names is `L5`'s design, and the routine, the status and the line's format are `E176`'s SPEC's (`docs/arcs/parts/diagnostics-L5.md:756-764`, `:786-787`; the note §5); the load follows whatever they fix. ⚑ *Revisit 2026-10-14: this read "The trap's exit status and diagnostic are `diagnostics/L6` and `L7`'s, as for `bget`"* |
| 6 | The lowered form on x64 | RESOLVED: the little-endian load is one `mov`, `REX.W + 8B /r` at 64 and `8B /r` at 32 (X86MOV:71-72, :78-79), whose 32-bit write zero-extends and keeps R1 (X86SDMV1:4338, FD-129). The big-endian load is that `mov` and then `bswap`, `0F C8+rd`, with REX.W at 64. Stores are `bswap` for the big-endian order, then `89 /r` into a fresh cell (X86MOV:36-37, :43-44). Before the load, two signed compares of the offset against 0 and against the length less `w/8`, each with a conditional jump out of line to the class's fail routine (decision 5). Both are signed: over a buffer shorter than the word the length less `w/8` is negative, which an unsigned compare reads as a large bound and passes, and an unsigned upper compare would also take every negative offset, so the lower compare could be removed unseen. `movbe` is not used | the host is little-endian (X86SDMV1:1787). `movbe` needs CPUID.01H:ECX.MOVBE[22] (X86SDMV1:7078), and no target declaration states its instruction set (`crypto-primitives/K13`). **`bswap`'s 64-bit form and the `0F C8+rd` encoding are unpinned**: X86SDMV1:10417 states the 32-bit semantics alone. Owed: an `X86BSWAP` pin by `tools/xlat/xlat.sh` and its FD row; until then the gate's big-endian rows convict a wrong byte |
| 7 | The lowered instruction | RESOLVED: an instruction of its own beside `n-bget`, `i-bget` and `ti-bget`, and no `Op` on `ti-prim` | `Op` is *"the CLOSED set of native binary machine ops"* over registers (`lib/prelude/prelude.chiral:31-35`); a load reads memory and traps. The SPEC measures its arms over the ten files of §4's census |
| 8 | Removal of an unused load | RESOLVED: kept, read or unread, while its offset can fail a bound; a load the language proves in range may be dropped unread, since it cannot end. The proof is `enforcement/N18` to `N22`'s and the drop is `E17`'s repaired `dead`; this element builds neither, and its loads all keep their guard. On the shipping path no pass drops one: `opt-tfns` runs `fold` alone and `dead` is excluded (`lib/lowering/compile-back.chiral:243-247`, `:222-230`), and an unread `bget` at 2^40 exits 139, an unread `bslice` 1 (`crypto-primitives-K74.md:68-69`, P1, P2). `E17`'s repair of `dead` keeps it (PRB-122, `records/lenses/problems.md:1714`); the SPEC's G7 unread rows and M-DCE gate it. ⚑ *Revisit 2026-10-15, PRB-122: this cell read "the optimizer may drop it, as it drops an unused `i-bget` (`lib/lowering/upper/optimize.chiral:172`)", which holds of `dead` alone, off the shipping path; the rationale read "`:96`'s property is about the accesses that run; a dropped load reads nothing"* | Decision 5 makes the out-of-range load's ending its defined observable, the class's line and status, so a drop changes what the program does. A dropped load reads nothing, so *no access leaves its buffer* holds either way; but `records/author-calls.md:98` (ruled, D) lets a site shed its check only where the language proves the index in range (`enforcement/N18` to `N22`), and dropping the load sheds its guard. Regularity: `K74`'s `range-guard`, the same class's guard, is kept read or unread (`crypto-primitives-K74.md:218`, decision 3), and one class has one ending (`docs/decisions/decision-bounds-trap-form.md:95`). Prior art: LLVM drops an unused out-of-range load because the access is undefined there, LLVMLANGREF:3802-3804 *"Any memory access must be done through a pointer value associated with an address range of the memory access, otherwise the behavior is undefined"*, and assumes a call returns only under `willreturn` (LLVMLANGREF:2526), which an ending call lacks; Go evaluates an ignored index, GOSPEC:6244 *"_ = x       // evaluate x but ignore it"*, and an out-of-range slice index panics, GOSPEC:3924-3925. No `FD` row reads these pins for this question, owed research; `encoding/binary`'s `_ = b[7]` stays unpinned |
| 9 | The whole state load, or the word alone (`E244` SPEC:59) | RESOLVED: the word alone. The map from a state's bytes to its lanes, lane `x + 5y` at byte `8(x + 5y)`, is the permutation's and belongs beside `E205`'s `St`, imported by `E206` and `E244` | the map is FIPS202's state convention, FIPS202:17 *"A[x, y, z] = S [w(5y + x) + z]"* as the translation reads it (`docs/translations/keccak-p.md:85`; the 200-byte strings under that map at `:267`), and holds no byte order of its own, and SHA-256 and ChaCha20 have no Keccak state. One statement of it serves both Keccak consumers. `E244`'s SPEC hands this choice to this row (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:59`); `E206`'s SPEC places the byte-to-lane load and read in its own step 1 (`docs/elements/specs/E206-keccak-sponge-SPEC.md:74`, `:143`), and `E205`'s SPEC holds no byte map. Its home is captured as a new roster row (§7, owed to the arc) rather than an `E205` step, since `E205` is `audited` and the map has its own gate. ⚑ *Audit 2026-10-14: this cell cited `keccak-p.md:268`, the bit order within a lane, and left the home as "an `E205` SPEC step or a roster row"* |
| 10 | The zero-extended 32-bit word (`K71.md:473`) | RESOLVED by decision 6: the 32-bit `mov` writes a 32-bit register | X86SDMV1:4338. Gate row G6 and mutant M-SX |
| 11 | Prior art beyond the in-tree pins | RESOLVED 2026-10-15, FD-141 (`records/findings.md:4553`) ⚑ *was DEFERRED(research, owed)* | an FD row reading HACLHASHDEFS:287-295, JASMINEXPR:143 and HXGOSHA3:45-56 for byte order, with Rust's `from_le_bytes`, `from_be_bytes`, `from_ne_bytes` and HACL*'s `Lib.ByteSequence` pinned. The call in decision 1 does not rest on it: it rests on `:96`, C9 and C3 |
| 12 | The loaded word's secrecy; the offset and length as public | DEFERRED(`crypto-primitives/K68`, `KL1`) | the row's security condition. A load branches on the offset and the cell's length alone, and no branch or index reads a loaded byte; the class's line names the operation and the failed bound and no operand value (`docs/decisions/decision-bounds-trap-form.md` §4). Whether a length is a sink is `KL1` (`docs/arcs/crypto-primitives-arc.md:1362`); the label is `K68`'s |
| 13 | The reference interpreter's arms for the four names | DEFERRED(`E218`) | as `E247` defers its resolved names to `E218`'s owed revisit (`docs/elements/specs/E247-bits-n-familys-lowering-width-SPEC.md:345-346`) |
| 14 | `eq` at `Bits` (`records/author-calls.md:739`) | RESOLVED: not needed | the gate compares through `bits->i64` and `=i`. `:739` dissolved 2026-10-14 to (b3), `Bits` keeping `eq` (`docs/decisions/decision-ord-verdict-names.md`, `settled` after its adversarial check, `9571a092`, the author's veto open), so the gate could use `eq` once `E245`'s amended step 3 builds; it does not wait on it |

Every disposition above derives from a ruling, a SPEC'd constraint, a settled
decision note or a pinned fact cited beside it; the notes decisions 4, 5 and 14
cite each keep the author's veto open. ⚑ *Audit 2026-10-14: this paragraph opened "No decision needs
the author."* ⚑ *Revisit 2026-10-14: it excepted decision 5's form as FLAG F1.*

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
  `| E<NN> | **Byte order at every load and store of Bits n: load-le, load-be, store-le and store-be at each admitted width, the order in the operation's name.** Four names generated per width in E245's kernel table beside its resolved names ("load-le 64", "store-be 32"); a load takes its width as a literal, (load-le 64 bs off), a store reads it from its operand and yields w/8 fresh bytes; no orderless and no host-order load or store exists, and an extern naming one is refused at load. The load traps when its offset is negative or its word passes the cell's end (records/author-calls.md:96), with no clamp: its guard jumps out of line to the bounds class's one fail routine, E176's, so it ends as a slice past its buffer does, one stderr line naming the operation and the failed bound under the class's status, as diagnostics/L5 designs it and E176's SPEC fixes it (docs/decisions/decision-bounds-trap-form.md). On x64 the little-endian load is one mov, REX.W + 8B /r at 64 and 8B /r at 32, whose 32-bit write keeps E247's zero-extended form; the big-endian load adds bswap; movbe is not used, since a target declares no CPUID feature. Consumers: E206's byte layer and E244's core at 64 little-endian, E248's SHA-256 at 32 big-endian, ChaCha20 and Poly1305 at 32 little-endian once K57 and K58 move them onto Bits 32. Its code is in lib/typing/ and lib/lowering/, held on the crypto arc as K71 is | primitive | RFC9861:1174, FIPS202 (docs/translations/keccak-sponge.md:271), RFC8439:420, FIPS 180-4 (SHA256EX:18-34); Intel SDM MOV via felixcloutier (X86MOV:71-72, :78-79), BSWAP (X86SDMV1:10417), MOVBE (X86SDMV1:7078); HACL* uints_from_bytes_le and _be (HACLHASHDEFS:293-294) | OURS | records/author-calls.md:626 expansion 3 makes byte order a named, typed operation at every load and store of Bits n; E244 step 1 and E206's byte layer wait on it | SH |`
- **Ledger row:**
  `| E<NN> | bits-order | design | byte order at every load and store of Bits n: load-le, load-be, store-le, store-be per admitted width in E245's table, the trapping load, mov and mov with bswap on x64, the 32-bit load in the zero-extended form | E245, E247, E248, E176, records/author-calls.md:626, :96, docs/decisions/decision-bounds-trap-form.md, crypto-primitives/K67 | SH |`
- **Size:** about 210 `lib/` lines over fourteen files, estimated, plus a gate of
  about 250 lines. `lib/typing/kernel.chiral`: the four names in the
  generator, their types and the load's literal-width arm, about 35, on
  `E245`'s C3 to C5; the load's class in `bits-op-class` is what step 3a's
  extern refusal and `:739`'s declaration refusal read. `lib/surface/parse.chiral`:
  the four names in `base-senv`'s prims (`:452`, where `E245` step 3 adds its
  twenty-one), 1. `lib/lowering/compile-back.chiral`: the names in
  `lowerable-prim?` (`:276-284`), whose inline arms name `"bget"` by string and
  which `§4`'s census of `i-bget`, `ti-bget` and `n-bget` misses, and their TAL
  signatures appended inside `prim-table` beside `E247`'s `bits-sigs`, so
  `E247`'s agreement row B10, `bits-resolved`'s names against the signature
  table's, stays green, about 15. `lib/lowering/tal/erase.chiral`: four arms beside `bget`'s
  at `:163-166`, about 25. A new `Judg` arm in `lib/typing/diag.chiral`, if the
  SPEC gives the non-literal width its own reason (G8), moves
  `tools/test/arity.sh`'s two pins. The instruction's constructor and arms in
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
  - **G3, 32 BE:** the 64 padded bytes of `"abc"`, built by the fixture under
    FIPS 180-4's padding (the pinned side is the words), under `load-be 32`
    against SHA256EX:19-34, and the store back. Mutant **M-BE32**, `load-be 32`
    without `bswap`: red at W[0], `0x80636261` read for `0x61626380`. Mutant
    **M-SBE32**, `store-be 32` without `bswap`: red at the store of W[0].
  - **G4, 32 LE:** RFC8439:528-529's 32 key bytes under `load-le 32` against
    the eight words at RFC8439:542-543, and the store back. Mutant **M-REV32**,
    the 32-bit little-endian load with `bswap`: red at the first word.
  - **G5, store over load:** at each width and order, every offset of G1 to G4:
    `store(load(b, i))` equals `bslice b i (i + w/8)`, and `load(store x)`
    equals `x`. At 64 BE, where no published vector reads 64 bits big-endian,
    two laws: `load-be 64` of a lane's bytes reversed equals `load-le 64` of
    them, and `store-be 64 x` equals `store-le 64 x` reversed. Mutant
    **M-BE64**, the 64-bit `bswap` emitting nothing at both halves: the round
    trip stays green and both laws are red. Mutant **M-BSW32AT64**, the 64-bit
    `bswap` without REX.W, a 32-bit swap of the low half: red at the first
    law. These two are what convict a wrong 64-bit encoding while `X86BSWAP`
    is unpinned (decision 6). ⚑ *2026-10-15: pinned, FD-140 (`records/findings.md:4529`; X86SDMV2:11682-11683, X86BSWAP:15, :22, :61-68; X86SDMV2:29413, :29419; ModRM/SIB X86SDMV2:2055, :2059, :2081, :2106) and FD-141 (`:4553`; RUSTU64:1240, :1251, :1262); every byte confirmed.*
  - **G6, R1 at 32:** `(bits->i64 (zext 64 w))`, the stored name
    `"zext 32 64"`, of `w = (load-le 32 b 0)` over bytes `00 00 00 80` is
    2147483648. Mutant **M-SX**, the 32-bit load as `movsxd`: red,
    −2147483648.
  - **G7, the trap:** each of the four loads at each admitted width, at offset `blen − w/8 + 1`, at −1, and at 0 over a
    buffer of `w/8 − 1` bytes, each ends through the class's fail routine (decision 5): the
    class's exit status, and one stderr line naming the load, `load-le 64` and the rest, with the upper
    bound at `blen − w/8 + 1` and over `w/8 − 1` bytes, the lower bound at −1; at `blen − w/8` it
    returns. The status and the line's text are read from `E176`'s SPEC. Each fixture uses its loaded word, and each load at `blen − w/8 + 1` once more binds it unread and still ends, not returning (decision 8); mutant **M-DCE**, `dead` wired after `fold`, red there. ⚑ *Revisit 2026-10-15, PRB-122: this read "(decision 8 drops an unused load)".*
    Mutants: **M-NOGUARD**, the compares removed, the three rows complete, red;
    **M-OBO**, the upper compare against the length less `w/8 − 1`, red at `blen − w/8 + 1` and over `w/8 − 1` bytes, at each load, since each width and order lowers a guard of its own;
    **M-NONEG**, the lower compare removed, red at −1, the upper compare being signed (decision 6); **M-BOUND**, the two bounds' names swapped at the site, red on the line at both bounds;
    **M-UD2**, `ud2` in place of the jump, red at all three on SIGILL and no line. ⚑ *Revisit 2026-10-14: the rows read "the status and output F1's form gives".*
  - **G8, refusals at load:** `(load 64 bs 0)`, `unknown name load`;
    `(load-le 16 bs 0)`, `jg-bits-width`; `(load-le n bs 0)` with `n` bound,
    under a reason the SPEC names (`E245` gives `(Bits n)` its own at R6 and
    names none for a conversion's non-literal target); `(store-le i)` at
    `i : I64`, `type mismatch`; `(extern load-le (-> Bytes I64 I64))`,
    `jg-extern-bits-op`. Mutant **M-GEN**, the four names left out of the
    generator: the extern row loads, red. Once `:739`'s declaration refusal
    builds, a row `(def load-le …)` refused, whose mutant is `M-GEN` again.
  - Every positive row compiles a fixture whose `compile-main` calls the
    operation, so it waits on `E247`'s lowering of `Bits` types; the 32-bit rows
    wait on `E247`'s width-32 entry.
- **Waits on:** `E245` (the table, the conversions' literal width, step 3a),
  `E247` (the `Bits` types lowered, width 32 admitted), `E248` step 4 (the pin
  reader for the gate), and `E176`'s fail routine for the bounds class, as a commit of its own complete with its gate rows, which can land ahead of the trap commit at `nb-bslice` that `L6`'s audit gates (`docs/decisions/decision-bounds-trap-form.md` §4; `docs/arcs/parts/diagnostics-L5.md:788`). `E176` is `design` with no SPEC, and its SPEC waits on `L5`'s `status: blocked`, held by question 7 alone (`:795`). The order of the builds is the dispatching session's. Owed to `E176`'s SPEC, which does not yet exist: the routine and its gate rows planned as a step and commit of their own, and a way for a site outside `nb-bslice` to name its operation and bound; without that step this wait falls back to the trap commit behind `L6`. ⚑ *Revisit 2026-10-14: this named no wait on `E176`.*
- **Owed elsewhere, none written by this run:**
  - `E244` SPEC: §2's byte-layer row (`:59`) and step 1's wait (`:146`) read
    *"the lane load and read"* from `K67`'s home; under decision 9 the core
    imports this element's `load-le 64` and `store-le 64` and the state map
    from the new row's module beside `E205`'s `St` (§7). The note at `:465` is discharged
    by §1.
  - `E206` SPEC: the byte layer (`:74`, `:143`) waits on this element for the
    lane load and read, and on the state map's home.
  - A new roster row, its text in §7: the state map, lane `x + 5y` at byte
    `8(x + 5y)`, two defs, absorb-by-XOR of `n` lanes from bytes at an offset
    and the read of `n` lanes to bytes, one statement for `E206` and `E244`.
  - `E245` SPEC and `E247` SPEC: no revisit now. This element amends their
    tables after both build (decision 1; the size line above): `bits-resolved`
    and `bits-op-class` gain four names per width, `prim-table` their
    signatures, `lowerable-prim?` their names, and `E247`'s B10 then reads 22
    names at 64 on both sides.
  - `E248` SPEC: its load builds each word on `I64` from four `bget` bytes and
    enters by `i64->bits` and `trunc`, and its store cuts bytes on `I64`
    (`:162-173`); under expansion 3 both move onto `load-be 32` and
    `store-be 32`. The order is forced: `E248` step 4, the pin reader, waits
    on step 3, its SHA-256, and this element's gate reads its vectors through
    step 4, so step 3 waiting on this element is a cycle. `E248` builds on
    `I64` as SPEC'd, this element builds, and a `revisit` of `E248` against
    this element's build moves the load and store onto `load-be 32` and
    `store-be 32`. ⚑ *Audit 2026-10-14: this read "Either step 3 waits on this
    element … or a revisit moves them after it builds. The order of the two is
    the dispatching session's."* `:290`'s *"a 32-bit load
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

Every `E#` named here is minted: E176, E205, E206, E218, E244, E245, E247, E248.
Every roster row named exists: `crypto-primitives/K13`, `K57`, `K58`, `K68`,
`K71`, `KL1`, `diagnostics/L5` to `L8`.

## 7. Design audit, 2026-10-14

`pipeline-audit` at DESIGN level, over `python3 tools/pack/pack.py
crypto-primitives/K67 --audit design` at `7dce6390`. **Verdict: BLOCKED** on
FLAG F1. Nothing minted; the roster row stays `designed`.

**Check 1, citation truth.** `records/author-calls.md:96` says what §2 reads:
every access path traps, and a gate with a run mutant shows it. It rules the
clamp out at `nb-bslice` alone, and decision 5's rationale now says so. P3 and
P3b re-run: both complete, at exits 1 and 98, so the exit is the heap's byte
and the claim stands. `mach.chiral:461` is `x-trap`, the arena's alarm, and the
§2 row that said no other trap exists was wrong: the division guard traps by
`ud2` at `:259`, and `nb-pool-read-t` ends the process through `nb-arena-fail`
at `lib/lowering/tal/sys.chiral:1171`; the row is rewritten. Decision 9 cited
`docs/translations/keccak-p.md:268`, the bit order in a lane; the state map is
`:85`, FIPS202:17. Every other §1 and §2 citation opened on its claim:
KECCAKIV1600:865 and `:868-872`, SHA256EX:19-34, RFC8439:420, `:528-529` and
`:542`, RFC9861:1174, X86MOV:36-44 and `:71-79`, X86SDMV1:1787, `:4338`,
`:7078` and `:10417`, HACLHASHDEFS:293-294 and JASMINEXPR:143 under FD-135
(`records/findings.md:4449`), HXGOSHA3:45 and `:56` under FD-76 (`:3085`),
`E245` SPEC C3, C5, C8, C12, R16 and step 3a at `:156`, `:158`, `:161`,
`:165`, `:186` and `:721`, `E247` SPEC `:62`, `:81`, `:86` and `:346`.

**Check 2, phantom feature.** None. No bank names the concept (§2), and the
delta's four parts are absent from `lib/`: no operation between `Bytes` and
`Bits n`, no `bswap` or `movbe` emitted, no trapping byte read.

**Check 3, shape honesty.** B, C and D are distinct. Shape C's "cannot trap"
was false, since a TAL routine traps through `nb-arena-fail`; C stays
eliminated at 32 by `E247`'s C9 and X1, and decision 1 now rests on that.
The trap's form had one shape listed, `ud2`, with no citation that the tree
settles it for a bounds violation. That is F1.

**Check 4, decision discipline.** Decision 5 cited the arena's alarm for a
bounds trap and deferred the status and diagnostic to `L6` and `L7`, which a
`ud2` has already fixed: F1. Decision 4 and decision 14 now mark `:739` as a
wait. The note is `settled` after its adversarial check (`9571a092`), the
author's veto is open, and the declaration refusal is unbuilt. Decision 6's
64-bit `bswap` is owed research. It does not block the mint, because it has
the precedent `K71` decision 14 set for the ModRM table, which `E247`'s
audited SPEC carries (`E247` SPEC, §2's prior art): the gate rows convict a
wrong byte, and G5 now names the two mutants that do it at 64. The bytes,
read unpinned from felixcloutier.com's BSWAP page at audit, are `0F C8+rd`
at 32 and `REX.W + 0F C8+rd` at 64. Decision 9's home was a choice left ⚑ *2026-10-15: pinned, FD-140 (`records/findings.md:4529`; X86SDMV2:11682-11683, X86BSWAP:15, :22, :61-68; X86SDMV2:29413, :29419; ModRM/SIB X86SDMV2:2055, :2059, :2081, :2106) and FD-141 (`:4553`; RUSTU64:1240, :1251, :1262); every byte confirmed.*
between an `E205` step and a roster row; it is captured as a row below.
Decision 12 defers to `K68` and `KL1`, which are roster and research rows
that exist, as `E245`'s non-goals defer to this row.

**Check 5, mint packet.** The band reads `UNASSIGNED`, the arc holding none.
The catalog row has the catalog's eight cells and the ledger row its seven,
and `bits-order` is a fresh slug. Every `E#` the packet names is minted. One
element holds: the generator, the erase arm and the lowered instruction
constrain each other. Fixed in place: the size line, which missed
`lib/surface/parse.chiral:452` and `lib/lowering/compile-back.chiral`
(`lowerable-prim?` names `"bget"` by string at `:281`, so the `i-bget` census
does not find it, and the signature table `E247`'s B10 compares), now
fourteen files and about 210 lines. The gate: G3, G4 and G5 gain named
mutants, G4 reads all eight words at `:542-543`, G5 gains the 64-bit
big-endian store law, G6 takes the source spelling `(zext 64 w)`, G7 consumes
its loaded word (decision 8) and gains `M-OBO` and `M-NONEG`, and G8 names
`M-GEN` and leaves the non-literal width's reason to the SPEC. The `E248`
order was left to the dispatching session and is forced. `E248` step 4 waits on its step 3,
and this gate reads through step 4, so step 3 cannot wait on this element.

**The fit into `E245` and `E247`.** This is a separate element that amends
both tables after both build. It forces no revisit of either SPEC now:
`E245`'s non-goal names this row (`E245` SPEC:36-40). Step 3's
`bits-op-class` and step 3a's refusal read one table, so four new names
enter the extern refusal and `:739`'s declaration refusal unedited. C12's
fixpoint premise holds, since no compiler def applies a load. On `E247`'s
side, `bits-parse` answers `(none)` for a word outside `bits-op-all`, so the
load reaches its own erase arm, and B10 stays green once the signatures sit
in `prim-table` beside `bits-sigs`. Each SPEC owes a §5 link, which is clerical.

**Prior art.** It covers the order, from FD-135 and FD-76 (§2). The bounds
rule at a published load is unpinned. From memory: Go's
`binary.LittleEndian.Uint64` panics on a short slice, Rust's `from_le_bytes`
takes a fixed array so the slice conversion fails first, and HACL*'s
`uint_from_bytes_le` carries the length as a precondition. No query was run.
This is research owed with decision 11's, and F1 does not rest on it.

### FLAG F1, blocking

**In plain words.** When a load runs past its buffer, the program stops. The
question is how it stops. The tree already has two ways, and the design
picked the one that says nothing.

**The question, verbatim.** *A `Bits` load past its buffer ends the process.
Does it end as the ruled bounds trap at `nb-bslice` does, one stderr line
naming the operation and the failed bound and an exit status of its own
(`records/author-calls.md:97`; `docs/arcs/parts/diagnostics-L5.md:756-764`),
in the shape `lib/lowering/tal/sys.chiral:1073-1076` states for a bounds
violation? Or does it end by an inline `ud2`, as the arena's alarm and the
division guard do (`lib/lowering/x64/mach.chiral:461`, `:259`), which the
process reports as SIGILL and no line?*

**What each costs.** `ud2` is four bytes after the compare, and every
out-of-bounds load gives one status with no word of which load failed. The
ruled form puts a cold-path call per load site into the emitted code; the
image's flat label namespace reaches a `sys-lib` routine from emitted code
(`diagnostics-L5.md:332-338`). It gives the class one observable across
`nb-bslice`, the pool, and the inline reads `diagnostics/L7` will trap. Its
fail routine and status are `E176`'s SPEC's to pick (`diagnostics-L5.md:762-764`),
and no `E176` SPEC exists, so under that form this element shares or waits on
that routine.

**Recommended, for a `reconcile` run before the author.** The ruled form, by
the regularity test: one class, one observable. Under it `L7`'s inline `bget`
trap takes the same answer. Whether `:97`'s *"with an error"* reaches past
`nb-bslice` is the scope of an author quote, so the reconcile run states that
reading and the author's veto stands.

⚑ *Closed 2026-10-14.* `records/author-calls.md:741` dissolved to (a) under
`docs/decisions/decision-bounds-trap-form.md` (`status: settled`, the
adversarial check holding at `ef9661cd`, the author's veto open): the load's
guard jumps out of line to the bounds class's one fail routine, `E176`'s, one
stderr line and the class's status. The reconcile run read the question's
premises otherwise: `:97`'s words are *"E: trap"*, the line is `L5`'s design
and no ruling, and `sys.chiral:1073-1076` states a code with no line, option
(c) there. Decision 5, G7 and §6's wait now carry the answer.

### Owed outside this file, as text

- **Roster row, `crypto-primitives` arc, next free id (K73):** *the Keccak
  state map: a state's 200 bytes and its 25 lanes, lane `x + 5y` at byte
  `8(x + 5y)`. **The problem it solves**: `E206`'s byte layer and `E244`'s core
  each need the lanes of a block absorbed from bytes and read back to bytes,
  and two statements of FIPS202:17's map are two places to get it wrong
  (`docs/elements/specs/E244-keyed-duplex-lake-keyak-motorist-SPEC.md:59`).
  Two defs beside `E205`'s `St`, absorb-by-XOR of `n` lanes from bytes at an
  offset and the read of `n` lanes to bytes, over `K67`'s `load-le 64` and
  `store-le 64`. **First consumer**: `E206`'s step 1, then `E244`'s step 1.
  **Gate**: KECCAKIV1600:865 absorbed into the zero state equals the lanes at
  `:868-872`, and the read gives `:865` back; mutant, lanes taken `5x + y`, red
  at lane 1. **Waits on** `K67`.* Req 2 and 3, kind primitive, origin new.
  `E206`'s SPEC step 1 and `E244`'s §2 row then import it.
- **Lens row, `records/lenses/problems.md`, next free PRB:** *a top-level
  def built by an expression is evaluated at each reference.* At audit,
  10^6 references to a top-level `Bytes` built by two `bcat`s took 0.065 to
  0.069 s, and 0.003 to 0.004 s with the same bytes passed as an argument;
  the design's P4 measured about 1 µs a reference on a larger buffer. The
  lowering was not read. Level `lowering`; owner none, `emitted-speed` the
  likely home. A crypto constant table referenced in a round loop meets it.
- **Research, one `FD` row:** an `X86BSWAP` pin (felixcloutier.com BSWAP) by
  `tools/xlat/xlat.sh`, joined to decision 11's byte-order prior art and the
  bounds rule at a published load (Go, Rust, HACL*). ⚑ *2026-10-15: pinned, FD-140 (`records/findings.md:4529`; X86SDMV2:11682-11683, X86BSWAP:15, :22, :61-68; X86SDMV2:29413, :29419; ModRM/SIB X86SDMV2:2055, :2059, :2081, :2106) and FD-141 (`:4553`; RUSTU64:1240, :1251, :1262); every byte confirmed.*
- **`E245` SPEC §5** and **`E247` SPEC §5**: one link each, as §6 lists. **`E248`
  SPEC**: a `revisit` after this element builds, the order above. **`E206`
  SPEC step 1** and **`E244` SPEC §2**: the state map moves to the new row.
- **`diagnostics/L7`**: its design reads F1's answer for the inline `bget` trap.

**Next step.** A DESIGN re-audit bounded to decision 5 and the lines it
reaches (§2's trap row, §3, decisions 6 and 12), G7, and §6's catalog row,
ledger row and wait, then the mint with `python3 tools/pack/pack.py crypto-primitives/K67 --mint`.
⚑ *Revisit 2026-10-14: this read "F1 to a `reconcile` run" first.*

## 8. Design re-audit, 2026-10-14

`pipeline-audit` at DESIGN level, bounded to the lines the revisit at
`8e84c516` changed: decision 5 and what it reaches (§2's trap row, §3,
decisions 6 and 12, the paragraph after the table), G7, §6's catalog row,
ledger row and wait, and F1's close. Ground:
`docs/decisions/decision-bounds-trap-form.md`, `settled` at `ef9661cd`. What
§7 passed and these edits leave alone was not re-read. **Verdict: PASS.** No
FLAG. The mint is `python3 tools/pack/pack.py crypto-primitives/K67 --mint`.

**Check 1, citation truth.** Each cited line opened on its claim:
`records/author-calls.md:97`, *"E: trap"*; `:741`, dissolved to (a);
`diagnostics-L5.md:756-764`, the line naming `nb-bslice` and the bound and the
SPEC picking routine and status; `:788`, `L6` before the trap commit; `:795`,
question 7 alone holding `blocked`; `mach.chiral:173`, `:259`, `:397`
(`enc-jne`, 6 B), `:399` (`enc-call`), `:461` (`jbe +2; ud2`, 4 B), `:493`,
`:671`; `sys.chiral:118-122`, `:1073-1076`, `:1171` (both bounds to
`nb-arena-fail` at −22); GORTPANIC:106, :208, :211-213; FD-137 at
`records/findings.md:4473`. One cell misread its source. Decision 5 said
"`ud2` costs 4 B". `ud2` is two bytes, and the 4 B is `jbe +2; ud2`, a bound's
sequence (`mach.chiral:461`, the note §2). Fixed.

**Check 4, decision discipline.** Decision 5 now says what the note says. The
ending is the class's routine, `E176`'s, and the load follows it. The line's
content is `L5`'s design, and the routine, the status and the line's format
are `E176`'s SPEC's. The note §5 and `diagnostics-L5.md:786-787` give that SPEC
the message too, and the cell had left the message out. Fixed. The cell now
also states the line as `L5`'s design, not as a fact of the tree. The naming
is left among the note's three forms, with its byte counts. The paragraph
after the table said decision 5's note alone keeps the author's veto open.
Decisions 4 and 14 rest on `decision-ord-verdict-names.md`, whose veto is
open too. Fixed. Decision 12 reads the note §4 on secrecy exactly.

**The gate, G7.** The rows read the status and the line's text from `E176`'s
SPEC (`:285`), so they can be written now. Two defects:

- *The guard's signedness was unstated, and M-NONEG depended on it.* Under an
  unsigned upper compare, −1 fails the upper bound. Removing the lower compare
  then changes nothing, so M-NONEG survives every row, and the line at −1
  names the upper bound. The short-buffer row needs the signed reading anyway,
  since the length less `w/8` is −1 over 7 bytes. Decision 6 now fixes both
  compares as signed and gives the reason. M-NONEG cites it.
- *G7 tested `load-le 64` alone.* Each width and order lowers a guard of its
  own (decision 6), so an off-by-one at `load-be 32` or `load-be 64` survived
  every row. G3 at offset 60 of 64 bytes kills a 32-bit guard copied from
  width 64, but nothing kills the other direction. G7 now runs each load at
  `blen − w/8 + 1`, at −1 and at 0 over `w/8 − 1` bytes, and returns at
  `blen − w/8`. M-OBO said "red at `blen − 7`" alone. Over 7 bytes the
  mutant's bound is 0, so offset 0 returns there too. Now it reads red at both
  upper rows.

Killing rows, under signed compares: M-NOGUARD, all three rows complete
(each reads at most one byte outside the payload, inside the cell's header or
the heap, as P3b measured). M-OBO, both upper rows. M-NONEG, −1. M-BOUND,
all three, on the line. M-UD2, all three, SIGILL and no line. The lower
off-by-one and the upper too-strict compare are killed by the positive rows,
which load each order and width at 0 and at `blen − w/8`: G1 at 192 of 200
bytes, G3 and G4 at the last word, G5's 64-bit big-endian law over one lane.

**Check 5, mint packet.** The catalog row has seven cells in the order
`E245` and `E247` take (`docs/elements/catalog.md:676`, `:678`). The ledger
row has six (`docs/elements/ledger.md:501`, `E248`'s shape). §7 called that
"seven", counting pipes. Its dependency cell holds E245, E247, E248 and E176,
all minted (E176 `design`, `ledger.md:318`), and citations beside them, as
`E245`'s and `E247`'s rows hold (`ledger.md:498`, `:500`). The band is
`UNASSIGNED` and the arc holds none. `bits-order` is used nowhere else in
`docs/` or `lib/`. Exactly two lines in the file open `| E<NN>`, the two
`--mint` reads. The roster row reads `designed`. The catalog row stated the
line as built fact. It now says `L5` designs the line and `E176`'s SPEC fixes it.

**The wait.** §6 states it as the routine's own commit, complete with its gate
rows, ahead of the trap commit `L6` gates (`diagnostics-L5.md:788`), behind
`L5`'s question 7 (`:795`). That is the note §4's reading. Nothing owed that
commit split to `E176`'s SPEC, and `L5`'s list of what that SPEC needs
(`:783-791`) holds no such step. So the wait now names it as owed, with
the fallback: without the step, the load waits on the trap commit behind
`L6`.

**F1's close** (`:460-467`) reads the note correctly: (a), `:97`'s words
*"E: trap"*, the line `L5`'s, and `sys.chiral:1073-1076` as option (c).

**Prior art.** FD-137 now pins the bounds failure at Go, Rust, Swift, libc++,
HACL\* and Jasmin. Part of §7's "bounds rule at a published load is unpinned"
is discharged: Go and Rust at the routine, HACL\* at DCHACLBS:135. Rust's
`from_le_bytes` and the byte-order reading stay owed with decision 11. ⚑ *2026-10-15: pinned, FD-140 (`records/findings.md:4529`; X86SDMV2:11682-11683, X86BSWAP:15, :22, :61-68; X86SDMV2:29413, :29419; ModRM/SIB X86SDMV2:2055, :2059, :2081, :2106) and FD-141 (`:4553`; RUSTU64:1240, :1251, :1262); every byte confirmed.*

**Outside this file, for the dispatching session, none written.**
`records/author-calls.md:741`'s Owed has `E176`'s SPEC fix the line "with the
operation's name as an argument". The note leaves that among three forms
(§5). The register row is narrower than its note. §6's owed list still reads
"a new roster row, its text in §7", and that row exists as
`crypto-primitives/K73` (`docs/arcs/crypto-primitives-arc.md:1435`).
