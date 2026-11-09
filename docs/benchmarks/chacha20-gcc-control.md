---
node: benchmarks-chacha20-gcc-control
layer: benchmark
related: [benchmarks/README, benchmarks/crypto-kernel-allocation, benchmarks/neuron-loop-allocation, arcs/emitted-speed-arc, arcs/parts/emitted-speed-X5, goals/emitted-speed]
status: measured
updated: 2026-11-08
---

# ChaCha20's block on bin/chirality-bin against gcc -O2, on one host

One kernel, ChaCha20's block: `chacha-block` in `lib/crypto/chacha.chiral:150-155`
compiled by the shipping `bin/chirality-bin`, against a C block written from
RFC 8439 §2.3 (`RFC8439:371`, the pseudocode at `:477-522`) compiled by `gcc -O2`,
on the same host in the same run. It is requirement 3's figure
(`docs/arcs/emitted-speed-arc.md:267-273`), built by `E281`.

The kernel is library code, its checksum is checked against a published vector
as well as against the C side, and `E263` to `E266` all move its cells, so this
figure is the "before" half of every pass measurement the arc owes
(`docs/arcs/parts/emitted-speed-X5.md` §5, `docs/arcs/emitted-speed-arc.md:176-179`).

**Headline.** By the per-block slope, the chirality block runs **69.7x** the
`gcc -O2` block (pooled minima), band **60.2x to 73.9x** over the six per-pass
ratios, under a load average rising from 1.27 to 1.83. This document states no bar.

Re-run: `tools/contain/contain.sh -- tools/bench/crypto-kernel.sh gcc`.

## Host, date, rig

The host block, verbatim from the run of 2026-11-08:

```
date 2026-11-08T14:19:05-05:00  head c7540c46  vcpu 12  loadavg 1.27 0.53 0.22
cpu  Intel(R) Xeon(R) Processor  MHz  2496.000  MemTotal 8153320
compiler sha256 c529ea961d037a5e12ddfcae
binary c529ea961d037a5e12ddfcaef9cadfc7d8680850aa4ab5c418bea78406f631ad  2044280 B
gcc gcc (Debian 12.2.0-14+deb12u1) 12.2.0
head c7540c466aab2c762dc10f31a67b7d44394efe8f
dirty 0
pass-set fold x64-peep (read at HEAD)
```

The run was taken in a clean worktree of `HEAD`, so no dirty path under `lib/` or
`prog/` stands behind it. The pass set is read from `HEAD`'s source at two seats,
`(cons (fold t) (opt-tfns r))` in `lib/lowering/compile-back.chiral` and the
`x64-peep` argument of `emit` in `lib/lowering/x64/emit.chiral:11-12`; either needle
missing or doubled prints `pass-set UNKNOWN` and stops the mode before any run.
The whole mode ran under `tools/contain/contain.sh` at its 2048 MB cap; it peaked at
1,150 MB, the chirality side's 200,000-block check.

## Method

- **Two subjects.** C: 16 `uint32_t` state words from the four constants, the key
  read little-endian, the counter, the nonce `00 00 00 09 00 00 00 4a 00 00 00 00`;
  ten double rounds; the feed-forward add; word 0. Chirality: a loop folding
  `(unpack-u32 (chacha-block k v i) 0)` with the key and nonce bound once. Both fold
  word 0 by xor over counters 1 to `N` and print the fold. Both use the RFC 8439
  §2.3.2 key and nonce.
- **Inputs at run time.** C reads `N` and a key offset from `argv`. The chirality
  side reads `N` from stdin by `(str->i64 (bytes->str (read 0 20)))`
  (`lib/ports/fd.port:34`), the count written with no newline because `str->i64`
  reads `"5000\n"` as 0 (`lib/prelude/prelude.chiral:139-161`). This departs from
  the README's `argv` convention (`docs/benchmarks/README.md:71-74`): the entry
  argument carries no command line, the `/proc/self/cmdline` route `E150` is
  design, and the environment does not lower, so stdin is the run-time path
  (`docs/arcs/parts/emitted-speed-X5.md` Q3).
- **Two lengths per side, and the slope.** Below about a million blocks the C
  figure is process start (design probes P5, P6), and the chirality side keeps
  every block's 5,776 B in the arena (P2, P7), so a ratio at one shared `N`
  measures `exec`. Each side runs at two lengths of its own, C at 200,000 and
  1,000,000 blocks, chirality at 5,000 and 25,000, and the figure is the slope
  `(t(L2) - t(L1)) / (L2 - L1)` in nanoseconds per block, which cancels process
  start and the timing subshell as a constant.
- **Interleaved on one instance.** Three passes. Each pass runs one discarded
  warm-up round, then eleven rounds, a round being one run each of C 200,000,
  C 1,000,000, chirality 5,000 and chirality 25,000, in that order. Run-by-run
  interleaving follows benchstat (`PBBENCHSTAT:375`) and one instance for test and
  control follows Laaber et al. (`PBLAABER:142`), both read in `records/findings.md`
  FD-93 §1 and §2. The warm-up count is this tree's convention, after the driver's
  own two warm-ups in `bench`.
- **Point and band.** Per pass and side: the minimum and the median of each
  length's eleven runs, a slope by minima and a slope by medians, and the per-pass
  ratio chirality over C by each. The point slope per side is taken from the
  minima over all 33 runs per length; its band spans the six per-pass slopes. The
  ratio point divides the two pooled-minima slopes; the ratio band spans the six
  per-pass ratios (design Q4).
- **The checksum on every run.** Before any timing, both sides run at 1, 5,000,
  25,000 and 200,000 blocks and must agree, and at one block both must equal
  3840405776, `0xe4e7f110`, the first four bytes `10 f1 e7 e4` of `RFC8439:577`
  read little-endian. The C side alone runs at 1,000,000 blocks; that length is
  C-only because the chirality side would allocate 5.78 GB there. Every timed run's
  sink must equal its length's checked value, else the mode prints `UNSTABLE` and
  stops.
- **Timing.** `bash` `time` on a subshell with `ulimit -s unlimited`,
  `TIMEFORMAT=%3R`, so each run reads to the millisecond.

## The check

```
check N=1 c=3840405776 chirality=3840405776 agree
check N=5000 c=2744986131 chirality=2744986131 agree
check N=25000 c=1645784451 chirality=1645784451 agree
check N=200000 c=4275050050 chirality=4275050050 agree
check N=1000000 c=1392138835 (C only; every timed run must equal it)
```

No timed run printed `UNSTABLE`: all 132 timed runs and 12 warm-up runs returned
their length's sink.

## The figure

Load per pass, verbatim:

```
pass 1 loadavg 1.53 0.61 0.25 start
pass 1 loadavg 1.60 0.66 0.27 end
pass 2 loadavg 1.60 0.66 0.27 start
pass 2 loadavg 1.81 0.73 0.30 end
pass 3 loadavg 1.81 0.73 0.30 start
pass 3 loadavg 1.83 0.76 0.31 end
```

The figure lines, verbatim:

```
pass 1 gcc       min 0.044/0.184 s  median 0.056/0.246 s  at 200000/1000000  slope min 175.0 median 237.5
pass 1 chirality min 0.057/0.282 s  median 0.081/0.371 s  at 5000/25000  slope min 11250.0 median 14500.0
pass 2 gcc       min 0.045/0.182 s  median 0.055/0.218 s  at 200000/1000000  slope min 171.2 median 203.8
pass 2 chirality min 0.063/0.282 s  median 0.072/0.373 s  at 5000/25000  slope min 10950.0 median 15050.0
pass 3 gcc       min 0.041/0.157 s  median 0.044/0.212 s  at 200000/1000000  slope min 145.0 median 210.0
pass 3 chirality min 0.055/0.257 s  median 0.074/0.327 s  at 5000/25000  slope min 10100.0 median 12650.0
slope gcc       point 145.0 (pooled minima, 33 runs per length)  band 145.0 to 237.5 (six per-pass slopes)
slope chirality point 10100.0 (pooled minima, 33 runs per length)  band 10100.0 to 15050.0 (six per-pass slopes)
ratio pass 1  by minima 64.3x  by medians 61.1x
ratio pass 2  by minima 63.9x  by medians 73.9x
ratio pass 3  by minima 69.7x  by medians 60.2x
ratio chirality/gcc point 69.7x (pooled minima)  band 60.2x to 73.9x (six per-pass ratios)
```

The same, restated:

| | ns per block, point | band | ns per byte at the point, 64 B a block |
|---|---|---|---|
| `gcc -O2` | 145.0 | 145.0 to 237.5 | 2.27 |
| `bin/chirality-bin` | 10,100.0 | 10,100.0 to 15,050.0 | 157.8 |
| ratio chirality over `gcc` | 69.7x | 60.2x to 73.9x | |

Both pooled minima fell in pass 3, so the point equals pass 3's ratio by minima.
At a millisecond's resolution over 800,000 C blocks, one millisecond moves the
C slope by 1.25 ns per block; over 20,000 chirality blocks it moves that slope by
50 ns.

## Context, entering no ratio

```
packed xmm lines in the listing: -O2 9  -O2 -fno-tree-vectorize 0
gcc -O2 -fno-tree-vectorize at N=1000000, 11 runs: min 0.193 s  median 0.226 s  max 0.241 s
```

`gcc -O2` vectorizes a little of this C block: nine listing lines carry an `xmm`
operand under a `p`-prefixed mnemonic, none with `-fno-tree-vectorize`. The
unvectorized build's 1,000,000-block minimum, 0.193 s, sits above the
vectorized build's 0.157 s from pass 3. The design's probe P9 counted 99 such
lines over its own C source (`docs/arcs/parts/emitted-speed-X5.md:99`); the
count depends on how the C is written, and this one is the driver's.

## The mutants, 2026-11-08

Each run once on a scratch copy of the driver with its `ROOT=` line pinned to the
tree, after the unmutated copy ran and printed the expected lines (its figure:
`ratio chirality/gcc point 68.9x (pooled minima)  band 63.1x to 68.9x (six per-pass ratios)`).

| mutant | edit | outcome | exit |
|---|---|---|---|
| MC | the C double-round bound 10 edited to 0 | `check N=1 c=3269521610 chirality=3840405776 DISAGREE VECTOR`, then `c=0` and `DISAGREE` at 5,000, 25,000 and 200,000; no timing line | 1 |
| MN | count files written with `printf '%s\n'` | `chirality=0` at all four lengths, `DISAGREE` at each, `VECTOR` at `N=1`; no timing line | 1 |
| MV | the expected vector edited by one | `check N=1 c=3840405776 chirality=3840405776 agree VECTOR`, the other three `agree`; no timing line | 1 |
| MP | the `fold` needle edited to match nothing | `pass-set UNKNOWN`, no run | 3 |

Each reads its predicted output and exit code (`docs/elements/specs/E281-gcc-control-SPEC.md` §4).

## Limits

- **One kernel.** The ratio is ChaCha20's block on this binary. It says nothing
  about the compiler in general.
- **The chirality lengths are bounded by the arena.** At 5,776 B per block and
  nothing reclaimed, 25,000 blocks allocate 144 MB and the check's 200,000 blocks
  1.16 GB. The C side's 1,000,000 blocks have no chirality counterpart.
- **Taken before the passes.** `E263` to `E266` move ChaCha's cells and none has
  landed; this is their "before" (`docs/arcs/emitted-speed-arc.md:176-179`).
- **No bar.** The ratio the compiler should reach is `records/author-calls.md:54`
  and `:633`, both `unreviewed`. Requirement 3 carries it as OWED.
- **A shared guest.** 12 vCPU with no pinning, load rising through the run. The
  band is the claim.
- **No cycle counts.** `perf` is blocked in this microVM; times are wall clock.
- **One C control.** The best implementation per machine, the SUPERCOP or Julia
  form, is out of this row (design Q11).
- The design's probe P8, two lengths per side under rising load, is the design's
  measure of the gap's size and no figure here.
