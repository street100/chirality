---
row: substrate-floor/SU19
arc: substrate-floor
title: `i64->str` at `INT_MIN` stays inside its cell
kind: primitive
origin: new
req: 1
status: audited
updated: 2026-11-07
---

# substrate-floor/SU19: `i64->str` at `INT_MIN` stays inside its cell

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** `i64->str` returns the decimal spelling of every `I64`, and
  `INT_MIN` comes back as the twenty bytes `-9223372036854775808`. Every byte the
  routine writes lands inside the cell it allocated, and both helpers it calls
  end on every word. A phase asserts the spelling beside the
  `-9223372036854775807` control PRB-78 records
  (`records/lenses/problems.md:1102`), and a mutant per leg reddens it.
- **Boundary:** the wrap of `0 - n` is `substrate-floor/SU7`'s to assert
  (`docs/arcs/substrate-floor-arc.md:192`) and the cell header `SU8`'s. A trap
  at a caller-indexed routine is `diagnostics/L5` to `L8`
  (`docs/arcs/diagnostics-arc.md:279-282`). `str->i64` folding a decimal past
  the range into a wrapped value (`lib/prelude/prelude.chiral:139-147`) is a
  parser's defect and stays outside. Two digits per step is speed, and the
  speed goal is [[goals/emitted-speed]].
- **Serves:** requirement 1 of [[arcs/substrate-floor-arc]], "Every element of
  this arc is discriminated by an assertion a phase runs"
  (`docs/arcs/substrate-floor-arc.md:127`).
- **Goal:** [[goals/self-hosting]], condition 4
  (`docs/goals/self-hosting.md:52`), through requirement 1.
  [[goals/enforcement]], condition 1, widened to every class in [[bug-classes]]
  by `records/author-calls.md:94`, through two rows:
  `docs/definitions/bug-classes.md:54`, whose 2026-11-06 note names this row for
  the write at `nb-i64s`, and `:73`, non-termination, which the fill's
  unreachable exit (§2) is an instance of.

## 2. What the tree holds

- **Bank:** [[banks/memory]] seats the byte cell in S3, "byte cells
  `[len][payload]` over native arena cells", IMPLEMENTED
  (`docs/arcs/substrate-floor-arc.md:85`, the arc's own §3 reading of the
  bank). No bank refracts integer rendering. [[banks/text]] names payloads and
  total functions over them and holds no shard for a number's spelling.
  **The position:** a byte builder, [[banks/attack-position]] Shard 1
  (`docs/banks/attack-position.md:60-86`), swept against `E84`. Its eighteen
  classes are answered for this routine under *The position sweep*, after §5.

Every `lib/` citation below is at HEAD `73139603`. `lib/lowering/tal/bytes.chiral`,
`lib/lowering/tal/erase.chiral` and `lib/prelude/prelude.chiral` carry no
working-tree edit in the session's opening status.

| what exists | where | rung | reached by |
|---|---|---|---|
| the extern, total over `I64` with no refinement on its domain | `lib/prelude/prelude.chiral:87` | IMPLEMENTED | 25 modules under `lib/` name `i64->str` (`grep -rl`, 2026-11-07), among them `lib/lowering/compile-front.chiral` and `compile-back.chiral` inside the compiler's closure |
| the binding to the TAL routine | `lib/lowering/tal/erase.chiral:118` | IMPLEMENTED | every lowered call |
| `nb-i64s`: a zero arm writing `'0'` into a one-byte cell (`:296-304`); a negative arm taking `0 - n` (`:309`), counting it (`:310`), allocating the count plus one (`:312-313`), writing `'-'` at index 0 (`:315`) and filling (`:316`); a positive arm counting and filling (`:319-323`) | `lib/lowering/tal/bytes.chiral:294-328` | IMPLEMENTED, the defect | `i64->str`; `nb-rb-cg` at `lib/lowering/tal/sys.chiral:1671`; the working tree's uncommitted edit to that file moves the call to `:1775` and adds a second at `:1847` |
| `nb-digits`: 1 when `n < 10` by the signed compare (`:261-264`), else one more than the count of `n div 10` (`:266-270`) | `lib/lowering/tal/bytes.chiral:258-272` | IMPLEMENTED | `nb-i64s` alone |
| `nb-fill`: writes `(n mod 10) + 48` at `pos` (`:277-280`), returns when `n div 10` is 0 (`:281-285`), else recurses at `pos - 1` (`:287-289`) | `lib/lowering/tal/bytes.chiral:274-292` | IMPLEMENTED | `nb-i64s` alone |
| the three registered once in the library list, which is linked whole into every image | `lib/lowering/tal/bytes.chiral:818`; the whole-image link stated at `:831-832` | IMPLEMENTED | every emitted program, the compiler among them |
| Euclidean division: `0 ≤ r < |b|`, so `-7 div 2` is `-4` | `docs/definitions/tal-spec.md:70-72`, `:80`; the emitter's correction stated at `lib/lowering/x64/mach.chiral:159-171` | IMPLEMENTED | every `op-div` and `op-mod` |
| `op-mulhu` and `op-shr` in the `Op` sum | parsed at `lib/lowering/tal/erase.chiral:101`, `:103`; `mulhu` stated at `lib/lowering/x64/mach.chiral:315` and emitted at `:379`, and with an immediate at `:1051` | IMPLEMENTED, gated | Phase 32 (`tools/test/run-tests.sh:374`), `tools/test/mul-widen.sh:3` |
| `ti-bput`, an initialization write with no range check | `lib/lowering/tal/ir.chiral:29` | IMPLEMENTED | every byte routine |
| a literal cell is named by its index in the program's literal table | `lib/lowering/tal/ir.chiral:16-18`, `:26` | IMPLEMENTED | the lowering |
| the library calls no syscall: `ti-sys` occurs in `bytes.chiral` only in the comments at `:34` and `:835` | `lib/lowering/tal/bytes.chiral` | measured 2026-11-07 | |
| the fixture, `(put (i64->str -9223372036854775808))` between two `put`s, returning 9 | `tools/test/samples/punch/runs_i64str_int_min_segv.prog:3` | exits 139 | no phase: Phase 7 skips the punch directory (`tools/test/samples/punch/README.md:3-4`) and Phase 12 sweeps its `reject_*` fixtures alone (`tools/test/test-floor.sh:18`, `:44`), so nothing runs a `runs_*` one |
| the decimal `INT_MIN` asserted anywhere | a grep of `tools/test/*.sh` for `9223372036854775808` returns nothing, 2026-11-07 | absent | |
| the published route: the magnitude read as an unsigned word, divided by `mulhu` and `shr` | `records/findings.md:1617`, FD-57 §6; its `element:` item (e) at `:1624` | researched | |
| the evaluator's planned arm, written over the unsigned magnitude because the native routine is the one PRB-78 convicts | `docs/arcs/parts/enforcement-N35.md:157-158` | DESIGNED | |
| a consumer routed around the defect: lanes printed by nibble | `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:66` | SPEC | Phase 38 |

**Probes, run 2026-11-07 at `73139603`.** Each with `(ulimit -s unlimited;
bin/chirality run FILE)` on the working tree's `bin/chirality-bin`, sha256
`17a6769dc042…`. Each probe is the fixture with the argument of `i64->str`
replaced. The files sit in the session scratchpad, untracked.

| # | argument | result |
|---|---|---|
| P0 | the fixture as tracked | `before`, then SIGSEGV, exit 139 |
| P1 | `(- 0 9223372036854775807)` | `-9223372036854775807`, exit 9 |
| P2 | `9223372036854775807` | `9223372036854775807` printed |
| P3 | `(str->i64 "9223372036854775808")` | `before`, then SIGSEGV, exit 139 |
| P4 | `(- (- 0 9223372036854775807) 1)` | `before`, then SIGSEGV |
| P5 | `(- 0 10)` | `-10` printed |

**The mechanism, read off the code.** For `INT_MIN`, `0 - n` at `:309` is
`INT_MIN` again, and `nb-digits` answers 1 because `INT_MIN < 10` holds at
`:261`. The cell is two bytes (`:312-313`). `nb-fill` writes at index 1, then
at 0 over the `'-'`, then at -1 and below. Its exit at `:283` waits for a zero
quotient, and a Euclidean quotient of a negative by 10 rounds toward minus
infinity: it reaches -1, and `-1 div 10` is -1 with remainder 9
(`docs/definitions/tal-spec.md:70-72`). The fill therefore writes `'9'` at
descending indices without end, through the cell's length word and the arena
beneath it, one real call per byte (`lib/lowering/tal/bytes.chiral:11-13`),
until a write or the stack meets unmapped memory. Which of the two faults first is unmeasured.
The roster row's "writes past a two-byte cell" is an
underwrite: CWE 124 (`CVCWECSV:107`) and 786 (`:638`), with CWE 835's
unreachable exit (`:671`). P3 is the same fault: `s2i-fold` wraps
`9223372036854775808` to `INT_MIN` (`lib/prelude/prelude.chiral:146`) and the
print takes it.

**Two candidate algorithms, simulated.** A Python model of Shapes B and C (§4),
with 64-bit wrap and the Euclidean pin, renders 200,016 values (16 boundaries,
then 200,000 drawn from seed 1) with zero mismatches against Python's own
decimal, `INT_MIN` as `-9223372036854775808` at 20 bytes. Shape C's multiplier
satisfies GM94's condition: `0xCCCCCCCCCCCCCCCD · 10 − 2^67 = 2`, under `2^3`.
The multiplier minus one, and a shift of 4 for 3, each write a byte outside
`'0'..'9'` on 4 of the 16 boundaries; the multiplier plus one passes all 16 and
is no mutant. The script sits in the session scratchpad, untracked.

**Prior art.** FD-57 pins the route. C leaves the magnitude undefined,
`CPPABS:381`, and the published fix reads it unsigned, `LKK19:443`
(`records/findings.md:1617`). Granlund and Montgomery's Theorem 4.2,
`GM94:236`, makes the quotient of any `0 ≤ n < 2^N` exact under one multiply-high
and a shift (`records/findings.md:1597`). Two digits per step through a pair
table is `JEONJEAIII:32` and `:6` (`records/findings.md:1615`). How production
libraries spell `INT_MIN` (Java's `Long.getChars`, Rust's `core::fmt` over
`unsigned_abs`, C++ `to_chars`) is unpinned: a grep of `.planning/sources/` for
`getChars`, `unsigned_abs` and `to_chars` finds only `String.getChars` and an
unrelated `unsigned_abs` call. GM94 decides the exactness this row rests on, so
the gap is recorded in §6 and blocks nothing.

## 3. The delta

The extern, the binding, the cell, `mulhu`, `shr` and an `=i` test all exist
and run. What is missing:

1. `nb-i64s`'s magnitude read as an unsigned word, and `nb-digits` and
   `nb-fill` taking that word, so the count and the fill run one quotient
   sequence that ends at 0 for every input;
2. an assertion: no phase spells `INT_MIN` in decimal (§2), and nothing asserts
   `i64->str`'s output at any boundary;
3. the punch fixture moved under that assertion, where its name stops saying it
   misbehaves.

**Verdict:** a real delta, three TAL routines and one gate.

## 4. The shapes

### Shape A: a denylist arm for `INT_MIN`
- **Form:** `nb-i64s` compares `n` to `INT_MIN` and returns a 20-byte cell
  written byte by byte, since hand-written library TAL can name no literal
  (`lib/lowering/tal/ir.chiral:26`).
- **Costs:** about 45 TAL lines, linked into every image
  (`lib/lowering/tal/bytes.chiral:831-832`).
- **Forbids:** the one input. `nb-fill` still never ends on a negative argument
  and `nb-digits` still counts one, and PRINCIPLES names the shape: "A denylist
  is fragile and never complete" (`PRINCIPLES.md:126-127`).

### Shape B: peel the last digit in the signed domain
- **Form:** for `n < 0`, `q = n div 10` and `r = n mod 10` under the Euclidean
  pin; the last digit is `(10 - r) mod 10`; the high part `(0 - q) - [r ≠ 0]`
  lies in `0..922337203685477580` and goes through today's positive path.
- **Costs:** about 25 TAL lines in the negative arm. The helpers stay as they
  are, with three Euclidean divisions per digit (`records/findings.md:1615`
  counts 57 `idiv`s for 19 digits).
- **Forbids:** the fault at `INT_MIN`. The helpers keep a domain the code never
  states: a negative argument still loops at `:281-285`. Their only caller is
  `nb-i64s` (§2), so the hazard is latent.

### Shape C: the unsigned magnitude, one digit per step
- **Form:** `u` is `0 - n` for `n < 0`, the bit pattern of `|n|`, and `n`
  otherwise. `q = shr(mulhu(u, M), 3)` with `M` the literal
  `-3689348814741910323`, which is `0xCCCCCCCCCCCCCCCD`; `d = u - 10q`.
  `nb-digits` answers 1 when `q =i 0`, else one more than the count of `q`.
  `nb-fill` writes `d + 48` at `pos` and returns when `q =i 0`. `nb-i64s`
  allocates the count, plus one and a `'-'` at index 0 when `n < 0`, and fills
  from the last index. The zero arm folds into the general path.
- **Costs:** three routines rewritten at about today's 71 lines
  (`lib/lowering/tal/bytes.chiral:258-328`). Per digit one `mulhu`, one `shr`,
  one `mul` and one `sub`, in place of `x-div-imm` and `x-mod-imm`, seven and
  nine instructions each holding an `idiv` (`records/findings.md:1597`). Every
  image's bytes change, the compiler's included, so the build reaches its
  fixpoint at `C2 == C3` (`docs/definitions/working-discipline.md:35-41`).
- **Forbids:** every miscounted cell and every endless fill. After the first
  step `q ≤ 1844674407370955161`, so the sequence strictly decreases and ends at
  0 under an equality test that needs no unsigned compare. The count and the
  fill walk the same sequence, so the last write lands at index 0 or 1 for every
  word.

### Shape D: Shape C with two digits per step
- **Form:** FD-57's whole route: a 200-byte pair table, the fill from the end of
  a 20-byte cell, one slice (`records/findings.md:1617`).
- **Costs:** a table hand-written library TAL cannot name today
  (`lib/lowering/tal/ir.chiral:16-18`, `:26`), so a new literal mechanism or 200
  writes per call, and a second allocation for the slice.
- **Forbids:** what C forbids, at half the divisions. The increment is speed,
  and a grep of `docs/arcs/emitted-speed-arc.md` for `i64->str` and `nb-i64s`
  returns nothing, 2026-11-07.

## 5. The call

- **Chosen:** Shape C. A lists one bad input. B leaves two helpers with a domain
  only their single caller knows. C makes every word a valid input to both
  helpers, which holds the byte builder's size class and its underwrite class by
  construction, the first rung in the bank's order
  (`docs/banks/attack-position.md:45-54`). It is complete for correctness, and D
  adds only speed. The evaluator's arm is designed over the same unsigned
  magnitude (`docs/arcs/parts/enforcement-N35.md:157-158`), so the native
  routine and the evaluator compute one algorithm.

**The routine, as the SPEC will state it.** `M = -3689348814741910323`.
`q(u) = shr(mulhu(u, M), 3)`. `nb-digits(u) = 1` if `q(u) =i 0`, else
`1 + nb-digits(q(u))`. `nb-fill(c, u, p)` writes `u - 10·q(u) + 48` at `p`,
returns `c` if `q(u) =i 0`, else `nb-fill(c, q(u), p - 1)`. `nb-i64s(n)`: when
`n < 0`, `u = 0 - n`, `k = nb-digits(u)`, a cell of `k + 1`, `'-'` at 0,
`nb-fill(c, u, k)`; otherwise a cell of `nb-digits(n)` and
`nb-fill(c, n, nb-digits(n) - 1)`.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Which shape | RESOLVED: C | §4. `PRINCIPLES.md:126-127` refuses A's denylist, and construction comes first in `docs/banks/attack-position.md:45-54` |
| 2 | Two digits per step | RESOLVED: outside this row | correctness is complete under C, and the row's wanted is the spelling (`docs/arcs/substrate-floor-arc.md:204`). The speed half has no roster row, §6 |
| 3 | A run-time range trap on `nb-fill`'s write | RESOLVED: none here | the index derives from a count over the same sequence, and the library holds no trap idiom (§2, `ti-sys` in comments only). `records/author-calls.md:96` sets when the class reads ENFORCED, and its owners are `docs/definitions/bug-classes.md:54`'s. Internal-index writes sit outside `enforcement/N20`'s census, which counts caller-supplied indexes (`docs/arcs/parts/enforcement-N20.md:4`). §6 carries the gap |
| 4 | Keep the names `nb-digits` and `nb-fill` | RESOLVED: kept | `nb-i64s` is their only caller and they are registered once (`lib/lowering/tal/bytes.chiral:818`) |
| 5 | The punch fixture | RESOLVED: moved under the gate | the punch README's `runs_*` name means "compiles and misbehaves at run time" (`tools/test/samples/punch/README.md:4-6`). Fixed, it becomes the gate's first subject, its want `exit 9` and its stdout golden |
| 6 | `str->i64` wrapping past the range | RESOLVED: outside this row | a parser's class, [[banks/attack-position]] Shard 4, unswept (`docs/banks/attack-position.md:103-107`). Filed 2026-11-07 as PRB-141 at `records/lenses/problems.md:1975`, unowned; an unrelated row reuses the id at `:1989`. §6 |
| 7 | The gate's form | RESOLVED: a native judge | every new gate is written in chirality, `records/author-calls.md:546`, its judge built by `judge_build` (`tools/test/zero-contract.sh:4-8` is the shape) |

## The position sweep

[[banks/attack-position]] Shard 1, the byte builder
(`docs/banks/attack-position.md:60-86`). CWE numbers cite `CVCWECSV` at the
lines the bank gives. "Today" is `nb-i64s` at `73139603`.

| class | CWE | today on `nb-i64s` | held by, under Shape C |
|---|---|---|---|
| size computed by wrapping arithmetic, then allocated | 680, 190, 131 | **the defect**: the size is the count of `0 - n` plus one (`bytes.chiral:309-313`), and the wrap makes it 2 for a 20-byte spelling | construction: the count runs over the unsigned word, where every `I64` has an exact magnitude; gate rows at `INT_MIN` and every power of ten |
| write or read past either end, off by one | 787, 125, 786, 193 | **the defect**: writes at index -1 and below without end (§2) | construction: count and fill walk one sequence, so the last write is at 0 or 1; gate, with the multiplier and shift mutants |
| a length taken from input and trusted | 130, 126 | none taken: the length is the count | construction |
| a byte nobody wrote | 908 | every byte written for every input but `INT_MIN` | construction: writes equal the count; gate: each row compares every byte to a golden |
| a value truncated or sign-extended into a byte | 197, 194, 195, 191 | `n mod 10` lies in `0..9` under the Euclidean pin, so the digit fits | construction: `d = u - 10q` is in `0..9` by GM94's exactness; the multiplier mutant writes a byte outside `'0'..'9'` (§2) and reddens |
| the handle used after the seal, or sealed twice | 416, 415 | none: a fresh cell returned once, written by the initialization write (`ir.chiral:29`) | construction |
| the sealed bytes read at another type | 843 | `Str` and `Bytes` are one cell at the floor (`bytes.chiral:8-10`) and the spelling is ASCII | construction |
| unbounded growth, quadratic building | 407, 789, 1325 | **the defect**: the fill never ends | construction: at most 20 bytes and 20 frames per helper |
| a failed allocation | 789 | a cell of at most 20 bytes from the growing arena; overrun past the reservation is `exit_group` (`lib/lowering/tal/sys.chiral:120`) | limit: the arena's, `SU5` and `SU6` |
| secret bytes left in released memory, or the clear deleted | 226, 244, 14 | the spelling carries what the caller passed | limit: a secrecy label is the caller's, `memory-discipline/M10` |
| the output's length or a write's timing reveals a secret | 203, 208 | length and time follow the magnitude | limit: a decimal spelling is variable-length by definition. A secret word is printed at fixed width by nibble, as `E205` does (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:66`) |
| a speculated write or read past the check | 1342 | no barrier under `lib/lowering` | limit until `records/author-calls.md:656` is ruled, as the bank holds it |
| a stream's length read twice | 367 | no stream | construction |
| a NUL or a multi-byte unit split at a crossing | 170, 158, 135, 176 | length-prefixed, ASCII digits | construction |
| a builder appended into itself while it grows | none pinned | no append | construction |
| a size pass and a fill that disagree | none pinned | **the defect**: `nb-digits` exits on a signed compare (`bytes.chiral:261`) and `nb-fill` on a zero quotient (`:281-283`), and at `INT_MIN` the count says 1 while the fill never ends | construction: both helpers walk one sequence `q(u)` under one exit test, `q =i 0`; gate rows at `INT_MIN` and every power of ten, where a count off by one leaves a byte unwritten or writes outside the cell |
| a linear handle dropped through a `(_ …)` case arm | 404 | no linear handle: the argument is an `I64` and the cell is returned once | construction |
| a failed allocation anywhere else ends the process | 789 | the routine allocates once, the cell above | limit: the arena's, `SU5` and `SU6`, as the failed-allocation row above |

Two classes the routine draws are absent from the shard's list: the underwrite,
CWE 124 (`CVCWECSV:107`), and the unreachable exit, CWE 835 (`:671`). The
register holds both, under `docs/definitions/bug-classes.md:54` and `:73`, so
the register needs no new row and the shard's list does.

## 6. The mint packet

- **Elements:** one. The count, the fill and the entry constrain each other:
  the fill's last index is right only when the count walks the same sequence,
  and the gate reads them as one output.
- **Band:** `UNASSIGNED`. The arc reserves no block and reads "This arc mints
  nothing and allocates no number" (`docs/arcs/substrate-floor-arc.md:180-181`),
  written for its sixteen pre-minted rows. An arc with no band takes the next
  free number (`docs/decisions/decision-lane-split.md:60`), so the mint makes
  that sentence false and the mint step owes the arc its correction.
- **Catalog row:**
  `| E<NN> | **`i64->str` spells every `I64`, and `INT_MIN` stays inside its cell.** `nb-i64s` reads a negative input's magnitude as the unsigned word `0 - n`; `nb-digits` and `nb-fill` take that word and divide by 10 as `shr(mulhu(u, 0xCCCCCCCCCCCCCCCD), 3)`, exact on every word, ending when the quotient is 0, so the count and the fill walk one sequence and the last write lands at index 0 or 1. The zero arm folds into the general path. Closes PRB-78 | primitive | Granlund and Montgomery's Theorem 4.2 (GM94:236); the magnitude of an N-bit negative as an N-bit unsigned (LKK19:443); FD-57 §6 | published-pattern | requirement 1 of the substrate-floor arc; `(i64->str -9223372036854775808)` writes below its two-byte cell without end and exits 139 at 73139603, the Euclidean quotient of a negative by 10 fixing at -1 so `nb-fill`'s exit is unreachable; designed by substrate-floor/SU19 | SH |`
- **Ledger row:**
  `| E<NN> | bytes | design | i64->str over the unsigned magnitude: nb-digits and nb-fill over the word, the quotient by mulhu and shr, nb-i64s's zero arm folded. Check: a native gate, its judge built by judge_build (records/author-calls.md:546), with rows: R1 the fixture moved from tools/test/samples/punch/, exit 9 and stdout before, -9223372036854775808, after; R2 -9223372036854775807 (PRB-78's control); R3 9223372036854775807; R4 0; R5 ±(10^k − 1) and ±10^k for k from 1 to 18, against a golden; R6 (str->i64 "9223372036854775808") spelled -9223372036854775808; mutants for the multiplier minus one (R1, R2, R3 and R5 red), the shift 4 for 3 (the same), and today's negative arm restored (R1 exits 139), each convicted; every suite subject's output unchanged; BUILD RULE to C2 == C3, since native-lib is linked into every image and the compiler calls i64->str (docs/definitions/working-discipline.md:35-41) | substrate-floor/SU19 | SH |`
- **Size:** about 8 files and 420 lines, 70 of them compiler source. The three
  routines at `lib/lowering/tal/bytes.chiral:258-328`, 71 lines today, about
  the same after. A front end script, about 100 lines on
  `tools/test/pin.sh`'s 110 and `tools/test/linear-record.sh`'s 116. A judge,
  about 200 lines on `prog/gate-zero-contract.chiral`'s 206, the smallest in
  the tree. Four fixtures, about 40 lines. One `run_phase` line in
  `tools/test/run-tests.sh`. PRB-78's state. Basis: the gates the tree already
  holds and the routines' present size.
- **Related:** [[arcs/substrate-floor-arc]], `substrate-floor/SU7` (`E24`),
  `substrate-floor/SU8` (`E25`), `enforcement/N35`, `enforcement/N20` (`E198`),
  `diagnostics/L5` (`E176`), `records/lenses/problems.md` PRB-78,
  [[records/findings]] FD-57, [[banks/attack-position]].

### Needed and unrostered

| what | why this row needs it | where it would go |
|---|---|---|
| two digits per step for `i64->str` | Shape D's speed half, FD-57's item (e) (`records/findings.md:1624`); no emitted-speed row names the routine | a row in [[arcs/emitted-speed-arc]], by its own revisit |
| a range trap at internal-index writes in the byte library | `records/author-calls.md:96` reads the class ENFORCED once every access path traps, and `enforcement/N20`'s census counts caller-supplied indexes only (`docs/arcs/parts/enforcement-N20.md:4`, the 75 uncounted `ti-bget` and `ti-bput` sites at `:311`) | the owners `docs/definitions/bug-classes.md:54` names |
| `str->i64` refusing or reporting a decimal past the range | `s2i-fold` wraps silently (`lib/prelude/prelude.chiral:146`); PRB-141 holds it (`records/lenses/problems.md:1975`), unowned | a roster row, then the parser position's first sweep |
| CWE 124 and 835 in the byte builder's class list | the routine draws both (§2) and Shard 1 lists neither (`docs/banks/attack-position.md:67-86`) | a `doc-audit` of [[banks/attack-position]] |
| pinned sources for production `INT_MIN` formatting | Java's `Long.getChars`, Rust's `core::fmt`, C++ `to_chars`; GM94 settles exactness without them | a `research` run, an `FD` row |

## 7. Design audit, 2026-11-07

`pipeline-audit` at DESIGN level, the working tree at `33cba19e`. **Verdict:
PASS.** No blocking FLAG. The mint is the session's: this run writes neither
the arc, the catalog nor the ledger, so `python3 tools/pack/pack.py
substrate-floor/SU19 --mint` is owed, and it takes the next number free
tree-wide, since the arc holds no band (`docs/decisions/decision-lane-split.md:60`).
`git diff 73139603 HEAD` is empty over `bytes.chiral`, `erase.chiral`,
`ir.chiral`, `sys.chiral`, `prelude.chiral`, `mach.chiral` and
`run-tests.sh`, so §2's pin to `73139603` holds at `HEAD` for each; the one
working-tree drift it met is `sys.chiral`'s, fixed below.

**What holds.** Every §2 citation says what §2 says, apart from the FIXes below:
`nb-digits` `:258-272`, `nb-fill` `:274-292`, `nb-i64s` `:294-328` with each
sub-span, the registration `:818`, the whole-image link `:831-832`, the two
`ti-sys` comments `:34` and `:835`, the call-per-byte limit `:11-13`; the
extern `prelude.chiral:87` and `s2i-fold` `:139-147`; `erase.chiral:101`,
`:103`, `:118`; `ir.chiral:16-18`, `:26`, `:29`; the Euclidean pin
`tal-spec.md:70-72`, `:80` and the emitter's correction `mach.chiral:159-171`;
Phase 32 at `run-tests.sh:374`; FD-57 at `findings.md:1597`, `:1615`, `:1617`,
`:1624`; PRB-78's control at `problems.md:1102`; `CVCWECSV:107`, `:638`,
`:671`; `PRINCIPLES.md:126-127`; the arc's `:85`, `:127`, `:180-181`, `:192`,
`:204`; `author-calls.md:94`, `:96`, `:546`, `:656`; `bug-classes.md:54`,
`:73`; `enforcement-N35.md:157-158`; `enforcement-N20.md:4`, `:311`; the
`E205` SPEC's `:66`; `working-discipline.md:35-41`; `zero-contract.sh:4-8`;
the sizes 110, 116 and 206, the last the smallest `prog/gate-*.chiral`. A grep
of `tools/test/*.sh` for `9223372036854775808` is empty, 25 modules under
`lib/` name `i64->str`, and nothing outside `bytes.chiral` calls `nb-digits`
or `nb-fill`. **The mechanism holds and the roster row's cause does not.**
`0 - INT_MIN` wraps to `INT_MIN`, `INT_MIN < 10` answers 1 at `:261`, the cell
is two bytes, and `nb-fill`'s exit at `:283` waits for a zero quotient that a
floored quotient of a negative by 10 never reaches: it fixes at -1, remainder 9.
The fault is a write below the cell without end, not a write past its end.
`x-mov-rcx-imm` (`mach.chiral:881`) moves a full 64-bit immediate, so `M`
reaches `mulhu` as written. Check 2: no correct decimal renderer exists
elsewhere under `lib/` or `prog/`, and `mulhu` is named only by the prelude,
the lowering and `E189`'s fixture. Check 3: the four shapes are distinct.
Check 5: both rows sit on one line each, as `--mint` reads them, and match the
seven-column catalog form of `E266` and `E271` and the ledger's six.

**Probes re-run** on `bin/chirality-bin`, sha256 prefix `17a6769dc042`, by
`(ulimit -s unlimited; bin/chirality run FILE)`, each written afresh in the
session scratchpad: P0 `before`, SIGSEGV, exit 139; P1
`-9223372036854775807`, exit 9; P2 `9223372036854775807`; P3 and P4 exit 139;
P5 `-10`; and two more, `0` and `-1000000000000000000`, each printed whole.
`bin/chirality compile` on the fixture succeeds, 53,624 B.

**The call, tested against a dedicated `INT_MIN` arm.** A model of this
audit's own (64-bit wrap, the Euclidean pin, every write range-checked) ran
today's routine, Shapes A, B and C over 82 edges (0, ±1, ±9, ±10, both ends,
`INT_MIN + 1`, and ±(10^k − 1), ±10^k for k from 1 to 18) and 200,000 words
from seed 7. Today's fails at `INT_MIN` alone, its first out-of-range write at
index -1. A, B and C each answer all 200,082. So A is correct output and loses
on what §4 says: the arm is a list of one, both helpers keep a negative domain
that loops, and every digit keeps its three `idiv`s. A changes every image as
C does, since `native-lib` is linked whole, so the fixpoint is no
differentiator. `0xCCCCCCCCCCCCCCCD · 10 − 2^67 = 2` reproduces. The multiplier
minus one fails 41 edges and the shift 4 for 3 fails 75, both red on R1, R2,
R3 and R5 and green on R4, as the ledger row says; the multiplier plus one
passes all 82 and is rightly no mutant. The call holds.

**FIXes made here.**
- `nb-rb-cg` calls `nb-i64s` at `sys.chiral:1671` at `HEAD`; `:1775` and
  `:1847` are the working tree's, from an uncommitted edit to that file.
- `mach.chiral:315` is the comment stating `mulhu`; `:379` emits it.
- "punch fixtures are swept by none" is false: Phase 12 sweeps the punch
  `reject_*` fixtures (`test-floor.sh:18`, `:44`). No phase runs a `runs_*` one.
- The attack-position bank grew after the sweep: Shard 1 is `:60-86` with
  eighteen classes and Shard 4 `:103-107`. The spans are repointed, and the
  sweep gains its three new rows, each answered from §4 and the rows already
  here: the size pass against the fill (the defect today, construction and the
  gate under C), the linear handle dropped through `(_ …)` (none), the failed
  allocation elsewhere (the arena's limit).
- the `str->i64` row is PRB-144 (`problems.md:2014`); it was filed as PRB-141 and
  renumbered when another lane's PRB-141 landed first in the history.

**Residue for the session, none blocking.**
- **R1.** The roster row (`substrate-floor-arc.md:204`) says `nb-fill` "writes
  past a two-byte cell". It writes below the cell without end, the floored
  quotient fixing at -1 so the exit at `:283` is unreachable; CWE 124 and 835
  name it. `bug-classes.md:54`'s 2026-11-06 note carries the same "writes past
  its cell".
- **R2.** The arc's "This arc mints nothing and allocates no number"
  (`substrate-floor-arc.md:180-181`) turns false at the mint, as §6 says.
- **R3.** Two rows in `records/lenses/problems.md` carried the id PRB-141; the
  `str->i64` row is renumbered PRB-144 (`:2014`) and its owner field now cites
  the bank's Shard 4 at `:103-107`.
- **R4.** The production prior art (Java's `Long.getChars`, Rust's
  `core::fmt`, C++ `to_chars`) stays unpinned and owed to a `research` run, as
  *Needed and unrostered* states. Which fault comes first at run time, the
  arena write or the stack, stays unmeasured.
