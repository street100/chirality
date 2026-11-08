---
row: emitted-speed/X5
arc: emitted-speed
title: the outside control: a `gcc -O2` figure for one real kernel measured against `bin/chirality-bin`, under the host-block, honest-spread and anti-fold conventions `docs/benchmarks/README.md` states. The harness behind every earlier ratio, `scaffold/bench/`, was evicted with the Python backend on 2026-08-31
kind: tool
origin: new
req: 3
status: audited
updated: 2026-11-07
---

# emitted-speed/X5: the outside control, a `gcc -O2` figure for one real kernel against `bin/chirality-bin`

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** one document under `docs/benchmarks/` carries a band for one
  kernel of this tree's own library, compiled by the shipping
  `bin/chirality-bin` and set beside the same algorithm compiled by `gcc -O2`
  on the same host, under the conventions `docs/benchmarks/README.md:52-67`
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
  already, the "Shared conventions" section of `docs/benchmarks/README.md:47-71`,
  and two drivers beside it. It has shards elsewhere: `docs/banks/text.md:116`
  owes a wall clock to `docs/benchmarks/`, and [[banks/verification]] places an
  instrument by the stage its branch point sits below, which `emitted-speed/X6`
  reads for its tracer. This run builds no bank; the bank is owed (§5 Q13).
- **Position sweep:** not applicable. The row writes a driver outside the
  language and a document; it designs no primitive that builds, formats,
  parses, frees, indexes or crosses ([[banks/attack-position]]).

| what exists | where | rung | reached by |
|---|---|---|---|
| the conventions: host and date per result, the min to max band with load named, checksum as exit code for scale tests, anti-fold with inputs "at runtime (argv)" and an equality cross-check | `docs/benchmarks/README.md:52-67` | settled text | every doc in the directory |
| the README's harness line names `scaffold/bench/` as the codegen harness, and `ls scaffold` reports no such directory | `docs/benchmarks/README.md:68-71` | stale text | nothing |
| the README lists "Five docs" over six entries, and the directory holds fourteen files | `docs/benchmarks/README.md:10-40`, `ls docs/benchmarks/` | stale text | [[goals/emitted-speed]] condition 5 owns the list |
| the wall clock recorded rather than gated, the author's 2026-09-01 ruling on `E173`'s matcher, stated in that element's entry and doc | `docs/benchmarks/README.md:28-29`, `docs/benchmarks/text-matcher-prose-lint.md:22-23` | ruled, for that element | the two text-matcher docs |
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
| the backend behind a figure: the shipping pipeline runs `fold` over every TFn and `x64-peep` over the emitted code (⚑ 2026-11-08: this cell read `fold` alone; `E281`'s SPEC §2 found the shipping `emit` passes `x64-peep`) | `lib/lowering/compile-back.chiral:251-254`, `lib/lowering/x64/emit.chiral:11-12` | IMPLEMENTED | every compile |
| the transformations that move ChaCha's cells, minted and unbuilt: `E263` to `E267` | `docs/elements/ledger.md:516-520`, each `design` | DESIGNED | so a figure taken now precedes all five |
| the order the arc sets: "The outside-control figure has to be taken **before** the pass lands", so "`X5` is therefore last in the dependency order and first in time" | `docs/arcs/emitted-speed-arc.md:176-179`, repeated at `:471-472` | settled text | |
| the two open calls the figure feeds: the target ratio, and whether the per-byte ceiling sets it, whose recommended option (b) rules the ratio "after the first measured figure beside gcc (`emitted-speed/X5`)" and calls `X5` "a gcc ChaCha20 run on the same machine" | `records/author-calls.md:54`, `:633` | `unreviewed` | this row's figure |
| one other self-hosted `gcc` ratio, `str-eq` at 3.4x, recorded in the ratio call; its measurement sits in the agent tier and its subject is not in the tree | `records/author-calls.md:54` | recorded | no doc under `docs/benchmarks/` |
| the RFC 8439 block test vector, pinned: serialized block for counter 1 opening `10 f1 e7 e4` | `RFC8439:576-577` | pinned | probe P1 |

### The probes

Run 2026-11-07 from the scratchpad on the host above, nothing written into the
tree. Load read 0.83 at the start and 1.49 at the end (`/proc/loadavg`), rising
through the session on a shared guest.

| # | probe | result |
|---|---|---|
| P1 | a chirality subject reading `N` from stdin by `(read 0 20)`, running `chacha-block` over counters 1 to `N` with the RFC 8439 §2.3.2 key and nonce, folding the first output word by `bxor` | compiles to 65,912 B; `N = 1` prints 3840405776, which is `0xe4e7f110`, the vector's first four bytes `10 f1 e7 e4` read little-endian (`RFC8439:577`) |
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
ratio (FD-93 §5, `:3591`). FD-93 §2 (`:3585`) records that on shared cloud
machines, running test and control "on the same instances, optimally in random
order" reduces the repetitions a reliable reading needs (`PBLAABER:142`), and
FD-93 §1 (`:3583`) reads benchstat's advice to interleave the two sides' runs
rather than run one side's iterations first (`PBBENCHSTAT:375`).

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
   slope between them. Neither driver interleaves runs: `neuron-loop.sh` runs
   each side's runs in one block, once (`:208-217`), and `crypto-kernel.sh`
   cycles its subjects over three passes, ten runs of one before the next
   (`:162-167`). FD-93 reads run-by-run interleaving (§1) on one instance (§2)
   as the reliable form.
4. **The README's re-run line points at an evicted harness**
   (`docs/benchmarks/README.md:68-71`), and the new document joins its list.

The run-time input the anti-fold convention needs is present: P1 reads `N`
from stdin through `lib/ports/fd.port:34`, so delta 1's constant-input gap
closes with no new crossing.

**Verdict:** a real delta. One driver mode, one document and two README lines.
No line under `lib/` or `prog/` moves.

## 4. The shapes

### Shape A: ChaCha20's block against `gcc -O2`, a `gcc` mode in `tools/bench/crypto-kernel.sh`
- **Form:** a `gcc` mode beside `alloc`, `sites`, `time` and `xor`. It writes a C subject from RFC 8439 §2.3
  beside a chirality subject over `lib/crypto/chacha`'s `chacha-block`, each
  reading `N` at run time (C from `argv`, chirality from stdin), each printing
  the folded first word. It times each side at two lengths of its own,
  interleaving the four runs within every pass, and prints the per-block slope,
  its band and the ratio band. The host block gains the binary's size, `gcc`'s
  version, the dirty-path count under `lib/` and `prog/`, and the backend behind
  the figure, the shipping pass set (`fold` at `lib/lowering/compile-back.chiral:251-254`
  and `x64-peep` at `lib/lowering/x64/emit.chiral:11-12`; ⚑ 2026-11-08: read `fold` alone, `E281`'s SPEC §2), which requirement 3 asks the
  figures to name (`docs/arcs/emitted-speed-arc.md:268-270`). A new document,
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
  gate is chirality (`records/author-calls.md:546`) does not reach this row:
  the mode registers no phase and the document states no bar, since
  requirement 3 carries the ratio as OWED (`docs/arcs/emitted-speed-arc.md:271-273`),
  so it fails nothing; the control side is `gcc` by definition. Refused by the
  tree.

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
| 3 | How the chirality side gets its input at run time | RESOLVED: stdin, `(read 0 20)` then `str->i64` | `docs/benchmarks/README.md:64-67` asks for inputs at run time and names `argv`; the entry argument carries no command line (P3), `E150` is design (`ledger.md:217`) and the environment does not lower (`render.chiral:195`), so stdin is the run-time path, `fd.port:34` serves it (P1), and the document states the departure from `argv` |
| 4 | Process start and the arena's ceiling | RESOLVED: each side at two lengths of its own, the figure the slope per block. Each pass yields a slope per side from the minima and one from the medians; the document quotes the minima's ratio over all passes as the point and the min to max of every per-pass ratio, by both statistics, as the band, with the load per pass | P5 to P8; the C lengths clear P5's floor, the chirality lengths stay inside memory at 5,776 B per block; the band and the named load follow `docs/benchmarks/README.md:55-58`, the min-of-11 point with its band `:27` |
| 5 | Run order | RESOLVED: the four runs (two sides, two lengths) interleave run by run within each pass, three passes, eleven runs per length | `records/findings.md:3583`, `:3585`, FD-93 §1 and §2, `PBBENCHSTAT:375`, `PBLAABER:142` |
| 6 | The checksum | RESOLVED: the folded first word, printed by both sides and compared; `N = 1` also against `0xe4e7f110` | P1, P4; `README.md:59-62`; `RFC8439:577` |
| 7 | Where the figures live | RESOLVED: a new `docs/benchmarks/chacha20-gcc-control.md`; the README gains its entry, and its line at `:63-66` names `tools/bench/` in place of the retired Python-oracle bench path | requirement 3 asks for figures naming one sha256 (`emitted-speed-arc.md:267-273`); `crypto-kernel-allocation.md:42` names `7d971a30…`, so a section there would mix two binaries |
| 8 | Whether the doc says the ratio passes | RESOLVED: it states no bar | `emitted-speed-arc.md:271-273` carries the ratio as OWED; the ratio is `records/author-calls.md:54` and `:633`, both `unreviewed` |
| 9 | The tree state behind a figure | RESOLVED: the host block prints `HEAD`, the count of dirty paths under `lib/` and `prog/`, and the shipping pass set | `bin/chirality:42` resolves imports from the working tree; `neuron-loop-allocation.md:33` records the same; requirement 3 asks the backend named (`emitted-speed-arc.md:268-270`), and it is `fold` at `compile-back.chiral:251-254` with `x64-peep` at `lib/lowering/x64/emit.chiral:11-12` (⚑ 2026-11-08: named `compile-back.chiral:251-254` alone; `E281`'s SPEC §2) |
| 10 | The driver's language | RESOLVED: shell, in the existing driver | §4 Shape D; `records/author-calls.md:546` rules gates, and the mode registers no phase and sets no bar (`emitted-speed-arc.md:271-273`) |
| 11 | A second control at the best implementation per machine, the SUPERCOP or Julia form | out of this row | the row names `gcc -O2`; FD-93 §5 (`records/findings.md:3591`) reads that form as a reference, which is the ceiling `:633` asks about |
| 12 | Dependence on `X4` and `X6` | RESOLVED: none | `X4` grades a pass (requirement 2, `emitted-speed-arc.md:261-266`) and `X6` measures the residual on the tree's own terms (requirement 4, `:274-280`); this row needs neither, and runs before both by `:176-179` |
| 13 | A bank for measurement against an outside control | OWED to the session, not this row's to decide: "If a concept has no bank, build one rather than guess" (`docs/definitions/working-discipline.md:110`), and the queue builds banks as their own line by `tools/doc/doc.py new-bank` | §2: the conventions have one home (`README.md:42-66`), with shards at `docs/banks/text.md:116` and [[banks/verification]]; `emitted-speed/X6` names the same absence |

No question needs the author. Audited 2026-11-07, §7.

## 6. The mint packet

- **Elements:** one. The driver mode and the document constrain each other: the
  document's every figure is a line the mode prints, and the mode's method is
  what the document states.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/emitted-speed-arc.md:16`) and mints the next free number
  tree-wide.
- **Catalog row:**
  `| E<NN> | **The outside control: ChaCha20's block on bin/chirality-bin against gcc -O2, on one host.** tools/bench/crypto-kernel.sh gains a gcc mode: a C ChaCha20 block from RFC 8439 §2.3 and a chirality subject over lib/crypto/chacha's chacha-block, each reading its block count at run time (argv for C, stdin for chirality), each printing the first output word folded by xor, compared, and at one block against the RFC 8439 §2.3.2 vector; each side timed at two lengths of its own, the four runs interleaved within each of three passes, eleven runs per length, the figure the per-block slope with its min to max band and the ratio band, the point by the minima and the band over every per-pass ratio by minima and medians; a host block naming the binary by sha256 and size, gcc's version, HEAD, the dirty paths under lib/ and prog/ and the shipping pass set. docs/benchmarks/chacha20-gcc-control.md carries the figures and states no bar | tool | the conventions of docs/benchmarks/README.md:52-67; RFC 8439 §2.3 and its §2.3.2 vector (RFC8439:576-577); a test and a control interleaved on one instance (PBBENCHSTAT:375, PBLAABER:142, FD-93) | published method, adapted | requirement 3 of the emitted-speed arc; every gcc ratio in docs/benchmarks/ before 2026-10-31 measured the evicted backend, and the one since names an earlier binary over a kernel its driver writes; the arc orders this figure before the passes E263 to E266 that move ChaCha's cells | SH |`
- **Ledger row:**
  `| E<NN> | bench | design | The outside control on ChaCha20: tools/bench/crypto-kernel.sh gcc mode, docs/benchmarks/chacha20-gcc-control.md, two README lines. Check: the mode's two checksums equal at every length both sides run, the C sink constant across runs at the C-only length, and equal to 3840405776 at one block; a run of the mode on today's binary prints a host block naming the pass set, two slopes with bands and a ratio band, and the document's figures are that run's lines; a C subject edited to skip the rounds prints a different checksum and the mode says DISAGREE | SH |` ⚑ 2026-11-08: the check read "the mode's two checksums equal at every length"; `E281`'s SPEC §2 runs both sides at 1, 5,000, 25,000 and 200,000 blocks and C alone at 1,000,000, where the chirality side would allocate 5.78 GB at P2's 5,776 B per block.
  The category `bench` is new to the ledger; the nearest existing ones,
  `census` and `recording`, name other things. `emitted-speed/X6`'s packet
  proposes the same category, so whichever mints second finds it present.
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
  figure; `emitted-speed/X6`, the residual instrument beside it, whose `trace`
  mode edits the same driver, so the two builds run one after the other.

Every `E#` named here is already minted. `X4` and `X6` are roster rows.

## 7. Design audit, 2026-11-07

`pipeline-audit` at DESIGN level, at `55040463`. **Verdict: PASS.** No blocking
FLAG and no NEEDS-AUTHOR. The flip, `pack.py emitted-speed/X5 --mint`, is the
session's. §2's figures were measured at `ac3f1423`; every cited span was
re-opened in the working tree and says what §2 says, apart from the FIXes below.

**Probes re-run** on `bin/chirality-bin` sha256 prefix `17a6769dc042e467f5fc6345`,
1,757,560 B, from subjects written afresh in the scratchpad. The chirality
subject reading `N` from stdin compiles to 65,912 B and prints 3840405776 at
`N = 1`, `0xe4e7f110`, the first word of `RFC8439:577`; allocation is 5,776 B,
5,776,000 B and 115,520,000 B at `N` = 1, 1000 and 20000, and 577,600,000 B at
100000. A C block written from RFC 8439 §2.3 under `gcc` 12.2.0 `-O2` prints the
same four sinks at 1, 1000, 20000 and 100000 (3840405776, 2247560968, 220043361,
3917466098). P1, P2 and P4 stand. The timings were not re-run.

**The method against requirement 3.** The requirement asks for a band against a
named outside control, figures naming the binary by sha256, a host block, a date
and the backend (`docs/arcs/emitted-speed-arc.md:267-273`). The per-block slope
over two lengths per side answers P5 and P6, where one shared length measures
process start, and P2 and P7, where the arena bounds the chirality side's
length. P8's 72x and 46x to 81x are a probe; §2 says so and names the document
§6 mints as the requirement's figure. The design did not say how the band is
formed from minima and medians, and did not name the backend; both are fixed.

**The call against what it rejects.** Shape B's kernel is written by its driver
(`tools/bench/neuron-loop.sh:33-34`) and its `rmw` cost is the `Pool` path, so a
figure there is not a "before" for `E263` to `E266`, which move ChaCha's cells;
the back-edge (`docs/arcs/emitted-speed-arc.md:176-179`) needs exactly that
before. The neuron doc leaves the kernel choice to this row (`:146-147` there).
Shape D is refused by the tree: `time-mono` has no row in
`lib/lowering/tal/crossing-wraps.chiral` or anywhere under `lib/lowering/`. A
holds.

**Against the queue and the arc's other designs.** No memopts addendum moves
this row. `emitted-speed/X6` also adds a mode to `tools/bench/crypto-kernel.sh`
and proposes the ledger category `bench`. The ledger's category axis is what an
element is (`docs/elements/ledger.md:24-26`) and holds no closed list, and `X9` (`op-agree`) and
`E197` (`recording`) each opened one, so `bench` is this design's to name. The
bank is not: Q13 now names it owed.

**FIXes made here.**
- §2's README row counted seven entries under "Five docs"; there are six.
- §2, Shape D, Q8 and Q10 read the 2026-09-01 wall-clock ruling as covering
  every timing doc. It was made on `E173`'s matcher
  (`docs/benchmarks/text-matcher-prose-lint.md:22-23`); the row now says so,
  and the three uses rest on requirement 3's OWED ratio and the mode
  registering no phase.
- Tier: the `str-eq` row and the RFC vector cited files in the agent tier. The
  first now cites `records/author-calls.md:54`, which records the 3.4x; the
  second uses the pin key `RFC8439`.
- §3 and Q5 read FD-93 §2 as endorsing alternation; it reads random order on
  one instance, and FD-93 §1 reads benchstat's run-by-run interleaving
  (`PBBENCHSTAT:375`). §3 also said both drivers time one side to completion;
  `crypto-kernel.sh` cycles subjects over three passes (`:162-167`). Q5, Shape A
  and the catalog row now interleave the four runs.
- Requirement 3 asks the figures to name their backend; Shape A, Q9, the
  catalog row and the ledger check now print the shipping pass set
  (`fold` at `lib/lowering/compile-back.chiral:251-254`, `x64-peep` at `lib/lowering/x64/emit.chiral:11-12`; ⚑ 2026-11-08: cited the first alone, `E281`'s SPEC §2).
- Q4 now defines the point and the band, after `docs/benchmarks/README.md:27`
  and `:50-53`.
- Q3 now states that the README's convention names `argv` and that the
  document records the departure to stdin.
- Q12 cited requirement 4 for `X4`; `X4` serves requirement 2 (`:261-266`).
- §2's bank line said the concept has no shards elsewhere; `docs/banks/text.md:116`
  is one. Q13 moved from RESOLVED to owed, citing
  `docs/definitions/working-discipline.md:110`.
- Shape A's "a fifth mode" now names the mode beside the four; §6 notes `X6`
  shares the category and the driver.

**Residue for the session, none blocking.**
- **R1, the bank.** A bank for measurement against an outside control, by
  `tools/doc/doc.py new-bank`, as its own queue line. `X6` and `X9` name the
  same kind of absence.
- **R2, one driver, two writers.** `X5`'s `gcc` mode and `X6`'s `trace` mode
  both edit `tools/bench/crypto-kernel.sh`; their builds go one after the other.
- **R3, the README.** Beyond the two lines §6 changes, `docs/benchmarks/README.md:49`
  says "all four docs" and the list omits `crypto-kernel-allocation.md`;
  [[goals/emitted-speed]] condition 5 owns the list.

**Prior art.** Stated in §2 from FD-93; this run added benchstat's interleaving
from the same row (`records/findings.md:3583`), added no pin, and found no source
owed.

**Next.** The session runs `python3 tools/pack/pack.py emitted-speed/X5 --mint`,
then `design-to-spec` on the minted element.
