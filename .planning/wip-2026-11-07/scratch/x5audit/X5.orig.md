---
row: emitted-speed/X5
arc: emitted-speed
title: the outside control: a `gcc -O2` figure for one real kernel measured against `bin/chirality-bin`, under the host-block, honest-spread and anti-fold conventions `docs/benchmarks/README.md` states. The harness behind every earlier ratio, `scaffold/bench/`, was evicted with the Python backend on 2026-08-31
kind: tool
origin: new
req: 3
status: draft
updated: 2026-11-07
---

# emitted-speed/X5: the outside control, a `gcc -O2` figure for one real kernel against `bin/chirality-bin`

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** one document under `docs/benchmarks/` carries a band for one
  kernel of this tree's own library, compiled by the shipping
  `bin/chirality-bin` and set beside the same algorithm compiled by `gcc -O2`
  on the same host, under the conventions `docs/benchmarks/README.md:47-62`
  states: host and date, the min to max band, a checksum both sides must agree
  on, and inputs that arrive at run time. A driver re-runs it.
- **Serves:** requirement 3 of [[arcs/emitted-speed-arc]],
  `docs/arcs/emitted-speed-arc.md:267-273`: "one doc under `docs/benchmarks/`
  whose figures name `bin/chirality-bin` by sha256, carry a host block and a
  date, name the backend behind them, and quote a band against a named outside
  control." The same lines carry the ratio as OWED, so the row produces a
  figure and grades nothing.
- **Goal:** [[goals/emitted-speed]], condition 1,
  `docs/goals/emitted-speed.md:53-62`, which names this row as its holder at
  `:60`.

## 2. What the tree holds

Measured 2026-11-07 on `HEAD` `ac3f1423`. The working tree carries 23 modified
or untracked paths under `lib/` and `prog/` (`git status --porcelain lib/
prog/`), none under `lib/crypto/`, `lib/prelude/` or `lib/ports/`, and a
subject's imports resolve from the working tree because `bin/chirality:42` sets
the search path to `$ROOT/lib:$ROOT/prog`. Compiler: `bin/chirality-bin`,
sha256 `17a6769dc042e467f5fc6345…`, 1,757,560 B. Host: `Intel(R) Xeon(R)
Processor`, 12 vCPU, `MemTotal` 8,153,320 kB, `gcc` 12.2.0.

- **Bank:** none. A grep of `docs/banks/*.md` for `benchmark`, `outside
  control` and `gcc -O2` returns `docs/banks/text.md` alone, and
  `docs/banks/verification.md:189` names `gcc` as a diverse-double-compiling
  leg, which is a different concept. The concept this row touches has one home
  already, the "Shared conventions" section of `docs/benchmarks/README.md:42-66`,
  and two drivers beside it. It refracts into no shards across other homes, so
  this run builds no bank and names the absence for the orchestrator.
- **Position sweep:** not applicable. The row writes a driver outside the
  language and a document; it designs no primitive that builds, formats,
  parses, frees, indexes or crosses ([[banks/attack-position]]).

| what exists | where | rung | reached by |
|---|---|---|---|
| the conventions: host and date per result, the min to max band with load named, checksum as exit code for scale tests, anti-fold with inputs "at runtime (argv)" and an equality cross-check | `docs/benchmarks/README.md:47-62` | settled text | every doc in the directory |
| the README's harness line names `scaffold/bench/` as the codegen harness, and `ls scaffold` reports no such directory | `docs/benchmarks/README.md:63-66` | stale text | nothing |
| the README lists "Five docs" over seven entries, and the directory holds fourteen files | `docs/benchmarks/README.md:10-40`, `ls docs/benchmarks/` | stale text | [[goals/emitted-speed]] condition 5 owns the list |
| the wall clock is recorded and sets no bar, the author's 2026-09-01 ruling | `docs/benchmarks/README.md:28-29` | ruled | every timing doc |
| the self-hosted `gcc -O2` driver: C subjects generated in a heredoc, inputs from `argv`, `gcc -O2` builds, a host block naming the compiler's sha256, a min, median, max band with the printed sink | `tools/bench/neuron-loop.sh:132-158`, `:169-175`, `:177-189` | built 2026-10-30 | `docs/benchmarks/neuron-loop-allocation.md` |
| its figures: `rmw` 43x, a one-load read 3.3x, `arith` 2.0x `gcc -O2`, on `bin/chirality-bin` sha256 `40100795d95c5d912a500d6b…`, which is no longer the shipping binary | `docs/benchmarks/neuron-loop-allocation.md:23-25`, `:34`, `:87` | measured 2026-10-31 | nothing re-runs it per binary |
| its anti-fold convention "met in part": the chirality subjects carry their inputs as constants in generated source | `docs/benchmarks/neuron-loop-allocation.md:43-46` | measured | |
| its own verdict on this row: "candidate evidence for `X5`, and does not discharge it", and "whether this kernel is the 'real kernel' `X5` means is that row's call" | `docs/benchmarks/neuron-loop-allocation.md:144-147` | recorded | the arc at `docs/arcs/emitted-speed-arc.md:569` |
| the ChaCha20 driver: six generated subjects over `lib/crypto/chacha`, a host block with the sha256, run-10 timing with two warm-ups | `tools/bench/crypto-kernel.sh:74-110`, `:113-122`, `:128-131` | built 2026-09-07 | `docs/benchmarks/crypto-kernel-allocation.md` |
| that doc's own limit: "**No `gcc` comparison.** The baseline is in-tree." | `docs/benchmarks/crypto-kernel-allocation.md:308` | recorded | |
| the kernel: `chacha-block` checks its arguments, runs `block-init`, ten `dround`s of eight `qround`s each, `st-add` and `st-bytes` | `lib/crypto/chacha.chiral:150-155`, `qround` at `:74-80`, `dround` at `:83-97` | IMPLEMENTED | `chacha-xor` at `:195` |
| the allocation instrument, the arena's bump cursor | `lib/ports/process.port:36` | IMPLEMENTED | both drivers |
| a run-time input on the chirality side: `read` takes a raw descriptor and a count, routed to `nb-sys-read` | `lib/ports/fd.port:34`, `lib/lowering/tal/crossing-wraps.chiral:19` | IMPLEMENTED | probe P1 below |
| the environment as input: "env-open does not lower" | `lib/protocol/render.chiral:195`, against `lib/ports/clock.port:34-40` | refused at lowering | nothing |
| an in-process clock: `time-mono` is declared and has no row in the crossing table | `lib/ports/clock.port:32`; a grep of `lib/lowering/tal/crossing-wraps.chiral` and `lib/lowering/` for `time-mono` returns nothing | declared, unlowered | nothing |
| the command line as input through `/proc/self/cmdline` over the existing open | `docs/elements/ledger.md:217`, `E150` | design | nothing |
| the backend behind a figure: the shipping pipeline runs `fold` alone | `lib/lowering/compile-back.chiral:251-254` | IMPLEMENTED | every compile |
| the transformations that move ChaCha's cells, minted and unbuilt: `E263` to `E267` | `docs/elements/ledger.md:516-520`, each `design` | DESIGNED | so a figure taken now precedes all five |
| the order the arc sets: "The outside-control figure has to be taken **before** the pass lands", so "`X5` is therefore last in the dependency order and first in time" | `docs/arcs/emitted-speed-arc.md:176-179`, repeated at `:471-472` | settled text | |
| the two open calls the figure feeds: the target ratio, and whether the per-byte ceiling sets it, whose recommended option (b) rules the ratio "after the first measured figure beside gcc (`emitted-speed/X5`)" and calls `X5` "a gcc ChaCha20 run on the same machine" | `records/author-calls.md:54`, `:633` | `unreviewed` | this row's figure |
| one other self-hosted `gcc` ratio, `str-eq` at 0.899 to 0.921 s against `gcc -O2 -fno-builtin` at 0.267 s, held in the agent tier with its subject under `lp/prog/` | `.planning/LANGUAGE-PROFILE-2026-09.md:20` | measured 2026-09-29 | no doc under `docs/benchmarks/` |
| the RFC 8439 block test vector, pinned: serialized block for counter 1 opening `10 f1 e7 e4` | `.planning/sources/RFC8439.txt:576-577` | pinned | probe P1 |

### The probes

Run 2026-11-07 from the scratchpad on the host above, nothing written into the
tree. Load read 0.83 at the start and 1.49 at the end (`/proc/loadavg`), rising
through the session on a shared guest.

| # | probe | result |
|---|---|---|
| P1 | a chirality subject reading `N` from stdin by `(read 0 20)`, running `chacha-block` over counters 1 to `N` with the RFC 8439 §2.3.2 key and nonce, folding the first output word by `bxor` | compiles to 65,912 B; `N = 1` prints 3840405776, which is `0xe4e7f110`, the vector's first four bytes `10 f1 e7 e4` read little-endian (`RFC8439.txt:577`) |
| P2 | the same subject's allocation | 5,776 B at `N = 1`, 5,776,000 B at `N = 1000`, 577,600,000 B at `N = 100000`: the 2026-09-07 per-block figure (`crypto-kernel-allocation.md:21`), unchanged on this binary |
| P3 | `compile-main`'s argument with two `argv` words given | prints 0, so the entry argument carries no command line |
| P4 | a C ChaCha20 block from RFC 8439 §2.3, key bytes derived from an `argv` offset, `N` from `argv`, `gcc -O2` | the same sink as P1 at `N` = 1, 1000, 20000 and 100000 (3840405776, 2247560968, 220043361, 3917466098) |
| P5 | the process floor, `N = 0`, eleven runs | `gcc` build min 14.7, median 17.8 ms; chirality min 10.1, median 11.9 ms |
| P6 | `gcc` at `N = 20000` | min 17.9 and 16.7 ms over two passes, inside P5's band: at that length the C figure is process start |
| P7 | chirality at `N = 100000` | band 916 to 6,225 ms over eleven runs with 577,600,000 B allocated and nothing reclaimed |
| P8 | two lengths per side, three passes, eleven runs each: `gcc` at 200,000 and 1,000,000 blocks, chirality at 5,000 and 25,000 | slope by the minima: `gcc` (129.7 - 35.2) ms over 800,000 blocks is 118 ns per block, chirality (222.2 - 53.2) ms over 20,000 is 8.45 µs, **72x**; by each pass's medians **81x, 46x, 61x** |
| P9 | packed instructions in the `gcc -O2` listing | 99 lines matching an `xmm` operand with a `p`-prefixed mnemonic, the most frequent `pshufd` (21), `punpcklwd` (17), `por` (12); with `-fno-tree-vectorize`, 1; the 1M-block minimum moved from 163.4 ms to 195.6 ms |

P8 is a probe under rising load and stands as the size of the gap for this
design. The figure requirement 3 asks for is the document §6 mints, taken under
the method §5 settles.

### Prior art

`records/findings.md` FD-93 §3 (`:3587`) read three published practices for a
ratio against an outside reference: SUPERCOP picks the fastest implementation
and compiler per machine (`PBSUPERCOP:563`), Julia's micro-benchmarks normalize
against C taking the best of `-O0` to `-O3` (`PBJULIABENCH:13`), and rebar
divides by the best engine's median (`PBREBAR:99`). None gates a build on the
ratio. FD-93 §2 (`:3585`) records that on shared cloud machines, running test
and control "on the same instances, optimally in random order" reduces the
repetitions a reliable reading needs (`PBLAABER:142`).

## 3. The delta

Subtracting §2 leaves four things.

1. **No document under `docs/benchmarks/` sets the shipping binary beside
   `gcc -O2` on a kernel of the library.** The one `gcc` band on a self-hosted
   binary names `40100795…`, an earlier binary than today's `17a6769d…`, over a kernel
   its driver writes (`tools/bench/neuron-loop.sh:33-34`), with the chirality
   inputs as constants (`neuron-loop-allocation.md:43-46`). The ChaCha20 doc
   ran no `gcc` side (`crypto-kernel-allocation.md:308`).
2. **No driver holds a `gcc` ChaCha20 subject.** `tools/bench/crypto-kernel.sh`
   has `alloc`, `sites`, `time` and `xor` modes (`:9`) and no C.
3. **Two method facts the existing drivers do not meet, found by P5 to P8.**
   Below about a million blocks the `gcc` figure is process start (P5, P6),
   and the chirality side cannot reach that length on one length's timing
   because the arena keeps every block's 5,776 B (P2, P7). A ratio taken at one
   shared `N` measures `exec`. Each side needs its own two lengths and the
   slope between them. Both drivers also time one side to completion before
   the other, where FD-93 §2 reads alternation as the cheaper reliable form.
4. **The README's re-run line points at an evicted harness**
   (`docs/benchmarks/README.md:63-66`), and the new document joins its list.

The run-time input the anti-fold convention needs is present: P1 reads `N`
from stdin through `lib/ports/fd.port:34`, so delta 1's constant-input gap
closes with no new crossing.

**Verdict:** a real delta. One driver mode, one document and two README lines.
No line under `lib/` or `prog/` moves.

## 4. The shapes

### Shape A: ChaCha20's block against `gcc -O2`, a `gcc` mode in `tools/bench/crypto-kernel.sh`
- **Form:** a fifth mode, `gcc`. It writes a C subject from RFC 8439 §2.3
  beside a chirality subject over `lib/crypto/chacha`'s `chacha-block`, each
  reading `N` at run time (C from `argv`, chirality from stdin), each printing
  the folded first word. It times each side at two lengths of its own,
  alternating sides within every pass, and prints the per-block slope, its band
  and the ratio band. The host block gains the binary's size, `gcc`'s version
  and the dirty-path count under `lib/` and `prog/`. A new document,
  `docs/benchmarks/chacha20-gcc-control.md`, carries the figures.
- **Costs:** about 70 lines of shell and a document of about 150 lines.
  At P8's lengths one pass took about 2.7 s on the `gcc` side and 5.1 s on
  the chirality side, by its medians over eleven runs per length.
- **Forbids:** reading the ratio as a property of the compiler in general. It
  is one kernel, and the doc says so. Wanted.

### Shape B: the neuron loop, re-run as the figure
- **Form:** `tools/bench/neuron-loop.sh`'s subjects take `N` from stdin, the
  driver re-runs on today's binary, and `docs/benchmarks/neuron-loop-allocation.md`
  becomes requirement 3's document.
- **Costs:** about 20 lines in the driver and a re-measure of an existing doc.
- **Forbids:** a figure over library code. The kernel is written by the driver
  (`tools/bench/neuron-loop.sh:33-34`), the `rmw` subject's cost is the `Pool`
  path that `E259` and `E267` replace, and none of `E263` to `E266` moves it.
  It also keeps one-length timing, which P5 shows measuring process start for
  the C side of short runs. Unwanted for this row.

### Shape C: a general control harness, the `scaffold/bench/` successor
- **Form:** one driver taking a list of kernels, porting the retired three,
  `arith`, `bytesum` and `states` (`docs/goals/emitted-speed.md:218`), and
  adding ChaCha20, with one document per run.
- **Costs:** three ports of kernels this tree never kept, a registry of
  kernels, and about three times Shape A's lines.
- **Forbids:** nothing Shape A allows. Its extra kernels measured an evicted
  backend (`docs/goals/emitted-speed.md:218`) and are library code nowhere, so
  the registry has one real consumer. Unwanted until a second library kernel
  asks.

### Shape D: a native chirality driver
- **Form:** the timing loop and the comparison written as a chirality program.
- **Costs:** an in-process clock and a process spawn the program would own.
- **Forbids:** taking the figure now. `time-mono` has no crossing row (§2), so
  no chirality program reads a clock today. The author's ruling that every
  gate is chirality (`records/author-calls.md:546`) does not reach this row: a
  benchmark sets no bar under `docs/benchmarks/README.md:28-29` and fails
  nothing, and the control side is `gcc` by definition. Refused by the tree.

The tree does not settle the choice. `docs/benchmarks/neuron-loop-allocation.md:146-147`
leaves "whether this kernel is the 'real kernel'" to this row, so the row is
not `direct`.

## 5. The call

- **Chosen: Shape A.** Requirement 1's subject is ChaCha's round
  (`docs/arcs/emitted-speed-arc.md:254-260`), the arc orders this figure ahead
  of every pass that moves it (`:176-179`), and `E263` to `E266` all move that
  kernel's cells. A ChaCha figure taken now is the "before" half of every pass
  measurement the arc owes. The kernel is library code, and its checksum is
  checked against a published vector (P1) as well as against the C side. The
  open call at `records/author-calls.md:633` describes this row in the same
  terms. Shape B measures the `Pool` path, Shape C builds a registry for one
  consumer, and Shape D cannot read a clock.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Which kernel | RESOLVED: `chacha-block` over counters, the RFC 8439 §2.3.2 key and nonce | requirement 1 (`emitted-speed-arc.md:254-260`) and the back-edge (`:176-179`); §4 |
| 2 | The control's flags | RESOLVED: `gcc -O2`; the doc prints P9's packed count and one line at `-fno-tree-vectorize` beside it, as context | the row reads `gcc -O2` (`emitted-speed-arc.md:330`); the packed count follows `neuron-loop-allocation.md:94-97` |
| 3 | How the chirality side gets its input at run time | RESOLVED: stdin, `(read 0 20)` then `str->i64` | `docs/benchmarks/README.md:59-62` asks for inputs at run time; `fd.port:34` serves it (P1); `E150` is design (`ledger.md:217`) and the environment does not lower (`render.chiral:195`) |
| 4 | Process start and the arena's ceiling | RESOLVED: each side at two lengths of its own, the figure the slope per block | P5 to P8; the C lengths clear P5's floor, the chirality lengths stay inside memory at 5,776 B per block |
| 5 | Run order | RESOLVED: the two sides alternate within each pass, three passes, eleven runs per length | `records/findings.md:3585`, FD-93 §2, `PBLAABER:142` |
| 6 | The checksum | RESOLVED: the folded first word, printed by both sides and compared; `N = 1` also against `0xe4e7f110` | P1, P4; `README.md:59-62`; `RFC8439.txt:577` |
| 7 | Where the figures live | RESOLVED: a new `docs/benchmarks/chacha20-gcc-control.md`; the README gains its entry, and its line at `:63-66` names `tools/bench/` in place of `scaffold/bench/` | requirement 3 asks for figures naming one sha256 (`emitted-speed-arc.md:267-273`); `crypto-kernel-allocation.md:42` names `7d971a30…`, so a section there would mix two binaries |
| 8 | Whether the doc says the ratio passes | RESOLVED: it states no bar | `emitted-speed-arc.md:271-273` carries the ratio as OWED; `README.md:28-29`; the ratio is `records/author-calls.md:54` and `:633`, both `unreviewed` |
| 9 | The tree state behind a figure | RESOLVED: the host block prints `HEAD` and the count of dirty paths under `lib/` and `prog/` | `bin/chirality:42` resolves imports from the working tree; `neuron-loop-allocation.md:33` records the same |
| 10 | The driver's language | RESOLVED: shell, in the existing driver | §4 Shape D; `records/author-calls.md:546` rules gates, and a benchmark is none (`README.md:28-29`) |
| 11 | A second control at the best implementation per machine, the SUPERCOP or Julia form | out of this row | the row names `gcc -O2`; FD-93 §5 (`records/findings.md:3591`) reads that form as a reference, which is the ceiling `:633` asks about |
| 12 | Dependence on `X4` and `X6` | RESOLVED: none | `X4` grades a pass and `X6` measures the residual on the tree's own terms (`emitted-speed-arc.md:274-280`); this row needs neither, and runs before both by `:176-179` |
| 13 | A bank for measurement against an outside control | RESOLVED: none built | §2: one home holds the conventions (`README.md:42-66`) and the concept has no shards elsewhere |

No question needs the author. `status: draft`.

## 6. The mint packet

- **Elements:** one. The driver mode and the document constrain each other: the
  document's every figure is a line the mode prints, and the mode's method is
  what the document states.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/emitted-speed-arc.md:16`) and mints the next free number
  tree-wide.
- **Catalog row:**
  `| E<NN> | **The outside control: ChaCha20's block on bin/chirality-bin against gcc -O2, on one host.** tools/bench/crypto-kernel.sh gains a gcc mode: a C ChaCha20 block from RFC 8439 §2.3 and a chirality subject over lib/crypto/chacha's chacha-block, each reading its block count at run time (argv for C, stdin for chirality), each printing the first output word folded by xor, compared, and at one block against the RFC 8439 §2.3.2 vector; each side timed at two lengths of its own, the sides alternating within each of three passes, eleven runs per length, the figure the per-block slope with its min to max band and the ratio band; a host block naming the binary by sha256 and size, gcc's version, HEAD and the dirty paths under lib/ and prog/. docs/benchmarks/chacha20-gcc-control.md carries the figures and states no bar | tool | the conventions of docs/benchmarks/README.md:47-62; RFC 8439 §2.3 and its §2.3.2 vector (RFC8439:576-577); a test and a control alternated on one instance (PBLAABER:142, FD-93) | published method, adapted | requirement 3 of the emitted-speed arc; every gcc ratio in docs/benchmarks/ before 2026-10-31 measured the evicted backend, and the one since names an earlier binary over a kernel its driver writes; the arc orders this figure before the passes E263 to E266 that move ChaCha's cells | SH |`
- **Ledger row:**
  `| E<NN> | bench | design | The outside control on ChaCha20: tools/bench/crypto-kernel.sh gcc mode, docs/benchmarks/chacha20-gcc-control.md, two README lines. Check: the mode's two checksums equal at every length and equal to 3840405776 at one block; a run of the mode on today's binary prints a host block, two slopes with bands and a ratio band, and the document's figures are that run's lines; a C subject edited to skip the rounds prints a different checksum and the mode says DISAGREE | SH |`
  The category `bench` is new to the ledger; the nearest existing ones,
  `census` and `recording`, name other things.
- **Size:** three files and about 225 lines, no `lib/` or `prog/` line, so no
  fixpoint is owed (`docs/definitions/working-discipline.md:72`).
  `tools/bench/crypto-kernel.sh`, about 70 lines: the C heredoc and the
  `gcc` build on the pattern of `tools/bench/neuron-loop.sh:132-158` (27
  lines there), a stdin-fed subject on the pattern of `crypto-kernel.sh:56-72`
  (17 lines), the slope timing with alternation, about 25, and four host-block
  lines. `docs/benchmarks/chacha20-gcc-control.md`, about 150 lines, against
  `neuron-loop-allocation.md` at 219 lines and `crypto-kernel-allocation.md`
  at 340 (`wc -l`). `docs/benchmarks/README.md`, about 6 lines.
- **Related:** [[arcs/emitted-speed-arc]] requirements 1 and 3;
  [[benchmarks/crypto-kernel-allocation]], whose driver this extends;
  [[benchmarks/neuron-loop-allocation]], the precedent and the candidate it
  names at `:144-147`; `records/author-calls.md:54` and `:633`, which read the
  figure; `emitted-speed/X6`, the residual instrument beside it.

Every `E#` named here is already minted. `X4` and `X6` are roster rows.
