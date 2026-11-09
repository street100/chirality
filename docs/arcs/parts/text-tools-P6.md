---
row: text-tools/P6
arc: text-tools
title: find a byte, and split on it, with no suffix copied: `str-split-go` (`lib/prelude/string.chiral:39`) re-copies the remaining suffix at every separator where it can walk with `str-find-from` (`lib/prelude/prelude.chiral:85`), about 70 MB of `prose-lint.prog`'s arena on the 2026-09-02 corpus (`.planning/OPTIMIZATION-GAPS-2026-09.md` item 11, measured there only). The word-wide find-byte (a word load and count-trailing-zeros, `FD-56` item (j)) is held by no row (`:248-252` above), and it is the same operation. A string position is an exposed position: the design copies its class table from `docs/banks/attack-position.md`
kind: law
origin: new
req: 1, 5
status: audited
updated: 2026-11-09
---

# text-tools/P6: find a byte, and split on it, with no suffix copied

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at `HEAD` `85f84fe4`, 2026-11-09, with the promoted `bin/chirality-bin`
(sha256 prefix `ff0f419d6e1920a4`). Every probe was compiled by `bin/chirality`
and run under `tools/contain/contain.sh -m 1024 -t 60`; the probe sources are in
the session scratchpad under `p6/` and are restated in each row below so the run
can be repeated from this file.

## 1. The obligation

- **The row:** splitting a string on a separator allocates in proportion to the
  string and the pieces, holds constant stack whatever the piece count, and
  finds a one-byte separator with a byte find whose word-wide form is the
  published one. Every offset the find and the split compute stays inside the
  string it indexes.
- **Serves:** requirement 1 of [[arcs/text-tools-arc]], *"Every primitive is
  total. A primitive whose cost is not bounded in its input cannot be typed
  here"* (`docs/arcs/text-tools-arc.md:477-478`), since today's split costs
  `L·n/2` bytes and a fault past about 60,000 pieces; and requirement 5, *"Every
  primitive runs the fastest published algorithm that is total and pure, and
  states that algorithm's bound in its inputs"* (`:488-489`), for the find.
- **Goal:** [[goals/self-tooling]], condition 4, *"The primitives those tools
  compose from exist"*, through the arc. The author's ruling at
  `records/author-calls.md:653` puts this row in the work that runs now and
  reads the text-tool items as most of typing strings securely.

## 2. What the tree holds

- **Bank:** [[banks/text]]. The find is shard A, *"the byte/string floor:
  `str-len`, `str-sub`, `str-find`, `str-find-from`"*, read as built
  (`docs/banks/text.md:47`); the split is shard B, *"derived string ops"* in
  `lib/prelude/string.chiral`, read as built (`:48`). The bank records
  `str-sub` as unclamped (`:138-140`), which `E176` owns. Nothing in the bank
  names the split's cost or a byte find. The position bank is
  [[banks/attack-position]], Shards 1 and 6, swept below after §5.

| what exists | where | rung | reached by |
|---|---|---|---|
| `str-split`, recursing on a fresh copy of the suffix at every separator | `lib/prelude/string.chiral:36-50`; the copy is `(str-sub s (+ i (str-len sep)) (str-len s))` at `:45` | IMPLEMENTED | 75 calls on 74 lines in 31 files (census below) |
| `str-find`, `str-find-from`, externs | `lib/prelude/prelude.chiral:84-85` | IMPLEMENTED | 72 and 36 non-comment lines, in 40 and 15 files |
| their routines, by name | `lib/lowering/tal/erase.chiral:116` maps them to `nb-bfind` and `nb-bfind-from` | IMPLEMENTED | every compiled call |
| `nb-bfind-from`: a guard `start + nlen <= hlen`, then `nb-match` at every offset | `lib/lowering/tal/bytes.chiral:354-379`, the sum at `:358`, the compare at `:359`; `nb-match` at `:330-352` reads `ti-bget 8 0 7` at `:338` | IMPLEMENTED | every `str-find`, through `nb-bfind` at `:381-385` |
| `str-sub` and `bslice`, one routine, `nb-bslice`, an inverted range yielding empty; at `j > len` it copies past the cell, `(blen (bslice "abc" 0 99))` reading 99 (`docs/arcs/parts/enforcement-N20.md:91`, re-run by this audit as `str-len` of the same `str-sub`, exit 99), and faults far past it (`docs/elements/ledger.md:318`, `999995`, exit 139), where the routine's comment reads *"j > len still faults"* (`bytes.chiral:131`) | `erase.chiral:115`; `bytes.chiral:128-162` | IMPLEMENTED; its repair is `E176`, design with no SPEC, the trap ruled at `records/author-calls.md:97` | 135 `str-sub` and 115 `bslice` sites (`docs/elements/ledger.md:318`) |
| a linear private split: `dt-lines`, one index walked with `str-find-from`, each line sliced once | `lib/evidence/dispatch-table.chiral:38-56`, measured there at 16,671,976 arena bytes against 67,688 on a 40,768 B script (`:41-44`) | IMPLEMENTED | the registration witness |
| three more linear private splits | `prog/scriba/str-edit.chiral:727-737` (`str-split-n-onto`), `prog/gate-pin.chiral:95-105` (`gp-lines-go`, a `bget` walk dropping a trailing empty piece), `lib/evidence/pin-text.chiral:55-68` (`pt-lines-go`) | IMPLEMENTED | scriba's window, two judges |
| five private copies of the quadratic | `prog/prapanca/core/flow.chiral:511-519` (`split-nl`), `prog/prapanca/core/match.chiral:39-45` (`split-go`, `str-split-go`'s body token for token, whose comment at `:36-37` calls retiring it onto `str-split` *"a behaviour-neutral cleanup nobody has cataloged"*), `prog/resolve.prog:39-49` (`split-lines`, which recurses to `nil` on the empty suffix, so it drops a trailing empty piece and gives `nil` on `""`; its comment at `:39` reads the opposite), `prog/scriba/chat-view.chiral:96-103` (`split-nl-go`), `prog/scriba/str-edit.chiral:692-706` (`str-split-lines-onto`) | IMPLEMENTED | flow, prapanca's matcher, the resolver, scriba |
| three walkers that re-copy the suffix and return no list | `prog/e259-region-buffer.prog:93-101` (`e259-lines`, printing each line), `lib/protocol/wire.chiral:64-73` (`line1`, one step of a stream reader), `prog/demo/headless.chiral:11-21` (`drive`, a fold over `","`) | IMPLEMENTED | outside this row: none is a split, and each is a `str-find-byte` consumer once it exists |
| the `Op` sum: sixteen scalar operations, no word load and no trailing-zero count | `lib/prelude/prelude.chiral:36-39` | IMPLEMENTED | every lowering |
| a word load at an aligned slot, `ti-sget` at `sw64` | `lib/lowering/tal/ir.chiral:31`; admitted on `Buf` and `Arr` only, `lib/lowering/tal/check.chiral:220-221` | IMPLEMENTED (`E259`) | the region buffer |
| a word load from `Bytes` at a byte offset that traps past the cell, `(load-le 64 bs off)` | `docs/elements/specs/E250-byte-order-at-every-load-SPEC.md:17-24` | DESIGNED (`E250`, SPEC audited), over `E245` and `E247` | nothing yet |
| `Bits 64` operations: `bxor`, `band`, `bnot`, `shl`, `shr`, wrapping `add` and `sub`, the views; no multiply | `docs/arcs/parts/crypto-primitives-K66.md:239-240`, decisions 6 and 7 | DESIGNED (`E245`, `E247`) | nothing yet |

**Today's cost, measured on a probe.** `p6/split-cost.prog` builds a text of
`k` lines of 80 bytes with `brepeat` and reads `heap-allocated` around three
splits of it on `"\n"`: today's `str-split`; a walk with `str-find-from` that
slices each piece once; and the same walk returning `(cut src lo hi)` offset
cells and copying nothing.

| text | pieces | today's `str-split` | walk, each piece copied once | offsets, no byte copied |
|---|---|---|---|---|
| 160,000 B, `k` 2,000 | 2,001 | **160,160,032 B**, 0.95 s for the whole probe | 224,040 B | 112,064 B |
| 320,000 B, `k` 4,000 | 4,001 | **640,320,032 B**, 2.99 s wall, peak 613 MB | 448,040 B, 0.17 s | 224,064 B, 0.20 s |
| 640,000 B, `k` 8,000 | 8,001 | killed at the 1,024 MB cap, `oom_kill=1` | 896,040 B, 0.20 s | 448,064 B, 0.20 s |

Today's figure is `L·n/2` to within the length words: 2,000 lines over 160,000
bytes predict 160,000,000. `docs/benchmarks/text-matcher-allocation.md:246-252`
summed the same expression over the 2026-09-02 corpus to 69,353,244 B against
70,074,368 B measured, and [[records/findings]] `FD-56` records a profiled
library fix that walks with `str-find-from` taking `str-split` from 539.4 MB to
3.7 MB (`records/findings.md:1568`). The walk costs 112 B
a piece on 80-byte lines, a 24 B cons and an 88 B piece cell; the offset cell
costs 56 B, a cons and a 32 B three-field cell. The wall time of either walk is
inside process start and the text's construction (0.17 to 0.20 s), so the probe
separates no speed between them.

**The stack, measured.** The walk above is non-tail, `(cons piece (walk …))`,
the shape of `str-split-go` (`string.chiral:39-45`) and of `dt-lines-go`
(`dispatch-table.chiral:49-54`). `p6/t6_<k>.prog`, the walk counted by a tail
loop so `length` (itself non-tail, `lib/prelude/list.chiral:15-19`) is out of
it, under the session's 8,192 KB stack: 25,001 and 50,001 pieces run; 75,001,
100,001, 200,001 and 400,001 die of SIGSEGV, exit 139. The same walk consing onto
a reversed accumulator and reversing once (`p6/t5big.prog`) splits 400,001
pieces in 54,400,072 B, 136 B a piece, and exits with the piece count. Today's
`str-split` exhausts the arena before it reaches this depth, so the stack bound
appears the moment the copy is removed. `docs/definitions/bug-classes.md:312`
names the class, *"allocation and stack depth carry a bound"*. The 8,192 KB
limit is the shell's default; `bin/chirality run` lifts it with
`ulimit -s unlimited` (`bin/chirality:155`), so these rows were run on the
compiled ELF directly, and a gate row for depth runs the same way. A consumer
of the list recurses too: `length`, `append`, `map-list` and `filter` are
non-tail (`lib/prelude/list.chiral:15-49`), so a tail split handed to `length`
still faults at this depth. That half stays with `substrate-floor/SU17`, as
`PRB-207`'s owner line reads.

**The find, measured.** `p6/scan<m>.prog` counts the newlines in 32,000,000
bytes, three runs each, against a build-only baseline of 0.28 to 0.30 s: by
`str-find-from` walked from each hit, 0.51 to 0.62 s; by a `bget` loop in
chirality source, 0.39 to 0.48 s. Net of the baseline that is about 7.5 to
10 ns a byte through `nb-bfind-from`, which calls `nb-match` at every offset
(`bytes.chiral:362-363`), and 3.5 to 6 ns a byte through the inline loop.

**The census, 2026-11-09**, by `grep` over `lib/`, `prog/` and `tools/` for
`.chiral` and `.prog`, comment lines excluded.

| separator | calls |
|---|---|
| `"\n"` | 36 |
| `" "` | 28 |
| `"\t"` | 4 |
| `","` | 2 |
| `"\""`, `` "`" `` | 1 each |
| `"  "`, two bytes | 1, `prog/gate-pin.chiral:176` |
| a variable | 2: `c` at `prog/gate-pin.chiral:126`, passed `" "` from `:176`; `text` at `prog/scriba/render-str.chiral:40`, a hole (§Holes) |

So 72 of the 75 calls split on one byte, one on two bytes, and none on a byte
at or above `0x80`. Of the 56 literal needles handed to `str-find`, 21 are one
byte. Seven of the 31 files are judges under `prog/gate-*.chiral` splitting a
captured log; `prog/prose-lint.prog` makes two calls and `prog/paren-audit.prog`
two.

**Prior art.** [[records/findings]] `FD-194`, pinned for this run. musl and
Rust's core both find a byte a word at a time by the borrow test
`TTMUSLMEMCHR:9 "#define HASZERO(x) ((x)-ONES & ~(x) & HIGHS)"` and report the
position with a byte loop after the word loop
(`TTMUSLMEMCHR:25 "for (; n && *s != c; s++, n--);"`,
`TTRSMEMCHR:100 "// Find the byte after the point the body loop stopped."`), so
neither reads count-trailing-zeros. Go's split recurses on the remaining suffix
exactly as `string.chiral:45` does (`TTGOSTRINGS:259 "s = s[m+len(sep):]"`); a
Go slice copies nothing, which is why the step is free there and quadratic
here. OpenJDK's substring shared its parent's array at 7u6-b01
(`TTJDK7STR:647 "this.offset = offset;"`) and copies at 8u412
(`TTJDK8STR:207 "this.value = Arrays.copyOfRange(value, offset, offset+count);"`);
why it moved is in neither pin and is owed research. `FD-56` §5 pins `memchr`
as the literal prefilter's form and names this find as the proper `str-split`.

## 3. The delta

Four things, none built by any shard in §2:

1. **A split whose allocation is linear and whose stack is constant.** The
   tree holds the linear walk four times privately (`dt-lines`,
   `str-split-n-onto`, `gp-lines-go`, `pt-lines-go`) and the quadratic six
   times (`str-split` and five private copies). Every linear copy is non-tail
   apart from `gp-lines-go` and `pt-lines-go`, so `dt-lines` faults at the depth
   measured above; `str-split-n-onto` recurses at most its `n`, the window's
   height (`prog/scriba/str-edit.chiral:727-737`).
2. **A byte find with its bounds in the type.** `str-find-from` takes a start
   the routine trusts: a negative start reads before the cell
   (`docs/arcs/parts/enforcement-N20.md:93`, exit 2 after the read), and a start
   whose sum with the needle's length wraps reads at a far address (§Holes,
   H1). No one-byte find exists, so the 72 one-byte splits and 21 one-byte
   finds run `nb-match` at every offset.
3. **The find's word-wide form.** Every operation it needs is designed under
   `E245`, `E247` and `E250` and none is built (§4, Shape W).
4. **The private copies retired onto the one split**, each checked piece for
   piece against the body it replaces.

**Verdict:** a real delta.

## 4. The shapes

The split and the find are separate axes. The split's shape decides what a
caller holds; the find's decides how fast a separator is reached.

### The split

#### Shape A: walk once, copy each piece once, tail form
- **Form:** `str-split : (-> Str Str (List Str))` unchanged. The body walks one
  index: a one-byte separator through the byte find, a longer one through
  `str-find-from`; each piece is `(str-sub s i j)` with `0 <= i <= j <= n`; the
  pieces cons onto a reversed accumulator and the list is reversed once.
  Pieces are byte-identical to today's, a trailing separator yielding a
  trailing `""` and an empty separator one piece (`string.chiral:47-50`).
- **Costs:** 136 B a piece on 80-byte lines and about one extra copy of the
  input; 24 B a piece of that is the reversal.
- **Forbids:** an offset leaving the routine. The caller holds pieces; every
  index is computed and consumed inside the walk.

#### Shape B: offsets over the source, a carrier with no constructor
- **Form:** `str-cuts : (-> Str Str (List Cut))`, `Cut` a carrier with no
  constructor holding the source and two offsets, made only by the walk, on
  `E259`'s pattern of handles only an operation makes, enforced at load
  (`lib/memory/buf.chiral:9-10`, `:26-30`). Reads: `cut-str` copies on demand,
  `cut-eq` and `cut-len` read in place.
- **Costs:** 56 B a piece measured with an ordinary three-field cell, half of
  Shape A on 80-byte lines and more than Shape A on the five-byte words a `" "`
  split yields (a 40 B piece against a 56 B cut). A new carrier, a trust root in
  the loader, and an in-place twin of every string operation a caller applies
  to a piece: of the 75 calls, every one hands its pieces to a `Str` operation
  (`str-eq`, `str-starts-with`, `str-find`, `str->i64`, a second split), and the
  matcher takes `Str` (`lib/text/matcher.chiral`). No caller in the tree would
  hold a cut without copying it.
- **Forbids:** a cut reaching past its source, by construction; a cut
  outliving its source's region, once regions free.

#### Shape C: a string as a view, `(base, off, len)`
- **Form:** `str-sub` returns a view into its source and copies nothing,
  Go's representation (`TTGOSTRINGS:258-259`) and OpenJDK's at 7u6-b01.
- **Costs:** the representation of `Str` and `Bytes` at every routine in
  `lib/lowering/tal/bytes.chiral` and `sys.chiral` that reads the length word;
  250 `str-sub` and `bslice` sites change meaning at once. A view keeps its
  whole source live, which OpenJDK reversed at 8u412 (`TTJDK8STR:207`).
- **Forbids:** nothing it adds. It opens a class the tree holds closed today:
  once `memory-discipline/M3` (`E83`) frees a linear cell, a view into it is a
  read after release ([[banks/attack-position]] Shard 5, CWE 416).

#### Shape D: a fold over offsets
- **Form:** `str-split-fold : (-> Str Str (-> A I64 I64 A) A A)`, the step
  given each piece's bounds.
- **Costs:** a closure per call through defunctionalization; bare `I64`
  offsets handed to caller code, which may apply them to another string.
- **Forbids:** the list. It leaves the offsets untyped against their source.

A right-to-left walk with a reverse find (`TTRSMEMCHR:110`) builds the list
tail-first and saves the reversal's 24 B a piece. It splits a self-overlapping
separator differently: `"a   b"` on `"  "` gives `"a"`, `" b"` left to right
and `"a "`, `"b"` right to left, and `prog/gate-pin.chiral:176` splits on
`"  "`. It is a variant of A for one-byte separators only, and the saving is
under a fifth of A's cost a piece.

### The find

#### Shape F1: a one-byte arm inside `nb-bfind-from`
- **Form:** hand TAL in `bytes.chiral`: when the needle is one byte, a byte
  loop; the surface stays `str-find-from`.
- **Costs:** a branch per call; hand TAL the kernel does not check, in a file
  `E300` rewrites whole.
- **Forbids:** nothing new; the start stays an unrefined `I64`.

#### Shape F2: `str-find-byte` in chirality source, its bounds refined
- **Form:** `str-find-byte : (-> Str (refine I64 (>= 0) (<= 255)) (refine I64 (>= 0)) I64)`
  in `lib/prelude/string.chiral`, a tail loop over `bget` that tests `i < n`
  before each read and returns the first `i` in `[from, n)` holding the byte,
  else `-1`. A start at or past `n` returns `-1` by that one compare, with no
  sum.
- **Costs:** one new surface name, two refined seats. A caller passing a
  computed start owes one guard: `p6/refine1.prog`, `(need-nat (+ j 1))` under a
  `(<i j 0)` false arm, is refused, *"load: cannot prove refinement"*, and
  `p6/refine2.prog`, `(need-nat j)` there, checks OK, so the walk binds the next
  start and guards it once. The inline loop measured 3.5 to 6 ns a byte against
  7.5 to 10 through `nb-bfind-from`.
- **Forbids:** a negative start and a byte outside 0 to 255, at check
  (`p6/refine4.prog`, a literal `-4` into the same seat, is refused).

#### Shape W: the word-wide body of F2
- **Form:** the body of `str-find-byte` becomes musl's loop
  (`TTMUSLMEMCHR:21`): bytes one at a time up to an 8-aligned offset, then
  words by `(load-le 64 bs off)` (`E250`) while `off + 8 <= n`, each tested by
  the borrow test on the word XOR the broadcast byte, using `E245`'s `bxor`,
  `band`, `bnot` and wrapping `sub`; the tail after the last whole word
  finished by bytes, as Rust's core does (`TTRSMEMCHR:105`), and the matching
  word's position read by the multiply below, where both pins finish that word
  by bytes too. The aligned head is for speed alone: `E250`'s load reads at any
  byte offset as one `mov` (`E250 SPEC:22-25`), and `off + 8 <= n` keeps every
  word inside the payload whatever the alignment. The broadcast is
  `c * 72340172838076673` (`0x0101010101010101`) in `I64` through the view.
  The test flags the first matching byte exactly and may flag later ones
  through the borrow, so the lowest flag is the answer.
- **What it needs from the `Op` sum:** nothing beyond `E247`'s `op-bits` family.
  The position inside a word may be read without a trailing-zero count: with
  `t` the flags, `low = t & -t` isolates the lowest, and
  `((low >> 7) * 283686952306183) >> 56` (`0x0001020304050607`) is its byte
  index, `op-mul` and `op-shr` on `I64`, both in today's sum
  (`prelude.chiral:37-38`). A host check over all eight single-flag words and
  200,000 random words agreed with a byte scan (`p6`, Python). The audit ran
  the formula through `bin/chirality` on today's `I64` `band`, `-`, `*`, `shl`
  and `shr` (`p6/audit/pos.prog`): each single-flag word at byte 0 to 7 gave its
  index, the same word with byte 7 also flagged gave the lower one, and the
  broadcasts of 10 and 255 read `723401728380766730` and `-1`, the wrap in
  place. Its published source is unpinned (question 13).
  A `tzcnt` (`C5`, `docs/benchmarks/OPT-CANDIDATES-2026-09.md:321`) would replace
  the negate, mask, multiply and shift with one instruction; neither pin uses
  one and no `emitted-speed` row holds it.
- **What it needs from `emitted-speed`:** no row. The load and the operations
  are `crypto-primitives`' (`E245`, `E247`, `E250`). A wall clock against the
  byte loop is owed by this element's gate; requirement 5's bar is the author's
  (`docs/arcs/text-tools-arc.md:494-497`).
- **Forbids:** a word read leaving the cell: `E250`'s load traps past it
  through `E176`'s routine (`E250 SPEC:22-24`), and the loop reads a word only
  while `off + 8 <= n`, a sum under 2^59 that cannot wrap.
- **Leaves:** a separator of two or more bytes. W is the one-byte find; a
  longer separator keeps `nb-bfind-from`, `nb-match` at every offset
  (`bytes.chiral:354-379`), O(n·m). One split call of 75 takes that arm
  (`prog/gate-pin.chiral:176`), and 35 of the 56 literal `str-find` needles
  are longer than a byte. No roster row holds the multi-byte find's algorithm
  under requirement 5 (§Holes, H4).

## 5. The call

- **Chosen:** Shape A for the split, F2 for the find, and W as F2's body once
  `E250` builds.
- **Why A.** It removes the whole measured defect, 640,320,032 B to 448,040 B at
  320,000 B, and the stack bound with it, under the signature all 75 calls
  already use. It is the shape the tree reached four times on its own
  (§2). Shape B halves the remainder on long lines and costs more on short ones,
  and has no consumer: every caller copies each piece into a `Str` operation,
  so a cut is minted with nothing to hold it, which
  `docs/decisions/decision-primitive-with-consumer.md` refuses. The consumer
  that would hold offsets over its source is `text-tools/P5`'s prefilter,
  which hands each literal hit's position to the automaton (`FD-56` §5). C
  re-types every string and opens the use-after-release class once `E83`
  frees; D hands out untyped offsets.
- **Why F2.** The start and the byte are refined, so the two position classes
  of Shard 6 are refused at check rather than guarded at run time, and the
  find is category A source the kernel checks. F1 keeps both seats unrefined.
- **Deviation from the dispatch.** The dispatch asked for the split as offsets
  or slices with no copy until a caller asks. A's `(List Str)` is the copy the
  caller asks for by calling `str-split`; the offsets live inside the walk and
  in F2's result, and the slice carrier is deferred to `P5`, its one consumer.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The split's shape | RESOLVED, A | §2's measurement and `docs/decisions/decision-primitive-with-consumer.md`; B's consumer is `text-tools/P5` |
| 2 | Pieces identical to today's, a trailing `""` and the empty-separator rule kept | RESOLVED | requirement 4 inherits verification against what is replaced (`docs/arcs/text-tools-arc.md:484-485`); every caller reads today's semantics |
| 3 | Tail form and the reversal | RESOLVED, tail | `docs/definitions/bug-classes.md:312`; the probe faults between 50,001 and 75,001 pieces non-tail and holds 400,001 tail |
| 4 | The find's home and seats | RESOLVED, F2 | the refinement precedent of `lib/memory/buf.chiral:17-18`, *"Every index is `(refine I64 (>= 0) (< n))`"* with a runtime value taking guards at the caller |
| 5 | `nb-bfind-from`'s two open arms, the wrap and the negative start | RESOLVED, repaired here | `E198` measures and repairs nothing (`docs/elements/ledger.md:474`) and `E176` repairs `nb-bslice` only. The bound is `E267`'s wrap-free form, `hlen - start < nlen` (`docs/elements/specs/E267-pool-read-returns-bytes-alone-SPEC.md:203-204`); with `start >= 0` held by question 6's seat and `hlen >= 0` the difference cannot wrap; a start past the end returns `-1` as today, before any read. ⚑ *2026-11-09, revisit on PRB-211 (`records/text-tools.md` TT-04): this cell put a `start < 0` arm first, ending through the bounds routine. Question 6 now refuses a negative start at check, so the routine holds no negative arm. It also read "no row owns them"; `diagnostics/L8` holds the negative start's run-time trap (`docs/arcs/diagnostics-arc.md:282`), which the seat discharges for every call the loader admits* |
| 6 | How the negative start ends | RESOLVED: refused at check. `str-find-from`'s start seat is `(refine I64 (>= 0))`, the declaration pinned at load | F2's own reason (§5): the position classes of Shard 6 refused at check, with `lib/memory/buf.chiral:17-18`'s precedent of a run-time value taking a guard at the caller and `E259`'s pin of a refined declaration (`lib/module/loader.chiral:614-625`). With the seat and question 5's bound, `nb-bfind-from` reads nothing outside the haystack for any admitted call and needs no ending, so `E204` is never reached; `records/author-calls.md:98` (ruled D) sheds a check where the language proves the index in range, and `enforcement/N19`'s trapping byte instructions sit beneath as the floor's line once built. The callers, at `a7c6c699`: 36 calls in 15 files; one passes the literal 0 (`prog/prose-lint.prog:189`), 12 pass a sum such as `(+ q1 1)` (`prog/prapanca/core/flow.chiral:730`), 23 pass a binder. None of the 35 computed starts proves today: `E275`'s rules do not add (`lib/typing/refine.chiral:169-173`), so a sum into the seat is refused, *"load: cannot prove refinement"* (`q6/sum.prog` in the session scratchpad), and the same sum let-bound and guarded once checks OK (`q6/guard.prog`). So each computed start is let-bound and guarded once, as the walk's next start is (§4 F2), and a binder's seat is refined where its callers prove. Prior art: OpenJDK clamps, `TTJDK7STR:1560 "There is no restriction on the value of <code>fromIndex</code>. If it"`, reading a negative start as zero, the clamp `records/author-calls.md:97` ruled out at `nb-bslice`; Go's find takes no start (`TTGOSTRINGS:1220 "func Index(s, substr string) int"`); HACL\* and Jasmin refuse the out-of-range access before the program runs (`FD-137`). ⚑ *2026-11-09, revisit on PRB-211 (`records/text-tools.md` TT-04): this cell read "through the bounds class's one fail routine", ending as `E267`'s arms end, `nb-arena-fail` with -22, until `E176` builds. `E204` refuses any `native-lib` call to `nb-arena-fail` (`lib/lowering/compile-emit.chiral:310-316`, applied at `:380`), so that interim had no constructible form, and `E176`'s routine meets the same refusal. `str-sub` past its end beyond the split's own slices (PRB-209) stays `E176`'s: a length bound in the type has no spelling (`lib/prelude/prelude.chiral:122-127`), and an error value at `str-sub` is a third shape at the site `:97` ruled* |
| 7 | The word-wide body | DEFERRED(`E250`) | element two of §6, over `E245` and `E247` |
| 8 | A `tzcnt` operation | RESOLVED, none owed | §4 Shape W: the multiply reads the position with today's `Op`; both pins resolve by bytes |
| 9 | The private copies | RESOLVED, retired onto `str-split` | `dt-lines`, `split-nl`, prapanca's `split-go`, `split-nl-go` and `str-split-lines` each read `str-split`'s pieces on a non-empty separator, the five checked by body; `split-lines` reads `str-split "\n"` with one trailing `""` dropped, which also gives its `nil` on `""` (the audit's `p6/audit/eqv.prog`: `"abc\n"` gives `[abc]` against `[abc][]`, and `"a\n\n"` gives `[a][]` against `[a][][]`), so its wrapper drops a trailing empty piece. `gp-lines-go` and `pt-lines-go` read the same lines rule and are linear and tail, so they stay; `str-split-n-onto` splits a window and stays |
| 10 | The byte argument from `str-split`, `(bget (str->bytes sep) 0)` | RESOLVED: two guards until `E84`, none after | `E84` narrows `bget` to the byte range (`docs/elements/ledger.md:175`) |
| 11 | A separator byte at or above `0x80` | RESOLVED, a named limit | the shelf is byte-level (`lib/prelude/string.chiral:199-200`); no call in the census passes one; a UTF-8-typed text is shard I's (`docs/banks/text.md:55`) |
| 12 | Why OpenJDK left the shared substring | owed research, recorded unsettled in `FD-194` | it bears on Shape C, which loses on §2's grounds without it |
| 13 | The published source of the lowest-flag multiply | owed research before element two's SPEC | both `FD-194` pins finish the matching word by bytes, so element two departs from them on a formula this audit ran (§4 Shape W) and no pin carries; requirement 5 asks for the fastest published algorithm (`docs/arcs/text-tools-arc.md:488-489`) |

No NEEDS-AUTHOR.

## The position sweep

A split computes offsets into a string and allocates a cell per piece, so it
takes two positions: the index into a table ([[banks/attack-position]]
Shard 6) for every offset, and the byte builder (Shard 1) for every piece cell.
The bank reads Shard 6 as swept by `E267`'s SPEC audit and by this design, each
class answered in those artifacts (`docs/banks/attack-position.md:131`), and
lists its classes at `:133-134`; the table below is this design's answer.

### Shard 6, the index into a table

| class | CWE (`CVCWECSV`) | today | held by, in this element |
|---|---|---|---|
| an index not validated against its table | 129 (`:112`) | `str-find-from` at start `-5` returns 2 after reading before the cell (`enforcement-N20.md:93`) | type for `str-find-byte` (start `(>= 0)`); construction for the split (every start is a previous hit plus the separator's length); type for `str-find-from` too (start `(>= 0)`, the declaration pinned at load, question 6) ⚑ *2026-11-09, TT-04: read "the bounds routine for `str-find-from`'s negative start"* |
| a range compared with no minimum | 839 (`:675`) | `nb-bfind-from` checks `start + nlen <= hlen` and never `start >= 0` (`bytes.chiral:358-359`) | the same answers; `str-find-byte` compares `i < n` with `i >= from >= 0` by type |
| an offset plus a length that wraps before the comparison | 190 (`:165`), 680 (`:578`) | `str-find-from "abc" "b"` at start 9,223,372,036,854,775,807 prints `before` and dies of SIGSEGV, exit 139 (H1); `PRB-181` is the same shape at `nb-pool-write` | gate: `hlen - start < nlen` with `start >= 0` by the seat, `E267`'s form, with a row at `2^63 - 1` returning `-1` and a mutant restoring the sum. `str-find-byte` bounds by `i < n` and holds no sum. The walk's `j + len(sep)` is at most `n` under 2^59 |
| an index read under speculation past its check | 1342 (`:922`) | no barrier under `lib/lowering` | limit until `records/author-calls.md:656` is ruled |
| a secret index used as an address | 208 (`:182`) | a separator's position feeds `str-sub`'s copy and the find exits early | limit: the split and the find are variable-time in the separators' positions; a secret string is labelled by `crypto-primitives/K68` and refused where a label reaches this routine |
| a slice reaching past its source | 125 (`:108`), 787 (`:639`) | `str-sub` at `j > len` copies past the cell, `(blen (bslice "abc" 0 99))` reading 99, and at `i < 0` copies from before it (`enforcement-N20.md:91`); far past the end it faults (`docs/elements/ledger.md:318`) | construction for the split: each piece is `[i, j)` with `0 <= i <= j <= n`, both read off the walk, and no offset leaves it. Other callers of `str-sub` are `E176`'s |

### Shard 1, the byte builder, for each piece cell

| class | CWE (`CVCWECSV`) | today | held by, in this element |
|---|---|---|---|
| size computed by wrapping arithmetic, then allocated | 680 (`:578`), 190 (`:165`), 131 (`:114`) | a piece's size is `j - i` in `nb-bslice` (`bytes.chiral:156`) | construction: `0 <= i <= j <= n < 2^59` |
| write or read past either end, off by one | 787 (`:639`), 125 (`:108`), 786 (`:638`), 193 (`:168`) | the edges are untested beside today's split | construction, and gate rows at `""`, a separator alone, a leading, trailing and doubled separator, no separator, and `"a   b"` on `"  "` |
| a length taken from input and trusted | 130 (`:113`), 126 (`:109`) | no supplied length | construction: every length is read off a cell |
| a byte nobody wrote | 908 (`:681`) | a piece is a copy of written bytes into a fresh cell (`E255`) | construction |
| a value truncated into a byte | 197 (`:172`), 194 (`:169`), 195 (`:170`), 191 (`:166`) | no byte argument exists | type: `str-find-byte`'s byte is `(refine I64 (>= 0) (<= 255))`, so 266 is refused at check where a mask would find 10 |
| the handle used after the seal, or sealed twice | 416 (`:360`), 415 (`:359`) | no handle | construction: no builder handle exists in this element |
| the sealed bytes read at another type | 843 (`:678`) | `str->bytes` is an identity retype (`erase.chiral:119`) | construction: `Str` and `Bytes` share one representation by design, and this element adds no retype |
| unbounded growth, quadratic building | 407 (`:352`), 789 (`:641`), 1325 (`:907`) | **live**: `L·n/2` bytes, 640,320,032 B at 320,000 B and killed at 640,000 B | gate: allocation at most 2.1x per doubling over 40,000 to 320,000 B (today 4.0x), `E84`'s form; stack constant, a row at 400,001 pieces |
| a failed allocation | 789 (`:641`) | the arena traps | limit, as every allocation: [[arcs/errors-as-values-arc]] |
| secret bytes left in released memory | 226 (`:196`), 244 (`:213`), 14 (`:10`) | today's split leaves `L·n/2` bytes of copies of its input in the arena, one suffix per piece | a limit until `E82` clears what it frees; this element cuts the residue from `L·n/2` to `n` bytes |
| the output's length or timing reveals a secret | 203 (`:177`), 208 (`:182`) | the piece count and lengths are the separators' positions | limit, `crypto-primitives/K68`'s label, as the Shard 6 row |
| a speculated write or read past the check | 1342 (`:922`) | no barrier | limit until `records/author-calls.md:656` |
| a stream's length read twice | 367 (`:322`) | `str-len` of an immutable cell | construction |
| a NUL or a multi-byte unit split at a crossing | 170 (`:147`), 158 (`:136`), 135 (`:116`), 176 (`:152`) | `Bytes` is length-prefixed; a separator byte at or above `0x80` would cut inside a UTF-8 unit | construction for NUL; a named limit for the unit (question 11): no call passes such a byte |
| a builder appended into itself | none pinned | no builder | construction |
| a size pass and a fill that disagree | none pinned | `nb-bslice` computes `j - i` once and copies that many | construction |
| a linear handle dropped through a `(_ …)` arm | 404 (`:349`) | no linear value | construction |
| a failed allocation anywhere else ends the process | 789 (`:641`) | traps | limit, `errors-as-values/EV19` |
| a site that owes an exact length sealed short | none pinned | no seal | construction |
| a length read twice through an effectful term | 367 (`:322`), 787 (`:639`) | every term here is pure | construction |

Every class has an answer. The sweep found no class absent from
[[bug-classes]]: stack exhaustion is its P3.d row (`:312`).

## Order against its neighbours

- **`E84`, the sized byte builder.** Independent. This element builds no
  `Bytes`; its pieces come from `nb-bslice`. `E84`'s narrowing of `bget` to the
  byte range retires the two guards of question 10. P6 lands first.
- **`text-tools/P7`, `str-join` and `str-pad`.** Same file,
  `lib/prelude/string.chiral`, so one writer at a time. P7 builds on `E84`
  and P6 waits on nothing, so P6 lands first. `prog/gate-pin.chiral:126`
  composes the two, `(str-join "" (str-split c s))`.
- **`E267`, pool reads.** This element takes `E267`'s wrap-free bound for
  `nb-bfind-from` (question 5). The two touch different files
  (`sys.chiral` against `bytes.chiral`) and either order holds.
- **`E176`.** No arm here waits on it: question 6 refuses the negative start at
  check. `str-sub` past its end outside the split's own slices (PRB-209) is
  `E176`'s, after `diagnostics/L6`. ⚑ *2026-11-09, TT-04: read "`E176`'s SPEC
  repoints the negative-start arm".*
- **`E300`.** It rewrites `bytes.chiral` onto named constructors
  (`docs/elements/ledger.md:553`); the `nb-bfind-from` edit lands on whichever
  form is live, one writer at a time.
- **`E250`**, through `E245` and `E247`: element two waits on it.
- **`text-tools/P5`.** Consumes `str-find-byte` for its prefilter and owns the
  offsets-over-source form (question 1).

## Holes, with repros

- **H1. `str-find-from` wraps its bound.** `nb-bfind-from` computes
  `start + nlen` (`bytes.chiral:358`) and compares it with the length
  (`:359`); at a start near `2^63` the sum wraps negative, the compare passes,
  and `nb-match` reads at `base + start`. Repro, `p6/wrap.prog`:
  `(def far (-> I64 I64) (lam (k) (- 9223372036854775807 k)))` and
  `(str-find-from "abc" "b" (far 0))` after a `put "before\n"`: prints
  `before`, then SIGSEGV, exit 139. The honest answer is `-1`. N20 measured the
  negative start; the wrap is a second route past the same compare, the shape
  of `PRB-181`. Recorded as `PRB-206`. Owner: this element, question 5, closed
  by the wrap row and the sum-restored mutant of element one's ledger row.
- **H2. A non-tail split faults past about 60,000 pieces.** Repro,
  `p6/t6_75000.prog`: the walk `(cons (str-sub s i j) (walk-go sep s (+ j 1)))`,
  the shape of `dt-lines-go` (`lib/evidence/dispatch-table.chiral:49-54`),
  over 75,000 lines of 80 bytes, counted by a tail loop: SIGSEGV, exit 139;
  50,000 lines exit normally. Today's `str-split` runs out of arena first.
  Recorded as `PRB-207`. Owner: this element, question 3, for the split's own
  recursion: the depth row and the non-tail mutant close it, and `dt-lines`
  and the four non-tail quadratic copies retire onto the tail split. What
  remains is the consumer: `length`, `append`, `map-list` and `filter` recurse
  once per piece (`lib/prelude/list.chiral:15-49`), so a 400,001-piece list
  handed to `length` still faults at 8,192 KB. That half is
  `substrate-floor/SU17`'s, as `PRB-207` reads.
- **H3. `prog/scriba/render-str.chiral:40` swaps its arguments.**
  `(str-split text (i64->str 10))` splits the two-byte string `"10"` on the
  text, and `(i64->str 10)` is `"10"`, where its comment at `:32` reads it as a
  newline. Repro, `p6/swap.prog`: `(str-split "one\ntwo\n" (i64->str 10))`
  gives one piece, `"10"`. The module is imported by no root and fails
  `bin/chirality check` with *"duplicate label (an object def collides with the
  linked runtime): str-join"*. `E158`'s SPEC records that duplicate alone
  (`docs/elements/specs/E158-doc-formatter-SPEC.md:442-450`). Recorded as
  `PRB-208`, owned by the scriba arc (`docs/arcs/scriba-arc.md`): the file
  fails `check` on a second defect this element does not own, so no gate here
  can show a repair to it.
- **H4. No row holds the multi-byte find's algorithm.** `nb-bfind-from` runs
  `nb-match` at every offset (`bytes.chiral:354-379`), O(n·m) for a needle of
  `m` bytes, and 35 of the 56 literal `str-find` needles and one split call
  (`prog/gate-pin.chiral:176`) are longer than a byte. Requirement 5 asks every
  primitive for the fastest published total algorithm
  (`docs/arcs/text-tools-arc.md:488-489`); this row holds the one-byte find,
  `text-tools/P5` holds a literal prefilter over a pattern list
  (`docs/arcs/text-tools-arc.md:315`), and no roster row holds `str-find` on a
  longer needle. A residue for the arc, with no repro beyond the routine.
- **H5. `prog/resolve.prog:39` contradicts its body.** The comment reads *"A
  trailing newline yields a final "" (arg-blank)"*; the recursion at `:40-49`
  returns `nil` on the empty suffix, so a trailing newline yields no final
  piece. Repro, `p6/audit/eqv.prog`: `split-lines` on `"abc\n"` gives `[abc]`.
  Question 9 keeps the body's pieces; the comment is wrong either way, and the
  retirement rewrites it.

## 6. The mint packet

- **Elements:** two. The split and the byte find constrain each other (the
  split's one-byte arm calls the find, and the find's seats are fixed by what
  the walk can prove), so one element covers both. The word-wide body changes
  no seat and no observable, and waits on `E250`, which the first does not, so
  it is the second.
- **Band:** the arc's `E260-E263` is full, every number held by another
  lane's row (`docs/elements/ledger.md:513-516`). A band is advisory and owns
  nothing, so the mint takes the next number free tree-wide, the rule
  `docs/decisions/decision-lane-split.md:60` states for an arc with no band.

**Element one, minted `E302`.**

- **Catalog row:**
  `| E<NN> | **Splitting a string costs its length, and a byte is found with its bounds in the type**: str-split walks one index, a one-byte separator through str-find-byte and a longer one through str-find-from, slices each piece once, conses onto a reversed accumulator and reverses once, pieces byte-identical to today's; str-find-byte (-> Str (refine I64 (>= 0) (<= 255)) (refine I64 (>= 0)) I64) in lib/prelude/string.chiral, a tail loop testing i < n before each read; str-find-from's start refined (>= 0) and its declaration pinned at load, nb-bfind-from bounded by hlen - start < nlen; dt-lines, split-nl, prapanca's split-go, split-nl-go and str-split-lines retired onto str-split, and resolve's split-lines onto str-split with one trailing empty piece dropped | law | musl memchr and Rust core memchr, Go genSplit, OpenJDK substring at 7u6-b01 and 8u412 (FD-194); FD-56 §5 | ENGINEERING | str-split copies the remaining suffix at every separator, L·n/2 bytes: 640,320,032 B at 320,000 B and killed at the 1,024 MB cap at 640,000 B; its linear private copies fault past about 60,000 pieces; str-find-from at start 2^63 - 1 faults (H1) | SH |`
- **Ledger row:**
  `| E<NN> | string | design | Splitting at the input's length and a refined byte find. Check: a native gate with rows: pieces equal to today's str-split and to each retired body on "", a separator alone, leading, trailing and doubled separators, no separator, a separator longer than the text, and "a   b" on "  "; split-lines' replacement giving nil on "" and [abc] on "abc\n"; dt-lines' pieces equal to str-split's on every run-set script; allocation at most 2.1x per doubling over 40,000 to 320,000 B; 400,001 pieces split and counted by a tail loop with the compiled judge under ulimit -s 8192 (bin/chirality run lifts the limit); str-find-byte equal to str-find-from on every start and byte over a 64-byte table; str-find-from at start 2^63 - 1 returning -1; a literal start of -5 into str-find-from refused at check and str-find-from declared at a bare I64 start refused at load; a byte of 256 and a literal start of -1 refused at check; prose-lint's G9 totals unchanged; mutants: the suffix copy restored (the doubling row red), the non-tail form restored (the depth row red), the sum restored in nb-bfind-from (the wrap row red), the refinement dropped from str-find-from's declaration (the -5 refusal row red), the pin dropped (the bare-declaration row red), str-find-byte's i < n dropped (the no-separator row red) | text-tools/P6, E176, E267, E84, E300, FD-194 | SH |`
- **Size:** `lib/prelude/string.chiral` gains about 35 lines (the walk in two
  arms, the tail accumulator, `str-find-byte`) against the 15 of `:36-50` it
  replaces; `lib/lowering/tal/bytes.chiral` about 10 lines at `:354-379`; the
  six retired copies remove about 60 lines across six files; a gate of 150 to
  250 lines. Basis: the line counts of the bodies cited in §2 and the gate size
  of `E267`'s SPEC, which carries the same kind of wrap and negative rows.
- ⚑ *2026-11-09, TT-04: the two rows above read "nb-bfind-from bounds by
  start < 0 through the bounds routine", a start of -5 "ending through the
  bounds routine" and the mutant "the negative arm dropped". The copies at
  `docs/elements/catalog.md` and `docs/elements/ledger.md` keep that text
  until `E302`'s SPEC step 3 rewrites them.*

**Element two, minted `E304`.**

- **Catalog row:**
  `| E<NN> | **str-find-byte reads a word at a time**: bytes to an 8-aligned offset, then (load-le 64 bs off) while off + 8 <= n, each word tested by the borrow test on the word XOR the broadcast byte in Bits 64, the matching word's position by isolating its lowest flag and one I64 multiply and shift, the tail by bytes; no seat and no result changes | law | musl memchr's HASZERO loop and Rust core's memchr_aligned (FD-194) | ENGINEERING | requirement 5 of the text-tools arc: the fastest published total find for the 72 one-byte splits and 21 one-byte finds | SH |`
- **Ledger row:**
  `| E<NN> | string | design | The word-wide byte find. Check: equal to E302's byte loop on every start, byte and length 0 to 64 and at every alignment of the source; a word never read past the cell (E250's trap row at off + 8 > n unreachable from the loop); a wall clock against the byte loop over 32,000,000 bytes recorded; mutants: the borrow test without bnot (a row red), the lowest-flag isolation dropped (a two-match word red), the word loop's bound relaxed from off + 8 <= n to off < n (a length not a multiple of 8 reaches E250's trap, its row red); the aligned head is speed only and carries no correctness mutant | E250, E245, E247, E302 | SH |`
- **Size:** about 30 lines replacing element one's loop body, and about 60
  gate lines beside element one's. Basis: musl's loop is 13 lines of C
  (`TTMUSLMEMCHR:11-27`), and each `Bits` operation is one call.
- **Related:** [[arcs/text-tools-arc]], [[banks/text]],
  [[banks/attack-position]], [[records/findings]] `FD-194`, `FD-56`.

## 7. Design audit, 2026-11-09

`pipeline-audit` at DESIGN level, at `HEAD` `11ff1100`. Every probe below ran
through `bin/chirality` under the 1,024 MB containment; the audit's own probes
are in the session scratchpad under `p6/audit/`. **Verdict: PASS. Minted
`E302` (element one) and `E304` (element two).**

**Check 1, citations.** Every `file:line` in §2 was opened. Four were wrong
and are fixed below; the five `FD-194` pins resolve (`tools/xlat/xlat.sh check`
on this file: 6 citations, 6 resolved). **Check 2, phantom feature.** No byte
find exists under `lib/` or `prog/` (no `find-byte`, `memchr` or byte-index
routine by `grep`); no surface word load from `Bytes` exists beside
`unpack-u32` (`lib/prelude/prelude.chiral:101`), so element two waiting on
`E250` is honest. **Check 3, shapes.** A to D are distinct carriers; F1 and F2
differ in where the seats are refined; W is F2's body. **Check 4.** Every
RESOLVED cites a settled doc; question 7's DEFERRED names `E250`, minted;
no NEEDS-AUTHOR. **Check 5.** The band is full and the mint took the next free
numbers. **Check 6.** Both shards carry a class table with every class
answered (below).

**FIXes made here.**
- §2 and the Shard 6 slice row: `str-sub` at `j > len` read as faulting. It
  copies past the cell: `(str-len (str-sub "abc" 0 99))` exits 99 in
  `p6/audit/slice.prog`, as `docs/arcs/parts/enforcement-N20.md:91` measured,
  and faults only far past the end (`docs/elements/ledger.md:318`). The routine's
  comment at `lib/lowering/tal/bytes.chiral:131` is the source of the error.
- §2: a fifth private copy of the quadratic, `split-go` in
  `prog/prapanca/core/match.chiral:39-45`, was missing; it joins the retired
  copies, and §3, question 9, the catalog row and the size follow. Three
  suffix-copying walkers that return no list are named and left out.
- §2: `split-lines` drops a trailing empty piece. Question 9 read it as
  `str-split` plus `nil` on `""`, which would add an `arg-blank` to every
  resolver input ending in a newline. Its wrapper now drops one trailing empty
  piece, and element one's ledger row gains the two rows that show it.
- §2: a `.planning/` citation for the 539.4 MB profile, a tier violation,
  replaced by `FD-56` (`records/findings.md:1568`), which carries the figure.
- The position sweep's opening read Shard 6 as unswept;
  `docs/banks/attack-position.md:131` now reads it swept by this design.
- Question 5 cited `E267`'s SPEC at `:159-160`; the arm order is at `:203-204`.
- §2 the stack: `bin/chirality run` lifts the stack limit (`bin/chirality:155`),
  so the depth rows hold for a compiled ELF run directly, and element one's
  depth row says so. The consumer's recursion is named as `SU17`'s.
- Shape W: the form read the matching word as finished by bytes and by the
  multiply at once; it now reads the multiply, with the tail by bytes. The
  aligned head is speed alone, since `E250`'s load reads at any byte offset,
  so element two's "aligned head skipped" mutant could redden nothing; it is
  replaced by the loop bound relaxed to `off < n`, which reaches `E250`'s trap.
- Shape W: the position formula was checked on the host only; the audit ran
  it through `bin/chirality` (`p6/audit/pos.prog`), and question 13 records its
  published source as owed.
- §Holes: H1 to H3 name `PRB-206` to `PRB-208`; H3's owner follows `PRB-208` to
  the scriba arc, and the catalog row drops "repaired or the orphan deleted",
  a choice no gate in this element could show; H4 and H5 added.
- §6: the band line read `UNASSIGNED` for an arc whose band is full.

**The hardest tests.**

1. *`PRB-206` and `PRB-207`.* `PRB-206` closes in `E302`: `nb-bfind-from`
   tests `hlen - start < nlen`, which cannot wrap with both operands
   non-negative, the start by its seat (question 6, as amended by TT-04), and the ledger row carries the `2^63 - 1` row and the
   sum-restored mutant. `wrap.prog` re-ran: `before`, then SIGSEGV, exit 139.
   `PRB-207` closes for the split's own recursion: `t6_50000` exits with the
   piece count, `t6_75000` dies of SIGSEGV and `t5big` splits 400,001 pieces
   tail, all re-run under `ulimit -s 8192`. What remains is the consumer's
   recursion over the list (§2 the stack), `SU17`'s by `PRB-207`'s owner line.
2. *W at the end and on a longer separator.* A word is loaded only while
   `off + 8 <= n`, with `off < n < 2^59`, so no load leaves the payload and the
   sum cannot wrap; the bytes after the last whole word go through the byte
   loop; a start at or past `n` ends in the head's `i < n`. `E250`'s trap stays
   beneath as the second line, and the replaced mutant exercises it. The
   borrow test flags the lowest matching byte exactly, and a little-endian
   load puts the lowest address in the lowest byte, so the lowest flag is the
   first match. A separator of two bytes or more never reaches W: the split
   dispatches on `str-len sep` and the longer arm keeps `str-find-from`.
   Overlap is a left-to-right question there, answered in test 3; the
   multi-byte find's speed is H4.
3. *Today's pieces.* `p6/audit/eqv.prog` writes Shape A with F2 in source,
   with the refined seats, the two byte guards and the one guard on the next
   start, and compares it with today's `str-split` on 17 inputs: `""`,
   `"\n"`, `"\n\n"`, `"a"`, `"a\n"`, `"\na"`, `"a\n\nb"`, `"a\nb\n"`,
   `"a   b"`, `"  "` and `"   "` on `"  "`, `"ab"` on `"abc"`, `"abcab"` on
   `"ab"`, `"abc"` on `""`, `" a  b "` on `" "`, `",,"` on `","`, and `"ab"` on
   `"ab"`. All 17 agree piece for piece, empty pieces included. Of the six
   retired copies, `dt-lines`, `split-nl`, `split-go`, `split-nl-go` and
   `str-split-lines` agree with `str-split` by their bodies on a non-empty
   separator; `split-lines` differs and is fixed above.
4. *Shard 1 and Shard 6.* The Shard 1 table carries the bank's twenty classes
   (`docs/banks/attack-position.md:69-88`) row for row. The Shard 6 table
   carries the bank's five (`:133-134`) and the slice class. The byte seat's
   refusals were run: 256 and -1 into `(refine I64 (>= 0) (<= 255))` are
   refused at load, *"cannot prove refinement"*, and 255 checks.
5. *The deviation.* Deferring the slice carrier is sound on
   `docs/decisions/decision-primitive-with-consumer.md`: `text-tools/P5`'s
   row is the one that hands spans over a source (`docs/arcs/text-tools-arc.md:315`),
   and no caller of the 75 holds a piece in a form a cut would serve. The
   longest holder is scriba's zipper, which keeps each line of a buffer as a
   `Str` for the session (`prog/scriba/str-edit.chiral:684-690`); an edit
   replaces that `Str`, so a cut there is copied at the first keystroke. The
   heavy splitters, `prose-lint.prog:206` and `:251`, `paren-audit.prog:218`
   and `:242` and the judges, read each piece and drop it. The copy's whole
   cost is one more input's bytes plus a cell header a piece, 112 B against
   56 B on an 80-byte line and less than a cut on a five-byte word, and the
   arena never frees either form (`lib/evidence/dispatch-table.chiral:44-45`).

**Left to the SPEC, neither blocking.**
- The one-byte arm guards the next start once a piece; that guard's other arm
  is unreachable and still needs a body (`eqv.prog` returns the reversed
  accumulator there). The SPEC picks it, or has the arm call an unrefined
  internal loop and keep the refined seats on the surface alone.
- Question 13 is owed before `E304`'s SPEC.

**Prior art.** `FD-194` and `FD-56` §5, as §2 cites them. Owed: question 12
(why OpenJDK moved to the copy) and question 13 (the multiply's source).

**The mint.** `pack.py text-tools/P6 --mint` allocated `E302` from element
one's rows and moved the roster row to `minted`. `--mint` mints one element,
so element two was minted by hand on the same rule: `E303` was taken by
another lane between the two runs, so it is `E304`, its rows appended from
§6 with "element one" read as `E302`, and the roster row's element cell reads
`` `E302`, `E304` ``. Files written: this design,
`docs/elements/catalog.md` and `docs/elements/ledger.md` (one row each per
element, appended at the end for placement by hand), and
`docs/arcs/text-tools-arc.md` (the roster row). Next: `pack.py E302 --spec
--start`.
