---
element: E410
slug: checked-lower-level-blocks-hand
title: **Checked lower-level blocks, the hand library among them**
design: arcs/parts/lowering-and-emit-LE56.md
status: draft
updated: 2026-11-22
---

# E410 SPEC: **Checked lower-level blocks, the hand library among them**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE56.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Re-planned at HEAD `2d22e083`, 2026-11-22, after the design's revisit AMEND
(`records/lowering-and-emit.md` LE-49, design §10, the ⚑ rows of §5a, §5b and §6), which
settled this SPEC's first run's refusals R1 and R2. `git diff --stat 11f9d23c 2d22e083 --
lib prog` is empty: E383 (`4e744209`), E384, E392 and E395 landed before the first run's
base, and CK72 (`79d4a83c`) moved `tools/test/run-tests.sh:56` and `:191` alone, so every
`lib/` pin of the first run holds, and so does the revisit's census at `79d4a83c`: 15
constructor-less carriers, 41 of the 92 library rows (38 `prim2lib-table`, 54
`crossing-wraps`) to 34 blocks holding one, `nb-id` and `nb-sys-close` each under rows of
different carrier types. The first run's walkers are in
`records/probes/session-5ac3cc62-e410-spec.tar.xz`, the revisit's in
`records/probes/session-5ac3cc62-le56-rv.tar.xz`. This run's probe ran on shredtower
through `tools/contain/remote.sh -c HEAD` (rc 0, peak 24 MB under 3072), archived with
sources and logs in `records/probes/session-5ac3cc62-e410-respec.tar.xz`: the call depth of
every block §10 names, the callers of `nb-unpack32`, `nb-copy`, `nb-arena-fail` and
`nb-sys-exit-group`, and three fixtures compiled by `bin/chirality-bin` (2,302,356 B) and
run.

**Status: draft.** §2 re-reads every target the revisit adds and finds no refusal. Four
places constrain §10 without changing its shape, each carried into §3: the descriptor
loads B11 meets, the pool's raw copies, `t-kres`'s erasure, and the row repoint's step.

## 1. Deliverable

- **After this runs:** a top-level def at `LowerBlock` is a block and a def at
  `LowerCarrier` is a carrier row. Every compile reads both off their terms and admits each
  block by B1 to B11. A program reaches a block through `(extern u T)`, and J checks the
  join at both ends and places every `i-mint`. Every hand function in `sys.chiral`,
  `bytes.chiral` and `sys-linkage.chiral` is such a block: `mmap`'s word read only through
  `t-kres`, the pool's base held at `tt-raw` in a typed record, every descriptor minted
  from a word `E346`'s facts prove non-negative, `nb-id`'s eight rows on seven blocks and
  the three cap closes on three. The library is admitted at the compiler's self-compile,
  carried as data, erased into every image, and placed by `E301`'s allocator. A block the
  allocator declines or `place-check` refuses runs on `rd-param`, with its name, walk index
  and reason in the refusal list, and the gate pins the library's refusals at zero.
- **One behaviour moves:** `adopt-fd` of a negative word exits `-EBADF` (247) where it
  handed the word back as an `Fd` (design §10, the reset to safe of
  `records/author-calls.md:821`). Every other routine keeps its codes and exits.
- **Chosen shape:** Shape A with Shape D2 (design §5, "Chosen: Shape A with Shape D2"),
  question 5 ruled (a) at `records/author-calls.md:788`, amended at §10 (LE-49). Questions
  1 to 17 are carried as settled.
- **Non-goals:** `enforcement/N8`'s `ck-fn` call site over lowered output (question 10);
  the kernel-side syscall entry (`CM15`) and the user-level context switch (`LE65`); the
  typed crossing instruction (`CM7`); argument widths (`SC8`); the upper seat of a buffer
  the kernel writes (`M16`); linear usage inside a block (`CM10`); fuel (`N74`); the
  emitter's own `TIFn` fixtures (question 17); lower-level type variables
  (`lowering-and-emit/LE99`, opened at LE-48); the pool record's size tied to the mapped
  length by more than construction (§10's limit, `M15`, `M16`).

## 2. What the code forces

The first run's rows, re-read at `2d22e083` with `lib/` unchanged, then the rows §10 adds.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `ssa.chiral:22-23` `TalTy`, `:27-37` `Instr`, `:41` `TalTerm`, `:43` `TFn` | the forms of §5a with §10's | five `TalTy` arms, ten `Instr` arms, two `TalTerm` arms (`t-ret`, `tt-case`); every name the design adds (`tt-addr`, `tt-raw`, `tt-kres`, `i-sys`, `i-bptr`, `i-rget`, `i-rput`, `i-mint`, `i-peel`, `t-kres`, `LowerBlock`, `lower-block`, `BConv`, `bc-own`, `bc-named`, `bconv`, `CarRep`, `cr-word`, `cr-rec`, `LowerCarrier`, `lower-carrier`, `n-sys`, `n-bptr`, `n-rget`, `n-rput`, `ti-rput`, `mach-rpt`, `nb-cstr`) is free under `lib/` and `prog/` | agrees |
| every exhaustive `case` over `Instr` | the carriers in `erased-nf`, `reify`, `ir` | exhaustive at `erase.chiral:294-326` (`erase-instr`), `:434-452` (`tp-instr`), `check.chiral:247-273`, `upper/optimize.chiral:100-111`, `:150-161`, `:208-219`, `eval.chiral:165-221` | constrains: each gains six arms. `optimize` never sees a block, so its arms answer the instruction unchanged; `eval`'s `i-sys` arm halts naming the form; `eval`'s `i-mint` and `i-peel` copy a word or build and read a one-constructor value |
| every exhaustive `case` over `TalTerm` | `t-kres` beside `tt-case` | twelve walks: `check.chiral:311-316` (`ck-term`), `erase.chiral:371-388` (`erase-term`), `:479-480` (`tp-collect`), `eval.chiral:235-236`, `upper/optimize.chiral:129-130`, `:169-170`, `:196-197`, `:230-231`, `upper/eff-lower.chiral:86-87`, `compile-back.chiral:164-165` (`block-calls`), `:313-314` (`first-nonlowering-term`), `prog/optimizer-census.prog:108-109` | constrains: each gains a `t-kres` arm walking both blocks, so a call inside either is counted by `block-calls` |
| `erase.chiral:298-303`; `check.chiral:68-77` | `i-const` erases by its annotation; each new type related to itself alone | `i-const`'s arm and `tal-ty=?`'s outer case are exhaustive over `TalTy` with no `_` | constrains: `tt-addr`, `tt-raw` and `tt-kres` constants answer `xi-err`; both directions of the `tt-word` arms exclude the three, so none passes a `tt-word` seat (`slot-val-ty`'s `sw64` store at `:220` among them) |
| `lib/typing/erased-nf.chiral:22-24`, `:28-41` | `n-sys`, `n-bptr`, `n-rget`, `n-rput` | the header states the neutral form holds no `ti-sys` or `ti-bptr`; `NInstr` has thirteen arms | agrees: the four arms join and the header is corrected. §10's forms erase into existing forms (rows below), so `erased-nf`, `reify`, `ir` and the encoder gain nothing more |
| `ir.chiral:21-40`, `:61-79` `ti-callee`; `mach/mach.chiral:74-75`, `:153-156`; `mach/emit-core.chiral:64-65`, `:138-139`, `:193-194`; `x64/mach.chiral:768`, `:781` | `ti-rput` is `ti-sput`'s encoder less the eight-byte skip | `ti-rget` threads through exactly these sites (`E392`); `ti-callee` is exhaustive with no `_` | agrees: `ti-rput` takes `ti-rget`'s path site for site, `Mach` field `rpt`, `x-rpt` beside `x-rgt` |
| `erase.chiral:371-388` `erase-term`, `:503-506` `erase-fn-code`; `prelude.chiral:36-38` `Op`; `sys.chiral:934` | `t-kres` "erases to two compares and two `ti-tcase`s, the shape the probe built" (§5a) | `Op` holds no unsigned compare, so the window `[-4095, -1]` takes two signed compares; `Bool`'s `true` is tag 0 (`sys.chiral:934`); `erase-term` holds no register supply and `erase-fn-code` writes the `TFn`'s `nregs` into the `NFn`; the probe's two `ti-tcase`s (`pool-witness.patch`) erase the `ok` continuation on both the outer and the inner path | constrains: `erase-block`, `erase-term`, `erase-branches`, `erase-dflt` and `erase-instrs` thread the next free register from the `TFn`'s `nregs`, and `erase-fn-code` writes the final count. `t-kres` takes five fresh registers: the constants -4096 and 0, the two compares, their `bor`, which is tag 0 exactly in the window; one `n-case` on it, the `err` block binding `errr` and the `ok` block `okr` each by a copy of `src`. The `ok` block erases once. The window and the arms are §5a's; only the count of cases differs from the probe's hand shape |
| `erase.chiral:337-362` `erase-instr-onto`, `:285-292` | a `cr-word` mint or peel erases to `en-prim dst (op-bor) src src`; a `cr-rec` mint to `n-cona dst 0 srcs`, its peel to a one-branch boxed case over the rest of the block | `erase-instr-onto` receives the erased tail, so the peel's case can wrap it; every erase walk takes `(List DData)` alone, with no carrier rows | constrains: the `cr-rec` peel's arm sits in `erase-instr-onto`. Erasure reads the representation off the count: one source or destination is a `cr-word` copy, two or more a record. B10 refuses a `cr-rec` of fewer than two fields, which is a `cr-word` of that type, so erase needs no carrier environment |
| `check.chiral:68-77` `tal-ty=?`, `:149-156` `ck-args`; `tools/test/opt-census.sh:282` | inside a block's check a `tt-data` with a row stands outside `tt-word`'s wildcard; lowered code keeps `tal-ty=?` as `enforcement/N15` leaves it (B5) | `tal-ty=?` takes two types; its eight uses are all in `check.chiral`; `ck-args` takes the register file alone; `opt-census.sh` pins `ck-fn`'s verdicts over lowered code at `1549/353/1196` | constrains: the relation takes the carrier names, read from `CEnv`, and `tal-ty=?` is its instance at `nil`. Lowered code's `CEnv` holds no rows, so its verdicts are unchanged and the census pin holds. `E346` step 2 already threads its walk state into `ck-args` (`E346 SPEC:76`), and the names ride beside it |
| `check.chiral:247` `ck-instr`, `:347` `ck-fn`; `ssa.chiral:54` `CEnv` | `i-sys` typed by its registry row (B4); `i-mint` and `i-peel` by the carrier rows (B5) | `CEnv` holds prims, fns, datas and lits; 26 lines hold `(cenv `, construction and pattern: `compile-back` 2, `check` 5, `ssa` 1, `upper/lower` 4, `upper/optimize` 7, `prog/e259-region-buffer.prog` 2, `prog/e263-n-ary-return.prog` 1, `prog/e383-porttype-carrier.prog` 2, `prog/optimizer-census.prog` 1, `tools/test/tal-check.sh` 1 | constrains: `CEnv` gains two fields, the registry's rows with their argument kinds and result, and the carrier rows; `E346`'s walk state carries the block's label |
| `kernel.chiral:246`, `:255` `sig-latoms`; `compile-front.chiral:59-64`; `compile-back.chiral:79-81` | B10's row names "a porttype `E383` installs or an empty data" of B5's declarations | a porttype enters `kmap` from the `Sig`'s `latoms` and lowers to `nt-data X nil`, but `ndatas->ddatas` builds `CEnv`'s datas from the front's data declarations, so no porttype is a `DData` | constrains: B10 reads its constructor-less set from `sig-latoms`, the empty datas, and the pinned porttypes `E262` fixes (`Backend` among them, declared in `prog/prapanca/backend.chiral:32` and pinned through `backend-open`), so a library row never names a type the image lacks |
| `lib/ports/pool.port:13`; `compile-front.chiral:71-96`; `check.chiral:90-95` | `Pool` named as `tt-data Pool targs` | `(porttype Pool (n I64))` enters `kmap` with no flags, so `term->ntalty-targs` reads `n` as a type and the upper name lowers to `tt-data Pool (tt-word)` | agrees: a block names `tt-data "Pool" nil`, which `targs=?`'s empty-list wildcard meets |
| `sys.chiral:924-958` `nb-sys-socketpair`, `:1255-1330` `nb-sock-recv-fd` | the descriptor rows "test the kernel's integer as today and mint in the branch the compare proves non-negative" (§10) | five of the seven do: `nb-sock-connect` (`:1414`), `nb-sock-connect-in` (`:1458`), `nb-sock-listen` (`:1568`), `nb-sock-accept` (`:1615`) and `nb-pool-create`'s memfd (`:1659`) compare the descriptor against a zero register. `nb-sys-socketpair` compares the syscall's count (`:934`) and reads its two descriptors from the kernel-written cell by `nb-unpack32` (`:943`, `:945`); `nb-sock-recv-fd` compares the byte count (`:1290`) and reads the passed descriptor by `nb-unpack32` (`:1310`). No fact bounds those three words | constrains: each of the three takes `(band w 4294967295)` before its mint, which `E346`'s F4 ranges at `[0, 2^32-1]` (`LE64.md:426`), an identity on `nb-unpack32`'s zero-extended word, so B11 admits the mint. A declared `tt-rng` result on `nb-unpack32` would serve as well, and `E346`'s Q15 refuses it, since J binds `nb-unpack32` to `unpack-u32` (`erase.chiral:183`; `LE64.md:388`). Mutant ML8 |
| `sys.chiral:1702-1729`, `:1736`, `:1741-1759`; `bytes.chiral:59-61` | the pool's base "reaches the raw copy, `nb-pool-zero` and `munmap`'s `raw` argument at `tt-raw`" (§10) | `nb-pool-write` and `nb-pool-read` pass `base - 8` as a cell to `nb-copy`, a cell-to-cell copier (`bytes.chiral:59-61`); `nb-pool-zero` writes by `ti-bput` at `base - 8`. No typed form turns a `tt-raw` into a `tt-bytes`, and no raw copier exists at HEAD | constrains: two blocks are added, `nb-rcopy-in` (a cell into raw memory, `i-bget` then `i-rput` at `sw8`) and `nb-rcopy-out` (raw memory into a cell, `i-rget` at `sw8` then `i-bput`), and `nb-pool-zero` takes its base at `tt-raw` and stores by `i-rput` at `sw8`. The probe's callers of `nb-copy` other than the pool are untouched |
| `sys.chiral:133-174`, `:176-205` (the arena); the probe's callers | the committed end a `tt-raw` loaded, stored, rounded by `band` and handed to `mprotect` (§10) | `nb-arena-commit` returns `to`, the committed end (`:160`), and returns `nb-arena-fail`'s result at its own result (`:141-143`); `nb-arena-fail`'s callers are `nb-arena-commit`, `nb-pool-create`, `nb-pool-read` and `nb-pool-write`; `nb-sys-exit-group`'s are `wrap-halt`, `nb-spawn-in-pty` and `nb-cmd-child` | constrains: a non-returning call reaches five result types, `tt-raw` (the commit, where the first run counted `I64`), `PoolR`, `Pool`, `PoolReadR`, and `Fd` (`nb-adopt-fd`'s `-EBADF` exit). One non-returning block per result type, each registered at 231, re-counted at step 4's base with `nb-sys-exit-group`'s. Mutant ML6 |
| `crossing-wraps.chiral:15-16`, `:55-57` | three close blocks, each peeling its cap and calling `nb-sys-close`; three rows repointed | the comment states the shared wrapper cannot say which crossing a call made; `cw-entry` already names each crossing | agrees: the comment is corrected when the rows are repointed |
| `erase.chiral:157-202` `prim2lib-table`; `crossing-wraps.chiral:22-80`; `compile-emit.chiral:463-466` | six `prim2lib-table` rows and three `crossing-wraps` rows repointed at the library's rewrite (§10) | program images link the `TIFn` constants until they are deleted, and the nine labels the repointed rows name (`nb-adopt-fd`, `nb-backend-open`, `nb-be-base`, `nb-seal-arr`, `nb-seal-bytes`, `nb-seal-harr`, `nb-sock-close`, `nb-lsock-close`, `nb-fd-close`) have no constant | constrains: the repoint lands at step 5 with the constants' deletion, and J's library rows, which cannot read zero while `nb-id` stands under eight rows, go live there. Until then a new block is admitted and, in the compiler's closure, emitted by question 2's skip |
| the callers of `adopt-fd`; this run's probe | `E199`'s `send-badfd` "moves to an unopened non-negative descriptor, which keeps the row's reading" (§10) | the probe: `send-badfd` at `-1`, at `1000000` and at `2147483647` each exit 42 under HEAD's compiler; `adopt-fd -1` then `fd-close` exits 7. `2147483647` exceeds `fs.nr_open`'s ceiling, so no process holds it on any host; shredtower's `ulimit -n` reads 524288. Every other caller passes a non-negative constant (`tools/test/linear-mint.sh:253-262`, `profile-target.sh:137`, the punch samples), a descriptor its caller tested (`e263`, `e266`, `e257`, `e338/accept-emfile`, `e339`), a successful open (`gate-judge.chiral:83-95`, `scriba/file-io.chiral:37-39`, `shilpa/tools-fs.chiral:30-32`, `e241/common.chiral:33-35`, the two `prapanca` conformance samples, `e124_adopt_roundtrip`), an `fcntl` duplicate of fd 1 (`e199`, `e338`), or is compiled by no phase (`e170_port_zeros.prog:93-94`) | agrees: the fixture moves to `2147483647` with its header and `prog/gate-send-fd.chiral:169`'s row text, reading 42 on both sides of step 5; the census is re-taken at step 0 |
| `check.chiral:169-180` `ck-app`; `compile-back.chiral:65-71` `prim-table` | the address arm over `add`, `sub`, the comparisons and `band` | a prim's type is one `TalSig` per name (`tck-sig-assoc`); `<i` is `(I64 I64) -> Bool` | constrains: the address rules are an arm in `ck-instr`'s `i-prim` case, tried before the table when an operand is `tt-addr` or `tt-raw`; no arm reads a `tt-kres` |
| `check.chiral:270-272` `i-sget` | no load mints an address but `i-rget` at `sw64` from a `tt-raw` base | the arm binds `dst` at its annotation unchecked | constrains: the arm refuses `ty` at `tt-addr`, `tt-raw` or `tt-kres`. Row A17 |
| `check.chiral:175` `ck-app`'s `tys=?`, `:311-316` `t-ret` | the non-returning `i-sys` takes the block's declared result (B4) | a call to a block is typed at its one declared result | constrains: the twins above |
| `compile-emit.chiral:463-466` `emit-elf-m`; `compile-back.chiral:425-429` | J at emit; under D2 the constants erased and appended | `emit-elf-m` receives `NFn`s with no types and no data environment; the lowered `TalSig`s and the datas exist in `back-program-x`; the library is prepended (`:466`) | constrains: J and the library's erasure sit in `compile-back`; `emit-elf-m` takes the erased library, and its three callers (`compile-all.chiral:51`, `prog/zero-subject.chiral:96-99`, `prog/e273-i64str-subject.chiral:50-52`) pass it |
| `compile-all.chiral:34-51` | the reader runs in the front half | `front-load`, `front-round`, `back-program-x`, `emit-elf-m`; admission needs the `Sig`, the `CEnv` and the registry together | constrains: admission is called from `ca-round` and answers the admitted `TFn`s beside the lowered ones |
| `lib/module/loader.chiral:284-304`; `kernel.chiral:116`, `:251`, `:265` | B2 and B3 extend the crossing refusal | each finished `Sheet` lands in `sig-sheets`; an unannotated module gets none | constrains: B2 and B3 read `sig-sheets` at admission; `loader.chiral` is not edited |
| `erase.chiral:50-56`, `:93-98`; `E300 SPEC:27-31`, `:41` | B5's datas at their declared field types | `E300`'s `hdecl-dctors` projects every field as `tt-word` | constrains: a reader from `Sexp` to `TalTy` reads the pin text, or one of `E300`'s four internal texts, at its field types where the program lacks the declaration |
| `tools/test/tal-check.sh:85-87`, `:402-412` (G18) | `check.chiral` joins the closure (question 10) | G18 asserts `def ck-prog` is absent from the compiler blob; the script is unregistered | constrains: step 2a inverts G18; registering the script is `enforcement/N8`'s |
| `tools/test/n-ary-return.sh:127-128`, `diag.sh:260` | none named | three needles read `check.chiral`'s `t-ret` arm, `ck-app`'s count test and `tck-err`'s declaration | constrains: steps 1, 2a and 2b leave those three lines' text as it is |
| `compile-back.chiral:236-275` `lower-pool`; `E363 SPEC:78`, `:410` | a block is its text | `lower-pool` folds every `TFn` in its pool; `E363`'s S step rewrites a failed callee seat there | constrains: admitted blocks never enter `lower-pool`. Mutant ML7 |
| call edges and depths (the probe) | the library rewritten one file per step | `bytes.chiral` calls itself; `sys.chiral` calls `bytes.chiral`, itself and `nb-start-sp`; `sys-linkage.chiral` calls `sys.chiral`. 92 `sys.chiral` functions at depth 1 or less; the pool's `nb-pool-write`, `nb-pool-read`, `nb-pool-close` sit at 1 and `nb-pool-zero` at 0, `nb-pool-create` at 2; the arena's commit at 2 and grow at 3; one mutual pair, `nb-cgw-down` and `nb-cgw-pass` | constrains: the files go `bytes`, `sys`, `sys-linkage`. `sys.chiral` splits by depth with the pool's five together at the deeper step, since the record they share is minted in `nb-pool-create`: 88 functions, then 41 |
| `erase.chiral:343-349` | each wrapper returns its upper name's type | a `Unit` crossing's call is followed by `(n-con dst 0)` | agrees: the overwrite stays (§5) |
| `E346 SPEC:142-182` | B4 and B11 rest on `E346`'s facts | `E346` steps 1 to 3 hold F1 to F12 and the weakening (commits 2a and 2b); step 4 waits on `E319`; steps 5 and 6 wait on this element | constrains: steps 2b and 4 of this element follow `E346` steps 1 to 3; `E346` step 5 follows this element's step 5 (its Q15 sits in J's library rows) and its step 6 follows step 5 too |
| B9, `E334 SPEC:157`, `:304-476` | `bc-named` read by `E334`'s image table, encoders and checker | the table is `E334` step 3, encoders step 4, checker step 5 | constrains: until step 6, B9 admits `bc-own` alone and refuses `bc-named` naming the wait (row A25) |
| `sys.chiral:3444`, `:3516`, `:3646` | every boxed case types | six boxed cases over one-constructor data | agrees: each is exhaustive under `ck-term` once `E300`'s declaration names its type |

- **Constraints carried into §3:** six `Instr` arms and one `TalTerm` arm in every walk;
  the `tt-word` exclusion for the three new types; the register supply through erasure and
  `t-kres`'s one-case erasure; the representation read off the count, and B10's two-field
  floor; the carrier relation over `CEnv`'s names; `CEnv`'s two fields at 26 lines; B10
  over `sig-latoms`, the empty datas and the pins; the `band` before the three loaded
  descriptors' mints; the two raw copiers; the five non-returning result types; the
  repoint and J's library rows at step 5; `send-badfd` at `2147483647`; the address arm in
  `i-prim`; `i-sget`'s refusal; J and the library's erasure in `compile-back`; admission
  from `ca-round`; B2 and B3 over `sig-sheets`; B5's typed datas; G18 inverted; the three
  needles kept; blocks outside `lower-pool`; the file order and the depth split with the
  pool together; `bc-named` refused before step 6.

## 3. Change plan (ordered, commit-sized)

Every step touching `lib/` or `prog/` owes the build rule
(`docs/definitions/working-discipline.md`, "The build rule"): `build-new`, test, promote;
generations from the same blob until two consecutive ones are byte-identical; a non-empty
check before every `cmp`; a stop at `C4`. Every build, gate run and probe goes on
shredtower through `tools/contain/remote.sh` (a committed REF or `-w`, `contain.sh`'s cap,
`-o` to copy results back), never on the sandbox VM. One `lib`-touching build is in flight
at a time, and a build made on an older base is re-run on HEAD before it lands. Each step
names its expected first agreement; where a step expected at `C1 == C2` reads
`C1 != C2`, the rule continues to `C3` and the cause is named before promotion.

### Step 0: preconditions (no commit)

- **Built first:** `E330` (every path under `lib/lowering/lower/`, `LowerTy`, `LowerSig`,
  `(alt lower)`); `E334` steps 1 to 3; `E262` (the pins, the compiler-known table); `E300`
  (`pin-decl`, the four internal texts); `E346` steps 1 to 3 before step 2b, and step 4
  only where `E319` has landed. Steps 1, 2a and 3 read no fact and may land before
  `E346`; whichever of step 1 and `E346` step 2 lands second rebases the other's edits to
  `tal-ty=?` and `ck-args`. Step 6 also waits for `E301` steps 4 and 5 and `E334` steps 4
  and 5. Built: `E383` (`4e744209`), `E392`.
- **Either order:** `E319`, `E336`, `E363`, `E393`, `E408`, `E412`, and the element
  `lowering-and-emit/LE99` mints. Whichever lands second adds the other's arms (`tt-lin`,
  `t-cont`, `t-jump`; `tt-sec`; `tt-ghost`, `tt-ix`, `i-ghost`, `i-gcopy`; `tt-var` and
  the type arguments) to the reader and to every walk in §2, and types the other's hand
  functions (`E393`'s four, `nb-pool-zero` among them; `E408`'s crossing routine;
  `E412`'s `nb-pack8`). If `E363` step 3 has landed, row L9 runs from step 2a.
- **After this element:** `E346` steps 5 and 6, after step 5 here; `E369` both steps,
  reading step 5's `lib-sigs`.
- **Re-taken by name at the base:** every target in §2; a moved line is re-pinned, never
  re-decided. The census is re-run with the archived walkers: functions, callees, the
  twelve and their 164 sites, the depths, the non-returning callers and result types, the
  carrier rows (`carriers.py`), the descriptor mints and the facts behind each, and every
  caller of `adopt-fd`.
- **Phase 199,** re-grepped as `Phase 199`, `phase 199` and `run_phase 199` across
  `tools/test/run-tests.sh`, `docs/elements/specs/`, `docs/arcs/parts/` and `.planning/`.
  At `2d22e083` the highest claim is 198 (`E408`) and 199 is this SPEC's alone. If 199 is
  taken, use the next free number and state it in step 1's commit.
- **Baselines,** on shredtower at the base: the suite's summary line; Phases 37, 58, 59,
  61, 65, 66, 70, 71, 95, 100, 132, 135, 136, 177 and 191 at their pins;
  `tools/test/opt-census.sh`'s `1549/353/1196`; every corpus ELF; a per-label listing of
  every library routine through `lib/lowering/listing/mach.chiral`, saved as
  `tools/test/samples/e410/lib-listing.base`; the self-compile's time and peak, and e126's
  compile time; which corpus blobs and which compiler-closure calls reach a row step 5
  repoints; and J's library census before the rewrite, a probe over the converter's
  faithful typing (step 4) counting rows whose block signature differs from the upper
  name's lowered type, its count quoted in step 5's commit.

### Step 1: the forms and their carriers

- **Target:**
  - `ssa.chiral`: `tt-addr`, `tt-raw` and `(tt-kres (ok TalTy))` in `TalTy`; `i-sys`,
    `i-bptr`, `i-rget` (with `rty`), `i-rput`, `(i-mint dst ty srcs)` and
    `(i-peel dsts src)` in `Instr`; `(t-kres src okr ok errr err)` in `TalTerm`; `BConv`,
    `LowerBlock`, `CarRep` and `LowerCarrier`; `CEnv`'s carrier field.
  - `erased-nf.chiral`: `n-sys`, `n-bptr`, `n-rget`, `n-rput`, and the header corrected.
    `reify.chiral`: four arms. `ir.chiral`: `ti-rput` and its `ti-callee` arm.
    `mach/mach.chiral`: `rpt` and `mach-rpt`. `emit-core.chiral`: three arms.
    `x64/mach.chiral`: `x-rpt`.
  - `erase.chiral`: the register supply through the five erase walks, `erase-fn-code`
    writing the final count; `erase-instr`'s arms, the `cr-word` copy and the `cr-rec`
    `n-cona` read off the count; `erase-instr-onto`'s `cr-rec` peel; `erase-term`'s
    `t-kres` (§2); `tp-instr`'s and `tp-collect`'s arms; `i-const`'s three refusals.
  - `check.chiral`: the carrier relation over `CEnv`'s names, `tal-ty=?` its instance at
    `nil`, with the `tt-word` exclusion of the three new types and, where rows are named,
    of each carrier; `ck-instr`'s `i-bptr` arm (a `tt-bytes` source, result `tt-addr`);
    `i-rget` and `i-rput` (base `tt-raw`, offset `tt-i64`, value `tt-i64` at any width or
    `tt-raw` at `sw64`, `rty` `tt-raw` only at `sw64`); the address arm in `i-prim`
    (`add`, `sub`, the comparisons, `band` of a `tt-raw` and a `tt-i64` at `tt-raw`);
    `i-mint` and `i-peel` by the carrier rows; `ck-term`'s `t-kres` (`ok` at `k`, `err` at
    `tt-i64`); the `i-sget` refusal. Its `i-sys` arm answers
    `tck-err "sys: admission's (E410 step 2b)"` until step 2b. The 26 `(cenv ` lines pass
    `nil` for the new field.
  - `upper/optimize.chiral`, `eval.chiral`, `upper/eff-lower.chiral`, `compile-back.chiral`
    and `prog/optimizer-census.prog`: the arms of §2.
- **Agreement:** `C1 == C2`. Nothing produces the forms, so no emitted byte moves.
- **Gate:** Phase 199 registered with rows F1 to F7 and mutants MW, MX.
- **Size:** about 460 lines.

### Step 2a: the reader, admission without the sys face, the program route

- **Target:**
  - `lib/lowering/lower/block-read.chiral` (under `E330`'s stem). `read-block` walks a
    def's kernel `Term` into a `LowerBlock`, and `read-carrier` into a `LowerCarrier`,
    answering `rb-err` at any variable, `let`, `lam`, application of a non-constructor, or
    reference to another def (B1). One arm per constructor of `ssa.chiral` and of `SlotW`,
    `Bx`, `Constraint`, `SymOp`, `ConvK`, `Conv`, `CLoc`, `BConv`, `CarRep`.
  - The `Sexp`-to-`TalTy` reader for B5's datas.
  - `lib/lowering/lower/block-admit.chiral`: B2 and B3 over `sig-sheets`, B3 counting
    `t-kres` and a mint or peel at a row holding `tt-raw`; B5, `ck-fn` under the image
    environment (lowered `def-sigs`, the block signature list, `nb-heap-allocated` at
    `tt-i64` and `nb-start-sp` at `tt-raw`, the typed datas, the carrier rows in `CEnv`);
    B6; B7; B8's single-assignment test, reporting here and gating from step 6; B9 for
    `bc-own` alone; B10 over `sig-latoms`, the empty datas and the pins, one row per type
    with the library's counted first, each representation's types among `tt-i64`,
    `tt-str`, `tt-bytes` and `tt-raw`, a `cr-rec` of two fields or more. Each refusal names
    the block or row and the rule.
  - `compile-all.chiral`'s `ca-round` calls admission and hands the admitted `TFn`s to
    `erase-prog` outside `lower-pool`.
  - Question 2's skip: an appended library label that a closure block took is dropped
    before `first-dup-go`.
  - `tools/test/tal-check.sh`'s G18 inverted.
- **Agreement:** `C1 == C2`. The compiler's closure holds no block yet.
- **Gate:** rows A1 to A6, A16 to A25, A28 to A34, A38, A39, P1, L9 where `E363` has landed;
  mutants M1, M2, M3, M5, M6, M7, M9, M10, MR, MC, MS, ML7.
- **Size:** about 690 lines.

### Step 2b: the sys face, B4 and B11 (after `E346` steps 1 to 3)

- **Target:**
  - `CEnv`'s registry field, at the 26 lines; `E346`'s walk state carries the label.
  - `ck-instr`'s `i-sys` arm, the result per row: `tt-i64`; `tt-kres tt-raw` for a row of
    result kind `raw` (`mmap`); the block's declared result for `exit_group`.
  - B4's kinds `int`, `raw`, `path`, `cell e` and `out-cell e`, extents judged from the
    per-site summary by `E346`'s entailment over F2, F3, F5 and F11; a parameter-borne
    cell, offset or extent proves nothing without a declared entry range; `E76`'s label
    and number at admission. A `tt-kres` meets no kind.
  - B11 in `E346`'s walk: an `i-mint` at a `cr-word tt-i64` row takes a source whose facts
    hold a floor of 0 at the mint; an `i-mint` at a `cr-rec` row takes each `tt-raw` field
    from a `tt-raw`.
  - `target-linux.manifest`'s `sys-row` gains its argument kinds, its extent column and its
    result kind, about 55 row edits, `mmap` at `raw`, with `sys-check.chiral`'s reader
    extended; `ck-tiprog` keeps its two bindings at emit.
- **Agreement:** `C1 == C2`.
- **Gate:** rows A7 to A15, A26, A27, A35 to A37, B4F2, B4F3, B4F5, B4F11, P2; mutants
  M4a, M4b, M4F2, M4F3, M4F5, M4F11, M11, MKR.
- **Size:** about 460 lines.

### Step 2c: the library modules hold blocks alone

- **Target:** `bytes.chiral`'s six upper helpers (`:575-631`) move to
  `lib/memory/bytes-helpers.chiral`; `SysBinding`, `cw->binds` and `sys-bindings`
  (`sys-linkage.chiral:84-93`) move to `lib/module/sys-binding.chiral`; the 15 importers
  are repointed (`lib/protocol/term.chiral`, `lib/protocol/grid.chiral`,
  `lib/runtime/poll.chiral`, `prog/scriba/command-loop.chiral`, six under `prog/samples/`,
  four under `tools/test/samples/`, `lib/module/sig-derive.chiral`).
- **Agreement:** `C1 == C2`; Phase 58 rows whose blobs hold a moved file re-pinned,
  measured at step 0.
- **Gate:** the importers' phases at their pins.
- **Size:** about 120 lines moved, 15 import lines.

### Step 3: J for program externs, with the mint placement

- **Target:** `lib/lowering/lower/block-join.chiral`, called in `back-program-x`. For each
  `(extern u T)` whose `u` is a program block's label, `T`'s lowered `TalSig` is compared
  with the block's parameters and results: count first, then position by position under
  `tal-ty=?`, `tt-str` and `tt-bytes` one cell, a carrier meeting a carrier of its own name
  alone. `tt-addr` meets no upper type; `tt-raw` and `tt-kres` meet an upper `I64` only at a
  `crossing-wraps` row, so at a program extern they are refused. The placement: every
  `i-mint` at carrier `X` in a program block stands only where each extern binding the
  block has a result holding `X`, in its type or in a field of a data it names, followed
  through the declarations; a mint no extern binds, or bound under a result not holding
  `X`, is refused naming the block, `X` and the row. A mismatch names `u`, the block, the
  position and both types.
- **Agreement:** `C1 == C2`.
- **Gate:** rows J1, J3 to J6, P4; mutants MJ, MJM.
- **Size:** about 170 lines.

### Step 4: the library typed, beside its constants

The library is written as blocks beside the `TIFn` constants, which still feed every
program image. At the self-compile the closure's blocks are admitted and, by question 2's
skip, emitted in place of the appended copies; a block with no constant is emitted the same
way. The mechanical part comes from a one-shot converter over each `TIFn`, `E300`'s names
and a hand-written signature per function, kept in the step's probe archive and checked by
row L3. Written by hand: the twelve renumbered; the five helpers handed an address
(`nb-sys-connect`, `nb-sys-bind`, `nb-sys-recvmsg`, `nb-sys-execve`, `nb-sys-execveat`)
taking their cells; `nb-sys-poll` refusing a count its cell cannot hold; the sendall pair
declaring `0 <= off <= len`; the environment loads at `i-rget`'s `tt-raw`; the
non-returning twins; the path callers through `nb-cstr`; and §10's rewrite as §2 constrains
it. Each module declares `(module ... (cat B) (alt lower))`, `id.chiral` `(cat A)`. Each
carrier row lands with the first block that mints or peels its carrier.

- **4a: `bytes.chiral` and `id.chiral`.**
  - Scope: 46 functions; `nb-cstr`; `nb-id` moved to `lib/lowering/lower/id.chiral` and
    joined by `nb-adopt-fd` (tests its word, mints `Fd` in the branch `0 <=i w` proves,
    else the non-returning block at `Fd` with `-9`), `nb-backend-open`, `nb-be-base`,
    `nb-seal-arr`, `nb-seal-bytes`, `nb-seal-harr`; the rows `Buf`, `Bbuf`, `Hbuf`, `Arr`
    and `Harr` at `cr-word tt-bytes` and `Backend` at `cr-word tt-str`; `buf-lib`'s
    allocators minting their carrier from the cell they make and peeling a carrier they
    are handed, `nb-be-peek` and `nb-be-close` peeling `Backend`. Three renumber:
    `nb-cell-i64`, `nb-cell-put-i64`, `nb-get-u64`, 90 sites.
  - `tools/test/samples/e199/send-badfd.prog` adopts `2147483647`, its header reworded;
    `prog/gate-send-fd.chiral:169`'s row text follows. The probe reads 42 at HEAD's
    compiler, so Phase 132's row 3 holds on both sides of step 5.
  - Agreement: `C1 == C2`; only the compiler's own layout moves, identically in `C1` and
    `C2`.
  - Gate: rows L1, L2, L8 over the typed set, K3; mutants ML1, ML2.
  - Size: about 1,290 lines.
- **4b1: `sys.chiral`, call depth at most 1, the pool apart.**
  - Scope: 88 functions, every one-syscall helper among them (`nb-sys-mmap` handing its
    `tt-kres tt-raw` on unread, `nb-sys-munmap` and `nb-sys-mprotect` at `raw`); the rows
    `Fd`, `Sock`, `LSock` at `cr-word tt-i64` and `Env` at `cr-word tt-raw`; `nb-env-open`
    minting `Env`; `nb-sys-socketpair` minting both `Sock`s after each load's `band`;
    `nb-sock-connect-in` and `nb-sock-accept` minting in the compare's branch; `nb-poll2`,
    `nb-sock-send`, `nb-sock-recv`, `nb-time-mono`, `nb-sleep-ms` and `nb-env-close`
    peeling or handing back their caps; `nb-sock-close`, `nb-lsock-close`, `nb-fd-close`.
    `nb-sys-winsz`, `nb-sys-tcgets` and `nb-sys-ptsno` renumber.
  - Agreement: `C1 == C2`.
  - Gate: rows L1, L2 and L8 re-read over the added blocks, K1; mutants MK, ML8.
  - Size: about 1,950 lines.
- **4b2: `sys.chiral`, call depth 2 and over, and the pool.**
  - Scope: 41 functions, `nb-cgw-down` and `nb-cgw-pass` together; the pool's five on the
    `Pool` row at `cr-rec (tt-raw tt-i64)` (`nb-pool-create` splitting `mmap`'s word by
    `t-kres`, minting the record in `ok` and `Fd` in the memfd's branch, every failure arm
    on its non-returning block; write, read and close peeling it; `nb-pool-zero` by
    `i-rput`); `nb-rcopy-in` and `nb-rcopy-out`; the arena (`nb-arena-commit` and
    `nb-arena-grow` over the raw slot at `sw64`, the round-up by `band`); `nb-sock-connect`,
    `nb-sock-listen` minting in the compare's branch; `nb-sock-recv-fd` minting `Fd` after
    the load's `band`; `nb-env-view` peeling `Env`. Six renumber: `nb-argv-fill`,
    `nb-scan-nul`, `nb-pkt-argc`, `nb-pollfd-fill`, `nb-pollfd3-fill`, `nb-spawn-in-pty`,
    74 sites in `sys-lib` with 4b1's three.
  - Agreement: `C1 == C2`. The arena is in the compiler's closure, so its own image moves,
    identically in `C1` and `C2`.
  - Gate: rows L1, L2 and L8 re-read over the added blocks; K4 waits for step 5, when
    program images first link the typed pool.
  - Size: about 2,830 lines.
- **4c: `sys-linkage.chiral`, and J's library census as a report.**
  - Scope: the four wrappers return their upper names' types; `cw-entry-fn` builds each
    entry at its crossing's lowered type, admitted by B5. J's census over every
    `prim2lib-table` and `crossing-wraps` row, `nb-heap-allocated` against
    `x64/mach.chiral:572-588` and `nb-arena-grow` against `:552-566`, is printed with
    every mismatch named and gates nothing; the mismatches are the rows step 5 repoints and
    any the census names.
  - Agreement: `C1 == C2`.
  - Gate: rows L4, L5; mutant ML6.
  - Size: about 100 lines.

### Step 5: the library delivered as checked data, the rows repointed

- **Target:**
  - `native-lib`, `buf-lib`, `sys-lib` and `link-lib` become lists of `LowerBlock` and
    `LowerCarrier`, and the `TIFn` constants are deleted. `compile-back` erases them under
    the program's datas plus `E300`'s declarations; `emit-elf-m` takes the erased list;
    `with-buf-lib` and `pure-lib-offender` read the erased forms.
  - The repoint: `erase.chiral:166`, `:170` (two rows), `:200-201` (three rows) to
    `nb-adopt-fd`, `nb-backend-open`, `nb-be-base` and the three seals;
    `crossing-wraps.chiral:55-57` to the three close blocks, the comment at `:15-16`
    corrected.
  - J's library rows go live and gate: the comparison over every row, the seam for
    `tt-raw` and `tt-kres` at `crossing-wraps` rows alone, and the mint placement over
    library blocks. Every mismatch 4c's report listed is corrected here; the step-0 count
    is quoted and the census reads zero.
  - `lib-sigs`, the library's one signature list, read off the constants. `ti-conn` and
    `ti-ncase` retired from `ir.chiral` and every walker `E300` gave them; `pin-decl`
    kept. Phase 37's M2 needle and Phase 61's MB12 needle re-aimed, their red sets
    unchanged.
- **Agreement:** `C1 == C2` where step 0 found no compiler-closure call to a repointed row;
  otherwise `C2 == C3`, the compiler's own calls moving with the repoint. Program images
  move; `adopt-fd` of a negative word now exits 247.
- **Gate:** rows J2, L3, L7, K2, K4, X1; mutant ML5.
- **Size:** about 260 lines changed, about 4,800 deleted.

### Step 6: the blocks on the allocator (after `E301` steps 4 and 5, `E334` steps 4 and 5)

- **Target:** every block's erased `NFn` joins `E301`'s label map in `emit-elf-m`; a
  decline or a `place-check` refusal emits under `rd-param` with its `PlRef` returned
  beside the bytes, a labelled block's refusal `pk-refuse`; B8 live; B9 admits `bc-named`,
  judged by `E334`, entered in the image table, refused by C6 when its certificate is
  refused; `E334`'s seed and J2 narrowed to labels with no `bc-named` block; the commit
  names owed rows (5) and (6) of the design's §6.
- **Agreement:** `C2 == C3`: the compiler places its own library, so `C1` differs from
  `C2` for that reason alone.
- **Gate:** rows P3, L6, A25 flipped to an accept; mutants ML3, ML4, ML2 re-read at L6.
- **Size:** about 120 lines.

**Order against `E346`.** `E346` steps 1 to 3, then this element's step 2b, whose B4 reads
F2, F3, F5 and F11 and whose B11 reads any floor of 0 (F5 at a compare, F4 at the three
loads' `band`); step 4's library rests on both. This element's step 5, then `E346` steps 5
and 6. Steps 1, 2a, 2c and 3 read no fact.

**Where it splits.** If the session wants two elements, the cut is after step 3. The first
holds the forms (`t-kres`, the carrier rows, `i-mint`, `i-peel` among them), the reader,
admission B1 to B11, the program route and J for program externs with the mint placement,
gated by fixtures; its step 2b waits on `E346` steps 1 to 3. The second holds steps 4 to 6:
the library, `send-badfd`'s move, the repoint, J's library rows and `adopt-fd`'s exit. The
cost is the design's §6 coupling: §10's forms have their only real consumers in the
library (the pool, the arena, the seven descriptor rows), so the first element ships them
proved by fixtures alone. Step 0's converter dry run over all 179 functions, typed and
checked against hand-built `TFn`s, recovers that proof before step 1 lands. Inside the
element, 4b1 and 4b2 are the largest commits, and each lands alone.

## 4. Conformance gate

- **Baseline:** Phase 199 absent; the suite at its step-0 summary line; the phases listed
  in step 0 at their pins; `opt-census.sh` at `1549/353/1196`; `lib-listing.base`.
- **Named phase:** Phase 199, "checked lower-level blocks, the hand library among them
  (E410)": `tools/test/lower-blocks.sh`; the judge `prog/gate-lower-blocks.chiral`, which
  imports `block-read`, `block-admit` and `block-join` and prints one verdict per fixture
  blob; the subject `prog/e410-blocks-subject.chiral`, importing the three library modules
  and `id.chiral`; fixtures under `tools/test/samples/e410/`. Every name is free at HEAD.
  Every compile the script makes is judged by `bin/chirality-elf.sh`'s
  `chirality_elf_check` (CK72), so an empty output never reads as admitted or run. Mutants
  are substitutions on a scratch copy of `lib/`, each `cmp -s`'d against its base before it
  runs; judge mutants rebuild the judge, library mutants compile the subject over the copy.
- **Rows:**
  - **F (forms):**
    - F1: each new form erases, reifies and encodes; `ti-rput` at `sw8`, `sw16` and `sw64`
      round-trips through `x-rpt` and `x-rgt`.
    - F2: the relation at `nil` answers false for `tt-addr`, `tt-raw` and `tt-kres`
      against `tt-word`, both directions; with `Pool` named, false for `Pool` against
      `tt-word`, and true at `nil`.
    - F3: `i-const` at `tt-raw` and at `tt-kres` refused.
    - F4: `eval`'s `i-sys` halts naming the form.
    - F5: `t-kres` erases to one `n-case` whose five scratch registers are numbered from
      the `TFn`'s `nregs`, the `NFn`'s `nregs` the final count; `eval` sends -4096 and 0
      to `ok`, -4095 and -1 to `err`.
    - F6: `i-mint` and `i-peel` erase, a one-source `cr-word` to the copy, a two-field
      `cr-rec` to `n-cona` and a one-branch boxed `n-case` over the block's rest.
    - F7: `opt-census.sh` reads `1549/353/1196`.
  - **A (admission refusals, each naming its rule):**
    - A1: a `let` (B1). A2: a reference to another def (B1).
    - A3: no coordinate (B2). A4: `(alt upper)` (B2).
    - A5: a byte instruction in `(cat A)` (B3). A6: an `i-sys` in `(cat A)` (B3).
    - B4 refusals: A7, an integer at a `cell` argument; A8, a length from another cell;
      A9, a caller's cell at an `out-cell` argument; A10, an unterminated path; A11, an
      unregistered block; A12, a constant extent past a smaller cell; A13, a slice offset
      no fact bounds; A14, a count past its cell; A15, an address handed in as a
      parameter.
    - A16: an ill-typed block (B5). A17: an `i-sget` annotated `tt-raw` (B5). A18:
      `tt-addr` at a `tt-word` seat (B5).
    - A19 to A21: blocks named `nb-sys-write`, `str-cat` and `nb-heap-allocated` (B6).
    - A22: an allocating callee under `nb-arena-grow` (B7).
    - A23: `cv-own` under `bc-named` (B9). A24: a `bc-named` record with two arguments in
      one register (B9). A25: before step 6, `bc-named` refused naming the wait.
    - A26: a `tt-kres` compared with an integer (the address arm). A27: a `tt-kres` passed
      at a `raw` argument (B4).
    - A28: a `t-kres` in `(cat A)` (B3). A29: an `i-mint` of `Env` in `(cat A)` (B3).
    - A30: a program's carrier row for `Fd` (B10). A31: two rows naming one type (B10).
      A32: a row naming a data with constructors (B10). A33: a row at `tt-word` (B10).
      A34: a `cr-rec` of one field (B10).
    - A35: a descriptor minted from a parameter no fact bounds (B11). A36: one minted in
      the true branch of `w <i 0` (B11). A37: a `cr-rec` mint whose `tt-raw` field comes
      from `band` of a `tt-addr`, refused at the address arm before B11 reads it.
    - A38: a `Pool` passed at a `tt-word` parameter and read back inside a block (B5).
    - A39: `band` of a `tt-addr`, and an `i-rput` of a `tt-raw` at `sw8` (the address arm,
      `i-rput`'s rule).
  - **B4's facts, one accept row each:** B4F2, `write` with its length taken by `i-blen`
    of the same cell; B4F3, `fstat` into a cell made at a constant length of 144; B4F5,
    the sendall slice under its compare; B4F11, `o + e` added under the overflow test,
    with the add left untested as its refusal.
  - **P (accepts):**
    - P1: a `(cat A)` block adds two integers, called through
      `(extern u (-> I64 I64 I64))`, and exits 42.
    - P2: a `(cat B)` block writes through a registered crossing's block and exits 42.
    - P3 (step 6): a block that redefines a register runs on `rd-param`, exits 42, and
      stands in the refusal list with its name and the decline.
    - P4: a `(cat A)` program declares a porttype and its row at `cr-word tt-i64`; one
      block mints it from a constant 42 under an extern whose result is that porttype,
      another peels it under an extern taking it, and the program exits 42.
  - **K (the kernel's word and the descriptor, on library blocks):**
    - K1 (step 4b1): a `(cat B)` fixture block calls `nb-sys-mmap` with length 0; the
      kernel answers `-EINVAL`, `t-kres` takes `err`, and the block calls
      `nb-arena-fail`: exit 234. Its `ok` block returns 1 and reads no address.
    - K2 (step 5): `adopt-fd -1` then `fd-close` exits 247, where step 0's baseline reads
      7 (this run's probe, `adopt-neg.prog`).
    - K3 (step 4a): Phase 132's row 3 at `2147483647` exits 42.
    - K4 (step 5): `e120_pool_roundtrip` exits 42 and the revisit's `pool-oob.prog` exits
      234 on typed blocks.
  - **J:**
    - J1: an extern `(-> Str I64)` over a block taking `tt-i64` refused naming position 0.
    - J2 (step 5): the census over the library's rows prints zero beside the step-0 count.
    - J3: a `tt-raw` result at a `prim2lib-table` row, and a `tt-kres` result at a program
      extern, refused.
    - J4: `tt-addr` at any row refused.
    - J5: a mint in a block bound to a row whose result does not hold the carrier.
    - J6: a mint in a block no row binds.
  - **L (library):**
    - L1: every library block admitted, the count printed: 179 at HEAD, plus `nb-cstr`,
      the six labels beside `nb-id`, the three close blocks, the two raw copiers, the
      twins and the base's additions.
    - L2: the walker reads zero redefinitions over the typed library; the twelve named
      with their blocks, the four former type changes reading one type per register.
    - L3: each label's listing equals `lib-listing.base` except the labels in
      `lib-listing.moves`, each with its cause: renumbered frame, wrapper result, twin,
      cell-taking helper, `nb-cstr`, poll guard, sendall entry, raw form, pool record,
      raw copy, descriptor `band`, close block, `nb-id`'s split.
    - L4: B7's closure computed equals the closure read at 4b2's base, each block named:
      today's six (`nb-arena-commit`, `nb-arena-fail`, `nb-get-u64`, `nb-put-u64`,
      `nb-put-u32`, `nb-sys-mprotect`), less the three byte helpers the raw slot's
      `i-rget` and `i-rput` replace, with the twin at `tt-raw` in `nb-arena-fail`'s place.
    - L5: `cw-entry-fn`'s entries admitted, one per crossing.
    - L6 (step 6): Phase 98's A1 and A2 over every library block; the placed count equals
      the admitted count, and the library refusal list is pinned at zero, each entry
      printed with block, walk index and reason.
    - L7: every phase that runs hand code stays at its pin: 37, 59, 61, 65, 66, 70, 71, 95,
      100, 132, 135, 136, 177, 191; 199 runs `e103_pty_roundtrip` and `e104_pty` and pins
      their output and exit.
    - L8: the eleven carrier rows admitted by B10, each named with its representation.
    - L9: a block's declared seat survives `lower-pool` untouched.
  - **X1:** every corpus ELF compared with step 0's; the moves are exactly the labels of
    L3's moves file under slot emission, plus the images that link the pool or call a
    repointed row at step 5; after step 6, every image re-pinned with the placed count.
- **Mutants, each run, with the row it reddens:**

  | mutant | change | reddens |
  |---|---|---|
  | MJ | J dropped | J1 compiles |
  | MJM | J's mint placement dropped | J5, J6 compile |
  | M5 | B5 dropped | A16 compiles |
  | MC | B5's carrier exclusion dropped (the relation ignores its names) | A38 compiles, F2's `Pool` leg reads true |
  | M4a | B4's length tie dropped | A8 compiles |
  | M4b | B4's extent proof dropped | A12 compiles |
  | M4F2 | B4 handed no F2 tie | B4F2 refused |
  | M4F3 | no F3 | B4F3 refused |
  | M4F5 | no F5 | B4F5 refused |
  | M4F11 | F11's test skipped | B4F11's refusal compiles |
  | MKR | the address arm reads `tt-kres k` as `k` | A26, A27 compile |
  | M11 | B11's floor test dropped | A35, A36 compile |
  | M10 | B10 dropped | A30 to A33 compile |
  | MR | B10's two-field floor dropped | A34 compiles |
  | MK | `t-kres`'s erasure tests no window, every word `ok` | K1 exits 1 where it read 234; F5's `eval` leg stays green, so the conviction is the erasure's |
  | MX | `erase-fn-code` writes the `TFn`'s `nregs` | F5 red, the `NFn`'s count short by five |
  | M3 | B3 dropped | A5, A6, A28, A29 compile |
  | M1 | B1 admits a `let` | A1 compiles |
  | M2 | B2 dropped | A3, A4 compile |
  | M6 | B6 dropped | A19 to A21 compile |
  | M7 | B7 dropped | A22 compiles |
  | M9 | B9's `callconv` match dropped | A23 compiles |
  | MW | `tt-addr` related to `tt-word` | F2 red; A7 and A18 compile |
  | MS | `i-sget`'s refusal dropped | A17 compiles |
  | ML1 | one constant altered in a block outside the moves file | L3 red naming it |
  | ML2 | one of the twelve given back one reuse site | L2 red naming block and site; at step 6, L6's pin red |
  | ML3 | one library label struck from the label map | L6's placed count one short |
  | ML4 | the refusal list emptied before it is returned | P3 reads no entry |
  | ML5 | the skip dropped | L1's subject fails at `first-dup-go` |
  | ML6 | the twin at `tt-raw` collapsed into `nb-arena-fail` | L1 refused at `nb-arena-commit`'s `t-ret` |
  | ML7 | admitted blocks routed through `lower-pool` | L9 red |
  | ML8 | `nb-sys-socketpair`'s first `band` dropped | L1 refused naming B11 at `nb-sys-socketpair` |

- **Done when:** Phase 199 is green with every row of the landed steps and every mutant
  convicting its named row; the suite matches its step-0 summary line apart from Phase 199
  and K2's one move; `opt-census.sh` reads its pin; L6's library refusal pin reads zero;
  and the build rule converged at the agreement each step names.

## 5. Residue and links

- **Deliberately unbuilt:**
  - the `ck-fn` call site over lowered output, and registering `tools/test/tal-check.sh`
    once G18 is inverted (`enforcement/N8`);
  - the `tt-word` wildcard's repair over lowered code (`enforcement/N15`, `E345`); the
    carrier relation leaves it as it is outside a block;
  - the kernel-side syscall entry (`chirality-machine/CM15`); the context switch
    (`lowering-and-emit/LE65`);
  - `CM7`, `SC8`, `M16`, `CM10`, `N74`;
  - the pool record's size tied to the mapped length by construction alone, under B3's
    category B (§10's limit; `memory-discipline/M15`, `M16`);
  - the redundant `Unit` overwrite at `erase.chiral:346`, an image-moving row of its own;
  - a never-returning result type, which would retire the twins: a roster row owed in
    `lowering-and-emit`, for the session to open;
  - lower-level type variables over the library's signatures (`lowering-and-emit/LE99`).
- **Follow-on:** `E346` steps 5 and 6; `E369`; owed rows (5) and (6) of the design's §6
  (the `rd-packed-cert.md:40-43` amendment, the `emitted-speed/X19` revisit against
  `:788`).
- **Prior art:** FD-14 (TAL's register file and heap record, the record witness's ground;
  WebAssembly's validation at load), FD-175 (proof-carrying code), FD-202 (Jasmin,
  regalloc2's operand constraints), FD-214 (the eBPF verifier's size argument against its
  memory argument for B4's extents, and its typing of a helper's error-or-size result with
  `-MAX_ERRNO` as the floor at `LXBPFVERC:10196-10197`, which `t-kres` follows). Queries
  run again at `2d22e083`: `records/findings.md` for `MAX_ERRNO`, `rustix`,
  `__syscall_ret`, `IS_ERR_VALUE` and `OwnedFd` returned nothing (FD-255 the last row).
  Owed, unpinned, as §10 states: Linux's `include/linux/err.h` (`MAX_ERRNO`,
  `IS_ERR_VALUE`), musl's `__syscall_ret`, rustix's owned-descriptor returns, Go's
  `syscall` errno split; and the `fs.nr_open` ceiling this SPEC rests `send-badfd`'s
  descriptor on (`fs/file.c`'s `sysctl_nr_open_max`). The design's `asm`
  operand-constraint shapes stay owed.
- **Related:** [[arcs/lowering-and-emit-arc]] `LE41` (`E300`), `LE51` (`E330`), `LE52`
  (`E319`), `LE54` (`E334`), `LE55` (`E336`), `LE59`, `LE64` (`E346`), `LE65`, `LE68`
  (`E363`), `LE72` (`E369`), `LE80` (`E383`), `LE84` (`E392`), `LE94` (`E412`), `LE99`;
  [[arcs/emitted-speed-arc]] `X19` (`E301`); [[arcs/enforcement-arc]] `N8`, `N15`, `N70`
  (`E262`), `N74`, `N75`; [[arcs/chirality-machine-arc]] `CM7`, `CM10`, `CM15`;
  [[arcs/syscall-custody-arc]] `SC4`, `SC8`; [[arcs/memory-discipline-arc]] `M15`, `M16`;
  `E199` (`send-badfd`); [[banks/attack-position]]; [[working-discipline]].
