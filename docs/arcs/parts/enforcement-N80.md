---
row: enforcement/N80
arc: enforcement
title: a captured child stream accumulates in linear time and space; the bounded run's stream read lands in the spare capacity of one doubling cell, E259's byte carrier at the floor, frozen at its used length, in place of one bcat per read
kind: primitive
origin: new
req: 5, 6
status: audited
updated: 2026-11-19
---

# enforcement/N80: a captured child stream accumulates in linear time and space

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** a parent that captures a child's stdout and stderr holds O(n)
  bytes and does O(n) copying for an n-byte stream, so a native judge can run a
  child with megabytes of output, then its mutants, in one process.
- **Serves:** requirement 5 of [[arcs/enforcement-arc]], "Chirality's own
  tooling is chirality's" (`docs/arcs/enforcement-arc.md:319`): native judges
  route large records to files today only because capture is quadratic
  (E205, E244, E249, E250, E251 SPECs, each citing PRB-118). And requirement 6,
  "Every gate row names a mutant that is actually run" (`:376`): PRB-118's judge
  failed its fourth fork, so a gate whose fixture prints megabytes cannot run its
  mutant rows at all.
- **Goal:** [[goals/enforcement]], conditions 4 and 5 (`docs/goals/enforcement.md:52`, `:61`).

## 2. What the tree holds

Measured 2026-11-19 at `6bcf8e12`.

- **Bank:** [[banks/memory]] Shard 10, the region-indexed buffer
  (`docs/banks/memory.md:433-508`), BUILT as `E259`. At the floor each carrier
  is an ordinary `[len][payload]` cell, and on `Bbuf` the length word is the used
  length, which `bbuf-used` stores (`lib/memory/buf.chiral:4-8`). Nothing frees
  (`buf.chiral:15`). [[banks/attack-position]] Shard 1, the byte builder
  (`docs/banks/attack-position.md:60-88`), is swept and names this row's class
  outright: "unbounded growth, quadratic building", CWE 407, 789, 1325 (`:76`).
  Shard 7, the crossing (`:224-258`), covers the kernel writing a cell.

**M8's state.** `memory-discipline/M8` is `E259`, built 2026-11-07 at
`4171db0c` (`docs/elements/ledger.md:512`), gated by Phase 61
(`tools/test/run-tests.sh:416`). The arc's roster cell reads `built`, `E259`
(`docs/arcs/memory-discipline-arc.md:107`). So the row's implicit dependency on
M8 is discharged. What it leaves is a linkage fact: `buf-lib` is appended to an
image only when the object names one of its routines
(`lib/lowering/compile-emit.chiral:443-445`), and it calls native-lib and
itself (`lib/lowering/tal/bytes.chiral:822-827`). The capture loop is `sys-lib`
code in `sys.chiral`, carried by `link-lib`
(`lib/lowering/tal/sys-linkage.chiral:112`) and linked whole into every image
(`compile-emit.chiral:453`). `with-buf-lib` reads the object alone, so a
`sys-lib` call to `nb-bbuf-grow` names a label absent from every image whose
object calls no buffer routine; reading `link-lib` too would link `buf-lib`
into every image, the cost `E259`'s link-on-use exists to avoid (`:417-422`).
What the floor can take from `E259` is the carrier and its freeze: a byte cell
whose length word is stored once, at the used length, as `bbuf-used` lowers it
(`lib/lowering/upper/lower.chiral:240`, one `i-sput` at slot -1), and handed out
with no copy. The TAL form of that store is the instruction `ti-sput`
(`lib/lowering/tal/ir.chiral:34`), outside `buf-lib`; it reaches `sys.chiral`
through the `lowering/tal/ir` import it already holds (`sys.chiral:15`), as it
reaches `buf-lib` (`bytes.chiral:834`).

| what exists | where | rung | reached by |
|---|---|---|---|
| `nb-drain`, the row's cited loop: `bcat` per 4,096-byte read | `lib/lowering/tal/sys.chiral:1550-1558` (the roster row cited `:1301-1310` until this design's audit) | IMPLEMENTED, dead | nothing: its one caller, `nb-run-cmd`'s drain, went with `E241` step 2 (`bdf3a44e`, built `526cab94`, 2026-10-05); listed in `sys-lib` at `:3159` |
| `nb-rb-stream`, the live accumulator: one `nb-sys-read` of up to 4,096 bytes per poll wake, then `nb-bcat acc chunk` | `sys.chiral:1756-1781`, the `bcat` at `:1780` | IMPLEMENTED | `nb-rb-loop` for stdout (`:1848`) and stderr (`:1850`), from `nb-rb-parent` with an empty cell for both (`:2940-2942`) |
| `nb-rb-loop`, three-argument tail loop `(st, out, err)`, ends with `[0][out][err]` | `sys.chiral:1806-1854` | IMPLEMENTED | `nb-rb-parent` (`:2942`) |
| the 96-byte state cell, offsets 0 to 80 used, 88 free | `sys.chiral:1617-1625`; allocated at `:3015-3016` | IMPLEMENTED | every `nb-rb-*` routine |
| `nb-run-bounded`, capture 1 from `nb-run-cmd` (`raw-proc-spawn`), capture 0 from `nb-run-elf` | `sys.chiral:3003-3013`, `:3102-3106`, `:504-508` | IMPLEMENTED (`E241`, `docs/elements/ledger.md:494`) | `raw-proc-spawn` (`lib/runtime/proc.chiral:193`), called by `proc-spawn-in` (`:215`); `gj-run-argv` (`lib/evidence/gate-judge.chiral:168-170`) |
| `nb-sys-read`: allocates a 4,096-byte scratch cell, reads, allocates an r-byte cell and copies | `sys.chiral:39-52` | IMPLEMENTED | `nb-rb-stream`, others |
| `nb-bcat`: allocates a+b, copies both byte by byte | `lib/lowering/tal/bytes.chiral:117-126`; `nb-copy` is a byte loop (`:59-74`) | IMPLEMENTED | `nb-rb-stream`, `nb-drain`, path building |
| a read into a cell at the kernel's pointer, registered per routine | `nb-sock-recv` (`sys.chiral:1003-1012`); rows `nb-sys-read` and `nb-sock-recv` on nr 0 (`lib/lowering/tal/target-linux.manifest:22`, `:48`) | IMPLEMENTED | the precedent for a second read routine |
| the other `bcat` sites in the bounded run | `nb-rb-own` (`sys.chiral:1953`), `nb-rb-cg` (`:2025`, `:2046`, `:2086-2167`) | IMPLEMENTED | fixed-count path building, not stream accumulation; out of scope |
| `E84`, the sized byte builder with `bytes-concat` | `docs/elements/catalog.md:334`, ledger `:175` at `design` | DESIGNED | serves `read-fd-go` and its copies and `recv-all`; names no `sys.chiral` stream loop |

**The cost, measured.** A probe judge built with the promoted binary
(`bin/chirality-bin`) spawned `head -c N /dev/zero` three times through
`gj-run-argv` and read its own `VmRSS` after each, under
`tools/contain/contain.sh`. RSS grew by 34,128 KB at N = 512 KiB, 133,724 KB at
1 MiB and 529,512 KB at 2 MiB: 3.92x then 3.96x per doubling. That is the `bcat`
sum, 4,096 · k² / 2 bytes for k reads (32,768, 131,072 and 524,288 KiB). The
residue over that (1,360, 2,652 and 5,224 KB) is the linear terms: the triangle's
k(k+1)/2 adds 2 KiB per read and `nb-sys-read`'s scratch and copy add 8 KiB per
read, 1,280, 2,560 and 5,120 KiB. At PRB-118's 3.1 MB, k is about 757 and the sum
about 1.17 GB, against its measured growth of 1,175,052 KB, 1,224,348 KB after
the run less 49,296 KB before (`records/lenses/problems.md:1660-1668`), within
the rounding of 3.1. PRB-118 was measured on 2026-10-14,
after `E241` step 2, so its judge ran `nb-rb-stream`, not `nb-drain`. A second
probe with 100-byte child writes read 5,368 KB at 200,000 B and 20,220 KB more at
400,000 B, the same as bulk writes of 400,000 B (20,260 KB): the reader falls
behind and reads coalesce, so short writes do not change the class here.

## 3. The delta

1. `nb-rb-stream` appends by copying the whole accumulator per read; it must
   append into spare capacity, growing geometrically, so copying sums to under
   2n and allocation to under 4n plus a constant.
2. Each read allocates a 4,096-byte scratch cell and a copy (`nb-sys-read`); the
   read must land in the accumulator's tail directly, which needs a read routine
   that takes a cell and an offset, with its own manifest row. That row is
   what Phase 5's chokepoint reads: emit refuses an image holding a `ti-sys`
   in a routine the registry does not name at that number
   (`lib/lowering/compile-emit.chiral:458-459`, `tools/test/syscall-manifest.sh`
   H7). H8's profile check walks the object alone (`:461`), so no profile
   names the new routine, as none names `nb-sys-read` for the bounded run
   today; nor does `crossing-wraps.chiral`'s extern table, which maps source
   names only.
3. The loop's result must be frozen at the used length with no copy, `E259`'s
   `bbuf-used` store, at the one exit of `nb-rb-loop`.
4. `nb-drain` is dead code holding the defect's old form; it goes.

Nothing in `E259` or `E84` covers the floor loop, and `E241`'s SPEC is silent on
capture cost.

**Verdict:** a real delta, floor code in one file plus its manifest row and
Phase 100's gate.

## 4. The shapes

Prior art. [[records/findings]] FD-160 §2 (`records/findings.md:5266`, §2)
pins both published ways to keep accumulation linear: doubling (Go's
`strings.Builder`, `BLDGOSTRB:61`; Rust's `RawVec`, `BLDRSRAWVEC:651-653`;
Java's `AbstractStringBuilder`, `BLDJDKASB:216`) and fixed chunks (Haskell
`bytestring`'s builder, `BLDBSINT:154`, `:795`). For process runners, the query
`read_to_end|ReadAll|communicate` over `records/findings.md` matches FD-100 §2
(`:3722`), which pins CPython's `subprocess.py` and Go's `os/exec` for how they
drain two streams. The same pins carry how they accumulate: CPython's POSIX
`communicate` appends each read of up to 32,768 bytes to a list
(`PYSUBPSRC:316`, `:325`) and joins the list once at the end (`PYSUBPSRC:2462`),
Shape B's form; Go's `Output` reads stdout into a `bytes.Buffer`
(`GOEXEC:1032`) and keeps stderr in a `prefixSuffixSaver` of 32 KiB
(`GOEXEC:1037`, `:1138`), a capture ceiling on one stream. Unpinned, owed
research: Go's `bytes.Buffer` growth and `io.ReadAll`, and Rust's
`read_to_end` reading into a growing buffer's spare capacity.

### Shape A: one doubling cell, read into its spare capacity
- **Form:** each stream holds one byte cell of capacity c and a used count u.
  On a POLLIN wake, if c - u is 0 the cell grows to max(4096, 2c) by one copy of
  u bytes into a fresh cell; then one read of c - u bytes lands at the cell's
  payload plus u, and u advances by the kernel's return. A return of 0 or below
  closes the stream as today (`sys.chiral:1756-1759`). At `nb-rb-loop`'s exit
  each cell's length word takes u, `bbuf-used`'s store as `ti-sput` at slot -1,
  and the cells leave as `Bytes`. u for both streams lives in the state cell:
  offset 88 and one more word, so the cell grows from 96 to 104 bytes. Reads take the whole spare
  capacity, so a 64 KiB pipe drains in fewer reads than at 4,096.
- **Costs:** a grow routine and a read-at routine in `sys.chiral` with one
  manifest row; copying under 2n, allocation under 4n plus 8 KiB, every
  abandoned cell left in the arena as today. A stream whose length fills its
  cell exactly still grows once on the end-of-stream wake, before the read that
  returns 0; the 4n bound counts that cell. Every image's linked runtime moves,
  as any `sys-lib` change does (`E241` step 2's +20,480 B, `526cab94`).
- **Forbids:** a capture whose final length exceeds half its last capacity being
  sealed with the tail visible; the length word is u, never c.

### Shape B: a chunk list concatenated once at end of stream
- **Form:** each read's exact chunk consed onto a reversed list in the loop's
  argument, the running sum in the state cell; at the exit, one cell of the sum
  and one copy of every chunk, `E84`'s `bytes-concat` form and CPython's
  (`PYSUBPSRC:325`, `:2462`).
- **Costs:** a list in floor code (cons cells per read) and a reverse and fill
  loop; `bytes-concat` is at `design` (`docs/elements/ledger.md:175`), so the
  routine is written again at the floor or this row waits on `E84`. The per-read
  4,096-byte scratch of `nb-sys-read` stays unless a scratch cell is also kept,
  so allocation is about 2n plus 4 KiB per read, worse than A for short reads.
- **Forbids:** nothing A allows; it keeps every chunk live until the end.

### Shape C: accumulate in source, over `E259`'s typed surface
- **Form:** the loop hands each chunk up to a source def that writes it into a
  `Bbuf` under `seal-bytes`.
- **Costs:** splits `E241`'s one core across the floor and source, against its
  chosen Shape A (`docs/arcs/parts/enforcement-N52.md:240`, `:385`), and the
  poll loop's state crosses as values per wake.
- **Forbids:** nothing wanted; it buys the typed index proofs for code the floor
  already writes once.

## 5. The call

- **Chosen:** Shape A. It is the row's own form ("writes into
  `memory-discipline/M8`'s buffer", `docs/arcs/enforcement-arc.md:1680`) at the
  only place the floor can reach `E259`, its carrier and its freeze; doubling
  has FD-160's three pinned precedents; and reading into the tail removes the
  per-read scratch that B keeps. B waits on or duplicates `E84`, and C undoes
  `E241`'s design.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Does the row wait on M8? | RESOLVED: no | `E259` built (`docs/elements/ledger.md:512`); its typed surface is out of the floor's reach by linkage (`compile-emit.chiral:443-445`), its carrier and `bbuf-used` store are not (`lower.chiral:240`) |
| 2 | Which loop does the defect live in? | RESOLVED: `nb-rb-stream` | `nb-drain` has no caller since `bdf3a44e`; PRB-118 post-dates it; the probe's 3.9x per doubling (§2) |
| 3 | Growth factor | RESOLVED: 2, from 4,096 | FD-160 §2, Go, Rust and Java each double |
| 4 | `nb-drain` | RESOLVED: deleted with its `sys-lib` entry | dead since `bdf3a44e`. `E349`'s SPEC uses `(def nb-drain-t TIFn` as an anchor at step 0 and as the insertion point for its six defs (`docs/elements/specs/E349-pool-map-one-writer-per-SPEC.md:240`, `:506`); that element is at `design` (`docs/elements/ledger.md:602`) and its step 0 re-measures anchors |
| 5 | A ceiling on captured bytes, so a child writing without end cannot exhaust the parent's arena | DEFERRED(`unknown-program/UP14`, `errors-as-values/EV19`) | `UP14` holds output size to a declared bound (`docs/arcs/unknown-program-arc.md:176`); `EV19` makes a failed allocation a value (`docs/arcs/errors-as-values-arc.md:329`). Today and after this row the run's deadline bounds the stream, and a capture past the arena's reserve ends the parent through the arena trap |
| 6 | The roster cell `memory-discipline/M8` | RESOLVED: reads `built`, `E259` | `docs/arcs/memory-discipline-arc.md:107`, beside the ledger (`docs/elements/ledger.md:512`) |

## 5a. The position sweep

Shard 1 of [[banks/attack-position]] (`docs/banks/attack-position.md:66-88`)
class by class, with Shard 7's kernel-write rows (`:228-236`) and Shard 8's
resource rows (`:148`, `:163`). The capture is floor code: no class here is held
by a source type, so each is construction, gate or a named limit.

| class | today | held by, in this row |
|---|---|---|
| size computed by wrapping arithmetic | `nb-bcat` sums two lengths unchecked (`bytes.chiral:119-121`) | construction: 2c is asked only for a c already allocated under the arena's reserve, so it cannot wrap I64; a request past the reserve ends the run through the arena alarm (`lib/lowering/x64/mach.chiral:464`, `nb-arena-fail` at `lib/lowering/tal/sys.chiral:120`) |
| write or read past either end | the kernel writes a fresh 4,096-byte cell | construction: the count is c - u of the same cell; gate R2 at every grow boundary |
| a length taken from input and trusted | the sealed length is the copy's | construction: u is the sum of the kernel's returns, each at most the count it was given, the read contract FD-192 pins at `LXREADWRITE`; a return of 0 or below closes |
| a byte nobody wrote | none | construction: the length word is u; bytes u to c are past it. Mutant M3 seals at c |
| a value truncated into a byte | n/a | the kernel writes bytes; no `I64` reaches a slot |
| the handle used after the seal, or sealed twice | n/a | construction: the length store and the hand-out are `nb-rb-loop`'s one exit arm, and the loop ends there |
| the sealed bytes read at another type | `Bytes`, as today | unchanged |
| unbounded growth, quadratic building | quadratic, §2 | this row: doubling; gate R1 and mutants M1, M2 |
| a failed allocation | the arena traps | unchanged; `errors-as-values/EV19` |
| secret bytes left in released memory | each `bcat`'s predecessor stays in the arena, n/4,096 copies of prefixes | about log2(n/4,096) abandoned cells; a named limit until `E82`'s reset clears what it frees (`docs/elements/catalog.md:332`) |
| the output's length or timing reveals a secret | the child's own | n/a: the length is the child's output, not the parent's secret |
| a speculated write or read past the check | no barrier | limit, `records/author-calls.md:656` |
| a stream's length read twice | n/a | construction: u read once per wake from the state cell, written once |
| a NUL or multi-byte unit split at a crossing | `Bytes` is length-prefixed | unchanged |
| a builder appended into itself | n/a | construction: only the kernel writes the cell |
| a size pass and a fill that disagree | n/a | construction: one capacity, read from the cell's length word during the loop, sets both the count and the grow test |
| a linear handle dropped through `(_ …)` | n/a at the floor | none |
| a failed allocation anywhere else ends the process | as today | `errors-as-values/EV19` |
| an exact-length site sealed short | n/a | the capture declares no length |
| a length read twice through an effectful term | n/a | no source term |
| the kernel writes past the cell (Shard 7) | count 4,096 into a 4,096 cell | construction, as the second row |
| the kernel writes into an immutable or shared cell (Shard 7) | fresh scratch per read | construction: the kernel writes only a cell a grow allocated by `ti-bnew` for that stream, shared with nothing until the exit. The empty starting cell `nb-rb-parent` passes as both streams (`sys.chiral:2941-2942`) has capacity 0, so a grow precedes any read into it, and the exit's store writes 0 into it |
| a kernel error read as a value (Shard 7) | `nb-sys-read` answers an empty cell on error | construction: the return's sign is tested before it is added; at or below 0 the fd closes and its word reads -1, as today. `EINTR` cannot arise: the parent installs no handler, `nb-signal` writing only a disposition with `sa_restorer` zero (`sys.chiral:740-753`, 0 or 1 for `SIG_DFL` or `SIG_IGN`), and the pipes are blocking (flags 0, `:3008`) and read after a wake. A short read advances u by its return and the next wake reads on |
| an argument truncated at the crossing (Shard 7) | count 4,096 | construction: the count c - u is a 64-bit `size_t`; past `MAX_RW_COUNT` the kernel clamps it (FD-192, `LXREADWRITE:563-564`) and the clamp is a short read |
| an extern at a type unlike its routine, a handle forged from an integer (Shard 7) | n/a | n/a: the read-at routine is internal to `sys-lib`, behind no extern; its fd is the state word `nb-rb-pipe` wrote, as `nb-rb-stream`'s is today |
| a run that exhausts the host; an output bomb (Shard 8) | the deadline bounds the run, the capture traps past the reserve | DEFERRED, §5 question 5 |

## 6. The mint packet

- **Elements:** one. The grow, the read-at and the freeze constrain each other
  (the count reads the capacity the grow sets, the freeze reads the count the
  read advances), and `nb-drain`'s deletion is the same defect's dead copy.
- **Band:** `E184-E189` is the arc's block and all six are minted.
  **UNASSIGNED**: the next free number tree-wide
  (`docs/decisions/decision-lane-split.md:43-48`).
- **Blocking condition:** none. `E259` is built; the build holds the heavy slot
  as every `sys.chiral` change does.
- **Gate (sketch for the SPEC, rows added to `E241`'s Phase 100,
  `prog/gate-run-bounded.chiral` and `tools/test/run-bounded.sh`, each observed
  in a fixture the compiler under test built):** R1 a fixture spawns
  `head -c N /dev/zero` at N = 256 KiB, 512 KiB and 1 MiB and prints its own
  `VmRSS` delta after each; each delta is at most 4N plus a constant the SPEC
  measures, and the ratio between consecutive deltas at most 2.5 (today 3.92 and
  3.96, §2). The sizes stop at 1 MiB because M1 and M2 are quadratic: at 4 MiB
  one capture allocates about 2 GiB, and the three about 2.6 GiB, near the
  containment cap; at these sizes the mutants allocate about 170 MiB.
  R2 a child printing a known pattern at 0, 4,095, 4,096, 4,097, 8,193, 65,537
  and 1 MiB + 1 bytes reads back byte-identical at its length. R3 stdout and
  stderr each 1 MiB, interleaved, each byte-identical and apart. R4 Phase 100's
  R1 to R8 unchanged. Mutants: M1 `nb-rb-stream` restored to `bcat` (R1 red);
  M2 growth by a fixed 4,096 in place of doubling (R1 red); M3 the length
  store dropped, sealed at capacity (R2 red); M4 u not advanced by the return
  (R2 red).
- **Catalog row:**
  `| E<NN> | **A captured child stream accumulates in linear time and space**: the bounded run's stream read lands in the spare capacity of one byte cell per stream, grown by doubling from 4,096 with one copy, read by a registered read-at crossing with the count the cell's spare capacity, and frozen at nb-rb-loop's one exit by storing the used count in the length word, E259's bbuf-used store, so the result leaves as Bytes with no copy; copying under 2n and allocation under 4n where one bcat per read was n squared over 8,192; nb-drain, dead since E241 step 2, deleted; a ceiling on captured bytes owned by unknown-program/UP14 and errors-as-values/EV19 | primitive | doubling growth in Go strings.Builder, Rust RawVec and Java AbstractStringBuilder (FD-160 §2); CPython communicate's chunk list joined once and Go Output's bytes.Buffer with a 32 KiB stderr prefixSuffixSaver (FD-100's pins); Go io.ReadAll and Rust read_to_end, owed research, unpinned | shape | enforcement requirements 5 and 6; records/lenses/problems.md PRB-118; docs/banks/attack-position.md Shard 1, quadratic building; E259's carrier at the floor | SH |`
- **Ledger row** (`docs/elements/ledger.md`, the section with a Cites column):
  `| E<NN> | capture-linear | design | a captured child stream in linear time and space: nb-rb-stream reads into the spare capacity of a doubling cell through a read-at crossing with its own manifest row, the used counts in two state-cell words, the freeze a length-word store at nb-rb-loop's exit; nb-drain deleted; R1 to R4 and M1 to M4 beside Phase 100 | enforcement/N80, PRB-118, E241, E259, unknown-program/UP14, errors-as-values/EV19 | SH |`
- **Size:** about 4 files and 150 lines. `lib/lowering/tal/sys.chiral`:
  `nb-rb-stream` rewritten (~30 L against its 22 at `:1760-1781`), a grow
  routine (~12 L, `nb-bbuf-grow`'s 8 at `bytes.chiral:946-953` without the fill),
  a read-at routine (~10 L, `nb-sock-recv`'s read half), the exit's two stores
  in `nb-rb-loop` (~8 L), the state cell at 104 B with two words set (~4 L),
  `nb-drain` removed (-9 L) with its `sys-lib` entry;
  `lib/lowering/tal/target-linux.manifest`, one row; the gate in
  `prog/gate-run-bounded.chiral`, a fixture under `tools/test/samples/e241/`
  and `tools/test/run-bounded.sh` (~80 L, at Phase 100's size per row). Phase 5
  (`tools/test/syscall-manifest.sh`) reads the new manifest row unchanged; its
  H7 rows hold every `ti-sys` in the image to the registry.
- **Related:** [[arcs/enforcement-arc]], [[arcs/parts/enforcement-N52]],
  [[banks/memory]], [[banks/attack-position]], `E241`, `E259`, `E84`,
  `E349`, `memory-discipline/M8`, `memory-discipline/M16`,
  `unknown-program/UP14`, `errors-as-values/EV19`.

### NEEDS-AUTHOR, carried out of the run

None.
