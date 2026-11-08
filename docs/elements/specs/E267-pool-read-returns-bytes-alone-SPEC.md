---
element: E267
slug: pool-read-returns-bytes-alone
title: **A Pool read returns its bytes alone, and the caller builds PoolReadR**
design: arcs/parts/emitted-speed-X14.md
status: draft
updated: 2026-11-08
---

# E267 SPEC: **A Pool read returns its bytes alone, and the caller builds PoolReadR**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/emitted-speed-X14.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Code read in the working tree at `HEAD` `76bde4df`, every cited `lib/`, `prog/` and
`tools/` line opened today. The design measured at `cf5d0522`, before `E259` landed, so
its `sys.chiral:1174-1177` reads `:1260-1263` here and its `lower.chiral:285-289` reads
`emit-call` at `:332-339`, which `E259` rewrote around a second fresh register for
`bbuf-used`. `crossing-wraps.chiral:52` is unchanged. No compiler build, suite or census
ran. Two probes were compiled by `bin/chirality` (promoted `chirality-bin` sha256
`bb9240af0174b3a6…`) and run under `tools/contain/contain.sh -m 1024 -t 60`; both are
the attack-position sweep's (§4) and their source is kept in this run's scratchpad as
`e267/neg.chiral` and `e267/neg1.chiral`.

**Order.** After `E259` (built, `docs/elements/ledger.md:512`). In either order with each
of `E263`, `E264`, `E265` and `E266`, one build at a time:

| sibling | shared source | the order |
|---|---|---|
| `E263` (audited) | `lib/lowering/upper/lower.chiral` `emit-call` (`:332-339`) and `mk-calls` (`:259-267`); `lib/lowering/compile-back.chiral` `nprim->ts` (`:144-146`), all three pinned by `E263`'s step 2 (`docs/elements/specs/E263-n-ary-return-call-hands-SPEC.md:239-245`) | either order. Whichever lands second carries the other's forms: built first, `E263` makes `TalSig` carry `rets` and `emit-call` read the callee's type through `sig-ret1`, so this element's rewrite answers `(cons val nil)` and its arm reads nothing from the signature's result |
| `E264` (audited) | none | either order. `E264`'s step 0 reads this element's state and holds its row E6, the 16 B read, only when this element is built (`docs/elements/specs/E264-product-unboxing-across-direct-calls-SPEC.md:32-35`, `:146-149`, `:417`), and with this element built first `E264` re-pins this gate's 40 B row at 16 B (`:286-288`). Built after `E264`, this element's gate carries row R3's 16 B form |
| `E265` (audited) | `compile-back.chiral`, on other lines: `E265` adds `seam-offender` cases in `back-program` and `back-program-x` (`E265` SPEC `:199-201`), this element edits `nprim->ts` | either order; re-take by text. Both move every image |
| `E266` (audited, amended for PRB-178) | none | either order. Both move every image |

**Every image moves.** `nb-pool-read` sits in `sys-lib` (`lib/lowering/tal/sys.chiral:2919`),
`link-lib` is `sys-lib` behind the four `wrap-*` routines
(`lib/lowering/tal/sys-linkage.chiral:98-99`), and `emit-elf-m` builds every image as the
object, then `link-lib`, then `native-lib`, whole (`lib/lowering/compile-emit.chiral:379`).
A shorter `nb-pool-read` moves every byte after it. So this element owes the three image
pins as `E265` and `E266` now carry them: Phase 58's `corpus.tsv` `elf-sha256` column and
Phase 61's `Q` are recomputed from the compiler under test in step 1, and Phase 25's
`E185_BASE_REV` moves to step 1's commit in step 2. Whichever of `E265`, `E266` and this
element lands later re-records and re-pins over the earlier from its own candidate and
commit, with nothing to merge, as `E273` step 2 (`4d82c946`) did for all three. Between
this element's step 1 and step 2 Phase 25 is red at R6, so no other image-moving element
starts in that window; this element does not start while `E265` sits between its steps 1
and 2 or `E266` between its steps 2 and 3.

**Another session's claims.** `E280` (`X4`) edits `compile-back.chiral:225-254` and re-signs
`lower-defs`, `lower-pool`, `probe-disps` and `back-program-x` with a pass set first
(`docs/elements/specs/E280-pass-set-grade-SPEC.md:76-78`); this element edits
`nprim->ts` (`:144-146`) alone in that file, re-reads it before editing and writes none of
`E280`'s needle texts. `E284` (`X9`) mutates `lib/lowering/tal/erase.chiral` by needle;
this element does not edit `erase.chiral`. `E281` and `E282` are built and touch no file
here. Outside that session, `E283` edits `lower.chiral:154` and `:447-460`
(`docs/elements/specs/E283-closed-frame-SPEC.md:61-62`), lines this element leaves, and
step 1 re-takes them by text.

## 1. Deliverable

- **After this runs:** `nb-pool-read` returns the fresh `Bytes` in one word, and every
  `pool-read` the typed lowering emits is the one-word read followed by an `i-con` of
  `PoolReadR` from that word and the pool register the wrapper is passed, so a read whose
  result is taken apart at once leaves the cell where `E264`'s unboxed-register rule
  reaches it. `pool-read`'s source type, its quantity rule, its effect row and `N70`'s row
  are unchanged.
- **Chosen shape:** Shape D, the wrapper returns the value and the caller builds the cell
  (`docs/arcs/parts/emitted-speed-X14.md:205-242`, the call at `:251-258`). Design questions
  5 and 6 were deferred here and are settled in §2: the checker's value-typed signature is a
  rewrite of the threaded row in `nprim->ts`, and the threaded-result table lives in
  `lower.chiral` beside `mk-calls`.
- **Non-goals:**
  - The cell's removal. Before `E264` a read allocates 40 B, 24 B of it the cell now in the
    caller (design probe `r2`, `emitted-speed-X14.md:96-108`); the 16 B figure is `E264`'s
    row E6, or this gate's when `E264` is built at step 0 (design question 4).
  - The sum carriers `RecvR`, `PtyReadR`, `TimeR` and `EnvR` (design question 7), and
    moving `Grid` to `E259` (question 8).
  - `nb-pool-read`'s bounds arms. The design keeps both failure arms (question 3), and
    the length's missing lower bound found by this run's sweep is `records/lenses/problems.md`
    PRB-180 (§4, the attack position).
  - A second internal name for the read. The effect walk reads the crossing off the
    `i-prim` by name (`lib/lowering/upper/eff-lower.chiral:63-64`), so the `i-prim` keeps
    `"pool-read"` (design question 5).

## 2. What the code forces

### Prior art for the forks this SPEC takes

The design's fork is pinned: Linear Haskell's `read` hands the array back beside the value
(`LINHASKTEX:857`, `records/findings.md` FD-143) and GHC's `readArray#` returns one word
beside a zero-width token (`GHCPRIMOPS:1612-1613`, FD-151). This SPEC's two forks are where
the value-typed signature lives and where the threaded row lives. FD-151 §3 and §5 read
GHC's primop file as one table per primitive, carrying the name, the program-text spelling
and the type, from which the code generator's cases are generated (`GHCPRIMOPS:103`), and
OCaml's one table holding name and lowering (FD-151 §4). Both put a primitive's type and
its lowering behind one key, which is what one threaded row read by both the signature
rewrite and the lowering does. Inside the tree, `E259` routes a prim by name to its own
instruction shape in the lowering (`lib/lowering/upper/lower.chiral:232-267`) and retypes
one word through fixed prim rows (`lib/lowering/compile-back.chiral:62-73`). No query was
run for a published compiler that rewrites a crossing's result into a caller-built
product; the design's owed research (whether linear-base's `read` returns the argument's
own pointer and whether GHC unboxes that pair at the call, `emitted-speed-X14.md:124-126`)
stays owed, and nothing below leans on it.

### The targets

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `nb-pool-read-t`, `lib/lowering/tal/sys.chiral:1260-1263` | the success arm ends `(ti-cona 16 0 (cons 15 (cons 0 nil)))`, register 15 being `nb-copy`'s answer (`:1177` at `cf5d0522`) | the same body at `:1263`: `(t-seq (ti-call 15 "nb-copy" (cons 11 (cons 13 (cons 14 (cons 1 (cons 2 nil)))))) (t-seq (ti-cona 16 0 (cons 15 (cons 0 nil))) (ti-ret 16)))`, `nregs` 17; `nb-copy` answers its `dst` on both arms (`lib/lowering/tal/bytes.chiral:60-76`), so register 15 is register 11, the fresh cell; the two failure arms call `nb-arena-fail`, `exit_group` (`sys.chiral:120-123`) | agrees. The arm becomes `(ti-ret 15)` and `nregs` 16, since nothing writes register 16. The comment at `:1260-1262` says "thread the pool back in a Pair" and is rewritten |
| the wrapper's needles | unstated | `(ti-call 15 "nb-copy" (cons 11 (cons 13 (cons 14 (cons 1 (cons 2 nil))))))`, `(t-seq (ti-cona 16 0 (cons 15 (cons 0 nil))) (ti-ret 16))` and `(t-seq (ti-call 12 "nb-arena-fail" (cons 11 nil)) (ti-ret 12))` each occur once in `sys.chiral` (grep, today) | constrains: the gate's mutants M-CONA and M-BOUND (§4) edit by these texts, so step 1 leaves the third byte-identical and writes no second copy of either |
| other gates' needles in `sys.chiral` | unstated | Phase 56's M-UNROUND edits `(cons 5 (cons 13 (cons 1 (cons 3 nil))))` (`tools/test/zero-contract.sh:101`), once in the file and outside `nb-pool-read` | agrees: step 1 does not touch it |
| the crossing row, `lib/lowering/tal/crossing-wraps.chiral:52` | unchanged | `(cons (pair "pool-read" "nb-pool-read")` with the comment "read len bytes from base+off -> Pair" | agrees. The row stays; the comment's last clause goes stale, and step 1 rewrites it |
| the lowering site, `emit-call`, `lower.chiral:332-339` | the prim and call site at `:285-289`, "about 25 lines on the five-line site" (design `:284-286`) | `E259` moved it: `lc-prim` looks the signature up in `ce-prims` (`:324-326`) and calls `emit-call`, which takes one fresh register `d`, and a second `t` when the prim is `bbuf-used` (`:336-339`), handing both to `mk-calls` (`:259-267`), whose `i-prim` default is `:267` | constrains: the threaded arm is a third case of `emit-call` ahead of the `bbuf-used` test, taking `t` the same way, answering `er-ok d (tt-data dn nil) …`. `mk-calls` keeps its text |
| the result type in the caller | `i-con d "PoolReadR" "pr-r" (v, src0) <PoolReadR>` | `expr-con` annotates every constructed value `(tt-data dn nil)` (`lower.chiral:341-349`), and the checker reads an empty type-argument list as a wildcard (`lib/lowering/tal/check.chiral:78-95`, author call "The `ck-prog` repair shape") while `ck-con` resolves a data type by name (`:184-198`) | agrees: the `i-con` and the expression carry `(tt-data "PoolReadR" nil)`, as every other constructed value does, so the arm needs no type argument from the source |
| the checker's signature, design question 5 | a rewrite of the threaded row in `nprims->table` or a fixed row in `prim-table` | `ck-instr`'s `i-prim` arm checks the annotation against the prim's signature result (`check.chiral:241-244`, `ck-app` `:160-166`). Every CEnv that lowers or checks is built as `(app-ts (nprims->table nprims) prim-table)`: `back-program` (`compile-back.chiral:344`), `back-program-x` (`:429`), Phase 61's generator (`prog/e259-region-buffer.prog:145`) and the census (`prog/optimizer-census.prog:211`), and `sig-assoc` answers the first match (`lower.chiral:164`) | constrains: a fixed `prim-table` row named `pool-read` is shadowed by the extern's own row ahead of it, so that option is refused by the file. The rewrite sits in `nprim->ts` (`:144-146`): a name with a threaded row gets the row's value type as its result, its domains unchanged. All four CEnvs reach it with no edit to their callers, and the lowering's arm reads its result type from the row, so the rewritten signature misleads no expression |
| the threaded table, design question 6 | beside `crossing-wraps` or in the lowering's `CEnv` | the row carries a `TalTy` (the value's type), which `crossing-wraps.chiral`, a prelude-only leaf (`:1-11`), cannot name; its readers are `lower.chiral` and `compile-back.chiral`, and the second imports the first (`compile-back.chiral:15`); `CEnv` has four fields read by name in both `lower.chiral` (`:192-195`) and `check.chiral` (`:51-53`) | constrains: the table is top-level in `lower.chiral` beside `mk-calls`, `(data ThrRow () (thr-row (op Str) (dn Str) (cn Str) (val TalTy) (field I64) (arg I64)))`, read through `thr-of : Str -> (Maybe ThrRow)`. `CEnv` keeps its arity |
| the namespace | new names are free | `grep -rn 'thr-\|ThrRow'` over `lib/` and `prog/` finds nothing; `threaded` as a word occurs only in comments | agrees: the names carry the prefix `thr-` |
| other gates' needles in `lower.chiral` | unstated | Phase 61's MB8 edits `((str-eq n "bbuf-used") (some (cons (i-const t (tt-i64) -1) (mk-unit-after (i-sput (sw64) p t i) d))))` at `:240` (`tools/test/region-buffer.sh:126-127`); `tools/test/opt-census.sh` M5 reads `(str-cat (str-cat name "$") (i64->str ncase))` (`:363`, `:365`, `:369`) and M6 `(strip-lams body total)` (`:466`), as `E263`'s SPEC records (`:98`) | constrains: step 1 writes none of these texts again and leaves each byte-identical |
| other gates' needles in `compile-back.chiral` | unstated | `tools/test/closure-dispatch.sh` M11, M12, M14 (`:149-152`) read text at `compile-back.chiral:421`, `:425`, `:439` | agrees: `nprim->ts` holds none of them |
| erasure, `erase-instr-onto`, `lib/lowering/tal/erase.chiral:233-247` | passes `srcs` through and calls the wrapper | a crossing whose annotation is not `Unit` erases to `n-call dst wrapper srcs` (`:239-240`); the `i-con` arm erases a fielded constructor to `n-cona dst tag srcs` (`:211-215`) with tag 0 for `pr-r` | agrees: the read erases to the one call and the `i-con` to the same 24 B `n-cona` the wrapper built, fields in the same order |
| the fold, `lib/lowering/upper/optimize.chiral:96-110` | `fold` keeps a fielded `i-con` | the `i-con` arm tracks a constructor only when `srcs` is `nil` (`:100`); a `pool-read` `i-prim` reaches `fold-prim-instr` (`:82-93`), which rewrites only an operation `fold-prim` or `fold-cmp` knows | agrees: both instructions survive `fold`, the shipping path's one pass (`compile-back.chiral:251-254`) |
| `dead` | drops an `i-prim` whose result is unread (design `:232-237`) | `droppable?` drops any such `i-prim` (`optimize.chiral:174`), off the shipping path | agrees: the hazard is `records/lenses/problems.md` PRB-122's and latent here; row R7 reads the bounds exit with the result unused |
| the effect walk, `eff-lower.chiral:61-64` | reads the crossing by name | `rc-instr`'s `i-prim` arm joins `op` when it is a crossing | agrees: the `i-prim` keeps the name |
| the TAL checker over the `i-con` | the pool register is a valid field | `ck-con` checks each source against the constructor's field type (`check.chiral:184-198`); `pr-r`'s field 1 and the pool register both come from `(Pool n)` through `term->ntalty` (`lib/lowering/compile-front.chiral:89-101`), `Pool` being neither a word nor a string porttype (`:42-59`) | agrees. A wrong argument index puts an `I64` register in a `Pool` field and `ck-con` refuses it, which mutant M-ARG reads (§4) |
| the compiler's own code | the compiler calls no `pool-read` | `git grep -n 'pool-read'` over `lib/`, `prog/` and `tools/` finds the four callers the design lists (`lib/protocol/grid.chiral:194`, `prog/scriba/samples/t4_grid.prog:22`, `tools/test/samples/e120_pool_roundtrip.prog:25`, `tools/bench/neuron-loop.sh:59`, `:70`) | constrains: the compiler's code is unchanged by the lowering, and its image moves only by `link-lib`. `C1` carries the promoted binary's `link-lib`, `C2` this source's, so `C1 != C2` and the first agreement is `C2 == C3` (`docs/definitions/working-discipline.md:35-41`). The ledger row's "BUILD RULE C1 == C2" (`docs/elements/ledger.md:520`) is wrong for this reason |
| the three image pins | not named by the design | Phase 58 compares each corpus root's ELF hash with `tools/test/samples/e39/corpus.tsv` and `effect-row.sh --record` re-records it (`tools/test/effect-row.sh:23-25`, `:88`); Phase 61's `Q` pins the sha256 of `q_no_buffer`'s ELF (`prog/gate-region-buffer.chiral:309`, its want at `:331`, `E273`'s note at `:557-561`); Phase 25's R6 compares the fixture's ELF under the binary at `E185_BASE_REV`, default `6d9fcd28` (`tools/test/apply-word.sh:147`, the header at `:38-46`, the last move's note at `:371-382`) | constrains: step 1 re-records `corpus.tsv` and re-pins `Q`; step 2 moves the base revision. Step 0 re-greps `prog/` and `tools/test/` for any other quoted 64-hex image pin |
| the gate's subjects | "subjects the shell front end compiles from `tools/bench/neuron-loop.sh`'s `read` generator" (design `:289-292`) | `gen` writes the six bench subjects and compiles them with `$ROOT/bin/chirality` in one function (`tools/bench/neuron-loop.sh:52-130`), and the script runs `host` and the bench at top level (`:191-192`) | constrains: step 2 splits `gen` into `gen_src`, which writes the subjects, and the compile loop, and adds a mode `subjects <dir> <updates>` that writes them into `<dir>` and exits before `host`, so the gate compiles the bench's own `read` and `rmw` text with the compiler under test |
| the reach census | new roots are reached | `prog/gate-registration.chiral` G9 blocks a top-level `prog/*.prog` no run-set script names (`E265` SPEC §2, the reach census row) | agrees: `tools/test/pool-read.sh`, run by Phase 93, names `prog/e267-pool-read.prog` |

- **Constraints carried into §3:** the arm sits in `emit-call`, ahead of `bbuf-used`, with
  its own second register; the table is in `lower.chiral` under the `thr-` prefix; the
  signature rewrite is in `nprim->ts`; the `i-con` carries `(tt-data dn nil)`; `nregs`
  drops to 16; the build's first agreement is `C2 == C3`; the three image pins move; the
  bench gains a `subjects` mode; five foreign needle sets stay byte-identical.
- **Refusals:** none. The code admits Shape D. The `prim-table` option of question 5 is
  refused by `sig-assoc`'s first-match order, and the design offered the `nprim->ts`
  rewrite beside it.

## 3. Change plan (ordered, commit-sized)

### Step 0: re-checks, no commit

- Phase 93 free: no `run_phase 93` in `tools/test/run-tests.sh` and no SPEC, arc or record
  naming it. Phases 72 to 92 are claimed (`E264` takes 92,
  `docs/elements/specs/E264-product-unboxing-across-direct-calls-SPEC.md:150`); if 93 has
  been taken since, the next free number is used and every mention here moves with it.
- The states of `E263`, `E264`, `E265` and `E266` in `docs/elements/ledger.md`. If `E263` is
  built, `TalSig`'s `rets` and `sig-ret1` are read and step 1 writes against them. If
  `E264` is built, row R3 reads 16 B. If `E265` or `E266` is built, its pins are the ones
  read below.
- Phase 25's R6 green at its default with the promoted binary, Phase 61's `Q` green and
  Phase 58's N61 green; each read into the baseline, since step 1 moves all three.
- Every line cited in §2 re-read; a moved line is re-pinned in the commit and not re-decided.
  Each needle of §2 counted once in its file.
- The pin census: `git grep -nE '"[0-9a-f]{64}"'` over `prog/` and `tools/test/`, each hit
  classed as an image pin or a script hash, as `E265`'s SPEC did (§2, every image).
- The gate-check baseline saved: the suite, ledger-lint and the lens check.
- With the promoted binary: the R subjects of §4 compiled and run under `ulimit -s
  unlimited`, each output, exit status and allocation recorded as the goldens §4 compares
  against. This is the run of the element absent: R1, R2, R4 to R8 read what they read after
  the build, and R3 reads 40 B per read. A subject the promoted binary refuses (the closure
  capture of R6 is the one in doubt, since the cell holds a linear pool) is dropped with its
  refusal text recorded in step 2's commit, and §4's R6 row goes with it.

### Step 1: the wrapper, the arm, the table, the signature

- **Target:** `lib/lowering/tal/sys.chiral`; `lib/lowering/upper/lower.chiral`;
  `lib/lowering/compile-back.chiral`; `lib/lowering/tal/crossing-wraps.chiral` (one
  comment); `tools/test/samples/e39/corpus.tsv`; `prog/gate-region-buffer.chiral` (`Q`'s
  want and a note at its end).
- **Change:**
  - `sys.chiral:1263`: `(t-seq (ti-cona 16 0 (cons 15 (cons 0 nil))) (ti-ret 16))` becomes
    `(ti-ret 15)` and its closing parentheses lose one; `(ti-fn "nb-pool-read" 3 17` becomes
    `3 16`. The comment at `:1260-1262` states that the wrapper returns the fresh `Bytes`
    alone and the caller builds `PoolReadR` from it and the pool it passed (E267), and that
    both failure arms exit.
  - `lower.chiral`, beside `mk-calls`:
    - `(data ThrRow () (thr-row (op Str) (dn Str) (cn Str) (val TalTy) (field I64) (arg I64)))`;
    - `thr-rows : (List ThrRow)`, one row, `(thr-row "pool-read" "PoolReadR" "pr-r"
      (tt-bytes) 1 0)`: the crossing's word has type `Bytes`, and field 1 of `pr-r` is the
      crossing's argument 0, counted over the kept arguments (the `srcs`), since the
      erased `n` never reaches them (design `:146-154`);
    - `thr-of : Str -> (Maybe ThrRow)`;
    - `mk-thr : I64 -> I64 -> ThrRow -> (List I64) -> (Maybe (List Instr))`, answering
      `(i-prim t op srcs val)` then `(i-con d dn cn fs (tt-data dn nil))`, `fs` being
      `(t a)` for field 1 and `(a t)` for field 0, `a` the `arg`-th source by `lnth`
      (`:153-154`); `none` when `arg` has no source or `field` is neither 0 nor 1;
    - `emit-call` (`:332-339`): when `op` is `"prim"` and `thr-of n` answers a row, a second
      fresh register `t` as for `bbuf-used`, and `er-ok d (tt-data dn nil) (snoc-instrs
      instrs2 is) st4` on `(some is)`, `er-skip "threaded crossing: no source at its argument
      index"` on `none`. The `bbuf-used` test and every other path keep their text;
    - a comment over the table: why the wrapper's second word is the argument it was passed,
      that `nprim->ts` reads the same row, and that `N70`, once built, holds `PoolReadR`'s
      declaration and field order (design `:222-224`).
  - `compile-back.chiral`, `nprim->ts` (`:144-146`): a name `thr-of` finds gets
    `(talsig doms (thr-row-val r))`, every other name today's pair; about 4 lines and one
    comment line naming E267.
  - `crossing-wraps.chiral:52`: the comment's "-> Pair" becomes "-> Bytes; the caller builds
    PoolReadR (E267)".
  - `corpus.tsv`: re-recorded by `tools/test/effect-row.sh --record` with the candidate as
    `CHIRALITY_COMPILE`. Only the `elf-sha256` column may move; a moved blob hash, verdict
    or observation stops the run.
  - `gate-region-buffer.chiral:331`: `Q`'s want set to the sha256 of `q_no_buffer`'s ELF
    under the candidate, read off Phase 61 run with the candidate as `CHIRALITY_COMPILE`
    (`tools/test/region-buffer.sh:33`), with a dated note appended at the file's end as
    `E273`'s (`:557-561`): the ELF's size and both hash prefixes.
- **Order inside the step, each run one at a time through `bin/chirality` or
  `tools/contain/contain.sh -m 1024 -t 900`:**
  1. Edit the four `lib/` files. Run the BUILD RULE in full ([[working-discipline]]): `C1`
     from the promoted binary, then `C2`, `C3`, a non-empty check before every `cmp`, a
     stop at `C4`. The expected first agreement is `C2 == C3` (§2, the compiler's own code).
  2. With the candidate: `effect-row.sh --record`, the diff moving only `elf-sha256`; `Q`
     re-pinned; every foreign needle of §2 counted once; the suite beside step 0's baseline
     with every subject's output unchanged, Phase 25 red at R6 alone with R1 to R5 ok, which
     step 2 closes. A Phase 25 row other than R6 red, or R6 green, stops the run: the
     wrapper moves every image, so R6 green means the fixture came from a compiler without
     it.
  3. With the candidate, the R subjects of §4 compiled and run, each against its step 0
     golden, R3 at 40 B per read (16 B if `E264` is built). A difference stops the step
     unpromoted.
  4. Promote.
- **Size:** about 45 lines of `lib/`: `lower.chiral` about 32 (data and table 4, `thr-of`
  4, `mk-thr` 12, the `emit-call` arm 6, comment 6), `compile-back.chiral` 5, `sys.chiral` 1
  changed and 3 of comment, `crossing-wraps.chiral` 1 of comment; `corpus.tsv` re-recorded,
  `Q` re-pinned with a six-line note. S. The design's 100 lines counted the gate's 60 here.
- **Commit:** one, by pathspec, naming `C2 == C3`, Phase 25's red set (R6 alone) and the R
  subjects' readings. The wrapper may stop building the cell only where the caller builds
  it (design `:274-276`), and N61's record and `Q` are hashes of ELFs this step moves, so all
  of it is one commit. The base revision names this commit and moves in step 2.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same blob until two
> consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. A comment-only
> edit counts.

### Step 2: Phase 93

- **Target:** new `prog/e267-pool-read.prog` (the generator), new
  `prog/gate-pool-read.chiral` (the judge), new `tools/test/pool-read.sh` (the driver), new
  `tools/test/samples/e267/` (the subjects of rows R4 to R7), `tools/bench/neuron-loop.sh`
  (the `subjects` mode), one line of `tools/test/run-tests.sh`, `tools/test/apply-word.sh`
  (`E185_BASE_REV`'s default), `docs/elements/ledger.md:520`, the roster row in
  `docs/arcs/emitted-speed-arc.md`, rows appended at the end of
  `records/emitted-speed-arc.md`.
- **Change:** §4's rows and mutants.
  - The generator imports `prelude/prelude`, `lowering/compile-front`,
    `lowering/compile-back`, `lowering/upper/optimize`, `lowering/tal/check`,
    `lowering/tal/ir`, `lowering/tal/sys` and `ports/stdio`. Phase 61's generator already
    holds the typed and erased IRs in one module, `lowering/tal/check` beside
    `lowering/tal/reify` and `lowering/mach/emit-core` (`prog/e259-region-buffer.prog:30-40`),
    and this step's first build of the generator confirms that `sys` joins them; a name collision there moves the `wrap` line into a second generator importing `lowering/tal/sys` alone. It reads a
    subject's blob on stdin, runs `compile-front`, lowers and folds each def under
    `(cenv (app-ts (nprims->table prims) prim-table) …)` as Phase 61's does (`:115-150`),
    and prints, each line prefixed `==E267== `: `pr <fn> <i> ty=<bytes|other> next=<the
    next instruction: con <dn> <cn> v=<same|other> p=<arg0|argK|other> | other>` for each
    `pool-read` `i-prim`; `tc <fn> ok | err <msg>` for each TFn under `ck-fn`; `wrap np=<n>
    cona=<k> rets=<r,…>` read off `nb-pool-read-t`, the `ti-ret` registers of its arms in
    order; `row <op> <dn> <cn> val=<ty> field=<f> arg=<a>` for each `thr-rows` entry. It
    asserts nothing and exits 0.
  - The judge, built by the promoted binary through `judge_build` (`tools/test/judge.sh:51`),
    imports `prelude/prelude`, `prelude/string`, `ports/stdio` and `evidence/gate-judge`,
    reads every line on stdin and judges §4's rows, so its closure holds no module it judges
    (`records/author-calls.md:545-546`).
  - The driver: `tools/bench/neuron-loop.sh subjects "$S" 100000` and `200000` write the
    bench's `read` and `rmw` subjects; each R subject is compiled by the compiler under test
    and run under `ulimit -s unlimited` as the bench runs (`neuron-loop.sh:24`); the
    generator is built through `judge_blob` (`judge.sh:45`) and fed each subject. Each
    mutant edits a scratch `lib/` with one needle refused unless it matches once
    (`tools/test/region-buffer.sh:59-67`'s `edit`); a generator mutant rebuilds the
    generator over it; a compiler mutant builds `prog/compiler.prog`'s blob over it with the
    compiler under test, giving a compiler whose lowering and `link-lib` both come from the
    scratch `lib/`, and compiles and runs the R subjects with that compiler, each run through
    `tools/contain/contain.sh -m 1024 -t 900`, one at a time. Every line goes to the judge.
  - `neuron-loop.sh`: `gen` split into `gen_src "$dir" "$upd"`, which writes the six
    subjects, and the compile loop; `subjects <dir> <updates>` calls `gen_src` and exits
    before `host` (`:191`). `alloc`, `time`, `sites` and `all` keep their output.
  - `run_phase 93 "a Pool read returns its bytes alone (E267)"   pool-read.sh` after the last
    registered line, staged alone if the file holds another lane's uncommitted line.
  - `apply-word.sh`: `E185_BASE_REV`'s default (`:147`) and the header naming it (`:38-46`)
    move to step 1's commit, with a note appended at the file's end as the last move's
    (`:371-382`): R6 green up to this change (step 0) and red only for it (step 1, order 2),
    the fixture's sizes under both binaries. Phase 25 then runs green.
  - The ledger row to `built` with Phase 93 named; the roster row to `built`; the read
    subject's per-read bytes before and after, and the `C2 == C3` build, appended to
    `records/emitted-speed-arc.md`.
- **Size:** about 400 lines: generator 140, judge 150, driver 85, four subjects 50,
  `neuron-loop.sh` 10, the `apply-word.sh` pin and its note 12. M.
- **Build:** no compiler source changes. The step re-checks that none of its files is in
  `prog/compiler.prog`'s closure and leaves step 1's promoted binary in place.

## 4. Conformance gate

- **Baseline:** Phase 93 does not exist. The bench's read subject allocates 40 B per read
  at `HEAD`, 24 B of it the cell `nb-pool-read` builds behind the crossing (design probe
  `r1`, 40,000,016 B over 1,000,000 reads, `emitted-speed-X14.md:96-100`), and step 0
  re-reads it on the promoted binary.
- **Expected:** Phase 93 green with every row `ok` and each mutant's red set as predicted.
  - **L, the lowering** (the generator over each subject): L1 `e120_pool_roundtrip`'s
    `compile-main` holds one `pool-read` `i-prim`, typed `Bytes`, followed by `con PoolReadR
    pr-r v=same p=arg0`; L2 the bench's `read` subject's `go` the same; L3 `t4_grid`'s
    `read-cell` and `protocol/grid`'s `scroll-up` the same; L4 across every subject, no
    `pool-read` `i-prim` typed other than `Bytes` and none followed by anything but that
    `i-con`.
  - **T, the checker** (`tc` lines): T1 every TFn of the four subjects `ok`, the reads among
    them, which is the value-typed signature (`nprim->ts`) and the `i-con`'s fields read by
    `ck-fn`.
  - **W and K, the wrapper and the row:** W1 `wrap np=3 cona=0 rets=10,12,15`; K1 exactly one
    `row`, `pool-read PoolReadR pr-r val=bytes field=1 arg=0`.
  - **R, end to end** (compiled by the compiler under test, run under `ulimit -s unlimited`,
    each against its step 0 golden):
    - R1 `tools/test/samples/e120_pool_roundtrip.prog` exits 42;
    - R2 `prog/scriba/samples/t4_grid.prog` exits 42;
    - R3 the bench's `read` subject at 100,000 and 200,000 reads: the difference in `bytes=`
      is exactly 4,000,000, 40 B per read, and `sink=` equals step 0's at each length. With
      `E264` built at step 0 the difference is 1,600,000, 16 B per read, and this row is
      `E264`'s E6 in this gate. The per-read figure is one definition in the judge,
      `(def gpr-per-read I64 40)`, counted once in the file, which is the needle `E264`'s step
      2 re-pins at 16 when this element lands first (`E264` SPEC `:286-288`);
    - R4 `e267/esc_ret.chiral`: a helper `rd` returns the `PoolReadR` it read, the caller
      takes it apart and prints the four bytes written at offset 8; output and exit 0 equal
      step 0's;
    - R5 `e267/esc_field.chiral`: the `PoolReadR` is stored in the field of a subject's
      `(data Hold ((n I64)) (hold (1 r (PoolReadR n)) (k I64)))`, built in one function
      and taken apart in another; output equals step 0's;
    - R6 `e267/esc_clo.chiral`: a lambda captures the `PoolReadR` and is applied once;
      output equals step 0's (dropped at step 0 if the promoted binary refuses it);
    - R7 `e267/oob.chiral`: prints `before`, then reads 4 bytes at offset 5,000 of a 4,096 B
      pool binding `(pr-r _ p2)`: stdout `before` alone and exit status 234, the
      `exit_group(-22)` of the bounds arm;
    - R8 the bench's `rmw` subject at 100,000 updates: `sink=` and `bytes=` equal step 0's.
- **Named phase:** Phase 93, `tools/test/pool-read.sh`, judged by `prog/gate-pool-read.chiral`.
- **Mutants, each run:**

  | mutant | edit | kind | predicted red | what it shows |
  |---|---|---|---|---|
  | M-ARG | `thr-rows`' `(tt-bytes) 1 0)` becomes `(tt-bytes) 1 1)`: argument 1, the offset, named as the threaded field | generator and compiler | K1; L1 to L4 (`p=arg1`); T1 at every TFn holding a read (`ck-con` meets an `I64` register in a `Pool` field); R1 to R6 and R8 (the next crossing dereferences the offset as a pool) | the round trip refuses a wrong threaded field, which is the fact the rewrite rests on (design `:146-154`) |
  | M-CONA | `(ti-ret 15)` at the end of `nb-pool-read`'s success arm restored to `(t-seq (ti-cona 16 0 (cons 15 (cons 0 nil))) (ti-ret 16))`, `nregs` 17 | generator and compiler | W1 (`cona=1 rets=10,12,16`); R1 (exit 20, the read bytes a cell), R2, R3's `sink=`, R4 to R6, R8 | the listing row refuses a wrapper that builds the cell the caller now builds |
  | M-SIG | `nprim->ts`'s threaded case removed, so `pool-read` keeps `PoolReadR` as its signature's result | generator | T1 at every TFn holding a read, `return type annotation does not match signature`; every other row green | T1 reads the value-typed signature, and only the checker reads it |
  | M-BOUND | `nb-pool-read`'s second bounds arm, `(t-seq (ti-call 12 "nb-arena-fail" (cons 11 nil)) (ti-ret 12))`, becomes `(t-seq (ti-const 12 0) (ti-ret 12))` | compiler | R7 alone (the program runs on and exits 0) | R7 reads the bounds exit of a read whose bytes nothing uses |

  The element-absent reading is step 0's on the promoted binary: R rows as above with R3 at
  40 B. Each red set is predicted in the judge and compared, as Phase 61's are; a red set
  that differs stops the step for a reading, and a set re-pinned from a run says so in the
  commit.
- **Attack position.** `pool-read` crosses and indexes, so Shards 7 and 6 of
  [[banks/attack-position]] are copied here, each class cited into `CVCWECSV` as the bank
  cites it, with how this element holds it:

  | shard | class | CWE (`CVCWECSV`) | held by, in `E267` |
  |---|---|---|---|
  | 7, the crossing | a resource accessed at an incompatible type | 843 (`:678`) | gate: the caller's `i-con` types the cell from `PoolReadR`'s declaration and the `i-prim` types the wrapper's word `Bytes`; M-CONA (a cell read as `Bytes`) reddens R1; T1 with M-SIG holds the checker's half. `PoolReadR`'s declaration against the tree's is `enforcement/N70`'s |
  | 7 | a value from an untrusted source dereferenced as a pointer | 822 (`:658`) | gate: the cell's pool field is a register the caller already holds; M-ARG, the offset taken for the pool, reddens R1 to R6 and T1 |
  | 7 | a function called with an argument of the wrong type | 686 (`:584`) | type: the kernel checks `pool-read`'s unchanged source type, and erasure passes the `i-prim`'s `srcs` to the wrapper in order (`erase.chiral:239-240`) |
  | 7 | improper null termination | 170 (`:147`) | construction: `Bytes` carries its length word and no terminator is read or written |
  | 6, the index | an index used without validation | 129 (`:112`) | gate for the offset: `off < 0` and `size < off + len` exit (`sys.chiral:1263`), R7 and M-BOUND. Open for the length, PRB-180 |
  | 6 | a range compared with no minimum check | 839 (`:675`) | **open, PRB-180.** The wrapper checks `off >= 0` and `off + len <= size` and never `len >= 0`. Measured 2026-11-08 at `76bde4df`: a read at offset 8,192 of a 4,096 B pool with length -4,096, and one at offset 0 with length -1, each pass the check and die of `SIGBUS` (exit 135). The design leaves the arms unchanged (question 3), so this element does not close it |
  | 6 | microarchitectural state after transient execution | 1342 (`:922`) | limit: the bounds branch is no speculation barrier; below the language, and no row of this arc holds it |
  | 6 | an observable timing discrepancy | 208 (`:182`) | limit: the read's time follows `len`; no consumer in the tree reads at a secret offset or length |

- **Beside the phase:** every other phase green beside step 0's baseline with every
  subject's output unchanged, Phase 58's N61 green against the re-recorded `corpus.tsv`,
  Phase 61 green against the re-pinned `Q`, Phase 25 green against the moved base revision.
- **Done when:** Phase 93 is green with M-ARG, M-CONA, M-SIG and M-BOUND each reddening
  exactly its predicted rows, the suite is otherwise as step 0's baseline, and the step 1
  commit names `C2 == C3`.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The cell's removal, 40 B to 16 B per read: `E264`'s row E6, or R3 here when `E264` is
    built first (design question 4).
  - The length's missing lower bound in `nb-pool-read`: PRB-180, owner open.
  - `dead` dropping a read whose bytes nothing uses once `E264` removes the cell:
    PRB-122, owner `E17`.
  - The sum carriers `RecvR`, `PtyReadR`, `TimeR`, `EnvR` under the same rule: no row of
    this arc (design question 7). `Poll2R` is single-constructor and its producer has no
    `crossing-wraps` row (design `:81-84`); it gains a `thr-rows` entry when one exists.
  - `Grid` on `E259`'s buffer: no row owns it (design question 8).
  - `thr-rows` as a projection of `enforcement/N70`'s leaf, once that row builds its one
    table of every compiler-known extern (FD-151 §5).
- **Follow-on:** `E264` (`emitted-speed/X3`), which reaches the cell this element moves into
  the caller; `enforcement/N70`, which holds `PoolReadR`'s declaration.
- **Ledger edit wanted** (the session's): `docs/elements/ledger.md:520`'s Check reads
  "BUILD RULE C1 == C2"; the wrapper's bytes ride every image the compiler emits, its own
  included, so the first agreement is `C2 == C3` (§2). The Check can also name Phase 93.
- **Related:** [[arcs/emitted-speed-arc]] requirement 8; [[arcs/parts/emitted-speed-X14]];
  `emitted-speed/X2` question 8, which stands; [[banks/attack-position]] Shards 6 and 7;
  [[banks/memory]].
