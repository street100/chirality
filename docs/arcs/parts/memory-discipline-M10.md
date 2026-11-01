---
row: memory-discipline/M10
arc: memory-discipline
title: the zero contract pinned
kind: tool
origin: new
req: 1
status: draft
updated: 2026-10-31
---

# memory-discipline/M10: the zero contract pinned

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** every byte of a fresh byte cell that nobody wrote reads zero, under
  every `Alloc` policy, and a gate reddens when a policy breaks that.
- **Serves:** requirement 1 of [[arcs/memory-discipline-arc]], "**Peak is the live
  set.**", by the assignment at `docs/arcs/memory-discipline-arc.md:114`. The
  requirement does not state the contract, and `docs/arcs/memory-discipline-arc.md:146-147`
  already records that a seventh requirement is owed. `M2` and `M3` buy that
  peak by handing back used bytes, and this gate is what they must keep.
- **Goal:** [[goals/enforcement]], condition 1, through the uninitialized-read row
  at `docs/definitions/bug-classes.md:56` and obligation P1.l at
  `docs/definitions/bug-classes.md:285`. [[goals/local-ai]], condition 1, through
  the arc.

## 2. What the tree holds

Measured 2026-10-31. Probes ran in scratch copies of `lib/`, `prog/` and `bin/`.
The promoted compiler builds a compiler in about 0.8 s, so every policy and mutant
below is a real build.

- **Bank:** [[banks/memory]]. Shard 1 is the arena, and it is the only shard this
  row touches. `docs/banks/memory.md:91-92` names `init-heap` and an `arena-grow` that
  doubles, which is the second growth story `docs/arcs/substrate-floor-arc.md:83`
  reads at zero importers. The arena that runs is the entry stub's.

**The arena.**

| what exists | where | rung | reached by |
|---|---|---|---|
| a 64 GiB reservation, `PROT_NONE`, `PRIVATE\|ANON` | `lib/lowering/compile-emit.chiral:50`, `:68-70` | IMPLEMENTED | every binary's entry stub |
| the 256 KiB committed prefix | `lib/lowering/compile-emit.chiral:51` | IMPLEMENTED | the same stub |
| growth, one `mprotect` over the next chunk, taking the larger of a doubling and the need | `nb-arena-grow` at `lib/lowering/tal/sys.chiral:174`, `nb-arena-commit` at `:133` | IMPLEMENTED | the `arena-grow` stub at `lib/lowering/x64/mach.chiral:545` |
| exit on failure, status 1 or 2, with no message | `nb-arena-fail` at `lib/lowering/tal/sys.chiral:120` | IMPLEMENTED | `nb-arena-commit` |

**The seam.**

| what exists | where | rung | reached by |
|---|---|---|---|
| the `Alloc` record, five fields | `lib/memory/alloc.chiral:18-24` | IMPLEMENTED | `alo-cell` at `lib/lowering/mach/emit-core.chiral:151`, `alo-bytes` at `:163`. `alo-renter`, `alo-rexit` and `alo-drop` have no caller under `lib/lowering/` |
| `alloc-growing`, the canonical instance: `mach-galo` and `mach-gbnw` | `lib/memory/alloc-growing.chiral:18-24` | IMPLEMENTED | hard-coded three times at `lib/lowering/x64/emit.chiral:9-15` |
| `alloc-fixed`: `mach-alo` and `mach-bnw`, trapping at the end of the commit | `lib/memory/alloc-fixed.chiral:17-23` | SEEDED | nothing. `lib/memory/alloc.chiral:6-8` says it stays on purpose |
| one instance per blob | `lib/lowering/upper/specialize-singleton.chiral:78-84` | ENFORCED | every compile |

**The contract.** The comment at `lib/lowering/x64/mach.chiral:649-655` sits on
`x-bnw`, the arm only `alloc-fixed` selects. The byte path every program takes is
`x-gbnw` at `:691`, which carries no statement of it. Its pin, `test_native`
(`:655`), is named by no other file under `lib/` or `tools/`. Byte cells are `[len][payload]`, rounded
by `(len + 15) & -8` (`:621-625`), so a 1-byte cell owns 7 bytes of padding.

**Value cells have no unwritten byte.** `x-alo-fields` stores the tag and every
field at `lib/lowering/x64/mach.chiral:497` and `:524`, and the size is exactly
`8 * (1 + fields)` at `:517`. The contract is a property of `alo-bytes` alone.
`docs/elements/catalog.md:333` has `E83` reuse a dropped cell for a matching
allocation, so a reused value cell has every byte rewritten.

**Who consumes it.** The image holds 76 `ti-bnew` instructions: 63 in
`lib/lowering/tal/sys.chiral`, 11 in `lib/lowering/tal/bytes.chiral`, 2 in
`lib/lowering/tal/sys-linkage.chiral`. A fill mutant (below) emits exactly 76 fill
sequences into one ELF, which agrees. Reading them and running that mutant gives
this split:

| consumer | relies on zero for | measured |
|---|---|---|
| `nb-sa-un-pack`, `lib/lowering/tal/sys.chiral:968` | the high family byte and the path's trailing NUL. The comment at `:965` reads "high byte 0 already zeroed" | `sock-connect` to a scratch Python listener answers `connect ok` under the promoted compiler and `connect err` under the fill mutant. `sock-listen` (`lib/ports/sock.port:64`) has no crossing, so a root calling it refuses with "extern does not lower: sock-listen", and the suite holds no listener |
| `nb-pollfd3-fill`, `lib/lowering/tal/sys.chiral:366` | the high byte of `events` at offsets 5, 13 and 21. The body writes each low byte only | `proc-spawn` of `/bin/sleep 1`, through `nb-run-bounded`: same stdout and exit, 0.008 s of CPU under the promoted compiler and 1.008 s under the fill mutant. Read as the poll over `cgroup.events` waking at once on the stray `events` bits; the cause is inferred |
| `nb-pollfd-fill`, `lib/lowering/tal/sys.chiral:310` | the same byte at offsets 5 and 13 | nothing to run. No caller under `lib/`, and `poll2` (`lib/ports/sock.port:71`) has no crossing |
| `nb-signal`, `lib/lowering/tal/sys.chiral:636` | `sa_flags`, `sa_restorer` and `sa_mask`, per `:633-634`. `prog/scriba/scriba-main.prog:20` is the live caller | `(signal 1 1)` through `ports/process` compiles and answers 0 under both compilers, so a stale struct shows nothing on SIGHUP to `SIG_IGN` |
| `nb-rb-parent`, `lib/lowering/tal/sys.chiral:1974-1978` | the failed path only: `nb-unpack32` reads the status cell whatever `nb-sys-wait4` returned, so a failed wait reads as status 0 | by reading the body; no probe ran, because no fixture here makes that wait fail |

The other cells write what they read, or let the kernel write it. That is a reading
of all 76 sites: the kernel-facing ones line by line, the rest by routine. `cell-new` at
`lib/lowering/tal/bytes.chiral:576-582` writes its own zeros through `brepeat`, and
`nb-bover` at `:773` says "ti-bnew does not zero its payload" and copies through.

The compiler consumes nothing: a compiler built by the fill mutant reproduces
itself byte for byte (stage 2 equals stage 3). Over `prog/samples/*.prog`, 50 of 59
roots give identical stdout and exit under the promoted compiler and the fill
mutant, 0 differ, and 9 did not compile under either. That sweep compares stdout and
exit, so it cannot see the CPU cost above. `tools/test/run-tests.sh` on a scratch copy
carrying the repair and the fill mutant reddens one row, `R6` in
`tools/test/apply-word.sh:31`, a byte comparison against a pinned binary that says
nothing of the contract. So the row's "nothing reddens" holds for the suite.

**Reaching an unwritten byte from the surface.** Only by accident. `bget` reads past
its buffer (`docs/definitions/bug-classes.md:54`), and `x-bgt` at
`lib/lowering/x64/mach.chiral:703` carries no bound, so padding is readable today.
`enforcement/N22` owns closing that. `nb-tcgets-raw` at `lib/ports/tty.port:27`
returns a 60-byte kernel out-cell and needs a terminal.

**The defect this measurement found.** A growth whose need exceeds the doubling
publishes an unaligned `heapend`: the need arm at
`lib/lowering/tal/sys.chiral:187-188` computes `committed_end + need` with no rounding,
and `nb-arena-commit` publishes that. The next growth then calls `mprotect` from
that address. A surface program allocating `(brepeat x 1048576)` and then anything
else exits 2 with no output on the promoted compiler. At that first cell's size,
520,000 bytes exits 0 and 600,000 exits 2. Rounding the need arm's target up to a
page in a scratch tree takes the same program to exit 0. `strace` is absent here,
so the `EINVAL` is inferred from that repair and `nb-arena-fail`'s status 2, and it
rests on `mprotect(2)`, unpinned (§4). No row under `records/lenses/problems.md` or
`docs/arcs/substrate-floor-arc.md` names it. The tree did state the rule:
`docs/examples/E90-arena-grow-crossing.md:246-248` leaves page rounding to the caller
"for clarity", and the stub at `lib/lowering/x64/mach.chiral:545` passes the need
unrounded. `E90` is `built` (`docs/elements/ledger.md:178`), so this is a defect in a
built element, and the first allocation after a need-sized growth hits it, which is
why no output appears. With the repair the compiler converges at `C2 == C3`, 1,548,664
bytes, `C1` differing at char 275.

## 3. The delta

1. The contract has no gate. Today it holds, measured below at exit 0.
2. It has no statement on the arm that runs.
3. Nothing can observe it. No surface route reaches a chosen unwritten byte, so the
   gate needs a subject at the level the contract lives on.
4. A growth row past the need arm cannot answer today: the second growth after a
   need-sized cell exits 2 first. The row's own "past an arena growth" is met by the
   doubling arm, so this delta is the repair's, §5 question 7.
5. One fill mutant cannot prove the gate. It reddens every row at once, so it says
   nothing of the growth rows and does not model handing back used bytes, which is
   the failure `M2` and `M3` risk.
6. Padding over used bytes has no row. The contract covers padding (§5 question 2)
   and the padding row runs on clean bytes.

**Verdict:** a real delta.

## 4. The shapes

**Prior art.** `records/findings.md:3530` (FD-90) pins Perceus and Lean's in-place
reuse as a run-time uniqueness test. It does not say what a reused cell's unwritten
bytes read, so the value-cell reading below rests on the tree. No `FD` row pins what
anonymous mappings promise, and a grep of `records/findings.md` for `MAP_ANONYMOUS`,
`zero-fill`, `zero-init`, `mmap(2)`, `mprotect(2)`, `needzero`, `MALLOC_PERTURB` and
`junk fill` finds none.
`WebSearch` on `mmap MAP_ANONYMOUS contents initialized to zero man page` returned
BSD pages and secondary sources for zero-filled anonymous memory. `WebSearch` on
`OCaml caml_alloc_shr caml_alloc_string uninitialized fields` returned runtime
source showing fields left unzeroed and a string block's final word written by the
allocator, the padding case handled by hand. **Owed research, queued:** a pin of
Linux `mmap(2)` on `MAP_ANONYMOUS`, of `mprotect(2)` leaving contents alone, and of
its address rule. The contract's base case and the repair's `EINVAL` rest on them, and
neither is settled until that run returns. **Also owed, unqueued:** how a published
allocator pins zero-on-fresh or poisons a fresh block. Nothing here relies on that,
and no such source is pinned. No OCaml source is relied on.

### Shape A: a hand-TAL subject emitted under the policy

- **Form:** a generator root builds an image of hand-written `TIFn`s plus
  `native-lib` and `link-lib`, calls `emit` (`lib/lowering/x64/emit.chiral:11-12`)
  and `assemble-elf` (`lib/lowering/compile-emit.chiral:143`), and writes the ELF.
  The subject's exit status is a bitset, one bit per row, kept below 128 so a row can
  never read as a trap's 132. A policy or mutant is an
  overlaid `lib/memory/alloc-growing.chiral` in a scratch `lib/`, so nothing under
  the real `lib/` is edited to test it. The `alloc-fixed` overlay is the real
  `lib/memory/alloc-fixed.chiral` with its `def` renamed by the phase, so a change to
  that file reaches the gate. A hand copy would not.
- **Costs:** a generator of about 60 lines (38 in the prototype) and x64 bytes in the mutants.
  About 0.6 s per policy, measured.
- **Forbids:** any row resting on a surface overread. The rows sit on `ti-bnew` and
  `ti-bget`, the level where hand TAL consumes the contract, so `enforcement/N22`
  closing `bget` cannot break them.

### Shape B: surface fixtures through the real consumers

- **Form:** `sock-connect` to a listener, the `tcgets` tail, and `bget` past `blen`.
- **Costs:** a listener the suite does not have, since `sock-listen` does not lower
  and `tools/test/` holds no other, and a terminal for `tcgets`.
- **Forbids:** choosing a length or a position, and it reads no payload the row
  names. Its `bget` row dies when `enforcement/N22` lands. The `sock-connect` row
  sees 2 bytes of a cell. It convicts a real consumer, and Shape A reaches the same
  consumer by reading the cell the routine returns, with no socket.

### Shape C: a surface primitive for a fresh cell

- **Form:** `cell-new` lowered to one `ti-bnew`, so a surface fixture reads
  unwritten payload and `cell-new` stops writing its own zeros.
- **Costs:** a new surface promise and a body change at
  `lib/lowering/tal/bytes.chiral:576-582`, which every caller inherits, for a
  consumer nobody has named.
- **Forbids:** nothing further. It is a useful follow-on once the gate exists and it
  needs the gate first.

## 5. The call

- **Chosen:** Shape A, because the contract is between `alo-bytes` and hand TAL, and
  it is the one shape where a row names a length, a position and a policy. It also
  takes the row's `M2` and `M3` passes without new surface: each adds a subject and
  an overlay.

**The rows and the mutants, all run.** Bits as exit status.

| bit | row | reads |
|---|---|---|
| 1 | Z1, inside the commit | a 4,096-byte cell, every byte |
| 2 | Z2, padding | bytes 1 to 7 of a 1-byte cell whose byte 0 holds 255 |
| 4 | Z3, a dirtied neighbour | a 64-byte cell allocated after a 64-byte cell written 0xA5 |
| 8 | Z4, the doubling arm | the last of 80 cells of 4,096 bytes, past the commit |
| 16 | Z5, the need arm | a 4 MiB cell |
| 32 | Z6, the growth after it | an 8 MiB cell |
| 64 | Z7, padding over used bytes | bytes 1 to 7 of a 1-byte cell whose byte 0 holds 255, allocated after a 64-byte cell written 0xA5. It runs after Z3, inside the commit |

| policy or mutant | exit | what it establishes |
|---|---|---|
| `alloc-growing`, today's tree | 2 | the defect in §2, stopping at Z6 |
| `alloc-growing`, need arm rounded up | 0 | the contract holds on every row |
| `alloc-fixed`, Z1 to Z3 and Z7 | 0 | the second instance holds it inside its commit |
| `alloc-fixed`, all rows | 132 | its `x-trap` fires at the growth rows, by design |
| fill: 0xA5 over each fresh payload and its padding | 127 | every row can redden |
| fill past 256 KiB only | 56 | Z4, Z5 and Z6 convict and the rows inside the commit stay green, so the growth rows earn their place |
| rewind: `heapptr` moves back by the cell's size, unzeroed, floored at `heapbase` | 76 | Z3, Z4 and Z7 convict, each on bytes an earlier cell wrote |
| rewind, then zero `len` bytes and leave the padding | 64 | Z7 alone convicts. The first six rows exit 0 under this mutant, so without Z7 a reuse policy that leaves padding stale passes |

**What rewind models.** It lands a cell on used bytes, which is the failure `M2` and
`M3` risk, and Z3 and Z7 read exactly that. It models the bytes only. No release
happens: nothing is dropped, and a live cell is overlapped. Z1 and Z2 run before any
dirt. Z5 and Z6 are larger than the heap below them, so the floor leaves them on fresh
pages. Z4's cells stop moving `heapptr`, so under this mutant Z4 never passes the commit
and says nothing of growth; removing Z3's own dirt leaves the exit at 12 on the
six-row subject, on the earlier cells' length words and Z2's byte.

**The consumer cells**, a second subject of the same form, with its own bits so the
first keeps below 128: 1 for the high family byte and trailing NUL of `nb-sa-un-pack`,
2 for bytes 5 and 13 of `nb-pollfd-fill`, 4 for bytes 5, 13 and 21 of
`nb-pollfd3-fill`. Exit 0 on the promoted build, 7 under fill, 0 under fill past 256 KiB and
under rewind, whose bytes are clean there.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | How does the gate prove it can fail before `M2` and `M3` exist? | RESOLVED | The four mutants above, each with its exact bitset, under the run-the-mutant rule at `docs/definitions/testing-floors.md:289`. Rewind is the proxy for reuse |
| 2 | Does the contract cover padding? | RESOLVED | Yes, to the start of the next cell. P1.l at `docs/definitions/bug-classes.md:285` says no read sees uninitialized memory, and `bget` reaches padding today (`:54`). Z2 holds it on clean bytes and Z7 on used ones |
| 3 | Do value cells need a row? | RESOLVED | No. §2: every byte is written at `lib/lowering/x64/mach.chiral:524`, and a value field is read by static index. `M3`'s widening, which `docs/arcs/memory-discipline-arc.md:102` states of a constructor, is vacuous for a same-size value cell. It binds only where the reuse hands back a byte cell, and `M8`'s `buf-drop` is the one named route: its storage comes from `alo-bytes` and goes to `adrop` (`docs/arcs/parts/memory-discipline-M8.md:191`, `:200`) |
| 4 | Does the contract reach `M8`'s buffer? | RESOLVED | No. `buf-new` fills every slot and `buf-grow` fills the rest (`docs/arcs/parts/memory-discipline-M8.md:185`, `:188`), and `buf-get`'s index is bounded below `n`, so no buffer read meets an unwritten slot. A frozen `Bbuf` (`:189`) keeps a filled tail and its padding past the used length, reachable only by the overread `enforcement/N22` closes. Its storage comes from `alo-bytes`, so the padding stays under this contract and a zeroing policy writes the slots twice. Dropping the fill for a zero element is `M8`'s to take |
| 5 | Does it reach the `Pool`? | RESOLVED | No. `nb-pool-create` at `lib/lowering/tal/sys.chiral:1081` maps its own memory, outside `Alloc` |
| 6 | Which reads consume the contract? | RESOLVED | The §2 table. The consumer-cell subject above joins the gate, reading the cells `nb-sa-un-pack` and the poll fills return. A row against a listener cannot join, since the suite has none |
| 7 | Where does the growth defect go? | RESOLVED | Out of this element, to a row of its own. Its shape is forced by the defect, round the need arm's target up to a page, and that makes it `direct` under `docs/definitions/working-discipline.md:168-171`, with none of §4's shapes in it. It is a defect in `E90`, the S2 growth at `docs/arcs/substrate-floor-arc.md:80`, and it stops any program that allocates a cell past the commit, with or without this gate. The two do not constrain each other: the repair alone takes the §2 program to exit 0, and it changes every image and promotes the compiler, where the gate ships nothing. On a scratch copy with the repair alone the suite's one standing red is `R6`, whose comment at `tools/test/apply-word.sh:49-53` calls for a fresh `E185_BASE_REV` on such a change, so that row owes the pin. The dependence runs one way: Z6 stays red until the repair lands, which is the point of keeping Z5 and Z6. **Owed outside this file:** the roster row. Without it this element has nothing to build Z6 against |
| 8 | Is `alloc-fixed` under the contract? | RESOLVED | Yes, Z1 to Z3 and Z7. `lib/memory/alloc.chiral:6-8` keeps it for a program to pick, and this is the first gate that compiles it, from the file itself per Shape A |
| 9 | How is a policy selected by a gate before profiles select one? | DEFERRED(`E85`) | A scratch overlay until then. `lib/lowering/x64/emit.chiral:9-15` is the hard-coded site and `E85` owns the selection |
| 10 | What do `M2` and `M3` add? | DEFERRED(`E82`, `E83`) | Each adds its overlay and a subject that dirties, releases and re-allocates, and reads a payload and its padding. `alo-renter`, `alo-rexit` and `alo-drop` have no caller yet, so the release has no TAL form to test today |

No NEEDS-AUTHOR.

## 6. The mint packet

- **Elements:** one, the gate and the contract's statement, which names the gate. Not
  `direct`, because §4's shapes differ, so it goes to `design-to-spec`. The growth
  repair is not in it (§5 question 7), and the phase goes green only after that row
  lands.
- **Band:** `UNASSIGNED`. `E81-E85` are all minted to `M1` to `M5`.
- **Catalog row:**
  `| E<NN> | **The zero contract pinned.** Every byte of a fresh byte cell nobody wrote reads zero to the start of the next cell, under `alloc-growing` and `alloc-fixed`. A gate phase runs seven rows on a hand-TAL subject emitted under each policy, plus a subject reading the cells `nb-sa-un-pack` and the poll fills return, and four mutant `Alloc` instances each redden an exact set. | design | `mmap(2)`, `mprotect(2)` (standard, pin owed) | SH |`
- **Ledger row:**
  `| E<NN> | zero-contract | design | The zero contract pinned | | SH |`
- **Size:** about 10 files and 280 lines. A generator root at `prog/`, about 90 lines
  on the 38-line prototype, holding both subjects. A judge root at `prog/`, about 60, on the form at
  `tools/test/judge.sh:6-9`. A phase script at `tools/test/`, about 90. Four mutant
  instances under `tools/test/samples/`, 7 to 11 lines each in the prototype. One
  `run_phase` line, whose number follows `tools/test/run-tests.sh:372`. The comment
  at `lib/lowering/x64/mach.chiral:649-655` restated to cover `x-bnw` and `x-gbnw` and
  repointed at the gate, with `lib/lowering/tal/bytes.chiral:773` naming both arms.
  Those two are comment edits, which owe the rebuild and no byte change.
- **Related:** [[arcs/memory-discipline-arc]], [[banks/memory]], [[bug-classes]],
  `memory-discipline/M2`, `memory-discipline/M3`, `memory-discipline/M8`,
  `enforcement/N22`, `substrate-floor/SU5`, `E90`.
