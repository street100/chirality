---
row: crypto-primitives/K20
arc: crypto-primitives
title: zero allocation in the inner loop. `.planning/CRYPTO-TRANSLATION.md` §13 measures allocation as what sets the target floor, against `lib/memory/mem-linear.chiral`, `mem-region.chiral` and the `Alloc` interface
kind: law
origin: new
req: 5
status: blocked
updated: 2026-10-04
---

# crypto-primitives/K20: zero allocation in the inner loop

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** each crypto kernel's per-block loop allocates zero bytes, and a
  gate states the bytes each kernel allocates per block and fails when that
  figure moves. Today nothing defines which loop is the inner one, nothing
  checks it, and the built kernels allocate in it.
- **Serves:** requirement 5 of [[arcs/crypto-primitives-arc]]
  (`docs/arcs/crypto-primitives-arc.md:139-141`), "**A primitive runs at the
  floor its target declared.** Observable: no allocation in an inner loop, and
  the resident cost measured against the declared budget rather than assumed."
  The floor is 4 KB of RAM, ruled at `records/author-calls.md:628`. This row
  takes the first half of the observable. The second half, resident cost
  against the declared budget, belongs to `K13`, `K44`, `K45` and `K52`.
- **Goal:** [[goals/own-web]], condition 4.

## 2. What the tree holds

Measured 2026-10-04 against the working tree. The re-measurement runs one probe
(`compile-main`, through `bin/chirality run`) in scratch outside the tree. It
reads `heap-allocated` around one call of each kernel, with the inputs bound
first, in the same way as `tools/bench/crypto-kernel.sh:57-70`.

- **Bank:** [[banks/memory]]. Allocation is a port that a program incurs by
  running (`docs/banks/memory.md:40-45`). The tree has no allocator module, and
  an allocation is a cursor bump over the arena (`:65-71`). The bank's shards
  that touch this row are the bump allocator, the `Alloc` codegen seam, and the
  `Pool`/`Region` byte disciplines. None of them is an instrument or a refusal
  for allocation inside a loop. [[banks/effect-and-alarm]] holds the single
  `->`/`=>` bit, and it does not mark allocation. A pure `->` function
  allocates: `qround` is `->` (`lib/crypto/chacha.chiral:50`) and builds a cell
  on every call.

### What each kernel allocates per block, today

| kernel | inner loop | allocates per block | what | source |
|---|---|---|---|---|
| ChaCha20 block | `rounds` → `dround` → `qround` | **5,776 B** per 64 B block (re-measured 2026-10-04: 5,776,000 B over 1,000 blocks, identical to 2026-09-07) | 80 `Q4` at 40 B and 10 `St` at 136 B in the rounds (4,560 B), one `St` each in `block-init` and `st-add`, and 16 `pack-u32` with 15 `bcat` in `st-bytes` (944 B) | `docs/benchmarks/crypto-kernel-allocation.md:84-91`; `lib/crypto/chacha.chiral:42-48`, `:113-122` |
| ChaCha20 stream | `cx-blocks`, `cx-run` | **10,664 B** per block plus a quadratic term: 179,480 B for a 1,024 B message (re-measured), which the formula `8m + 32m(m+1)` at m = 16 plus 16 × 10,664 predicts to within 24 B | one `cc-b1` and one `bcat` per message byte, and one whole-accumulator `bcat` per block | `docs/benchmarks/crypto-kernel-allocation.md:268-291`; `lib/crypto/chacha.chiral:142-158` |
| Poly1305 | `pl-loop` | **168 B** per 16 B block (re-measured: 440 B at a 16 B message, 11,024 B at 1,024 B, so 10,584 B over 63 added blocks) | one `bslice` (24 B) and three `F` cells at `8 × (1 + 5)` = 48 B, from `f-block`, `f-add` and `f-mul` | `lib/crypto/poly1305.chiral:46`, `:136-139`, `:152-162`; derived from the 2026-10-04 probe |
| Keccak-p[1600, nr] | the round | **not built.** Step 1 alone, the constant generators, exists (`lib/crypto/keccak-p.chiral:1-61`). Steps 2 to 5 wait on `Bits n` (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:164`) | the settled state is a 25-field record (`E205 SPEC:60`). Each rebuild is one cell at `8 × (1 + 25)` = 208 B, and the five separated step primitives rebuild at least once each per round, so at least 24,960 B per 24-round permutation. **Arithmetic from `lib/lowering/x64/mach.chiral:515` and unmeasured** | E205 SPEC `:43-44` sends the allocation cost to this row |

All three built loops allocate on every block. The benchmark records this
already: requirement 5's observable *"[is] already violated by the built
kernel"* (`docs/benchmarks/crypto-kernel-allocation.md:28-32`).

### Where the allocation comes from, and who owns removing it

| what exists | where | rung | reached by |
|---|---|---|---|
| a fielded constructor is a cell: `ti-cona` calls `alo-cell`, and `x-galo` sizes it `8 × (1 + fields)` | `lib/lowering/mach/emit-core.chiral:51`, `lib/lowering/x64/mach.chiral:515` | IMPLEMENTED | every `Q4`, `St`, `F` |
| the same arithmetic with lanes passed as parameters allocates 0 B over 8,000,000 quarter rounds and runs 3.1 to 3.4x faster | `docs/benchmarks/crypto-kernel-allocation.md:103-112`, `:199` | measured | `tools/bench/crypto-kernel.sh` only |
| the unboxed-product remedy: whether a one-constructor product is a cell (`X1`), how it crosses a call (`X2`), and the transformation (`X3`). The arc's requirement 1 asks for a zero `sD` delta and no `Q4` site | `docs/arcs/emitted-speed-arc.md:254-259`, `:326-328` | open, `unminted` | nothing |
| the residual instrument, `x-alo` traffic apart from `x-galo` traffic and the stack-slot traffic | `docs/arcs/emitted-speed-arc.md:331` (`X6`) | open | nothing |
| the Bytes-path remedies: regions reset at phase boundaries (`M2`, `E82`), FBIP reuse (`M3`, `E83`), destination-passing that removes `bcat`'s quadratic (`M4`, `E84`), and an in-place indexed buffer (`M8`) | `docs/arcs/memory-discipline-arc.md:101-103`, `:107`; `docs/elements/ledger.md:173-175` | `E82` to `E84` design, `M8` designed | nothing |
| the `Alloc` seam: a record of five *emit* functions (`cell`, `bytes`, `renter`, `rexit`, `adrop`), so it is a codegen policy and no runtime allocator | `lib/memory/alloc.chiral:23-29` | IMPLEMENTED (`E81`) | the compiler. Every policy still emits a site and stores a tag (`docs/arcs/emitted-speed-arc.md:90-102`) |
| `(Pool n)`, linear, with its size in the type and offset writes | `lib/memory/mem-linear.chiral:15-32` | SEEDED, zero importers (`docs/arcs/memory-discipline-arc.md:44`) | nothing |
| `Region`, a bump arena over a pool | `lib/memory/mem-region.chiral:22-53` | nothing imports it (`docs/arcs/memory-discipline-arc.md:105`, `M6`) | nothing |
| the state rewritten in place, with 40 B of parity as its only buffer | `crypto-primitives/K52`, arc `:937` | open | waits on `C12`, `K2`, `K4`, `K19` |
| a round that materialises a whole state between each pair of steps cannot reach the 200 B in-place schedule | `records/findings.md:1062` (FD-49) | finding | `K2`, E205 |

### What can detect an allocation inside a loop

| instrument | where | what it shows | what it cannot show |
|---|---|---|---|
| `heap-allocated`, `heapptr - heapbase`, exact for total bytes ever allocated | `lib/ports/process.port:36`; `lib/lowering/x64/mach.chiral:566` | per-block bytes, deterministic and bit-identical between runs (`docs/benchmarks/crypto-kernel-allocation.md:69-73`) | anything off the run path; stack traffic |
| a gate row on that counter, already in the suite | `tools/test/span-over.sh:345-360`, Phase 33 (`tools/test/run-tests.sh:378`) | precedent: an allocation figure asserted by a gate | n/a. It is the only gate that reads the counter |
| the ELF allocation-site census, `lea rcx,[rax+sz]` counted | `tools/bench/crypto-kernel.sh sites`; `docs/benchmarks/crypto-kernel-allocation.md:114-157` | that a constructor survived emission | whether that site runs (`:153-157`) |
| an effect for allocation | **none.** The effect is one bit, and the row beyond it is `enforcement/N25` (`E39`) | n/a | n/a |
| a space grade in the type | `E38`, `design` (`docs/elements/ledger.md:115`), homed at `enforcement/N30`, open (`docs/arcs/enforcement-arc.md:584`) | n/a | n/a |

The crypto gates, Phase 31 (`crypto.sh`, `run-tests.sh:367`) and Phase 38
(`keccak-p.sh`, `:395`), check vectors and mutants. Neither reads
`heap-allocated` (grep, 2026-10-04).

**Prior art.** No `FD` row pins an allocation-freedom check from a published
system. FD-49 (`records/findings.md:1062`) and FD-83 (via the arc at `:141`)
pin the in-place 200 B schedule as the published Keccak practice. From memory
and unpinned: Rust's `no_std` without `alloc` refuses allocation at link time
by leaving out the allocator crate, so it refuses by absence and does not count
anything. Zig passes the allocator as a parameter, so a function that takes
none cannot allocate. Koka and Lean's FBIP is `M3`'s own source. I ran no
outside queries during this pass, so all three remain owed (§5, question 5).

## 3. The delta

§2 shows that the remedies are already rostered elsewhere. Cells from products
belong to `emitted-speed/X1` to `X3`. Bytes in loops belong to
`memory-discipline/M4` and `M8`. The state in place belongs to `K52`. What no
row holds:

1. **The definition.** No document says which loop of each kernel is the
   inner one, or what "zero" is measured against. Two things need fixing: bytes
   per block in the steady state, with per-message setup and the returned
   output kept out of the count; and the instrument, which is the
   `heap-allocated` delta.
2. **The stated figures.** No document states a per-block allocation figure
   for Poly1305 or for the AEAD. ChaCha20's is in a benchmark and in no gate.
3. **The check.** No gate holds any crypto kernel to an allocation figure, so
   a regression goes unnoticed, and so does the moment `X1` to `X3` or `M4`
   bring a figure to zero. Requirement 5's observable is not checked anywhere.
4. **Reach.** Requirement 5 reads "every primitive here". `K56`, `K57` and
   `K58` hold the built Poly1305, ChaCha20 and AEAD "to this arc's
   requirements", yet their requirement columns read `1, 3, 7, 8`,
   `1, 2, 3, 7, 8` and `1, 3, 4, 8`, and none lists 5 (arc `:1221-1223`). No document says whether those kernels owe
   zero.
5. **The carve-out.** `K34`'s memory-hard derivation allocates large on
   purpose (arc `:235`). The row says "no allocation in an inner loop cannot
   mean here what it means elsewhere". No document states the reading under
   which the two coexist.

The memory modules the title names are not part of the delta. `mem-linear`
and `mem-region` are byte disciplines that nothing imports. `Alloc` is a
codegen seam, and none of its policies removes a site
(`docs/arcs/emitted-speed-arc.md:90-102`). `.planning/CRYPTO-TRANSLATION.md:468-471`
says the requirement "lands on" them, and that pointer is half right: the
Bytes half lands on the memory discipline (`M4`, `M8`), and the cell half,
which is most of ChaCha20's cost, lands on emission (`X1` to `X3`).

**Verdict:** a real delta, and a small one: a law stated per kernel and a gate
that pins it. The remedies are owned by other rows and are not this row's to
build.

## 4. The shapes

### Shape A: a runtime counter gate, pinned at today's figures
- **Form:** one gate script registered as a suite phase. For each kernel it
  binds inputs once, reads `heap-allocated` around N blocks and around 2N
  blocks, and takes the difference divided by N as bytes per block, which
  cancels per-message setup and output. Each kernel's row pins its figure
  exactly: ChaCha20 block 5,776, Poly1305 168, and the stream's per-block term
  10,664 with its quadratic residue. A second column states the target, 0. The
  figure is deterministic (`docs/benchmarks/crypto-kernel-allocation.md:69-73`),
  so an exact pin does not flake. A change that moves a figure in either
  direction turns the row red and must re-pin with a record. When a figure
  reaches 0, the row becomes the observable met. Each mutant adds one cell
  inside the loop, and the row must convict it.
- **Costs:** one script built on the `span-over.sh:345-360` pattern and the
  `crypto-kernel.sh` generator, one `run_phase` line, and one compile per
  kernel subject.
- **Forbids:** an allocation regression in a crypto loop going unnoticed. It
  observes and proves nothing: it reaches only the inputs it runs, and stack
  traffic is invisible to it.

### Shape B: a static site census over each kernel's loop
- **Form:** count the allocation sites in the emitted code reachable from each
  kernel's loop body (the `sites` mode, scoped by call graph), and require
  zero.
- **Costs:** it needs a call graph over the emitted image, which nothing
  provides today. The benchmark warns that a site's presence does not show the
  site runs (`docs/benchmarks/crypto-kernel-allocation.md:153-157`). It is
  also blind to Bytes allocated through `nb-*` library calls.
- **Forbids:** a surviving constructor site. `emitted-speed`'s requirement 1
  already uses it as a second half (`docs/arcs/emitted-speed-arc.md:257-259`).

### Shape C: a refusal in the type, by a space grade or an allocation effect
- **Form:** a kernel's loop function is typed as allocating nothing, and the
  checker refuses a body that does.
- **Costs:** it waits on `E38` (`design`) or on an effect row (`E39`). It also
  has a layering fault: whether a product becomes a cell is decided below the
  checker, at lowering (`X1`), so the judgment cannot know what this row asks
  about until emission's decision is lifted into the type.
- **Forbids:** the allocation itself, before anything runs. It is the strong
  form, and nothing in the tree can host it today.

### Shape D: rewrite the kernels by hand into the non-allocating form now
- **Form:** the `sB` style, with lanes passed as parameters across tail calls
  and no product returned.
- **Costs:** it discards `St`/`Q4` and E205's settled 25-field record
  (`E205 SPEC:60`). It puts 25 lanes in every step's signature, and the
  N1-owned kernels change outside this arc's build ownership (arc `K56` to
  `K58`).
- **Forbids:** the record state the design settled. It is a remedy and does
  not check anything, so it closes none of §3 items 1 to 3.

## 5. The call

- **Chosen:** Shape A, with Shape B's site count kept as a supporting row for
  the `Q4`/`St`/`F` constructors. A is the only form the tree can host today,
  and its instrument already gates one element
  (`tools/test/span-over.sh:345-360`). The figure is deterministic, so an exact
  pin is a sound gate, and it tells you when the requirement is met. C is the
  intended endpoint and waits on `E38`. D is a remedy, and the remedies are
  owned elsewhere.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Does requirement 5's "no allocation in an inner loop" reach the built N1 kernels, ChaCha20, Poly1305 and the AEAD, whose rows `K56` to `K58` omit requirement 5? | **NEEDS-AUTHOR** | Below, verbatim. Requirement 5 reads "every primitive here", and the bind rows were written without it |
| 2 | What counts as the inner loop, and what does "zero" measure? | RESOLVED | The per-block loop of each kernel, measured as the `heap-allocated` delta per added block (N against 2N blocks). Per-message setup and the returned output are outside it. Derived from the requirement's own phrase "inner loop" (arc `:140`) and from the counter's exactness (`docs/benchmarks/crypto-kernel-allocation.md:63-73`) |
| 3 | A gate that cannot reach zero today: pin today's figure, or hold it until the remedies land? | RESOLVED | Pin exact figures with 0 as the stated target. The counter is bit-identical between runs (`:69-73`), and the suite stays green while still convicting regressions. Phase 33 already pins an allocation figure (`span-over.sh:345-360`) |
| 4 | Who removes the cells and the Bytes in loops? | DEFERRED | Cells from products: `emitted-speed/X1`, `X2`, `X3` (`docs/arcs/emitted-speed-arc.md:326-328`). `bcat`'s quadratic and the Bytes path: `memory-discipline/M4` (`E84`) and `M8`. The Keccak state in place: `crypto-primitives/K52` |
| 5 | How did published systems check allocation-freedom: by absence (`no_std`), by parameter (Zig), or by count? | DEFERRED, research owed | No `FD` row pins it, I ran no queries, and no queue id is assigned. A `research` run is owed before the gate's SPEC cites it |
| 6 | How does `K34`'s deliberate memory-hard allocation coexist with this law? | DEFERRED(`crypto-primitives/K34`) | The reading offered to that row: the memory-hard buffer is allocated once, before the loop, and is measured against the declared budget. The loop then writes into it in place (`M8`), so the per-block delta stays zero, and `K34`'s gate row pins its one buffer as per-message setup. `K34` decides |
| 7 | The Keccak permutation's figure | DEFERRED(`E205`) ⚑ *2026-10-15: consumers of this law also include E244's R5a, R5p and R5a-map and E251's G9 (E244 SPEC §8); E205 holds no allocation row yet* | The figure is pinned when steps 2 to 5 are built. Until then the gate carries Keccak as an unbuilt row, together with the prediction of at least 24,960 B per permutation, which is unmeasured | ⚑ *2026-10-15, CP-68: the pin is E205 step 4's A24 and A12 (E205 SPEC `:203`), its 24,960 B prediction A24's.*
| 8 | A refusal in the type (Shape C) | DEFERRED(`E38`) | `enforcement/N30`. It also needs `X1`'s representation decision lifted to the checker |

**NEEDS-AUTHOR 1, verbatim:**

> Does crypto-primitives requirement 5, "no allocation in an inner loop", hold
> the built N1 kernels (ChaCha20, Poly1305 and the ChaCha20-Poly1305 AEAD) to
> zero, or only the kernels this arc builds (Keccak-p, the sponge, the duplex)?
> Their rows K56, K57 and K58 hold them "to this arc's requirements" but list
> requirement 5 in none of them. Today ChaCha20 allocates 5,776 B per
> 64-byte block and Poly1305 168 B per 16-byte block. (a) All kernels: K20's
> gate pins all of them with target 0, and K56 to K58 gain requirement 5.
> (b) This arc's kernels only: the N1 kernels are pinned as a measured limit
> with no target. (c) All kernels, and the N1 kernels also move to
> caller-supplied output (destination-passing) so they allocate nothing per
> message either. Recommended: (a). The 4 KB floor at
> records/author-calls.md:628 binds every primitive linked on a target, and
> the gate costs the same either way.

## 6. The mint packet

- **Elements:** one. The law (which loop, what zero means, the per-kernel
  figures) and its gate constrain each other, because the gate is how the law
  is stated, so one element covers both. The remedies are not part of it (§5
  question 4).
- **Band:** `UNASSIGNED`. The arc holds no reserved block (arc frontmatter),
  so the mint takes the next free number tree-wide.
- **Catalog row:**
  `| E<NN> | Zero allocation in the crypto inner loop: per-block heap-allocated delta per kernel, pinned with target 0 | law | crypto-primitives requirement 5; docs/benchmarks/crypto-kernel-allocation.md | internal | the requirement's observable had no check, and three built loops allocate every block | SH |`
- **Ledger row:**
  `| E<NN> | alloc-law | tools/test/crypto-alloc.sh | design | SH |`
- **Size:** 3 files. A new gate script of about 180 to 220 lines: five kernel
  subjects with two-point readings and one mutant each, sized on
  `tools/test/span-over.sh`'s allocation rows and
  `tools/bench/crypto-kernel.sh`'s generator (`:57-70`). One `run_phase` line
  in `tools/test/run-tests.sh`, as the next free phase after 38. One row in
  `docs/definitions/status-ledger.md`. No `lib/` change. The basis is the two
  precedent scripts and the 2026-10-04 probe, which produced every figure the
  gate pins in one compile.
- **Blocked on:** NEEDS-AUTHOR 1, which sets which rows carry target 0.
- **Related:** [[benchmarks/crypto-kernel-allocation]],
  [[arcs/emitted-speed-arc]], [[arcs/memory-discipline-arc]],
  [[arcs/parts/crypto-primitives-K2]], `crypto-primitives/K34`, `K52`, `K56`
  to `K58`.

Every `E#` named here is already minted (`E38`, `E39`, `E81` to `E84`,
`E205`). The follow-ons owed are named as roster rows.
