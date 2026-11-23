---
element: E410
slug: checked-lower-level-blocks-hand
title: **Checked lower-level blocks, the hand library among them**
design: arcs/parts/lowering-and-emit-LE56.md
status: audited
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

**Status: audited** (2026-11-22, the audit notes at the end). §2 re-reads every target the
revisit adds. Four places constrain §10, each carried into §3: the descriptor loads B11
meets, the pool's raw copies, `t-kres`'s erasure, and the row repoint's step. The first
needed one refusal, R3: B11's fact at the three loaded descriptors is a closed result on
`nb-unpack32`, which `E346`'s Q15 and `LE56`'s J refused as written; both revisits returned
AMEND (LE-50, LE-51), and step 0's wait on them is discharged.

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
- **Three behaviours move,** each to the reset to safe of `records/author-calls.md:821`:
  `adopt-fd` of a negative word exits `-EBADF` (247) where it handed the word back as an
  `Fd` (design §10); `pool-read` of a negative length, and `pool-write` at an offset whose
  sum with the length passes 2^63 - 1, exit through `nb-arena-fail` (234) where HEAD's
  images die by a signal (135 and 139, the audit's probe, §2). Every other routine keeps
  its codes and exits.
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
| `sys.chiral:924-958` `nb-sys-socketpair`, `:1255-1330` `nb-sock-recv-fd` | the descriptor rows "test the kernel's integer as today and mint in the branch the compare proves non-negative" (§10) | five of the seven do: `nb-sock-connect` (`:1414`), `nb-sock-connect-in` (`:1458`), `nb-sock-listen` (`:1568`), `nb-sock-accept` (`:1615`) and `nb-pool-create`'s memfd (`:1659`) compare the descriptor against a zero register. `nb-sys-socketpair` compares the syscall's count (`:934`) and reads its two descriptors from the kernel-written cell by `nb-unpack32` (`:943`, `:945`); `nb-sock-recv-fd` compares the byte count (`:1290`) and reads the passed descriptor by `nb-unpack32` (`:1310`). No fact bounds those three words. `nb-unpack32` (`bytes.chiral:225-244`) reads four bytes by `ti-bget` and folds them by `* 256` and `+`; the audit's probe reads `4294967295` from four `0xff` bytes, a zero-extended word | **refuses (R3)**, settled in the plan by the typed form. The result is a fact of the read, so it belongs on `nb-unpack32`'s signature: a closed `tt-rng [0, 4294967295]` result, naming no position. `E346` proves it in the block: F12 gives each `i-bget` `[0, 255]` (`LE64.md:434`), F11 each `* 256` by a constant and each `+` with its overflow test passed (`:433`), so the last `+` holds `[0, 2^32 - 1]`, and F10 meets the declared result at `t-ret` (`:432`); F7 installs it at every caller unsubstituted (`:429`), so B11 reads floor 0 at the three mints and every other caller gains the range. A `band` before each mint would make the three words look proved while `nb-unpack32`'s result stayed untyped, the sideways form the direction at the end of `docs/arcs/lowering-and-emit-arc.md` rules out. Two settled texts refuse the closed result: `E346`'s Q15 (`LE64.md:388`; `E346 SPEC:298-299`) bars any `tt-rng` on a block J binds, and `nb-unpack32` is bound to `unpack-u32` (`erase.chiral:183`); `LE56`'s J compared results by `tal-ty=?` (`LE56.md:494-498` before LE-51), under which `tt-rng` meets no `tt-i64`. Q15's reason is a parameter's, a lowered caller handing a refined seat nothing it proved; a closed result F10 proved under B5 is safe for every caller, which forgets it at a `tt-i64` (`docs/arcs/parts/lowering-and-emit-LE77.md` §2, "Why `E346` refuses a `tt-len` result", and its J and Q15 text). The narrowing: a block J binds declares no `tt-rng` or `tt-len` at a parameter, and no `tt-len` or symbolic `tt-rng` at a result; J meets a result position by `tal-sub?`. It needed a `revisit` of `E346` (Q15) and of `LE56` (J) before step 4a; both returned AMEND (LE-50; LE-51, J at `LE56.md:495-496`, `:501`, the block's type on the left at every position), so the wait is discharged. B11 needs no kernel contract: the floor is the read's. Mutants ML8, ML9, MJR, MQ |
| `sys.chiral:1702-1729`, `:1736`, `:1741-1759`; `bytes.chiral:59-76` | the pool's base "reaches the raw copy, `nb-pool-zero` and `munmap`'s `raw` argument at `tt-raw`" (§10) | `nb-pool-write` and `nb-pool-read` pass `base - 8` as a cell to `nb-copy`, a cell-to-cell copier that stops at `n = 0` alone (`bytes.chiral:63`); `nb-pool-zero` writes by `ti-bput` at `base - 8`. No typed form turns a `tt-raw` into a `tt-bytes`, and no raw copier exists at HEAD. `nb-pool-read` tests `off < 0` and `size < off + len` (`:1736`) and never `len`'s sign; `nb-pool-write` tests `size < off + len` (`:1716-1717`) on a wrapping add. The audit's probe: `pool-read 4096 p 0 -1` dies by SIGBUS (exit 135) and `pool-write 4096 p (2^63 - 1)` of one byte by SIGSEGV (139), where `pool-oob.prog` takes `nb-arena-fail` (234) | constrains: two blocks are added, `nb-rcopy-in (dst tt-raw) (src tt-bytes) (i tt-rng [0, +inf)) (n tt-len 1)` (`i-bget` then `i-rput` at `sw8`) and `nb-rcopy-out (dst tt-bytes) (src tt-raw) (i tt-rng [0, +inf)) (n tt-len 0)` (`i-rget` at `sw8` then `i-bput`), each looping while `i <i n` and recursing at `i + 1`, so a negative count copies nothing and each cell access holds `0 <= i < len` from `E346`'s F6, F5 and F11 (`E346` step 6 marks them); the raw side is the pool's bound, by construction (§10's limit). The pool's tests reset to safe on every arm and never wrap: `off <i 0`, then `len <i 0` (read), then `(size - off) <i len`, each to `nb-arena-fail` at `-22`; with `off >= 0` and `size >= 1` (the create's test) the difference stays inside `I64`. `nb-pool-zero` takes its base at `tt-raw` and stores by `i-rput` at `sw8`. The probe's callers of `nb-copy` other than the pool are untouched. Rows K5, K6; mutants MP1, MP2 |
| `sys.chiral:133-174`, `:176-205` (the arena); the probe's callers | the committed end a `tt-raw` loaded, stored, rounded by `band` and handed to `mprotect` (§10) | `nb-arena-commit` returns `to`, the committed end (`:160`), and returns `nb-arena-fail`'s result at its own result (`:141-143`); `nb-arena-fail`'s callers are `nb-arena-commit`, `nb-pool-create`, `nb-pool-read` and `nb-pool-write`; `nb-sys-exit-group`'s are `wrap-halt`, `nb-spawn-in-pty` and `nb-cmd-child` | constrains: a non-returning call reaches five result types, `tt-raw` (the commit, where the first run counted `I64`), `PoolR`, `Pool`, `PoolReadR`, and `Fd` (`nb-adopt-fd`'s `-EBADF` exit). One non-returning block per result type, each registered at 231, re-counted at step 4's base with `nb-sys-exit-group`'s. Mutant ML6 |
| `crossing-wraps.chiral:15-16`, `:55-57` | three close blocks, each peeling its cap and calling `nb-sys-close`; three rows repointed | the comment states the shared wrapper cannot say which crossing a call made; `cw-entry` already names each crossing | agrees: the comment is corrected when the rows are repointed |
| `erase.chiral:157-202` `prim2lib-table`; `crossing-wraps.chiral:22-80`; `compile-emit.chiral:463-466` | six `prim2lib-table` rows and three `crossing-wraps` rows repointed at the library's rewrite (§10) | program images link the `TIFn` constants until they are deleted, and the nine labels the repointed rows name (`nb-adopt-fd`, `nb-backend-open`, `nb-be-base`, `nb-seal-arr`, `nb-seal-bytes`, `nb-seal-harr`, `nb-sock-close`, `nb-lsock-close`, `nb-fd-close`) have no constant | constrains: the repoint lands at step 5 with the constants' deletion, and J's library rows, which cannot read zero while `nb-id` stands under eight rows, go live there. Until then a new block is admitted and, in the compiler's closure, emitted by question 2's skip |
| the callers of `adopt-fd`; this run's probe | `E199`'s `send-badfd` "moves to an unopened non-negative descriptor, which keeps the row's reading" (§10) | the probe: `send-badfd` at `-1`, at `1000000` and at `2147483647` each exit 42 under HEAD's compiler; `adopt-fd -1` then `fd-close` exits 7. `2147483647` exceeds `fs.nr_open`'s ceiling, so no process holds it on any host; shredtower's `ulimit -n` reads 524288. Every other caller passes a non-negative constant (`tools/test/linear-mint.sh:253-262`, `profile-target.sh:137`, the punch samples), a descriptor its caller tested (`e263`, `e266`, `e257`, `e338/accept-emfile`, `e339`), a successful open (`gate-judge.chiral:83-95`, `scriba/file-io.chiral:37-39`, `shilpa/tools-fs.chiral:30-32`, `e241/common.chiral:33-35`, the two `prapanca` conformance samples, `e124_adopt_roundtrip`), an `fcntl` duplicate of fd 1 (`e199`, `e338`), or is compiled by no phase (`e170_port_zeros.prog:93-94`) | agrees: the fixture moves to `2147483647` with its header and `prog/gate-send-fd.chiral:169`'s row text, reading 42 on both sides of step 5; the census is re-taken at step 0 |
| `check.chiral:169-180` `ck-app`; `compile-back.chiral:65-71` `prim-table` | the address arm over `add`, `sub`, the comparisons and `band` | a prim's type is one `TalSig` per name (`tck-sig-assoc`); `<i` is `(I64 I64) -> Bool` | constrains: the address rules are an arm in `ck-instr`'s `i-prim` case, tried before the table when an operand is `tt-addr` or `tt-raw`; no arm reads a `tt-kres` |
| `check.chiral:270-272` `i-sget` | no load mints an address but `i-rget` at `sw64` from a `tt-raw` base | the arm binds `dst` at its annotation unchecked | constrains: the arm refuses `ty` at `tt-addr`, `tt-raw` or `tt-kres`. Row A17 |
| `check.chiral:175` `ck-app`'s `tys=?`, `:311-316` `t-ret` | the non-returning `i-sys` takes the block's declared result (B4) | a call to a block is typed at its one declared result | constrains: the twins above |
| `compile-emit.chiral:463-466` `emit-elf-m`; `compile-back.chiral:433-437` | J at emit; under D2 the constants erased and appended | `emit-elf-m` receives `NFn`s with no types and no data environment; the lowered `TalSig`s and the datas exist in `back-program-x`; the library is prepended (`:466`) | constrains: J and the library's erasure sit in `compile-back`; `emit-elf-m` takes the erased library, and its three callers (`compile-all.chiral:51`, `prog/zero-subject.chiral:96-99`, `prog/e273-i64str-subject.chiral:50-52`) pass it, with the fourth step 1 adds (`prog/e410-kres-subject.chiral`, row F5) |
| `compile-all.chiral:34-51` | the reader runs in the front half | `front-load`, `front-round`, `back-program-x`, `emit-elf-m`; admission needs the `Sig`, the `CEnv` and the registry together | constrains: admission is called from `ca-round` and answers the admitted `TFn`s beside the lowered ones |
| `lib/module/loader.chiral:284-304`; `kernel.chiral:116`, `:251`, `:265` | B2 and B3 extend the crossing refusal | each finished `Sheet` lands in `sig-sheets`; an unannotated module gets none | constrains: B2 and B3 read `sig-sheets` at admission; `loader.chiral` is not edited |
| `erase.chiral:50-56`, `:93-98`; `E300 SPEC:27-31`, `:41` | B5's datas at their declared field types | `E300`'s `hdecl-dctors` projects every field as `tt-word` | constrains: a reader from `Sexp` to `TalTy` reads the pin text, or one of `E300`'s four internal texts, at its field types where the program lacks the declaration |
| `tools/test/tal-check.sh:85-87`, `:402-412` (G18) | `check.chiral` joins the closure (question 10) | G18 asserts `def ck-prog` is absent from the compiler blob; the script is unregistered | constrains: step 2a inverts G18; registering the script is `enforcement/N8`'s |
| `tools/test/n-ary-return.sh:127-128`, `diag.sh:260` | none named | three needles read `check.chiral`'s `t-ret` arm, `ck-app`'s count test and `tck-err`'s declaration | constrains: steps 1, 2a and 2b leave those three lines' text as it is |
| `compile-back.chiral:236-275` `lower-pool`; `E363 SPEC:78`, `:410` | a block is its text | `lower-pool` folds every `TFn` in its pool; `E363`'s S step rewrites a failed callee seat there | constrains: admitted blocks never enter `lower-pool`. Mutant ML7 |
| call edges and depths (the probe) | the library rewritten one file per step | `bytes.chiral` calls itself; `sys.chiral` calls `bytes.chiral`, itself and `nb-start-sp`; `sys-linkage.chiral` calls `sys.chiral`. 92 `sys.chiral` functions at depth 1 or less; the pool's `nb-pool-write`, `nb-pool-read`, `nb-pool-close` sit at 1 and `nb-pool-zero` at 0, `nb-pool-create` at 2; the arena's commit at 2 and grow at 3; one mutual pair, `nb-cgw-down` and `nb-cgw-pass` | constrains: the files go `bytes`, `sys`, `sys-linkage`. `sys.chiral` splits by depth with the pool's five together at the deeper step, since the record they share is minted in `nb-pool-create`: 88 functions, then 41 |
| `erase.chiral:343-349` | each wrapper returns its upper name's type | a `Unit` crossing's call is followed by `(n-con dst 0)` | agrees: the overwrite stays (§5) |
| `E346 SPEC:142-182`, `:199-275` | B4 and B11 rest on `E346`'s facts | `E346` step 1 marks every access open; step 2 holds F1 to F12 and the weakening (commits 2a and 2b) and the walk state at every site; step 3 is the access rule and judge E1; step 4 waits on `E319`; steps 5 and 6 wait on this element. B4's extents and B11's floor read the walk's facts at the `i-sys` or `i-mint`, not step 5's per-access summary `tck-fn-acc` (`E346 SPEC:288`), and no block of this element holds a proved access before `E346` step 6 | constrains: steps 2b and 4 of this element follow `E346` steps 1 and 2; step 3's access rule is read by none of them, so it lands in either order. `E346` step 5 follows this element's step 5 (its Q15 sits in J's library rows, narrowed by the revisit R3 names) and `E346` step 6 follows `E346` step 5 |

| B9, `E334 SPEC:157`, `:304-476` | `bc-named` read by `E334`'s image table, encoders and checker | the table is `E334` step 3, encoders step 4, checker step 5 | constrains: until step 6, B9 admits `bc-own` alone and refuses `bc-named` naming the wait (row A25) |
| `sys.chiral:3444`, `:3516`, `:3646` | every boxed case types | six boxed cases over one-constructor data | agrees: each is exhaustive under `ck-term` once `E300`'s declaration names its type |

- **Constraints carried into §3:** six `Instr` arms and one `TalTerm` arm in every walk;
  the `tt-word` exclusion for the three new types; the register supply through erasure and
  `t-kres`'s one-case erasure; the representation read off the count, and B10's two-field
  floor; the carrier relation over `CEnv`'s names; `CEnv`'s two fields at 26 lines; B10
  over `sig-latoms`, the empty datas and the pins; `nb-unpack32`'s closed result behind
  the three loaded descriptors' mints, with J's result arm, the block's type on the left,
  under the revisited Q15 and J (R3, discharged); the two raw copiers at their typed entries and the pool's
  overflow-free tests; the five non-returning result types; the
  repoint and J's library rows at step 5; `send-badfd` at `2147483647`; the address arm in
  `i-prim`; `i-sget`'s refusal; J and the library's erasure in `compile-back`; admission
  from `ca-round`; B2 and B3 over `sig-sheets`; B5's typed datas; G18 inverted; the three
  needles kept; blocks outside `lower-pool`; the file order and the depth split with the
  pool together; `bc-named` refused before step 6; `E346` steps 1 and 2 before steps 2b
  and 4.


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
  (`pin-decl`, the four internal texts); `E346` steps 1 and 2 (commits 2a and 2b) before
  steps 2b and 4, and `E346` step 4 only where `E319` has landed. Steps 1, 2a and 3 read no
  fact and may land before `E346`; whichever of step 1 and `E346` step 2 lands second
  rebases the other's edits to `tal-ty=?`, `ck-args` and `ck-term`'s `t-kres` arm. Step 6
  also waits for `E301` steps 4 and 5 and `E334` steps 4 and 5. Built: `E383`
  (`4e744209`), `E392`.
- **Revisits before step 4a (R3, §2), discharged:** `E346`'s revisit (LE-50) narrowed Q15
  (`LE64.md:388`, `E346 SPEC:298-299`) to parameters and to `tt-len` and symbolic `tt-rng`
  results, so a closed `tt-rng` result F10 proved stands on a block J binds; its step 5
  rows B5 and B8 to B11 carry it, B9 (a symbolic result refused at J) where `E363`'s F10e
  has landed. `LE56`'s revisit (LE-51) amended J (`LE56.md:495-496`, `:501`): the block's
  type on the left at every position, a result by `tal-sub?` and only a closed `tt-rng`
  among refined results, a parameter by `tal-ty=?`. Step 4a, every later step and J's
  result arm (step 3) no longer wait on a verdict; each rests on `E346`'s commit 2a, which
  builds `tal-sub?` and the refined arms, as steps 2b and 4 already do.

- **Either order:** `E319`, `E336`, `E363`, `E393`, `E408`, `E412`, and the element
  `lowering-and-emit/LE99` mints. Whichever lands second adds the other's arms (`tt-lin`,
  `t-cont`, `t-jump`; `tt-sec`; `tt-ghost`, `tt-ix`, `i-ghost`, `i-gcopy`; `tt-var` and
  the type arguments) to the reader and to every walk in §2, and types the other's hand
  functions (`E393`'s four, `nb-pool-zero` among them; `E408`'s crossing routine;
  `E412`'s `nb-pack8`). If `E363` step 3 has landed, row L9 also reads its S step.
- **After this element:** `E346` steps 5 and 6, after step 5 here; `E369` both steps,
  reading step 5's `lib-sigs`.
- **Re-taken by name at the base:** every target in §2; a moved line is re-pinned, never
  re-decided. The census is re-run with the archived walkers: functions, callees, the
  twelve and their 164 sites, the depths, the non-returning callers and result types, the
  carrier rows (`carriers.py`), the descriptor mints and the facts behind each, and every
  caller of `adopt-fd`, with every caller of `nb-unpack32` and the register each result
  reaches.
- **Phase 199,** re-grepped as `Phase 199`, `phase 199` and `run_phase 199` across
  `tools/test/run-tests.sh`, `docs/elements/specs/`, `docs/arcs/parts/` and `.planning/`.
  At `2d22e083` the highest claim is 198 (`E408`) and 199 is this SPEC's alone. If 199 is
  taken, use the next free number and state it in step 1's commit.
- **Baselines,** on shredtower at the base: the suite's summary line; Phases 37, 58, 59,
  61, 65, 66, 70, 71, 95, 100, 132, 135, 136, 177 and 191 at their pins;
  `tools/test/opt-census.sh`'s `1549/353/1196`; the audit's two pool fixtures
  (`pool-read-neg.prog` at 135, `pool-write-wrap.prog` at 139,
  `records/probes/session-5ac3cc62-e410-audit.tar.xz`), copied to
  `tools/test/samples/e410/`; every corpus ELF; a per-label listing of
  every library routine through `lib/lowering/listing/mach.chiral`, saved as
  `tools/test/samples/e410/lib-listing.base`; the self-compile's time and peak, and e126's
  compile time; which corpus blobs and which compiler-closure calls reach a row step 5
  repoints; and J's library census before the rewrite, a probe over the converter's
  faithful typing (step 4) counting rows whose block signature fails J's meet (the block's
  type on the left, results by `tal-sub?` closed only, parameters by `tal-ty=?`), its count quoted in step 5's commit.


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
    `i-mint` and `i-peel` by the carrier rows, their sources met through `ck-args`, so
    `E346` step 2's `tal-sub?` reaches a mint whose source holds a fact (§2, the
    descriptor row); `ck-term`'s `t-kres` (`ok` at `k`, `err` at
    `tt-i64`); the `i-sget` refusal. Its `i-sys` arm answers
    `tck-err "sys: admission's (E410 step 2b)"` until step 2b. The 26 `(cenv ` lines pass
    `nil` for the new field.
  - `upper/optimize.chiral`, `eval.chiral`, `upper/eff-lower.chiral`, `compile-back.chiral`
    and `prog/optimizer-census.prog`: the arms of §2.
  - `prog/e410-kres-subject.chiral`, row F5's run leg: it erases a hand-built `TFn`
    taking one word, `t-kres` over it with `ok` returning 1 and `err` 0, and emits it by
    `emit-elf-m` under an entry that calls it at -4096, -4095, -1 and 0 and exits with
    `8a + 4b + 2c + d` of the four answers.
- **Agreement:** `C1 == C2`. Nothing produces the forms, so no emitted byte moves.
- **Gate:** Phase 199 registered with rows F1 to F7 and mutants MW, MX, MKE.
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
- **Gate:** rows A1 to A6, A16 to A23, A25, A28, A29, A31 to A34, A38, A39, P1, L9;
  mutants M1, M2, M3, M5, M6, M7, M9, M10 (A31 to A33), MR, MC, MS, ML7. A24 waits for
  step 6, since before it every `bc-named` record takes A25's refusal; A30 waits for
  step 4b1, the first library row it duplicates.
- **Size:** about 690 lines.

### Step 2b: the sys face, B4 and B11 (after `E346` steps 1 and 2)

- **Target:**
  - `CEnv`'s registry field, at the 26 lines; `E346`'s walk state carries the label.
  - `ck-instr`'s `i-sys` arm, the result per row: `tt-i64`; `tt-kres tt-raw` for a row of
    result kind `raw` (`mmap`); the block's declared result for `exit_group`.
  - B4's kinds `int`, `raw`, `path`, `cell e` and `out-cell e`, extents judged from the
    facts `E346`'s walk holds at the `i-sys`, by its entailment over F2, F3, F5 and F11
    (not `tck-fn-acc`, which is `E346` step 5's); a parameter-borne
    cell, offset or extent proves nothing without a declared entry range; `E76`'s label
    and number at admission. A `tt-kres` meets no kind.
  - B11 in `E346`'s walk: an `i-mint` at a `cr-word tt-i64` row takes a source whose facts
    hold a floor of 0 at the mint, from a compare's branch (F5) or a callee's closed
    result (F7), never from a mask; an `i-mint` at a `cr-rec` row takes each `tt-raw`
    field from a `tt-raw`.
  - `target-linux.manifest`'s `sys-row` gains its argument kinds, its extent column and its
    result kind, about 55 row edits, `mmap` at `raw`, with `sys-check.chiral`'s reader
    extended; `ck-tiprog` keeps its two bindings at emit.
- **Agreement:** `C1 == C2`.
- **Gate:** rows A7 to A15, A26, A27, A35 to A37, B4F2, B4F3, B4F5, B4F11, P2; mutants
  M4a, M4b, M4F2, M4F3, M4F5, M4F11, M11, MKR, MKB.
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
  with the block's parameters and results: count first, then position by position with the block's type on the left, a
  parameter `pb` against the upper name's `pu` by `(tal-ty=? pb pu)`, `tt-str` and `tt-bytes` one cell, a carrier meeting a carrier of its own name
  alone. The order is load-bearing: `tal-ty=?`'s `tt-word` arm answers true for any right side (`check.chiral:68-77`) and `term->ntalty` lowers an arrow or a type variable to `tt-word` (`compile-front.chiral:80-81`), so the upper type on the left would pass a refined block parameter under an upper arrow (row J9, mutant MJO). `tt-addr` meets no upper type; `tt-raw` and `tt-kres` meet an upper `I64` only at a
  `crossing-wraps` row, so at a program extern they are refused. The placement: every
  `i-mint` at carrier `X` in a program block stands only where each extern binding the
  block has a result holding `X`, in its type or in a field of a data it names, followed
  through the declarations; a mint no extern binds, or bound under a result not holding
  `X`, is refused naming the block, `X` and the row. A mismatch names `u`, the block, the
  position and both types.
- **J's result arm** (R3; the revisits of step 0 discharged; lands in whichever of this step and step
  2b lands second, since `tal-sub?` and the refined arms are `E346`'s commit 2a): a result `rb` holds against the upper name's `ru` when
  `(tal-sub? rb ru)` and, among refined types, only as a closed `tt-rng`, one whose `Constraint` holds no symbolic fact; so a closed `tt-rng` result meets the lowered upper `I64`, and every other refined result, which `tal-sub?` alone admits at `tt-i64` (`LE64.md:405-408`), is refused naming the position. `tal-sub?` refuses a refined type against `tt-word` in either direction, so a result under an upper arrow needs no further clause.
  Before `E363`'s F10e, `tck-sig-wf` refuses a `tt-len` or symbolic result at admission first (`E346`'s rows R15, R16, B10), so the clause is reached at J by a symbolic result after F10e, `E346`'s row B9 and its mutant; a `tt-len` result keeps `tck-sig-wf`'s refusal and this clause's behind it.
  Parameter positions stay under `(tal-ty=? pb pu)`, whose refined arms answer false against every type, Q15's
  parameter half by construction (rows J8, J9).
- **Agreement:** `C1 == C2`.
- **Gate:** rows J1, J3 to J6, P4; mutants MJ, MJM; with the result arm, rows J7, J8, J9 and
  mutants MJR, MQ, MJO.

- **Size:** about 180 lines.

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
non-returning twins; the path callers through `nb-cstr`; `nb-unpack32`'s closed result; the
raw copiers and the pool's tests; and §10's rewrite as §2 constrains it.
 Each module declares `(module ... (cat B) (alt lower))`, `id.chiral` `(cat A)`. Each
carrier row lands with the first block that mints or peels its carrier.

- **4a: `bytes.chiral` and `id.chiral`.**
  - Scope: 46 functions; `nb-unpack32` declaring its closed result `tt-rng [0,
    4294967295]`, which F10 proves in the block (§2); `nb-cstr`; `nb-id` moved to
    `lib/lowering/lower/id.chiral` and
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
  - Gate: rows L1, L2, L3 and L8 over the typed set, K3; mutants ML1, ML2, ML5, ML9.
  - Size: about 1,290 lines.
- **4b1: `sys.chiral`, call depth at most 1, the pool apart.**
  - Scope: 88 functions, every one-syscall helper among them (`nb-sys-mmap` handing its
    `tt-kres tt-raw` on unread, `nb-sys-munmap` and `nb-sys-mprotect` at `raw`); the rows
    `Fd`, `Sock`, `LSock` at `cr-word tt-i64` and `Env` at `cr-word tt-raw`; `nb-env-open`
    minting `Env`; `nb-sys-socketpair` minting both `Sock`s from `nb-unpack32`'s two
    results, whose closed range gives B11 its floor;
    `nb-sock-connect-in` and `nb-sock-accept` minting in the compare's branch; `nb-poll2`,
    `nb-sock-send`, `nb-sock-recv`, `nb-time-mono`, `nb-sleep-ms` and `nb-env-close`
    peeling or handing back their caps; `nb-sock-close`, `nb-lsock-close`, `nb-fd-close`.
    `nb-sys-winsz`, `nb-sys-tcgets` and `nb-sys-ptsno` renumber.
  - Agreement: `C1 == C2`.
  - Gate: rows L1, L2, L3 and L8 re-read over the added blocks, K1, A30 (the `Fd` row
    now the library's); mutants MK, ML8, M10's A30 leg.
  - Size: about 1,950 lines.
- **4b2: `sys.chiral`, call depth 2 and over, and the pool.**
  - Scope: 41 functions, `nb-cgw-down` and `nb-cgw-pass` together; the pool's five on the
    `Pool` row at `cr-rec (tt-raw tt-i64)` (`nb-pool-create` splitting `mmap`'s word by
    `t-kres`, minting the record in `ok` and `Fd` in the memfd's branch, every failure arm
    on its non-returning block; write, read and close peeling it; `nb-pool-zero` by
    `i-rput`); `nb-rcopy-in` and `nb-rcopy-out`; the arena (`nb-arena-commit` and
    `nb-arena-grow` over the raw slot at `sw64`, the round-up by `band`); `nb-sock-connect`,
    `nb-sock-listen` minting in the compare's branch; `nb-sock-recv-fd` minting `Fd` from
    `nb-unpack32`'s result; `nb-env-view` peeling `Env`. The raw copiers at the entries §2
    gives, and the pool's three tests on `off`, `len` and `size - off` before any copy,
    each failing arm on the non-returning block at its result type. Six renumber: `nb-argv-fill`,
    `nb-scan-nul`, `nb-pkt-argc`, `nb-pollfd-fill`, `nb-pollfd3-fill`, `nb-spawn-in-pty`,
    74 sites in `sys-lib` with 4b1's three.
  - Agreement: `C1 == C2`. The arena is in the compiler's closure, so its own image moves,
    identically in `C1` and `C2`.
  - Gate: rows L1, L2, L3 and L8 re-read over the added blocks; mutant ML6; K4, K5 and
    K6 wait for step 5, when program images first link the typed pool.
  - Size: about 2,830 lines.
- **4c: `sys-linkage.chiral`, and J's library census as a report.**
  - Scope: the four wrappers return their upper names' types; `cw-entry-fn` builds each
    entry at its crossing's lowered type, admitted by B5. J's census over every
    `prim2lib-table` and `crossing-wraps` row, `nb-heap-allocated` against
    `x64/mach.chiral:572-588` and `nb-arena-grow` against `:552-566`, is printed with
    every mismatch named and gates nothing; the mismatches are the rows step 5 repoints and
    any the census names.
  - Agreement: `C1 == C2`.
  - Gate: rows L4, L5.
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
  move; `adopt-fd` of a negative word now exits 247, and the pool's two wrapped or
  unsigned bounds exit 234.
- **Gate:** rows J2, L3 over the delivered list, L7, K2, K4, K5, K6, X1; mutants ML5
  re-read, MP1, MP2.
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
- **Gate:** rows P3, L6, A24, A25 flipped to an accept; mutants ML3, ML4, ML2 re-read at
  L6.

- **Size:** about 120 lines.

**Order against `E346`.** `E346` steps 1 and 2, then this element's step 2b, whose B4 reads
F2, F3, F5 and F11 at the `i-sys` and whose B11 reads a floor of 0 at the mint (F5 at a
compare; F7 installing `nb-unpack32`'s closed result, which F10, F11 and F12 prove); step
4's library rests on both. `E346` step 3 is read by no step here and lands in either order.
The revisits of `E346`'s Q15 and `LE56`'s J (step 0) are discharged (LE-50, LE-51).
This element's step 5, then `E346` step 5 (its Q15 at J, as narrowed), then `E346` step 6.
Steps 1, 2a, 2c and 3 read no fact; J's result arm in step 3 reads `tal-sub?` and lands
with whichever of step 3 and step 2b comes second.

**Where it splits.** If the session wants two elements, the cut is after step 3. The first
holds the forms (`t-kres`, the carrier rows, `i-mint`, `i-peel` among them), the reader,
admission B1 to B11, the program route and J for program externs with the mint placement,
gated by fixtures, J's result arm among them; its step 2b waits on `E346` steps 1 and 2 and
its result arm on `E346`'s commit 2a. The second holds steps 4 to 6: the library,
`nb-unpack32`'s closed result, `send-badfd`'s move, the pool's tests, the repoint, J's
library rows and the three exits that move. The cost is the design's §6 coupling: §10's
forms have their only real consumers in the library (the pool, the arena, the seven
descriptor rows), so the first element ships them proved by fixtures alone. To recover that
proof before the first element closes, its last commit carries the converter's dry run, on
a scratch tree holding steps 1 to 3, over all 179 functions: each typed, admitted by B1 to
B11, its refusals counted and named, the count zero or each refusal a row of the second
element, the log archived. Before step 3 nothing can type a block, so no earlier dry run
exists. Inside the element, 4b1 and 4b2 are the largest commits, and each lands alone.


## 4. Conformance gate

- **Baseline:** Phase 199 absent; the suite at its step-0 summary line; the phases listed
  in step 0 at their pins; `opt-census.sh` at `1549/353/1196`; `lib-listing.base`.
- **Named phase:** Phase 199, "checked lower-level blocks, the hand library among them
  (E410)": `tools/test/lower-blocks.sh`; the judge `prog/gate-lower-blocks.chiral`, which
  imports `block-read`, `block-admit` and `block-join` and prints one verdict per fixture
  blob; the subject `prog/e410-blocks-subject.chiral`, importing the three library modules
  and `id.chiral`; the erasure subject `prog/e410-kres-subject.chiral` (F5); fixtures under
  `tools/test/samples/e410/`. Every name is free at HEAD.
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
      to `ok`, -4095 and -1 to `err`; and the erased form run: `e410-kres-subject`'s image
      exits 9 (-4096 and 0 to `ok`, -4095 and -1 to `err`), so each edge of the window is
      read off emitted code.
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
    - A23: a `bc-own` block whose `TFn` carries `cv-known` (B9's `callconv` match). A24
      (step 6): a `bc-named` record with two arguments in one register (B9, `E334`'s
      judge). A25: before step 6, `bc-named` refused naming the wait.
    - A26: a `tt-kres` compared with an integer (the address arm). A27: a `tt-kres` passed
      at a `raw` argument (B4).
    - A28: a `t-kres` in `(cat A)` (B3). A29: an `i-mint` in `(cat A)` of a fixture
      porttype whose row is `cr-word tt-raw` (B3).
    - A30 (step 4b1): a program's carrier row for `Fd`, the library's row counted first
      (B10). A31: two rows naming one type (B10).
      A32: a row naming a data with constructors (B10). A33: a row at `tt-word` (B10).
      A34: a `cr-rec` of one field (B10).
    - A35: a descriptor minted from a parameter no fact bounds (B11). A36: one minted in
      the true branch of `w <i 0` (B11). A37: a `cr-rec` mint whose `tt-raw` field comes
      from `band` of a `tt-addr`, refused at the address arm before B11 reads it.
    - A38: a fixture porttype with its own row, passed at a `tt-word` parameter and read
      back inside a block (B5).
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
    - K5 (step 5): `pool-read-neg.prog` (a length of -1) exits 234, where step 0's
      baseline reads 135.
    - K6 (step 5): `pool-write-wrap.prog` (offset 2^63 - 1, one byte) exits 234, where
      step 0's baseline reads 139.
  - **J:**
    - J1: an extern `(-> Str I64)` over a block taking `tt-i64` refused naming position 0.
    - J2 (step 5): the census over the library's rows prints zero beside the step-0 count.
    - J3: a `tt-raw` result at a `prim2lib-table` row, and a `tt-kres` result at a program
      extern, refused.
    - J4: `tt-addr` at any row refused.
    - J5: a mint in a block bound to a row whose result does not hold the carrier.
    - J6: a mint in a block no row binds.
    - J7 (with the result arm): an extern `(-> I64 I64)` over a block declaring a closed
      `tt-rng [0, 255]` result, F10 proving it from `band` with 255, admitted and run, exit 42 (`(tal-sub? rb ru)`, the result closed).
    - J8 (with the result arm): the same extern over a block declaring a `tt-rng [0, 255]` parameter, refused naming position 0 (Q15's
      parameter half: `(tal-ty=? pb pu)`'s refined arm answers false).
    - J9 (with the result arm): an extern `(-> (-> I64 I64) I64)` over a block declaring a `tt-rng [0, 255]` parameter at position 0, refused naming position 0 (the operand order: the arrow lowers to `tt-word`, whose arm answers true from the left).
  - **L (library):**
    - L1: every library block admitted, the count printed: 179 at HEAD, plus `nb-cstr`,
      the six labels beside `nb-id`, the three close blocks, the two raw copiers, the
      twins and the base's additions.
    - L2: the walker reads zero redefinitions over the typed library; the twelve named
      with their blocks, the four former type changes reading one type per register.
    - L3: each label's listing equals `lib-listing.base` except the labels in
      `lib-listing.moves`, each with its cause: renumbered frame, wrapper result, twin,
      cell-taking helper, `nb-cstr`, poll guard, sendall entry, raw form, pool record,
      raw copy, the pool's tests, close block, `nb-id`'s split. From step 4a it reads each
      added block's erasure beside its constant's base listing; at step 5, the delivered
      list.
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
    - L9: a block holding a constant pair `fold` would collapse erases to the erasure of
      its text, untouched by `lower-pool`; where `E363` step 3 has landed, its declared
      seat also survives the S step.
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
  | MKR | the address arm reads `tt-kres k` as `k` | A26 compiles |
  | MKB | B4's `raw` kind reads `tt-kres tt-raw` as `tt-raw` | A27 compiles |
  | M11 | B11's floor test dropped | A35, A36 compile |
  | M10 | B10 dropped | A31 to A33 compile; from step 4b1, A30 |
  | MR | B10's two-field floor dropped | A34 compiles |
  | MK | `t-kres`'s erasure tests no window, every word `ok` | K1 exits 1 where it read 234; F5's `eval` leg stays green, so the conviction is the erasure's |
  | MX | `erase-fn-code` writes the `TFn`'s `nregs` | F5 red, the `NFn`'s count short by five |
  | MKE | `t-kres`'s erased lower constant -4096 made -4095 | F5's run leg exits 13 where it read 9 |
  | M3 | B3 dropped | A5, A6, A28, A29 compile |
  | M1 | B1 admits a `let` | A1 compiles |
  | M2 | B2 dropped | A3, A4 compile |
  | M6 | B6 dropped | A19 to A21 compile |
  | M7 | B7 dropped | A22 compiles |
  | M9 | B9's `callconv` match dropped | A23 compiles |
  | MW | `tt-addr` related to `tt-word` | F2 red; from step 2a, A18 compiles |
  | MS | `i-sget`'s refusal dropped | A17 compiles |
  | ML1 | one constant altered in a block outside the moves file | L3 red naming it |
  | ML2 | one of the twelve given back one reuse site | L2 red naming block and site; at step 6, L6's pin red |
  | ML3 | one library label struck from the label map | L6's placed count one short |
  | ML4 | the refusal list emptied before it is returned | P3 reads no entry |
  | ML5 | the skip dropped | L1's subject fails at `first-dup-go` |
  | ML6 | the twin at `tt-raw` collapsed into `nb-arena-fail` | L1 refused at `nb-arena-commit`'s `t-ret` |
  | ML7 | admitted blocks routed through `lower-pool` | L9 red, the pair folded |
  | ML8 | `nb-unpack32`'s declared result widened to `tt-i64` | L1 refused naming B11 at `nb-sys-socketpair` (step 4b1) and at `nb-sock-recv-fd` (4b2) |
  | ML9 | `nb-unpack32`'s declared result narrowed to `tt-rng [0, 2147483647]` | L1 refused naming F10 at `nb-unpack32`'s `t-ret`, so the closed fact is proved, never assumed |
  | MJR | J's result arm meets by `(tal-ty=? rb ru)` | J7 refused at position 0's result; at step 5, J2 names `unpack-u32` |
  | MQ | J meets parameter positions by `(tal-sub? pb pu)` too, the block's type still on the left | J8 compiles; read with the upper type on the left it would survive, `(tal-sub? (tt-i64) (tt-rng c))` being false |
  | MJO | J reads the upper type on the left at every position, `(tal-ty=? pu pb)` and `(tal-sub? ru rb)` | J9 compiles; J7 refused at position 0's result |
  | MP1 | `nb-pool-read`'s `len <i 0` test dropped | K5 leaves 234 |
  | MP2 | the pool's bound written `size <i off + len` | K6 leaves 234 |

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
- **Discharged before step 4a (R3):** `E346`'s revisit (LE-50) narrowed Q15 to parameters
  and to `tt-len` and symbolic `tt-rng` results; `LE56`'s revisit (LE-51) amended J, the block's
  type on the left, results by `tal-sub?` closed only, parameters by `tal-ty=?`.
- **Follow-on:** `E346` steps 5 and 6; `E369`; owed rows (5) and (6) of the design's §6
  (the `rd-packed-cert.md:40-43` amendment, the `emitted-speed/X19` revisit against
  `:788`).
- **Prior art:** FD-14 (TAL's register file and heap record, the record witness's ground;
  WebAssembly's validation at load), FD-175 (proof-carrying code), FD-202 (Jasmin,
  regalloc2's operand constraints), FD-214 (the eBPF verifier's size argument against its
  memory argument for B4's extents, and its typing of a helper's error-or-size result with
  `-MAX_ERRNO` as the floor at `LXBPFVERC:10196-10197`, which `t-kres` follows, and which
  is also the precedent for `nb-unpack32`'s closed result: a callee's result range fixed
  once and installed at every caller). The audit's queries: `records/findings.md` for
  `refine_retval`, `retval_range` and `zero-extend` found FD-129 (x86's zero-extension of a
  32-bit write, not a routine's result) and nothing else; a typed result range on a runtime
  routine in TALx86, DTAL or CompCert's builtins stays owed with `LE77.md`'s R5. Queries
  run again at `2d22e083`: `records/findings.md` for `MAX_ERRNO`, `rustix`,
  `__syscall_ret`, `IS_ERR_VALUE` and `OwnedFd` returned nothing (FD-255 the last row).
  Owed, unpinned, as §10 states: Linux's `include/linux/err.h` (`MAX_ERRNO`,
  `IS_ERR_VALUE`), musl's `__syscall_ret`, rustix's owned-descriptor returns, Go's
  `syscall` errno split; the `fs.nr_open` ceiling this SPEC rests `send-badfd`'s
  descriptor on (`fs/file.c`'s `sysctl_nr_open_max`); and the kernel's statement that a
  descriptor it writes into `socketpair`'s `sv` or an `SCM_RIGHTS` array is a non-negative
  `int`, which B11 does not need (the floor is the read's) and which a tighter descriptor
  range would. The design's `asm`

  operand-constraint shapes stay owed.
- **Related:** [[arcs/lowering-and-emit-arc]] `LE41` (`E300`), `LE51` (`E330`), `LE52`
  (`E319`), `LE54` (`E334`), `LE55` (`E336`), `LE59`, `LE64` (`E346`), `LE65`, `LE68`
  (`E363`), `LE72` (`E369`), `LE80` (`E383`), `LE84` (`E392`), `LE94` (`E412`), `LE99`;
  [[arcs/emitted-speed-arc]] `X19` (`E301`); [[arcs/enforcement-arc]] `N8`, `N15`, `N70`
  (`E262`), `N74`, `N75`; [[arcs/chirality-machine-arc]] `CM7`, `CM10`, `CM15`;
  [[arcs/syscall-custody-arc]] `SC4`, `SC8`; [[arcs/memory-discipline-arc]] `M15`, `M16`;
  `E199` (`send-badfd`); [[banks/attack-position]]; [[working-discipline]].

## Audit, 2026-11-22 (SPEC level)

Run by `pipeline-audit` at HEAD `6055d016` (`git diff --stat 2d22e083 6055d016 -- lib prog
tools/test/run-tests.sh` is empty; Phase 199 still unclaimed), against the directions at the
end of `docs/arcs/lowering-and-emit-arc.md` (`records/author-calls.md:812`) and
`records/author-calls.md:821`. Probe on shredtower through `tools/contain/remote.sh -c HEAD`
(rc 0, peak 25 MB under 3072), sources and logs in
`records/probes/session-5ac3cc62-e410-audit.tar.xz`: `e120_pool_roundtrip` exits 42;
`pool-read 4096 p 0 -1` dies by SIGBUS (135) in `nb-copy`'s loop, which stops at `n = 0`
alone; `pool-write 4096 p (2^63 - 1)` of one byte dies by SIGSEGV (139), the end wrapping
past `size < end`; `unpack-u32` of four `0xff` bytes reads `4294967295`, a zero-extended
word.

**Verdict: PASS, 19 fixes, no FLAG.** The revisits R3 names are pipeline steps, settled in
direction by `:812` and `LE77.md` §2's argument, and step 0 orders them before J's result
arm and step 4a.

Fixes:

1. **The descriptor reads (R3).** The `band` before the three mints made each word look
   proved and left `nb-unpack32`'s result untyped. Replaced by a closed `tt-rng [0,
   4294967295]` result on `nb-unpack32`, proved in the block by F12, F11 and F10 and
   installed at every caller by F7; B11 reads floor 0 from it (§2, steps 2b, 4a, 4b1,
   4b2, the order paragraph).
2. **The revisits it needs,** named in step 0 and §5: `E346`'s Q15 (`LE64.md:388`, `E346
   SPEC:298-299`) narrowed to parameters and to `tt-len` and symbolic `tt-rng` results;
   `LE56`'s J (`LE56.md:494-498`) meeting results by `tal-sub?`.
3. **J's result arm** in step 3, with rows J7 (closed result accepted, exit 42), J8
   (refined parameter refused) and mutants MJR, MQ.
4. **`i-mint` and `i-peel` sources through `ck-args`** (step 1), so `E346`'s `tal-sub?`
   reaches a mint whose source holds a fact; under `tal-ty=?` a `tt-rng` source met no
   `tt-i64` row.
5. **B11's sources stated:** a compare's branch (F5) or a callee's closed result (F7),
   never a mask (step 2b). ML8 rewritten to widen `nb-unpack32`'s result; ML9 added,
   narrowing it so F10 refuses, which shows the fact is proved.
6. **The raw copiers typed:** `nb-rcopy-in` and `nb-rcopy-out` at entries `(i tt-rng [0,
   +inf))` and `(n tt-len k)`, looping while `i <i n`, so a negative count copies nothing
   and each cell access is provable for `E346` step 6.
7. **The pool's tests reset to safe:** `off <i 0`, `len <i 0` (read), `(size - off) <i
   len`, each to `nb-arena-fail`, none wrapping; §1's moved behaviours become three; rows
   K5, K6 against the probe's 135 and 139; mutants MP1, MP2; the fixtures in step 0's
   baselines.
8. **`t-kres`'s erasure run at its edges:** F5 gains a run leg through
   `prog/e410-kres-subject.chiral` (exit 9 over -4096, -4095, -1, 0) and mutant MKE; K1
   read only -22, mid-window. `emit-elf-m`'s fourth caller named.
9. **The `E346` order made exact:** steps 2b and 4 need `E346` steps 1 and 2, not step 3,
   which no step reads; B4 reads the walk's facts at the `i-sys`, not `tck-fn-acc`
   (`E346` step 5, after this element's step 5); `ck-term`'s `t-kres` arm joins the
   rebase.
10. **A23** was a `bc-named` row at step 2a, where A25's wait refusal answers every
    `bc-named` block, so M9 could never redden it; rewritten to a `bc-own` block carrying
    `cv-known`.
11. **A24** moved to step 6 for the same reason.
12. **A30** needs the library's `Fd` row, which lands at 4b1; moved there, M10's A30 leg
    with it.
13. **A29 and A38** named library carriers (`Env`, `Pool`) whose rows land at step 4;
    rewritten over fixture porttypes so they run at step 2a.
14. **MKR's A27 leg** read B4's kind test through the address arm, which it does not use;
    MKB added for A27.
15. **MW's A7 leg** removed: an integer at a `cell` seat is `tt-i64`, which MW does not
    touch.
16. **ML1 reddened L3, which landed at step 5**, after ML1's step 4a; L3 now reads each
    added block from 4a. ML5 moved to 4a, where the skip first runs, and ML6 to 4b2, where
    the twin lands.
17. **L9 and ML7** ran only where `E363` had landed; L9 now holds a pair `fold` collapses,
    so ML7 convicts on any base.
18. **The split:** "Step 0's converter dry run ... before step 1 lands" could not run, since
    nothing types a block before step 3; the dry run moves to the first element's last
    commit, on a scratch tree.
19. **Citations:** `compile-back.chiral:425-429` (`probe-pruned`) to `:433-437`
    (`back-program-x`); `bytes.chiral:59-61` to `:59-76`, the stop test at `:63`.

Prior art: FD-214's eBPF pin is also the precedent for a closed result range fixed at a
callee and installed at every caller; the queries are in §5, and typed result ranges of
runtime routines in TALx86, DTAL and CompCert stay owed with `LE77.md`'s R5.

Next step: the session dispatches the two revisits (`E346` Q15, `LE56` J). Steps 1, 2a,
2c and 3 less its result arm may build before they return.

## Audit, 2026-11-22 (SPEC level, the LE-51 rows)

Run by `pipeline-audit` at HEAD `033b680c`, bounded to the rows `LE56`'s J revisit moves
(LE-51 in `records/lowering-and-emit.md`; design §5a `:495-496`, `:501`, §6 `:668`, §11).
`git diff --stat 9c4dd147 033b680c -- lib prog tools/test/run-tests.sh` is empty. Every line
this run changed keeps its number, so the citations into this file from LE-50 and LE-51 hold.

**Verdict: PASS, 9 fixes, no FLAG.** Status stays `audited`.

The charter over the changed rows. Citation truth: `check.chiral:68-77` is `tal-ty=?`, its
`tt-word` left arm answering true for any right side; `compile-front.chiral:74` lowers `I64`
to `tt-i64`, `:79` a refinement to its base, `:80-81` a type variable and an arrow to
`tt-word`; `LE64.md:405-408` is `tal-sub?` (each refined type meets `tt-i64`, `tt-word` meets
neither); `E346 SPEC:210-214` is `tck-sig-wf` (no `tt-len` result, no symbolic `tt-rng`
result) and `:470` its rows B8 to B11. Code-forces honesty: the relation is LE-51's, carried
unchanged. Plan sizing: step 3 grows about ten lines. Residue: `E346`, `E363` minted.

Gate soundness, a modelled run, since `tal-sub?` and `tt-rng` are `E346`'s commit 2a,
unbuilt: a model of J's position rule (`tal-ty=?` as `check.chiral:68-77` holds it plus
commit 2a's refined arms, `tal-sub?` as `LE64.md:405-408` states it, upper types as
`term->ntalty` lowers them) compiled by the promoted `bin/chirality-bin` and run on
shredtower through `tools/contain/remote.sh -c HEAD` (rc 0, peak 17 MB under 3072): 20 of
20 checks hold, exit 0; a control expecting J9 admitted exits 4. Under the rule J1, J8 and
J9 are refused at position 0, J7 and P1 admitted, a `tt-len` and a symbolic result refused at
the result. MJR refuses J7 at the result; MQ admits J8 and leaves J9 refused; **MJO admits
J9** and refuses J7, leaving J8 and P1 as they were; the closed-only clause dropped admits both
refined results; MJ admits J1; MQ read with the upper type on the left leaves J8 refused,
which is LE-51's finding that MQ would survive that order. Sources and logs, no ELF:
`records/probes/session-5ac3cc62-e410-j.tar.xz`.

Fixes:

1. **Step 3's target states the operand order:** the block's type on the left, a parameter
   by `(tal-ty=? pb pu)`, with the reason (`check.chiral:68-77`, `compile-front.chiral:80-81`);
   size 170 to 180 lines.
2. **The closed-only clause** in step 3's result arm: one clause admits a refined result only
   as a closed `tt-rng`, folding the `tt-len` and symbolic refusals; before `E363`'s F10e
   `tck-sig-wf` refuses both first (`E346`'s R15, R16, B10), so the clause is reached at J
   by a symbolic result after F10e, `E346`'s B9 and its mutant, which this file does not copy.
3. **Row J9:** an extern `(-> (-> I64 I64) I64)` over a block with a `tt-rng [0, 255]`
   parameter at position 0, refused naming it; in step 3's gate.
4. **Mutant MJO:** the upper type on the left at every position; J9 compiles and J7 is
   refused; in step 3's gate.
5. **MQ** names its operands, the block on the left; read the other way it would survive.
6. **MJR, J7 and J8** state the relation each row meets, by operand.
7. **Step 0's wait discharged:** both revisits returned AMEND (LE-50, LE-51); step 4a, every
   later step and J's result arm rest on `E346`'s commit 2a, as steps 2b and 4 already did.
8. **The texts that carried the wait follow:** the status paragraph, §2's R3 row (its
   `LE56.md:494-498` marked as the pre-revisit reading, J re-pinned at `:495-496`, `:501`),
   §2's constraints, the order paragraph, the split paragraph, §5's owed line.
9. **Step 0's J census** reads the amended relation: the block's type on the left, results
   by `tal-sub?` closed only, parameters by `tal-ty=?`.

Prior art: FD-214 (`LXBPFVERC:10194-10197`, a helper's result range set on the caller's
register) for the result arm, FD-195 (`CKJLIQ:413`, input contravariance) for the parameter
side; the standard arrow subtyping rule stays owed, unpinned, as LE-51 records.

Next step: no stage is owed to this SPEC; J's result arm, J7 to J9 and MJR, MQ, MJO build
with step 3 or step 2b, whichever lands second after `E346`'s commit 2a.
