---
element: E267
slug: pool-read-returns-bytes-alone
title: **A Pool read returns its bytes alone, and the caller builds PoolReadR**
design: arcs/parts/emitted-speed-X14.md
status: audited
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
`e267/neg.chiral` and `e267/neg1.chiral`. The audit (§6) compiled and ran two more the
same way, `e267/wrapr.chiral` and `e267/wrapw.chiral`, at `HEAD` `4082413a`, where no
`lib/`, `prog/` or `tools/` file differs from `76bde4df` (`git diff --stat`).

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
  reaches it. `nb-pool-read` refuses a negative length, and it compares the length with
  the room left past the offset, so neither a negative length (`records/lenses/problems.md` PRB-180, owned here) nor an
  offset whose sum with the length wraps reaches the copy. `nb-pool-write` compares the
  same way, so its wrapping offset is refused too (PRB-181, owned here).
  `pool-read`'s source type, its quantity rule, its effect row and `N70`'s row are
  unchanged.
- **Chosen shape:** Shape D, the wrapper returns the value and the caller builds the cell
  (`docs/arcs/parts/emitted-speed-X14.md:205-242`, the call at `:251-258`). Design questions
  5 and 6 were deferred here and are settled in §2: the checker's value-typed signature is a
  rewrite of the threaded row in `nprim->ts`, and the threaded-result table lives in
  `lower.chiral` beside `mk-calls`. PRB-180's two candidates are settled in §2 (the
  length's refusal): a third arm in the wrapper.
- **Non-goals:**
  - The cell's removal. Before `E264` a read allocates 40 B, 24 B of it the cell now in the
    caller (design probe `r2`, `emitted-speed-X14.md:96-108`); the 16 B figure is `E264`'s
    row E6, or this gate's when `E264` is built at step 0 (design question 4).
  - The sum carriers `RecvR`, `PtyReadR`, `TimeR` and `EnvR` (design question 7), and
    moving `Grid` to `E259` (question 8).
  - The exits of `nb-pool-read`'s failure arms. Each still ends in `nb-arena-fail` with
    -22, as the design keeps them (question 3); the third arm exits the same way.
  - A refined read surface over the raw extern, the read's counterpart of
    `mem-put-checked` (`lib/memory/mem-linear.chiral:26-28`), which would refuse a literal
    negative length at compile time (§2, the length's refusal; §5).
  - A negative-length arm in `nb-pool-write`. Its length is `ti-blen` of a `Bytes`
    (`lib/lowering/tal/sys.chiral:1235`), so the arm could fire only on a cell with a
    negative length word, which no subject can build for the gate (§2, the length's
    refusal).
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

The length's refusal is a third fork. `records/findings.md` FD-26 §3 reads the four
systems closest to this seam, F*, Low*, LiquidHaskell and Dafny, as bounding an access by a
refinement at the seat that names a preceding binder, F*'s slice taking
`j:nat{i <= j && j <= length s}` (`FSTARSEQ:64`), and names that binder-naming atom as
the capability this tree lacks. In the tree, the raw extern keeps its run-time witness and
a refined surface above it discharges the bound at compile time where the fragment can
prove it: `mem-put-checked` refines the write's offset to `(>= 0) (< n)` over the raw
`pool-write` (`lib/memory/mem-linear.chiral:17-28`, [[banks/memory]] Shard 3). No query
was run for a published wrapper that checks a read's length against the room past its
offset; the comparison in §3 is the arithmetic, and nothing leans on a citation for it.

### The targets

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `nb-pool-read-t`, `lib/lowering/tal/sys.chiral:1260-1263` | the success arm ends `(ti-cona 16 0 (cons 15 (cons 0 nil)))`, register 15 being `nb-copy`'s answer (`:1177` at `cf5d0522`) | the same body at `:1263`: `(t-seq (ti-call 15 "nb-copy" (cons 11 (cons 13 (cons 14 (cons 1 (cons 2 nil)))))) (t-seq (ti-cona 16 0 (cons 15 (cons 0 nil))) (ti-ret 16)))`, `nregs` 17; `nb-copy` answers its `dst` on both arms (`lib/lowering/tal/bytes.chiral:60-76`), so register 15 is register 11, the fresh cell; the two failure arms call `nb-arena-fail`, `exit_group` (`sys.chiral:120-123`) | agrees. The success arm returns `nb-copy`'s answer and builds no cell. With the length's refusal (next row) the arms are renumbered and `nregs` stays 17; step 1 gives the whole line. The comment at `:1260-1262` says "thread the pool back in a Pair" and is rewritten |
| the length's refusal, PRB-180 | the failure arms unchanged (design question 3) | `pool-read`'s length is an unrefined `I64` (`lib/ports/pool.port:30`); the arms exit on `off < 0` and on `size < off + len` (`sys.chiral:1263`). A negative length passes the second for any `off <= size - len`; the drafter's probes died of `SIGBUS`, exit 135 (PRB-180). With both operands non-negative the sum still wraps: the audit's `wrapr` reads 1 byte at offset 9,223,372,036,854,775,807 of a 4,096 B pool, the sum wraps negative, the check passes, and it prints `before` and dies of `SIGSEGV`, exit 139. The candidates: a refinement on the extern's length, as `sock-recv` refines its count (`lib/ports/sock.port:69`), or a third arm in the wrapper. An unproved refinement is a refusal with no run-time fallback: `check-against` accepts an entailing inferred refinement, a satisfying literal or a bitwise range, and answers `jg-refine-unproved` otherwise (`lib/typing/kernel.chiral:1636-1648`). The tree's own computed lengths would meet that refusal: `scroll-up` passes `(* (* (- rows 1) cols) cell-bytes)` (`lib/protocol/grid.chiral:194`) and `read-cell` passes `cell-bytes` (`prog/scriba/samples/t4_grid.prog:22`). A refinement also changes `pool-read`'s source type, which the catalog row keeps (`docs/elements/catalog.md`, `E267`), and it cannot state `off + len <= n` without the binder-naming atom FD-26 §3 finds missing | constrains: the third arm. It refuses every negative length at run time, computed or literal, and leaves the source type alone. The compile-time half belongs on a refined surface above the raw extern, the tree's pattern for the write (`mem-linear.chiral:17-28`); a `(refine I64 (>= 0))` length there would refuse a literal negative at compile time, and no row owns that surface (§5). The second arm's comparison becomes `size - off < len`: after `off >= 0` and `len >= 0`, and with `size > 0` from `nb-pool-create` (`sys.chiral:1171-1181`), `size - off` cannot wrap, so the wrap route closes in the same edit. The arms' exits stay `nb-arena-fail` with -22, which is what question 3 settles. `nb-pool-write` tests `off < 0` and then `size < off + len` (`sys.chiral:1237-1244`), the same wrap: the audit's `wrapw` writes 1 byte at offset 9,223,372,036,854,775,807 and dies of `SIGSEGV`, exit 139 (PRB-181). Its `:1243-1244` become `size - off` and `room < len` on the same two lines, `r10` being read nowhere else in the routine (`:1243-1258`). It lacks a length lower bound and gets none: `len` is `ti-blen` of the written `Bytes` (`:1235`), negative only on a cell some producer built with a negative length word. The one such route this audit knows is `nb-pool-read`'s, which crashes in `nb-copy` before it returns the cell (PRB-180) and which the third arm closes; `nb-read-key` allocates its count unchecked and returns an empty cell when `read(2)` fails (`:570-588`). No subject can build such a cell, so an arm there would carry no gate row and no mutant that reddens. The audit did not sweep every `ti-bnew` producer for a negative length |
| the wrapper's needles | unstated | in a scratch copy of `sys.chiral` holding step 1's line, each of `(t-seq (ti-prim 9 (op-lti) 2 7)`, `(t-seq (ti-prim 10 (op-sub) 6 1) (t-seq (ti-prim 11 (op-lti) 10 2)`, `(t-seq (ti-const 12 -22) (t-seq (ti-call 13 "nb-arena-fail" (cons 12 nil)) (ti-ret 13)))`, `(cons 12 (cons 14 (cons 15 (cons 1 (cons 2 nil)))))) (ti-ret 16)` and `(ti-fn "nb-pool-read" 3 17`, and with the write's edit beside it `(ti-prim 10 (op-sub) 6 1)                  ; room = size - off` and `(ti-prim 11 (op-lti) 10 7)`, matched one line, counted by `grep -cF` as `edit` counts (`tools/test/region-buffer.sh:59-67`), and once within that line. `nb-pool-write` holds `(ti-call 11 "nb-arena-fail" (cons 10 nil))` and `(t-seq (ti-call 13 "nb-arena-fail" (cons 12 nil)) (ti-ret 13))` on lines of their own (`sys.chiral:1241`, `:1248`), so a needle shorter than the ones above would match two lines; `(t-seq (ti-prim 10 (op-sub) 6 1)` alone matches the read's line and the write's `:1243`, so the write's needle carries its comment. No gate edits `nb-pool-write`'s text (`grep` over `tools/test/` and `prog/`) | constrains: `nb-pool-read-t` stays one line, the mutants M-NEG, M-WRAP, M-WRAPW, M-BOUND and M-CONA (§4) edit by these texts, and step 1 writes no second copy of any |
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
| the compiler's own code | the compiler calls no `pool-read` | `git grep -n 'pool-read'` over `lib/`, `prog/` and `tools/` finds the four callers the design lists (`lib/protocol/grid.chiral:194`, `prog/scriba/samples/t4_grid.prog:22`, `tools/test/samples/e120_pool_roundtrip.prog:25`, `tools/bench/neuron-loop.sh:59`, `:70`) | constrains: the compiler's code is unchanged by the lowering, and its image moves only by `link-lib`. `C1` carries the promoted binary's `link-lib`, `C2` this source's, so `C1 != C2` and the first agreement is `C2 == C3` (`docs/definitions/working-discipline.md:35-41`). The ledger row's Check names "BUILD RULE C2 == C3" for this reason (`docs/elements/ledger.md:520`) |
| the three image pins | not named by the design | Phase 58 compares each corpus root's ELF hash with `tools/test/samples/e39/corpus.tsv` and `effect-row.sh --record` re-records it (`tools/test/effect-row.sh:23-25`, `:88`); Phase 61's `Q` pins the sha256 of `q_no_buffer`'s ELF (`prog/gate-region-buffer.chiral:309`, its want at `:331`, `E273`'s note at `:557-561`); Phase 25's R6 compares the fixture's ELF under the binary at `E185_BASE_REV`, default `6d9fcd28` (`tools/test/apply-word.sh:147`, the header at `:38-46`, the last move's note at `:371-382`) | constrains: step 1 re-records `corpus.tsv` and re-pins `Q`; step 2 moves the base revision. Step 0 re-greps `prog/` and `tools/test/` for any other quoted 64-hex image pin |
| the gate's subjects | "subjects the shell front end compiles from `tools/bench/neuron-loop.sh`'s `read` generator" (design `:289-292`) | `gen` writes the six bench subjects and compiles them with `$ROOT/bin/chirality` in one function (`tools/bench/neuron-loop.sh:52-130`), and the script runs `host` and the bench at top level (`:191-192`) | constrains: step 2 splits `gen` into `gen_src`, which writes the subjects, and the compile loop, and adds a mode `subjects <dir> <updates>` that writes them into `<dir>` and exits before `host`, so the gate compiles the bench's own `read` and `rmw` text with the compiler under test |
| the reach census | new roots are reached | `prog/gate-registration.chiral` G9 blocks a top-level `prog/*.prog` no run-set script names (`E265` SPEC §2, the reach census row) | agrees: `tools/test/pool-read.sh`, run by Phase 93, names `prog/e267-pool-read.prog` |

- **Constraints carried into §3:** the arm sits in `emit-call`, ahead of `bbuf-used`, with
  its own second register; the table is in `lower.chiral` under the `thr-` prefix; the
  signature rewrite is in `nprim->ts`; the `i-con` carries `(tt-data dn nil)`; the wrapper
  gains a third arm on `len < 0`, compares `size - off < len`, stays one line, and keeps
  `nregs` 17; `nb-pool-write` compares `size - off < len` on its own two lines; the build's first agreement is `C2 == C3`; the three image pins move; the
  bench gains a `subjects` mode; five foreign needle sets stay byte-identical.
- **Refusals:** none. The code admits Shape D. The `prim-table` option of question 5 is
  refused by `sig-assoc`'s first-match order, and the design offered the `nprim->ts`
  rewrite beside it. PRB-180's refinement candidate is refused by `check-against`, which
  has no run-time fallback, and by the catalog row, which keeps the source type.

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
  the build, and R3 reads 40 B per read. R9, R10 and R11 read the holes: each prints `before`
  and dies of a signal, R9's two subjects with exit 135 and R10 and R11 with 139 as PRB-180,
  PRB-181 and §2 measured; a subject of these that exits 234 here stops the run, since then the hole is
  not what this element closes. A subject the promoted binary refuses (the closure
  capture of R6 is the one in doubt, since the cell holds a linear pool) is dropped with its
  refusal text recorded in step 2's commit, and §4's R6 row goes with it.

### Step 1: the wrapper, the arm, the table, the signature

- **Target:** `lib/lowering/tal/sys.chiral`; `lib/lowering/upper/lower.chiral`;
  `lib/lowering/compile-back.chiral`; `lib/lowering/tal/crossing-wraps.chiral` (one
  comment); `tools/test/samples/e39/corpus.tsv`; `prog/gate-region-buffer.chiral` (`Q`'s
  want and a note at its end).
- **Change:**
  - `sys.chiral:1263`, the whole line, becomes this one line. The arms in order: `off < 0`
    exits as today; `len < 0` exits (the third arm, PRB-180); `size - off < len` exits;
    otherwise a fresh cell of `len` bytes, `nb-copy` into it, and its answer returned. No
    cell is built, so the read returns one word. `nregs` stays 17. The text was generated
    from the live line's own structure, which it regenerates byte for byte, and its
    parentheses balance:

    ```
    (def nb-pool-read-t TIFn (ti-fn "nb-pool-read" 3 17 (t-seq (ti-const 3 0) (t-seq (ti-call 4 "nb-get-u64" (cons 0 (cons 3 nil))) (t-seq (ti-const 5 8) (t-seq (ti-call 6 "nb-get-u64" (cons 0 (cons 5 nil))) (t-seq (ti-const 7 0) (t-seq (ti-prim 8 (op-lti) 1 7) (ti-tcase 8 false (cons (pair (pair 0 nil) (t-seq (ti-const 9 -22) (t-seq (ti-call 10 "nb-arena-fail" (cons 9 nil)) (ti-ret 10)))) (cons (pair (pair 1 nil) (t-seq (ti-prim 9 (op-lti) 2 7) (ti-tcase 9 false (cons (pair (pair 0 nil) (t-seq (ti-const 10 -22) (t-seq (ti-call 11 "nb-arena-fail" (cons 10 nil)) (ti-ret 11)))) (cons (pair (pair 1 nil) (t-seq (ti-prim 10 (op-sub) 6 1) (t-seq (ti-prim 11 (op-lti) 10 2) (ti-tcase 11 false (cons (pair (pair 0 nil) (t-seq (ti-const 12 -22) (t-seq (ti-call 13 "nb-arena-fail" (cons 12 nil)) (ti-ret 13)))) (cons (pair (pair 1 nil) (t-seq (ti-bnew 12 2) (t-seq (ti-const 13 8) (t-seq (ti-prim 14 (op-sub) 4 13) (t-seq (ti-const 15 0) (t-seq (ti-call 16 "nb-copy" (cons 12 (cons 14 (cons 15 (cons 1 (cons 2 nil)))))) (ti-ret 16))))))) nil)) none)))) nil)) none))) nil)) none)))))))))
    ```

    Every register on one path is written once, as in the live line. The comment at
    `:1260-1262` states that the wrapper returns the fresh `Bytes` alone and the caller
    builds `PoolReadR` from it and the pool it passed (E267); that the three arms exit with
    -22 on a negative offset, a negative length, and a length past the room left after the
    offset; and that the room is `size - off`, which cannot wrap once both are non-negative
    and `size > 0`, where `off + len` could (§2, the length's refusal).
  - `sys.chiral:1243-1244`, in `nb-pool-write`, the two lines become these, column for
    column, and its header comment at `:1226` reads `bounds-check off>=0 &&
    len<=size-off,` for `off+len<=size,`; the file keeps its line count (counted in the
    scratch copy, 2,942 newlines before and after):

    ```
              (t-seq (ti-prim 10 (op-sub) 6 1)                  ; room = size - off
              (t-seq (ti-prim 11 (op-lti) 10 7)                 ; room < len ?  (OOB)
    ```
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
     golden, R3 at 40 B per read (16 B if `E264` is built), and R9, R10 and R11 against §4's
     fixed reading, stdout `before` alone and exit 234. A difference stops the step
     unpromoted.
  4. Promote.
- **Size:** about 48 lines of `lib/`: `lower.chiral` about 32 (data and table 4, `thr-of`
  4, `mk-thr` 12, the `emit-call` arm 6, comment 6), `compile-back.chiral` 5, `sys.chiral` 1
  line rewritten and about 6 of comment, and in `nb-pool-write` 2 lines and 1 comment line
  rewritten, `crossing-wraps.chiral` 1 of comment; `corpus.tsv` re-recorded,
  `Q` re-pinned with a six-line note. S. The design's 100 lines counted the gate's 60 here.
- **Commit:** one, by pathspec, naming `C2 == C3`, Phase 25's red set (R6 alone), the R
  subjects' readings and PRB-180, the read's wrap and PRB-181 closed. The wrapper may stop building the cell only where the caller builds
  it (design `:274-276`), and N61's record and `Q` are hashes of ELFs this step moves, so all
  of it is one commit. The base revision names this commit and moves in step 2.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same blob until two
> consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. A comment-only
> edit counts.

### Step 2: Phase 93

- **Target:** new `prog/e267-pool-read.prog` (the generator), new
  `prog/gate-pool-read.chiral` (the judge), new `tools/test/pool-read.sh` (the driver), new
  `tools/test/samples/e267/` (the subjects of rows R4 to R7 and R9 to R11),
  `tools/bench/neuron-loop.sh` (the `subjects` mode), one line of
  `tools/test/run-tests.sh`, `tools/test/apply-word.sh` (`E185_BASE_REV`'s default),
  `docs/elements/ledger.md:520`, the roster row in `docs/arcs/emitted-speed-arc.md`, rows
  appended at the end of `records/emitted-speed-arc.md`, and the `state` and `checked`
  lines of PRB-180 and PRB-181 in `records/lenses/problems.md`, edited in place so no line
  below moves.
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
  - PRB-180 to `CLOSED`, naming step 1's commit, R9 and M-NEG, and R10 with M-WRAP for the
    wrap the audit found beside it; PRB-181 to `CLOSED`, naming the same commit, R11 and
    M-WRAPW.
- **Size:** about 440 lines: generator 140, judge 170, driver 90, eight subjects 85,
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
  - **W and K, the wrapper and the row:** W1 `wrap np=3 cona=0 rets=10,11,13,16`; K1 exactly
    one `row`, `pool-read PoolReadR pr-r val=bytes field=1 arg=0`.
  - **R, end to end** (compiled by the compiler under test, run under `ulimit -s unlimited`,
    each against its step 0 golden, R9 to R11 against the fixed reading they state):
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
    - R8 the bench's `rmw` subject at 100,000 updates: `sink=` and `bytes=` equal step 0's;
    - R9 the negative length, two subjects, each creating a 4,096 B pool, printing
      `before`, and reading with a length computed by a helper as `(- 0 k)`, so no literal
      reaches the call: `e267/neg_len.chiral` at offset 0 with length -1, and
      `e267/neg_off.chiral` at offset 8,192 with length -4,096, the case where the old
      second arm passes an out-of-range offset. Each: stdout `before` alone and exit 234,
      the third arm's `exit_group(-22)`. Step 0 reads exit 135 for both (PRB-180);
    - R10 the wrapping sum, `e267/wrap.chiral`: prints `before`, then reads 1 byte at offset
      9,223,372,036,854,775,807, computed by a helper, of a 4,096 B pool binding
      `(pr-r _ p2)`: stdout `before` alone and exit 234, the second arm's exit. Step 0 reads
      exit 139 (§2, the length's refusal; the audit's `wrapr`);
    - R11 the write's wrapping sum, `e267/wrapw.chiral`: prints `before`, then writes the
      one byte of `(str->bytes "A")` at offset 9,223,372,036,854,775,807, computed by a
      helper, into a 4,096 B pool and closes it: stdout `before` alone and exit 234, the
      write's size arm. Step 0 reads exit 139 (PRB-181, the audit's `wrapw`).
- **Named phase:** Phase 93, `tools/test/pool-read.sh`, judged by `prog/gate-pool-read.chiral`.
- **Mutants, each run:**

  | mutant | edit | kind | predicted red | what it shows |
  |---|---|---|---|---|
  | M-ARG | `thr-rows`' `(tt-bytes) 1 0)` becomes `(tt-bytes) 1 1)`: argument 1, the offset, named as the threaded field | generator and compiler | K1; L1 to L4 (`p=arg1`); T1 at every TFn holding a read (`ck-con` meets an `I64` register in a `Pool` field); R1 to R6 and R8 (the next crossing dereferences the offset as a pool) | the round trip refuses a wrong threaded field, which is the fact the rewrite rests on (design `:146-154`) |
  | M-CONA | two edits restoring the cell: `(cons 12 (cons 14 (cons 15 (cons 1 (cons 2 nil)))))) (ti-ret 16)` becomes `(cons 12 (cons 14 (cons 15 (cons 1 (cons 2 nil)))))) (t-seq (ti-cona 17 0 (cons 16 (cons 0 nil))) (ti-ret 17))`, and `(ti-fn "nb-pool-read" 3 17` becomes `(ti-fn "nb-pool-read" 3 18` | generator and compiler | W1 (`cona=1 rets=10,11,13,17`); R1 (exit 20, the read bytes a cell), R2, R3's `sink=`, R4 to R6, R8 | the listing row refuses a wrapper that builds the cell the caller now builds |
  | M-SIG | `nprim->ts`'s threaded case removed, so `pool-read` keeps `PoolReadR` as its signature's result | generator | T1 at every TFn holding a read, `return type annotation does not match signature`; every other row green | T1 reads the value-typed signature, and only the checker reads it |
  | M-BOUND | the size arm's exit, `(t-seq (ti-const 12 -22) (t-seq (ti-call 13 "nb-arena-fail" (cons 12 nil)) (ti-ret 13)))`, becomes `(t-seq (ti-const 12 0) (ti-ret 12))` | compiler | R7 and R10 (each program runs on and exits 0) | R7 and R10 read the size arm's exit of a read whose bytes nothing uses |
  | M-NEG | the length check removed: `(t-seq (ti-prim 9 (op-lti) 2 7)` becomes `(t-seq (ti-const 9 1)`, the tag of `false`, so the third arm never runs | compiler | R9 alone, both subjects: no exit 234, each dies of a signal as step 0 does (135 on this flow at `76bde4df`), since the size arm passes `4096 < -1` and `-4096 < -4096` as false | R9 reads the refusal of a negative length, PRB-180's route |
  | M-WRAP | the read's wrapping sum restored: `(t-seq (ti-prim 10 (op-sub) 6 1) (t-seq (ti-prim 11 (op-lti) 10 2)` becomes `(t-seq (ti-prim 10 (op-add) 1 2) (t-seq (ti-prim 11 (op-lti) 6 10)`, today's `size < off + len` | compiler | R10 alone: no exit 234, a signal as step 0 (139). R7 still exits, 5,004 being past 4,096 with no wrap, and R9 exits at the third arm | R10 reads a comparison that cannot wrap, the route this audit found beside PRB-180 |
  | M-WRAPW | the write's wrapping sum restored, two edits: `(ti-prim 10 (op-sub) 6 1)                  ; room = size - off` becomes `(ti-prim 10 (op-add) 1 7)                  ; end = off + len`, and `(ti-prim 11 (op-lti) 10 7)` becomes `(ti-prim 11 (op-lti) 6 10)`, today's text | compiler | R11 alone: no exit 234, a signal as step 0 (139). Every other subject writes inside its pool, where the two comparisons agree | R11 reads the write's comparison, PRB-181 |

  Every needle above was counted against step 1's line in a scratch copy of `sys.chiral`
  (§2, the wrapper's needles). The element-absent reading is step 0's on the promoted
  binary: R rows as above with R3 at 40 B, R9 at 135, R10 and R11 at 139. Each red set is predicted in the judge and compared, as Phase 61's are; a red set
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
  | 6, the index | an index used without validation | 129 (`:112`) | gate: the three arms validate `off >= 0`, `len >= 0` and `len <= size - off` before the copy (step 1's line); R7 with M-BOUND reads the size arm, R9 with M-NEG the length arm, R10 with M-WRAP the comparison, R11 with M-WRAPW the write's. The offset arm keeps today's text and has no mutant of its own, as today |
  | 6 | a range compared with no minimum check | 839 (`:675`) | gate, closing PRB-180: the third arm exits on `len < 0`, the two shapes measured 2026-11-08 at `76bde4df` (offset 8,192 with length -4,096, offset 0 with length -1, each exit 135) are R9's subjects, and M-NEG reddens R9. The refinement candidate is refused in §2 (the length's refusal) |
  | 6, found by this sweep | a sum that wraps before the bounds comparison, then an access past the buffer | 190 (`:165`), 680 (`:578`) | gate, closing the wrap this audit found beside PRB-180: the comparison is `size - off < len`, which cannot wrap once both lower bounds hold and `size > 0`; R10 reads offset 9,223,372,036,854,775,807 with length 1 (exit 139 today, `wrapr`), and M-WRAP reddens it. `nb-pool-write`'s `off + len` (`sys.chiral:1243`) wrapped the same way (`wrapw`, exit 139, PRB-181) and takes the same comparison; R11 reads it and M-WRAPW reddens it. The shard lists neither class, so [[banks/attack-position]] Shard 6 owes them a line |
  | 6 | microarchitectural state after transient execution | 1342 (`:922`) | limit: the bounds branch is no speculation barrier; below the language, and no row of this arc holds it |
  | 6 | an observable timing discrepancy | 208 (`:182`) | limit: the read's time follows `len`; no consumer in the tree reads at a secret offset or length |

- **Beside the phase:** every other phase green beside step 0's baseline with every
  subject's output unchanged, Phase 58's N61 green against the re-recorded `corpus.tsv`,
  Phase 61 green against the re-pinned `Q`, Phase 25 green against the moved base revision.
- **Done when:** Phase 93 is green with M-ARG, M-CONA, M-SIG, M-BOUND, M-NEG, M-WRAP and M-WRAPW
  each reddening exactly its predicted rows, the suite is otherwise as step 0's baseline, and the step 1
  commit names `C2 == C3`.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The cell's removal, 40 B to 16 B per read: `E264`'s row E6, or R3 here when `E264` is
    built first (design question 4).
  - A refined read surface over the raw `pool-read`, the counterpart of `mem-put-checked`
    (`lib/memory/mem-linear.chiral:26-28`): a `(refine I64 (>= 0))` length there would
    refuse a literal negative length at compile time, where this element refuses it at run
    time. No row owns it; the bound `off + len <= n` needs the binder-naming atom FD-26 §3
    finds missing.
  - A census of every `ti-bnew` producer for a cell with a negative length word, on which
    `nb-pool-write`'s missing length lower bound rests (§2, the length's refusal). No row
    owns it.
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
- **Ledger edit wanted** (the session's): `docs/elements/ledger.md:520`'s Check names
  `C2 == C3` and carries no row for PRB-180. It gains the negative length, the read's
  and the write's wrapping sums, each with its mutant, and Phase 93.
- **Related:** [[arcs/emitted-speed-arc]] requirement 8; [[arcs/parts/emitted-speed-X14]];
  `emitted-speed/X2` question 8, which stands; [[banks/attack-position]] Shards 6 and 7;
  [[banks/memory]].

## 6. SPEC audit, 2026-11-08

Read against the working tree at `4082413a` with other lanes' uncommitted hunks
(`docs/arcs/checker-core-arc.md`, `records/lenses/problems.md`, `tools/test/run-tests.sh`,
none of them a file this SPEC cites by line). No `lib/`, `prog/` or `tools/` file differs from
the drafter's `76bde4df`. No phase, build, lint or census ran. Two probes were compiled by
`bin/chirality` and run under `tools/contain/contain.sh -m 1024 -t 60`, one at a time:
`wrapr` (a 1-byte read at offset 2^63 - 1, exit 139) and `wrapw` (the same write, exit 139).

**Verdict: PASS.** No author-tier FLAG. PRB-180's fork is settled by principle in §2: the
kernel's refinement has no run-time fallback, and the catalog row keeps the source type.

| # | check | finding |
|---|---|---|
| 1 | Citation truth | every `sys.chiral`, `sys-linkage.chiral`, `compile-emit.chiral`, `crossing-wraps.chiral`, `lower.chiral`, `compile-back.chiral`, `check.chiral`, `erase.chiral`, `optimize.chiral`, `eff-lower.chiral`, `compile-front.chiral` and tool citation sampled opened and holds, as do the sibling SPEC spans (`E263` `:239-245`, `E264` `:150`, `:286-288`, `:417`, `E265` `:199-201`, `E280` `:76-78`, `E283` `:61-62`) and the design spans read (`:96-100`, `:146-154`, `:222-224`, `:274-276`, `:284-292`). FIX: §2's compiler-code row said the ledger's Check reads "C1 == C2"; it names `C2 == C3` now (`docs/elements/ledger.md:520`) |
| 2 | Code-forces honesty | the Shape D targets agree with the live code. FIX: PRB-180, assigned to this element after drafting, was carried as a non-goal; §1, §2 (the length's refusal), §3 and §4 now carry it. The audit found the sum `off + len` wraps with both operands non-negative and measured it (`wrapr`); the comparison is rewritten in the same edit. By the session's decision this element also takes PRB-181: `nb-pool-write`'s two comparison lines change the same way, and it gets no length arm, since no subject can build a `Bytes` with a negative length word (§2). Design question 3 settles the arms' exits, which stay `nb-arena-fail` with -22, and leaves their tests open; the third arm and the rewritten comparison are the refusal PRB-180's owner line names |
| 3 | Plan sizing | step 1 one commit with the build rule and `C2 == C3`, now rewriting the one `nb-pool-read-t` line; the line is given whole, generated from the live line's structure (which it regenerates byte for byte) with its parentheses balanced. The write's edit keeps `sys.chiral` at 2,942 newlines, counted in the scratch copy. Step 2 one commit, no compiler source, now also closing PRB-180 and PRB-181 in place |
| 4 | Gate soundness | FIXes: W1's `rets` and every wrapper needle re-pinned to step 1's line, each needle counted at one line by `grep -cF` in a scratch copy; M-BOUND's needle re-taken, since `(t-seq (ti-call 13 "nb-arena-fail" (cons 12 nil)) (ti-ret 13))` alone would match `nb-pool-write`'s `:1248` as well; M-BOUND's red set gains R10. Rows R9 (two subjects), R10 and R11 and mutants M-NEG, M-WRAP and M-WRAPW added, the write's needle carrying its comment because `(t-seq (ti-prim 10 (op-sub) 6 1)` alone matches the read's line too; each red set derived from the arms' arithmetic; step 0 reads both rows as the hole and stops if either already exits 234 |
| 5 | Residue | every `E#` named is minted. FIX: PRB-180 left the residue; the compile-time read surface and the census of negative-length producers entered it |

**Position sweep, Shards 6 and 7.** Each of the eight classes the bank lists has a row in §4:
843, 822 and 839 by gate, 129 by gate across the three arms, 686 by type, 170 by
construction, 1342 and 208 as limits. The sweep found one class the shard does not list, a
sum that wraps before the comparison (190, 680, `CVCWECSV:165`, `:578`), held here by gate
and owed a line in [[banks/attack-position]] Shard 6.

**Image pins and order.** The ledger's Check names `C2 == C3` (`docs/elements/ledger.md:520`).
The three pins move as `E265` and `E266` move them: `corpus.tsv` and `Q` in step 1 from the
candidate, `E185_BASE_REV` in step 2 to step 1's commit, whichever lands later re-recording
over the earlier. Either order with each of `E263` to `E266` holds (the order table); the
third arm adds no shared source. Phase 93 is free: no `run_phase 93` in
`tools/test/run-tests.sh`, working tree included, and no doc but this SPEC names it.

**Prior art.** FD-26 §3 for the length fork; no new query ran. The fork's in-tree precedent
is `mem-put-checked` over the raw `pool-write`.

**Not verified here.** No red set was measured; M-NEG's, M-WRAP's and M-WRAPW's are derived
from the arms, and the step 0 readings of R9, R10 and R11 rest on the drafter's two probes
and the audit's `wrapr` and `wrapw`, run on the same binary. Whether the TAL emitter accepts the new line is step 1's
own build.
