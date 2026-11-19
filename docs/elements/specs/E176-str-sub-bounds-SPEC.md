---
element: E176
slug: str-sub-bounds
title: **`str-sub` does not clamp — an out-of-range end index SEGFAULTS, and a prelude comment claims the opposite**
design: arcs/parts/diagnostics-L5.md
status: audited
updated: 2026-11-18
---

# E176 SPEC: **`str-sub` does not clamp — an out-of-range end index SEGFAULTS, and a prelude comment claims the opposite**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/diagnostics-L5.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** a slice request through `nb-bslice`, reached by both
  `str-sub` and `bslice`, with `i < 0`, `j < i` or `j > len` ends the process
  with status 70 and the one stderr line `bounds: nb-bslice start`,
  `bounds: nb-bslice order` or `bounds: nb-bslice end`. It returns no
  slice. Every in-range request returns the slice it returns today.
  `(str-sub "abc" 0 999995)` stops exiting 139, and PRB-116's
  `bslice s -1 15` stops returning 16 bytes. `str-starts-with` and scriba's
  `complete-prefix` answer `false` for a prefix longer than the subject by a
  length test, and neither slices out of range. The class's fail routine,
  `nb-bounds-fail`, lands first as a commit of its own with its gate rows, in
  the naming form §2 fixes, which is what `E250` step 3, `E252` step 2 and
  `K67`'s load wait on.
- **Chosen shape:** Shape E for the primitive, ruled by the author
  (`records/author-calls.md:97`, *"E: trap"*), and Shape β for the consumers,
  the design's call (`docs/arcs/parts/diagnostics-L5.md:575-580`, `:679-695`).
  The trap covers all three range cases (`:602-606`, question 2 at `:719`).
  That `j < i` traps is the design's derivation from `:96`, `:97` and its §2,
  marked as such at `:750-752`; the design's ⚑ of 2026-11-18 (`:905`) reads
  it as covered by `:97`'s words, *"never returns a wrong value"*, and this
  SPEC carries it as settled. The ending
  is (a) of `docs/decisions/decision-bounds-trap-form.md` §4: one out-of-line
  routine for the class, one line naming the operation and the bound, a
  status of the class's own.
- **Non-goals:** the guard audit the trap pulls in, `diagnostics/L6`, which
  gates step 3 (§3); `bget`'s inline read, `diagnostics/L7`; the other
  caller-indexed routines (`nb-unpack32`, `nb-unpack16`, `nb-brepeat`,
  `nb-bover`), `diagnostics/L8`; the pool's `-22` endings, owed to a revisit of
  `L8` (`docs/decisions/decision-bounds-trap-form.md` §5); the byte
  instructions trapping themselves, `records/author-calls.md:98` ruled D,
  homed at `enforcement/N19`; the compile-time refusal of a reachable trap,
  cell J, `enforcement/N18` to `N22`; the inline stubs and the label helper of
  `E250` and `E252`; one sum for every alarm class, `diagnostics/L9` and
  `lowering-and-emit/LE49`; a length-indexed `Str` (design question 4).

The design covers `bslice` by construction: `lib/lowering/tal/erase.chiral:161`
maps `str-sub` and `bslice` to the one routine `nb-bslice`. PRB-116's negative
start is the design's `start < 0` case (`docs/arcs/parts/diagnostics-L5.md:99`),
so it is in scope here. The design leaves out the remaining caller-indexed
routines; they are `diagnostics/L8`'s, as the brief for this run required.

## 2. What the code forces

Read 2026-11-18 at HEAD `1b561d16`. E273 (`6d9fcd28`) and E265 (`c3c88e3b`)
last moved `lib/lowering/tal/bytes.chiral`; every line below was re-taken
after them. The design's `erase.chiral:115` and `bytes.chiral:150-155` have
moved. ⚑ *Audit 2026-11-18 at `9f0c3272`: no file under `lib/`, `prog/` or
`tools/test/` moved since `1b561d16`; every cited line re-read there, four
re-pinned (the pool's endings, `nb-sys-exit-group-t`, the `x-fin` stub).*

**Today's behaviour, probed** (`tools/contain/contain.sh -m 1024 -t 600 --
bin/chirality run`, one fixture of five lines, committed binary):
`(str-len (str-sub "abcdef" 5 2))` prints 0; `(str-len (str-sub "abc" 0 99))`
prints 99; `(blen (bslice <15 bytes> -1 15))` prints 16; `(str-len (str-sub
"abcdef" 0 6))` prints 6; `(str-len (str-sub "abc" 0 999995))` is SIGSEGV,
exit 139. The design's §2 table and PRB-116's measurement both reproduce.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the externs (`lib/prelude/prelude.chiral:83`, `:98`) | untouched pure arrows (Shape E, design `:330-331`) | `(extern str-sub (-> Str I64 I64 Str))`, `(extern bslice (-> Bytes I64 I64 Bytes))` | agrees. One comment line above `:83` states the trap (step 3) |
| the mapping (`lib/lowering/tal/erase.chiral:161`) | both names to `nb-bslice` (design `:84`, cited `:115`) | `(cons (pair "str-sub" "nb-bslice") (cons (pair "bslice" "nb-bslice")` | agrees, at `:161` |
| the routine (`lib/lowering/tal/bytes.chiral:147-162`) | one `j < i` test, its arm the empty slice, the copy arm `j - i` bytes (design `:743-747`) | `(ti-fn "nb-bslice" 3 9 ...)`: `r3 := 0`, `r4 := j < i`, tag 0 `ti-bnew 5 3` and return, tag 1 `r6 := j - i`, `ti-bnew 7 6`, `nb-copy (7 0 3 1 6)`, return | agrees. The routine has no `blen` of its subject today, so the `end` test adds `ti-blen` |
| the comment (`bytes.chiral:128-146`) | rewritten to the three traps (design `:752-754`) | `:128-132` says `j > len` still faults and `str-starts-with` depends on it; `:134-146` is the arm-tag trap, measured | constrains: `:128-132` rewritten, `:134-146` kept, and the two cross-references to it re-pointed in step 3: `:664-665` (*"nb-bslice's comment (:134-147)"*) and `:768` (*"(:130)"*) |
| the arm tags (`bytes.chiral:134-146`) | binding every new `ti-tcase` (design `:754-755`) | tag 0 is the arm where the comparison holds; a swap type-checks and shows first at gen3 | constrains: the build stops only at `C2 == C3`, and the gate's mutant MT is the swap, run directly (§4) |
| the hand form (`E300`, `docs/elements/specs/E300-hand-written-tal-routine-names-SPEC.md`, `audited`, ledger `design`) | none | `E300` turns every `ti-tcase` and `ti-con` in `native-lib`, `link-lib` and `buf-lib` into its named `ti-ncase` and `ti-conn`, and refuses the literal forms at emit | constrains: the new arms are written in whichever form HEAD holds at step 0. If `E300` is built, each Bool case is a `ti-ncase` on `Bool` |
| the fail routine | `nb-arena-fail` under its own status, or `wrap-halt` with a message (design `:324-327`) | `nb-arena-fail-t` is `exit_group(code)` with no line (`lib/lowering/tal/sys.chiral:118-123`); `wrap-halt-t` writes and exits `1` (`lib/lowering/tal/sys-linkage.chiral:72-78`), and `1` is `nb-arena-commit`'s ceiling code (`sys.chiral:127-128`) | constrains: a routine of the class's own, `nb-bounds-fail`, on `wrap-halt-t`'s shape: it calls `nb-sys-write` and `nb-sys-exit-group` and holds no `ti-sys`. Both endings the design named fail regularity as the decision note's (c) and (f) do (`decision-bounds-trap-form.md` §3) |
| the syscall registry (`lib/lowering/tal/sys-check.chiral:31-37`, `lib/lowering/tal/target-linux.manifest:23`, `:43`) | `nb-arena-fail → 231` reused (design `:349-352`) | one number per routine name: `ck-sys` looks a routine's name up and compares one `nr` | constrains: a routine that wrote and exited through its own `ti-sys` would need two numbers under one name. Calling the two registered crossings needs no registry row, as `wrap-halt-t` needs none |
| `E204`'s closed library (`lib/lowering/compile-emit.chiral:362-415`, called at `:455`) | a `ti-call` out of `native-lib` resolves (design `:333-339`, measured 2026-09-10) | `plib-instr` refuses a `native-lib` routine that holds a `ti-sys` or calls a name outside `native-lib` (`:380-388`). `E204` was built after the design measured (`491936ed`), and its gate's E1 mutant is exactly a `native-lib` routine calling `nb-arena-fail` (`tools/test/extern-honesty.sh:151`) | **constrains.** `decision-bounds-trap-form.md` §5 left the route to this SPEC. Taken: `E204` admits the class's ending as substrate, as it already passes arena growth (`:366-368`). §3 step 1 states the rule; the second route, a TAL instruction that lowers to the jump as `ti-bnew` lowers to `nb-arena-grow`'s call, adds a `TInstr` constructor and an evaluator arm for one call site. This SPEC does not take it |
| `E204`'s gate (`tools/test/extern-honesty.sh:224-230`) | none | mutant M2's needle is the call text `(pure-lib-offender (app-tfn native-lib buf-lib) prim2lib-table)`, its replacement `(pure-lib-offender nil nil)` (`:226`), and its leg re-runs every row of the file under the mutant compiler, A1 to A3 among them (`:115`, `:131`, `:135`) | constrains: the call at `compile-emit.chiral:455` keeps its text, and the admission lives inside `pure-lib-offender`, so M2's needle matches once. ⚑ *Audit 2026-11-18: this cell read that the replacement "still empties E1 to E3". It does not: under step 1 `pure-lib-offender lib t` walks the fixed `bounds-lib`, whose routines call `nb-bcat` and `nb-i64s`, members of no `lib` when `lib` is `nil`, so every emit refuses and A1 to A3 join M2's set for a reason that is not the closure being off.* Step 1 sets M2's replacement to `(none)`, the closure off, and its red set stays E1 to E3 |
| the image (`compile-emit.chiral:453`; `prog/zero-subject.chiral:99`; `prog/e273-i64str-subject.chiral:52`) | the routine in one flat label namespace (design `:333-337`) | three builders assemble an image from `native-lib` and `link-lib`; none names any other list | constrains: the routines join `link-lib` (`sys-linkage.chiral:111-112`), so every builder carries the label `nb-bslice` will call, Phases 56 and 71's subjects included |
| the TAL argument register (`lib/lowering/x64/mach.chiral:550-566`; `sys.chiral:166-172`) | none | `x-fin`'s `arena-grow` stub loads `rdi` with `nb-arena-grow`'s `reg0` and calls it by name | agrees: a routine's `r0` arrives in `rdi`, so an inline site enters `nb-bounds-fail` by `mov edi, imm32` and a jump, and a TAL site by `ti-const` and `ti-call` |
| `str-starts-with` (`lib/prelude/string.chiral:14-17`) | Shape β: a length test, then an in-range slice (design `:560-570`) | `(str-eq (str-sub s 0 (str-len prefix)) prefix)` under the false comment; `lib/lowering/compile-back.chiral:20` imports the module, so it is in the compiler's closure, and `docs/elements/specs/E310-every-label-lowering-invents-one-SPEC.md` names a compiler site, `(str-starts-with "$applyn" nm)`, that reads past a short name today | agrees. It lands in the trap's commit, since the trap without it ends the compiler at that site |
| `str-strip-prefix` (`string.chiral:20-24`) | inherits from its guard (design `:112`) | `cond` on `str-starts-with`, then `(str-sub s (str-len prefix) (str-len s))`, in range once the guard holds | agrees, no edit |
| `complete-prefix` (`prog/scriba/completion.chiral:5-10`) | β: call `str-starts-with`, or the same guard (design `:564-565`) | an open-coded copy of the same slice under a second false comment; the module imports `prelude/prelude` alone | constrains: it calls `str-starts-with` (one derivation), and the module imports `prelude/string` |

**The census, comment-stripped, at HEAD.** Measured by
`sed 's/;.*//' | grep -oE '\((str-sub|bslice)[[:space:])]'` over every
`.chiral`, `.prog`, `.manifest` and `.port` under `lib/` and `prog/` of
`git archive HEAD`, and classified by a paren-balanced reading of the third
argument (a scratch tool outside the tree):

| name | lib | prog | all | C1, end is `(str-len s)` or `(blen s)` of the subject | C3, end is the length of another value | C2, end rests on a guard |
|---|---|---|---|---|---|---|
| `str-sub` | 36 | 258 | 294 | 133 | 2 | 159 |
| `bslice` | 76 | 55 | 131 | 20 | 0 | 111 |

The design measured 135 and 115 on 2026-09-10 (`:121-125`); `prog/` has grown.
**Two sites read past the end by construction**, both C3:
`lib/prelude/string.chiral:17` (`str-starts-with`) and
`prog/scriba/completion.chiral:10` (`complete-prefix`). Each is β's. Every
caller of `str-starts-with` (120 comment-free lines name it, its def among them)
reaches the read through the one site, so β repairs them together.
`str-strip-prefix` reaches it through its guard. The 270 C2 sites, and any
caller that reaches `j < i` and expects `""` today, are `diagnostics/L6`'s
population (design `:773-781`). A C2 site may also pass a negative start from an
unchecked `str-find` (design `:99`); `L6` reads those too.

**The naming form, fixed here for the class.** `E250` SPEC `:72-92` and
`E252` SPEC `:68-79` wait on it. Taken: **(ii), an argument set at the site.**

- One routine, `nb-bounds-fail`, of one `I64` argument, the pair code
  `16 · op + bound`. It never returns. It may be entered by `ti-call` from a TAL
  routine or by a jump from inside an emitted frame, with the code in `rdi`.
- The operations: 1 `nb-bslice`. Reserved: 2 `range-guard` (`E252`); 3 to 10,
  `E250`'s eight operations in `bits-mem-all` order, each printed by its
  printed name. A later member takes the next free code.
- The bounds: 1 `start` (an index below zero), 2 `end` (an end past the
  length), 3 `order` (an end below the start). Reserved: 4 `pos`, 5 `len`
  (`E252`'s `pos` and `len`; its `end` is 2). `E250`'s two bounds read `start`
  and `end` unless its SPEC names others, which then take the next free codes.
- `nb-bslice`'s three codes: 17 start, 18 end, 19 order.
- An inline site's stub is `E250`'s and `E252`'s to emit, under their
  label helper: `mov edi, <code>` then a `jmp` to the label `nb-bounds-fail`,
  10 bytes, as `E250` SPEC `:81-86` counts it. This element emits no stub and
  writes no helper, since it has no inline site. What this SPEC fixes for
  them is the routine's label, `nb-bounds-fail`, present in every image
  through `link-lib`, and the code each stub loads. The stub's own label, the
  one a site's `jcc` targets, is the helper's to name, one per code, so
  "the label in `E176`'s form" (`E250` SPEC `:265`, `E252` SPEC `:68-79`) is
  a label the helper derives from the pair's code.
- The jump entry, the routine entered from inside an emitted frame with no
  return address pushed, is exercised by `E250`'s G7 and `E252`'s failing rows,
  the first inline sites. Here the routine is entered by `ti-call`, which E266 emits as a tail jump (⚑ below); it
  never returns, so neither entry reads the return slot.
- A member that adds a pair appends its name to the routine's table in the same
  commit as its first site.

(i) needs an entry routine per pair in every image, growing with each member,
and its names would be built here ahead of their operations. (iii) needs a
per-site table the image lacks (`decision-bounds-trap-form.md` §5,
`lib/lowering/x64/elf.chiral:56`). (ii) serves both kinds of site through one
interface and keeps the inline site's 6 bytes.

**The line and the status.**

- The line is `bounds: <op> <bound>` and a newline, written to fd 2 in one
  write. An op or bound outside the table prints as its decimal number through
  `nb-i64s`, so `16 · 200 + 9` prints `bounds: 200 9`. The line carries no
  operand value (`decision-bounds-trap-form.md` §4, secrecy; values wait on
  `K68` and `KL1`). It cannot name the calling site: `nb-bslice` has three
  parameters and no caller identity (design `:362-369`), and a per-site table is
  (iii).
- The status is **70**. Measured free: no `exit 70`, `ob-exit 70` or
  `status 70` under `tools/test`, `prog`, `lib` or `docs/decisions`. The
  substrate's endings hold `1` (`wrap-halt-t`, `nb-arena-commit`'s ceiling),
  `2` (`nb-arena-commit`'s mprotect refusal), `-22` read as 234 (the pool,
  `sys.chiral:1335`, `:1396`, `:1403`, `:1419`), and the judge floor reserves
  99 (`lib/evidence/gate-judge.chiral:142-144`). Go's 2 (FD-137) is taken here;
  Rust's status is unpinned (FD-137 §6). The number itself has no source; a
  program may return 70 as its own value, and the line tells the two apart.

**Prior art.** FD-137 (`records/findings.md:4473`): Go and Rust reach an
out-of-line runtime routine that names the failure; Go exits 2; libc++, Swift
release and Rust `immediate-abort` trap inline and print nothing. FD-40
(`:632`): the field divides on whether the failure is observable, and the clamp
that reports nothing is the shape no source defends. FD-63 (`:1995`): a halting
bounds check counts as enforcing memory safety. Queried 2026-11-18,
`grep -n -i 'exit status\|exit code' records/findings.md` near FD-137 finds no
pinned status for Rust; no step rests on one.

- **Constraints carried into §3:** the routine on `wrap-halt-t`'s shape in
  `link-lib`; `E204`'s admission inside `pure-lib-offender` with the call text
  kept and M2's replacement read as `(none)`; the routine's commit ahead of the trap's; the comment rewrite with its
  two cross-references; `ti-blen` for the end test; the hand form HEAD holds;
  `complete-prefix` onto `str-starts-with`; β in the trap's commit; every image
  moves at steps 1 and 3.
- **Refusals:** none. The live code admits Shape E and Shape β.

## 3. Change plan (ordered, commit-sized)

Steps 1 and 3 edit the compiler's closure and owe the build rule
(`docs/definitions/working-discipline.md:15-50`): `build-new` from the blob,
the suite, promote, a non-empty check before every `cmp`,
`(ulimit -s unlimited; …)` on every build, a stop at `C4`. Both change what
every image holds, so **the first agreement is `C2 == C3`**, and a `cmp C1 C2`
that differs reports a correct build. Steps 2 and 4 touch `tools/test/` alone
and build nothing. Each step's rows and mutants land in its commit.
`tools/contain/contain.sh -m 1024 -t 600` wraps every probe; a build runs
under `contain.sh`'s fixed cap, one at a time, and no other lib-touching build
is in flight.

**Waits and order.** Step 1 waits on nothing outside this file. Step 2 follows
step 1. Step 3 waits on step 2 and on **`diagnostics/L6`**, the guard audit:
every C2 call in the compiler's closure and in `prog/` shown in range or
repaired (design `:773-781`, `:788`; `docs/arcs/diagnostics-arc.md:280`). `L6`
is `E314`, built (`7ca76a97`) and short of clearing step 3 (⚑ below), and step 3's wait
clears when `L6`'s audit and repairs are in the tree, not when its design
passes. `E250` step 3, `E252` step 2 and `K67`'s load wait on step 1 alone (`decision-bounds-trap-form.md`
§4, *The wait*).

Steps 1 and 2 build without `L6`. Step 1 adds a routine that no `native-lib`
routine calls until step 3, so every slice returns what it returns today, the
C2 population is untouched, and no compile in step 1's cycle can end with
status 70. Step 2 builds nothing. Until `L6` lands, step 3 does none of these:
edit `nb-bslice-t` in a tree that can land; build or promote a binary whose
`native-lib` holds the trap; land `str-starts-with`'s or `complete-prefix`'s
edit, which ride the trap's commit (§2); register rows N, T, S or C, the MBC
mutant, or `E176_BEFORE_REV`, which read red against today's routine; set
PRB-24, PRB-47 or PRB-116 FIXED, or the ledger row built. Its `C3` compile is
the evidence that `L6` was complete for the compiler's closure, which a build
ahead of `L6` would spend on a known-incomplete audit.

### Step 0: re-checks, no commit

- **The lock.** The promotion lock on `bin/chirality-bin` is agent-tier
  procedure with no human-tier home: `.planning/DISPATCH-QUEUE.md`,
  "Promotion lock on `bin/chirality-bin`" (`:1230`). Before steps 1 and 3, wait for
  any live `LOCK` to release, append
  `LOCK bin/chirality-bin: <session> for E176 step <n> from <HEAD>`, and after
  the landing commit
  `RELEASE bin/chirality-bin: <session>, E176 step <n> at <commit> (binary <sha8>, <bytes> B)`.
- **A worktree of HEAD**, outside the shared tree. Every step edits there, and
  no other session's hunk is staged.
- **The base is its own fixpoint**, in the worktree: `prog/compiler.prog`'s
  blob resolved with `chirality_blob_file`, checked non-empty and saved;
  `bin/chirality-bin` compiles it to `C1`, checked non-empty and `cmp`ed equal
  to `bin/chirality-bin`. A difference stops the run.
- **The phase.** Phase 115, re-grepped as `Phase 115`, `phase 115` and
  `run_phase 115` across `tools/test/run-tests.sh`, `docs/elements/specs/`,
  `docs/arcs/parts/` and `.planning/`. Taken today: every run-tests line,
  65, 70 to 74, 78, 79, 81, 90, 95, 98, 100 to 113, and 114
  (`docs/arcs/parts/baseline-alignment-AL1.md:294`). If 115 is taken, the next
  free, stated in step 1's commit.
- **The names.** `nb-bounds-fail`, `nb-bf-op`, `nb-bf-bd`, `bounds-lib`,
  `pure-lib-offender-in` and the gate's file names grepped free under `lib/`,
  `prog/` and `tools/`.
- **The neighbours.** `E300`'s state (the hand form), `E302`'s (it edits
  `lib/prelude/string.chiral`), and any promotion landed since HEAD. A promotion
  on an older base is re-run on HEAD before it lands.
- **Every line cited in §2** re-read; a moved line is re-pinned in the commit
  and not re-decided.
- **The baseline:** the gate-check baseline saved (the suite, ledger-lint, the
  lens check), with Phase 25's R6, Phase 58's corpus and Phase 61's `Q` read
  green into it.
- **One heavy slice measured:** one build of the subject generator
  (`prog/e176-bounds-subject.chiral`, step 1) under `contain.sh`, its time and
  peak recorded. Phase 115 builds it once per mutant lib (§4); if the measured
  cost puts the phase over the suite's budget, the mutant tier runs in the
  expensive tier under `records/author-calls.md:549`, and every mutant is still
  run. MBC is one compiler build, under `contain.sh`'s fixed cap with
  `(ulimit -s unlimited; …)`, and sits in that tier from the start.

### Step 1: the class's fail routine, `E204`'s admission, Phase 115 rows B and P
- **Target:**
  - `lib/lowering/tal/sys-linkage.chiral`: `nb-bf-op-t` (op code to `Str`: arm
    1 builds `nb-bslice` one `ti-bput` per byte, any other code `nb-i64s`),
    `nb-bf-bd-t` (bound code to `Str`: 1 `start`, 2 `end`, 3 `order`, any other
    `nb-i64s`), `nb-bounds-fail-t` (below), `bounds-lib` holding the three, and
    `link-lib` (`:111-112`) as the four wrappers, then `bounds-lib`, then
    `sys-lib`, by `append TIFn` from `prelude/list` (imported by the module)
    so the set is stated once.
  - `lib/lowering/compile-emit.chiral`, the `E204` block (`:362-415`):
    `pure-lib-offender-in ends lib t` and `pure-lib-offender lib t` as
    `pure-lib-offender-in bounds-lib lib t`. The call at `:455` keeps its text.
    The block's comment states the admission.
  - `tools/test/extern-honesty.sh:226`, M2's replacement
    `(pure-lib-offender nil nil)` read as `(none)`, with a dated note: under the
    admission a `nil` library no longer empties the check (§2). Its needle and
    its red set, E1 to E3, do not move.
  - The gate: `tools/test/str-sub-bounds.sh`, `prog/gate-str-sub-bounds.chiral`,
    `prog/e176-bounds-subject.chiral`, and
    `run_phase 115 "str-sub and bslice trap out of range (E176)" str-sub-bounds.sh`
    after the last `run_phase` line present when it lands.
- **Change:**
  - `nb-bounds-fail (code)`: `op := code / 16`, `bd := code % 16`; the line
    `bounds: ` + `nb-bf-op op` + ` ` + `nb-bf-bd bd` + newline, joined by
    `nb-bcat`; `nb-sys-write (2, line)`; `nb-sys-exit-group (70)`; a sentinel
    `ti-ret`, the `nb-sys-exit-group-t` precedent (`sys.chiral:242-245`). The
    prefix, the space and the newline are built one `ti-bput` per byte, as
    `wrap-print-t` builds its newline (`sys-linkage.chiral:43-47`). The lines
    MS, ML, MW and MU edit (the status, `end`'s first byte, the write, the
    op table's default) each carry a trailing comment that makes them unique
    in the file.
  - `E204`'s rule, in `pure-lib-offender-in`: a `native-lib` routine may call a
    member of `native-lib` or of `ends`; each routine of `ends` holds no
    `ti-sys` and calls only members of `native-lib`, of `ends`, `nb-sys-write`
    and `nb-sys-exit-group`; every `prim2lib-table` target is a member of
    `native-lib` itself. Here `native-lib` is the names of the `lib` argument,
    `(app-tfn native-lib buf-lib)` at `:455`, never the global. A violation in `ends` reads
    `<fn> calls <f> outside native-lib and the bounds ending` or
    `<fn> holds ti-sys`, beside the two messages of today. The reading: the
    class's ending is substrate reached only on a failed bound, as arena growth
    is (`:366-368`), and its own reach is exactly one write and one exit.
- **Gate rows:** B1 to B4, P1 to P6. **Mutants:** MS, ML, MW, MU, MA, MX, MK,
  MP (§4).
- **Build:** the cycle. `C1` is emitted by the old emitter and lacks the three
  routines in its own image, so `C1 != C2` is expected and `C2 == C3` is the
  fixpoint. Report the three sizes and the first differing char of `C1` and
  `C2`.
- **Re-pins in this commit:** Phase 58's corpus re-recorded
  (`tools/test/effect-row.sh --record`, `tools/test/samples/e39/corpus.tsv`);
  Phase 61's `Q` re-pinned in place (`prog/gate-region-buffer.chiral:331`) with
  a dated note beside the earlier ones (`:557-585`). Every image moved, so each
  ELF hash moves; each new value is read under the promoted binary. Phase 37
  green with M2's red set unchanged under its `(none)` replacement.
- **Size:** M. About 70 lines of TAL in `sys-linkage.chiral` (the per-byte
  builds dominate), about 30 in `compile-emit.chiral`; the gate's first 250.

### Step 2: Phase 25's base revision names step 1's commit
- **Target:** `tools/test/apply-word.sh:147`, `E185_BASE_REV`'s default, and
  the note at the file's head (`:38-53` and the list at `:40-46`).
- **Change:** the default reads step 1's commit, the one holding its promoted
  binary, and a dated note on this move is appended after the last one. It is a
  commit of its own because it names step 1's hash.
- **Build:** none. Phase 25 green.
- **Size:** S.

### Step 3: the trap, the consumers, Phase 115 rows N, T, S and C. Waits on `diagnostics/L6`
- **Target:**
  - `lib/lowering/tal/bytes.chiral`, `nb-bslice-t` (`:147-162`), its comment
    (`:128-132`), and the cross-references at `:664-665` and `:768`.
  - `lib/prelude/string.chiral:14-17`, `str-starts-with` and its comment.
  - `prog/scriba/completion.chiral:5-10`, `complete-prefix`, its comment, and
    `(import "prelude/string")`.
  - `lib/prelude/prelude.chiral`, one comment line above `:83` stating that
    an out-of-range `str-sub` or `bslice` ends with status 70 and the line.
  - The gate: rows and mutants added to `tools/test/str-sub-bounds.sh` and
    `prog/gate-str-sub-bounds.chiral`; fixtures under `tools/test/samples/e176/`.
- **Change:**
  - `nb-bslice (s i j)`, three tests in this order, each a compare and a Bool
    case, each trap arm `(ti-const k code) (ti-call d "nb-bounds-fail" (k))
    (ti-ret d)`:
    1. `i < 0`: code 17, `start`;
    2. `j < i`: code 19, `order`, replacing today's empty slice;
    3. `len < j`, with `len := ti-blen s`: code 18, `end`;
    then today's copy arm unchanged. After the three pass, `0 ≤ i ≤ j ≤ len`,
    so `i > len` needs no test of its own. Each compare line and each arm-head
    line carries a trailing comment naming its test (`; i < 0: start`,
    `; j < i: order`, `; len < j: end`, `; in range: the copy`), so every
    mutant needle in §4 is one line matching once in its file
    (`tools/test/gate-judge.sh:44-51`'s `edit` is line-scoped).
    Register numbers and `nregs` are the implementer's.
  - The comment at `:128-132` states the three traps, their codes and the
    status; `:134-146` stays; `:664-665` and `:768` re-point to its new lines.
  - `str-starts-with`:
    `(case (<=i (str-len prefix) (str-len s)) (true (str-eq (str-sub s 0 (str-len prefix)) prefix)) (false false))`,
    under a comment stating its own length test as the reason it is total.
  - `complete-prefix`: `(str-starts-with prefix candidate)`, under a comment
    saying it is `str-starts-with`.
- **Gate rows:** N1 to N6, T1 to T8, S1 to S4, C1, C2; P5 gains the trap's call.
  **Mutants:** MI, MO, MJ, MB, MOB, MT, MBIN, MC1, MC2, MBC; MS, ML, MW and MA
  re-pinned to their wider sets (§4). `E176_BEFORE_REV` pinned to step 3's
  parent commit, whose binary has the routine and no trap.
- **Build:** the cycle. `C1 != C2` (the old `nb-bslice` in `C1`'s image),
  `C2 == C3`. The compile that produces `C3` is the first performed by the
  trapping `nb-bslice` (`bytes.chiral:134-146`), so it is the evidence. "The
  new compiler builds" is not. A `C3` build that ends with status 70 and a
  `bounds:` line is a compiler call `L6` missed: stop and report the line.
  A suite red with status 70 is the same finding and is reported with its line.
- **Re-pins in this commit:** Phase 58's corpus re-recorded and Phase 61's `Q`
  re-pinned, as step 1. PRB-24, PRB-47 and PRB-116 set FIXED in place with
  this commit's evidence (`records/lenses/problems.md:328`, `:655`, `:1631`).
  The ledger row (`docs/elements/ledger.md:318`) reads built. The catalog
  row's (`docs/elements/catalog.md:495`) three stale claims, corrected per
  design question 8 (`docs/arcs/parts/diagnostics-L5.md:725`, `:860-868`):
  `131` to the census of §2, `str-sub` alone to both names, and *"clamp in the
  extern's lowering, or give it a refined signature"* to the ruled trap.
- **Size:** M. About 25 lines in `bytes.chiral`, 6 in `string.chiral`, 5 in
  `completion.chiral`, 1 in `prelude.chiral`; the gate's next 300.

### Step 4: Phase 25's base revision names step 3's commit
- **Target and change:** as step 2, naming step 3's commit.
- **Build:** none. Phase 25 green.
- **Size:** S.

## 4. Conformance gate

- **Baseline:** no phase exercises an out-of-range `str-sub` or `bslice`
  (design `:212-214`). Today T1, T2, T3, T5, S1, S2 and S3 below read
  over-read, SIGSEGV or `""` at exit 0.
- **Expected:** every row green after its step, every mutant red at exactly its
  pinned set, the suite equal to the baseline plus Phase 115.
- **Named phase:** Phase 115, `tools/test/str-sub-bounds.sh`, a front end of a
  native judge `prog/gate-str-sub-bounds.chiral` built with the promoted binary
  through `tools/test/judge.sh`'s `judge_build`, per
  `records/author-calls.md:545` to `:548`. The front end builds and judges
  nothing; every verdict is a judge row. The judge's import closure holds no
  module that defines what it judges: the subject generator and the fixtures
  import `lowering/`, and they are children.

**Instruments.** `tools/test/i64-str.sh` (E273, Phase 71) is the precedent.

- **The subject**, `prog/e176-bounds-subject.chiral`: a raw entry module on
  `prog/e273-i64str-subject.chiral`'s shape, built with `$CC` over a `lib/`. It
  reads one line on its stdin and writes one result to stdout. `slice <n> <i>
  <j>` writes an ELF of hand-written TAL whose entry builds the first `n` bytes
  of `abcdef` with `ti-bput`, calls `nb-bslice` with `i` and `j`, prints the
  result with `wrap-print` and returns 0. `fail <code>` writes an ELF whose
  entry calls `nb-bounds-fail` with the code. `e204` prints rows P1 to P6, one
  verdict per line, by calling `pure-lib-offender-in` on constructed lists.
  Each ELF links the `native-lib` and `link-lib` of the `lib/` it was built
  over, so a mutant of `bytes.chiral`, `sys-linkage.chiral` or
  `compile-emit.chiral` runs without a compiler build. The subject's image
  holds the routine under test as its own code, which is the gen3 condition
  `bytes.chiral:134-146` names, reached directly.
- **The fixtures**, `tools/test/samples/e176/*.prog`, each with an `exit N =`
  header: built through `bin/chirality` with `CHIRALITY_COMPILE` set to the
  compiler under test, as Phase 71 builds its fixtures. A mutant fixture ELF is
  built by the front end from a blob resolved over a scratch `lib/` (or a
  scratch tree for MC2, since `judge_blob` reads `prog/` from `JB_REPO`,
  `tools/test/judge.sh:45-47`) and handed on by path.
- A child gets no argument and inherits the judge's stdin at EOF
  (`lib/evidence/gate-judge.chiral:137-160`), so each row is its own ELF.
- **The trap outcome** for a row: `ran, exit 70`, stdout empty, stderr exactly
  `bounds: nb-bslice <bound>` and a newline. A row's golden is this table,
  labelled `pv-meaning "E176 SPEC §4"`.

**Rows.** Subject rows over `abcdef` (`n = 6`) unless `n` is given.

| row | step | input | want | why |
|---|---|---|---|---|
| B1 | 1 | `fail 17` | exit 70, `bounds: nb-bslice start` | the routine, start |
| B2 | 1 | `fail 18` | exit 70, `bounds: nb-bslice end` | end |
| B3 | 1 | `fail 19` | exit 70, `bounds: nb-bslice order` | order |
| B4 | 1 | `fail 3209` | exit 70, `bounds: 200 9` | a code outside both tables |
| P1 | 1 | `native-lib` plus a routine calling `nb-bounds-fail` | `none` | the admission |
| P2 | 1 | `native-lib` plus a routine calling `nb-arena-fail` | `... calls nb-arena-fail outside native-lib` | E1's shape still refused |
| P3 | 1 | `ends` plus a routine holding a `ti-sys` | `... holds ti-sys` | the ending walked |
| P4 | 1 | `ends` plus a routine calling `nb-sys-read` | `... outside native-lib and the bounds ending` | the ending's reach is two crossings |
| P5 | 1 | the live libraries | `none` | the image emits; from step 3 it holds the trap's call |
| P6 | 1 | a `prim2lib-table` entry routed to `nb-bounds-fail` | `prim ... outside native-lib` | no prim routes to the ending |
| N1 | 3 | `slice 6 1 4` | exit 0, `bcd` | interior |
| N2 | 3 | `slice 6 0 6` | exit 0, `abcdef` | the exact boundary, `j = len` |
| N3 | 3 | `slice 6 6 6` | exit 0, empty line | `i = j = len` |
| N4 | 3 | `slice 6 0 0` | exit 0, empty line | `i = j = 0` |
| N5 | 3 | `slice 6 3 3` | exit 0, empty line | `i = j` interior |
| N6 | 3 | `slice 0 0 0` | exit 0, empty line | the empty subject |
| T1 | 3 | `slice 6 0 7` | trap, `end` | one past the length |
| T2 | 3 | `slice 6 0 999995` | trap, `end` | the catalog's probe, exit 139 today |
| T3 | 3 | `slice 6 -1 3` | trap, `start` | PRB-116's shape |
| T4 | 3 | `slice 6 -2 99` | trap, `start` | two bounds fail; start is tested first |
| T5 | 3 | `slice 6 5 2` | trap, `order` | `""` today |
| T6 | 3 | `slice 6 7 8` | trap, `end` | a start past the length |
| T7 | 3 | `slice 0 0 1` | trap, `end` | the empty subject |
| T8 | 3 | `slice 6 4 3` | trap, `order` | `j = i - 1` |
| S1 | 3 | fixture `(str-sub "abc" 0 999995)` | trap, `end` | the surface name `str-sub` |
| S2 | 3 | fixture `(bslice <15 bytes> -1 15)` | trap, `start` | the surface name `bslice`, PRB-116's probe |
| S3 | 3 | fixture `(str-sub "abcdef" 5 2)` | trap, `order` | the inverted range through the surface |
| S4 | 3 | fixture `(str-sub "abcdef" 1 4)`, `(bslice (str->bytes "abcdef") 0 6)` | exit 0, `bcd`, `abcdef` | in range under both names |
| C1 | 3 | fixture: `str-starts-with` on (`a-very-long-prefix-indeed`, `ab`), (`ab`, `abc`), (`abc`, `abc`), (`abd`, `abc`), (`""`, `""`); `str-strip-prefix` on (`abcd`, `ab`) | exit 0, `false true true false true ab`, one per line | β, and the strip guard |
| C2 | 3 | fixture: `complete-prefix` on (`longer-prefix`, `ab`), (`ab`, `abc`) | exit 0, `false true` | β at scriba |

**Mutants.** Each edit names its file and a needle on one line that matches
once; an edit that matches other than once, or changes nothing, is refused,
and its rows read red (`tools/test/i64-str.sh`'s `edit`). Each mutant runs over
every row of its step and pins its whole red set. An empty red set reads red as
a survivor. Predicted sets:

| mutant | edit | red set | step |
|---|---|---|---|
| MS | `nb-bounds-fail`'s status 70 read as 71 | B1 to B4; from step 3 also T1 to T8 | 1 |
| ML | in `nb-bf-bd`, `end`'s first byte 101 read as 69 | B2; from step 3 also T1, T2, T6, T7 | 1 |
| MW | `nb-bounds-fail`'s `nb-sys-write` call replaced by a constant | as MS | 1 |
| MU | `nb-bf-op`'s default arm returns the `nb-bslice` text | B4 | 1 |
| MA | `pure-lib-offender-in`'s callee set for `native-lib` without `ends` | P1; from step 3 also P5 | 1 |
| MX | the walk over `ends` skipped | P3, P4 | 1 |
| MK | the ending's crossing set gains `nb-sys-read` | P4 | 1 |
| MP | `prim2lib-table` targets checked against `native-lib` and `ends` | P6 | 1 |
| MI | the start test compares `0 < 0` | T3 (exit 0, over-read before the buffer), T4 (the `end` line) | 3 |
| MO | the order arm returns today's empty slice | T5, T8 | 3 |
| MJ | the end test compares `0 < 0` | T1, T2, T6, T7 | 3 |
| MB | the end test's `op-lti` read as `op-lei` | N2, N3, N6 | 3 |
| MOB | the order test's `op-lti` read as `op-lei` | N3, N4, N5, N6 | 3 |
| MT | the end test's two arm tags exchanged, two one-line edits (the inversion `bytes.chiral:134-146` records) | N1 to N6, T1, T2, T6, T7 | 3 |
| MBIN | the fixtures built by `E176_BEFORE_REV`'s `bin/chirality-bin`, recovered from git as Phase 25 recovers R6's base | S1 (killed by signal 11), S2 (exit 0, 16 bytes), S3 (exit 0, empty) | 3 |
| MC1 | `str-starts-with`'s length test removed, today's body | C1, C2 (each traps with `end`) | 3 |
| MC2 | `complete-prefix`'s open-coded body restored | C2 | 3 |
| MBC | MB's edit in a scratch `lib/`, and the compiler under test built once from the blob resolved over it by the promoted binary, so its images carry the mutant `nb-bslice` while it runs the promoted one; the S and C fixtures built by it. The expensive tier under `records/author-calls.md:549` | S4 (`bslice` at `j = len` traps `end`), C1 (`(abc, abc)` and `("", "")` slice at `j = len`) | 3 |

The subject mutants reach the subject rows B, P, N and T alone, since the S and
C fixtures are built by the compiler under test. MBIN is the falsifier for the
S rows' traps, MBC for S4's in-range and boundary reading through the surface,
MC1 and MC2 for the C rows. ⚑ *Audit 2026-11-18: MBC added; S4 had no mutant
that reached it.* It never ages: its binary predates the trap by
construction, so a later promotion moves no row of its set. MT shows the gate
sees the arm-tag swap at the routine itself, where the compiler build would
show it only at gen3.

- **The suite:** green as the baseline plus Phase 115, with Phase 25 green at
  steps 2 and 4, and Phases 58 and 61 green under their re-pins at steps 1 and 3.
  At steps 1 and 3 the one expected red is Phase 25's R6, the stale pin the
  next step moves (`tools/test/apply-word.sh:49-53`); any other red stops the
  step.
- **Done when:** Phase 115 prints every row green and every mutant red at
  exactly its pinned set, step 1's fixpoint and step 3's each held at `C2 == C3`
  with sizes reported, and `(str-sub "abc" 0 999995)` under the promoted
  binary ends with status 70 and `bounds: nb-bslice end`.

## 5. Residue and links

- **Deliberately unbuilt, each with its home:**
  - the audit of the 270 C2 calls and of any `j < i` reliance,
    `diagnostics/L6`, which gates step 3;
  - `bget`'s inline read, `diagnostics/L7`;
  - `nb-unpack32`, `nb-unpack16`, `nb-brepeat` and `nb-bover`,
    `diagnostics/L8` (`nb-bfind-from`'s negative start left it with `E302`);
  - the pool's `-22` endings, a revisit of `diagnostics/L8`
    (`docs/decisions/decision-bounds-trap-form.md` §5);
  - the byte instructions trapping, `records/author-calls.md:98` (D),
    `enforcement/N19`;
  - the refusal of a reachable trap at check, `enforcement/N18` to `N22`;
  - the inline stubs and the label helper, `E250` step 3 and `E252` step 2,
    each appending its names to `nb-bf-op` and `nb-bf-bd` in its first site's
    commit;
  - one declared sum for every alarm class and a status per class,
    `diagnostics/L9`, `lowering-and-emit/LE49`, `enforcement/N76`;
  - a line naming the calling site, form (iii), unbuilt with them;
  - a length-indexed `Str`, design question 4, owed and unopened.
- **Owed outside this file, none written by this run:**
  - `docs/arcs/parts/diagnostics-L5.md` holds `status: blocked` on question 7
    (`:724`, `:793-826`), sequencing against the other Lane A candidate. Its
    ⚑ of 2026-11-18 (`:905`) is the session's reading against the author's
    direction to take the important holes first: `E176` goes now, open to the
    author's veto. No step here rests on the sequencing; a veto moves when
    step 1 starts and nothing in its content. The frontmatter still reading
    `blocked` is the part's to settle.
  - `diagnostics-L5.md:756` quotes the row's paraphrase *"with an error"* as the
    ruling's words; the author's words are *"E: trap"*
    (`decision-bounds-trap-form.md` §5). A doc audit of the part.
  - `E250` SPEC `:72-92` and `E252` SPEC `:68-79`, `:142-149`, `:333-336`: a
    link once step 1 lands, reading form (ii), the codes and the line of §2.
    Nothing in either changes shape under (ii).
- ⚑ *Revisit 2026-11-19 against the drift since the audit (E269, E271, E270, E266, E338, E350 landed; E314 built; E198's SPEC audited). The lines below were re-pinned in place on their own lines; each read as follows until 2026-11-19.*
- ⚑ *§2 `:84` to `:86`, step 1 `:268`, `:270`, `:295`, `:299`: this read `compile-emit.chiral:293-346` (the E204 block), `:297-299`, `:311-319`, the call at `:385` and the image at `:384` until 2026-11-19; at `2fa78bc0` they are `:362-415`, `:366-368`, `:380-388`, `:455` and `:453`. The block's text and the call's text are unchanged, so M2's needle (`tools/test/extern-honesty.sh:225`) still matches once.*
- ⚑ *§2 `:86`, step 1 `:265`: this read `link-lib` at `sys-linkage.chiral:98-99` until 2026-11-19; it is `:111-112`, the same four wrappers then `sys-lib`, which E338 grew by six routines.*
- ⚑ *§2 `:163`: this read the pool's endings at `sys.chiral:1179`, `:1240`, `:1247`, `:1263` until 2026-11-19; they are `:1335`, `:1396`, `:1403`, `:1419`.*
- ⚑ *Step 1 `:309`: this read the earlier `Q` notes at `prog/gate-region-buffer.chiral:557-566` until 2026-11-19; E338, E261 and E266 each added one, newest first, and the block is `:557-585`.*
- ⚑ *§2 `:139`: this read that the routine is "entered by `ti-call` alone" until 2026-11-19. Since E266 (`df30ae8b`), a `ti-call d f args` followed by `ti-ret d` is a tail pair (`lib/lowering/mach/tail-area.chiral:48-55`) and emit-core emits it as a jump after the frame is torn down. Step 3's trap arm `(ti-call d "nb-bounds-fail" (k)) (ti-ret d)` and step 1's `nb-sys-exit-group` call before its sentinel `ti-ret` (`wrap-halt-t`'s shape, `sys-linkage.chiral:72-78`) are tail pairs. The code still arrives in `rdi`, the routine never returns, and with one parameter its tail area is 0, so no step changes. The entry `E250`'s G7 exercises, a jump from inside a live frame, is still a different entry and still first exercised there.*
- ⚑ *§2 `:86` and §4's subject: this read that a subject builder assembles an image from `native-lib` and `link-lib` and nothing more until 2026-11-19. Since E266, `assemble-elf` takes the entry's tail area as a last argument and every builder passes `(area-of (tail-areas image) "<entry>")` (`prog/e273-i64str-subject.chiral:51-57`, `prog/zero-subject.chiral:99`); `emit-elf-m` runs `tail-areas` over the whole image (`compile-emit.chiral:454`), so `bounds-lib` joins that fixpoint. `prog/e176-bounds-subject.chiral` takes that shape.*
- ⚑ *§3 `:202`: this read that `diagnostics/L6` is unminted and `open` at `9f0c3272` until 2026-11-19. `L6` is `E314`, built at `7ca76a97` (Phase 116, census 433 sites: C1 80, C2 327, C3 26). Its own record says it does not clear step 3: 24 of the 26 C3 rows wait on `scriba/S13` to `S15`, and the census is owed again on the tree step 3 builds on (`records/diagnostics-arc-record.md` DG-05). Step 3's wait now reads: those scriba rows closed and the census re-taken with only `L5`'s two C3 rows left. `E314`'s 13 surviving mutants (M1 to M9, M18, M24, M25, M27) are owed to step 3. Steps 1 and 2 do not wait on any of it.*
- ⚑ *§4 baseline: E198's probe measured a fourth outcome of today's routine, exit 1 with no output, when `j - i` asks `ti-bnew` for about 2^40 bytes and `nb-arena-commit` hits its ceiling (`docs/elements/specs/E198-bounds-census-SPEC.md:69`). After step 3 the `end` test fires before `ti-bnew`; no row changes.*
- ⚑ *Owed by step 3 to E198 (`E198-bounds-census-SPEC.md:127`, `:348-350`): if E198 builds first, step 3's commit deletes the eight `str-sub` and `bslice` entries from `tools/test/census/byte-seat.chiral`, whose cases then read `trap`. E198's fold finds `nb-bounds-fail` in `link-lib` (`:62`), the place step 1 puts it. Steps 1 and 2 owe E198 nothing.*
- ⚑ *`records/author-calls.md:796` (refuse an unproven bounds call at compile time, or keep its trap as census residue) is open. Steps 1 and 2 do not depend on it: the fail routine is the run-time floor under (a), (b) and (c) alike, and `E250`, `E252` and `K67` wait on it. Step 3 does not depend on it either, since the trap is the run-time half under every option; the answer reaches only §5's residue line for `enforcement/N18` to `N22`.*
- **Follow-on:** `E250`, `E252`, `E251`, `E244`, `E253`, `E254` reach the class's
  routine through `E250` and `E252`; `K67`'s load.
- **Related:** [[arcs/parts/diagnostics-L5]] · [[decisions/decision-bounds-trap-form]] ·
  [[arcs/diagnostics-arc]] `L5` to `L9` · [[records/author-calls]] `:96`, `:97`,
  `:98`, `:545` to `:549` · [[records/findings]] FD-40, FD-63, FD-137 ·
  `records/lenses/problems.md` PRB-24, PRB-47, PRB-116 ·
  [[working-discipline]] the build rule.

Every `E#` named here is minted: E176, E182, E204, E244, E250, E251, E252,
E253, E254, E265, E273, E300, E302, E310.
