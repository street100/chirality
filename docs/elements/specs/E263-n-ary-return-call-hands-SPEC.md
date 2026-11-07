---
element: E263
slug: n-ary-return-call-hands
title: "**The n-ary return: a call hands back n words with no cell**"
design: arcs/parts/emitted-speed-X2.md
status: audited
updated: 2026-11-07
---

# E263 SPEC: **The n-ary return: a call hands back n words with no cell**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/emitted-speed-X2.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Measured 2026-11-07 against `HEAD` `ed0b52ea`, every `lib/` and `prog/` line read with
`git show HEAD:`. `E259` (`4171db0c`) edited most of the files the design cites, so every
line below is re-measured, and the table in §2 gives the design's line beside HEAD's where
they moved. No compile probe was run: every finding here is read from the committed code.
One static count was taken, the import closures of §4 row R, by a script that reads
`(import ...)` lines out of `git show HEAD:` (`closure.py` in this run's scratchpad, not
tracked).

Audited 2026-11-07 at `HEAD` `9c2b6ac4`. `b89f1e84` (`E257` step 1) moved `tools/test/judge.sh`
and `tools/test/run-tests.sh` since `ed0b52ea`, and their lines below are re-measured; no
`lib/` or `prog/` file moved. Row R's split was recounted by a fresh script over
`git show HEAD:`.

## 1. Deliverable

- **After this runs:** a function can hand its caller up to any number of words through one
  call with no cell built. The typed TAL states the results as a list and checks them
  pointwise with lengths equal, the erased TAL carries `ti-retn` and `ti-calln` beside
  `ti-ret` and `ti-call`, a judge of result arity refuses at emit any call whose result
  count disagrees with its callee's, and every program that holds no n-word form emits the
  bytes it emits today.
- **Chosen shape:** Shape A, the n-ary return as an IR form
  (`docs/arcs/parts/emitted-speed-X2.md` §5, questions 1 to 4 and 6). The typed IR widens in
  place, the erased IR and its neutral form are additive, the `Mach` widens in place, result
  0 stays in `rax` and result 1 goes in `rdx`. A `$apply_n` dispatcher's return stays one
  word (§5 question 6).
- **Settled here, deferred to this SPEC by the design:** question 5 (the registers past
  `rdx`, their order, the zone layout) and question 10 (where the arity judge sits). Both
  are in §2.
- **Non-goals:**
  - Any producer of n-word functions. Nothing in the tree emits the form after this build
    except hand-authored erased TAL in the gate. `E264` (`X3`) produces it.
  - The lowering rule that binds a `case`'s fields from an n-word call. `lower.chiral`
    refuses an n-word callee by name (§3 step 2) and `E264` replaces that refusal.
  - A two-result prim (`C38`). `i-prim` stays one result (design §4, Forbids).
  - Rewriting `nb-pool-read` (`lib/lowering/tal/sys.chiral:1177`) to two words (design §5
    question 9). No hand-TAL file is edited, which is what keeps every image byte-identical
    (§2, the native-lib row).
  - Tail calls past six arguments. `E266` (`X13`) owns them. This build keeps the six-word
    demotion and adds the n-word tail call under it.
  - A per-call timing figure. The gate pins allocation and checksums. Wall clock stays with
    `E264`'s bench.

## 2. What the code forces

### Prior art for the two forks this SPEC takes

- **Registers past `rdx`.** The psABI returns two INTEGER eightbytes in `rax`, `rdx`
  (PSABILEVELS:822) and anything wider through a caller block (PSABILEVELS:811), so it
  states no third result register. GHC returns in registers and then the stack,
  GHCCALLCONV:62 "then switch to the stack when we first run out of registers", with six
  registers on x86-64 (GHCX86REGS:100-105). Both pins are `FD-153`'s. This tree takes GHC's
  layout with its own register set: results 0 and 1 in `rax`, `rdx` as the psABI does, then
  the four other argument registers and `r9`, then the zone. ⚑ **Owed research, unpinned:**
  LLVM's x86-64 return conventions that use more than two integer registers for an
  aggregate return (`swiftcc` is the one recalled). No query was run in this light stage. It
  bears on the order past `rdx` only, which nothing outside the tree reads.
- **Where a result-arity check sits.** Wasm validates result arity per instruction against
  the callee's type (WASMMULTIVAL:136-138). GHC's STG gives the receiver its own case form,
  `MultiValAlt` (GHCSTGSYN:495). Both check at the call. This tree's typed checker is off the
  compile path (`docs/definitions/status-ledger.md:240`), so the check sits on the erased
  image at emit, where the erased walks already run.

### The targets

| target | the design assumed | the file admits at HEAD | verdict |
|---|---|---|---|
| typed forms, `lib/lowering/tal/ssa.chiral` | `i-call :29`, `t-ret :38`, `TFn :40`, `TalSig :44` | `i-call` `:30`, `t-ret` `:41`, `TFn` `:43`, `TalSig` `:47`. `i-sget` (`:35`) and `i-sput` (`:36`) are `E259`'s | agrees, lines moved |
| erased forms, `lib/lowering/tal/ir.chiral` | `ti-call :24`, `ti-ret :43` | `ti-call` `:25`, `ti-ret` `:46`; `ti-sget`, `ti-sput` at `:31-32`. `TInstr` holds 14 constructors | agrees |
| neutral form, `lib/typing/erased-nf.chiral` | `n-call :31`, `n-ret :42` | `n-call` `:33`, `n-ret` `:46`. The module now imports `lowering/mach/slot-width` (`:26`) | agrees |
| `reify`, `lib/lowering/tal/reify.chiral` | `:30`, `:40` | `reify-instr` `:24-37` (call `:30`), `reify-code` `:39-43` (ret `:42`), both with no `_` | agrees |
| hand-authored erased TAL | 623 sites, 226 `(ti-ret` and 397 `(ti-call` | 664: 248 `(ti-ret` and 416 `(ti-call`. `bytes.chiral` 67 and 46 (`E259`'s `buf-lib` added 21 returns and 19 calls), `sys.chiral` 165 and 337, `prog/zero-subject.chiral` 11 and 26, `sys-linkage.chiral` 4 and 7, `prog/e259-region-buffer.prog` 1 and 0 | agrees. The additive form leaves all 664 as written |
| native-lib in every image | unstated | `native-lib` is linked whole into every image and `buf-lib` on use (`lib/lowering/compile-emit.chiral:345-349`, `:379`) | constrains: no hand-TAL file is edited, or every ELF in the tree moves and row R reads nothing |
| typed sites a widening re-spells | 16 `(t-ret`, 14 `(i-call`, 9 `(talsig`, 26 `(tfn` | at HEAD 16, 14, 12 and 21 under `lib/` and `prog/`; `tools/test/tal-check.sh` 14, 4, 2, 16. A pattern that binds the field and passes it on or ignores it keeps its text: 7 of the `t-ret`, 10 of the `i-call`, 10 of the `talsig` and 3 of the `tfn` sites change (§3 step 2 names each) | constrains: fewer edits than the design sized. `eff-lower.chiral:65,86` and `prog/optimizer-census.prog:96,108` bind only `f` or nothing and are untouched |
| checker return rule, `lib/lowering/tal/check.chiral` | `ck-term :256-258` | `ck-term` `:299-303`, `(tal-ty=? got ret)` at `:302` | agrees. `ck-args` (`:150-156`) already checks a register list against a type list with lengths equal, got before expected, which is `ck-term`'s order. It serves as the n-result rule unchanged |
| checker call rule | `ck-app :159-166` | `ck-app` `:159-166`, reached from `i-prim` `:241-244` and `i-call` `:245-248`. `tys=?` (`:96-99`) compares two type lists pointwise with lengths equal, first list first; `bind-dsts` (`:283`) binds a register list to a type list | agrees. `ck-app` takes `dsts` and `tys`; `i-prim` passes lists of one |
| `tal-ty=?` | `:68-77`, word arm `:70` | the same lines | agrees |
| a function with no result | unstated | `tys=? nil nil` is true (`:96-99`), so an empty `rets` would check | constrains: `ck-fn` (`:335-336`) refuses an empty `rets`, and erasure refuses an empty `srcs` or `dsts` |
| interpreter, `lib/lowering/tal/eval.chiral` | `:135,175` | `RunR`'s `r-ok` carries one `Val` (`:34`); `i-call` binds it at `:167-174`; `t-ret` at `:227`. `gather` (`:48`) and `bind-vals` (`:140`) already move a list | agrees. `r-ok` takes a list; its three sites are all in this file |
| optimizer, `lib/lowering/upper/optimize.chiral` | `droppable?` must ask about several `dst`s | `droppable?` (`:170-177`) drops no call: `i-call` falls to `(_ false)`. The sites that read a scalar are `fold-instr` `:101`, the use walk `:165`, `rmap` `:209` and `:226` | constrains: `droppable?` is untouched, and the four sites change |
| `fold`'s line text | unstated | `tools/test/region-buffer.sh:134-135` patches `optimize.chiral:142` by its exact text for mutant MB10 | constrains: `:142` keeps its text byte for byte. It passes `ret` through and needs no edit |
| lowering, `lib/lowering/upper/lower.chiral` | about 25 lines with `eff-lower` and `compile-back` | `mk-calls` `:259-262`, the global reference `:294-295`, the call `:333-339`, `outline` `:365` and `:369`, `build-outline` `:381`, the return `:395`, `compile-fn` `:470` | constrains: the lowering stays one result. A callee whose `rets` is not one type is a named skip at `:294` and `:333`, which is the seam `E264` replaces |
| gate needles in `lower.chiral` and `check.chiral` | unstated | `tools/test/opt-census.sh` M3 patches `(case (tck-sig-assoc (tck-ce-fns ce) f)` (`check.chiral:246`), M5 `(str-cat (str-cat name "\$") (i64->str ncase))` with `g` (`lower.chiral:363,365,369`), M6 `(strip-lams body total)` (`:466`) | constrains: each needle stays on its line verbatim. `:365` and `:369` change around the needle and keep it; `:363` is not edited |
| the other needles in edited files | unstated | `region-buffer.sh` MB12 (`compile-emit.chiral:370`) and MB14 (`check.chiral:231`); `closure-dispatch.sh` M11, M12, M14 (`compile-back.chiral:439`, `:421`, `:425`); `opt-census.sh` M4 (`optimize.chiral:90`); `extern-honesty.sh:156` and `span-over.sh` M3 (`erase.chiral`'s prim2lib rows); `mul-widen.sh` M1, M2 (the `x-mul`/`x-imul` encoders) | agrees. None sits on a line §3 edits. MB12's line is the one `with-buf-lib` line kept below |
| `compile-back.chiral` | `:61,80,139,149,157,306` | six `TalSig` constructions with a literal or converted return: `:61`, `:68`, `:69`, `:70`, `:87`, `:146`. `instr-call` (`:156`), `bterm-calls` (`:164`) and `first-nonlowering-term` (`:313`) ignore the field | constrains: six one-line wraps |
| `E256`, `lib/lowering/upper/closconv-driver.chiral` | stated return `:246-249`, `StatedSig :111-114` | the same, `StatedSig` at `:114`, `(some (nt-word))` at `:249` | agrees. Untouched |
| type variable, `lib/lowering/compile-front.chiral` | `:98` | `(t-var i)` to `(nt-word)` at `:99` | agrees. Untouched |
| erasure, `lib/lowering/tal/erase.chiral` | `:196`, `:243` | `i-call` to `n-call` at `:209`; `t-ret` to `n-ret` at `:258`; the crossing expansion's `n-call`s (`:238`, `:240`) come from an `i-prim` and stay one result; `erase-fn` (`:291-295`) drops the return types | agrees |
| `Mach`, `lib/lowering/mach/mach.chiral` | `cal`, `ret` at `:34-35` | `cal` `:39`, `ret` `:40`, accessors `mach-cal` `:83-84`, `mach-ret` `:85-86`. 39 fields after `E259`'s `sgt`, `spt` | agrees. Two field types and two accessor types change; no field is added |
| x64 call, `lib/lowering/x64/mach.chiral` | `x-cal-stack :1626`, `x-cal`'s pop `:1670-1674` | `x-cal-regs` `:1628`, `x-cal-stack` `:1646`, `x-cal` `:1668-1694`: past six arguments it pops (`x-add-rsp`, `:1692`) and then stores `rax` (`:1694`) | constrains: a one-result `x-cal` keeps that order byte for byte, so the n-result call is its own arm, which stores the register results, reads the zone results, and pops last |
| x64 return | `:1706` | `(lam (slot) (wrap (bcat (x-load-rax slot) x-epilogue)))` at `:1726` | constrains: a one-result return keeps these bytes. The n-result return writes the zone first with `rax` as scratch, then the registers, then `rax`, then the epilogue |
| the encoders the n-result arms need | `x-store-arg`, `x-load-arg` | `arg-modrm` `:117-127` (index 2 is ModRM 149, `rdx`), `x-store-arg` `:133`, `x-load-arg` `:137`, `x-load-rax-rbp` `:97` (`mov rax, [rbp+d]`), `stk-arg-disp` `:101` (`16 + 8(i-6)`), `x-store-rsp` `:1622` (`mov [rsp+d], rax`) | constrains: two new encoders, `x-store-rax-rbp` (`mov [rbp+d], rax`, the store twin of `:97`) and `x-load-rsp` (`mov rax, [rsp+d]`, the load twin of `:1622`) |
| clobber table | `clb-clean?`'s `"ret"` stated rax-or-nothing, `:1407-1409`, `:1437` | the comment `:1427-1429`, `clb-all` `:1441`, `clb-clean?` `:1447-1459` with `"ret"` at `:1457`, `x64-clobbers` `:1463-1484` with `"cal"` at `:1467`. `emit-core` asks `mach-clb` for `"fcp"`, `"jtb"` and an instruction's key only (`emit-core.chiral:466,490,509`), and a return is never an instruction | constrains: `"ret"` stays clean and true of a one-result return. An n-result return gets the key `"retn"`, mapped to `clb-all` on the `"cal"` line `:1467`, so the table states what it writes. `tools/test/mul-widen.sh:371-372` (M3) and `region-buffer.sh:142` (MB11) patch the lines at `:1475-1476` by text, which stay as they are. No code asks `mach-clb` for `"retn"`: the entry states the return's writes and constrains no emission |
| listing conformer, `lib/lowering/listing/mach.chiral` | `:64-67` | `cal` `:67-69`, `ret` `:70`, `clb` `:120` answers nil | agrees. A one-result line keeps its text |
| emit-core walkers, `lib/lowering/mach/emit-core.chiral` | `cenv-step :60`, `res-def-kill :125`, `emit-instr :169`, `tail-call-of :428-440`, `emit-code :445` | `cenv-step` `:46-62`, `res-def-kill` `:113-129`, `emit-instr` `:150-178`, `tail-call-of` `:434-446`, `emit-code` `:448`, its `ti-ret` arm `:451`, the table return `:499`. The first three match with no `_` | constrains: `cenv-del-all` (`:64-68`) is defined after `cenv-step` and has no `declare`, so the new arm needs a `declare` for it. `res-kill-vreg` (`:103`) kills one register, so a list form is a three-line helper |
| the synthesized fall-through | unstated | a `ti-tcase` with no default emits `(ti-ret src)` as its tail (`:469`, `:516`), and `arm-const` (`:237-259`) matches `ti-ret` arms only | agrees. The tail is reached only when no arm matched, and a table never forms over `ti-retn` arms |
| tail call | the n-word tail call | `tail-call-of` matches `(ti-call dst ..)` then `(ti-ret dst)` under the six-argument budget (`:440`), and `(_ none)` otherwise | agrees. A `(ti-calln ds ..)` then `(ti-retn ds)` pair with six arguments or fewer is a tail call: the callee writes its zone results into the same words our own caller reserved, since our caller reserved for our result count and the judge holds the callee's count equal to it |
| call-reading walks, `lib/lowering/compile-emit.chiral` | two: H8's `xw-instr` `:232-238` and `E204`'s `plib-instr` `:309-316` | three. `E259` added `blib-code` (`:350-358`), which links `buf-lib` when the object calls a routine in it, with `(_ (blib-code mem rest))` at `:357`. A `ti-calln` it misses leaves `buf-lib` unlinked and emit halts on the label (`lib/lowering/mach/asm-reloc.chiral:76-81`) | constrains: three walks owe the same rule. One exhaustive projection `ti-callee : TInstr -> Maybe Str` beside `TInstr` in `ir.chiral`, with no `_`, carries it once: each walk reads a call through it, so the coverage check refuses the next call form at that one site. It is design §4's rule ("the coverage check forces the next call form to be read") at one site where `E259` made three |
| the arity judge's home | design question 10: the image `native-lib ++ link-lib ++ obj` at `:349`, `ck-tiprog` at `:353` | the image is `native-lib ++ link-lib ++ with-buf-lib obj` at `:379`; `pure-lib-offender` walks `native-lib ++ buf-lib` (`:380`); `ck-tiprog` walks `image` at `:383`, `manifest-offender` (H8) walks `obj` at `:386`, `first-dup-go` walks `image` at `:391`, and `emit` runs at `:394` | constrains: the judge runs on `image` in `emit-elf-m` last, after `first-dup-go` and before `emit`. Every crossing wrapper and every `buf-lib` routine returns one word, so a judge placed before H8 refuses a `ti-calln` into either by its own text first, and the rows that show H8 and `buf-lib`'s link reading a `ti-calln` (§4 W1, W3) could not be reached. After `first-dup-go` the arity table is built from an image with no duplicate name. `tools/test/extern-honesty.sh:224-225` patches `:380` by text, which stays |
| `E76`'s erased walk, `lib/lowering/tal/sys-check.chiral` | unstated | `ck-ti-code` (`:51-59`) matches `TCode` with no `_`: `t-seq`, `ti-ret` (`:56`), `ti-tcase`. `ck-ti-instr` (`:43-46`) has `(_ (sok))` | constrains: `ck-ti-code` gains `((ti-retn srcs) (sok))` or the module fails the coverage check. `ck-ti-instr` is untouched, since a call is not a syscall |
| the judge's cost | unstated | the compiler's image holds thousands of functions and many more call sites; an association list would be quadratic. `prelude/map` is an AVL map (`lib/prelude/map.chiral:1-8`) already on the compile path through `compile-back.chiral:19` | constrains: the arity table is a `Map Str I64` |
| hand-TAL subjects | the gate's erased twins | `prog/zero-subject.chiral:97-104` emits through `emit` directly, past every judge in `emit-elf-m` | constrains: a gate subject that a judge must see is built as `NFn`s and goes through `emit-elf-m` (`compile-emit.chiral:376`) |
| a `TCode` walker in `prog/` | unstated | `e259-acc-code`, `prog/e259-region-buffer.prog:76-81`, matches `TCode` with no `_` | constrains: it gains a `ti-retn` arm or fails to load. Its `TInstr` walk (`:68-74`) has `(_ c)` and counts slot operations only, which a call is not |
| the coverage check | forces an arm in every walker | measured by the design 2026-11-07 (`cov.chiral`) | agrees |

- **Question 5, settled: the result registers and the zone.** Result 0 is `rax`. Results 1
  to 6 are `rdx`, `rdi`, `rsi`, `rcx`, `r8`, `r9`: `rdx` first as the psABI's second return
  register, then the other argument registers in argument order, which are `arg-modrm`
  indices 2, 0, 1, 3, 4, 5. Each is already clobbered by a call (`clb-all`), and
  `x-store-arg` and `x-load-arg` move each without a scratch register, so the residency
  tracker gains nothing to track. `r10` and `r11` have no `arg-modrm` encoding and are left
  out. Results 7 and past go in the zone: the caller reserves `frame (max (nargs - 6)
  (nres - 7))` words below `rsp`, the callee writes result `k` at `[rbp + 16 + 8(k-7)]`,
  which is `stk-arg-disp`'s base, and the caller reads it at `[rsp + 8(k-7)]` before it pops.
  Stack arguments and stack results share the zone from the same base. The callee has
  copied its stack arguments to slots in its prologue (`stp`, `x64/mach.chiral:1706-1707`),
  so a result may overwrite them.
- **Question 10, settled: the judge.** A new module `lib/lowering/tal/ret-arity.chiral`
  importing `prelude/prelude`, `prelude/map` and `lowering/tal/ir`, called once from
  `emit-elf-m` over `image` and the entry's name. Its rules:
  1. a function's result count is the count of its return terminators, `ti-ret` one and
     `ti-retn` the length of its `srcs`, and every return terminator of one function agrees.
     A function with no return terminator counts one;
  2. a `ti-retn` and a `ti-calln` carry at least two registers;
  3. a `ti-call` names a function of count one, or a name outside the image. A name outside
     the image is either a label the conformer emits itself, such as `nb-heap-allocated`
     (`x64/mach.chiral:573`), which returns one word, or no label at all, which the
     assembler refuses (`asm-reloc.chiral:76-81`);
  4. a `ti-calln` names a function in the image whose count is the length of its `dsts`;
  5. the entry counts one: the entry stub calls it by itself and reads `rax` alone, and
     reserves no zone for results past `r9`.
  Each refusal reads `E263 result arity REFUSED emit: ` and names the function, the callee
  and both counts.
- **Constraints carried into §3:** no hand-TAL file edited; `x-cal` and `ret` split by
  result count with the one-result arms unchanged; `ti-callee` in `ir.chiral` serving four
  readers; a `declare` for `cenv-del-all`; a `ti-retn` arm in `sys-check.chiral`'s
  `ck-ti-code`; the judge last in `emit-elf-m`; the arity table in `prelude/map`; seven gate
  needles kept verbatim and the others in edited files clear of every edited line; `ck-fn`
  refusing an empty `rets`.
- **Refusals:** none. Every target admits Shape A.

## 3. Change plan (ordered, commit-sized)

Three commits and two promotions. Steps 1 and 2 are compiler source. Step 3 is the gate and
touches no file in `prog/compiler.prog`'s import closure.

### Step 1: the erased form, the `Mach`, the walks and the judge

- **Target:** `lib/lowering/tal/ir.chiral`; `lib/typing/erased-nf.chiral`;
  `lib/lowering/tal/reify.chiral`; `lib/lowering/mach/mach.chiral`;
  `lib/lowering/x64/mach.chiral`; `lib/lowering/listing/mach.chiral`;
  `lib/lowering/mach/emit-core.chiral`; `lib/lowering/compile-emit.chiral`;
  `lib/lowering/tal/sys-check.chiral`; new `lib/lowering/tal/ret-arity.chiral`;
  `prog/e259-region-buffer.prog`.
- **Change:**
  - `ir.chiral`: `(ti-calln (dsts (List I64)) (fname Str) (args (List I64)))` in `TInstr`
    after `ti-call` (`:25`), `(ti-retn (srcs (List I64)))` in `TCode` after `ti-ret`
    (`:46`). `ti-callee`, exhaustive over the 15 constructors, `some` for `ti-call` and
    `ti-calln`.
  - `erased-nf.chiral`: `n-calln` and `n-retn` beside `n-call` (`:33`) and `n-ret`
    (`:46`). `reify.chiral`: one arm each in `reify-instr` and `reify-code`.
  - `mach.chiral`: `cal (-> (List I64) Str (List I64) (List Asm))` (`:39`), `ret (-> (List
    I64) (List Asm))` (`:40`), their comments, and `mach-cal`, `mach-ret` (`:83-86`).
  - `x64/mach.chiral`: `x-store-rax-rbp` and `x-load-rsp` after `:97` and `:1622`; a table
    `res-argreg k` from result index to `arg-modrm` index (1 to 2, 2 to 0, 3 to 1, 4 to 3,
    5 to 4, 6 to 5); `x-cal` takes `dsts` and keeps its body for a list of one, with an arm
    `x-caln` for two or more that reserves `frame (max (n-6) (k-7))` when either is
    positive, places arguments as today, calls, stores `rax` and the register results with
    `x-store-arg`, reads each zone result through `x-load-rsp` and `x-store-rax`, and pops;
    `x-retn`: zone stores through `x-load-rax` and `x-store-rax-rbp`, register loads
    through `x-load-arg`, `x-load-rax` of result 0, `x-epilogue`; the conformer's `ret`
    (`:1726`) cases on the list, one result keeping its bytes; `"retn"` on the `clb-all`
    line `:1467`; the comment at `:1427-1429` states that `ret` is the one-result return.
  - `listing/mach.chiral`: `cal` and `ret` over lists, a one-element list printing today's
    line.
  - `emit-core.chiral`: `(declare cenv-del-all ...)` before `cenv-step`; arms for
    `ti-calln` in `cenv-step` (`cenv-del-all c dsts`), `res-def-kill` (`res-kill-vregs`, a
    new helper after `:103`) and `emit-instr` (`(mach-cal m) dsts`, key `"cal"`); `ti-call`
    passes `(cons dst nil)` (`:178`); `emit-code` gains `((ti-retn srcs) ...)` and passes
    `(cons src nil)` at `:451` and `:499`; `tail-call-of` gains the `ti-retn` arm with the
    same six-argument budget and a list-equality test on `dsts` and `srcs`.
  - `compile-emit.chiral`: `xw-instr` (`:232-238`), `plib-instr` (`:309-316`, its
    `ti-sys` arm kept) and `blib-code` (`:353-357`) read a call through `ti-callee`;
    `xw-code`, `plib-code` and `blib-code` gain a `ti-retn` arm; `emit-elf-m` calls
    `arity-offender image entry` in `first-dup-go`'s `none` arm (`:393`), before `emit`
    (`:394`), refusing with the judge's text. `:380` and `with-buf-lib`'s first line
    (`:369-370`) keep their text.
  - `sys-check.chiral`: `((ti-retn srcs) (sok))` in `ck-ti-code` after `:56`.
  - `ret-arity.chiral`: `image-arities : (List TIFn) -> (Map Str I64)`, exported, the counts
    built in one pass by rule 1; `arity-offender : (List TIFn) -> Str -> (Maybe Str)` checks
    rules 2 to 5 against that map in a second pass.
  - `prog/e259-region-buffer.prog`: a `ti-retn` arm in `e259-acc-code` (`:76-81`).
- **Size:** about 215 lines: `ir`, the neutral form and `reify` 25; `mach.chiral` 6; x64 70;
  listing 10; `emit-core` 30; `compile-emit` 25; `sys-check` 1; `ret-arity` 50; the prog 1.
  M. One commit: the new constructors force every exhaustive walker in the same build.
- **Build:** the BUILD RULE in full ([[working-discipline]]). Nothing yet emits the new
  forms, so `C1 == C2` is the expected first agreement, and row R (§4) is measured here
  with the pre-step binary kept beside the candidate.

### Step 2: the typed side widened in place

- **Target:** `lib/lowering/tal/ssa.chiral`; `lib/lowering/tal/check.chiral`;
  `lib/lowering/tal/eval.chiral`; `lib/lowering/upper/optimize.chiral`;
  `lib/lowering/upper/lower.chiral`; `lib/lowering/compile-back.chiral`;
  `lib/lowering/tal/erase.chiral`; `tools/test/tal-check.sh`.
- **Change:**
  - `ssa.chiral`: `(i-call (dsts (List I64)) (f Str) (srcs (List I64)) (tys (List
    TalTy)))` (`:30`), `(t-ret (srcs (List I64)))` (`:41`), `TFn`'s `(rets (List TalTy))`
    (`:43`), `TalSig`'s `(rets (List TalTy))` (`:47`).
  - `check.chiral`: `ck-app` takes `dsts` and `tys`, checks `tys=? sigrets tys` with a
    count mismatch among `sigrets`, `tys` and `dsts` refused as `call: result count does not
    match signature` ahead of the type text it keeps (`bind-dsts`, `:283-286`, stops at the
    shorter list, so `dsts` against `tys` is checked here or not at all), and binds through `bind-dsts`; `i-prim` (`:243`) passes lists of
    one; `i-call` (`:245-248`) passes its own, the line `:246` verbatim; `ck-term`'s
    `t-ret` arm (`:301-303`) refuses a count mismatch as `ret: result count does not match
    declared return` and otherwise uses `ck-args env ret srcs`, keeping today's text for a
    type mismatch; `ck-fn` (`:335-336`) refuses an empty `rets` as `fn: declares no
    result`.
  - `eval.chiral`: `r-ok (vs (List Val))` (`:34`); the `i-call` arm (`:167-174`) binds
    `dsts` by `bind-vals` after a count check; `t-ret` (`:227`) answers `gather rf srcs`.
  - `optimize.chiral`: `:101` pops every `dst` (`cenv-pop-all`, three lines), `:165` adds
    every `src` (`oapp I64 srcs acc`), `:209` and `:226` remap the lists through
    `rmap-srcs`. `:125`, `:142`, `:151`, `:192`, `:196` and `:256-262` keep their text.
  - `lower.chiral`: `sig-ret1 : (List TalTy) -> (Maybe TalTy)`; `:294-295` and `:333-339`
    read the callee's one type through it, a skip `call returns several words: no
    one-word lowering` otherwise; `:262`, `:369` build `i-call` with lists of one; `:365`,
    `:381`, `:470` state `(cons exty nil)` or `(cons ret nil)`; `:395` returns `(cons r
    nil)`.
  - `compile-back.chiral`: `:61`, `:68`, `:69`, `:70`, `:87`, `:146` wrap the return in a
    list of one.
  - `erase.chiral`: `:209` erases one `dst` to `n-call` and two or more to `n-calln`; `:258`
    erases one `src` to `n-ret` and two or more to `n-retn`; an empty list is an `xi-err`
    and an `xc-err`.
  - `tal-check.sh`: the fixtures' `t-ret`, `i-call`, `talsig` and `tfn` literals wrapped,
    their expected lines unchanged. The script is off every phase
    (`docs/definitions/status-ledger.md:240`) and stays runnable.
- **Size:** about 110 lines of `lib/` and 36 fixture sites. M.
- **Build:** the BUILD RULE in full. Lowering still produces lists of one only, so erasure
  emits what it emits today and `C1 == C2` is again expected; row R is measured again
  against step 1's promoted binary.

### Step 3: Phase 65

- **Target:** `prog/e263-n-ary-return.prog` (the subject generator), `prog/gate-n-ary-return.chiral`
  (the judge), `tools/test/n-ary-return.sh` (the driver), one line of
  `tools/test/run-tests.sh`, `docs/elements/ledger.md:516`, the roster row in
  `docs/arcs/emitted-speed-arc.md`.
- **Change:** §4's rows and mutants. The generator imports `lowering/tal/check`,
  `lowering/tal/eval`, `lowering/tal/erase`, `lowering/tal/reify` and
  `lowering/compile-emit`; its entries, each named as `compile-main` through
  `tools/test/judge.sh`'s `judge_blob` (`:45`) as `zero-contract.sh` names
  `zero-subject`'s, print the typed verdicts and the interpreter's results as lines, and
  emit the subject ELFs through `emit-elf-m`. The judge, built by the promoted binary
  through `judge_build` (`tools/test/judge.sh:51`), imports `prelude/prelude`,
  `prelude/string` and `ports/stdio` and reads lines on stdin, so its closure holds no
  module it judges (`records/author-calls.md:545-546`). `run_phase 65 "the n-ary return
  (E263)"   n-ary-return.sh` after `:412`, staged by itself: the working tree holds other
  uncommitted edits to that file. The ledger row to `built` with the phase named; the
  roster row to `built`.
- **Size:** about 330 lines: generator 140, judge 130, driver 60. M.
- **Build:** no compiler source changes. The step re-checks that none of its files is in
  `prog/compiler.prog`'s closure and leaves step 2's promoted binary in place.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same blob until two
> consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. A comment-only
> edit counts.

### What the next two elements need from this build

- **`E264` (`X3`)** writes typed `i-call`s with several `dsts` and `t-ret`s with several
  `srcs` in workers over the pool after `prune-fix`, and needs from here: the typed forms
  and the checker over them (step 2), erasure to `n-calln` and `n-retn` (step 2), the arity
  judge passing a worker called with its full count and refusing a wrapper-less escape
  through a `$apply_n` arm (step 1, rule 3), and `sig-ret1`'s skip as the one place the
  lowering meets an n-word callee. `NDef`'s one stated return (`lowspec`) is untouched;
  `E264` derives its workers' signatures.
- **`E266` (`X13`)** sizes each function's area as the larger of its stack argument words
  and stack result words. It needs: seven result registers, so a function's stack result
  words are `max 0 (nres - 7)`; results at `stk-arg-disp`'s base, one word apart; the
  caller reserving the zone and popping after it reads (step 1); and each function's
  result count readable at emit, which `ret-arity.chiral` exports as
  `image-arities : (List TIFn) -> (Map Str I64)` so `E266`'s fixpoint reads the same table
  the judge built. `E266` removes `tail-call-of`'s six-argument budget for both arms.

## 4. Conformance gate

- **Baseline:** Phase 65 does not exist. At HEAD the typed IR has one result per call and
  return, no erased TAL holds an n-word form, and a two-field result costs 24 B per call
  (design §2, `r2`).
- **Expected:** Phase 65 green with every row `ok` and each mutant's red set as predicted.
  Rows, each judged off the generator's lines or a subject ELF's exit status:
  - **T, the typed checker** (`ck-fn`, `ck-prog`): T1 a hand-typed callee returning
    `(t-ret (cons a (cons b nil)))` under `rets` of two, and a caller binding both, accepted;
    T2 the callee's `t-ret` with one register under `rets` of two, refused with the count
    text; T3 the caller's `i-call` with one `dst` against two `rets`, refused with the call
    count text; T3b the caller's `i-call` with one `dst` and two `tys` against two `rets`,
    refused with the same text; T4 a one-word wrapper stated as `$apply_n`'s are, `(talsig
    .. (cons (tt-word) nil))`, calling the two-word callee with one `dst`, refused with the
    call count text; T5 `rets` empty, refused.
  - **I, the interpreter:** I1 `tal-eval` of T1's caller yields both values, and equals E1b's
    exit-reported pair and the run of T1 erased by `erase-fn`, reified and emitted.
  - **A, the arity judge at emit**, each subject built as `NFn`s through `emit-elf-m`: A0
    E1b's subject passes; A1 a function returning one word on one path and two on another,
    refused; A2 a `ti-call` into a two-word callee, refused; A3 a `ti-calln` into a one-word
    callee, refused; A4 a `ti-calln` naming a function outside the image, refused; A5 an
    entry returning two words, refused by rule 5. Each refusal's text names the function
    and both counts.
  - **W, the call-reading walks:** W1 a `ti-calln` into a crossing wrapper the declared
    ports do not permit, refused by H8's text, which the judge's place after H8 makes
    reachable; W2 under a fixture `lib/` whose `native-lib` holds a routine with a
    `ti-calln` to a name outside the image, refused by `E204`'s text, the generator built
    over that `lib/` as `zero-contract.sh:80` builds over its own; W3 under a fixture `lib/`
    whose `buf-lib` holds a leaf routine ending in a two-register `ti-retn`, an object that
    reaches it by a `ti-calln` alone links `buf-lib`, emits and runs. The tracked `buf-lib`
    returns one word throughout, and the judge refuses a `ti-calln` into it.
  - **E, the emitted runs**, each ELF exiting with a bitset below 128, as
    `prog/zero-subject.chiral:1-4` does: E1a a callee building a two-field cell
    (`ti-cona`) and a caller taking it apart, 1M calls, the arena's growth read through
    `nb-heap-allocated` (`x64/mach.chiral:565-573`) equal to 24,000,000 B and the checksum
    equal to the generator's closed form; E1b the same work through `ti-calln` and
    `ti-retn`, 0 B and the same checksum. Both loops are self tail calls of six arguments or
    fewer, so neither grows the stack. E2, in the emitted code of E1b's subject printed by
    the generator: the callee's return is the run `48 8b 95 <d32>` (`rdx`), `48 8b 85 <d32>`
    (`rax`), `48 89 ec 5d c3` (`x-epilogue`, `x64/mach.chiral:77-80`), and the caller's
    `e8 <rel32>` is followed by `48 89 85 <d32>` then `48 89 95 <d32>`. A run and not a byte
    triple, since `48 8b 95` is also any third argument's load. E3 a nine-result
    callee with eight arguments, each result distinct, the caller's weighted sum exact, so
    results 7 and 8 come out of the zone before the pop; E3b the same with three
    arguments. E4 a self tail call through `(t-seq (ti-calln ds f a) (ti-retn ds))` with
    nine results and at most six arguments, 1M iterations under an 8 MB stack, its checksum
    exact, called once from the entry by a `ti-calln` that reserves the two zone words the
    last iteration writes. Under the six-argument budget the pair is a jump, so the row
    needs nothing of `E266`; the same loop with seven arguments is demoted
    (`emit-core.chiral:441-443`) and exits 139, which is `E266`'s row and not this one. E5
    a `ti-calln` whose `dst` held a constant before the call, the result then read as the
    second operand `b` of a `ti-prim`, the one operand `emit-instr` folds from `cenv`
    (`emit-core.chiral:156-161`); a result read by a return alone never consults `cenv`.
  - **R, the scoped fixpoint**, measured at each promotion (§3 steps 1 and 2) with the
    pre-step binary kept: `C1 == C2`; every root under `prog/` and `tools/test/samples/`
    whose import closure holds no file the step edits emits an ELF byte-identical under
    both binaries, or fails the same way under both; the roots whose closure holds an
    edited file are listed with their result. At HEAD that is 573 roots, 508 clear of the
    edited set and 65 reaching it, `prog/compiler.prog`, `prog/zero-subject.chiral` and
    `prog/e259-region-buffer.prog` among the 65. That is step 1's set, and the union; step
    2's set alone splits 545 clear and 28 reaching (recounted at audit, `sys-check.chiral`
    included). The implementation run recomputes the split against the files it actually
    edits.
- **Named phase:** Phase 65, `tools/test/n-ary-return.sh`, judged by
  `prog/gate-n-ary-return.chiral`. 57, 58, 60 and 61 are registered (`run-tests.sh:409-412`), 62 is
  claimed by `E262`'s SPEC, 63 by `E82`'s, 64 by `E260`'s, and no SPEC, arc or record names
  65.
- **Mutants, each run:** each is the generator rebuilt over a scratch `lib/` with one edit,
  since every row's verdict comes from code the generator links. No mutant needs a
  compiler build.
  - MN1, `x-retn` skips the `rdx` load: E1b, E2, E3, E3b and I1's emitted half red.
  - MN2, `x-caln` pops before it reads the zone: E3 and E3b red, E1b holds.
  - MN3, the callee's zone base one word high: E3, E3b and E4 red.
  - MN4, `arity-offender` answers `none`: A1 to A5 red, A0 holds.
  - MN5, `ti-callee` answers `none` for `ti-calln`: W1, W2 and W3 red, each by the judge's
    text in place of the expected one. W1 and W2 pass the walk they test and meet the
    judge, and in W3 `buf-lib` stays unlinked and the judge refuses a name outside the
    image before the assembler sees the label.
  - MN6, `ck-term`'s count check dropped: T2 red.
  - MN7, `ck-app`'s count check dropped: T3, T3b and T4 red.
  - MN8, `tail-call-of`'s `ti-retn` arm answers `none`: E4 red by stack exhaustion (exit
    139), every other row holds.
  - MN9, erasure maps every `i-call` to `n-call` with its first `dst`: I1's emitted half
    red.
  - MN10, `cenv-step`'s `ti-calln` arm keeps the facts: E5 red.
  - MN11, `x-retn` alone loads result 2 into `rsi` and result 3 into `rdi`, `x-caln`
    reading through `res-argreg` as built: E3 and E3b red, E1b holds, since two results use
    `rax` and `rdx` only. A swap inside `res-argreg` itself moves both sides together and
    is an equivalent mutant, so the edit is to `x-retn`'s call.
  - Each mutant's red set is predicted in the judge and compared, as Phase 61's are
    (`tools/test/region-buffer.sh:5-7`).
- **Done when:** Phase 65 is green with MN1 to MN11 each reading its predicted red set,
  Phases 37, 57 and 61 green beside the baseline with `opt-census.sh`, `mul-widen.sh` and
  `tal-check.sh` reading as before, and both promotions reaching `C1 == C2` with row R's
  clear roots byte-identical.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The producer and the `case` binding from an n-word call: `E264`.
  - Tail calls past six arguments, for one result and for many: `E266`.
  - `nb-pool-read`'s cell (design §5 question 9). `emitted-speed/X14` owns it
    (`docs/arcs/emitted-speed-arc.md:339`), minted `E267`: the read returns its `Bytes`
    alone and the caller builds `PoolReadR`, so `X3`'s pass reaches the cell. No hand-TAL
    file moves in this build, and the neuron loop's 24 B per read stays until `E267`.
  - A two-result prim: `C38`, out of this row (design §5 question 8).
  - The register order past `rdx` against LLVM's multi-register returns: owed research
    (§2, prior art).
  - The typed checker on the compile path: the ledger's rung (`status-ledger.md:240`),
    unchanged by this build. The arity judge covers result counts on the compile path in
    the meantime.
  - A bank shard for the unboxed product: owed when `X1` (`E265`) settles (design §2).
- **Follow-on:** `E264`, `E265`, `E266`. `emitted-speed/X4`, the per-pass switch, grades
  `E264` once it lands.
- **Related:** [[arcs/parts/emitted-speed-X2]], [[arcs/emitted-speed-arc]],
  [[goals/emitted-speed]], [[benchmarks/neuron-loop-allocation]],
  [[benchmarks/crypto-kernel-allocation]], [[decisions/decision-erased-word-level]],
  [[decisions/decision-tal-word-top]], [[working-discipline]], `FD-153`, `E204`, `E256`,
  `E259`, `E262`.

## Orchestrator note, 2026-11-07

The `"retn"` clobber entry named at step 1 (`:187`) is cut. No code looks it up, so it constrains nothing (`.planning/PRINCIPLES.md` §6, an abstraction that constrains no behaviour is overhead). An n-result return stays unkeyed, as a one-result return is. The SPEC audit raised it as keep-or-cut; this note takes the cut.
