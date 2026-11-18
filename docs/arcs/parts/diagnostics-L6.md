---
row: diagnostics/L6
arc: diagnostics
title: every call through `nb-bslice` is shown in range or repaired before `E176`'s trap ships
kind: law
origin: new
req: 5
status: audited
updated: 2026-11-18
---

# diagnostics/L6: every call through `nb-bslice` is shown in range or repaired before `E176`'s trap ships

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** before `E176` step 3 makes an out-of-range request at
  `nb-bslice` end the process with status 70, every `str-sub` and `bslice` call
  in `lib/` and `prog/` is classified by what proves its three bounds
  (`0 <= i`, `i <= j`, `j <= len s`), and each call that nothing proves is
  either shown in range or repaired. A program that today survives an
  out-of-range slice, by a discarded result, a reversed range read as `""`, or
  an over-read nobody looks at, must not start exiting 70 on the inputs it
  handles today.
- **Serves:** requirement 5 of [[arcs/diagnostics-arc]], *"The error-quality
  rows are closed. E182 arity evidence (closed 2026-09-02), E176 `str-sub`,
  E179 face registry."* `E176` cannot close it without this row: its SPEC makes
  step 3 wait on `diagnostics/L6`
  (`docs/elements/specs/E176-str-sub-bounds-SPEC.md:198`, `:41-42`), and the
  ruling that pulled the audit in says so (`records/author-calls.md:97`, *"The
  audit of the 87 class-C2 call sites resting on local guards … which the trap
  pulls in, owes a roster row of its own"*).
- **Goal:** [[goals/readable-surface]] holds no condition naming memory safety,
  as `docs/arcs/parts/diagnostics-L5.md:36-42` measured for the parent row. The
  tie is the arc's requirement 5 and [[goals/enforcement]] condition 1 for the
  bounds class's routine half, which `records/author-calls.md:95` seats in this
  arc (`docs/arcs/diagnostics-arc.md`, frontmatter goals line).

## 2. What the tree holds

Measured 2026-11-18 at `HEAD` `e7ee1e97`, over `git archive HEAD lib prog`.
`lib/` and `prog/` are unchanged through `ee7f3a73`
(`git diff --stat e7ee1e97 HEAD -- lib prog` prints nothing). The untracked
`prog/gate-peel-index.chiral` holds 4 more `str-sub` calls outside `HEAD` and
is not counted.

- **Bank:** [[banks/text]] shard A, *"the byte/string floor … `str-sub` …
  `bslice` … **built**. `str-sub` is unclamped, E176 / BA-35"*
  (`docs/banks/text.md:47`). The row adds nothing to the floor. It audits the
  callers of one shard, and its repairs are callers rewritten over shards A and
  B. No new derived operation is minted, so no new shard and no position sweep
  (§5 question 9).

### What is already settled around the row

| what exists | where | state |
|---|---|---|
| the ruling: trap, never a wrong value | `records/author-calls.md:97`, *"E: trap"* | ruled 2026-10-01 |
| the class split: *no access leaves its buffer* is ENFORCED once every access path traps; *no reachable call traps* is cell J, owned by `enforcement/N18` to `N22` | `records/author-calls.md:96`, ruled *"(c) Two properties"*; restated at `docs/arcs/parts/diagnostics-L5.md:732-735` | ruled |
| the trap's design, its three codes and status 70 | `docs/elements/specs/E176-str-sub-bounds-SPEC.md:18-31`, `:114-166` | SPEC audited |
| step 3 waits on this row; the C3 compile is the first run by the trapping routine, and a `bounds:` line at that compile is a call this row missed | E176 SPEC `:198`, `:361-364` | SPEC audited |
| the two class-C3 sites of `L5`, `str-starts-with` and `complete-prefix`, repaired by Shape β in step 3 | E176 SPEC `:104-108`, `docs/arcs/parts/diagnostics-L5.md:679-692` | E176's, out of this row |
| the earlier counts: 87 class-C2 `str-sub` sites and 115 unclassified `bslice` calls on 2026-09-10 | `docs/arcs/parts/diagnostics-L5.md:124-137` | stale, `prog/` has grown |
| the SPEC's count: 294 `str-sub` and 131 `bslice`, 270 C2 by the end argument alone | E176 SPEC `:92-101`, `:109-112` | reproduced below, and re-classified on all three bounds |
| `and`, `or` and `if` are strict prelude functions | `lib/prelude/prelude.chiral:169-177`; the comment at `:175` | built |
| a strict `and` already cost the checker: 18 kernel sites rewritten as nested cases, a lazy `and` refused | `docs/arcs/parts/checker-core-CK44.md:188-195` (Shape B), `:211-215` (the call); catalog `E287` | ledger `design` |
| the refinement fragment: atoms over a constant or a bare in-scope variable | `docs/definitions/status-ledger.md:230`; `(refine I64 (<= (str-len s)))` refused, `docs/arcs/parts/diagnostics-L5.md:164` | built; widening is `enforcement/N22`, open (`docs/arcs/enforcement-arc.md:576`) |
| `E275` adds `band`, `bor`, `bxor`, `shr` transfer functions; `+` stays unproved | `docs/elements/ledger.md:528`; catalog `E275` | built |
| `E286`, a refined want through case arms | `docs/elements/ledger.md:539` | `design`, unbuilt |
| a refined `>= 0` start on an extern, with each sum let-bound and guarded once | `docs/elements/specs/E302-splitting-string-costs-length-byte-SPEC.md:125-127` | the precedent for the start bound |

### The census, re-taken

**Method.** A scratch tool, kept at
`/tmp/claude-0/-workspace-chirality/294b32ac-ed81-436c-ae2b-3410918ebd27/scratchpad/l6/census.py`
with its reader `sexp.py`, run under `tools/contain/contain.sh -m 1024 -t 600`
(339 s, peak 772 MB). It reads every `.chiral`, `.prog`, `.manifest` and
`.port` under `lib/` and `prog/` with comments stripped, takes every
three-argument `(str-sub …)` and `(bslice …)` as a site, and states the three
bounds as linear goals over the site's arguments. A goal is proved by a
Fourier-Motzkin check over:

- let bindings substituted, string literals and `pack-u32` / `pack-u16` as known
  lengths, `str-len` and `blen` non-negative, the ranges of `band` at a
  literal mask, `bget`, `min` and `max`, and `str-find`'s `-1` with its hit's
  room for the needle;
- the facts of the `case` and `cond` arms on the path to the site, with
  disequalities split. An argument of `and`, `or` or `if` takes no fact from
  its sibling, since all three evaluate both: the session probe
  `scratchpad/l6/probe/strict-and.prog`,
  `(and (<=i 5 3) (str-eq (str-sub "abc" 0 999995) "x"))`, ends SIGSEGV, exit
  139, under the committed binary;
- parameter invariants, as a Houdini greatest fixpoint over every call site the
  import closures hold, two levels of callers deep, a def used as a value
  anywhere getting none; and callee postconditions inferred the same way.

The 122 sites it leaves are read by hand, one verdict each, in
`scratchpad/l6/verdicts.tsv`; the merged table is `scratchpad/l6/final.tsv`.
Roots are the 115 `.prog` entries and the 58 `prog/` modules nothing imports,
173 in all; `prog/compiler.prog`'s closure is 66 files.

**Re-run by the design audit**, 2026-11-18 at `HEAD` `ec69de0e` over
`git archive HEAD lib prog`, under the same cap: every one of the 425 rows
identical, the merge with `verdicts.tsv` identical, 146 s, peak 386 MB. The
tool's count of invariant candidates moved from 784 to 444 between the two
runs with every verdict equal, so its candidate order is not fixed; step 1
fixes it before the re-take at step 6 is compared against this table.

**Outside the population, named.** The row and E176 SPEC `:198` name `lib/` and
`prog/`. Tracked fixtures under `tools/test/samples/` hold 16 more calls in 13
files, and the program text of four gate scripts (`crypto.sh`, `doc.sh`,
`pin.sh`, `span-over.sh`) 10 more. Each runs in the suite on the inputs its
gate feeds it, so the suite E176 step 3 runs under the trapping binary is their
witness, and a `bounds:` line there is the finding E176 SPEC `:362-364` stops
on.

**The classes.** C1: in range by construction, from structure alone. C2: in
range by a guard a reader can verify, at the site's path or in a contract the
census proved at every caller or read in a callee. C3: unguarded, or guarded
wrongly.

| class | `str-sub` | `bslice` | all | by the tool | by hand |
|---|---|---|---|---|---|
| C1 | 8 | 72 | **80** | 74 | 6 |
| C2 | 243 | 52 | **295** | 229 | 66 |
| C3 | 43 | 7 | **50** | 0 | 50 |
| all | 294 | 131 | **425** | | |

The name totals reproduce E176 SPEC `:100-101` (`lib` 36 and 76, `prog` 258
and 55). The SPEC's 270 C2 read the end argument alone; `(str-sub cmd 5
(str-len cmd))` is C1 on that reading and order-dependent on all three bounds.

| reached from | C1 | C2 | C3 |
|---|---|---|---|
| `prog/compiler.prog`'s closure | 8 | 25 | **1** |
| gate roots only (`prog/gate-*`, the subjects) | 6 | 127 | 10 |
| a program root (scriba, prapanca, the tools, the demos) | 36 | 129 | 33 |
| sample roots only | 22 | 6 | 5 |
| no root | 8 | 8 | 1 |

**C2 by mechanism.** 183 by a guard on the site's path; 46 by a parameter
contract the fixpoint proved at every caller; by hand, 39 by a callee's
postcondition (a scanner returning inside `[i, len]`, `peep-hit` testing
`(<=i 7 (blen y))` before `x64-peep`'s slice at `lib/lowering/x64/mach.chiral:1376`),
22 by a caller contract read at every caller, 2 by arithmetic, 2 by a guard the
tool misreads, 1 by a callee's length. **C1 by hand:** 5 by a callee's fixed
length (`chacha-block`'s 64 bytes, `gsr-idx`'s 16, `e200-quad`'s 4) and 1
constant (`rg-cr-head`).

**The compiler is clean but for one site.** Its closure holds one C3,
`str-starts-with` (`lib/prelude/string.chiral:17`), which E176 step 3 repairs.
So the C3 compile can trap only on a call the census proves wrongly.

### The 50 C3 sites

| family | sites | what each does today | under the trap | where |
|---|---|---|---|---|
| **strict `and`**: the slice is an argument of `and`, and its guard the sibling | 10 | the slice runs when the guard is false; `and` discards it, or it compares bytes past the buffer | exit 70 whenever the guard is false | `prog/gate-registration.chiral:411`, `:885`; `prog/gate-run-cgroup.chiral:145`; `prog/shape-census.prog:111`; `prog/gate-i64-str.chiral:113`; `prog/gate-test-floor.chiral:121`, `:146`; `prog/gate-shamir-refresh.chiral:236`; `prog/gate-shamir.chiral:187`; `prog/gate-user-refusal.chiral:112` |
| **input**: a parser or decoder slices at a position or length its input supplies, with no length test | 14 | reads past the input, or reverses the range, on a short or malformed input | exit 70 on that input | `lib/protocol/apc.chiral:153`, `:162`, `:164`, `:208`, `:286`; `lib/protocol/wire.chiral:46`, `:54`, `:84`; `lib/lowering/tal/eval.chiral:72` (two); `lib/evidence/pin-text.chiral:307`; `prog/gate-pin.chiral:212`; `prog/resolve.prog:53`; `prog/demo/wl-client.chiral:149` |
| **the editor's cursor**: an offset carried in scriba's zipper, unchecked against the text it indexes | 23 | in range while every producer of an offset keeps `0 <= off <= len text` | exit 70 only if a producer breaks it | `lib/protocol/render.chiral:712`; `prog/scriba/str-edit.chiral:802`, `:853`, `:854`, `:861` (two), `:868` (two), `:978`, `:979`, `:994`, `:1107`, `:1108`; `prog/scriba/command-loop.chiral:612`, `:614`, `:615` (two); `prog/scriba/mark-region.chiral:115`, `:121`; `prog/scriba/sexp.chiral:385`, `:392`, `:477` (two) |
| **a reversed range read as `""`** | 1 | `str-trunc`'s `n` is `cols - 1`, unguarded; at `cols <= 0` the range reverses and returns `""` | exit 70 at that width | `prog/scriba/command-loop.chiral:477` |
| **another value's length**, `L5`'s two | 2 | reads `(str-len prefix)` bytes of a shorter subject | exit 70 | `lib/prelude/string.chiral:17`, `prog/scriba/completion.chiral:10`; E176 step 3 |

Three reads of that table carry the row.

- **The strict-`and` family will trap in the suite.** `gur-own-key`
  (`prog/gate-user-refusal.chiral:110-112`) is an argument of
  `(and lib (not (bo-mem (gur-own-key root) ks)))` (`:129`), so it runs on every
  live root, and `(str-sub root 11 (- (str-len root) 7))` reverses for a root
  under 18 bytes; `prog/wield.prog` is 15. Phase 44 runs that judge
  (`tools/test/run-tests.sh:408`). Today the reversed range returns `""` and
  `and` discards it.
- **The order bound is the common failure.** The tool leaves it unproved at 27
  of the 50, the start bound alone at 6, the end bound alone at 11. Three of the 27 return `""` today
  and go on: `str-trunc`'s, and `gur-own-key`'s and `rg-top-prog?`'s inside a
  strict `and`. That is the `j < i` reliance E176 SPEC `:109-112` names.
- **The refinement route reaches at most 6 of 50.** `>= 0` on the start is the one bound
  the fragment can spell (`status-ledger.md:230`); the end and the order need
  `(str-len s)` as an atom, `enforcement/N22`. Refining the extern's start in
  `E302`'s form edits every site whose start is not a literal: 215 of 425 (96
  sums, 93 binders, 15 differences, 9 lengths, 2 calls), each sum let-bound and
  guarded once, since `E275` gives `+` no range (E302 SPEC `:127`).

### What the dynamic witness already covers

E176 step 3's `C3` compile runs every `nb-bslice` call the compiler makes in
compiling itself, and the suite at that step builds every gate and sample under
the trapping binary (SPEC `:361-364`). It cannot reach: the program roots the
suite never runs (scriba's editor commands, prapanca's chatter, the Wayland
client, `resolve.prog` on a line it never feeds), the inputs no fixture holds
(a short frame, an empty `WAYLAND_DISPLAY`, a failed subject's short output),
the one module no root imports, and the 66 hand C2 contracts no run checks. And
what it does reach, it reaches after the promotion: `gur-own-key` would surface
as a red Phase 44 on the promoted binary.

## 3. The delta

1. **No record classifies the population on all three bounds.** The SPEC's count
   reads the end argument alone and leaves 270 unclassified; the census above is
   the first, and it lives in a scratch directory.
2. **48 call sites are C3 and outside `E176`'s scope**, and the trap turns each
   into an exit: 10 guarded by a strict `and`, 14 slicing input with no length
   test, 1 relying on a reversed range, 23 resting on scriba's cursor invariant
   that no site checks.
3. **The cursor invariant is unshown.** `0 <= off <= len text` is kept, if at all,
   by the 25 `(zipper (some …) …)` constructions in scriba and by the 19 motion
   functions `zb-move` and `sxd-move` apply; nothing states it and nothing
   reads it.
4. **No row exercises a repaired caller on the input that leaves its buffer
   today.**
5. **Nothing re-takes the census at the `HEAD` step 3 builds on.** `prog/` went
   from 250 calls to 425 between 2026-09-10 and today.

**Verdict:** a real delta: 48 sites to repair or show, a record to commit, a
precondition check for step 3, and a phase.

## 4. The shapes

Three choices, taken together: the repair form, whether the audit stands as a
gate, and whether the repairs are their own element.

**Prior art.** FD-63 (`records/findings.md:1995`): every surveyed source counts a
halting bounds check as enforcing memory safety and none asks for a static
proof first, so the trap ships on the audit's word that it stops no correct
program, never on a proof that it is unreachable. FD-137 (`:4473`): Go and Rust
trap from their first release, so their programs were written against a
trapping slice; this tree retrofits one onto 425 calls written against a silent
one. FD-26 (`:359`) §7 records that DML's length index was cheap to retrofit in
the language and costly in annotation; it bears on Shape 1. Queried
2026-11-18, `grep -n -i 'retrofit\|hardening\|rollout\|houdini'
records/findings.md`: no pinned source measures the retrofit of a bounds trap
onto an existing code base. **Owed research, unpinned:** libc++'s hardened mode
as rolled out over an existing code base (the nearest published retrofit of a
trapping bounds check, and its audit), and Flanagan and Leino's Houdini (2001),
the inference the census uses for parameter contracts.

### Shape 1: refine the extern's seats, guard the rest

- **Form:** `str-sub` and `bslice` take `(refine I64 (>= 0))` at both index
  seats, pinned at load as `E302` pins `str-find-from`; the order and end bounds
  of the C3 sites take local guards.
- **Costs:** 215 site edits for one bound, and `lib/prelude/prelude.chiral` is in
  the compiler's closure, so the change promotes. It repairs 6 of the 50 C3 on
  its own. The pinned seat is `enforcement/N18`'s ground, the byte floor
  reaching the refinement discipline (`docs/arcs/enforcement-arc.md:572`).
- **Forbids:** a negative start at check, for every future caller. The end and
  the order stay dynamic until `N22`.

### Shape 2: repair the 48 where they stand, one element, a one-off census

- **Form:** each C3 family takes the form the tree already settles for it.
  - **Strict `and`, 10:** the guard and the slice become a nested `case`, the
    form `checker-core/CK44` took for the same defect in the kernel
    (`docs/arcs/parts/checker-core-CK44.md:211-215`) after refusing a lazy
    `and` (`:188-195`). The nesting alone guards the slice at 5:
    `rg-ends?`, `grc-ends` and `ends` (`k <= n` gives the start, `k >= 0` the
    order), `rg-top-prog?` (a total `str-starts-with` gives the length), and
    `gsr-layout-ok` (`gsr-tailoff` is 793862, so `gsr-tailoff < blen o` gives
    the 5 bytes). At the other 5 the sibling does not bound the slice, and the
    nested arm takes a length test as well: `gi-exit-at`, `gtf-exit-at` and
    `gtf-rej-line` test `k1 + 2` or `k1 + 3` against the line's length, since
    `gi-digits` and `gtf-digits` stop at `len l`; `gsh-layout-ok` tests
    `gsh-invoff + 4 <= blen o`, since `gsh-mlines-ok` shows only
    `blen o > gsh-invoff - 1`; `gur-own-key` tests `18 <= len root` itself,
    since the `lib` arm at `prog/gate-user-refusal.chiral:129` shows only 11.
    Nesting at `:129` is what repairs Phase 44: `prog/wield.prog` fails the
    `lib` test and never reaches the slice.
  - **Input, 14:** 12 parsers gain a length test whose failing arm returns the
    parser's own refusal, the arm each already takes on its other malformed
    input (`wsplit1` returns `none` on a short buffer at
    `lib/protocol/wire.chiral:35-36`); 2 callers move to `str-starts-with`,
    which is total since step 3's β: `classify-line`'s `"-L "` test
    (`prog/resolve.prog:53`) and `wl-path`'s `"/"` test
    (`prog/demo/wl-client.chiral:149`).
  - **Reversed range, 1:** `str-trunc` states its own answer below width one.
  - **Cursor, 23:** shown in range at the producers: each of the 25 zipper
    constructions and 19 motions read for `0 <= off <= len text` given it on
    entry. The reading edits no file. It is recorded in the census record, one
    line per construction and motion naming what keeps the bound, and it turns
    the 23 sites into C2 verdicts resting on that record. `prog/scriba` is the
    scriba arc's code ([[arcs/scriba-arc]]), and another lane holds edits in it
    in the shared tree, so a producer the reading finds failing is not repaired
    by this element's build: it goes to the scriba arc as a request, a row there
    naming the producer and the input that breaks the bound, and E176 step 3
    waits on that row as it waits on this element. `str-trunc` (step 4) is the
    one `prog/scriba` edit this element makes, a guard inside one function, as
    E176 step 3's β edits `prog/scriba/completion.chiral`.
  - The census tool and its record are committed, and re-run at the `HEAD` step
    3 builds on, wanting the C3 set equal to `L5`'s two, the cursor sites
    counted by the producer reading. The re-take carries run mutants that turn
    it red: the tool run over a copy of that tree with one unguarded call
    added, `(str-sub s 0 3)` in a module's body, must list it as C3, and over
    a copy with `rg-ends?`'s nesting undone back to a strict `and`, must list
    that slice as C3. A census that lists neither is looking at nothing, and
    step 3 does not start on it.
- **Costs:** about 25 functions in 16 files for the guards and helpers, plus the
  producer reads. None of the 16 is in the compiler's closure (the census's
  "reached from" column), so no step promotes. One phase.
- **Forbids:** the trap stopping a correct program at the moment it ships. It
  forbids nothing for code written after the census: a later out-of-range call is
  a loud exit 70, never a wrong value, which is the ruled outcome.

### Shape 3: Shape 2, plus a standing census phase

- **Form:** a native judge recounts the sites on every suite run and fails when a
  site appears that it cannot prove, with a run mutant adding an unguarded call,
  the judge form of `records/author-calls.md:546-548`.
- **Costs:** the classifier ported to chirality: a linear prover, a fixpoint over
  call sites, postconditions. A syntactic judge can only refuse every unreviewed
  site, a review tax on a population that grew by 175 in ten weeks.
- **Forbids:** an unproved call landing silently. That property is *no
  reachable call traps*, cell J, which `records/author-calls.md:96` gives to
  `enforcement/N18` to `N22`; this shape owns it a second time with a weaker
  mechanism.

### Shape 4: the repairs inside `E176` step 3

- **Form:** step 3's commit carries the 48 repairs beside the trap.
- **Costs:** a promotion commit with the arm-tag hazard at gen3
  (`lib/lowering/tal/bytes.chiral:134-146`) widened by 16 files outside the
  closure, and a C3 compile that cannot be read alone.
- **Forbids:** landing any repair before the trap, so the precondition step 3
  waits on can no longer be checked before step 3.

## 5. The call

- **Chosen: Shape 2.** The tree settles each family's form: `CK44`'s nested
  case for a strict `and`, the parser's own refusal arm for input, `L5`'s β
  pattern for a caller with a total helper. Shape 1 spends 215 edits and a
  promotion to repair 6 sites, and its seat is `N18`'s. Shape 3's property is
  cell J and has an owner. Shape 4 removes the order E176's SPEC states. The
  row is not `direct`: the cursor family's reads and the phase's rows choose
  per site, so it goes to `design-to-spec`.
- **Repair counts:** guard rewritten **23** (10 strict `and`, 5 of them with a length test added, 12 input, 1
  reversed range); caller moved to a total helper **2**; refinement **0**;
  shown in range at the producers **23**, a reading recorded, and a producer that fails it a request to the scriba arc.
  `L5`'s 2 stay E176 step 3's.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The census, by class | **RESOLVED** | Measured in §2: 425 calls, C1 80, C2 295, C3 50, the compiler's closure holding 1 C3 |
| 2 | The repair form for a strict-`and` guard | **RESOLVED** | Nested `case`, `docs/arcs/parts/checker-core-CK44.md:211-215`; a lazy `and` refused at `:188-195` for its reach over 859 sites |
| 3 | The repair form for a parser over short input | **RESOLVED** | The parser's own refusal arm, as `wsplit1` takes at `lib/protocol/wire.chiral:35-36`; a function whose type holds no refusal moves the test to its decoder. The SPEC names the arm per site |
| 4 | A refinement on the arguments | **DEFERRED** to `enforcement/N18` (`designed`, `docs/arcs/enforcement-arc.md:572`) and `enforcement/N22` (`open`, `:576`) | `>= 0` on the start repairs 6 of 50 for 215 edits; the end and the order need `(str-len s)` as an atom, `N22`'s |
| 5 | A one-off record or a standing gate | **RESOLVED**: one-off record, re-taken once at step 3's `HEAD` | `records/author-calls.md:96` gives *no reachable call traps* to `N18` to `N22`; a census phase would own it a second time, the stand-in with the proper thing deferred that `PRINCIPLES.md:251-253` refuses |
| 6 | One element, or part of `E176` step 3 | **RESOLVED**: one element, landing before step 3 | No repair file is in the compiler's closure, so none promotes; E176 SPEC `:198` orders step 3 after this row |
| 7 | The cursor family: shown or repaired | **RESOLVED**: shown at the producers, a reading recorded; a failing producer a request to the scriba arc | The row's own words, *"shown in range or repaired"*; the slice sites are correct whenever the invariant holds, and a producer that breaks it is the defect, in code [[arcs/scriba-arc]] holds |
| 8 | `str-trunc` below width one | **RESOLVED** | A caller stating its own total answer is `L5`'s β (`docs/arcs/parts/diagnostics-L5.md:560-571`); `records/author-calls.md:97` governs what `nb-bslice` returns and is not stretched to callers |
| 9 | The position sweep | **RESOLVED**: none owed | The row designs no primitive; its helpers are `str-starts-with`, built |
| 10 | What the dynamic witness adds | **RESOLVED** | §2 last subsection: the C3 compile and the suite reach the compiler and the gates after the promotion; the census reaches the unrun roots, the unfed inputs and the unreached module before it |

**Reported for the register.** [[bug-classes]] holds no class for *a guard
written as an argument of a strict `and`, `or` or `if`*, where the guarded
operation runs whatever the guard says. The census found 10 slices in it, and
`checker-core/CK44` found 18 kernel comparisons (catalog `E287`). Opening the
row is the register's; this run writes only its artifact.

**Owed outside this file, none written by this run:** the E176 SPEC's residue
line *"the audit of the 270 C2 calls"* (`:508`; the population at `:109`) reads 50 C3 once this
design passes audit; `docs/arcs/diagnostics-arc.md:280`'s counts (87, 115) are
stale against §2.

## 6. The mint packet

- **Elements:** **one.** The families share one census, one record, one phase
  and one wait: E176 step 3 cannot start until every family is closed, and the
  re-taken census is the check for all of them at once.
- **Band:** `E184-E189` is spent and bands overlap
  (`docs/decisions/decision-lane-split.md:40-49`); the next free number
  tree-wide, `E314` at `HEAD` `ee7f3a73`.
- **Phase:** **116**, the next free across `tools/test/run-tests.sh`,
  `docs/elements/specs/`, `docs/arcs/parts/` and `.planning/` (`grep -rn -E
  'Phase 116|phase 116|run_phase 116'` finds nothing; 114 and 115 are taken).
- **Catalog row:**
  `| E<NN> | **Every call through nb-bslice is shown in range before the trap ships**: a committed census classifies every str-sub and bslice call in lib/ and prog/ on its three bounds (C1 80, C2 295, C3 50 at e7ee1e97); 23 guards rewritten (10 strict-and guards as nested cases, 5 of them with a length test, 12 parsers given a length test that returns their own refusal, str-trunc below width one), 2 callers moved to str-starts-with, scriba's cursor offset shown in range at its 25 constructions and 19 motions, a reading recorded, a failing producer a request to the scriba arc; the census re-taken at the HEAD E176 step 3 builds on, wanting only L5's two, with two run mutants red | law | libc++ hardened mode's rollout and Houdini (Flanagan and Leino 2001), research owed; FD-63, FD-137 | internal | E176 step 3 makes an out-of-range nb-bslice request exit 70; 48 calls today read past their buffer or reverse their range on inputs the suite never feeds, 10 of them behind a strict and, and gur-own-key would redden Phase 44 on the promoted binary | SH |`
- **Ledger row:**
  `| E<NN> | string | design | Every nb-bslice call shown in range before E176's trap: census record and its re-take with two run mutants, 23 guards, 2 helper callers, the cursor invariant shown at its producers; Phase 116 | diagnostics/L6, records/author-calls.md:97 | SH |`
- **Steps, each landing with its rows:**

  | step | what | files | size |
  |---|---|---|---|
  | 0 | re-checks: the census re-run at `HEAD`, Phase 116 and the names free | none | none |
  | 1 | the census tool and its record committed, the 50 C3 as the worklist, the tool's candidate order fixed | a data tool under `tools/`, one `records/` file | M: the scratch tool is about 650 lines; the record one row per C3 and the counts |
  | 2 | the gates: 9 strict-`and` guards, 4 of them with a length test, and `gp-cut`'s length test | 8 `prog/gate-*.chiral` | S: about 50 lines; each gate's own phase green |
  | 3 | the parsers: `apc` 5, `wire` 3, `eval` 2, `pin-text` 1 | 4 `lib/` files outside the closure | S: about 50 lines |
  | 4 | the programs: `resolve.prog` and `wl-client` onto `str-starts-with`, `shape-census`'s `ends`, `str-trunc` | 4 files | S: about 20 lines |
  | 5 | the cursor invariant shown at 25 constructions and 19 motions, recorded; a failing producer opened as a scriba arc row | the record; no `prog/scriba` file | M: reads |
  | 6 | the census re-taken at the `HEAD` step 3 builds on, C3 equal to `L5`'s two, its two run mutants red, recorded | the record | S |

- **The gate, Phase 116:** a native judge (`records/author-calls.md:545-548`).
  One row per repaired function on its witness input, the input that leaves the
  buffer today (a root under 18 bytes for `gur-own-key`, a blank line for
  `classify-line`, a frame under 4 bytes for `dec-frame`, an empty
  `WAYLAND_DISPLAY`, width 0 for `str-trunc`), wanting the function's own
  answer. One run mutant per repaired function restores its old body; each is red
  under the binary E176 step 3 promotes (exit 70), and earlier wherever today's
  body already returns a wrong answer. The SPEC pins each red set by step, as
  E176's SPEC does.
- **Size:** about 25 functions in 16 files, 130 to 180 lines of repair; the gate
  250 to 350 lines on `tools/test/i64-str.sh`'s precedent; the tool and record
  as step 1. No compiler build: no edited file is in `prog/compiler.prog`'s
  closure.
- **Related:** [[arcs/parts/diagnostics-L5]] · E176 SPEC ·
  [[decisions/decision-bounds-trap-form]] · [[arcs/parts/checker-core-CK44]] ·
  [[records/author-calls]] `:95` to `:97`, `:545` to `:548` ·
  [[records/findings]] FD-26, FD-63, FD-137 · [[banks/text]] shard A ·
  `enforcement/N18`, `N22`.

Every `E#` named here is minted: E176, E275, E286, E287, E302.
