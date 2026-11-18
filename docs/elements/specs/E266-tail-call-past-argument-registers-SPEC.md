---
element: E266
slug: tail-call-past-argument-registers
title: **A tail call past the argument registers stays a jump**
design: arcs/parts/emitted-speed-X13.md
status: audited
updated: 2026-11-18
---

# E266 SPEC: **A tail call past the argument registers stays a jump**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/emitted-speed-X13.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Code read at `HEAD` `6fdc5663` with `git show HEAD:`; the working tree holds `E257`
step 2's build in progress. `E263` (audited SPEC
`docs/elements/specs/E263-n-ary-return-call-hands-SPEC.md`) lands before this element and
moves several of the lines cited below. Every step re-reads its targets after `E263` is
built, and a cited line that moved is re-pinned in the commit, not re-decided. The SPEC
audit re-read every `lib/` and `prog/` citation at `91879372`, where both are unchanged
from `6fdc5663`. ⚑ Every citation below re-taken 2026-11-18 at `b12fe234`, in a worktree of HEAD where none of the cited files carries an edit, after `E263`, `E272` and `E261` moved `emit-core.chiral`, `mach.chiral`, `x64/mach.chiral`, `listing/mach.chiral`, `compile-emit.chiral` and `ir.chiral`, and `E265` and `E261` moved Phase 25's and Phase 61's pins; a moved line is re-pinned in place and a changed claim carries its own ⚑. Step 0, at this file's end, re-takes them on the build's base.

**Order.** After `E263`. Serial with every element that edits `Mach`
(`lib/lowering/mach/mach.chiral`), `emit-core.chiral`, `x64/mach.chiral` or
`compile-emit.chiral`, one at a time and in either order, never beside: at this audit
`E82` (all of the first three), `E261` and `E262` (`compile-emit.chiral`). Before `E264`,
which drops its guard on this element. `E265` shares no source file with this element and
goes in either order, one build at a time. Both move every image, so both owe the three
image pins (§2, the entry stub): `corpus.tsv`'s `elf-sha256` column and Phase 61's `Q` are
recomputed from the compiler under test and Phase 25's base revision names the promoting
commit, so whichever lands second re-records and re-pins over the first from its own
candidate and commit, with nothing to merge, as `E273` step 2 (`4d82c946`) did for all
three. Between this element's step 2 and step 3 Phase 25 is red at R6, so `E265` starts
after step 3 lands; this element does not start while `E265` sits between its step 1 and
its step 2, the commit that moves the base revision. ⚑ This paragraph read `E263`, `E261` and `E265` as pending until 2026-11-18. All three are built (`4b05b72b`; `ac52688e`; `c3c88e3b` with `03b22f6a`), so the `E265` conditions here and in steps 2 and 3 are discharged, and of the elements named only `E82` and `E262` stay serial with this one, with `E264` after it. The builds ahead of it in the queue and the re-reads they owe are step 0's.

## 1. Deliverable

- **After this runs:** a tail call with more than six arguments, or with results past the
  seven result registers, compiles to stores into the function's own incoming area and a
  `jmp`, so a loop or a cycle that carries seven or more values runs in constant stack
  under 8 MB. Every call reserves the callee's tail area, the entry stub reserves the
  entry's, and emit refuses by name when a routine the x64 conformer calls by itself has a
  positive area.
- **Chosen shape:** Shape B, the area as a least fixpoint over the image's tail-call
  edges, with caller-pops kept (design §5, `docs/arcs/parts/emitted-speed-X13.md:343-357`).
  `need(f)` is the larger of `max 0 (nparams - 6)` and `max 0 (nres - 7)`, with `nres`
  from `E263`'s `image-arities`; `area(f)` is the largest `need` over every function `f`
  reaches by tail calls, `f` included. A call reserves `frame(z)` with `z` the larger of
  its own stack argument words, its own stack result words and `area(callee)`.
- **Non-goals:** the per-target register budget (design question 9); `E264`'s guard,
  which `E264` drops on this element; a callee-pops variant of any kind; a second calling
  convention; an exported entry other than the stub. Each is homed in §5.

## 2. What the code forces

### Prior art for the forks this SPEC takes

The design's fork, the whole-image area against callee-pops and against an own-stack
layout, is pinned by `FD-153` (`records/findings.md:5119`) and `FD-157` (`:5205`): LLVM's
`tailcc` pops the whole area in the callee and moves the return address at a growing site;
GHC, MLton and Chez size the area per procedure on a stack they lay out with the return
point old; none computes a whole-image area. This SPEC takes three smaller forks, each
internal to the tree's emitter: which `Mach` piece carries the tail store, the fixpoint's
algorithm, and where the self-call refusal lives. The algorithm is the max over the
reverse-reachable set of each source, a monotone problem on a finite lattice whose
single-pass solution follows from the closed form the design states
(`emitted-speed-X13.md:261-267`). No outside source bears on the other two, and no query
was run for them.

### The targets

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| tail predicate, `lib/lowering/mach/emit-core.chiral` | `tail-call-of :428-440` with the budget at `:435` | `tail-call-of` `:454-475`, the budget `(<=i (length I64 args) 6)` at `:461` and again at `:470` on the `ti-retn` arm, whose pointwise match `regs-eq?` (`:448-452`, no other reader) is read at `:469`; its comment `:433-447`; the tail arm in `emit-code` `:481-488`. ⚑ This read the `ti-retn` arm as owed until 2026-11-18. `E263` built it (`4b05b72b`), and Phase 65's mutant MN8 edits its text `(case (regs-eq? dsts srcs)` in `emit-core.chiral` (`tools/test/n-ary-return.sh:129`) | constrains: the fixpoint must read the same pairs the emitter jumps on, so the budget-free pair match moves into the new module, `regs-eq?` with it, and `emit-core` imports it. One predicate, two readers. MN8's file and needle move with the match (step 2) |
| the tail-site store | a new Mach piece writing a stack argument into the incoming area | `lda` (`lib/lowering/mach/mach.chiral:35`) halts past position 5 on x64 (`lib/lowering/x64/mach.chiral:1881-1883`). Its one caller is `emit-args-res` (`emit-core.chiral:194-204`), whose one caller is the tail arm (`:488`): no other site in `lib/` or `prog/` reads `mach-lda` | constrains: `lda`'s past-5 arm becomes the store, `mov rax, [rbp+slot]; mov [rbp + stk-arg-disp ap], rax`, through `x-load-rax` (`:87`) and `x-store-rax-rbp` (`:106`, built by `E263`). No `Mach` field is added for it. The record is still edited: `cal`'s field type changes (row below), so this element is serial with `E82`, which adds two fields to the same record, as the header's order states |
| the listing's `lda` | a store line past five | `lda` `lib/lowering/listing/mach.chiral:65` prints one `arg` line for any position | agrees: unchanged |
| `cal`'s reservation | `cal` takes the reservation | `cal (-> (List I64) Str (List I64) (List Asm))` at `mach.chiral:39`; `emit-instr`'s call arms (`emit-core.chiral:184-188`, `ti-call` handing `(cons dst nil)` and `ti-calln` its `dsts`) pass no callee size. ⚑ This read `(-> I64 Str …)` with `E263`'s list owed until 2026-11-18 | constrains: `cal` takes the zone words first, `(-> I64 (List I64) Str (List I64) (List Asm))`, and the area map is threaded from `emit-program` (`:573`) through `emit-fn` (`:560`), `emit-code` (`:216`, `:477`), `emit-branches` (`:220`), `emit-jtb-bodies` (`:369`), `emit-fused-branches` (`:411`) to `emit-instr` (`:159`). `emit-with`, `emit-with-peep` and `emit-with-param` (`:592`, `:600`, `:606`) compute it from `fns`, so their signatures and `lib/lowering/x64/emit.chiral:8-15` stay. One caller outside `emit-core` calls a re-signed function: `prog/e259-region-buffer.prog:62`, Phase 61's generator, calls `emit-fn listing alloc-growing f 0 false`, so it takes the new argument in the same commit |
| x64 call, `lib/lowering/x64/mach.chiral` | `x-cal :1648-1674`, reservation `frame (- n 6)` at `:1662` | `x-cal` (`:1792-1806`) dispatches: one result to `x-cal1` (`:1683-1709`), six or fewer arguments with no reservation, past six `frame (- n 6)` (`:1697`) with `x-sub-rsp` `:1625` and `x-add-rsp` `:1629`; two or more to `x-caln` (`:1758-1788`), which reserves `frame z` for `z = max (n-6) (k-7)` (`:1770`); no result, an arm erasure and the arity judge refuse first (`:1798`). ⚑ This read one `x-cal` at `:1668-1694` with `x-caln` owed until 2026-11-18; `E263` split it | constrains: `x-cal1` and `x-caln` reserve `frame z` when `z > 0` and keep today's bytes when `z = 0`, and `x-cal` hands `z` to both. A six-or-fewer call into a positive area gains `sub rsp, imm32` and `add rsp, imm32`, 14 B. `x-caln`'s own `max` is replaced by `z`, which emit-core computes with the same two terms. Phase 65's MN2 needle is `x-caln`'s `(append Asm stores (wrap (x-add-rsp s)))` (`tools/test/n-ary-return.sh:123`), so that text stays |
| x64 tail jump | `tca` takes only the name | `x-tca` `:1082-1088`, `mov rsp, rbp; pop rbp; jmp` | agrees: unchanged |
| the peephole | not named | `x64-peep` `:1348` forwards a store into a following reload (`peep-hit-rcx` and its twin above it); it removes no store | agrees: the stores before `x-tca` survive it |
| residency | rax aliases no argument register (design question 3) | `emit-args-res` loads register arguments by `lda`/`ldr` first, positions in order, so every stack position follows every register position; `ldr` is position-identical (`emit-core.chiral:199-203`) | agrees |
| the conformer's own calls | `e-call`s at `:522`, `:559`, `:697` reserve nothing | `:529` and `:704` call `arena-grow`, a label of `x-fin` (`:550`, the label at `:552`) and no TIFn; `:566`, inside `x-fin` after eight pushes, calls `nb-arena-grow`, a TIFn (`lib/lowering/tal/sys.chiral:176`). Re-read 2026-11-18: `nb-arena-grow` (4 parameters) tail-calls only `nb-arena-commit` (4, `:134`; the sites `:195-196`, `:199-200`), which tail-calls only `nb-arena-fail` (1, `:121`, a leaf), and all three return one word, so its area reads 0 on this base | constrains: the one name to check is `nb-arena-grow`. A list `x64-self-calls`, beside `x-fin`, names it, and emit reads that list |
| where emit refuses | "emit halts by name" | every emit refusal in the tree is an `elf-err` value in `emit-elf-m` (`lib/lowering/compile-emit.chiral:438-474`: `E204` `:443`, `E76` `:446`, H8 `:449`, duplicates `:452`), and `E263`'s arity judge follows `first-dup-go` (`:454-455`) | constrains: the refusal is one more `elf-err` in `emit-elf-m`, after `E263`'s judge and before `emit` (`:457`), with the name and its area in the text, so a gate row reads it as a value |
| the entry stub | `entry-stub-v2 :60-107`, the call at `:106-107` | the stub, 224 B, `xor edi, edi` then `call` with `rel32 = entry-off - 158` (`:106-108`, the offset stated at `:46-47`); `entry-stub-len` `:139`; `assemble-elf` `:144-152` its one caller. After the call the stub moves `eax` to `edi` and calls `exit_group` (`:109-112`), so nothing it pushed is read again. The two arena-failure jumps, `eb 78` at stub offset 45 (`:78`) and `eb 44` at 97 (`:93`), cross the call to the failure tail at 167; read in this audit from `t7v`'s ELF at `e_entry`, and re-read 2026-11-18 from `t7v`'s and `c7`'s under `b86dbacf…`, byte for byte at those offsets | constrains: `sub rsp, imm32` (7 B, `48 81 ec`) is the stub's first instruction, with `imm32 = frame(area(entry))`, present in every stub, so the stub is 231 B, `entry-stub-len` 231 and the call's next instruction at 165. At offset 0 every displacement inside the stub stays: placed before `xor edi, edi` (offset 151) it would put both failure jumps on `mov eax, 231` at the old 167, so an `mmap` failure would `exit_group` with `rdi` 0 and print nothing. No `add rsp` follows. `frame` rounds to 16, so `rsp` stays aligned at the call. No test reads the stub's length (`git grep` over `tools/test`), but every ELF's bytes move, and three gates pin an image. Phase 58's N61 compares each corpus root's ELF `sha256` to `tools/test/samples/e39/corpus.tsv` (`prog/gate-effect-row.chiral:43-45`), and `tools/test/effect-row.sh --record` re-records it in the commit that moves it (`:23-25`). Phase 61's `Q` pins the sha256 of `q_no_buffer`'s ELF under the promoted compiler (`prog/gate-region-buffer.chiral:309`, the want at `:331`; the notes newest first from `:557`, `E261`'s `:557-561`, `E273`'s `:563-567`, `E265`'s `:569-573`). Phase 25's R6 compares the fixture's ELF under the binary at `E185_BASE_REV` with the compiler under test byte for byte (`tools/test/apply-word.sh:147`, `:206-216`), its default naming the commit that holds the last promoted binary to move every image (`:40-45`, `c3c88e3b`; the eighth move's note, `E265`'s, at `:383`; `E261` and `E260` left it, their fixture image unmoved). The other 64-hex pins under `tools/test/` hash scripts, and `prog/` holds no other (`E265`'s SPEC §2, the every-image row) |
| the entry's area at the stub | the stub reserves `frame(area(entry))` | `emit-elf-m` holds `entry` (`:439`) and `image` (`:441`), and `assemble-elf` takes offsets only | constrains: `emit-elf-m` computes `tail-areas image` once for the refusal and the entry, and `assemble-elf` takes the entry's area as one more `I64`. `emit-with` computes the same function again from the same list; both read one definition, so they agree by construction |
| the counts | `need(f)` reads stack result words | `image-arities : (List TIFn) -> (Map Str I64)` (`lib/lowering/tal/ret-arity.chiral:47-48`, exported for this element, `:16`) maps every function of the image, one result counting 1 (`ra-count`, `:40`); seven result registers (`lib/lowering/x64/mach.chiral:1711-1718`). Read from the E263 SPEC (`:120-131`, `:284-299`) until 2026-11-18, now from the built code | agrees. A name absent from the map counts `nres = 1` |
| the walk's coverage | every tail pair in the image | `TCode` is `t-seq`, `ti-ret`, `ti-retn` (`E263`'s, `:49`), `ti-tcase` (`lib/lowering/tal/ir.chiral:46-52`); `TInstr` holds no indirect call (`:21-39`; `ti-calln` names its callee, `:27`) | agrees: the edge walk is exhaustive over `TCode` with no `_`, so the next code form is refused at that one site, and every call in the image is direct |
| the dispatchers | TIFns entering the fixpoint like any function | `u-apply-name` `lib/lowering/upper/closconv.chiral:1351`, `u-arm` `:1426-1442`, `arm-body` `:1063-1069`, unmoved at `b12fe234`; `E322` edits this file first (step 0) | agrees: no code |
| the map | a fixpoint at `emit-program` | `prelude/map` is an AVL map with `m-lookup` and `m-insert` under a supplied comparator (`lib/prelude/map.chiral:86`, `:99`), the one `image-arities` builds on | agrees |

- **Constraints carried into §3:** the pair match and the fixpoint live in a new module
  `lib/lowering/mach/tail-area.chiral` that `emit-core.chiral` and `compile-emit.chiral`
  import; `lda`'s past-5 arm is the store, with no `Mach` field added; `cal` takes the zone
  words; the map is threaded through seven `emit-core` signatures and Phase 61's generator's
  one `emit-fn` call; the stub is 231 B, its reservation first, with the call at 165,
  N61's record re-recorded and Phase 61's `Q` re-pinned in the commit that moves the stub,
  and Phase 25's base revision moved to that commit in the following one; the refusal is an `elf-err` in `emit-elf-m` over
  `x64-self-calls`; the fixpoint is one pass, sources in descending `need` order, each
  flooding the reverse tail edges and stopping at a function already assigned, which is
  exact (a function reached first from the largest source carries that source's `need`,
  the closed form;
  a node where a flood stops was assigned by an earlier, larger source whose own flood
  already covered everything behind it) and visits each function and each edge once
  after the sort by `need`.
- **Refusals:** none. The code admits Shape B.

⚑ *2026-11-08: this SPEC named Phase 58's `corpus.tsv` as the one record the stub moves
and planned no move for Phase 61's `Q` or Phase 25's base revision, so step 2 met both red
with no step. `records/lenses/problems.md` PRB-178 measured the two pins by reading at
`6a955832`; the stub row, step 2, step 3 and §4 now carry them on `E265`'s pattern
(`docs/elements/specs/E265-transparent-one-field-type-single-SPEC.md` §2 every image,
steps 1 and 2).*

## 3. Change plan (ordered, commit-sized)

### Step 1: the area module and its census, the first measurement

- **Target:** new `lib/lowering/mach/tail-area.chiral`; new `prog/tail-area-census.prog`.
- **Change:**
  - `tail-area.chiral`, importing `prelude/prelude`, `prelude/map`, `lowering/tal/ir` and
    `lowering/tal/ret-arity`:
    - `tail-pair : TInstr -> TCode -> Maybe (Pair Str (List I64))`: `(ti-call dst f a)`
      then `(ti-ret dst)`, and `(ti-calln ds f a)` then `(ti-retn ds)` with `ds` equal
      pointwise, with no argument budget.
    - `tail-edges : TCode -> List Str`, exhaustive over `TCode`, `tail-pair` at every
      `t-seq` and the walk into its rest, every branch of `ti-tcase` and its default.
    - `tail-need : (Map Str I64) -> TIFn -> I64`, the larger of `max 0 (nparams - 6)` and
      `max 0 (nres - 7)`.
    - `tail-areas : (List TIFn) -> (Map Str I64)`: the reverse edge index in one pass,
      then the descending-`need` flood of §2.
    - `area-of : (Map Str I64) -> Str -> I64`, 0 for a name absent.
    - `self-call-offender : (Map Str I64) -> (List Str) -> Maybe Str`, the first listed
      name with a positive area.
  - `tail-area-census.prog`, a `prog/` leaf outside `prog/compiler.prog`'s closure, built
    on `prog/optimizer-census.prog`'s pattern: it reads the compiler blob on stdin, builds
    the image `emit-elf-m` builds (`compile-emit.chiral:440-441`; ⚑ `:378-379` until 2026-11-18, and since `E261` the image also carries each crossing's entry, `cross-entries` `:259`, which tail-jumps into its wrapper, so the census counts those edges), and prints lines: the
    function count; each function with a positive area and its area; each `$applyn<n>`
    with its area; the tail sites past six; the edges that grow past rounding,
    `frame(need g) > frame(need f)` with `frame` in words as `x64/mach.chiral:53-59` takes
    it; the non-tail call sites whose reservation grows, split into those gaining 14 B
    (no reservation before, `max (n-6) (k-7)` at most 0, and `z > 0`) and those whose
    `frame` grows with no new bytes; the entry's area. It asserts nothing and exits 0.
- **Measurement:** the census over the compiler blob at the step's commit, written to
  `records/emitted-speed-arc.md` as a measurement row beside design question 8
  (`emitted-speed-X13.md:368`). The 14 B sites times 14, plus the stub's 7 B, is the code
  growth before any build.
- **Size:** module about 90 lines, census about 90. S.
- **Build:** no compiler source in the closure changes, so the build rule's generations
  are not owed (`docs/definitions/working-discipline.md:23-24` conditions them on the
  compiler's own sources changing). The step resolves `prog/compiler.prog` with
  `chirality_blob_file` before writing either file and after, checks both blobs non-empty
  and `cmp`s them equal: the blob is everything the compiler is built from, so equal blobs
  are an unchanged compiler. It then compiles the census once with the promoted binary,
  under `ulimit -s unlimited`, and builds no compiler.
- **Stop:** if the census shows a positive area on `nb-arena-grow`, the run stops and
  reports: that is a revisit on the design's question 11, since step 2 would refuse every
  emit.

### Step 2: the convention

- **Target:** `lib/lowering/mach/emit-core.chiral`; `lib/lowering/mach/mach.chiral`;
  `lib/lowering/x64/mach.chiral`; `lib/lowering/listing/mach.chiral`;
  `lib/lowering/compile-emit.chiral`; `prog/e259-region-buffer.prog`;
  `tools/test/samples/e39/corpus.tsv`; `prog/gate-region-buffer.chiral` (`Q`'s want); `tools/test/n-ary-return.sh` (MN8's needle).
- **Before the edit:** Phase 25's R6 green at its default with the promoted binary, and
  Phase 61's `Q` green, each read into the gate-check baseline, since this step moves both.
  If the other image-moving element (`E265`) has landed, its pins are the ones read.
- **Change:**
  - `emit-core.chiral`: import `lowering/mach/tail-area`; `tail-call-of`, `regs-eq?` and their comment
    (`:433-475`) removed, the tail arm (`:483`) reading `tail-pair`, the comment restated
    without the demotion and keeping the budget residue; an argument `ar : Map Str I64`
    threaded through `emit-instr`, `emit-code`, `emit-branches`, `emit-jtb-bodies`,
    `emit-fused-branches`, `emit-fn` and `emit-program` and their `declare`s; the call
    arms of `emit-instr` (`:184-188`, `ti-call` and `ti-calln`) pass `z`, the larger
    of `n - 6`, `k - 7` and `area-of ar fname`, floored at 0; `emit-with`,
    `emit-with-peep` and `emit-with-param` bind `ar` to `tail-areas fns`.
  - `mach.chiral`: `cal`'s type and comment (`:39`), `mach-cal` (`:83-84`); `lda`'s
    comment (`:35`) states that past the register arguments it writes the incoming area
    and that only a tail call places through it.
  - `x64/mach.chiral`: `lda`'s past-5 arm (`:1881-1883`) the store of §2; `x-cal1` and
    `x-caln` take `z` and reserve `frame z` when it is positive, `x-caln` keeping MN2's text; `x-cal`, the conformer's `cal`
    binding, takes `z` and passes it to both (⚑ until 2026-11-18 this read "`x-cal` and `x-caln`", before `E263` split one result into `x-cal1`); `x64-self-calls : (List Str)`, `("nb-arena-grow")`, after `x-fin`,
    its comment naming `:566` and why `:529` and `:704` are not in it.
  - `listing/mach.chiral`: `cal` (`:74-76`) takes `z` and prints a `zone <z>` line before
    the call when `z > 0`, so a listing with no reserving call is unchanged.
  - `compile-emit.chiral`: `entry-stub-v2` takes the entry's area and emits `sub rsp,
    imm32` as its first instruction, every other stub byte unchanged but the call's
    `rel32 = entry-off - 165`; the comment at `:43-47` restated with 231 and 165, and the
    stale offsets at `:26-28` ("stub offset 2, its next instruction at 7") with it;
    `entry-stub-len` 231; `assemble-elf` takes the area; in `emit-elf-m`, `tail-areas
    image` bound once, `self-call-offender` over `x64-self-calls` refusing with
    `"E266 tail area REFUSED emit: " name " has area " n
    " words, and the conformer calls it reserving nothing"` after `E263`'s judge and before
    `emit`, and the entry's area handed to `assemble-elf`.
  - `prog/e259-region-buffer.prog`: `e259-listing` (`:62`) passes `tail-areas` of its
    one function to `emit-fn`. A listing gains a `zone` line only at a call past six
    arguments or into a positive area, and Phase 61 runs beside its baseline save `Q`,
    re-pinned below. Any other
    caller of a re-signed `emit-core` function that `E263` adds, its generator included,
    is found by `git grep` and takes the same argument. ⚑ `E263` added none: at `b12fe234` `prog/e263-n-ary-return.prog` names `emit-instr` only in a comment (`:232`), and `:62` here is the one caller outside `emit-core`. `tools/test/n-ary-return.sh:129`: MN8's file moves to `lowering/mach/tail-area.chiral` and its needle to `tail-pair`'s pointwise test of the `ti-calln` results against the `ti-retn` sources, matched once, its replacement still answering no pair there, and its red set stays E4 (`prog/gate-n-ary-return.chiral:60`); with the needle left in `emit-core.chiral` the edit is refused and Phase 65 reads red.
  - `corpus.tsv`: re-recorded by `tools/test/effect-row.sh --record` with the candidate
    as `CHIRALITY_COMPILE`, since every ELF's bytes move with the stub. Only the
    `elf-sha256` column may move; a moved blob hash or observation stops the run.
  - `gate-region-buffer.chiral:331`: `Q`'s want set to the sha256 of `q_no_buffer`'s ELF
    under the candidate, read off Phase 61 run with the candidate as `CHIRALITY_COMPILE`
    (`tools/test/region-buffer.sh:33`), with a dated note appended at the file's end as
    `E273`'s (`:557-561`): the ELF's size and both hash prefixes, the promoted binary's and
    the candidate's. ⚑ Until 2026-11-18 `E273`'s note sat at `:557-561`; the file now holds three, newest first from `:557` (`E261`'s `:557-561`), so the note goes at `:557` above them in `E261`'s form.
- **After the build, before promote:** with the candidate, the suite beside the baseline
  with every subject's output unchanged, Phase 58 and Phase 61 green against the
  re-recorded `corpus.tsv` and the re-pinned `Q`, and Phase 25 red at R6 alone, R1 to R5
  ok, which step 3 closes. A Phase 25 row other than R6 red, or R6 green, stops the run:
  the stub moves every image, so R6 green means the fixture's ELF came from a compiler without the stub. Phase 65 green with MN8 on its pinned set at the moved needle.
- **Size:** about 115 lines: `emit-core` 45, `mach.chiral` 4, x64 25, listing 4,
  `compile-emit` 32, the prog 2, the comments with them, the re-recorded corpus, and `Q`
  re-pinned with a six-line note. M. One commit: the store is sound only where the
  reservation was made (design §6), the stub, `cal` and the store change the same
  emission, and N61's record and `Q` are hashes of ELFs the stub moves. The base revision
  names this commit, so it moves in step 3.
- **Build:** the BUILD RULE in full ([[working-discipline]]). Emission changes, so the
  first agreement is `C2 == C3`, and `C1 != C2` on its own is a correct build.
- **Measurement, before promote:** the self-compile's wall time, best of five with `C0`
  (the promoted binary) and `C3` runs interleaved, and its stack peak, each compiling
  `prog/compiler.prog`'s blob under `ulimit -s unlimited`; and the text size of `C0`
  against `C3`. The stack peak is `VmStk` read from `/proc/<pid>/status` at the exit
  stop (`PTRACE_O_TRACEEXIT`), before the address space is released: the mapping does not
  shrink, so that reading is the peak and it is deterministic. A sampled `VmStk`
  under-reads: this audit read 132 kB to 1,560 kB from samples of one compile whose exit
  reading is 1,560 kB on every run. Written to `records/emitted-speed-arc.md` beside step
  1's row. If `C3`'s best time exceeds `C0`'s by more than 5%, or `C3`'s stack peak
  exceeds `C0`'s by more than 10%, the run stops unpromoted and reports the numbers:
  that is new information against the design's cost claim (`emitted-speed-X13.md:268-277`)
  and a revisit trigger on it, and the run does not re-decide it. The basis, measured in
  this audit with the committed binary compiling `prog/optimizer-census.prog`'s
  705 KB blob, a root of the compiler's size, five times: 676 to 708 ms, a spread of
  4.7% of the best; `VmStk` at exit 30,500 to 30,508 kB; `VmHWM` 247,404 kB. A threshold
  at `C0`'s own spread fires on any stack growth at all, and the design expects
  `frame(area)` per level of non-tail recursion through a reserving call; 10% of the
  stack is about 3 MB here, near 1% of the compile's peak memory.

### Step 3: Phase 66

- **Target:** new `prog/e266-tail-stack.prog` (the subject generator), new
  `prog/gate-tail-stack.chiral` (the judge), new `tools/test/tail-stack.sh` (the front
  end), new `tools/test/samples/e266/t7v.prog` and `c7.prog`, one line of
  `tools/test/run-tests.sh`, `tools/test/apply-word.sh` (`E185_BASE_REV`'s default), the
  ledger row (`docs/elements/ledger.md:519`), the roster row in
  `docs/arcs/emitted-speed-arc.md`.
- **Change:** §4's rows and mutants. The generator imports `lowering/compile-emit`,
  `lowering/listing/mach` and `lowering/mach/emit-core`, builds the G subjects as
  hand-written NFns or TIFns, emits each through `emit-elf-m` (the listing row through
  `emit-with listing`), and hands each on as `prog/e263-n-ary-return.prog` hands its
  subjects (E263 SPEC step 3). The S roots are `t7v` and `c7` of the design's audit
  probes (`emitted-speed-X13.md:86`, `:89`), compiled by the compiler under test, the
  candidate when `CHIRALITY_COMPILE` names one, else the promoted binary. The front end
  builds the generator over G8's and each mutant's scratch `lib/` and the one compiler
  mutant over its own, compiles under `ulimit -s unlimited`, then runs the judge under
  `ulimit -s 8192`, which runs every subject through `gj-run` with its own deadline
  (`records/author-calls.md:546`, `:547`). The judge, built by `judge_build`
  (`tools/test/judge.sh:51`), imports `prelude/prelude`, `prelude/string` and
  `ports/stdio` and reads lines on stdin, so its closure holds no module it judges
  (`records/author-calls.md:545-546`). `run_phase 66 "tail calls past the argument
  registers (E266)"   tail-stack.sh` after the last `run_phase` line, staged by itself, as
  the working tree holds other edits to that file. `apply-word.sh`: `E185_BASE_REV`'s
  default (`:147`) and the header naming it (`:40-45`) move to step 2's commit, the commit
  holding the promoted binary, with a note appended below the last command as the eighth
  move's (`:383`, `E265`'s; `:371-382` and the seventh until 2026-11-18): R6 green up to this change (step 2, before the edit) and red only
  for it (step 2, before promote), the fixture's sizes under both binaries; Phase 25 then
  runs green. If `E265` landed after this element's step 2 and before this step, the order
  above is broken and the run stops (⚑ discharged 2026-11-18: `E265` landed in full first). Ledger and roster rows to `built`, the phase named.
- **Size:** generator about 170 lines, judge 150, front end 110, roots 20, the
  `apply-word.sh` pin and its note about 12. M.
- **Build:** no compiler source changes. The step checks that none of its files is in
  `prog/compiler.prog`'s closure and leaves step 2's promoted binary in place.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same blob until two
> consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. A comment-only
> edit counts.

## 4. Conformance gate

- **Baseline:** Phase 66 does not exist. At `HEAD` `6fdc5663`, `t7v` compiled by the
  committed binary (sha256 prefix `17a6769dc042e467f5fc6345`) is byte-identical to the
  design's audit binary and exits 139 under `ulimit -s 8192`, `sum=1000015` under an
  unlimited stack, measured in this run under
  `/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/e266-spec/`.
  The SPEC audit re-ran it at `91879372` with the same binary: exit 139 under 8 MB. ⚑ Re-run 2026-11-18 at `b12fe234` on `bin/chirality-bin` `b86dbacf…` (2,109,816 B) through `tools/contain/contain.sh` under `ulimit -s unlimited`: `t7v`'s ELF, 70,008 B (sha256 prefix `b68f80ed2f01b852`), exits 139 under 8 MB and prints `sum=1000015` unlimited; `c7`'s, 74,104 B (`21417f6a849a4bfa`), exits 139 and prints `sum=1000009`. The scratch path above is gone; the sources are `./e266-spec/t7v.chiral` and `./x13-audit/c7.chiral` in `records/probes/session-5ac3cc62.tar.xz`.
- **Expected:** Phase 66 green with every row `ok` and each mutant's red set as predicted.
  Every run is 1M iterations or transitions under `ulimit -s 8192`, its checksum equal to
  the generator's closed form, and each G subject's entry holds a constant in its last
  slot, with an even `nregs`, that it adds to the result after the call, so a store
  past the reservation reddens the checksum. G5 alone is emitted and not run. Every
  stack argument a G subject passes changes on every transition, as `t7v`'s seventh does,
  so a store into the wrong place reddens the run.
  - **S, compiled from source by the compiler under test:** S1 `t7v`, the seventh argument
    changing every iteration, prints `sum=1000015` and exits 0; S2 `c7`, a seven-argument
    tail call reached through `$applyn1`, prints `sum=1000009` and exits 0.
  - **G, the generator's subjects:** G1 `t7v`'s shape in TAL; G2 a cycle of `f`, one stack
    word, into `g`, three, past the rounding, the entry calling `f`; G3 a six-argument
    wrapper `w` in a cycle with a seven-argument `go`, `w` called from the entry with six
    arguments; G4 a self tail call through `(t-seq (ti-calln ds f a) (ti-retn ds))` with
    seven arguments and nine results, called once from the entry, results 7 and 8 read
    from the zone; G5 an entry that tail-calls G1's `go` with seven arguments, so its area
    is one word: its ELF at `e_entry` reads `48 81 ec 10 00 00 00` then `b8 09 00 00 00`,
    the failure jumps `eb 78` and `eb 44` at `e_entry` + 52 and + 104, and `31 ff e8`
    at + 158 with the `rel32` landing on the entry's label; G6 G1's emitted code: the run
    `48 8b 85 <d32>`, `48 89 85 10 00 00 00`, `48 89 ec 5d e9` at the tail site, and no
    `e8` naming `go` inside `go`; G7 G1 through `emit-with listing`: a `tailcall go`
    line, no line ending `= call go` inside `go` (a `tailcall go` line contains `call
    go`), and a `zone` line before the entry's call; G8, over a scratch `lib/` whose
    `x64-self-calls` also names G1's `go`, the emit of G1 refused with the E266 text naming `go`.
- **Named phase:** Phase 66, `tools/test/tail-stack.sh`, judged by
  `prog/gate-tail-stack.chiral`. `run-tests.sh` registers 57 to 61 at `b12fe234`
  (`:412-416`), 65 (`:417`, `E263`) and 64 (`:431`, `E260`); 62 is claimed by `E262`'s SPEC, 63 by `E82`'s, 67 by `E269`'s, 68 by `E270`'s, 69 by
  `E271`'s; no other SPEC, arc or record names 66 (⚑ until 2026-11-18 this read 64 and 65 as claimed and 57 to 61 at `:409-412`).
- **Mutants, each run:** the generator rebuilt over a scratch `lib/` with one edit,
  refused unless its needle matches once, as `tools/test/region-buffer.sh`'s `edit` does;
  one compiler mutant.
  - MD, `tail-pair`'s argument budget restored at six on both arms: G1, G2, G3, G4 red
    (exit 139), G5 red (the entry's edge to `go` dropped, its area 0), G6 and G7 red;
    built as a compiler from `prog/compiler.prog` over its scratch `lib/`, S1 and S2 red
    (exit 139). The one compiler build in the phase.
  - MS, `lda`'s past-5 store addressed at `[rsp + 8(ap-6)]`, the frame being torn down:
    G1 to G4 red, G1 and G4 by checksum, G1's sum short of its seventh argument's
    increments as the design's `t7vm` printed 15 (G2 and G3 may fault instead, since a
    third word at `[rsp+16]` can reach the saved `rbp` of a small frame); G6 red.
  - MA, `tail-areas` returning `need` for every function, the flood skipped: G2 red, `g`'s
    third word landing on the entry's last slot; G3 red, `w` carrying no area so the
    entry reserves nothing for it; G5 red, the entry's area 0; G1 and G4 hold.
  - MC, the zone at a call of six or fewer arguments fixed at 0 whatever the callee's
    area: G3 red by checksum; G1 holds, its entry call carrying seven arguments.
  - MZ, the stub's `imm32` fixed at 0: G5 red.
  - ME, `tail-pair`'s `ti-retn` arm keeping the six-argument budget: G4 red (exit 139),
    G1 to G3 hold.
  - MH, G8's scratch `lib/` with the `self-call-offender` call in `emit-elf-m` removed:
    G8 red, the ELF emitted.
  - Each red set is predicted in the judge and compared, as Phase 61's are.
- **Beside the phase:** every other phase green beside the saved baseline, the suite's
  subjects' outputs unchanged, Phase 58's N61 green against the `corpus.tsv` step 2
  re-recorded, its `elf-sha256` column the only one moved, Phase 61 green against the `Q`
  step 2 re-pinned, and Phase 25 red at R6 alone after step 2 and green against the base
  revision step 3 moved; Phase 65 green with MN8 at the needle step 2 moved.
- **Done when:** Phase 66 is green with MD, MS, MA, MC, MZ, ME and MH each reading its
  predicted red set, steps 1 and 2's measurements are in `records/emitted-speed-arc.md`,
  Phase 25's R6 red set (R6 alone) is in step 3's note, and the promoted binary came out
  of a build that reached `C2 == C3`.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The per-target register budget of six, kept as the residue `emit-core.chiral:441-443`
    names (design question 9); the new comment carries it.
  - `E264`'s guard against a flattening past six arguments
    (`docs/arcs/parts/emitted-speed-X3.md:435`), which `E264` drops on this element.
  - Callee-pops down to the results, GHC's form, undesigned and unmeasured
    (`emitted-speed-X13.md:299-303`); a revisit on the design owns it, if step 2's
    measurement triggers one.
  - An exported entry other than the stub takes the stub's reservation in its own stub
    (design question 12); no such entry exists.
  - `FD-157`'s `NOT SETTLED` list, which bears on no step here.
  - The neuron loop's `ulimit -s unlimited` (`tools/bench/neuron-loop.sh:24`) stays until
    a bench run under 8 MB re-measures it; the `emitted-speed` arc owns the bench.
- **Follow-on:** `E264` (`emitted-speed/X3`), whose `St` half this element unblocks.
- **Related:** [[arcs/parts/emitted-speed-X13]], [[arcs/parts/emitted-speed-X2]],
  [[arcs/parts/emitted-speed-X3]], `docs/elements/specs/E263-n-ary-return-call-hands-SPEC.md`,
  `records/findings.md` `FD-153`, `FD-157`; `E256`, `E259`, `E263`, `E264`, `E82`.

## Step 0, before step 1 (2026-11-18)

Every citation above was re-taken at `b12fe234`. The build runs in a worktree of its own base, re-takes each by `grep` there, and re-pins a moved line in the commit that edits the file; a moved line is not a re-decision. Each line below fires only when its condition holds on that base.

- **Always.** `bin/chirality-bin` and the probes re-read: `t7v` exits 139 under `ulimit -s 8192` and prints `sum=1000015` unlimited, `c7` exits 139 and prints `sum=1000009`, and the stub at `e_entry` is 224 B with `eb 78` at 45, `eb 44` at 97, `31 ff e8` at 151, `89 c7` at 158 and the failure tail at 167. Phase 66 unregistered and named by no SPEC, arc or record, else the next free number, carried through step 3, §4 and the ledger row. `nb-arena-grow`'s tail edges still end at leaves of one result and six or fewer parameters (§2, the conformer's calls), else step 1's census decides its stop. Any other reading stops the run before step 1.
- **If `E322` has landed** (`lib/lowering/upper/closconv.chiral`): the dispatchers row re-pins `u-apply-name`, `u-arm` and `arm-body`. No code follows from that row.
- **If `E269` or `E271` has landed:** neither edits a file this element edits; nothing moves here but the phase numbers they register (67, 69).
- **If `E270` has landed:** its block in `lib/lowering/compile-front.chiral`, after `front-load`, cites `entry-stub-v2` by line (`compile-emit.chiral:105-108` in `docs/elements/specs/E270-entry-type-SPEC.md`, step 1). Step 2's stub edit moves those lines, so step 2's commit re-pins that comment as well, and Phase 68 runs in step 2's suite. The stub's argument, `xor edi, edi`, which `E270`'s judgment reads, is kept.
- **If `E310` has landed:** the census prints `#(applyn:n)` where §3 says `$applyn<n>`.
- **If `E280` has landed:** `lib/lowering/x64/emit.chiral:8-15` re-pins (E280 SPEC header), and `emit-with-peep` and `emit-with-param` are re-read at the signatures `E280` leaves them before `ar` is bound in them.
- **If `E82` has landed:** `Mach` carries its two fields, and `cal`'s new type goes into the record as it then stands.
- **If an element that adds a `TCode` form has landed** (`E300`'s, or `E319`'s ahead of its queued place): `tail-edges` takes an arm for the form, since the walk has no `_`, and a form ending a function in a call takes `tail-pair` there.
- **If `E330` has landed:** `lowering/tal/` reads `lowering/lower/` in step 1's imports, in §2's `ir.chiral`, `ret-arity.chiral` and `sys.chiral` citations, and in Phase 66's scratch-`lib/` edits.
- **If any other element has edited `emit-core.chiral`, `mach.chiral`, `x64/mach.chiral`, `listing/mach.chiral` or `compile-emit.chiral`:** a moved line is re-pinned. A changed signature on `cal`, `lda`, `emit-args-res`, any of the seven re-signed `emit-core` functions or `emit-elf-m` stops the run for a revisit of this SPEC.
