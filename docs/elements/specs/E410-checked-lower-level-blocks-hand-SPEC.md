---
element: E410
slug: checked-lower-level-blocks-hand
title: **Checked lower-level blocks, the hand library among them**
design: arcs/parts/lowering-and-emit-LE56.md
status: blocked
updated: 2026-11-22
---

# E410 SPEC: **Checked lower-level blocks, the hand library among them**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE56.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at HEAD `11f9d23c`, 2026-11-22. `git diff a170c33b 11f9d23c -- lib/` touches
three files, all `E383`'s (`4e744209`): `lib/lowering/compile-front.chiral`,
`lib/module/loader.chiral`, `lib/ports/fd.port`. The three library files are unchanged
since the design's re-audit, and the audit's walker (`walk.py`, archived in
`records/probes/session-5ac3cc62-le56-audit.tar.xz`) reproduces its census at HEAD to the
site: 179 hand functions with string names (`sys.chiral` 129, `bytes.chiral` 46,
`sys-linkage.chiral` 4), all distinct; 585 literal callees, every one a hand function but
`nb-start-sp`; twelve functions reusing a register at 164 sites. The 162 of the design's
§8 is the count at `c33b7022`. Paths stand under `lib/lowering/tal/` until `E330` moves
them. This run's walkers and outputs are archived in
`records/probes/session-5ac3cc62-e410-spec.tar.xz`. No build or probe ran: every finding
below is a reading of the live source.

**Status: blocked.** §2 records two places where the code will not admit §5a's rules as
written. Both need a `revisit` of the design with this run as trigger. The plan in §3 is
complete apart from the two seats the revisit fills, and each of those seats is named
where it falls.

## 1. Deliverable

- **After this runs:** a top-level def at `LowerBlock` is a block. Every compile reads it
  off its term into a typed `TFn` and admits it by B1 to B9. A program reaches it through
  `(extern u T)`, and J checks the join at both ends. Every hand function in `sys.chiral`,
  `bytes.chiral` and `sys-linkage.chiral` is such a block: admitted at the compiler's
  self-compile, carried as data, erased into every image, and placed by `E301`'s
  allocator. A block the allocator declines or `place-check` refuses runs on `rd-param`,
  with its name, walk index and reason in the refusal list, and the gate pins the
  library's refusals at zero.
- **Chosen shape:** Shape A with Shape D2 (design §5, "Chosen: Shape A with Shape D2"),
  with question 5 ruled (a) at `records/author-calls.md:788`. Questions 1 to 17 are
  carried as settled.
- **Non-goals:** `enforcement/N8`'s `ck-fn` call site over lowered output (question 10);
  the kernel-side syscall entry (`CM15`) and the user-level context switch (`LE65`); the
  typed crossing instruction (`CM7`); argument widths (`SC8`); the upper seat of a buffer
  the kernel writes (`M16`); linear usage inside a block (`CM10`); fuel (`N74`); the
  emitter's own `TIFn` fixtures (question 17).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `ssa.chiral:22-23` `TalTy`, `:27-37` `Instr`, `:43` `TFn` | two types, four instructions, `LowerBlock`, `BConv` beside `TFn` | five `TalTy` arms, ten `Instr` arms; every name the design adds (`tt-addr`, `tt-raw`, `i-sys`, `i-bptr`, `i-rget`, `i-rput`, `LowerBlock`, `lower-block`, `BConv`, `bc-own`, `bc-named`, `bconv`, `n-sys`, `n-bptr`, `n-rget`, `n-rput`, `ti-rput`, `mach-rpt`, `nb-cstr`) is free under `lib/` and `prog/` | agrees |
| every exhaustive `case` over `Instr` | carriers in `erased-nf`, `reify`, `ir` | exhaustive at `erase.chiral:294-326` (`erase-instr`) and `:434-452` (`tp-instr`), `check.chiral:247-273`, `upper/optimize.chiral:100-111`, `:150-161`, `:208-219` (`fold-instr`, `uses-instr`, `rmap-instr`), `eval.chiral:165-221` | constrains: each of these gains four arms. `optimize` never sees a block (row 19), so its arms answer the instruction unchanged; `eval`'s `i-sys` arm halts naming the form, since the interpreter has no kernel |
| `erase.chiral:298-303` | `i-const` erases by its annotation | the arm is exhaustive over `TalTy` | constrains: `tt-addr` and `tt-raw` constants answer `xi-err`. No literal is an address (`check.chiral:191`'s `_ false` already refuses both) |
| `erased-nf.chiral:22-24`, `:28-41` | `n-sys`, `n-bptr`, `n-rget`, `n-rput` | the header states the neutral form holds no `ti-sys` or `ti-bptr`; `NInstr` has thirteen arms | agrees: the four arms join, and the header's sentence is corrected in the same commit |
| `ir.chiral:21-40`, `:61-79` `ti-callee`; `mach/mach.chiral:74-75`, `:153-156`; `mach/emit-core.chiral:64-65`, `:138-139`, `:193-194`; `x64/mach.chiral:768`, `:781` | `ti-rput` is `ti-sput`'s encoder less the eight-byte skip | `ti-rget` threads through exactly these sites (`E392`). `ti-callee` is exhaustive with no `_` | agrees: `ti-rput` takes `ti-rget`'s path site for site, with the `Mach` field `rpt` and `x-rpt` beside `x-rgt` |
| `check.chiral:68-77` `tal-ty=?` | each new type related to itself alone, outside `tt-word`'s wildcard | the first arm answers `true` for `tt-word` against anything, and every ground arm admits `tt-word` on the right | constrains: both directions of the `tt-word` arms exclude `tt-addr` and `tt-raw`, so an address passes no `tt-word` seat (`slot-val-ty`'s `sw64` store at `:220` among them) |
| `check.chiral:270-272` `i-sget` | no load mints an address except `i-rget` at `sw64` from a `tt-raw` base | the arm binds `dst` at its annotation `ty` unchecked, so a slot read annotated `tt-raw` would mint one | constrains: the arm refuses `ty` at `tt-addr` or `tt-raw`. Row A17 |
| `check.chiral:169-180` `ck-app`; `compile-back.chiral:65-71` `prim-table` | the prim table types `+` and `-` of an address and an `i64`, `-` of two addresses, and comparisons over one type | a prim's type is one `TalSig` per name, found by `tck-sig-assoc`; the program's prims come from `nprims->table` over prelude's externs (`prelude.chiral:64-74`), so `<i` is `(I64 I64) -> Bool` | constrains: the address rules are an arm in `ck-instr`'s `i-prim` case, tried before the table when an operand is `tt-addr` or `tt-raw`. They are not table rows, since one name cannot carry two signatures |
| `check.chiral:247` `ck-instr`, `:347` `ck-fn` | `i-sys` is typed at "the row's result (B4)" | `ck-instr` sees `CEnv` and the register file alone; `CEnv` (`ssa.chiral:54`) holds prims, fns, datas and lits, with no registry and no label, and is built at 24 sites (`compile-back`, `upper/lower`, `upper/optimize`, `check`, `ssa`, three `prog/` fixtures, `tools/test/tal-check.sh`) | constrains: `CEnv` gains a fifth field, the registry's rows with their argument kinds and result, and `E346`'s walk state carries the block's label. `ck-instr`'s `i-sys` arm reads the row by label and number. B4's extent verdicts are a per-site summary beside `E346`'s `tck-fn-acc`, which B4 judges |
| `ck-app`'s `tys=? sigrets tys` (`:175`) and `ck-term`'s `t-ret` (`:311-316`) | the non-returning `i-sys` takes the block's declared result (B4) | a call to a block is typed at that block's one declared result. `nb-arena-fail` (`sys.chiral:118-123`) has its result returned directly by `nb-arena-commit` (`I64`), `nb-pool-create` (`PoolR`), `nb-pool-write` (`Pool`) and `nb-pool-read` (`Pair`). `nb-sys-exit-group`'s result is returned by `wrap-halt` (`sys-linkage.chiral:77`) and by `nb-spawn-in-pty` (`sys.chiral:879-912`) | constrains: one non-returning block per result type its callers return it at, each registered at 231 in `target-linux.manifest`. At HEAD that is three twins of `nb-arena-fail` and one of `nb-sys-exit-group`, re-counted at step 4's base. Mutant ML6 collapses one twin |
| `compile-emit.chiral:463-466` `emit-elf-m` | J is "a judge at emit beside `arity-offender`"; under D2 "the constants are erased and appended" | `emit-elf-m` receives `NFn`s, literals, the entry and ports, with no types and no data environment. The upper names' lowered `TalSig`s exist in `back-program-x` (`compile-back.chiral:425-429`, `prims`), and so do the datas `erase-fn` needs. The library is prepended, not appended: `native-lib ++ link-lib ++ with-buf-lib obj` (`:466`) | constrains: J and the library's erasure sit in `compile-back`. `emit-elf-m` takes the erased library as an argument in place of reading the three constants, and its three callers (`compile-all.chiral:51`, `prog/zero-subject.chiral:96-99`, `prog/e273-i64str-subject.chiral:50-52`) pass it. J's judgment and messages are the design's |
| `compile-all.chiral:34-51` | the reader runs "in the front half" | the flow is `front-load`, `front-round`, `back-program-x`, `emit-elf-m`. Admission needs the `Sig` (terms, sheets), the `CEnv` and the registry together | constrains: admission is called from `ca-round` with the `Sig` and `back-program-x`'s environment, and answers the admitted `TFn`s beside the lowered ones |
| `lib/module/loader.chiral:284-304` `cat-fenced`; `lib/typing/kernel.chiral:116`, `:251`, `:265` | B2 and B3 extend the crossing refusal | the coordinate is closed and fenced at load; each finished `Sheet` (name, cat, alt, exports) lands in `sig-sheets`, and an unannotated module gets none. `KAlt` is `alt-upper`, `alt-tal`, `alt-metal`, and `E330` spells the keyword `(alt lower)` | constrains: B2 and B3 read `sig-sheets` at admission, a block def charged to no sheet failing B2. `loader.chiral` is not edited, so `E383`'s hunks there are not met |
| `compile-front.chiral:71-77` `term->ntalty`, after `E383` | J compares `term->ntalty` of `T` with the block's signature | `E383` (built `4e744209`) lowers every porttype to `nt-data X nil`, so `Fd`, `Sock`, `LSock`, `Clock`, `Timer`, `Env`, `Backend`, `Pty` and `Secret` reach J as constructor-less data | **refuses**: refusal R2 below |
| `sys.chiral:1630-1641`, `:1646-1697`, `:1703`, `:1736`, `:1762-1771` (the pool) | the five laundering functions go "onto `tt-raw` and the raw forms" | the pool's base comes from `mmap` (`:1675`), is tested `base < 0` (`:1677`), is stored into a byte cell (`:1685`), and is read back as an integer by `nb-pool-write`, `nb-pool-read` and `nb-pool-close` | **refuses**: refusal R1 below |
| `erase.chiral:50-56`, `:93-98`; `E300 SPEC:27-31`, `:41` | B5's environment holds "the declarations, port types read through `E300`'s pin reader" | `E300`'s `hdecl-dctors` projects every field as `tt-word` for `data-class` and `dctor-index`. Under `ck-con` (`check.chiral:195-207`) a `tt-word` field admits any argument | constrains: B5's datas carry the declared field types. A program's own declaration is used where it holds the name, and otherwise the pin text, or one of `E300`'s four internal texts, is read at its field types by a reader from `Sexp` to `TalTy` (about 60 lines, in the reader's budget) |
| `tools/test/tal-check.sh:85-87`, `:402-412` (G18) | `check.chiral` joins the closure (question 10) | G18 asserts `def ck-prog` is absent from the compiler blob. The script is unregistered and exits red on G18 alone (`:8-11`) | constrains: step 2a inverts G18 to read `check.chiral` inside the closure, reached from admission. Registering the script is `enforcement/N8`'s (§5) |
| `compile-back.chiral:236-275` `lower-pool`, `opt-tfns`; `E363 SPEC:78`, `:410` | a block is its text | `lower-pool` folds and filters every `TFn` in its pool. `E363`'s S step weakens a failed callee seat there, and `E369`'s S.3p pins library seats against it | constrains: admitted blocks never enter `lower-pool`, so no fold or S rewrites a block, and B5 reads each block at its declared seats. Mutant ML7 routes the blocks through it |
| call edges among the three files | the library rewritten "one file per step" | `bytes.chiral` calls only itself (40 edges); `sys.chiral` calls `bytes.chiral` (87), itself (174) and `nb-start-sp` (1); `sys-linkage.chiral` calls `sys.chiral` (5). B5 resolves an `i-call` only against a known signature (`check.chiral:258-260`). One mutual pair, `nb-cgw-down` and `nb-cgw-pass` | constrains: the files go in the order `bytes`, `sys`, `sys-linkage`. `sys.chiral` splits by call depth (92 functions at depth 1 or less, then 37), with the pair in one commit |
| `erase.chiral:343-349` | each wrapper returns its upper name's type | a `Unit` crossing's call is followed by `(n-con dst 0)`, which overwrites the wrapper's result | agrees: the overwrite stays, redundant once the wrappers return `Unit`. Retiring it would move every image that calls a `Unit` crossing, and that move is not this element's |
| `E346 SPEC:144-177` | "after `E346`'s steps 1 to 4" (question 9) | `E346` step 4 (F9 at a continuation's entry) waits on `E319`, while question 9 lets `E319` and this element land in either order | constrains: B4 reads F2, F3, F5 and F11, all from `E346` steps 1 to 3. Step 4 binds only where `E319` has landed, which is the one reading under which both clauses of question 9 hold |
| B9, `E334 SPEC:157`, `:304-476` | `bc-named` is entered in `E334`'s image table, read by encoders and by `E301`'s checker | the table is `E334` step 3. The encoders read it at `E334` step 4 and the checker at step 5, both after `E301` | constrains: until step 6, B9 admits `bc-own` alone and refuses `bc-named`, naming the wait (row A25). Step 6 admits `bc-named` |
| `sys.chiral:3516`, `:3444`, `:3646` | every boxed case types | six boxed cases; at `:3444` (`nb-rb-loop`'s result) and `:3646` (`nb-wait`'s `Reap`) one branch each, over one-constructor two-field data | agrees: each is exhaustive under `ck-term` (`:318-331`) once `E300`'s internal declaration names its type. The other 208 cases sit on a compare (207) or on `nb-match`'s `Bool` (1) |

- **Constraints carried into §3:** the arms in every exhaustive `Instr` and `TalTy` walk;
  the wildcard exclusion; `i-sget`'s refusal; the address arm in `i-prim`; `CEnv`'s
  registry field and the label in the walk state; the non-returning twins; J and the
  library's erasure in `compile-back`, with `emit-elf-m` taking the erased library;
  admission called from `ca-round`; B2 and B3 over `sig-sheets`; B5's typed datas; G18
  inverted; blocks outside `lower-pool`; the file order and `sys.chiral`'s depth split;
  `bc-named` refused before step 6.

- **Refusals.** Both have one root. A sys-face word whose type is not `tt-i64` (a raw
  address, a kernel handle) is made from an integer, or tested as one, somewhere in the
  library. §5a gives a block no typed route for that: `tt-raw` comes only from a syscall
  row, a parameter, or `i-rget` at `sw64` from a `tt-raw` base; "the comparisons over one
  type; no other form reads an address as an integer"; and every result is checked by
  `tal-ty=?`.
  - **R1, the pool's base.** `nb-pool-create` holds `mmap`'s result as `tt-raw` (B4). It
    then tests `base < 0` against an `i64` zero (`sys.chiral:1677`), which the comparison
    rule refuses. It stores `base` into the `[base|size]` byte cell through `nb-put-u64`,
    whose value seat is `tt-i64` (`:1685`), which `tal-ty=?` refuses. `nb-pool-write`,
    `nb-pool-read` and `nb-pool-close` read the base back out of that cell as `tt-i64`
    (`:1703`, `:1736`, `:1762-1771`), and pass it to `munmap`'s `raw` argument and to the
    raw store. No form turns that integer back into `tt-raw`: `i-rget` mints one only from
    a `tt-raw` base, and the cell's payload address is `tt-addr`. The design's interior-
    pointer limit (§5b, Shard 7's last row) covers words the kernel reads. It does not
    cover a raw address the block itself stores and reloads.
  - **R2, a handle at the floor after `E383`.** `E383` carries every porttype as
    `tt-data X nil`, a carrier with no constructor that "enters only as an extern's or a
    typed callee's result", and its design takes the minting routine to be hand code that
    reads no declaration (`docs/arcs/parts/lowering-and-emit-LE80.md:274-275`). This
    element makes that routine typed. At HEAD at least 15 library rows bind an upper name
    whose type holds a porttype: 14 of the 54 `crossing-wraps` rows (`sock-send`,
    `sock-recv`, `sock-send-fd`, `sock-recv-fd`, `sock-accept`, `sock-close`,
    `lsock-close`, `fd-close`, `time-mono`, `sleep-ms`, `poll2`, `env-open`, `env-view`,
    `env-close`) and `adopt-fd` among the 38 `prim2lib-table` rows. A block cannot return
    an `i-sys` result at `Fd`, since B4 types it `tt-i64`. It cannot pass an `Fd` to a
    syscall's `int` argument, and it cannot test a returned handle against 0. `nb-id` sits
    under eight rows of distinct types (`erase.chiral:165-201`: `Str -> Bytes`,
    `Bytes -> Str`, `I64 => Fd`, `Str => Backend`, `be-base` and three seal exits). One
    block signature cannot meet all eight, and `adopt-fd`'s `I64 => Fd` is a mint no
    typed body can perform. The 2026-11-22 re-audit read the design at `a170c33b`, before
    `4e744209`.
  - **Owed:** a `revisit` of `docs/arcs/parts/lowering-and-emit-LE56.md` with this run as
    trigger, for R1 and R2 together. Neither is re-decided here. Answers within reach of
    the chosen shape, for the revisit to weigh:
    - a B4 result kind for a value-or-errno word that splits it into a typed value
      branch and an `i64` errno branch, which would answer `mmap`'s sign test and every
      handle-minting row;
    - a handle argument kind, which admits a named carrier at a syscall's descriptor
      argument;
    - a seam rule under which a carrier meets a block's `tt-i64` only at a library row,
      as `tt-raw` meets `I64` only at a crossing row today, never at a program extern;
    - `i-rget` minting `tt-raw` from a `tt-addr` base, or the pool's witness held as raw
      memory.

    The revisit seats its answer in B4 and the prim rules (step 2b), in J (steps 3 and
    4c), and in the pool and handle routines (steps 4b1 and 4b2). Steps 1, 2a, 2c and 3
    read nothing either refusal touches.

## 3. Change plan (ordered, commit-sized)

Every step touching `lib/` or `prog/` owes the build rule
(`docs/definitions/working-discipline.md`, "The build rule"): `build-new`, test, promote;
generations from the same blob until two consecutive ones are byte-identical; a non-empty
check before every `cmp`; a stop at `C4`. Every build and every gate run goes on
shredtower through `tools/contain/remote.sh` (its header: a committed REF or `-w`,
`contain.sh`'s cap, `-o` to copy results back), never on the sandbox VM. One `lib`-touching
build is in flight at a time, and a build made on an older base is re-run on HEAD before
it lands. Each step names its expected first agreement. Where a step expected at
`C1 == C2` reads `C1 != C2`, the rule continues to `C3`, and the cause is named before
promotion.

### Step 0: preconditions (no commit)

- **The revisit** of §2's R1 and R2 is closed, and its answer is read into steps 2b, 3,
  4b and 4c by name.
- **Built first:** `E330` (every path under `lib/lowering/lower/`, `LowerTy`, `LowerSig`,
  `(alt lower)`); `E334` steps 1 to 3 (`ConvK` and `callconv` on `TalSig`, `TFn` and
  `NFn`; `conv-rec`; the image table; J2); `E262` (the pins, the compiler-known table);
  `E300` (`pin-decl`, the four internal texts, the library named); `E346` steps 1 to 3,
  and step 4 only where `E319` has landed (§2). Step 6 also waits for `E301` steps 4 and
  5 and `E334` steps 4 and 5. Built already: `E383` (`4e744209`), `E392`.
- **Either order:** `E319`, `E336`, `E363`, `E393`, `E408`. Whichever lands second adds
  the other's arms (`tt-lin`, `t-cont`, `t-jump`; `tt-sec`; `tt-ghost`, `tt-ix`,
  `i-ghost`, `i-gcopy`) to the reader and to every walk in §2, and types the other's
  hand functions (`E393`'s four, with `nb-pool-zero` moved to `native-lib`; `E408`'s
  crossing routine). If `E363` step 3 has landed, row L9 runs from step 2a.
- **After this element:** `E346` steps 5 and 6 (`E346 SPEC:285-312`); `E369` both steps
  (`E369 SPEC:149-157`), which read step 5's library signature list `lib-sigs` and
  `nb-bslice`'s trap arms as B5 admits them.
- **Re-taken by name at the base:** every target in §2. A moved line is re-pinned, never
  re-decided. The census is re-run with the archived walker: functions, callees, the
  twelve and their 164 sites, the call depths, the non-returning callers, the
  porttype-bearing rows.
- **Phase 199,** re-grepped as `Phase 199`, `phase 199` and `run_phase 199` across
  `tools/test/run-tests.sh`, `docs/elements/specs/`, `docs/arcs/parts/` and
  `.planning/`. At HEAD the highest claim is 197 (`E409`), and 190, 191, 193, 194 and
  196 are held. If 199 is taken, use the next free number and state it in step 1's
  commit.
- **Baselines,** taken on shredtower at the base:
  - the suite's summary line;
  - Phases 37, 58, 59, 61, 65, 66, 70, 71, 95, 100, 132, 135, 136, 177 and 191 at their
    pins;
  - every corpus ELF;
  - a per-label listing of every library routine through `lib/lowering/listing/mach.chiral`,
    saved as `tools/test/samples/e410/lib-listing.base`;
  - the self-compile's time and peak, and e126's compile time;
  - J's library census before the rewrite. This is a probe over the converter's faithful
    typing (step 4), counting rows whose block signature differs from the upper name's
    lowered type. Its output is archived, and its count is quoted in step 4c's commit.

### Step 1: the forms and their carriers

- **Target:**
  - `ssa.chiral`: `tt-addr` and `tt-raw` in `TalTy`; `i-sys`, `i-bptr`, `i-rget` (with
    `rty`) and `i-rput` in `Instr`; `BConv` and `LowerBlock`.
  - `erased-nf.chiral`: `n-sys`, `n-bptr`, `n-rget`, `n-rput`, and the header corrected.
  - `reify.chiral`: four arms.
  - `ir.chiral`: `ti-rput` and its `ti-callee` arm.
  - `mach/mach.chiral`: `rpt` and `mach-rpt`.
  - `emit-core.chiral`: three arms, at `cenv-step`, `res-def-kill` and `emit-instr`.
  - `x64/mach.chiral`: `x-rpt`.
  - `erase.chiral`: `erase-instr`'s and `tp-instr`'s arms; `i-const`'s two refusals.
  - `check.chiral`: `tal-ty=?` with the wildcard exclusion; `ck-instr`'s `i-bptr` arm
    (a `tt-bytes` source, result `tt-addr`), its `i-rget` and `i-rput` arms (base
    `tt-raw`, offset `tt-i64`, value `tt-i64`, `rty` `tt-raw` only at `sw64`), and the
    `i-sget` refusal. Its `i-sys` arm answers `tck-err "sys: admission's (E410 step 2b)"`
    until step 2b.
  - `upper/optimize.chiral`: three arms. `eval.chiral`: four arms.
- **Agreement:** `C1 == C2`. Nothing produces the forms, so no emitted byte moves.
- **Gate:** Phase 199 registered with rows F1 to F4 and mutant MW.
- **Size:** about 230 lines.

### Step 2a: the reader, admission without the sys face, the program route

- **Target:**
  - A new module, `lib/lowering/lower/block-read.chiral` (named under `E330`'s stem).
    `read-block` walks a def's kernel `Term` into a `LowerBlock` value and answers
    `rb-err` at any variable, `let`, `lam`, application of a non-constructor, or
    reference to another def (B1). It has one arm per constructor of `ssa.chiral` and of
    the sums it imports at the base: `SlotW`, `Bx`, `Constraint`, `SymOp`, `ConvK`,
    `Conv`, `CLoc`, `BConv`.
  - The `Sexp`-to-`TalTy` reader for B5's datas (§2).
  - A new module, `lib/lowering/lower/block-admit.chiral`, holding:
    - B2 and B3 over `sig-sheets`;
    - B5, `ck-fn` under the image environment: lowered `def-sigs`, the block signature
      list, `nb-heap-allocated` at `tt-i64` and `nb-start-sp` at `tt-raw`, and the typed
      datas;
    - B6 against `E262`'s table, `mach-fin`'s labels and `nb-arena-grow`;
    - B7, the allocation walk under `nb-arena-grow`'s call closure;
    - B8's single-assignment test, which reports here and gates from step 6;
    - B9 for `bc-own` alone, with `bc-named` refused naming step 6.

    Each refusal names the block and the rule.
  - `compile-all.chiral`'s `ca-round` calls admission and hands the admitted `TFn`s to
    `erase-prog` outside `lower-pool`.
  - Question 2's skip: an appended library label that a closure block took is dropped
    before `first-dup-go`.
  - `tools/test/tal-check.sh`'s G18 inverted.
- **Agreement:** `C1 == C2`. The compiler's closure holds no block yet.
- **Gate:** rows A1 to A6, A16 to A25, P1, L9 where `E363` has landed; mutants M1, M2,
  M3, M5, M6, M7, M9, MS, ML7.
- **Size:** about 650 lines.

### Step 2b: the sys face and B4

- **Target:**
  - `CEnv`'s registry field, at all 24 constructor sites.
  - `E346`'s walk state carries the label.
  - `ck-instr`'s `i-sys` arm, with the result per row: `tt-i64`; `tt-raw` for `mmap`;
    the block's declared result for `exit_group`.
  - The address arm in `i-prim`.
  - B4's kinds `int`, `raw`, `path`, `cell e` and `out-cell e`, plus the kinds the
    revisit adds. Extents are judged from the per-site summary by `E346`'s entailment
    over F2, F3, F5 and F11. A parameter-borne cell, offset or extent proves nothing
    without a declared entry range. B4 also enforces `E76`'s label and number at
    admission.
  - `target-linux.manifest`'s `sys-row` gains its argument kinds, its extent column and
    its result, about 55 row edits, with `sys-check.chiral`'s reader extended.
    `ck-tiprog` keeps its two bindings at emit.
- **Agreement:** `C1 == C2`.
- **Gate:** rows A7 to A15 and B4F2, B4F3, B4F5, B4F11, P2; mutants M4a, M4b, M4F2,
  M4F3, M4F5, M4F11.
- **Size:** about 420 lines.

### Step 2c: the library modules hold blocks alone

- **Target:**
  - `bytes.chiral`'s six upper helpers (`:575-631`: `cell-new`, `bget-u16-le`,
    `bget-u32-le`, `bput-u32-le`, `bput-u8` and the sixth at the base) move to
    `lib/memory/bytes-helpers.chiral`. `SysBinding`, `cw->binds` and `sys-bindings`
    (`sys-linkage.chiral:84-93`) move to `lib/module/sys-binding.chiral`.
  - The 15 importers are repointed: `lib/protocol/term.chiral`,
    `lib/protocol/grid.chiral`, `lib/runtime/poll.chiral`,
    `prog/scriba/command-loop.chiral`, six under `prog/samples/`, four under
    `tools/test/samples/`, and `lib/module/sig-derive.chiral`.
- **Agreement:** `C1 == C2`. The Phase 58 rows whose blobs hold a moved file are
  re-pinned, measured at step 0.
- **Gate:** the importers' phases at their pins.
- **Size:** about 120 lines moved, 15 import lines.

### Step 3: J for program externs

- **Target:** `lib/lowering/lower/block-join.chiral`, called in `back-program-x`. For
  each `(extern u T)` whose `u` is a program block's label, `T`'s lowered `TalSig` is
  compared with the block's parameters and results: count first, then position by
  position under `tal-ty=?`, with `tt-str` and `tt-bytes` one cell. `tt-addr` meets no
  upper type. A mismatch names `u`, the block, the position and both types. The
  library's rows join at step 4c, once their blocks exist. Each half is whole for the
  rows it reads.
- **Agreement:** `C1 == C2`.
- **Gate:** rows J1, J3, J4; mutant MJ.
- **Size:** about 120 lines.

### Step 4: the library typed, beside its constants

The library is written as blocks beside the `TIFn` constants, which still feed every
program image. At the self-compile the closure's blocks are admitted, and by question 2's
skip they are emitted in place of the appended copies. The mechanical part is generated
by a one-shot converter from each `TIFn`, `E300`'s names and a hand-written signature per
function. The converter is kept in the step's probe archive, not the tree, and row L3
checks what it writes. The deliberate edits are written by hand:

- the twelve renumbered;
- the laundering functions, as the revisit settles them;
- the five helpers handed an address (`nb-sys-connect`, `nb-sys-bind`,
  `nb-sys-recvmsg`, `nb-sys-execve`, `nb-sys-execveat`) taking their cells;
- `nb-sys-poll` refusing a count its cell cannot hold;
- the sendall pair declaring `0 <= off <= len`;
- the environment loads at `i-rget`'s `tt-raw`;
- the non-returning twins;
- the path callers through `nb-cstr`.

Each module declares `(module ... (cat B) (alt lower))`.

- **4a: `bytes.chiral`.**
  - Scope: 46 functions; `nb-cstr` (a terminator appended, an interior zero refused);
    `nb-id` moved to `lib/lowering/lower/id.chiral` at `(cat A)`, in the forms the
    revisit gives R2's eight rows. Three renumber: `nb-cell-i64`, `nb-cell-put-i64`,
    `nb-get-u64`, 90 sites.
  - Agreement: `C1 == C2`. The compiling binary already admits and skips; only the
    compiler's own layout moves, identically in `C1` and `C2`.
  - Gate: rows L1 and L2 over the typed set; mutants ML1, ML2.
  - Size: about 1,250 lines.
- **4b1: `sys.chiral`, call depth at most 1.**
  - Scope: 92 functions, every one-syscall helper among them. `nb-sys-winsz`,
    `nb-sys-tcgets` and `nb-sys-ptsno` renumber, so register 7 holds one type each.
  - Agreement: `C1 == C2`.
  - Size: about 2,000 lines.
- **4b2: `sys.chiral`, call depth 2 and over.**
  - Scope: 37 functions, `nb-cgw-down` and `nb-cgw-pass` together. Six renumber:
    `nb-argv-fill`, `nb-scan-nul`, `nb-pkt-argc`, `nb-pollfd-fill`, `nb-pollfd3-fill`,
    `nb-spawn-in-pty`, 74 sites in `sys-lib` with 4b1's three. The pool routines are
    here, in R1's answer.
  - Agreement: `C1 == C2`.
  - Size: about 2,700 lines.
- **4c: `sys-linkage.chiral` and J's library rows.**
  - Scope: the four wrappers return their upper names' types. `cw-entry-fn` builds each
    entry at its crossing's lowered type, admitted by B5. J's rows go live over every
    `prim2lib-table` row, every `crossing-wraps` row (the `heap-allocated` row against
    `x64/mach.chiral:572-588`) and `nb-arena-grow` against `:552-566`. Every mismatch
    J's census lists is corrected in this commit, `sys.chiral`'s blocks included. The
    step-0 count is quoted, and the census reads zero.
  - Agreement: `C1 == C2`.
  - Gate: rows J2, L4, L5; mutant ML6.
  - Size: about 150 lines.

### Step 5: the library delivered as checked data

- **Target:**
  - `native-lib`, `buf-lib`, `sys-lib` and `link-lib` become lists of `LowerBlock`, and
    the `TIFn` constants are deleted.
  - `compile-back` erases them under the program's datas plus `E300`'s declarations, and
    `emit-elf-m` takes the erased list. `with-buf-lib` and `pure-lib-offender` read the
    erased forms.
  - `lib-sigs`, the library's one signature list, is read off the constants. B5, `E369`'s
    S and `N8` read it.
  - `ti-conn` and `ti-ncase` are retired from `ir.chiral` and every walker `E300` gave
    them. `hand-resolve.chiral` keeps `pin-decl`.
  - Phase 37's M2 needle and Phase 61's MB12 needle are re-aimed at the new texts, with
    their red sets unchanged.
- **Agreement:** `C1 == C2`. The self-compile's closure already supplied every library
  label at step 4. Program images move.
- **Gate:** rows L3, L7, X1; mutant ML5.
- **Size:** about 200 lines changed, about 4,800 deleted.

### Step 6: the blocks on the allocator (after `E301` steps 4 and 5, `E334` steps 4 and 5)

- **Target:**
  - Every block's erased `NFn` joins `E301`'s label map in `emit-elf-m`, the library's
    and a program's alike.
  - A decline or a `place-check` refusal emits under `rd-param` with its `PlRef` (block,
    walk index, reason) returned beside the bytes. A labelled block never slots: its
    refusal is `pk-refuse`.
  - B8 goes live. B9 admits `bc-named`: its record is judged by `E334`, entered as the
    label's row in the image table, and refused by C6 when its certificate is refused.
  - `E334`'s seed and J2 are narrowed to labels with no `bc-named` block.
  - The commit names owed rows (5) and (6) of the design's §6 for the session to open.
- **Agreement:** `C2 == C3`. The compiler places its own library, so `C1`, emitted under
  the old discipline, differs from `C2` for that reason alone.
- **Gate:** rows P3, L6, A25 flipped to an accept; mutants ML3, ML4, ML2 re-read at L6.
- **Size:** about 120 lines.

**Where it splits.** If the session wants two elements, the cut is after step 3. The
first element would hold the forms, the reader, admission, the program route and J for
program externs, gated by fixtures. The second would hold steps 4 to 6, the library. The
cost is the design's §6 coupling: the library is the census that proves the forms
suffice, so the first element ships forms that only fixtures have exercised. Step 0's
converter dry run over all 179 functions, typed and checked against hand-built `TFn`s,
recovers that proof before step 1 lands. Inside the element, 4b1 and 4b2 are the largest
commits, and each lands alone.

## 4. Conformance gate

- **Baseline:** Phase 199 absent; the suite at its step-0 summary line; the phases
  listed in step 0 at their pins; `lib-listing.base`.
- **Named phase:** Phase 199, "checked lower-level blocks, the hand library among them
  (E410)". Its pieces:
  - `tools/test/lower-blocks.sh`;
  - the judge `prog/gate-lower-blocks.chiral`, which imports `block-read`,
    `block-admit` and `block-join` and prints one verdict per fixture blob;
  - the subject `prog/e410-blocks-subject.chiral`, which imports the three library
    modules, so its compile admits every library block;
  - fixtures under `tools/test/samples/e410/`.

  Every name is free at HEAD. Mutants are substitutions on a scratch copy of `lib/`,
  each `cmp -s`'d against its base before it runs. Judge mutants rebuild the judge.
  Library mutants compile the subject over the copy.
- **Rows:**
  - **F (forms):**
    - F1: each new form erases, reifies and encodes. `ti-rput` at `sw8`, `sw16` and
      `sw64` round-trips through `x-rpt` and `x-rgt`.
    - F2: `tal-ty=?` answers false for `tt-addr` or `tt-raw` against `tt-word`, both
      directions.
    - F3: `i-const` at `tt-raw` refused.
    - F4: `eval`'s `i-sys` halts naming the form.
  - **A (admission refusals, each naming its rule):**
    - A1: a `let` (B1). A2: a reference to another def (B1).
    - A3: no coordinate (B2). A4: `(alt upper)` (B2).
    - A5: a byte instruction in `(cat A)` (B3). A6: an `i-sys` in `(cat A)` (B3).
    - B4 refusals: A7, an integer at a `cell` argument; A8, a length from another cell;
      A9, a caller's cell at an `out-cell` argument; A10, an unterminated path; A11, an
      unregistered block; A12, a constant extent past a smaller cell; A13, a slice
      offset no fact bounds; A14, a count past its cell; A15, an address handed in as a
      parameter.
    - A16: an ill-typed block (B5). A17: an `i-sget` annotated `tt-raw` (B5).
    - A18: `tt-addr` at a `tt-word` seat (B5).
    - A19 to A21: blocks named `nb-sys-write`, `str-cat` and `nb-heap-allocated` (B6).
    - A22: an allocating callee under `nb-arena-grow` (B7).
    - A23: `cv-own` under `bc-named` (B9).
    - A24: a `bc-named` record with two arguments in one register (B9).
    - A25: before step 6, `bc-named` refused naming the wait.
  - **B4's facts, one accept row each:**
    - B4F2: `write` with its length taken by `i-blen` of the same cell.
    - B4F3: `fstat` into a cell made at a constant length of 144.
    - B4F5: the sendall slice under its compare.
    - B4F11: `o + e` added under the overflow test.

    The B4F11 row also carries a refusal: the add with no test, which wraps.
  - **P (accepts):**
    - P1: a `(cat A)` block adds two integers, called through `(extern u (-> I64 I64 I64))`,
      and exits 42.
    - P2: a `(cat B)` block writes through a registered crossing's block and exits 42.
    - P3 (step 6): a block that redefines a register runs on `rd-param`, exits 42, and
      stands in the refusal list with its name and the decline.
  - **J:**
    - J1: an extern `(-> Str I64)` over a block taking `tt-i64` is refused naming
      position 0.
    - J2: the census over the library's rows prints zero, beside the step-0 count.
    - J3: a `tt-raw` result at a `prim2lib-table` row is refused.
    - J4: `tt-addr` at any row is refused.
  - **L (library):**
    - L1: every library block admitted, the count printed (179 at HEAD, plus the twins,
      `nb-cstr` and the base's additions).
    - L2: the walker reads zero redefinitions over the typed library. Each of the twelve
      is named with its block, and the four former type changes (register 7 in three
      blocks, register 12 in `nb-argv-fill`) read one type per register.
    - L3: each label's listing equals `lib-listing.base` except the labels in
      `lib-listing.moves`, each listed with its cause: renumbered frame, wrapper result,
      twin, cell-taking helper, `nb-cstr`, poll guard, sendall entry, raw form.
    - L4: B7's closure computed equals the six named (`nb-arena-commit`, `nb-arena-fail`,
      `nb-get-u64`, `nb-put-u64`, `nb-put-u32`, `nb-sys-mprotect`).
    - L5: `cw-entry-fn`'s entries admitted, one per crossing.
    - L6 (step 6): Phase 98's A1 and A2 over every library block. The placed count
      equals the admitted count, and the refusal list over the library is pinned at
      zero, each entry printed with block, walk index and reason.
    - L7: every phase that runs hand code stays at its pin: 37, 59, 61, 65, 66, 70, 71,
      95, 100, 132, 135, 136, 177, 191. Pty and pool have no registered phase, so 199
      runs `e103_pty_roundtrip`, `e104_pty` and `e120_pool_roundtrip` and pins their
      output and exit.
    - L9: a block's declared seat survives `lower-pool` untouched.
  - **X1:** every corpus ELF compared with step 0's. The moves are exactly the labels of
    L3's moves file, under slot emission; after step 6, every image re-pinned with the
    placed count.
- **Mutants, each run, with the row it reddens:**

  | mutant | change | reddens |
  |---|---|---|
  | MJ | J dropped | J1 compiles |
  | M5 | B5 dropped | A16 compiles |
  | M4a | B4's length tie dropped | A8 compiles |
  | M4b | B4's extent proof dropped | A12 compiles |
  | M4F2 | B4 handed no F2 tie | B4F2 refused |
  | M4F3 | no F3 | B4F3 refused |
  | M4F5 | no F5 | B4F5 refused |
  | M4F11 | F11's test skipped | B4F11's refusal compiles |
  | M3 | B3 dropped | A5, A6 compile |
  | M1 | B1 admits a `let` | A1 compiles |
  | M2 | B2 dropped | A3, A4 compile |
  | M6 | B6 dropped | A19 to A21 compile |
  | M7 | B7 dropped | A22 compiles |
  | M9 | B9's `callconv` match dropped | A23 compiles |
  | MW | `tt-addr` related to `tt-word` | A7 and A18 compile |
  | MS | `i-sget`'s refusal dropped | A17 compiles |
  | ML1 | one constant altered in a block outside the moves file | L3 red naming it |
  | ML2 | one of the twelve given back one reuse site | L2 red naming block and site; at step 6, L6's pin red |
  | ML3 | one library label struck from the label map | L6's placed count one short |
  | ML4 | the refusal list emptied before it is returned | P3 reads no entry |
  | ML5 | the skip dropped | L1's subject fails at `first-dup-go` |
  | ML6 | one non-returning twin collapsed into `nb-arena-fail` | L1 refused at the caller's `t-ret` |
  | ML7 | admitted blocks routed through `lower-pool` | L9 red |
- **Done when:** Phase 199 is green with every row of the landed steps and every mutant
  convicting its named row; the suite matches its step-0 summary line, apart from Phase
  199's rows; L6's library refusal pin reads zero; and the build rule converged at the
  agreement each step names.

## 5. Residue and links

- **Blocking:** the `revisit` of `docs/arcs/parts/lowering-and-emit-LE56.md` for R1 and
  R2 (§2).
- **Deliberately unbuilt:**
  - the `ck-fn` call site over lowered output, and registering
    `tools/test/tal-check.sh` once G18 is inverted (`enforcement/N8`);
  - the `tt-word` wildcard's repair (`enforcement/N15`, `E345`);
  - the kernel-side syscall entry (`chirality-machine/CM15`); the context switch
    (`lowering-and-emit/LE65`);
  - `CM7`, `SC8`, `M16`, `CM10`, `N74`;
  - the redundant `Unit` overwrite at `erase.chiral:346`, which moves every image that
    calls a `Unit` crossing and belongs to an image-moving row of its own;
  - a never-returning result type, which would retire the twins. That is a roster row
    owed in `lowering-and-emit`, for the session to open.
- **Follow-on:** `E346` steps 5 and 6; `E369`; owed rows (5) and (6) of the design's §6
  (the `rd-packed-cert.md:40-43` amendment, the `emitted-speed/X19` revisit against
  `:788`).
- **Prior art:** FD-14 (TAL's register file, WebAssembly's validation at load), FD-175
  (proof-carrying code), FD-202 (Jasmin, regalloc2's operand constraints), FD-214 (the
  eBPF verifier's size argument against its memory argument, B4's extent). The design's
  unpinned `asm` operand-constraint shapes stay owed. R1 and R2 have no pinned precedent:
  `records/findings.md` holds no row for `rustix`, a value-or-errno split, or `-4095`.
  How a typed syscall layer turns a raw return into a typed value or an errno (rustix's
  owned-descriptor returns, Go's `syscall` package, seL4's capability return path) is
  owed research for the revisit, unpinned.
- **Related:** [[arcs/lowering-and-emit-arc]] `LE41` (`E300`), `LE51` (`E330`), `LE52`
  (`E319`), `LE54` (`E334`), `LE55` (`E336`), `LE59`, `LE64` (`E346`), `LE65`, `LE68`
  (`E363`), `LE72` (`E369`), `LE80` (`E383`), `LE84` (`E392`); [[arcs/emitted-speed-arc]]
  `X19` (`E301`); [[arcs/enforcement-arc]] `N8`, `N15`, `N70` (`E262`), `N74`, `N75`;
  [[arcs/chirality-machine-arc]] `CM7`, `CM10`, `CM15`; [[arcs/syscall-custody-arc]]
  `SC4`, `SC8`; [[arcs/memory-discipline-arc]] `M15`, `M16`; [[banks/attack-position]];
  [[working-discipline]].
