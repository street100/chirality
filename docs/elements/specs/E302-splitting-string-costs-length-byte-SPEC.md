---
element: E302
slug: splitting-string-costs-length-byte
title: **Splitting a string costs its length, and a byte is found with its bounds in the type**
design: arcs/parts/text-tools-P6.md
status: audited
updated: 2026-11-09
---

# E302 SPEC: **Splitting a string costs its length, and a byte is found with its bounds in the type**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/text-tools-P6.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Code read at `HEAD` `a7c6c699` in the working tree, promoted `bin/chirality-bin` sha256
prefix `c455d4ad46b474a3`. Every `lib/` and `prog/` line cited below was re-read today. The
design measured at `85f84fe4` and its audit at `11ff1100`; the lines it cites in
`lib/prelude/string.chiral` and `lib/lowering/tal/bytes.chiral` are unchanged here. No
compile, build, suite or census ran in this run; static reads and greps only. The probes
the design and its audit ran sit in the session scratchpad under `p6/` and `p6/audit/`, the re-audit's under `e302pin/`,
and step 3 restates each one it relies on as a tracked subject.

**Revisited, for re-audit.** The negative-start arm of `nb-bfind-from` (design question 6)
and the run-time arm `PRB-209` asked of `nb-bslice` both ended the process from inside
`native-lib`, and `E204` refuses any `native-lib` routine that calls outside it or holds a
`ti-sys` (§2, the refusal row). The revisit on PRB-211 (`records/text-tools.md` TT-04)
amended question 6: a negative start is refused at check by `str-find-from`'s refined seat,
pinned at load, so no arm in this element ends the process, and `str-sub` past its end
outside the split's own slices is `E176`'s. Step 2 waits on nothing outside this file.
⚑ *2026-11-09, TT-04: this SPEC was `blocked`, step 2 held two ending arms, and §4 carried
row P2 and mutant MA for `nb-bslice`'s end arm and row N and mutant MN for a negative start
ending through the revisit's ending. P2 and MA left with the end arm; N and MN became the
seat's refusal rows.*

**Order.** Before `text-tools/P7`: both write `lib/prelude/string.chiral`, one writer at a
time, and `P7` builds on `E84` while this element waits on nothing
(`docs/arcs/parts/text-tools-P6.md`, §Order). Step 2 edits `bytes.chiral`, which `E300`
(`LE41`) rewrites whole onto named constructors (`docs/elements/ledger.md:553`); the two
go one at a time and the second writes its arms in whichever form is live. `E267` writes
`lib/lowering/tal/sys.chiral` alone (`docs/elements/specs/E267-pool-read-returns-bytes-alone-SPEC.md`
step 1) and shares no file here, but it moves every image too, so the two builds go one
at a time and the second re-records the image pins over the first. `E176` re-points
nothing here: this element writes no ending, and `nb-bslice`'s end arm is `E176`'s. Step 2
edits call sites in 13 files outside `string.chiral`, across `lib/evidence`,
`lib/protocol`, `prog/scriba`, `prog/prapanca` and four judges, and
`lib/module/loader.chiral` and `lib/typing/diag.chiral`; each goes one writer at a time
with its lane.
`E299`'s audited SPEC edits `prog/resolve.prog` at `Arg`, `classify-line`, `parse-args`
and `compile-main` (`docs/elements/specs/E299-one-import-provider-SPEC.md:146`) and makes
it the tracked `bin/chirality-resolve-bin`; step 1 edits `split-lines` in the same file,
so the two go one at a time, and if `E299` lands first, step 1 rebuilds and promotes the
resolver binary as `E299`'s promotion does. `E277` holds the `bin/chirality-bin` lock as
this is written (commit `615c894e`); every build here waits on it.
`E262` (`docs/elements/ledger.md:515`, unbuilt) moves every compiler-known name's fixed type
into one leaf and retires `E259`'s per-name pins into it
(`docs/elements/specs/E262-one-table-every-compiler-known-SPEC.md:74`, `:76`). If `E262` lands
first, step 2's pin is the edit of `str-find-from`'s row text to the refined declaration and
adds no `Judg` arm; if this element lands first, `E262` takes the pin into its leaf as it takes
`E259`'s 23. Both edit `lib/module/loader.chiral` and `lib/typing/diag.chiral`, one writer at
a time.

## 1. Deliverable

- **After this runs:** `str-split` allocates in proportion to its input and holds
  constant stack, 640,320,032 B at 320,000 B falling to at most 136 B a piece; a one-byte
  separator is found by `str-find-byte`, whose byte and start are refined so a byte
  outside 0 to 255 or a negative literal start is refused at check; `str-find-from` at a
  start near `2^63` returns `-1` where today it faults (`PRB-206`); the six private split
  copies call `str-split`; every piece the split cuts lies inside its source by
  construction (`PRB-209`'s half this element owns); a negative literal start into
  `str-find-from` is refused at check and a declaration of it at a bare `I64` start is
  refused at load (`PRB-206`'s negative half).
- **Chosen shape:** Shape A for the split, F2 for the find
  (`docs/arcs/parts/text-tools-P6.md` §5, questions 1 to 4), the wrap-free bound of
  question 5, the refined start of question 6 as amended (TT-04), the retirements of
  question 9. Of the two forms §7 left to the SPEC for the
  one-byte arm, this SPEC takes the second: the split's walk calls the unrefined loop
  `str-find-byte` wraps, and the refined seats stay on the surface (§2, the guard row).
- **Left to `E176`:** the run-time arm for `str-sub` past its end outside the split's own
  slices (`PRB-209`'s owner line, `records/lenses/problems.md` PRB-209), after
  `diagnostics/L6`; where its ending sits under `E204` is PRB-211's.
- **Non-goals:**
  - The word-wide body, `E304`, over `E250`.
  - An offsets-over-source carrier, `text-tools/P5`'s (design question 1).
  - The multi-byte find's algorithm, `text-tools/P8`.
  - `nb-bslice`'s three arms, `E176`'s (design §2, the Shard 6 slice row).
  - The consumer's recursion over a long list, `substrate-floor/SU17` (`PRB-207`).
  - `prog/scriba/render-str.chiral`, the scriba arc's (`PRB-208`).

## 2. What the code forces

### Prior art for the forks this SPEC takes

`records/findings.md` `FD-194` (`:5851`) pins the published finds and splits. Both finds
it reads test the remaining length before each byte read, musl at
`TTMUSLMEMCHR:25 "for (; n && *s != c; s++, n--);"`, which is the loop step 1 writes
(`i < n` before each `bget`). Go's split recurses on the suffix the tree's does
(`TTGOSTRINGS:259 "s = s[m+len(sep):]"`); a Go slice shares its source, so the step costs
nothing there, and `FD-194` records that as why the same recursion is quadratic here. The
SPEC's own forks, the unrefined internal loop and the private reversal, are settled by the
tree's naming rule and the design's §7 and needed no outside source. The revisit's fork, a
negative start refused at check, carries its prior art at design question 6: OpenJDK reads a
negative `fromIndex` as zero (`TTJDK7STR:1560-1562`), Go's find takes no start
(`TTGOSTRINGS:1220`), and HACL\* and Jasmin refuse the out-of-range access before the
program runs (`FD-137`).

### The targets

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `str-split`, `lib/prelude/string.chiral:36-50` | one index walked, two arms, a reversed accumulator | `str-split-go` at `:38-45` recurses on `(str-sub s (+ i (str-len sep)) (str-len s))` (`:44-45`); the empty-separator arm at `:47-50`. `str-split-go` is named by no file outside `:38-50` (grep over `lib/`, `prog/`, `tools/`) | agrees: `str-split-go` goes and the empty-separator arm stays |
| the reversal | `reverse` | `string.chiral` imports `prelude/prelude` and `prelude/ord` alone (`:6-7`), and `prelude/ord` imports `prelude/prelude` alone; `reverse` is `prelude/list`'s (`lib/prelude/list.chiral:33`). The file's helpers carry an `su-` prefix because the emitted labels share one flat namespace (`:62-66`) | constrains: a private `su-rev-onto` in `string.chiral`. Importing `prelude/list` would put its names into the closure of every importer of `prelude/string` |
| the one-byte arm's guards | `(bget (str->bytes sep) 0)` guarded into the refined byte seat, the next start guarded into the refined start seat (design questions 4 and 10) | `p6/refine1.prog` refuses `(+ j 1)` into `(refine I64 (>= 0))` under `(<i j 0)`'s false arm and `p6/refine2.prog` admits `j` (design §4 F2), so each guard owes an arm that cannot run; the audit left its body to the SPEC (design §7, "Left to the SPEC") | constrains: the walk calls `su-fb-go`, the loop `str-find-byte` wraps, over `Bytes` and plain `I64`s. Its start is `0` or a hit plus one and its byte comes from `bget`, so every value it receives is in range by construction, and no unreachable arm is written. The surface `str-find-byte` keeps both refined seats and calls the same loop, so the find rows exercise the code the split runs |
| new names | free | none of `str-find-byte`, `su-fb-go`, `su-rev-onto`, `su-split1-go`, `su-splitn-go` occurs under `lib/`, `prog/` or `tools/` (grep) | agrees |
| the compiler's closure | not named | `lib/lowering/compile-back.chiral`, `lib/lowering/mach/asm-reloc.chiral`, `lib/typing/row-infer.chiral` and `lib/typing/ty-cmp.chiral` import `prelude/string`, so the compiler's own blob holds `str-split` | constrains: step 1 is compiler source and owes the build rule. It leaves emission alone, so the first agreement is `C1 == C2` (`docs/definitions/working-discipline.md:35-41`) |
| `dt-lines`, `lib/evidence/dispatch-table.chiral:38-56` | retired onto `str-split` | `dt-lines-go` at `:48-54`, `dt-lines` at `:56`, the file already importing `prelude/string` (`:23`); `dt-lines-go` is named nowhere else (grep) | agrees: `dt-lines` keeps its name and calls `(str-split "\n" s)`; the comment at `:38-47` is rewritten to say so |
| `split-nl`, `prog/prapanca/core/flow.chiral:512-519` | retired | imports `prelude/string` (`:24`); `pure-split-numbered` calls it (`:562`) | agrees: `split-nl` keeps its name and calls `(str-split "\n" s)` |
| `split-go`, `prog/prapanca/core/match.chiral:36-45` | retired | imports `prelude/string` (`:13`); one caller, `sig-words` (`:48-49`) | agrees: `split-go` goes and `sig-words` calls `(str-split " " req)`; the comment at `:36-37` goes with it |
| `split-nl-go`, `prog/scriba/chat-view.chiral:97-103` | retired | imports `prelude/prelude` and `prelude/list` and no `prelude/string` (`:21-25`); one caller at `:114` | constrains: the file gains `(import "prelude/string")`. No `def`, `declare` or `data` name in `prog/scriba/` collides with `string.chiral`'s or `ord.chiral`'s but `str-join` in `prog/scriba/render-str.chiral:22`, a file no root imports (`PRB-208`); `prog/scriba/command-loop.chiral` already imports `prelude/string`, so scriba's roots hold it today |
| `str-split-lines`, `prog/scriba/str-edit.chiral:92-93`, `:694-707` | retired | imports `prelude/prelude` alone (`:16`); one caller at `:686` | constrains: the file gains `(import "prelude/string")`; `str-split-lines` keeps its name and calls `(str-split "\n" s)`; `str-split-lines-onto` and its declaration at `:93` go |
| `split-lines`, `prog/resolve.prog:39-49` | `str-split "\n"` with one trailing empty piece dropped, `nil` on `""` (design question 9, as fixed by the audit) | its one caller is `:97`; the comment at `:39` reads the opposite of the body (design H5); the closure is `module/resolve`, `surface/sexp`, `ports/ports`, `ports/file` and `prelude/list`, and no top-level name in `prog/resolve.prog`, `lib/module/resolve.chiral`, `lib/surface/sexp.chiral` or `lib/ports/ports.chiral` collides with `string.chiral`'s (grep) | constrains: the file gains `(import "prelude/string")`; `split-lines` calls `str-split` and drops exactly one trailing `""`, written with the file's `rev-strs` (`:64`); the comment states that rule. `E299` serializes with this file (Order) |
| `nb-bfind-from`, `lib/lowering/tal/bytes.chiral:354-379` | `start < 0` through the bounds routine, then `hlen - start < nlen` returning `-1` (design question 5, `E267`'s arm order) | the sum at `:358`, the compare at `:359`, the `-1` arm at `:373-377`, `nregs` 15. The routine is a member of `native-lib`, which every image carries whole (`lib/lowering/compile-emit.chiral:345-346`) | agrees: the wrap half needs no fail, and the negative half is refused at check by the seat (rows below), so the routine holds no negative arm. ⚑ *TT-04: read "the negative half: **refuses**"* |
| the ending, `E204`'s pure library | the negative arm ends *"as `E267`'s bounds arms end, `nb-arena-fail` with -22"* until `E176` builds (design question 6) | `pure-lib-offender` refuses at emit a `native-lib` routine whose `ti-call` names a routine outside `native-lib`, or which holds a `ti-sys` (`lib/lowering/compile-emit.chiral:291-299`, `:310-316`, applied at `:380-381`). `nb-arena-fail` is one `ti-sys 231` (`lib/lowering/tal/sys.chiral:118-123`) in `sys-lib` (`:2939`). Phase 37 pins the refusal by name: row E1 builds a compiler whose `nb-id` calls `nb-arena-fail` and wants *"nb-id calls nb-arena-fail outside native-lib"* (`tools/test/extern-honesty.sh:150-154`). `E267`'s arms are in `sys.chiral`, outside `native-lib`, which is why they may call it. `TInstr` holds no trapping instruction (`lib/lowering/tal/ir.chiral:21-37`) | not reached: no arm in this element ends the process (TT-04). It still refuses `E176`'s own trap inside `native-lib`, PRB-211's |
| `str-find-from`'s declaration, `lib/prelude/prelude.chiral:85` | the start refined `(>= 0)` (design question 6 as amended) | `(extern str-find-from (-> Str Str I64 I64))`; a refinement atom is a constant or an operand level (`:122-127`), so `(>= 0)` is spellable; `E259`'s refined extern seats (`lib/memory/buf.chiral:41-47`) are the precedent | agrees: `(extern str-find-from (-> Str Str (refine I64 (>= 0)) I64))` |
| the pin | a declaration at another type refused, as `E259`'s 23 names are | `load-extern-buf` keys a fixed type by name and refuses a mismatch with `jg-buf-type` (`lib/module/loader.chiral:614-625`, the refusal at `:620`), whose message names a buffer operation (`lib/typing/diag.chiral:483`); `erase.chiral:162` maps the name to `nb-bfind-from` whatever type declared it | constrains: a stage `load-extern-find` ahead of `load-extern-seal` in `load-extern`'s chain (`:626-646`, the call at `:646`), comparing a declaration of `str-find-from` by `conv` to the fixed type and refusing a mismatch with a judgment arm of its own beside `jg-buf-type` (`diag.chiral:116`, `:483`), every other name falling through; `E259`'s carrier and `Unit` tests do not apply to it. The pin is the only route left: `load-extern` refuses a second declaration of a name already in scope (`:639`), and a program whose closure lacks `prelude/prelude` declaring `(extern str-find-from (-> Str Str I64 I64))` compiles today and runs a start of -5 (session probe `e302pin/ownbare2.prog`, exit 1). With the refined declaration, `str-find-from` passed to a parameter at `(-> Str Str I64 I64)` and annotated at that type are refused, *"type mismatch"*, and let-bound then applied at -5 refused, *"cannot prove refinement"* (`e302pin/hof.prog`, `the.prog`, `letb.prog`); a program's own `(extern nb-bfind-from …)` is refused at compile, *"extern does not lower"* (`e302pin/nbown2.prog`), since `erase-prim` routes by the surface name alone (`erase.chiral:162`, `:280-281`). `diagnostics/V4`'s pinned files, `tools/test/diag.sh` and `tools/test/samples/e157_diag.prog` (`tools/test/doc.sh:598-601`), enumerate `Reason` and do not move; Phase 24 counts `Judg`'s arms, 48 (`tools/test/arity.sh:548`), and its M7 restores an arm by matching the declaration's last line (`:566-572`, wanting 49 at `:571`) |
| the callers | each start shown `(>= 0)` | 36 calls in 15 files (grep over `lib/`, `prog/`, `tools/`, comment lines excluded): one literal 0 (`prog/prose-lint.prog:189`), 12 sums, 23 binders. `E275`'s rules do not add (`lib/typing/refine.chiral:169-173`), so a sum into the seat is refused and the same sum let-bound and guarded once checks (`q6/sum.prog`, `q6/guard.prog`, design question 6). Step 1 removes `dispatch-table.chiral:51` and adds `su-splitn-go`'s call | constrains: step 2's caller rule and its census table, which lists every site. Two binders are a find's hit under its own `(<i _ 0)` false arm (`prog/gate-shamir.chiral:268`, `prog/prapanca/core/flow.chiral:630`) and check at the refined seat as they stand (`e302pin/hit.prog`, the form). `flat-next-line` and `flat-end-of-line` reach `flat-line-end`'s parameter and are passed as values to `zb-move` at `(-> Str I64 I64)` (`prog/scriba/init-loader.chiral:232`, `:256`; `prog/scriba/command-loop.chiral:328`), so their parameter cannot take the refined seat without moving `zb-move`'s type |
| the hand-TAL callers | not named | `nb-rb-own` (`lib/lowering/tal/sys.chiral:1678`) calls `nb-bfind-from` at `:1726` with a hit plus 4, and `:2122` with a record offset plus 19, by name below the surface seat | agrees: neither passes through the seat; their starts are non-negative by their routines, and `enforcement/N19`'s trapping byte instructions are the floor's line beneath them |
| `nb-bslice`, `bytes.chiral:128-162` | out of this element's scope: *"Other callers of `str-sub` are `E176`'s"* (design §Position sweep, the slice row) | `PRB-209`'s owner line, written after the audit, assigned this element *"a run-time arm for a computed index past it"*; TT-04 returned it to `E176` (`records/lenses/problems.md` PRB-209). The routine tests `j < i` alone (`:150-151`) and copies `j - i` bytes (`:156-158`); the comment at `:131-132` says `j > len` faults and that `str-starts-with` depends on it | out of scope: `E176`'s beyond the split's own slices, which P1 holds by construction (TT-04) |
| the end arm's reach | not named | `docs/arcs/diagnostics-arc.md:280` holds `diagnostics/L6`, open and unminted: *"every call through `nb-bslice` whose range rests on a local guard is shown in range or repaired before `E176`'s trap ships"*. `str-starts-with` reads `(str-sub s 0 (str-len prefix))` (`lib/prelude/string.chiral:14-17`) and `complete-prefix` the same (`prog/scriba/completion.chiral:5-10`), each past the subject's end on a longer prefix (`docs/arcs/parts/diagnostics-L5.md:110-113`) | out of scope with the end arm: `E176`'s, `L6` before it |
| every image | the edits reach every image | step 2's routines sit mid-chain in `native-lib`, so every byte after them moves in every image (`compile-emit.chiral:345-346`). Phase 58's N61 compares each corpus root's `elf-sha256` to `tools/test/samples/e39/corpus.tsv`, re-recorded by `tools/test/effect-row.sh --record` (`:23-25`, `:88-89`); Phase 61's `Q` pins `q_no_buffer`'s ELF under the promoted compiler (`prog/gate-region-buffer.chiral:309`, the want at `:331`, `E265`'s note at `:563-567`); Phase 25's R6 compares the fixture's ELF under `E185_BASE_REV` byte for byte (`tools/test/apply-word.sh:147`, the header at `:38-46`, `E265`'s note at `:383`). Step 1 moves only the images whose closure holds `prelude/string` | constrains: step 1 re-records `corpus.tsv` for the rows it moves and expects `Q` and R6 unchanged, read off its own run; step 2 re-records `corpus.tsv`, re-pins `Q` and moves `E185_BASE_REV`'s default, as `E265` steps 1 and 2 do (`docs/elements/specs/E265-transparent-one-field-type-single-SPEC.md` §2, every image) |
| `nb-bslice`'s arm tags | not named | the comment at `bytes.chiral:134-146` records that swapped `ti-tcase` arms on a comparison survive two generations and collapse at gen3 | constrains: step 2 builds to gen3 and compares gen2 with gen3 whatever the first agreement reads |
| Phase 19's G9 | prose-lint's totals unchanged | `tools/test/matcher.sh:518-539` compares `prog/prose-lint.prog`'s eight totals over `docs/arcs`, `docs/decisions` and `docs/definitions` to the awk tool's, and `prog/prose-lint.prog` splits at `:206` and `:251` | agrees: G9 green beside the baseline is the row |
| the phase number | the next free | `run_phase` ends at 100 (`tools/test/run-tests.sh:424`, Phase 81 moved after it in the working tree); 101 to 103 are named by `E296`, `E297`, `E262` and `E298`, 104 by `E299` and `lowering-and-emit/LE45`, 105 by `memory-discipline/M17` (`docs/arcs/parts/memory-discipline-M17.md:279`) | constrains: Phase 106, re-checked at step 0 |
| the reach census | new roots reached | `prog/gate-registration.chiral:43-50` blocks a top-level `prog/*.prog` no run-set script names and `tools/test/census/gate-reach.chiral` does not list | agrees: step 3's judge is a `.chiral` built by `judge_build`, and its subjects live under `tools/test/samples/e302/` |

- **Constraints carried into §3:** the reversal is a private `su-rev-onto`; the walk calls
  the unrefined loop and the refined seats stay on the surface; three retiring files gain
  `(import "prelude/string")`; `str-find-from`'s start is refined and pinned, each
  computed start let-bound and guarded once or its parameter's seat refined; step 1
  converges at `C1 == C2` and step 2 at `C2 == C3`
  with gen3 run; the image pins move with the step that moves them; `E299` and `E300` are
  one writer at a time with this element; Phase 106.
- **Refusals:** none left in this element. ⚑ *2026-11-09, TT-04: this bullet held the
  bounds ending inside `native-lib`. Design question 6 ended the negative start of
  `nb-bfind-from` through `E176`'s routine and in the interim through `nb-arena-fail` with
  -22; `E204` (built 2026-09-30, `491936ed`) refuses that call from a `native-lib` routine
  at emit (`compile-emit.chiral:310-316`, `:380-381`), and `nb-arena-fail` cannot join
  `native-lib` because it holds a `ti-sys` (`sys.chiral:121-123`). The revisit refused the
  negative start at check and returned `nb-bslice`'s end arm to `E176`. The same refusal
  still meets `E176`'s own trap, `docs/arcs/parts/diagnostics-L5.md:332-339`'s Shape E and
  `docs/decisions/decision-bounds-trap-form.md`, which PRB-211 holds.*

## 3. Change plan (ordered, commit-sized)

Three commits and two promotions. Steps 1 and 2 are compiler source; step 3 is the gate.

### Step 0: re-checks, no commit

- Phase 106 free: no `run_phase 106` in `tools/test/run-tests.sh`, and no SPEC, arc part
  or record naming it.
- `E299`, `E300`, `E267`, `E176` and `E262` read in `docs/elements/ledger.md`; a built `E300`
  puts step 2 in its named forms, a built `E299` adds the resolver binary's rebuild to step 1,
  a built `E262` makes step 2's pin a row edit in its leaf (Order).
- Phase 24's `Judg` count read off `tools/test/arity.sh:548` and M7's at `:571`; `E277`, or
  any element landing first, may have moved both.
- Every line cited in §2 re-read; a moved line is re-pinned in the commit and not
  re-decided.
- The `str-split` census re-taken by grep over `lib/`, `prog/` and `tools/` for `.chiral`
  and `.prog`, comment lines excluded: the audit counted 75 calls on 74 lines in 31 files,
  72 on one byte, one on `"  "`, two on a variable (design §2, the census;
  `p6/audit/census.txt` holds 74 lines). Every distinct literal separator is in step 3's
  S table, and each variable one is traced to its literal.
- The gate-check baseline saved for the suite, ledger-lint and the lens check; Phase 25's
  R6 and Phase 61's `Q` green on it.
- With the promoted binary: the A and D subjects of §4 compiled and run, A reading
  today's 4.0x per doubling and 640,320,032 B at 320,000 B (design §2), D dying of SIGSEGV
  under `ulimit -s 8192` once the copy is gone (the subject's non-tail control). This is
  the run of mutants MS and MT's ground truth.

### Step 1: the split, the find, the retirements

- **Target:** `lib/prelude/string.chiral`; `lib/evidence/dispatch-table.chiral`;
  `prog/prapanca/core/flow.chiral`; `prog/prapanca/core/match.chiral`;
  `prog/scriba/chat-view.chiral`; `prog/scriba/str-edit.chiral`; `prog/resolve.prog`;
  `tools/test/samples/e39/corpus.tsv`.
- **Change:**
  - `string.chiral`, in place of `:36-50`:
    - `su-fb-go : (-> Bytes I64 I64 I64 I64)`, `(b c i n)`: `i < n` tested first; false
      answers `-1`; true reads `(bget b i)`, answers `i` on `c`, else recurses at `i + 1`.
      Tail form.
    - `str-find-byte : (-> Str (refine I64 (>= 0) (<= 255)) (refine I64 (>= 0)) I64)`,
      `(s c from)`: `(su-fb-go (str->bytes s) c from (str-len s))`. A start at or past
      `n` answers `-1` by the loop's first compare.
    - `su-rev-onto : (-> (List Str) (List Str) (List Str))`, tail form.
    - `su-split1-go : (-> Str Bytes I64 I64 I64 (List Str) (List Str))`, `(s b c n i acc)`:
      `j = (su-fb-go b c i n)`; `j < 0` answers `(su-rev-onto (cons (str-sub s i n) acc) nil)`;
      else recurses at `j + 1` with `(cons (str-sub s i j) acc)`.
    - `su-splitn-go : (-> Str Str I64 I64 (List Str) (List Str))`, `(sep s m i acc)` with
      `m` the separator's length: `j = (str-find-from s sep i)`; `j < 0` answers the
      reversed list with the last piece `(str-sub s i (str-len s))`; else recurses at
      `j + m`.
    - `str-split : (-> Str Str (List Str))` keeps its signature: an empty separator answers
      `(cons s nil)` as at `:47-50`; length 1 calls `su-split1-go` with
      `b = (str->bytes s)`, `c = (bget (str->bytes sep) 0)`, `n = (str-len s)`, start 0;
      otherwise `su-splitn-go` at start 0.
    - Every piece is `[i, j)` with `0 <= i <= j <= n`: `i` is 0 or a hit plus the
      separator's length, `j` a hit or `n`. The comment above states that, the tail form
      and the reversal, and the header at `:1-4` keeps its text.
  - `dispatch-table.chiral`: `dt-lines` becomes `(lam (s) (str-split "\n" s))`;
    `dt-lines-go` and its declaration go; the comment at `:38-47` keeps the 2026-10-08
    measurement as the reason this file once held its own copy, in two lines.
  - `flow.chiral`: `split-nl` becomes `(lam (s) (str-split "\n" s))`, its declaration
    gone.
  - `match.chiral`: `split-go`, its declaration and the comment at `:36-37` go;
    `sig-words` calls `(str-split " " req)`.
  - `chat-view.chiral`: `(import "prelude/string")`; `split-nl-go` and its declaration
    go; `:114` calls `(str-split "\n" s)`.
  - `str-edit.chiral`: `(import "prelude/string")`; `str-split-lines` becomes
    `(lam (s) (str-split "\n" s))`; `str-split-lines-onto` and the declaration at `:93`
    go.
  - `resolve.prog`: `(import "prelude/string")`; `split-lines` answers `str-split "\n"`
    with one trailing `""` dropped, so `""` gives `nil`, `"abc\n"` gives `[abc]` and
    `"a\n\n"` gives `[a][]`; the comment at `:39` states that rule.
- **Order inside the step, each run one at a time through `bin/chirality` or
  `tools/contain/contain.sh -m 1024`:**
  1. Edit `string.chiral` alone. Compile step 3's S, F, A and D subjects with the promoted
     binary over the edited tree: S and F rows `ok`, A at or under 2.1x per doubling, D
     exiting with the piece count under `ulimit -s 8192`.
  2. Edit the six retiring files. Compile every root importing each of them, among them
     `prog/resolve.prog`, `prog/prapanca`'s roots, `prog/scriba/command-loop.chiral` and
     the dispatch table's judges; a duplicate label is a name collision §2 missed and stops
     the step for a `revisit`.
  3. Run the BUILD RULE in full ([[working-discipline]]): `C1` from the promoted binary,
     `C2`, a non-empty check before every `cmp`, a stop at `C4`. Emission is unchanged, so
     the expected first agreement is `C1 == C2`.
  4. With the candidate: `effect-row.sh --record` re-records `corpus.tsv`, its diff moving
     `elf-sha256` alone and only on rows whose closure holds `prelude/string`; Phase 61's
     `Q` and Phase 25's R6 green unchanged; the suite green beside step 0's baseline with
     every subject's output unchanged, Phase 19's G9 among them. If `E299` is built,
     `bin/chirality-resolve-bin` is rebuilt from the edited `prog/resolve.prog` and
     promoted with the compiler, by `E299`'s recipe.
  5. Promote.
- **Size:** `string.chiral` about 40 lines in place of 15; the six files about 60 lines
  fewer and three imports; `corpus.tsv` re-recorded. M.
- **Commit:** one, by pathspec, naming `C1 == C2`, the A figures before and after, and the
  `corpus.tsv` rows moved.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same blob until two
> consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. A comment-only
> edit counts.

### Step 2: the find's start seat, its pin, the callers' guards, the wrap-free bound

- **Target:** `lib/prelude/prelude.chiral` (`str-find-from`'s declaration at `:85`);
  `lib/module/loader.chiral` (the pin); `lib/typing/diag.chiral` (its judgment);
  `lib/lowering/tal/bytes.chiral` (`nb-bfind-from-t`); the call sites step 2's census
  lists, at `a7c6c699` in `lib/prelude/string.chiral`, `lib/protocol/wire.chiral`,
  `lib/evidence/pin-text.chiral`, `lib/evidence/gate-judge.chiral`,
  `prog/shape-census.prog`, `prog/gate-shamir.chiral`, `prog/gate-test-floor.chiral`,
  `prog/gate-i64-str.chiral`, `prog/scriba/str-edit.chiral`,
  `prog/scriba/chiral-mode.chiral`, `prog/prapanca/chatter/orchestrate.chiral`,
  `prog/prapanca/chatter/egress.chiral` and `prog/prapanca/core/flow.chiral`;
  `tools/test/arity.sh` (Phase 24's two counts); `tools/test/samples/e39/corpus.tsv`; `prog/gate-region-buffer.chiral` (`Q`'s want and a
  note at its end).
- **Change:**
  - `prelude.chiral:85` reads `(extern str-find-from (-> Str Str (refine I64 (>= 0)) I64))`.
  - `loader.chiral`: `str-find-from` gets a fixed type and is refused at any other by a
    judgment of its own beside `jg-buf-type`, in `load-extern-buf`'s form (`:614-625`), as
    the stage `load-extern-find` §2 names; `diag.chiral` gains the arm on its own line above
    `:117`, so M7's needle on the declaration's last line still matches once, and its message
    beside `:483`. `arity.sh`'s count at `:548` reads 49 and M7's want at `:571` 50, each
    message naming this element's arm, or one more than step 0 read.
  - `nb-bfind-from-t` (`:354-379`): the sum at `:358` and the compare at `:359` become
    `hlen - start` by `op-sub` and `op-lti` against `nlen`, true answering `-1` as
    `:373-377` does; else the match walk at `:361-372` unchanged. No `start < 0` arm: the
    seat holds the floor for every admitted call and the two hand-TAL callers pass
    non-negative starts (§2). With `start >= 0` and `hlen >= 0` the difference cannot wrap,
    so `2^63 - 1` answers `-1`. The comment above the routine states the bound, `E267`'s
    form (`docs/elements/specs/E267-pool-read-returns-bytes-alone-SPEC.md:203-204`), and
    that the start's floor is the declaration's.
  - The callers, by one rule. A literal at or above 0 stays. A sum, each in the tree a hit
    or a hit plus a positive literal or a `str-len`, is let-bound and guarded once,
    `(case (<i k 0) (true …) (false …))`; it is under 2^59, so the true arm cannot run, and
    its body is the caller's own not-found answer (design §7, "Left to the SPEC"). A
    binder bound in the same def to such a value is guarded the same way. A parameter takes
    the refined seat on its def, and that def's callers are classified by this rule in
    turn. A parameter one of whose callers can pass a negative value is a reachable
    negative start, `PRB-206`'s route, and stops the step for a `revisit`; it is never
    answered by a guard returning not-found. A def passed as a value at an unrefined function
    type keeps its parameter plain, since the refined arrow is refused there (§2, the pin
    row); its call into the next def is guarded only where the consumer's value is shown
    non-negative at the consumer, and otherwise stops the step the same way.
  - The census at `a7c6c699`, 36 calls, the form each takes:

    | class | sites | form |
    |---|---|---|
    | literal | `prog/prose-lint.prog:189` (`0`) | stays |
    | a hit under its own `(<i _ 0)` false arm | `prog/gate-shamir.chiral:268`, `prog/prapanca/core/flow.chiral:630` | stays; checks as it stands |
    | a sum at the call | `lib/protocol/wire.chiral:93`; `lib/evidence/pin-text.chiral:391`, `:476`; `prog/gate-test-floor.chiral:149`; `prog/scriba/str-edit.chiral:669`; `prog/prapanca/chatter/egress.chiral:98`; `prog/prapanca/core/flow.chiral:722`, `:726`, `:730`, `:842`, `:846`, `:850` | let-bound and guarded |
    | a let-bound sum | `prog/scriba/str-edit.chiral:830` (`next-start`), `prog/prapanca/core/flow.chiral:635` (`start`) | guarded at the binder |
    | a parameter whose callers pass `0` or a sum | `su-replace-go` (`lib/prelude/string.chiral:180`, callers `:183`, `:190`); `pt-ticks-go` (`lib/evidence/pin-text.chiral:387`, `:397`, `:401`); `gj-count-from` (`lib/evidence/gate-judge.chiral:374`, `:377`, `:392`); `text-data-go` (`prog/shape-census.prog:450`, `:453`, `:457`); `gsh-braces` (`prog/gate-shamir.chiral:265`, `:270`, `:379`); `gtf-exit-at` (`prog/gate-test-floor.chiral:116`, `:123`, `:134`); `gi-exit-at` (`prog/gate-i64-str.chiral:108`, `:115`, `:124`); `str-search-backward-from` (`prog/scriba/str-edit.chiral:665`, `:658`, `:672`); `line-start-offset` (`:717`, `:720`, `:744`); `cm-jump-go` (`prog/scriba/chiral-mode.chiral:125`, `:128`, `:133`, `:511`); `cm-count-nl` (`:139`, `:142`, `:451`, `:505`, `:507`); `last-index-go` (`prog/prapanca/chatter/orchestrate.chiral:140`, `:143`, `:151`); `pure-count` (`prog/prapanca/core/flow.chiral:424`, `:427`, `:469`, `:470`); `last-quote-go` (`:709`, `:712`, `:732`); `bodies-scan-go` (`:718`, `:742`, `:743`); step 1's `su-splitn-go` | refined seat; each sum guarded at its call |
    | a parameter whose callers pass another def's value | `str-split-n-onto` (`prog/scriba/str-edit.chiral:732`), fed `line-start-offset`'s result at `:745`; `next-field` (`prog/prapanca/core/flow.chiral:838`), fed `recover-key`'s parameter at `:857`, itself fed `0` at `:881`, `:883` and `next-field`'s own offset at `:859`; `flat-line-end` (`prog/scriba/str-edit.chiral:809`), fed by `flat-end-of-line` (`:818`) and `flat-next-line` (`:824`), both values to `zb-move` (§2), by `flat-join-line` (`:988`), `flat-blank-line?` (`:1233`) and two sums (`:1243`, `:1247`) | refined seat, traced by the rule one def further; `zb-move`'s `zb-path-offset` (`prog/scriba/command-loop.chiral:335`) is the value to show non-negative or stop on |
    | removed by step 1 | `lib/evidence/dispatch-table.chiral:51` | goes |
  - A census before the edit, in the commit message: every `str-find-from` call after
    step 1 (36 at `a7c6c699`, less `dispatch-table.chiral:51`, plus `su-splitn-go`'s), its
    start classified as a literal, a sum, a local binder or a parameter, each parameter
    traced to its def's callers.
- **Order inside the step:**
  1. Edit `bytes.chiral`'s bound alone and build `C1`; run step 3's W rows with `C1` as the
     compiler under test: W green. `C1` is discarded.
  2. Guard the callers under today's unrefined declaration. Every root importing an edited
     file compiles, and its subjects' output is unchanged.
  3. Refine the declaration and add the pin. `bin/chirality check` on every root; a
     refusal is a caller step 2 missed, classified by the same rule. Step 3's N and C rows
     run.
  4. Run the BUILD RULE to gen3: `C1`, `C2`, `C3`, a non-empty check before every `cmp`,
     `C2 == C3` the expected first agreement, and gen2 compared with gen3 whatever it reads
     (`bytes.chiral:134-146`).
  5. With the candidate: `effect-row.sh --record` re-records `corpus.tsv`, its diff moving
     `elf-sha256` alone; `Q` re-pinned at `gate-region-buffer.chiral:331` from the
     candidate, with a dated note appended at the file's end as `E265`'s; Phase 25 red at
     R6 alone, R1 to R5 ok, which step 3 closes; Phase 37 green; the suite otherwise green
     beside step 1's state with every subject's output unchanged.
  6. Promote.
- **Size:** `bytes.chiral` about 8 lines; the declaration one; the pin and its judgment
  about 15; about 35 call sites at 2 to 4 lines each; `corpus.tsv` re-recorded; `Q`
  re-pinned with a six-line note. M.
- **Commit:** one, by pathspec, naming `C2 == C3`, gen2 against gen3, and the census.

### Step 3: Phase 106

- **Target:** new `prog/gate-split.chiral` (the judge), new `tools/test/split.sh` (the
  driver), new `tools/test/samples/e302/` (the subjects), one line of
  `tools/test/run-tests.sh`, `tools/test/apply-word.sh` (`E185_BASE_REV`'s default, after
  step 2), the ledger row at `docs/elements/ledger.md:555` (its rung; the re-audit wrote its
  text and the catalog row's to the amended packet, design §6), the roster row in
  `docs/arcs/text-tools-arc.md`, rows appended at the end of
  `records/text-tools.md`.
- **Change:** §4's rows and mutants. The subjects import `prelude/prelude`,
  `prelude/string`, `prelude/list` and `ports/stdio` and print one line per row; each
  carries today's `str-split-go` and each retired body copied verbatim from the pre-step
  file as `ref-*` definitions, so the comparison reads the bodies the step replaced. The
  judge, built by the promoted binary through `judge_build` (`tools/test/judge.sh:51`),
  imports `prelude/prelude`, `prelude/string` and `ports/stdio` and reads the subjects'
  lines on stdin, so its closure holds no module it judges by a path of its own
  (`records/author-calls.md:545-546`). The driver compiles each subject with the compiler
  under test, runs the D subject's ELF directly under `ulimit -s 8192`
  (`bin/chirality:155` lifts the limit), builds each library mutant over a scratch `lib/`
  with one edit refused unless its needle matches once (`tools/test/region-buffer.sh:57-66`'s
  `edit`), and builds the `bytes.chiral` mutants as compilers through `mutant_build`
  (`tools/test/mutant.sh:130`). `run_phase 106 "splitting at the input's length, the
  refined byte find (E302)"   split.sh` after the last line of the dispatch table,
  staged alone, since the working tree holds other lanes' lines in that file.
  `apply-word.sh`: after step 2, `E185_BASE_REV`'s default and the header naming it move
  to step 2's commit, with a note appended below the last command as `E265`'s (`:383`).
  The ledger and roster rows to `built` with the phase named; the A figures before and
  after appended to `records/text-tools.md`.
- **Size:** about 330 lines: judge 140, driver 110, subjects 80. M.
- **Build:** no compiler source changes. The step re-checks that none of its files is in
  `prog/compiler.prog`'s closure.

Rows W and N need step 2, and step 3 lands after it, so the phase registers with every row
live.

## 4. Conformance gate

- **Baseline:** Phase 106 does not exist. `str-split` allocates `L·n/2` bytes:
  160,160,032 B at 160,000 B and 640,320,032 B at 320,000 B, and the 1,024 MB cap kills it
  at 640,000 B (design §2, `p6/split-cost.prog`); `str-find-from "abc" "b"` at
  `9223372036854775807` dies of SIGSEGV, exit 139 (`p6/wrap.prog`); `(str-len (str-sub
  "abc" 0 99))` exits 99 (`p6/audit/slice.prog`), which this element leaves to `E176`.
- **Expected:** Phase 106 green with every row `ok` and each mutant's red set as predicted.
  - **S, today's pieces over every caller** (the census row): for each distinct literal
    separator step 0 counted (`"\n"`, `" "`, `"\t"`, `","`, `"\""`, `` "`" ``, `"  "`)
    and over `""`, the separator alone, the separator twice, a leading, a trailing and a
    doubled separator, no separator, and a separator longer than the text, `str-split`
    equals `ref-str-split` piece for piece, empty pieces included, and the piece count
    equals it. S also carries the audit's 17 inputs (design §7, test 3), `"a   b"` on
    `"  "` among them, and the two variable sites' literals.
  - **R, the retired bodies:** `dt-lines`, `split-nl`, `split-go`, `split-nl-go` and
    `str-split-lines` each equal `str-split` on their separator over S's inputs;
    `split-lines` gives `nil` on `""`, `[abc]` on `"abc\n"`, `[a][]` on `"a\n\n"`, and
    `str-split "\n"` with one trailing `""` dropped on the rest; `dt-lines` equals
    `str-split "\n"` on every run-set script, the file list read by the driver.
  - **A, allocation:** `heap-allocated` around `str-split "\n"` over 500, 1,000, 2,000 and
    4,000 lines of 80 bytes (40,000 to 320,000 B): each doubling at most 2.1x, and at
    320,000 B at most 136 B a piece (544,136 B for 4,001 pieces). The design's 448,040 B is
    the non-tail walk's; the tail walk adds the reversal's 24 B a piece, measured by
    `p6/t5big.prog` at 54,400,072 B for 400,001 pieces (design §2). The figure at
    320,000 B is recorded beside today's 640,320,032 B.
  - **D, depth:** 400,001 pieces split and counted by a tail loop, the compiled ELF run
    under `ulimit -s 8192`, printing `400001` and exiting 0.
  - **F, the find:** F1 `str-find-byte` equals `str-find-from` on the one-byte string for
    every start 0 to 64 and every byte 0 to 255 over a 64-byte table holding each byte
    value at most once at known places; F2 a start of 64, 65 and `9223372036854775807`
    answers `-1`; F3 a byte of 256, a byte of `-1` and a literal start of `-1` refused by
    `bin/chirality check` with *"cannot prove refinement"*, and a byte of 255 and 0 and a
    start of 0 checking (`p6/audit/byte_256.prog`, `byte_-1.prog`, `byte_255.prog`,
    `p6/refine4.prog`).
  - **W, the wrap (`PRB-206`, needs step 2):** `str-find-from "abc" "b"` at
    `9223372036854775807` and at `9223372036854775806` answers `-1`; at start 1 answers 1;
    at start 2, `hlen - nlen`, answers `-1` for `"b"` and 2 for `"c"`.
  - **N, the negative start (`PRB-206`, needs step 2):** N1 `(str-find-from "abc" "b" -5)`
    and the same at `-1` refused by `bin/chirality check` with *"cannot prove
    refinement"*, and at `0` checking; N2 a program whose closure lacks
    `prelude/prelude` declaring `(extern str-find-from (-> Str Str I64 I64))` refused at load
    with the pin's message, where today it compiles and runs a start of -5
    (`e302pin/ownbare2.prog`); N3 a start bound by a guarded sum, the form step 2 writes,
    checking and answering as today; N4 `str-find-from` passed to a parameter at
    `(-> Str Str I64 I64)` and annotated at that type refused, *"type mismatch"*, and
    let-bound then applied at -5 refused, *"cannot prove refinement"* (`e302pin/hof.prog`,
    `the.prog`, `letb.prog`); N5 a program's own `(extern nb-bfind-from (-> Str Str I64 I64))`
    refused at compile, *"extern does not lower"* (`e302pin/nbown2.prog`). Today `-5`
    answers 2 after reading before the cell (`docs/arcs/parts/enforcement-N20.md:93`).
  - **C, the callers (needs step 2):** `bin/chirality check` on each root whose closure
    holds a file of step 2's census, the driver listing the roots by import closure, each
    `OK`; the list's file set equals the census's 14 files after step 1, read off the
    driver's own grep, so a new caller fails the row until it is classified.
  - **P, the slice (`PRB-209`):** P1, by construction: for every S input, the pieces'
    lengths plus the separator's length times the piece count less one equal `str-len s`,
    and every piece equals `ref-str-split`'s, so no piece reads past its source.
  - **G, the consumers:** Phase 19's G9 green, prose-lint's eight totals unchanged over
    its corpus (`tools/test/matcher.sh:518-539`).
- **Named phase:** Phase 106, `tools/test/split.sh`, judged by `prog/gate-split.chiral`.
- **Mutants, each run:**
  - MS, `str-split` restored to today's `str-split-go`, over a scratch `lib/`: A red
    (4.0x per doubling, 640,320,032 B at 320,000 B), the S and R rows `ok`.
  - MT, `su-split1-go` written non-tail, `(cons piece (su-split1-go …))` with the
    reversal dropped: D red, SIGSEGV exit 139.
  - MR, the reversal dropped, the accumulator answered as built: S, R and P1 red on every
    input of two pieces or more.
  - MB, `su-fb-go`'s `i < n` dropped: the no-separator S rows red, the loop reading past
    the cell to a byte that matches or to a fault; F1 red.
  - ML, `split-lines`' trailing drop removed: R red on `"abc\n"` (`[abc][]`) and on `""`
    (`[]`).
  - MP, the one-byte walk's last piece cut at `(+ n 1)`: P1 red, the pieces' total one byte
    over `str-len s`.
  - MW (needs step 2), the sum restored in `nb-bfind-from`, a compiler built by
    `mutant_build`: W red, SIGSEGV exit 139.
  - MN1 (needs step 2), the refinement dropped from `str-find-from`'s declaration, over a
    scratch `lib/`: N1 red, `-5` checking and answering 2.
  - MN2 (needs step 2), the pin dropped, a compiler: N2 red, the bare declaration
    loading.
  - MG (needs step 2), the guard at `lib/protocol/wire.chiral:93` dropped back to the bare
    sum over a scratch tree: C red on that file's roots, *"cannot prove refinement"*, and no
    other C row moves.
  - The one-byte dispatch carries no correctness mutant: sent to `su-splitn-go`, every
    piece is the same and only speed moves, as `E304`'s aligned head carries none
    (`docs/elements/ledger.md:557`). A wall clock over 32,000,000 bytes is recorded beside
    the design's 3.5 to 6 and 7.5 to 10 ns a byte, and gates nothing.
  - Each red set is predicted in the judge and compared, as Phase 61's are.
- **Beside the phase:** every other phase green beside step 0's baseline with every
  subject's output unchanged, Phase 58's N61 green against the re-recorded `corpus.tsv`,
  Phase 61 green against `Q` (unchanged after step 1, re-pinned after step 2), Phase 25
  green against the moved base revision after step 3.
- **Done when:** Phase 106 is green with MS, MT, MR, MB, ML and MP each reading its
  predicted red set; W, N and C green with MW, MN1, MN2 and MG reading theirs;
  step 1's promoted binary came out of `C1 == C2` and step 2's out of `C2 == C3` with gen3
  run; the A figures before and after are in `records/text-tools.md`.

## 5. Residue and links

- **Deliberately unbuilt:**
  - `nb-bslice`'s end arm, `str-sub` past its end outside the split's own slices
    (`PRB-209`): `E176`, after `diagnostics/L6` (`docs/arcs/diagnostics-arc.md:280`);
    where its ending sits under `E204` is PRB-211's, with `diagnostics-L5.md`'s Shape E
    and `docs/decisions/decision-bounds-trap-form.md` on the same ground.
  - `diagnostics/L8`'s `nb-bfind-from` item (`docs/arcs/diagnostics-arc.md:282`):
    discharged by the seat for every call the loader admits; the row's edit is the
    diagnostics arc's.
  - `nb-bslice`'s start and inverted arms, and the bounds routine itself: `E176`.
  - The word-wide find: `E304`, over `E250`, `E245` and `E247`.
  - A type-level bound tying a `str-sub` index to its string's length: `Str` carries no
    length index, so the compile-time refusal is cell J, owed by `enforcement/N18` to
    `N22` (`records/author-calls.md:96`).
  - The multi-byte find: `text-tools/P8`. The offsets carrier: `text-tools/P5`.
  - The list consumers' recursion: `substrate-floor/SU17` (`PRB-207`).
  - The three suffix-copying walkers that return no list (design §2): each a
    `str-find-byte` consumer, outside this row.
- **Follow-on:** `text-tools/P7` writes `string.chiral` after this element; `E304`.
- **Related:** [[arcs/parts/text-tools-P6]], [[arcs/text-tools-arc]], [[banks/text]],
  [[banks/attack-position]], [[arcs/parts/diagnostics-L5]], [[arcs/diagnostics-arc]],
  [[decisions/decision-bounds-trap-form]], `records/findings.md` `FD-194`, `FD-56`;
  `E176`, `E204`, `E250`, `E265`, `E267`, `E299`, `E300`, `E304`.
