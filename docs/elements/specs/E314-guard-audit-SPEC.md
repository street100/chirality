---
element: E314
slug: guard-audit
title: **Every call through nb-bslice is shown in range before the trap ships**
design: arcs/parts/diagnostics-L6.md
status: audited
updated: 2026-11-18
---

# E314 SPEC: **Every call through nb-bslice is shown in range before the trap ships**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/diagnostics-L6.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** every `str-sub` and `bslice` call in `lib/` and `prog/`
  carries a committed verdict on its three bounds, the only C3 rows left are
  `L5`'s two (`lib/prelude/string.chiral:17`, `prog/scriba/completion.chiral:10`),
  which `E176` step 3 repairs, and a census re-taken at the tree `E176` step 3
  builds on says so with both of its run mutants red.
- **Chosen shape:** Shape 2 (design `:251-303`, the call at `:327-339`): 23
  guards rewritten (10 strict-`and` guards as nested cases, 5 of them with a
  length test; 12 parser sites given a length test that returns the parser's own
  refusal; `str-trunc` below width one), 2 callers moved to `str-starts-with`,
  23 scriba cursor sites shown in range by a recorded reading of their producers,
  a one-off committed census re-taken once (design `:347`, Q5).
- **Non-goals:** a refinement on `str-sub` or `bslice` (Q4, `enforcement/N18`,
  `N22`); a standing census phase (Q5; *no reachable call traps* is cell J,
  `records/author-calls.md:96`); `L5`'s two sites and the trap itself (`E176`
  step 3); any edit under `prog/scriba` other than `str-trunc` (design
  `:283-289`); `bget` sites (`diagnostics/L7`); the 16 fixture calls and 10
  gate-script calls outside the population (design `:111-117`), whose witness
  is the suite `E176` step 3 runs.

## 2. What the code forces

Re-taken 2026-11-18 at `HEAD` `c1b24254`. `lib` and `prog` hold the trees
`37769889` and `d21f8e02`, the same as at `ec69de0e` where the design audit
re-ran the census (`git diff --stat ec69de0e HEAD -- lib prog` prints nothing),
and no tracked file under either is modified in the working tree. Line numbers
below are `HEAD`'s.

### The census tool

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `scratchpad/l6/census.py:630-649`, the target sets (the scratch tool at `/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/l6/`, design `:76-77`; every `scratchpad/l6/` path below is under it) | the candidate count moved 784 to 444 between runs because the order is not fixed (`:107-109`) | the count moves with `L6_DEPTH`, read from the environment at `:645` with default 1. Probe this run, `L6_DEPTH=2 PYTHONHASHSEED=0` over the audit's `git archive`: `targets inv 784`, and its TSV is byte-identical to both the design's run and the audit's (`cmp` equal three ways). The design's "two levels of callers deep" (`:96`) is depth 2 | constrains: depth becomes a constant 2, no environment read |
| `census.py:550-591`, `fixpoint` | a greatest fixpoint (`:95`) | the loop stops after `rounds=15` (`:550`) and returns whatever candidates survive, with no check that the last round changed nothing. A candidate kept by the cap is an unproved invariant used as a fact. Latent at these trees: the SPEC audit's contained run (`L6_DEPTH=2 PYTHONHASHSEED=1`, a copy instrumented to print the round) converged at round index 4 with `targets inv 784` and a TSV byte-identical to the design's, so no row today rests on the cap | constrains: run to no change, and exit 2 if a bound on rounds is ever hit |
| `census.py:229-234`, `implied`'s memo | a pure cache | the key holds `id(posts)`; `posts_index()` builds a fresh dict each round, and a freed dict's id can be reused, so a later round can read an answer computed under an earlier round's postconditions | constrains: key on the round number and the postcondition content |
| `scratchpad/l6/merge.py:12-25`, verdicts keyed by `file:line` | verdicts survive the repairs | every repair in steps 2 to 4 shifts lines below it in its file, so hand verdicts under the edit stop matching and fall to `UNREAD` | constrains: key on file, enclosing def, site text and ordinal among equal texts in that def; the line is a display column |
| `merge.py:39`, unused verdicts | a stale verdict is caught | printed and ignored, exit 0 | constrains: an unused verdict or an `UNREAD` site exits 1 |
| `census.py:555`, a def with no caller | mutant A's planted def gets no invariant | `not self.callers(d)` gives it none, so an unguarded `(str-sub s 0 3)` in a fresh def stays unproved | agrees |

### The 25 repaired sites

| site | live text | what the code forces | verdict |
|---|---|---|---|
| `prog/gate-registration.chiral:411`, `rg-ends?` | `(and (<=i k n) (str-eq (str-sub s (- n k) n) suf))` | `(case (<=i k n) (false false) (true (str-eq …)))`; `k >= 0` from `str-len` gives the order | agrees |
| `prog/gate-registration.chiral:885`, `rg-top-prog?` | `(and (str-starts-with rg-prog-dir rel) (and (rg-ends? rel ".prog") (<i (str-find (str-sub rel …) "/") 0)))` | nest all three. The start bound rests on `str-starts-with` being total, which holds only from `E176` step 3's β (`lib/prelude/string.chiral:15-17` slices `s` to the prefix's length today). β and the trap land in one commit (E176 SPEC `:88`, `:210-212`), so the bound holds whenever the trap does | constrains: the record names the dependency |
| `prog/gate-run-cgroup.chiral:145`, `grc-ends` | as `rg-ends?` | as `rg-ends?` | agrees |
| `prog/gate-i64-str.chiral:113`, `gi-exit-at` | `(case (and (<i (+ j 5) k1) (str-eq (str-sub l k1 (+ k1 2)) " ="))` | nest, and test `(<=i (+ k1 2) (str-len l))` before the slice; both false arms take the existing `(gi-exit-at l (+ j 1))` at `:115`. `gi-digits` stops at `len l` (`:101-103`) | agrees |
| `prog/gate-test-floor.chiral:121`, `gtf-exit-at` | as `gi-exit-at` | as `gi-exit-at`, false arm `(gtf-exit-at l (+ j 1))` at `:123` | agrees |
| `prog/gate-test-floor.chiral:146`, `gtf-rej-line` | `(case (and (<i k0 k1) (str-eq (str-sub l k1 (+ k1 3)) ", \`")) (false (gtf-want-none)) …)` | nest, test `(<=i (+ k1 3) (str-len l))`, false arm `(gtf-want-none)` | agrees |
| `prog/gate-shamir-refresh.chiral:236`, `gsr-layout-ok` | `(and (<i gsr-tailoff (blen o)) (and (str-eq (bytes->str (bslice o 0 5)) "dsec ") …))` | nest the whole chain. `gsr-tailoff` is 793862 (`:198`), so the first test gives the 5 bytes. The nesting also stops `gsr-dsec-ok` and `gsr-at` running on a short buffer, `bget` reads that are `diagnostics/L7`'s | agrees |
| `prog/gate-shamir.chiral:187`, `gsh-layout-ok` | `(and (gsh-mlines-ok o 0) (and (str-eq (bytes->str (bslice o gsh-invoff (+ gsh-invoff 4))) "inv ") …))` | nest, and test `(<=i (+ gsh-invoff 4) (blen o))` after `gsh-mlines-ok`, which shows only `blen o > gsh-invoff - 1` (`gsh-invoff` 262912, `:153`) | agrees |
| `prog/gate-user-refusal.chiral:112` and `:129`, `gur-own-key` | `(str-sub root (str-len "lib/crypto/") (- (str-len root) (str-len ".chiral")))`; called inside `(and lib (not (bo-mem (gur-own-key root) ks)))` | `gur-own-key` tests `(<=i 18 (str-len root))` and below 18 returns `"crypto/"`, the answer the reversed range gives today; `:129` becomes `(case lib (true (not (bo-mem …))) (false false))`, so `prog/wield.prog` (15 bytes) never reaches it | agrees |
| `prog/gate-pin.chiral:212`, `gp-cut` | `(case (<i n 8) (true "-") (false (str-sub msg 0 (* 2 (/ n 8)))))` | test `(<=i (* 2 (/ n 8)) (str-len msg))`; a shorter `msg` returns `msg` whole, the digits the record holds. `"-"` already means *no message* (`:205-206`) and is not reused | agrees |
| `lib/protocol/apc.chiral:153`, `read-num` | `(str-sub src pos (+ pos 1))`, recursing until `delim` | `read-num` returns a `pair`, which holds no refusal, so the test moves to its decoders (Q3): `dec-str`, `dec-strs`, `dec-rends` and `dec-rows` each test `(<i (str-find-from src <delim> pos) 0)` first and refuse with their own `*-err` (`:19-24`). Given a delimiter at `d >= pos`, every step reads `pos <= d < len`. `str-find-from` is the prelude extern (`lib/prelude/prelude.chiral:85`) | constrains: four decoders edited, `read-num` unchanged, its verdict a caller contract by hand |
| `apc.chiral:162`, `dec-str` | `(s-ok (str-sub src p2 (+ p2 len)) (+ p2 len))` | test `(<=i 0 len)` and `(<=i (+ p2 len) (str-len src))`, else `(s-err "string past the frame" p2)`. `read-num` can return a negative `len` on a non-digit (`digit-val`, `:150`) | agrees |
| `apc.chiral:164`, `dec-bool` | `(str-sub src pos (+ pos 1))` | test `(<i pos (str-len src))`, else `(b-err "short frame" pos)`; `BR` holds `b-err` (`:21`) | agrees |
| `apc.chiral:208`, `dec` | `(let ((tag (str-sub src pos (+ pos 1)))) (cond …))` | test `(<i pos (str-len src))` before the `let`, else `(p-err "short frame" pos)` | agrees |
| `apc.chiral:286`, `dec-frame` | `(dec (str-sub frame 2 (- n 2)) 0)` | test `(<=i 4 n)`, else `(p-err "short frame" 0)` | agrees |
| `lib/protocol/wire.chiral:46`, `wsplit1` | `(case (<=i size (blen buf)) … (bslice buf 8 size) …)` | the test becomes `(and (<=i 8 size) (<=i size (blen buf)))`, both plain comparisons; the false arm is the existing `none` at `:42` and `:35-36`. A size field below the 8-byte header is a violation no compositor sends, and `none` leaves the reader waiting where today it re-reads the header | agrees |
| `wire.chiral:54`, `glob-iface` | `(bytes->str (bslice b 8 (+ 8 (- n 1))))` | returns `Str` with no refusal; its one caller files the name in a table of globals (`prog/demo/wl-client.chiral:103`). Test `(<=i 1 n)` and `(<=i (+ 7 n) (blen b))`, else `""`, a name that matches no interface the client binds | agrees |
| `wire.chiral:84`, `err-msg` | `(bslice b 12 (+ 12 (- (unpack-u32 b 8) 1)))` | an alarm string; test the same two bounds on `(unpack-u32 b 8)`, else the message part reads `"<message length past the body>"` | agrees |
| `lib/lowering/tal/eval.chiral:72`, `bput-bytes` (two sites) | `(bcat (bcat (bslice old 0 idx) (byte-of v)) (bslice old (+ idx 1) (blen old)))` | `Bytes`, no refusal: the test moves to the evaluator's `i-bput` arm (`:196-204`), which tests `(<=i 0 ix)` and `(<i ix (blen bytes))` and else returns `(e-err "bput: index outside the cell")`. The other caller, `le-write` (`:119`), is reached only through `slot-off` (`:121`; its test at `:225` before the call at `:229`), which bounds it | constrains: the edit is at `:204`; `bput-bytes` unchanged, its verdict a caller contract by hand |
| `lib/evidence/pin-text.chiral:307`, `pt-dump-go` | `(let (off (pt-dec (str-sub t 0 3))) …)` | test `(<=i 3 (str-len t))`, else the existing refusal at `:309`, `(pin-bytes-no (pw-field k (str-cat "offset " …)))` | agrees |
| `prog/resolve.prog:53`, `classify-line` | `(str-eq (str-sub l 0 3) "-L ")` | `(str-starts-with "-L " l)`. `prelude/string` is outside `resolve.prog`'s closure, so the file gains `(import "prelude/string")`; no name it defines collides with the closure (measured this run) | constrains: one import added |
| `prog/demo/wl-client.chiral:149`, `wl-path` | `(str-eq (str-sub wd 0 1) "/")` | `(str-starts-with "/" wd)`, and `(import "prelude/string")`, which also brings `prelude/ord`; no collision | constrains: one import added |
| `prog/shape-census.prog:111`, `ends` | `(and (<=i lf ls) (str-eq (str-sub s (- ls lf) ls) suf))` | as `rg-ends?` | agrees |
| `prog/scriba/command-loop.chiral:477`, `str-trunc` | `(case (<i (str-len s) n) (true s) (false (str-sub s 0 n)))` | test `(<i n 0)` first, answering `""`. `n` is `cols - 1`, so width below one is `n < 0`; `n = 0` is in range today | agrees |

Both moved callers and `rg-top-prog?` are in range once `str-starts-with` is
total. Until `E176` step 3, the call lands in `str-starts-with`'s own slice,
`L5`'s site, which is the allowed C3.

**The ordering this rests on.** These three calls are in range only from β,
and β rides the trap's commit (E176 SPEC `:88`; `:210-212` forbids landing it
ahead of the trap). So no binary ever traps while β is absent: from step 4
until `E176` step 3 the two moved callers over-read inside `str-starts-with`
silently, as their open-coded slices do today, and from `E176` step 3 they are
in range. The record names all three as resting on β, owner `E176` step 3. If
`E176` step 3 is ever split so the trap lands in a commit without β, these
three sites are out of range under it, and step 6 does not clear `E176` step 3
to start (§3 step 6).

### The 23 cursor sites

The design's sites (`:162`) re-read at `HEAD`: every line holds the slice the
census lists. One producer reads as likely to fail, and step 5 settles it.
`region-between` (`prog/scriba/mark-region.chiral:106-123`) takes `full` from
the mark's zipper `a` (`:110`) and `off-b` from point, and its callers pass
`(region-between mk-z pt)` (`:132`, `:148`). The mark stores the whole buffer
as it was when set (`:18-21`), so point's offset after an insertion can exceed
the mark's text: a mark set at offset 0 of an empty buffer, then `abc`
inserted and the region taken, slices `""` from 0 to 3.

### The compiler's closure

`prog/compiler.prog`'s closure is 66 files, and none of the 16 files steps 2
to 4 edit is in it (computed this run with the census's `closure`). The
resolver's blob,
`. bin/chirality-resolve.sh; chirality_blob_file "lib:prog" prog/compiler.prog`,
is 1077110 bytes, sha256 `c922c3c3…b249c8de`, at `HEAD`. A step that leaves
every closure file alone leaves this blob byte-identical, and an identical blob
compiles to an identical binary, so no step builds the compiler or promotes.

### Other constraints carried into §3

- **The suite file is shared.** `tools/test/run-tests.sh` holds another lane's
  uncommitted hunks (a Phase 46 line added, the Phase 65 line removed). The
  step that adds Phase 116 stages its own hunk alone.
- **Phase 65** (`n-ary-return.sh`, `tools/test/run-tests.sh:417` at `HEAD`)
  is the suite path through `lib/lowering/tal/eval.chiral`. If it has left
  the suite by the time step 3 runs, step 3 runs `n-ary-return.sh` directly.
- **`shape-census.sh` is out of the suite** (`tools/test/run-tests.sh:401`;
  `docs/decisions/decision-census-gates.md`), so step 4 runs it directly,
  before and after, wanting exit status and readings unchanged.
- **Subjects can import the gate modules**, which define no `compile-main`;
  `prog/resolve.prog` and `prog/shape-census.prog` define one, so their rows
  run the built program (`prog/resolve.prog:4-7`).
- **Names free:** `tools/bounds-census/`, `records/bounds-census.md`,
  `prog/gate-guard-audit.chiral`, `tools/test/guard-audit.sh`,
  `tools/test/samples/e314/`, roster row `scriba/S13`.

**Refusals:** none.

## 3. Change plan (ordered, commit-sized)

**Every step, the closure check.** Before its edits and after them:
`chirality_blob_file "lib:prog" prog/compiler.prog > <scratch>/blob-<step>.chiral`,
`[ -s ]` on both, `cmp` equal. Equal means the compiler is untouched and the
step builds no compiler and promotes nothing; the step's commit message says so.
A step that finds them unequal stops: it has edited a closure file the
measurement says it does not touch, and before going on it takes the
promotion lock (one lib-touching build in flight) and runs the build rule of
`docs/definitions/working-discipline.md:15-73` from `build-new`, first
agreement at `C1 == C2` since no step edits emission.

**Every repair step, the census.** The step re-runs the committed tool over
`git archive` of its own tree under
`tools/contain/contain.sh -m 1024 -t 600`, deletes the C3 verdicts of the
sites it repaired, adds a hand verdict for a repaired site the tool does not
prove, and commits the regenerated table. The tool exits 0 only when no
verdict is unused and no site is unread.

### Step 1: the census tool, its verdicts and the record

- **Target:** new `tools/bounds-census/census.py` and `sexp.py` from the
  scratch tool, `merge.py` folded into `census.py`;
  `tools/bounds-census/verdicts.tsv`; output
  `tools/bounds-census/census.tsv`; `records/bounds-census.md`.
- **Change:** the five fixes of §2: depth a constant 2; the fixpoint run to no
  change, exit 2 at a round bound; the memo keyed on round and content; every
  set walked in sorted order, so output does not depend on `PYTHONHASHSEED`;
  verdicts keyed on file, def, text and ordinal, exit 1 on an unused verdict or
  an unread site. `census.tsv`'s first line names the `lib` and `prog` tree
  hashes it read. The record: counts by class, by reach and by mechanism; the
  50 C3 rows as the worklist, each with `file:line`, family, the step that
  repairs it and its owner (`docs/decisions/decision-census-gates.md`, every
  site accounted for); the open-step table.
- **Checks:** two runs with `PYTHONHASHSEED` 1 and 2, each under
  `tools/contain/contain.sh -m 1024 -t 600` and one at a time, print
  byte-identical output with `targets inv 784`; the merged table's class column equals
  `scratchpad/l6/final.tsv` row for row (C1 80, C2 295, C3 50); mutants A and
  B of §4 run, each red as predicted, and recorded. A row that moves from
  `final.tsv` under the fixed tool is one the scratch census proved by an
  unsound step: it is read by hand, given a verdict, and named in the record,
  and the counts move by those rows alone. The scratch tool lives only in the
  session directory named in §2; if it is gone when step 1 runs, the step
  stops and reports it, since the `final.tsv` comparison has nothing to
  compare against.
- **Size:** M, about 700 lines of tool, 123 verdicts, the record.

### Step 2: the gates

- **Target:** `prog/gate-registration.chiral` (`rg-ends?`, `rg-top-prog?`),
  `prog/gate-run-cgroup.chiral` (`grc-ends`), `prog/gate-i64-str.chiral`
  (`gi-exit-at`), `prog/gate-test-floor.chiral` (`gtf-exit-at`,
  `gtf-rej-line`), `prog/gate-shamir-refresh.chiral` (`gsr-layout-ok`),
  `prog/gate-shamir.chiral` (`gsh-layout-ok`),
  `prog/gate-user-refusal.chiral` (`gur-own-key`, `gur-live-go` at `:129`),
  `prog/gate-pin.chiral` (`gp-cut`). New: `prog/gate-guard-audit.chiral`,
  `tools/test/guard-audit.sh`, `tools/test/samples/e314/`, one
  `run_phase 116` line.
- **Change:** the rewrites of §2; Phase 116 with `R0` and the gate rows
  `R1`-`R10` and their mutants.
- **Re-run green:** Phases 12, 42, 43, 44, 50, 59, 71, the registration
  witness, Phase 116.
- **Size:** S for the repairs, about 50 lines; M for the judge's first cut.

### Step 3: the parsers

- **Target:** `lib/protocol/apc.chiral` (`dec-str`, `dec-strs`, `dec-rends`,
  `dec-rows`, `dec-bool`, `dec`, `dec-frame`), `lib/protocol/wire.chiral`
  (`wsplit1`, `glob-iface`, `err-msg`), `lib/lowering/tal/eval.chiral` (the
  `i-bput` arm), `lib/evidence/pin-text.chiral` (`pt-dump-go`).
- **Change:** as §2; rows `R11`-`R24` and their mutants.
- **Re-run green:** Phase 15 (`row.sh` imports `protocol/apc`), Phase 50,
  Phase 65 or `n-ary-return.sh`, Phase 7's root sweep (its known-fail list
  unchanged, `t6_apc_roundtrip` included), Phase 116.
- **Size:** S, about 50 lines.

### Step 4: the programs

- **Target:** `prog/resolve.prog` (`classify-line`, one import),
  `prog/demo/wl-client.chiral` (`wl-path`, one import),
  `prog/shape-census.prog` (`ends`), `prog/scriba/command-loop.chiral`
  (`str-trunc`, the one `prog/scriba` edit, design `:287-289`).
- **Change:** as §2; rows `R25`-`R28` and their mutants. The record row of
  each moved caller names its range as resting on β, which lands with the
  trap (§2, *The ordering this rests on*).
- **Re-run green:** Phase 7, Phase 116; `shape-census.sh` directly, output
  equal to its run before the step.
- **Size:** S, about 20 lines.

### Step 5: the cursor reading

- **Target:** `records/bounds-census.md`, and `docs/arcs/scriba-arc.md` only if
  a producer fails.
- **Change:** each of the 25 `(zipper (some …) …)` constructions and 19
  motions applied by `zb-move` (`prog/scriba/command-loop.chiral:328`) and
  `sxd-move` (`prog/scriba/dispatch.chiral:78`), plus every producer of an
  offset the 23 sites read (`region-between`'s mark, `flat-textobj-range`,
  `flat-line-end`), read for `0 <= off <= len text` given it on entry. One line
  each in the record naming what keeps the bound. A site whose producers all
  hold becomes C2 by hand verdict, citing the line. A producer that fails gets
  a row appended to the roster at `docs/arcs/scriba-arc.md:70-81`, `scriba/S13`
  and up, naming the producer and the input that breaks the bound, state
  `open`; the sites resting on it stay C3 with that row as owner, and
  `E176` step 3 waits on it. No `prog/scriba` file is edited.
- **Size:** M, reads.

### Step 6: the re-take, immediately before `E176` step 3

- **Target:** `tools/bounds-census/census.tsv`, `records/bounds-census.md`,
  `prog/gate-guard-audit.chiral` (rows `RC1`-`RC3`).
- **Change:** the tool run over `git archive` of the tree `E176` step 3 will
  build on, mutants A and B run over copies of it, every result recorded with
  the `lib` and `prog` tree hashes; the record's rows add the re-take.
- **Order:** the last commit before `E176` step 3. If a commit that touches
  `lib/` or `prog/` lands between this step and step 3's start, this step runs
  again. `E176` step 3 starts only when the record's tree hashes equal those of
  its base and the C3 set is `L5`'s two (E176 SPEC `:198-217`), and only
  while β still rides the trap's commit (E176 SPEC `:88`, `:210-212`): a
  step 3 that lands the trap without β leaves `rg-top-prog?` and step 4's
  two callers out of range, and this step records that it does not clear it.
- **Size:** S.

## 4. Conformance gate

**Phase 116**, `tools/test/guard-audit.sh` in front of the native judge
`prog/gate-guard-audit.chiral`, on the shape of `tools/test/i64-str.sh` and
the rulings at `records/author-calls.md:546-548`. The front end builds the
subjects under `tools/test/samples/e314/` and the scratch mutant trees, hands
paths and `census.tsv`'s lines on stdin, and judges nothing. Every deadline is
the judge's, through `gj-run`. A subject needing an environment runs through
`gj-run-argv` with `/usr/bin/env -i` first.

**The binary probe, `R0`.** A subject evaluates `(str-sub "abc" 2 1)`: exit 0
printing `""` reads the binary as *silent*, exit 70 with a `bounds:` line reads
it as *trapping*. Each mutant row's prediction is chosen by `R0`.

**Function rows**, each wanting the repaired function's own answer on the
input that leaves its buffer today:

| row | function | witness input | want |
|---|---|---|---|
| R1 | `rg-ends?` | `"a"`, `".prog"` | `false` |
| R2 | `rg-top-prog?` | `"x"` | `false` |
| R3 | `grc-ends` | `"a"`, `".x.y"` | `false` |
| R4 | `gi-exit-at` | `"exit 5"`, 0 | -1 |
| R5 | `gtf-exit-at` | `"exit 5"`, 0 | `gtf-want-none` |
| R6 | `gtf-rej-line` | `"; want: exit 7"` | `gtf-want-none` |
| R7 | `gsr-layout-ok` | 3 bytes | `false` |
| R8 | `gsh-layout-ok` | 256 well-formed m-lines, 262912 bytes, nothing after | `false` |
| R9 | `gur-own-key`; Phase 44 on `prog/wield.prog` | `"lib/crypto/x"` | `"crypto/"`; Phase 44 green |
| R10 | `gp-cut` | `"64"`, `"ab"` | `"ab"` |
| R11 | `dec-str` | `"5"` (no `:`) | `s-err` at 0 |
| R12 | `dec-str` | `"9:ab"` | `s-err` at 2 |
| R13 | `dec-strs` | `"2"` (no `;`) | `sl-err` at 0 |
| R14 | `dec-rends` | `"2"` | `rl-err` at 0 |
| R15 | `dec-rows` | `"2"` | `rr-err` at 0 |
| R16 | `dec-bool` | `""`, 0 | `b-err` at 0 |
| R17 | `dec` | `""`, 0 | `p-err "short frame"` at 0 |
| R18 | `dec-frame` | `"ab"` | `p-err "short frame"` at 0 |
| R19 | `wsplit1` | 8 bytes, size field 4 | `none`, the buffer as rest |
| R20 | `glob-iface` | 12 bytes, length field 100 | `""` |
| R21 | `glob-iface` | 12 bytes, length field 0 | `""` |
| R22 | `err-msg` | 12 bytes, length field 100 | `"object … code …: <message length past the body>"` |
| R23 | the evaluator's `i-bput` | a cell of 5 bytes, index 5 | `e-err "bput: index outside the cell"` |
| R24 | `pt-dump-go` | a dump whose first trimmed line is `"ab"` | `pw-field` on line `k`, `"offset 0"` |
| R25 | `classify-line`, via built `prog/resolve.prog` | stdin holding a blank line | the output it prints today, a constant labelled with its origin (`:547`) |
| R26 | `wl-path` | `WAYLAND_DISPLAY=` `XDG_RUNTIME_DIR=/r` | `"/r/"` |
| R27 | `ends`, via built `prog/shape-census.prog` | the tree, which holds heads shorter than `-fail` | exit 0 and its readings line present |
| R28 | `str-trunc` | `"abc"`, -1 | `""` |

**Record rows**, landing at step 6, over `census.tsv`:

- **RC1:** zero C3 rows outside the allowed list. The list is `L5`'s two,
  owner `E176` step 3, and any row the record assigns to an open `scriba/S#`.
  `E176` step 3 needs the second part empty.
- **RC2:** the counts in the record equal the table's tally.
- **RC3:** the table names a `lib` and `prog` tree pair, the front end
  confirms both are trees in the repository (`git cat-file -t`), and the
  record holds mutants A and B with their planted sites listed C3. Freshness
  against a later `HEAD` is step 6's one-off check and no row of the phase,
  since a row would go red at the next `lib/` commit (Q5).

**Mutants.** 26, each restoring one function's old body in a scratch copy,
named by its first row: `M1`-`M11`, `M13`-`M20`, `M22`-`M28` (R12 is killed
by `M11`, R21 by `M20`). An edit is refused unless its needle occurs once, as
`i64-str.sh` does. `M9` restores `gur-own-key` and `:129` together. `MC1`
hands RC1 a copy of `census.tsv` with one extra C3 row. Predicted red sets:

| binary (`R0`) | red | surviving |
|---|---|---|
| silent, steps 2 to 6 | M10, M11, M13 to M20, M22, M23 (12: the old body returns a different value, loops past the input, or segfaults), MC1 | M1 to M9, M24 to M28 (14: the old body's answer equals the new one, or differs only by bytes past the buffer). Each is reported by name with its outcome. One that survives is gated and unproven and is never counted killed; one the run kills anyway (`M7` and `M8` read hundreds of kilobytes past a short buffer through `gsr-lines-ok` and `gsh-allhex`, and may fault) is reported killed early, and the phase stays green. Only the 12 are required red |
| trapping, from `E176` step 3 | all 26, each exit 70 with a `bounds:` line, and MC1 | none |

Per `records/author-calls.md:549`, only a row with a run mutant that the run
kills reads as enforced; a row whose mutant survives is reported as gated and
unproven. Until `E176` step 3, 14 function rows read that way, and the record
lists them by name with that state, owner `E176` step 3. The debt is carried
by the phase itself, not by a promise: the judge picks its predictions by
`R0`, so the first run of Phase 116 under the trapping binary, inside `E176`
step 3's suite, requires all 26 red, and a survivor turns that suite red. That
is a finding for step 3 to stop on (E176 SPEC `:361-364`). E314's ledger row
does not read the 14 rows as enforced before that run.

**Census mutants**, run by the tool at step 1 and step 6 and recorded:

- **A:** a copy of the tree with `(def e314-mut-a (-> Str Str) (lam (s) (str-sub s 0 3)))`
  appended to `lib/protocol/wire.chiral`. Predicted: exit 1, exactly one
  unread site, at `e314-mut-a`.
- **B:** a copy with `rg-ends?`'s nesting undone back to the strict `and`.
  Predicted at step 6: exit 1, exactly one unread site, `rg-ends?`'s. At step 1
  the tree is still unrepaired and the site carries a C3 verdict, so step 1's B
  is that tree with `rg-ends?`'s verdict removed from `verdicts.tsv`, predicted
  the same way: the tool must not prove a slice its strict-`and` sibling
  guards.

A census that lists neither is looking at nothing, and step 3 of `E176` does
not start on it (design `:290-297`).

- **Baseline:** Phase 116 absent; the census in a scratch directory, C3 50.
- **Expected:** Phase 116 green at each step with the silent prediction; the
  table at step 6 holds C3 2.
- **Done when:** the step 6 table names the tree `E176` step 3 builds on and
  holds only `L5`'s two C3 rows, census mutants A and B each exit 1 on their
  planted site, Phase 116 is green with its mutants red as `R0` predicts, and
  the compiler blob is byte-identical to `HEAD`'s at every step.

## 5. Residue and links

- **Prior art.** FD-63 (`records/findings.md:1995`): a halting bounds check
  counts as enforcing memory safety with no static proof first. FD-137
  (`:4473`): Go and Rust trapped from their first release. FD-26 (`:359`) §7:
  a length index cheap in the language, costly in annotation. Re-queried
  2026-11-18, `grep -i -c 'houdini\|hardened mode\|_LIBCPP_HARDENING'
  records/findings.md`: 0. **Owed research, unpinned:** libc++'s hardened mode
  as rolled out over an existing code base, and Flanagan and Leino's Houdini
  (2001), whose termination argument the step 1 fixpoint fix leans on.
- **Deliberately unbuilt:** the refinement route, `enforcement/N18` and
  `N22`; a standing census, cell J, `enforcement/N18` to `N22`; `bget` call
  sites, `diagnostics/L7`; any failing scriba producer, a `scriba/S13` row
  opened in step 5 if the reading finds one; the strict-`and` bug class,
  reported for the register by the design (`:354-358`).
- **Owed outside this file:** E176 SPEC `:507`'s *"the audit of the 270 C2
  calls"* reads 50 C3 now; E176 SPEC step 3's gate names Phase 116 under
  the trapping `R0`, where the 14 function rows unproven before the trap are
  first killed, and names β as what keeps `rg-top-prog?` and step 4's two
  callers in range, a `revisit` line for that SPEC; `docs/arcs/diagnostics-arc.md:280`'s counts (87,
  115) are stale; the design's `:107-109` names the candidate order where the
  cause is `L6_DEPTH` (§2), a `revisit` line for the design when convenient.
- **Follow-on:** `E176` step 3, which waits on step 6.
- **Related:** [[arcs/parts/diagnostics-L6]] · [[arcs/parts/diagnostics-L5]] ·
  E176 SPEC · [[decisions/decision-census-gates]] ·
  [[arcs/parts/checker-core-CK44]] · [[arcs/scriba-arc]] ·
  [[working-discipline]] · [[records/author-calls]] `:96`, `:97`, `:546` to
  `:549`.

## 6. SPEC audit, 2026-11-18

At `HEAD` `c2e79b75`; `lib` and `prog` still hold `37769889` and `d21f8e02`.

- **Closure, re-taken.** The resolver's blob of `prog/compiler.prog` over
  `git archive HEAD lib prog bin` is 1077110 bytes, sha256
  `c922c3c3…b249c8de`, byte-identical to §2's; its 65 `(end-module …)` keys
  plus the root are the 66 files, and none of the 16 files steps 2 to 4 edit
  is among them. `prelude/string` is in the closure and no step edits it.
- **Census tool.** One contained run (`L6_DEPTH=2 PYTHONHASHSEED=1`) gave
  `targets inv 784`, the fixpoint converged at round index 4, and a TSV
  byte-identical to the design's; with §2's seed 0 run, two seeds agree.
- **Fixed in place.** Citations re-pointed at `HEAD`: `census.py` `:630-649`,
  `:645`, `:550-591`, `:555`; `eval.chiral` `:196-204` and `:225`/`:229`;
  `gate-pin.chiral:205-206`; `mark-region.chiral:106-123`;
  `scriba-arc.md:70-81`; `working-discipline.md:15-73`; E176 SPEC `:507`. The
  β ordering stated with its citations (§2, steps 4 and 6); step 1's runs
  contained and its outcome on a moved row stated; a predicted survivor the
  run kills reads killed early; the 14 unproven rows recorded as owed to
  `E176` step 3 and carried by the phase under the trapping `R0`.
- **Phase 116** is free across `tools/test/run-tests.sh`,
  `docs/elements/specs/`, `docs/arcs/parts/` and `.planning/` (the one hit is
  the queue naming this element's phase).
