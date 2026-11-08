---
element: E259
slug: region-indexed-buffer
title: **The region-indexed buffer**
design: arcs/parts/memory-discipline-M8.md
status: audited
updated: 2026-11-06
---

# E259 SPEC: **The region-indexed buffer**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/memory-discipline-M8.md` made the design decisions and an audit gated
> them before this element minted (§8, PASS). An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** a program that imports `memory/buf` and `memory/seal` builds a
  `(Buf s A n)`, `(Bbuf s n)` or `(Hbuf s n)` inside a block, writes it in place with no
  allocation, reads it in one access instruction, and leaves the block through
  `seal-arr`, `seal-bytes` or `seal-harr` with the frozen `(Arr A n)`, `Bytes` or
  `(Harr n)` and no copy. Every index and every length is a refinement the kernel proves.
  A declaration of any of the 23 names at another type, over a carrier with a
  constructor, or over a `Unit` that is not one field-less `unit`, is refused at load.
  `rmw` on each carrier allocates exactly 0 B per update. Every program that names no
  buffer operation emits the same bytes as before.
- **Chosen shape:** Shape E, slot width by carrier name and one word carrier for every
  `A` (design §4 `:156-167`, the call at §5 `:169-178`), with the operation table of §5
  `:180-191` and §7 `:366-377`, the lengths refined per §8 F5 (`:528`), the load check of
  question 10 (`:422`), and the native gate of §8.4 per `records/author-calls.md:546`.
- **Non-goals:** freeing or reuse of a buffer, `memory-discipline/M2` and `M3` (design §5
  question 6). An O(1) thaw, which FD-143 finds unsafe (`records/findings.md:4654`).
  A 32-bit or wider-than-word slot (§7 G1). A narrow table of proven indices
  (`unit-lane/N19`). The consumers' rewrites onto the buffer: `M4`, text-tools P2, P3,
  P5, `LE25`, `unit-lane/N22` (design §6, needed and unrostered). No kernel rule, no
  `Term` arm, no new kind: `Region`, `Row` and the row form are `E39`'s, the seal and its
  pass are `E258`'s.

## 2. What the code forces

Read at `bf160964`, every `lib/` file as committed (`git show HEAD:`), whose `lib/` is
`b2386127`'s (`E39` step 3). The working tree's uncommitted `lib/module/loader.chiral`,
`lib/typing/diag.chiral` and `lib/typing/kernel.chiral` are `E39` step 4 in progress and
were not read. `E258`'s code does not exist yet; its targets are cited from its SPEC,
`docs/elements/specs/E258-sandboxed-seal-SPEC.md`, which is under audit. One probe, P1,
ran `compile` on the promoted `bin/chirality-bin` (1,638,776 B, `E39` step 3) under
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e259-spec/`,
at `(0 s (type 0))`, since `Region` is step 4's. ⚑ The SPEC audit read the same `lib/` at
`2ce035bf` and ran one probe, A1, `check` on the same binary under `.../scratchpad/e259-audit/`:
`(extern buf$exit (-> I64 I64))` loads, so a `$` name is reachable from source.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| where the fill, grow, snapshot and copy bodies live | hand TAL beside `nb-copy` in `native-lib` (design §6 `:326`), and no existing program's bytes change (question 7, `:201`) | `emit-elf-m` builds every image as `native-lib ++ link-lib ++ obj` (`lib/lowering/compile-emit.chiral:349`), so `native-lib` is linked whole into every program ahead of its code (`lib/ports/fd.port:10` states the same). A routine appended to `native-lib` moves every program's code and length. E204's check requires every `prim2lib-table` target to be a `native-lib` member (`compile-emit.chiral:333-337`, `:350`) | constrains: the routines go in a second list, `buf-lib`, in `lib/lowering/tal/bytes.chiral`, appended after `obj` only when `obj` calls one of its names, and E204's check reads `native-lib ++ buf-lib`. Both of the design's statements then hold |
| how a store reaches the SSA | the store keeps its own `Instr` arm, so each pass refuses it until it has one (question 15, `:427`; `docs/arcs/parts/memory-discipline-M9.md:294-296`) | every extern application lowers to one `i-prim` through `mk-call` (`lib/lowering/upper/lower.chiral:220`, called from `emit-call` at `:285-290`). An `i-prim` with an unused `dst` is `droppable?` (`lib/lowering/upper/optimize.chiral:167-170`). The shipping path runs `fold` alone and excludes `dead` by measurement (`lib/lowering/compile-back.chiral:222-247`), so `dead` reaches a store through `specialize` (`optimize.chiral:256`) and the census; on the shipping path an `i-prim` store erases through `prim2lib` to a call (`lib/lowering/tal/erase.chiral:171-172`) | constrains: `lib/lowering/upper/lower.chiral`, which the design's file list omits, routes the read, store and length-store names to their own arms. `mk-call` returns a list, since a store is the store and the `Unit` constructor |
| the float-out mutant | a `fold-instr` mutant that reuses the first `i-bnew` of an equal constant length (design §8.4, `M9:294`) | `buf-new` erases to a call into `buf-lib`, so its `ti-bnew` sits in hand TAL that `fold` never sees; `fold-instr` sees the `i-prim` named `buf-new` (`optimize.chiral:96-98`, `:82`) | constrains: the mutant reuses the first `i-prim` `buf-new` whose constant operands are equal. The row is the design's |
| `bbuf-used`'s store to the length word | one store to the length word (§7 `:372`) | no instruction stores it: `x-bln` loads `[rax]` (`lib/lowering/x64/mach.chiral:723-725`) and `ti-bput` stores one byte at `+8` (`:713-717`). The word slot's address `8 + 8i` is `[rax]` at `i = -1` | constrains: `bbuf-used` lowers to `i-const -1` and the 64-bit slot store, one instruction at the machine |
| the TAL checker's view of a freeze | the block's result word retyped, no instruction (§7 `:373-375`) | the checker resolves data by name (`lib/lowering/tal/check.chiral:68-78`), so a `Buf` register where an `Arr` is declared, or a `Bbuf` where `Bytes` is, is refused; `i-bget` and `i-bput` want `tt-bytes` (`:216-217`). The checker is outside the compiler closure (`optimize.chiral` header, PRB-70) and runs in `prog/optimizer-census.prog`. ⚑ *This row read: `tal-ty=?` gains `Buf`/`Arr`, `Hbuf`/`Harr` and `Bbuf`/`tt-bytes`, and the slot arms check the handle at `tt-word`. That loosens the checker three ways. A data type matches a ground type, which the `ck-prog` ruling keeps out (`records/author-calls.md:148-163`, `check.chiral:78-89`). A program's own `Buf`, constructor and all, which design question 10 keeps legal (`:422`), matches every `Arr`. A slot load through an `I64` register checks, since `tt-word` matches any register (`:70`).* The tree holds one word at two types through an identity prim typed by its signature: `str->bytes`, `bytes->str`, `backend-open` and `be-base` erase to `nb-id` (`erase.chiral:119-124`) while `tal-ty=?` keeps `tt-str` and `tt-bytes` apart (`check.chiral:72-73`). A prim no `Sig` declares takes its signature from `prim-table` (`lib/lowering/compile-back.chiral:59-64`, joined after the externs at `:422`). The front keeps every argument of a prim it has no erasure entry for (`lib/lowering/compile-front.chiral:154-160`), and an atom ends at whitespace (`lib/surface/sexp.chiral:72-78`) | constrains: `tal-ty=?` stays as it is. Each seal arm's answer is wrapped in an exit prim, `"seal-arr exit"`, `"seal-bytes exit"` or `"seal-harr exit"`, typed `Buf` to `Arr`, `Bbuf` to `Bytes` and `Hbuf` to `Harr` by a `prim-table` entry and erased to `nb-id`. The space keeps each name out of the surface's reach, so no program declares or calls one (A1 shows a `$` would not). The slot arms take the handle at its carrier's name, and the byte arms admit a `Bbuf` handle, each only where the `CEnv` declares that name with no constructor. The freeze costs one call into `nb-id` per seal, as `str->bytes` does, and nothing per update; the design's *"no instruction"* (§7 `:373`) reads that way |
| the `Mach` record | two fields (design §3 item 2) | `Mach` is one positional constructor of 37 fields, and each of its 37 accessors spells every field (`lib/lowering/mach/mach.chiral:26-63`, `:64-137`); two instances build it positionally (`lib/lowering/x64/mach.chiral:1682-1766`, `lib/lowering/listing/mach.chiral:50-136`) | constrains: 37 accessor patterns rewritten, two accessors added, two entries per instance. Mechanical, about 45 changed lines |
| the store's clobber entry | unstated | a store loads its value into `rdx`, so `bpt` sits in `clb-rdx-rcx` (`lib/lowering/x64/mach.chiral:1455-1458`); a key absent from every list falls to `clb-rcx` (`:1460-1464`). The shipped emitter runs residency off, `rd-truthful` (`lib/lowering/x64/emit.chiral:9`, `emit-core.chiral:566`) | constrains: the store's key `spt` joins `clb-rdx-rcx`; the load's key `sgt` falls to `clb-rcx`, which is right. No compiled program can show a wrong entry today, so the gate reads the table through the probe |
| the width sum's home | one closed sum, `E247`'s form (§7 `:445-447`) | the sum is read by `Instr` (`lib/lowering/tal/ssa.chiral:26-34`), `TInstr` (`lib/lowering/tal/ir.chiral:19-34`), `NInstr` (`lib/typing/erased-nf.chiral:26-36`) and `Mach`. `erased-nf` imports prelude alone so it collides with neither IR (`erased-nf.chiral:15-17`); the same header's claim that `ssa` and `ir` cannot co-load is stale, since the compiler loads both (`lib/lowering/compile-all.chiral:13-15`). `Op`, the precedent, lives in prelude (`lib/prelude/prelude.chiral:36`). `SlotW`, `sw16` and `sw64` are bound nowhere | constrains: `(data SlotW () (sw16) (sw64))` in a new module `lib/lowering/mach/slot-width.chiral`, imported by the four. Prelude stays as it is, so no program loads a new name |
| the `Unit` a store returns | unstated | the lowering builds the store's result itself; `erase` makes a `Unit` with no field an immediate tag (`lib/lowering/tal/erase.chiral:197-201`, `:69-75`). A program's own `(data Unit () (unit (x I64)))` would make that result a fieldless cell a `case` reads past. `E258` met the same and reads `Unit` at load (its SPEC §3 step 1, `seal-unit-ok?`), because its pass substitutes `(t-con "Unit" "unit" nil)` for the block's `Unit` binder. The three seal arms here answer through the same `sle-sub` | constrains: the load check reads `Unit` for the four operations returning it and for the three seal arms, seven names, through `E258`'s `seal-unit-ok?`, with its own `Judg` arm. ⚑ *Read the four stores alone* |
| the gates that patch these files | unstated | `tools/test/extern-honesty.sh:224-226`, Phase 37's M2, patches the needle `(pure-lib-offender native-lib prim2lib-table)` at `compile-emit.chiral:350`, and a needle that does not occur once fails the build (`tools/test/mutant.sh:138-139`). `tools/test/span-over.sh:587-589`, Phase 33's M3, deletes `bover`'s `prim2lib-table` row and rewrites the table's closing `nil` line by its count of 25 parentheses (`erase.chiral:143`); an unmatched second edit leaves the table unbalanced and M3 unbuilt. `tools/test/mul-widen.sh:371-372`, Phase 32's M3, deletes `x64/mach.chiral:1456` whole and anchors on `:1455`'s end. Phase 37's E1 and E2 pin the text `outside native-lib` (`extern-honesty.sh:151-158`) | constrains: M2's needle follows `:350`'s new text with its red set unchanged; M3's anchor reads the closing line's new count; `"spt"` joins `:1456`'s line, so Phase 32's M3 drops it with the `mulhu` keys and `:1455` reads as it does; E204's texts keep `outside native-lib` |
| the load check's size | about 25 lines beside `load-extern-honest` (design §6 `:328`) | `E258` fixes one name with a `Term` literal compared by `conv 0` (its SPEC §3 step 1). Here there are 23 names, each its own literal | constrains: about 150 lines, with shared builders for the region binder, the `(st s)` row and the two refined lengths |
| the names on `Bbuf` and `Hbuf` | the operation set *"the same on all three carriers"* (§5 `:180`), named on the `Buf` side | the namespace is flat: two co-loaded modules cannot define one name (`tools/test/diag.sh:296-299`, E154) | constrains: `bbuf-` and `hbuf-` prefixes, §3 step 1. `bbuf-from-bytes`, a library def the design names without a type, gets one there |
| erased binders on an extern | the region, row, `A` and `n` arguments drop (§8.2 `:526`) | `pool-write` declares `(0 n I64)` and its routine takes 3 parameters (`lib/ports/pool.port:27`, `lib/lowering/tal/sys.chiral:1144`). **P1**: an empty `(data Buf ((s (type 0)) (A (type 0)) (n I64)))`, a stand-in extern at `(0 s (type 0))` erasing to `nb-id`, and two `=>` defs over `(Buf s I64 n)` and `(Buf s I64 4)`: `compile`, run, exit 15, the sum of both | agrees. A def over an empty carrier at a variable and at a concrete index lowers and runs |
| the interpreter | an `eval` arm per instruction (design §6 `:323`) | `eval` holds cells as an id to `Bytes` and values as `Val`; a `v-cell` has no bytes (`lib/lowering/tal/eval.chiral:23-29`), and it already omits the sys face (`:11`). Lowering never produces an `eval` run | constrains: the slot arms model `v-i64` values at indices from 0, little-endian at the width; a `v-cell` value and index `-1` are `e-err`, stated in the header as the sys face is |
| the seal arms | three arms on `E258`'s pass (design §7 `:373-375`) | `E258`'s `sle-rw` matches `(t-app (t-app (t-app (t-prim "seal") a) r) (t-lam (t-lam b)))` and answers `(sle-sub 0 b)` (its SPEC §3 step 1) | agrees. `seal-bytes` and `seal-harr` take `n`, `e` and the block, the same four nodes; `seal-arr` takes `A` first, five nodes. Each answers `(sle-sub 0 b)` |
| the gate's form | a judge built by `judge_build`, a front end, one `run_phase` line (§8.4) | `tools/test/judge.sh:41`, `tools/test/effect-row.sh:1-59`, `prog/gate-effect-row.chiral:1-60`; a mutant compiler from `prog/compiler.prog` over a scratch `lib/` (`tools/test/closure-dispatch.sh:109-143`); the registration witness admits a front end holding `judge_build` (`prog/gate-registration.chiral:845-862`) | agrees |
| the phase number | unstated | 56, 57 and 58 are registered at HEAD (`tools/test/run-tests.sh:402-404`); `E257` claims 59 and `E258` 60 (their SPECs); a grep for `Phase 61` and `run_phase 61` over `docs/`, `records/`, `.planning/` and `tools/` returns nothing. The working file holds another lane's uncommitted `run_phase 46` line (`:401`) | constrains: Phase 61, `tools/test/region-buffer.sh`, its line staged alone |
| `Judg`'s pin | unstated | Phase 24 pins 38 arms at HEAD and 39 in M7 (`tools/test/arity.sh:548`, `:568-572`); `E39` step 4 moves them to 41 and 42, `E258` to 43 and 44 | constrains: three arms, `jg-buf-type`, `jg-buf-ctor`, `jg-buf-unit`, above the last `Judg` line; `arity.sh` reads 46 and 47 |
| ordering | the build waits on `E39` step 4 and on `E258` (design §6 `:308`) | `docs/elements/ledger.md:116` and `:511` read `design`; `bin/chirality-bin` is step 3's | constrains: step 0 is a stop until both read built |

- **Constraints carried into §3:** `buf-lib`, appended after `obj` on use, and E204 over
  both lists; the lowering routes reads and stores to their own arms; the float-out
  mutant on the `buf-new` `i-prim`; `bbuf-used` at slot index `-1`; `tal-ty=?` unchanged,
  the freeze through three typed exit prims to `nb-id`, the handle rules keyed to a
  constructor-less declaration; 37 accessors rewritten; `spt` in `clb-rdx-rcx` on
  `:1456`'s line; `SlotW` in its own module; the `Unit` read over seven names and a third
  `Judg` arm; the load check at about 150 lines; the `bbuf-` and `hbuf-` names; `eval`
  over `v-i64` slots; Phase 37's M2 needle and Phase 33's M3 anchor moved with the code;
  Phase 61 staged alone; step 0 stops until `E39` and `E258` are built.
- **Refusals:** none. Every target admits Shape E. The O(1) freeze with no copy stands;
  its exit is one identity call per seal, which §2's checker row states.

### Prior art

The design pins the shape: `runSTUArray` and `STUArray` (`HSARRAYST:50`,
`HSARRAYBASE:1500`) through FD-143, and GHC's run-time refusal of a negative size
(`HSARRAYBASE:95-98`). The code raised two forks the design did not meet. A store kept from
dead-code removal by being its own IR form is how GHC marks `writeArray#`, a primop flagged
with side effects in `primops.txt.pp`; that file is not pinned here. A runtime routine linked
only when the object names it is how a static linker pulls an archive member; no system's
documentation of that is pinned either. Queried over `records/findings.md`:
`has_side_effects`, `primop`, `archive member`, `static link`, `lazy link`, no hit. Owed
research, neither blocking: GHC's primop side-effect flag, and archive-member extraction in
one published linker. The freeze's exit has its precedent in the tree: one word at two
types is an identity prim to `nb-id` (`erase.chiral:119-124`), and `runSTUArray` puts its
retype at the same seam, `runST (st >>= unsafeFreezeSTUArray)` (`HSARRAYST:50`, FD-143,
`records/findings.md:4652`).

## 3. Change plan (ordered, commit-sized)

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]] (`docs/definitions/working-discipline.md:15-69`): build-new,
> test, promote, generations from the same blob until two consecutive agree, a
> non-empty check before every `cmp`, a stop at `C4`. A comment-only edit counts.
> The compiler's own source names no buffer operation and its image gets no `buf-lib`,
> so step 1 should converge at `C1 == C2`. Emission is touched, so a `C2 == C3` ⚑ *2026-11-07: lapses at `E84`'s step 4, when the compiler's readers route through `bytes-concat`.*
> agreement is reported with sizes and the first differing byte.

### Step 0: the precondition and the baseline
- **Check:** `E39` is built: `docs/elements/ledger.md:116` reads `built`, Phase 58 green.
  `E258` is built: `docs/elements/ledger.md:511` reads `built`, Phase 60 green, and
  Phase 24 at 43 and 44, `E39`'s three `Judg` arms and `E258`'s two (⚑ *read 41 and 42
  for `E39` beside 43 and 44, which cannot hold at once*), and `lib/lowering/upper/seal-erase.chiral`,
  `lib/memory/seal.chiral` and `load-extern-seal` in `lib/module/loader.chiral` exist.
  Save the `gate-check` baseline at that commit.
- **If either is not built:** stop and report, with nothing written. Without `E39` step 4
  no operation's type can be written, since `(0 s Region)` and `(row (st s))` do not
  parse. Without `E258` there is no pass to add the arms to and no way out of a block.
  On 2026-11-06 neither is built, so this step stops today.
- **Rerun on that binary**, each a single `check` of a scratch root under the scratchpad:
  the 23 declarations of step 1 over the five carriers, loading; design probe R5 and R6
  with `(0 s Region)`; and a `=>` def at `(row)` calling `buf-put` inside a `seal-arr`
  block, refused `effectful application outside the ambient row`. A declaration that
  does not load is a code-forces refusal against design §4: stop and report it.
- **Size:** 0 lines.

### Step 1: the carriers, the slot face, the routines, the seal arms, the load check and Phase 61, one promotion
- **Why one commit:** the names without the load check are L1's hole, a lie that
  compiles and segfaults (design §7 `:415`); the slot face without the names is
  unreachable; the seal arms are the only way a buffer leaves a block; the gate is the
  evidence for all of it. `E39` and `E258` land their judges in the promotion they check.
- **Targets and change:**
  - `lib/memory/buf.chiral`, new, about 110 lines, importing `prelude/prelude`. The five
    carriers, each with no constructor: `(data Buf ((s Region) (A (type 0)) (n I64)))`,
    `(data Bbuf ((s Region) (n I64)))`, `(data Hbuf ((s Region) (n I64)))`,
    `(data Arr ((A (type 0)) (n I64)))`, `(data Harr ((n I64)))`. With `R` for
    `(row (st s)) (0 s Region)`, `L` for `(refine I64 (>= 0) (< 576460752303423488))` and
    `Ix` for `(refine I64 (>= 0) (< n))`, the 23 externs:

    | carrier | declarations |
    |---|---|
    | `Buf` | `buf-new (=> R (0 A (type 0)) (w n L) A (Buf s A n))`; `buf-put (=> R (0 A (type 0)) (0 n I64) (Buf s A n) Ix A Unit)`; `buf-get (=> R (0 A (type 0)) (0 n I64) (Buf s A n) Ix A)`; `buf-grow (=> R (0 A (type 0)) (0 n I64) (w m (refine I64 (>= n) (< 576460752303423488))) (Buf s A n) A (Buf s A m))`; `buf-snapshot (=> R (0 A (type 0)) (0 n I64) (Buf s A n) (Arr A n))`; `buf-from-arr (=> R (0 A (type 0)) (w n I64) (Arr A n) (Buf s A n))`; `arr-get (-> (0 A (type 0)) (0 n I64) (Arr A n) Ix A)` |
    | `Hbuf` | `hbuf-new`, `hbuf-put`, `hbuf-get`, `hbuf-grow`, `hbuf-snapshot` to `(Harr n)`, `hbuf-from-arr` from `(Harr n)`, each its `Buf` row with `(0 A (type 0))` gone and `A` read `I64`; `harr-get (-> (0 n I64) (Harr n) Ix I64)` |
    | `Bbuf` | `bbuf-new`, `bbuf-put`, `bbuf-get`, `bbuf-grow`, `bbuf-snapshot` to `Bytes`, the same way; `bbuf-used (=> R (0 n I64) (Bbuf s n) (refine I64 (>= 0) (<= n)) Unit)` |
    | the seal arms | `seal-arr (=> (row e) (0 A (type 0)) (0 n I64) (0 e Row) (1 k (=> (row (st s) e) (0 s Region) Unit (Buf s A n))) (Arr A n))`; `seal-bytes (=> (row e) (0 n I64) (0 e Row) (1 k (=> (row (st s) e) (0 s Region) Unit (Bbuf s n))) Bytes)`; `seal-harr`, the same with `(Hbuf s n)` and `(Harr n)` |

    Three defs: `sx8` and `sx16` at `(-> I64 I64)`, `(- (bxor x 128) 128)` and
    `(- (bxor x 32768) 32768)` (W3); `bbuf-from-bytes (=> R (w n L) Bytes (Bbuf s n))`,
    `bbuf-new` at fill 0, then a loop writing byte `i` from `bget` while `i < n` and
    `i < (blen b)`, so it copies the shorter of the two lengths. A header names the load
    check, the seal arms and Phase 61.
  - `lib/lowering/mach/slot-width.chiral`, new, about 6 lines: `(data SlotW () (sw16) (sw64))`.
  - `lib/lowering/tal/ssa.chiral`: `(i-sget (dst I64) (w SlotW) (ptr I64) (idx I64) (ty TalTy))`
    and `(i-sput (w SlotW) (ptr I64) (idx I64) (val I64))`, and the import. 3 lines.
  - `lib/lowering/tal/ir.chiral`: `(ti-sget (dst I64) (w SlotW) (ptr I64) (idx I64))`,
    `(ti-sput (w SlotW) (ptr I64) (idx I64) (val I64))`, the import. 3 lines.
  - `lib/typing/erased-nf.chiral`: `n-sget`, `n-sput`, the same fields, the import. 3 lines.
  - `lib/lowering/upper/lower.chiral`, about 30 lines: `mk-call` (`:220`) becomes
    `mk-calls`, returning `(List Instr)`, and `emit-call` (`:285-290`) appends the list. By
    name: `buf-get` and `arr-get` give `(i-sget d (sw64) p i ret)`; `hbuf-get` and
    `harr-get` `(i-sget d (sw16) p i ret)`; `bbuf-get` `(i-bget d p i)`; `buf-put`,
    `hbuf-put` and `bbuf-put` give `i-sput (sw64)`, `i-sput (sw16)` or `i-bput`, then
    `(i-con d "Unit" "unit" nil (tt-data "Unit" nil))`; `bbuf-used` gives `(i-const t (tt-i64) -1)`,
    `(i-sput (sw64) p t v)` and the `Unit`, with `t` a fresh register. Every other prim
    stays one `i-prim`.
  - `lib/lowering/tal/check.chiral`, about 25 lines, `tal-ty=?` (`:68-78`) untouched.
    `ck-instr` arms: `i-sget` with the index at `tt-i64` and `dst` at `ty`, `i-sput` with
    the index at `tt-i64` and the value at `tt-word`, or `tt-i64` at `sw16`. The handle
    checks by `tal-ty=?` against `(tt-data "Buf" nil)` or `(tt-data "Arr" nil)` at
    `sw64`, `Hbuf` or `Harr` at `sw16`, and at an `sw64` store also `Bbuf`, its length
    word; a name counts only where `tck-find-data` gives it no constructor. An erased
    `tt-word` handle passes, as at every other arm (`:70`). `i-bget` and `i-bput` take
    a `(tt-data "Bbuf" …)` handle beside `tt-bytes` under the same constructor-less
    read, through one helper. A program's own `Buf` with a constructor is refused at
    every slot arm, and a `Buf` register still never meets an `Arr` seat.
  - `lib/lowering/tal/eval.chiral`, about 27 lines: the two arms over `v-i64`, reading or
    writing 8 or 2 little-endian bytes at `8i` or `2i` of the cell's `Bytes`; `e-err`
    on a `v-cell` value or a negative index. `eval-prim` (`:88-99`) answers each exit's
    one value. The header's omission line names them.
  - `lib/lowering/tal/erase.chiral`: `erase-instr` arms `i-sget` to `n-sget`, `i-sput` to
    `n-sput`; `prim2lib-table` (`:112-143`) gains a row per routine below and a row per
    exit to `nb-id`, as `str->bytes` has (`:119`). About 19 lines.
  - `lib/lowering/compile-back.chiral`: `prim-table` (`:62-64`) gains the three exits,
    `"seal-arr exit"` at `(talsig (cons (tt-data "Buf" nil) nil) (tt-data "Arr" nil))`,
    `"seal-harr exit"` `Hbuf` to `Harr`, `"seal-bytes exit"` `Bbuf` to `tt-bytes`. About
    4 lines.
  - `lib/lowering/tal/reify.chiral`: two arms. 2 lines.
  - `lib/lowering/upper/optimize.chiral`: arms in `fold-instr` (`:96`), `uses-instr`
    (`:144`) and `rmap-instr` (`:200`); `droppable?` (`:167`) keeps its default, so
    neither arm is dropped. 6 lines.
  - `lib/lowering/mach/mach.chiral`: fields `sgt (-> SlotW I64 I64 I64 (List Asm))` and
    `spt (-> SlotW I64 I64 I64 (List Asm))` after `gbnw`, the import, `mach-sgt` and
    `mach-spt`, and the 37 accessor patterns given the two names. About 45 lines changed.
  - `lib/lowering/mach/emit-core.chiral`: `cenv-step` (`:46`) and `res-def-kill` (`:111`)
    arms, `ti-sget` deleting or killing `dst`, `ti-sput` neither; `emit-instr`
    (`:146-176`) arms keyed `"sgt"` and `"spt"`. 6 lines.
  - `lib/lowering/x64/mach.chiral`, about 30 lines: four encodings from W4,
    `48 8B 44 C8 08`, `48 0F B7 44 48 08`, `48 89 54 C8 08`, `66 89 54 48 08`, in
    `x-movzx-byte`'s form (`:631-633`); `x-sgt` and `x-spt` on `x-bgt` and `x-bpt`
    (`:703-717`), each a case on the width; `"spt"` in `clb-rdx-rcx` on `:1456`'s line,
    `:1455` left as it reads (Phase 32's M3, §2); two instance entries after `x-gbnw`
    (`:1766`).
  - `lib/lowering/listing/mach.chiral`: two entries rendering `r<d> = slot16 r<p>[r<i>]`,
    `slot64`, and the store the same way. About 6 lines.
  - `lib/lowering/tal/bytes.chiral`, about 120 lines: `buf-lib (List TIFn)`, separate from
    `native-lib`. Per carrier a new, a grow, a snapshot and, on `Buf` and `Hbuf`, a
    from-array routine: allocate through `ti-bnew` at `8n`, `2n` or `n` bytes, fill or copy
    by a `ti-sget`/`ti-sput` loop at the carrier's width (`Bbuf` by `nb-copy`), and on grow
    fill slots `n` to `m`. A routine whose `n` is erased reads it from the cell's length
    word by `ti-blen` and a shift; `Bbuf`'s length word is its used length. `buf-lib` calls
    `native-lib` routines and holds no `ti-sys`.
  - `lib/lowering/compile-emit.chiral`, about 20 lines: `emit-elf-m` (`:349`) builds
    `native-lib ++ link-lib ++ obj`, then `buf-lib` when `obj` holds a `ti-call` naming one
    of its routines, by a walk in `plib-code`'s form (`:317-332`); `pure-lib-offender`
    (`:350`) reads `native-lib ++ buf-lib`.
  - `lib/lowering/upper/seal-erase.chiral` (`E258`'s): `sle-rw`'s match gains
    `seal-bytes` and `seal-harr` at four nodes and `seal-arr` at five, each answering
    `(t-app (t-prim "<arm> exit") (sle-sub 0 b))`. About 15 lines.
  - `lib/typing/erased-nf.chiral`'s header (`:15-17`) names `SlotW` beside prelude. 1 line.
  - `lib/module/loader.chiral`, about 150 lines: `buf-fixed-ty (-> Str (Maybe Term))`, the
    23 literals in `E258`'s `seal-fixed-ty` form, built from shared helpers for the region
    binder and `(st s)` entry, `L`, the grow bound and `Ix`; `buf-carriers-empty? (-> Sig Bool)`,
    `sig-data` of each of the five names giving `(data-decl dn ps nil)`. `load-extern`'s
    `v-type` arm, which `E258` points at `load-extern-seal`, reaches `load-extern-buf`
    for a name `buf-fixed-ty` answers. It refuses `(jg-buf-type)` unless `conv 0`
    agrees, `(jg-buf-ctor)` unless the carriers are empty, and, for `buf-put`, `hbuf-put`,
    `bbuf-put`, `bbuf-used`, `seal-arr`, `seal-bytes` and `seal-harr`, `(jg-buf-unit)`
    unless `seal-unit-ok?`; then
    `load-extern-honest`. `:467-474` keep their text.
  - `lib/typing/diag.chiral`: `(jg-buf-type) (jg-buf-ctor) (jg-buf-unit)` on a line above
    the last `Judg` line, and three `dg-judg-msg` lines: *"a buffer operation must be
    declared at its fixed type: "*, *"a buffer operation's carriers must have no
    constructor: "*, *"a buffer operation's Unit must be one constructor unit with no field: "*,
    each plus the name. 4 lines.
  - `tools/test/arity.sh`: `Judg` at 46 (`:548`) and M7's 47, each text naming the three
    arms. 2 lines.
  - `tools/test/extern-honesty.sh:225`: M2's needle reads `:350`'s new call, its
    replacement and red set unchanged. `tools/test/span-over.sh:589`: M3's anchor reads
    `prim2lib-table`'s closing line at its new count, 25 plus one per row added, and
    rewrites it to one fewer. 2 lines.
  - Phase 61. `prog/gate-region-buffer.chiral`, new, the judge, about 450 lines, entry
    `gate-region-buffer-main`, on `prog/gate-effect-row.chiral`'s input lines.
    `tools/test/region-buffer.sh`, new, the front end, about 170 lines with the mutants,
    after `tools/test/effect-row.sh` with `closure-dispatch.sh`'s `edit` and `mutant`; it
    builds and judges nothing itself. `prog/e259-region-buffer.prog`, new, about 110
    lines, on `prog/e256-closure-dispatch.prog`: it runs `front-load`, lowers, emits
    through the listing instance, and prints the access lines per function, the
    clobber entries of `"sgt"` and `"spt"`, and `ck-fn`'s verdict over each TFn, as
    `prog/optimizer-census.prog` imports the checker. About 70 roots under
    `tools/test/samples/e259/`, about 560 lines, 23 of them the lying declarations.
  - `tools/test/run-tests.sh`: one line after the last `run_phase` line,
    `run_phase 61 "the region-indexed buffer (E259)"   region-buffer.sh`, added to the
    working file and staged alone by `E258`'s index-only method (its SPEC §3 step 1); an
    index-only line leaves the working file reading the line deleted. `git show HEAD:tools/test/run-tests.sh`
    to a scratch file, the one line added there,
    `git update-index --cacheinfo 100755,"$(git hash-object -w <scratch>)",tools/test/run-tests.sh`,
    `git diff --cached tools/test/run-tests.sh` showing that line alone, and
    `git commit -i` over the step's other paths, `run-tests.sh` not among them.
    `git diff --cached --name-only` lists this commit's files alone first.
  - `registration.sh --record`, if the new judge and front end move its census.
- **Byte census:** `E39`'s (`docs/elements/specs/E39-effect-row-SPEC.md:132-137`). Every
  root agrees, since no root names a buffer operation (a grep for each of the 23 names
  over `tools/test/samples`, `prog` and `lib` finds none at `bf160964`) and no image
  without one gets `buf-lib`. A root that moves is a defect of this step.
- **Size:** L. About 640 lines of compiler source in 22 files (`loader` 150, `bytes` 120,
  `buf` 110, `mach` 45, `lower` 30, `x64` 30, `eval` 27, `check` 25, `compile-emit` 20,
  `erase` 19, `seal-erase` 15, `compile-back` 4, nine more at 1 to 6), 2 in `arity.sh`,
  2 in `extern-honesty.sh` and `span-over.sh`, about 750 of gate across the judge, the
  front end and the probe, 1 in `run-tests.sh`, and about 72 roots. Promotion. Commit 1.
  One commit holds: every part without the others is L1's hole or unreachable, as above.

### Step 2: the benchmark subjects
- **Target:** `tools/bench/neuron-loop.sh` (`:52-126`): subjects `brmw`, `hrmw` and
  `bbrmw`, the `rmw` update on `Buf`, `Hbuf` and `Bbuf`, each inside one `seal` block with
  `e` at `top` so `heap-allocated` and `put` are callable, printing bytes and checksum;
  `brmw` joins the `alloc` and `time` modes beside `gcc rmw`. Then
  `docs/benchmarks/neuron-loop-allocation.md` §6 (`:198-210`) records the run: bytes per
  update on each, the `brmw` to `gcc rmw` ratio, host and date, and the listing's one
  access per read at each width, from the gate's probe.
- **Size:** S. About 45 lines of shell, 8 of doc. Not compiler source. Commit 2.

### Step 3: the tree reads the change
- **Target:** `docs/elements/ledger.md:512` to `built` with Phase 61 named;
  `docs/definitions/status-ledger.md`, `E259`'s rung; the roster row
  `memory-discipline/M8` (`docs/arcs/memory-discipline-arc.md:107`) to `built`;
  `docs/banks/memory.md` through a `doc-audit`, not here.
- **Size:** S, docs only. Commit 3.

**Totals:** three commits, one promotion. Against design §8.4's 20 files and 1,020 lines:
`lower`, `compile-emit`, `compile-back`, `slot-width`, `arity.sh`, `extern-honesty.sh` and
`span-over.sh` are the code's additions, the load check is six times its estimate for 23
literals, and the gate grows by the rows and the five mutants the code forced.

## 4. Conformance gate

- **Baseline:** the step 0 `gate-check` baseline, Phases 58 and 60 green.
  `tools/test/region-buffer.sh`, `prog/gate-region-buffer.chiral` and
  `lib/memory/buf.chiral` absent.
- **Expected:** Phase 61 green on one line, every row `ok`, every mutant's red set as
  pinned. Phases 24, 25, 32, 33, 36, 37, 56, 57, 58 and 60 green, Phase 24 at 46 and 47,
  Phase 25's `E185_BASE_REV` pin unmoved by this step, Phase 37's M2 and Phase 33's M3
  built and convicting as before, the
  registration witness green, every other phase as the baseline, the census as step 1
  states it.
- **Named phase:** 61, `run_phase 61 "the region-indexed buffer (E259)"   region-buffer.sh`.
- **Form:** each verdict is a row of `prog/gate-region-buffer.chiral`, built by
  `judge_build` with the promoted binary and run as `region-buffer.sh`'s last command.
  The front end passes each root's blob, the probe's blob and each mutant compiler as
  lines. The judge compiles each root with the compiler under test (`CHIRALITY_COMPILE`
  when set), runs each ELF through `gj-run`, and reads the exit, stdout and refusal
  text. Allocation rows read `heap-allocated` (`lib/ports/process.port:36`) inside the
  block at 1,000,000 and 10,000,000 updates. A row whose verdict quotes no text pins the
  text its first run measures, and any other text is red.

**Refused, by the kernel or the load check:**

| row | form | verdict |
|---|---|---|
| B1 to B3 | an index `n` on each carrier's get at a literal length `n` | `cannot prove refinement` |
| B4 | `buf-new` at length `-1`; at a variable length with only the upper guard | `cannot prove refinement`, both (R4, R6) |
| B5 | `buf-grow` from 4096 to a `k` guarded only `(<i k 0)` false | `cannot prove refinement` (R6) |
| B6 | `bbuf-used` at `n + 1` | `cannot prove refinement` (U1) |
| B7 | a `=>` def at `(row)` calling `buf-put`, inside a `seal-arr` block | `effectful application outside the ambient row` |
| B8 | the handle returned through `seal` at `A := (Buf s I64 4)` | `unknown name s` (S2) |
| L1 to L23 | each name declared at a wrong type with no import of `memory/buf`, the carriers declared beside it, and called | `jg-buf-type` text |
| C | `buf-get` at its fixed type over a `(data Buf ((s Region) (A (type 0)) (n I64)) (forge (x I64)))` | `jg-buf-ctor` text |
| U | no prelude, `(data Unit () (unit (x I64)))`, `buf-put` at its fixed type | `jg-buf-unit` text |
| U2 | the same `Unit`, `seal-arr` at its fixed type | `jg-buf-unit` text |
| T3, T5, T7, T8 | design §7 `:403-408`, over the real carriers | each its design text |

**Compiled and run:**

| row | form | verdict |
|---|---|---|
| R-arr | `seal-arr` over a block writing `10i + 1` at each of 8 slots, read back by `arr-get` | the sum, 288, printed. ⚑ *Read as the exit; an exit status keeps 8 bits, so 288 reads 32* |
| R-harr | `seal-harr` writing 40000 and 65535, read by `harr-get`, then through `sx16` | 40000, 65535 and -1, printed |
| R-bytes | `seal-bytes` on a 16-slot `Bbuf` with 5 bytes written and `bbuf-used` at 5; `blen` and each `bget` | 5, then the five bytes |
| G | `buf-grow` from 4 to 64 after 4 writes, then 60 more writes, frozen | the 64 values, printed in order |
| SN | `buf-snapshot` taken, a later `buf-put` on the live buffer, both read | the snapshot holds the old value |
| K | a block that binds its handle, writes through it in a loop, and returns the same binder as its result; the caller reads through `arr-get` | the values the loop wrote |
| FO1, FO2 | a function that runs one seal, called twice; one body with two seals of equal constant length and fill, each writing a distinct value, both frozen arrays read after the second seal returns | each answers its own value. Read inside its own block, an aliased pair still answers right |
| T1, T2, T4, T6, T9 | design §7 `:401-409` over the real carriers | each its design result; T9's two ELFs byte-identical |
| W1 to W3 | a store loop at `n = 16` and at `n = 1,048,576`; the `rmw` loop on `Buf`, `Hbuf`, `Bbuf` | heap delta 0 B at both update counts, each |
| Q | a root with no buffer operation | its ELF's sha256 equal to the one the first green run records |

**Read by the probe:**

| row | form | verdict |
|---|---|---|
| A1 to A3 | the `rmw` loop function, listed | one `slot64`, one `slot16`, one byte load, each once per read; W1's two lengths list identically |
| CL | `x64-clobbers "spt"`, `x64-clobbers "sgt"` | argument registers 2 and 3; 3 alone |
| TC | `ck-fn` over every TFn of R-arr, R-harr and R-bytes, with the `CEnv`'s `fns` holding every TFn the lowering emitted, outlined ones included, as `ck-prog` builds them (`check.chiral:293-298`) | no refusal. The census's `call: unknown tal function` refusals are a `CEnv` built without the outlined blocks (`compile-back.chiral:233-243`), and this row's `CEnv` excludes that cause |

**The mutants.** Each is a literal patch to a scratch `lib/`, refused unless its needle
occurs once and the file changed (`tools/test/zero-contract.sh:51-60`). Each mutant
compiler is built from `prog/compiler.prog`, checked to differ from the base binary, and
run over every row and the probe. The first green run records each full red set; a set
that differs from the prediction is reported with each row's cause before it is pinned.
A mutant whose red set is empty fails the phase.

| mutant | patch | predicted red set |
|---|---|---|
| MB1, the type comparison | `load-extern-buf`'s `conv` test answers true | L1 to L23 load, each red |
| MB2, the emptiness read | `buf-carriers-empty?` answers true | C |
| MB3, the `Unit` read | the `jg-buf-unit` test answers true | U, U2 |
| MB4, the half store | `x-spt`'s `sw16` arm emits `x-store-byte` | R-harr |
| MB5, the word scale | the word load's SIB byte at scale 4, `C8` to `88` | R-arr, G, SN, K, FO1, FO2, T9's checksum |
| MB6, the snapshot | `buf-snapshot`'s routine returns its argument | SN |
| MB7, the grow copy | the grow routine copies no slot | G |
| MB8, the length store | `bbuf-used` lowers to its `Unit` alone | R-bytes |
| MB9, the seal arm | `sle-rw`'s `seal-arr` test answers false | every `seal-arr` row, `extern does not lower: lambda stays upper` |
| MB10, float-out | one patch at `fold`'s definition (`optimize.chiral:140`) prepends a helper that, per block, drops a second `i-prim` `buf-new` whose two sources are `i-const` registers equal to an earlier one's and maps its `dst` onto the earlier register through `rmap-instrs` (`:210-211`). `fold-instr` returns instructions and `Instr` holds no move, so the alias needs the remap | FO2 |
| MB11, the clobber entry | `"spt"` out of `clb-rdx-rcx` | CL |
| MB12, the conditional link | `buf-lib` appended to every image | Q |
| MB13, the exit | `sle-rw`'s `seal-arr` arm answers `(sle-sub 0 b)` with no exit | TC, every run row green: the checker refuses a `Buf` at an `Arr` seat |
| MB14, the byte handle | the `Bbuf` admission at `i-bget` and `i-bput` answers false | TC |

MB1 to MB9 are §8.4's nine, MB10 re-aimed by §2. MB3 and MB11 to MB14 test what the code
forced. MB5's prediction drops §8.4's listing row: the patch is to the x64 encoding, and
the listing instance renders the width alone. The kernel's refusals at B1 to B8 and T3 to
T8 are opened by `E39`'s mutants and Phase 30's, and this gate does not run them again.

- **Done when:** Phase 61 is green with MB1 to MB14 pinned, Phase 24 reads 46 and 47,
  Phases 58 and 60 are green with no root moved, the registration witness is green, the
  suite matches the step 0 baseline elsewhere, and the fixpoint agreed.

## 5. Residue and links

- **Deliberately unbuilt:** reclaiming a buffer, `memory-discipline/M2` and `M3`; a
  boxed value stored in a buffer that outlives its region, `M2` (design §5 question 8);
  a narrow table of proven indices, `unit-lane/N19`; a 32-bit slot, the day a consumer
  names one (§7 G1); a handle reached from two threads, `concurrency/CC1` and `CC4`;
  `A := (Bits 32)` at a generic `Buf`, `E247`'s build; the declared type of the other
  compiler-known names, `bget`, `blen`, `str-len`, the `prim2lib` names and the
  crossings, `enforcement/N70` (`docs/arcs/enforcement-arc.md:624`, PRB-123), opened
  2026-11-06 after the design named it unrostered. When `N70` builds its one table, this
  element's 23 literals and `E258`'s move into it, and its totality meets the three
  exits as lowering keys no source can declare (`docs/arcs/parts/enforcement-N70.md`
  §5 row 6 was written before this SPEC); `eval` over boxed slots and the length
  word, a reference-interpreter row the orchestrator opens if a consumer needs it.
- **Owed outside this SPEC:** `docs/arcs/parts/memory-discipline-M9.md:317` and `:396`
  name two seal arms where this element has three (design §8.6); the research named
  under §2's prior art; a `doc-audit` of [[banks/memory]] after the build.
- **Follow-on:** the consumer rows, each its own: `memory-discipline/M4` (`E84`),
  text-tools P2, P3 and P5, `lowering-and-emit/LE25` through a `revisit`, and
  `unit-lane/N22`.
- **Related:** [[arcs/parts/memory-discipline-M8]], [[arcs/parts/memory-discipline-M9]],
  [[arcs/memory-discipline-arc]], [[benchmarks/neuron-loop-allocation]],
  `docs/elements/specs/E258-sandboxed-seal-SPEC.md`,
  `docs/elements/specs/E39-effect-row-SPEC.md`, `E204`, `E245`, `E247`, `E250`,
  [[records/author-calls]] `:546`, `:745`, `:747`, [[records/findings]] FD-62, FD-143,
  [[decisions/decision-erased-word-level]], [[working-discipline]].
