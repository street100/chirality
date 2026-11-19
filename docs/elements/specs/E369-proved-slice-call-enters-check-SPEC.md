---
element: E369
slug: proved-slice-call-enters-check
title: **A proved slice call enters a check-free entry**
design: arcs/parts/lowering-and-emit-LE72.md
status: audited
updated: 2026-11-19
---

# E369 SPEC: **A proved slice call enters a check-free entry**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE72.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at HEAD `4c8c2b13`, 2026-11-19, by reading alone; nothing was compiled or run.
`git status --short lib/` is empty there. The design is audited PASS at `35cfeecf` and
minted at `4c8c2b13`; design lines below are that file's own.

**This element builds on three unbuilt pieces.** `E176` (SPEC `audited`, ledger `design`)
puts the trap in `nb-bslice`; `E363` (SPEC `audited`) brings `E330`, `E346` steps 1 to 3,
`enforcement/N8` and the settle step S beneath it; `lowering-and-emit/LE56` is designed and
unminted, its question 5 open at `records/author-calls.md:788`, so no SPEC fixes its block
reader, its admission module or where the library's signatures live. This file is written
against `E176`'s and `E363`'s SPECs and `LE56`'s design (`docs/arcs/parts/lowering-and-emit-LE56.md`
§5a), and every `lib/` line it cites is one those builds move. The table names each; step 0
re-takes every one by name at its base.

| cited here | moved by | how |
|---|---|---|
| every path under `lib/lowering/tal/`; `TalTy`, `TalSig`, `tal-ty=?` | `E330` | paths to `lib/lowering/lower/`; the three renamed `LowerTy`, `LowerSig`, `lower-ty=?`, and `E346`'s `tal-sub?` read as `lower-sub?` (`E330 SPEC:44-48`). Every `E330` edit keeps line counts (`:308`) |
| `bytes.chiral:128-146` the comment, `:147-161` `nb-bslice-t`, `:59-77` `nb-copy-t`, `:804-807` `native-lib`, `:664-665`, `:768` | `E176` step 3, `E346` step 1, `E300`, `LE56` | `E176` rewrites `nb-bslice-t` to three tests then the copy arm and rewrites `:128-132` (`E176 SPEC:336-349`); `E346` appends `(bx-open)` to every byte access, `nb-copy`'s two among them; `E300` names every case and constructor; `LE56` rewrites the whole file onto `LowerBlock` blocks at `(cat B) (alt lower)`, retires `E300`'s named erased forms, moves the six upper helpers out, and delivers `native-lib` as checked data (D2). No line of `bytes.chiral` keeps its number |
| `sys.chiral:1979`, `:1987`, `:2374` (the three hand callers) | `E346` step 1, `LE56` | the `Bx` field on 48 lines; the typed rewrite of the file |
| `sys-linkage.chiral:111-112` `link-lib` | `E176` step 1 | `bounds-lib` holding `nb-bounds-fail` joins `link-lib` |
| `erase.chiral:157-182` `prim2lib-table`, `:268-282` `erase-prim` | `E346` step 1 at `:274` | `n-bget` gains `(bx-open)` in place; the table is unmoved |
| `compile-emit.chiral:362-415` the `E204` block, `:450-480` `emit-elf-m` | `E176` step 1, `E346` steps 3 and 5, `E363` steps 3 and 4, `LE56` | `pure-lib-offender-in` with `bounds-lib` (the call at `:455` keeps its text); `bx-offender` after `arity-offender`, handed `N8`'s admitted labels and then B5's; `ghost-offender` after it; `LE56`'s connector J and the image built from the library's blocks |
| `ir.chiral:21-37` `TInstr`, `:60-77` `ti-callee` | `E346` step 1, `E300`, `LE56`, `E319` if built | `Bx` fields; `ti-conn`, `ti-ncase` added then retired; `ti-rget`, `ti-rput` added inside `TInstr`, so `ti-callee`'s lines shift; `ti-jump` |
| `ssa.chiral:22` `TalTy`, `:27-37` `Instr` | `E346` steps 1 and 2, `E363` step 1, `LE56` | `tt-rng`, `tt-len`, `Bx`; `tt-ghost`, `tt-ix`, `i-ghost`, `i-gcopy`; `tt-addr`, `tt-raw`, `i-sys`, `i-bptr`, `i-rget`, `i-rput`, `LowerBlock`, `BConv` |
| `check.chiral:68-77` `tal-ty=?`, `:252-259` `ck-instr`'s `i-prim` and `i-call` arms, `:268` `i-blen`, `:342-370` `seed-params`, `ck-fn`, `ck-prog` | `E346` steps 1 to 3, `E363` steps 1 and 2, `LE56` | the walk state, `tal-sub?`, `tck-sig-wf`, the tie tables, F1 to F12, `tck-fn-acc`; B5's call site |
| `upper/lower.chiral:357-366` `expr-case`, `outline`, `:390-403` `tail`, `tail-case` | `E363` step 3 | `St`'s ghost fields, T7 in `outline` |
| `lib/prelude/prelude.chiral:78`, `:83`, `:96-98` | `E176` step 3 | one comment line above `:83`, so `:83` reads `:84` and `:96-98` read `:97-99` |
| `prog/gate-region-buffer.chiral:331` (Phase 61's `Q`), `tools/test/apply-word.sh:147` (Phase 25's `E185_BASE_REV`), `tools/test/samples/e39/corpus.tsv` (Phase 58) | every image-moving step before this one | re-pinned in place by each; re-read at the base |
| `lib/lowering/settle.chiral`, `prog/settle-census.chiral`, `tck-fn-acc`, `lib/lowering/tal/bx-judge.chiral`, `ghost-judge.chiral`; `LE56`'s block reader, admission module and library signature list | `E363` steps 2 to 4, `E346` step 3, `LE56` create them | cited by SPEC section and name; none exists at HEAD |

Unmoved by every prerequisite: `lib/typing/refine.chiral` (`E346 SPEC:87` keeps it), `lib/memory/buf.chiral`,
`tools/bounds-census/census.tsv`.

## 1. Deliverable

- **After this runs:** `nb-bslice-in`, a typed library block with seats
  `(b tt-bytes) (i tt-rng [0, +inf) (s-le, 2)) (j tt-rng (s-le, 3)) (n tt-len 0) -> tt-bytes`,
  holds the slice body, and `nb-bslice` is `E176`'s three compares followed by a call into
  it, which B5 checks; after `E363`'s settle step, S.6 rewrites each `i-prim` of `str-sub`
  or `bslice` in a function `N8` checks, whose arguments the last walk proves against those
  seats with a register tied to the subject's length, to an `i-call` of `nb-bslice-in`; S
  never weakens a library block's seat (S.3p), a call failing one keeps `nb-bslice`, and the
  census names the failed bound per call; the walk ties `str-len` over `tt-str` (F2s), meets
  `(s-le, k)` with the substituted register itself (M1), and reads a `tt-str` subject at
  `nb-bslice-in`'s `tt-bytes` seat (J1); judge U1 at emit admits a reference to
  `nb-bslice-in` only as a `ti-call` from a function `ck-fn` admitted. Phase 168 holds every
  row and runs every mutant. Every image moves at step 1 (the split) and every program
  holding a proved call moves at step 2.
- **Chosen shape:** R1 with K, P and S-d (design §5, `:291-300`), specified at §5a
  (`:335-394`) and dispositioned at questions 1 to 15 (`:302-316`). This file sequences it
  and states what the live files and the three planned shapes force on it.
- **Non-goals:** `bget` (question 5, `:306`: `E363`'s `i-bget`, `N19`'s trap, `diagnostics/L7`);
  the upper carriers (`enforcement/N18`, `N22`); a constant-length result
  (`lowering-and-emit/LE77`, the design's R4); `nb-copy`'s own accesses under `N19`
  (question 11, residue R5); the other caller-indexed routines (question 12, R6);
  speculation (question 13, `records/author-calls.md:656`). `records/author-calls.md:796` is
  DEFERRED by the design (question 6, `:307`): the forms, the entries, S.6, S.3p and U1 read
  the same under each option.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `bytes.chiral:147-161`; `E176 SPEC:336-349` | `nb-bslice-in`'s body is today's in-range path (`:156-159`), "`j - i`, `i-bnew`, `nb-copy`, return; it never reads `n`" (`:343-344`) | the in-range arm reads register 3, the constant 0 defined before the case (`:149`), as `nb-copy`'s `doff`; `E176` keeps that arm "unchanged" after its three tests and adds `len := ti-blen s` for the end test | constrains: `nb-bslice-in` defines its own zero; `nb-bslice`'s copy arm becomes the call `nb-bslice-in (s i j len)` on `E176`'s `len` register, followed by its return. `E176`'s three trap arms are untouched |
| `bytes.chiral:134-146`, the gen3 warning | emission moves, so `C2 == C3` (question 15, `:316`) | the warning names a swapped Bool arm; under `LE56` every case names its constructor and F5 reads the branch by name (`LE64.md:427`), so the swap cannot type-check; `native-lib` is still in every image | agrees: each step stops at `C2 == C3`. The comment, as `E176` and `LE56` leave it, gains one line naming the split |
| `nb-bslice`'s guard under B5 (`LE56.md:413`); F5 (`LE64.md:427`) | R1: "a dropped or inverted compare refuses the block" (`:211-212`) | `E176`'s order is `i < 0`, `j < i`, `len < j`; F5 gives each `false` branch the negation on both operands: `i` takes the floor 0, then `(s-le, j)`, and `j` takes `(s-le, len)`; F2 ties `len` to `s` at `i-blen` | agrees: every seat of `nb-bslice-in` meets at the call with no M1 or F2s; mutants MB1 to MB3 drop each compare |
| `nb-bounds-fail`'s typed result in `nb-bslice`'s trap arms | not stated | `E176`'s trap arm returns `nb-bounds-fail`'s result as `nb-bslice`'s (`E176 SPEC:337-338`); B5 meets it against `tt-bytes` at `t-ret` | constrains step 0: `nb-bslice`'s B5 admission rests on the result `LE56`'s rewrite gives `nb-bounds-fail`; this element edits only the copy arm |
| `bytes.chiral:804-807` `native-lib`; `compile-emit.chiral:380-388` `plib-instr` | both blocks sit in `native-lib` (`:347-349`) | `E204` admits a `native-lib` routine calling a `native-lib` member, and `E176` adds the `bounds-lib` ending | agrees: `nb-bslice-in` joins `native-lib` beside `nb-bslice`, wherever `LE56`'s D2 list holds the blocks |
| `LE56`'s B1 literal set (`LE56.md:266-272`) | `nb-bslice-in` is "a typed library block under `LE56`" with `tt-rng` seats (`:335-340`) | B1 admits integers, strings, `cons`, `nil`, `some`, `none`, `pair` and the constructors of `ssa.chiral`, `SlotW`, `Conv` and `CLoc`; `E346`'s `tt-rng` holds a `Constraint` built by `refine.chiral`'s `constraint` and `SymOp` constructors (`refine.chiral:11-18`), and `E346`'s `Bx` lives in `mach/index-mark.chiral` (`E346 SPEC:70`), outside that set | constrains `LE56`'s SPEC: B1's set gains `refine.chiral`'s `constraint` and `s-ge`, `s-gt`, `s-le`, `s-lt`, `s-ne`, and `index-mark.chiral`'s `bx-open`, `bx-proved` (`E346` step 6 writes the second into library blocks). Owed note (1) in §5. It does not refuse R1 with K: the shape needs a typed seat, which `LE56`'s B5 already reads |
| `erase.chiral:157-182`, `:280-282` | no table row, crossing or extern names `nb-bslice-in` (`:347-354`) | the table maps both names to `nb-bslice`; a prim outside the table and the crossings is refused | agrees: no `erase` edit. Step 2's S.6 writes an `i-call`, which erases to `n-call` by the callee's name |
| `ssa.chiral:30`; `check.chiral:256-259` | S.6 writes `i-call d "nb-bslice-in" (s i j r)` (`:381`) | `i-call` is `(i-call dsts f srcs tys)`, results and their types as lists; `ck-app` meets each signature result to its annotation | constrains: the rewrite is `(i-call (cons d nil) "nb-bslice-in" (s i j r) (cons ty nil))` with `ty` the prim's own annotation, so a `str-sub` destination stays `tt-str`; S.3p's demotion writes `(i-call (cons d nil) "nb-bslice" (s i j) (cons ty nil))` |
| `check.chiral:256-259`, `:352-370` `prog-fns`, `ck-prog`; `E363`'s S table (`E363 SPEC:79`) | S.3p: "`ck-fn` meets a call into a library block against the seats of the block B5 admitted, never a copy S rewrote" (`:374-376`) | `ck-fn` resolves an `i-call` in the `CEnv`'s `fns`, and a label outside it is `"call: unknown tal function"`; `ck-prog` builds `fns` from the program alone; `E363`'s S builds its table "from the pool's own `tfn` params and rets" | constrains: S's walk and `N8`'s check meet a call to a library label against a second list, the admitted blocks' `tfn` params and rets read from `LE56`'s library constants, and S's weakening, T8 and T9 write only the pool's list. S.3p is that split; its mutant MS1 puts the library entries in the list S writes |
| `E363`'s `tck-fn-acc` (`E363 SPEC:218-219`) | S.6 reads "the last walk's state at the call" (`:379`) | `tck-fn-acc` reports per access and per seat; an `i-prim` of `str-sub` is neither | constrains: `tck-fn-acc` gains a record per `i-prim` of `str-sub` or `bslice`: the registers tied to `len(s)` and, for each, the first of `nb-bslice-in`'s seats that fails under F7, M1 and J1, or none. The record is untrusted: `ck-fn` re-checks what S.6 writes |
| S.6's choice of `r` | "some register `r` holds `r ~ len(s)`" (`:380`); the demoted row with two `str-len` applications is "kept on `order`" (`:458-460`) | that row holds two tied registers, the end register `m` and the guard's `n`. The candidate fills position 3 alone, so it decides seat `j`'s `(s-le, 3)` and no other seat; seat `i`'s `(s-le, 2)` substitutes to the end register under every candidate, and `k` holds `(s-le, n)` and no fact naming `m`, so `order` fails first under both. No candidate order changes a kept call's bound: a tied `j` meets seat `j` by M1 and fails only at seat 0 or `i`, which every candidate shares, and with `j` untied a kept call fails seat 0 or `i` under all, or `end` under all. The order decides only which register a rewritten call passes, where two candidates each meet every seat | constrains: S.6 tries `j` first where `j` is itself tied to `len(s)`, then the other tied registers in ascending number, takes the first under which every seat meets, and otherwise records the first candidate's failing bound, the same under every order; only registers at or above 0, since `erase` drops every `i-call` source below 0 (`E363 SPEC:72`). Mutant MS4 orders ascending, and moves only a rewritten call with two meeting candidates (D9b) |
| `check.chiral:68-77`; `E346 SPEC:76` (`ck-args`, `tal-sub?`) | J1: at a call of `nb-bslice-in`, a `tt-str` argument at position 0 meets `tt-bytes` and the destination may be `tt-str` (`:363`) | `tal-ty=?` meets `tt-str` with `tt-str` and `tt-word` alone; `E346` routes every seat and every result-to-annotation meet through `tal-sub?` | constrains: J1 sits in `ck-app` ahead of `tal-sub?`, keyed on the callee label, at argument 0 and result 0 only |
| `E346 SPEC:72` (the `erase.chiral:272-279` row) | F2s: a typed `i-prim d "str-len"` over `tt-str` ties `d ~ len(p)` (`:361`) | `E346` reads `"str-len"` as a length read that "ties nothing"; A1 refuses a `tt-str` handle at every access | agrees: the tie reaches only a `tt-len` seat, and `nb-bslice-in`'s is the one that takes a `tt-str` subject (J1) |
| `refine.chiral:85-103` `sym-subset`, `entails` | M1 at a seat atom `(s-le, k)`: "an argument register that is itself the substituted `k`" (`:362`); `entails` unchanged | `entails` meets symbolic facts by tag and key; F7 substitutes the callee's positions by the caller's registers before it | constrains: M1 runs in F7 after substitution and before `entails`, dropping from the seat each `(s-le, r)` whose `r` is the argument's own register number; register identity is structural, so `E363`'s monotonicity statement (`E363 SPEC:80`) still holds |
| `E346`'s `tck-sig-wf` (`E346 SPEC:210-214`) and Q15 (`:298`) | `nb-bslice-in`'s seats are well formed; neither label is J-bound (`:346-347`) | `tt-len k` only at a parameter whose position `k` holds `tt-bytes`; Q15 refuses a refined seat on a J-bound block alone | agrees: `nb-bslice-in` is unbound, and `nb-bslice`, which J binds to both names, keeps unrefined seats |
| `ir.chiral:60-77` `ti-callee`; `compile-emit.chiral:297-330` the H8 walk | U1: every reference to the label is a `ti-call` from an admitted function or block; a `ti-calln` refused (`:389-394`) | `ti-callee` answers `some` for both call forms and is exhaustive with no `_`, so any later call form is met there; H8's `xw-` walk is the idiom over instructions, branches and functions | constrains: U1 walks every `TCode` through `ti-callee` and cases the instruction for `ti-calln` before it; any `TCode` form `E319` adds that names an image label is read at the base. `E263`'s `arity-offender` runs before U1 (`compile-emit.chiral:467`; `bx-offender`, `ghost-offender` and U1 follow it) and already refuses every `ti-calln` naming `nb-bslice-in`: its rule 2 wants two or more destinations and its rule 4 a callee whose count equals them, and `nb-bslice-in` returns one (`ret-arity.chiral`, header rules 2 and 4). U1's `ti-calln` arm is reached only past that judge, so its row U3u runs over a scratch `lib/` with the `arity-offender` call removed, and U3 pins the live order |
| `compile-emit.chiral:450-480`; `bx-offender (List TIFn) (List Str) (Maybe Str)` (`E346 SPEC:267`) | U1 "beside `E1` and the G-judge" over the whole image (`:389`) | `emit-elf-m` builds `image` from `native-lib`, `link-lib`, `buf-lib` and the object (`:453`), and `bx-offender`'s admitted list is `N8`'s labels then B5's (`E363` step 4, `E346` step 5) | constrains: U1 is `entry-offender` in a new module `lib/lowering/tal/entry-judge.chiral`, same type as `bx-offender`, called after `ghost-offender` on `image` with the list `bx-offender` takes; its label list is one constant, `nb-bslice-in` alone |
| `compile-emit.chiral:463-465` `first-dup-go`; `LE56` question 2 (`LE56.md:360`) | a program def of that name collides (`:349-351`) | under D2 an appended library label is skipped where a closure's own block took it; a program def is no block | agrees: image row X2 |
| `upper/lower.chiral:357-366`, `:390-403` | proved rows guard by `(<=i ...)` (`:445-451`) | `expr-case` outlines every case outside tail position: the scrutinee is computed in the parent and passed to the outlined block, whose `tt-case` reads a parameter, so F5 records nothing there; `tail-case` keeps the case in the same `TFn` | constrains the gate: every proved row nests its guards as cases in tail position, a `let` binding the length; the same guard in a non-tail case is a demoted row naming its bound. Carrying a guard's facts into an outlined block is owed note (2) |
| `tools/bounds-census/census.tsv` (def and ordinal in source order) | the census joins "by def and ordinal as `census.tsv` keys its rows" (`:384`) | the pool numbers calls in evaluation order, inner arguments first, and an outlined block is a function of its own (`lbl-case`) | constrains: the census folds an outlined block into its def and joins per def, rewritten and kept counts beside `census.tsv`'s sites; a def whose counts differ is listed unjoined |
| `prog/settle-census.chiral` (`E363` step 4), Phase 164's self-compile lines (C1c, C2c) | a per-function census of rewritten and kept calls (`:477-479`) | `E363`'s census reads the self-compile, whose pool grows with this element's code | constrains: S.6's census is a section of its own, pinned at `tools/test/samples/e369/census.tsv`; Phase 164's self-compile lines are re-pinned in the step that moves them, each listed; its corpus lines do not move, since S.6 runs after S's census |
| `tools/test/mutant.sh`; `check.chiral` in the closure once `N8` lands | every mutant run (`:482-494`) | a compiler rebuild per mutant is one heavy job under `contain.sh`'s fixed cap | constrains: walk, S and U1 mutants run on a subject over a scratch `lib/` (`E176`'s instrument, `E176 SPEC:397-417`); the end-to-end fixtures run under the promoted compiler and carry no mutant of their own |
| `sys.chiral:1979`, `:1987`, `:2374` | the hand callers stay on `nb-bslice` (`:412`) | three `ti-call ... "nb-bslice"` | agrees: no edit |
| Phases 25, 58, 61 | the corpus moves only at rewritten calls (`:474-476`) | step 1 changes `native-lib`, so every image moves, as `E176`'s steps do (`E176 SPEC:306-312`) | constrains: step 1 re-records Phase 58 and re-pins Phase 61's `Q`, and step 1b moves `E185_BASE_REV`; step 2 moves the images holding a rewritten call, and the compiler's own, so it does the same with step 2b |

- **Constraints carried into §3:** `nb-bslice-in`'s own zero and the call on `E176`'s `len`;
  the comment's one line; `nb-bounds-fail`'s typed result checked at step 0; the `i-call`
  spelling with the prim's annotation; the library signature list beside the pool's, S
  writing only the pool's; `tck-fn-acc`'s slice record; S.6's candidate order and the
  non-negative `r`; J1 keyed on the label in `ck-app`; M1 inside F7 after substitution;
  U1 as `entry-offender` on `ti-callee`; guards in tail position for proved rows; the
  per-def census join and its own pin; Phase 164's self-compile re-pins; mutants on the
  subject; Phases 25, 58, 61 re-pinned at each step.
- **Refusals:** none. Every target admits R1, K, P and S-d. One seat is `LE56`'s to widen
  (B1's literal set), owed note (1).
- **Prior art for the build's forks.** The design's sources stand for the shape: Rust's
  checked `get` over `get_unchecked`, `RUSTSTRIDX:266` and `:215` (pinned under FD-40,
  `records/findings.md:632`); F\*'s refined slice (FD-26, `:359`); DTAL's separated check
  (FD-214, `:6262`); the untrusted producer (FD-175, `:5586`); Houdini's weakening, which S.3p
  narrows (FD-228, `:6574`). Two forks are new at the build. *The proposer's choice among
  equal witnesses* (S.6's candidate order): queries "witness", "candidate" and "tie" over
  `records/findings.md` found nothing on it; it changes neither a verdict nor the bound the census names, only the register a rewritten call passes at seat `n` (§2's S.6 row), and `ck-fn` re-checks that call;
  a mutant no output shows is equivalent (FD-73, `:2818`), so D9b prints the call's registers. *A rewrite read off the checker's own record*: the
  design's R9, closed by FD-234 (`records/findings.md:6692`, `e7640772`). Go's `prove`, C2's
  range-check elimination and pre-2019 V8 each remove a check on their own analysis with
  nothing downstream re-reading it, Shape D's model; S.6's rewrite is re-checked by `ck-fn`
  and U1. FD-234 names what P still trusts: `ck-fn`, `entails` and B5, where a bug of Go
  issue #34802's kind removes a check the same way. That bug was a reverse non-strict path
  read as a floor, `GOPOSETFIX:48 "reports to prove that i is known to be >= 0. Knowing, incorrectly, that i >= 0,"`,
  its fix keeping identity and the forward path alone,
  `GOPOSETFIX:81 "+	return i1 == i2 || po.reaches(i1, i2, false)"`, and it shipped because
  `GOI34802C:317 "Those tests just don't cover this case (induction variable which starts at a negative value)."`
  M1 is that fix's shape: register identity, nothing inferred. Rows D11 and D12 and their
  mutants MM3, MM3k and MF5r are the two FD-234 asks for.

## 3. Change plan (ordered, commit-sized)

Steps 1 and 2 touch `lib/` and owe the build rule (`docs/definitions/working-discipline.md`):
build-new, test, promote, generations from one blob until two consecutive agree, a non-empty
check before every `cmp`, a stop at `C4`. Both move what images hold, so the first agreement
is `C2 == C3` and `C1 != C2` reports a correct build. One lib-touching build in flight at a
time; a step built on an older base is re-run on HEAD before it lands. Every compile runs
under `tools/contain/contain.sh`. Steps 1b and 2b touch `tools/test/` alone.

### Step 0: preconditions (no commit)

- **`E176` step 3** (diagnostics; SPEC `audited`, ledger `design`; waits on
  `diagnostics/L6`): **both steps stop until it lands.** R1 splits the routine it writes.
- **`E363` steps 1 to 4** (lowering-and-emit; SPEC `audited`, unbuilt): **step 2 stops until
  they land**, with `E330`, `E346` steps 1 to 3 and `enforcement/N8` beneath them. Step 1
  needs `E346` steps 1 and 2 (the `tt-rng` and `tt-len` seats, F2, F5, F7).
- **`LE56`, every step through the library delivered as checked data** (designed, unminted;
  question 5 open at `records/author-calls.md:788`): **both steps stop until it lands.**
  Either answer to `:788` serves: `nb-bslice-in` is single-assignment as written, so B8 holds
  under (a), and under (b) it stays on slots with the rest of the library. Its B1 must read
  owed note (1)'s constructors.
- **`E346` step 5** (after `LE56`): **step 2 stops until it lands.** It hands `bx-offender`
  B5's labels, which U1 reads.
- **The lock.** The promotion lock on `bin/chirality-bin`, taken and released as
  `E176 SPEC:221-227` states it, before and after steps 1 and 2.
- **A worktree of HEAD**, outside the shared tree; no other session's hunk staged.
- **Every cited line re-taken** by name beside the table at the head of this file:
  `nb-bslice`, `nb-copy`, `native-lib`, `emit-elf-m`, `ti-callee`, `ck-app`, F7,
  `tck-fn-acc`, `settle`, `bx-offender`, `ghost-offender`, `LE56`'s library signature list.
  A moved line is re-pinned, never re-decided.
- **`nb-bslice`'s trap arms** admitted by B5 at the base (§2).
- **The phase.** Phase 168, re-grepped as `Phase 168`, `phase 168` and `run_phase 168`
  across `tools/test/run-tests.sh`, `docs/elements/specs/`, `docs/arcs/parts/` and
  `.planning/`. At HEAD 161 to 167 are claimed (`E210`, `E361`, `E365` and `E367` share 161, `E211` 162,
  `E362` 163, `E363` 164, `E364` 165, `E366` 166, `E368` 167); if 168 is taken, the next free,
  stated in step 1's commit.
- **The names** `nb-bslice-in`, `entry-judge`, `entry-offender`, `slice-entry` and the
  gate's file names grepped free under `lib/`, `prog/` and `tools/` (free at HEAD).
- **One heavy slice measured:** one build of `prog/e369-slice-entry-subject.chiral` under
  `contain.sh`, its time and peak recorded. Phase 168 builds it once per mutant lib; if the
  cost puts the phase over the suite's budget, the mutant tier runs in the expensive tier
  under `records/author-calls.md:549`, every mutant still run.
- **Baselines taken:** `tools/test/run-tests.sh`'s summary line; Phases 25, 58, 61, 115, 143
  and 164 at their pins; the self-compile's time and a slice loop's time.

### Step 1: the two blocks and R1's split

- **Target:**
  - `bytes.chiral`, in `LE56`'s block form: a block `nb-bslice-in` at the seats of §1, its
    body `zero := 0`, `m := j - i`, `c := i-bnew m`, `r := nb-copy (c, b, zero, i, m)`,
    return `r`; `nb-bslice`'s copy arm replaced by `d := nb-bslice-in (s, i, j, len)` and
    `t-ret d`, `len` the register `E176`'s end test read; `nb-bslice-in` added to
    `native-lib` beside `nb-bslice`; one comment line naming the split beside `:134-146`'s
    warning. Register numbers and `nregs` are the implementer's. The arm head of the call
    arm keeps `E176`'s trailing comment `; in range: the copy`, and every compare line its
    own, as `E176` and `LE56` leave them, so each Phase 115 needle still matches once in
    its file (`E176 SPEC:343-347`).
  - The gate: `tools/test/slice-entry.sh` behind `prog/gate-slice-entry.chiral`, the subject
    `prog/e369-slice-entry-subject.chiral`, fixtures under `tools/test/samples/e369/`, and
    `run_phase 168 "a proved slice call enters a check-free entry (E369)" slice-entry.sh`
    after the last `run_phase` line present when it lands.
- **The subject**, on `prog/e176-bounds-subject.chiral`'s shape, built with `$CC` over a
  `lib/`: reads one command on stdin. `admit` prints B5's verdict on `nb-bslice` and
  `nb-bslice-in`; `check <row>` builds a hand-built typed `TFn` and prints `ck-fn`'s verdict
  under a `CEnv` holding the library signature list; `settle <row>` runs S over a hand-built
  pool, prints the settled pool's calls with their argument registers and the census lines, runs `ck-fn` and writes the ELF
  from `emit-elf-m`; `image <row>` hands a hand-built `NFn` list to `emit-elf-m` and prints
  its verdict. Each ELF links the `lib/` it was built over, so a mutant of `bytes.chiral`,
  `check.chiral`, `settle.chiral` or `entry-judge.chiral` runs without a compiler build. Step 1
  registers `admit` and `check`; step 2 the other two.
- **Gate rows:** A1, K1, R1 to R4. **Mutants:** MB1 to MB4, MK1 to MK3 (§4).
- **Build:** the cycle; `C1` lacks the split in its own image, so `C1 != C2`, and `C2 == C3`
  is the fixpoint, the first compile whose own `nb-bslice` calls `nb-bslice-in`. Report the
  three sizes.
- **Re-pins in this commit:** Phase 58's corpus re-recorded; Phase 61's `Q` re-pinned in
  place with a dated note; Phase 115's rows green unchanged (every in-range slice returns
  today's bytes and every out-of-range one exits 70 with `E176`'s line). Phase 115's
  mutant red sets are re-read: its MI (the start test `0 < 0`), MJ (the end test `0 < 0`)
  and MT (the end test's arm tags exchanged) each leave `nb-bslice`'s call into
  `nb-bslice-in` without a fact a seat needs, so B5 now refuses the routine (MB3's, MB1's
  and an inverted end fact); where B5 runs on the build of `E176`'s subject over the
  mutant `lib/`, each set grows past its prediction (`E176 SPEC:475-480`). Each moved set
  is re-pinned in Phase 115's table in this commit and listed; MB, MOB and MO keep their
  sets, since each leaves every seat met.
- **Size:** about 20 lines in `bytes.chiral`; the subject's `admit` and `check` and the
  first rows about 150.

### Step 1b: Phase 25's base revision names step 1's commit

- **Target and change:** `tools/test/apply-word.sh`'s `E185_BASE_REV` default and the dated
  note, as `E176 SPEC` step 2. **Build:** none. Phase 25 green. **Size:** S.

### Step 2: the walk's three rules, S.3p, S.6, U1 and the census (one commit)

One commit: S.6 with no U1 writes a label any unchecked function could also reach, and S.6
with no F2s, M1 and J1 proves almost nothing (design `:506-509`).

- **Target:**
  - `check.chiral`, each name `tck-`-prefixed: F2s at a typed `i-prim d "str-len"` over a
    `tt-str` source, beside F2's `"blen"`; M1 in F7 after substitution (§2); J1 in `ck-app`
    at a callee named `nb-bslice-in`, argument 0 and result 0 (§2); the `CEnv`'s second
    list, the library blocks' signatures, read by the `i-call` arm after the pool's;
    `tck-fn-acc`'s slice record (§2).
  - `settle.chiral`: S's table split into the pool's list, which S writes, and the library
    list, which it reads (S.3p); a call in the pool failing a seat of `nb-bslice-in`
    rewritten to `nb-bslice` with its fourth argument dropped, and recorded; S.6 after step
    5 over each function `N8` checks, by the slice record, with §2's candidate order and
    spelling; the census record: per function the calls rewritten and each call kept with
    its first failing bound (`start`, `order`, `end`, `no tie`), `subject` where seat 0
    fails first (reached only with J1 absent, the MJ mutant, since every live subject is
    `tt-bytes`, a J1 `tt-str` or a `tt-word` that F2 never ties), or `unchecked` for a T9
    function.
  - `N8`'s call site: the library list in the `CEnv` its `ck-fn` reads.
  - `lib/lowering/tal/entry-judge.chiral`: `entry-offender (List TIFn) (List Str) (Maybe Str)`
    over the image, refusing a `ti-calln` naming a listed label and a `ti-call` naming one from
    a function outside the admitted list, the message naming the function;
    `compile-emit.chiral`'s `emit-elf-m` calls it after `ghost-offender`, refusing with
    `"E369 check-free entry REFUSED emit: "`.
  - `prog/settle-census.chiral`: S.6's section, printed for the corpus and the self-compile,
    joined per def to `census.tsv` (§2).
  - The subject's `settle` and `image` commands and step 2's rows.
- **Gate rows:** P1 to P6, D1 to D12, R5, PN1, U1 to U3, U3u, X1, X2, I2, C1, T1.
  **Mutants:** MF, MIN, MM1 to MM3, MM3k, MF5r, MJ, MJ2, MS1, MS1c, MS2 to MS7, MU1, MU2
  (§4).
- **Build:** the cycle; S.6 rewrites the compiler's own proved calls, so `C1 != C2` and
  `C2 == C3`. Report the three sizes and the self-compile's rewritten and kept counts.
- **Re-pins in this commit:** Phase 58's rows whose ELF holds a rewritten call, and every
  row whose blob holds a touched file, each listed; Phase 61's `Q` where it moves; Phase
  164's self-compile lines, each listed. Phase 115 under S.6: its S and C fixtures are
  built by the compiler under test, and a slice there that S.6 rewrites no longer reaches
  `nb-bslice`, so `MBC`'s red set (`E176 SPEC:484`) would shrink; step 2 reads S.6's
  census over those fixtures and re-pins any moved set in this commit, listed.
- **Size:** about 185 lines of compiler code: S.6 with its candidate order 70, S.3p's split
  and demotion 20, F2s, M1 and J1 30, the library list in the two environments 10, the slice
  record 25, U1 30; the census section about 50 outside the compiler; fixtures and rows
  about 270. Of these, F2s, M1, J1, U1 and the library list, about 70 lines, join the
  trusted checker; S.6, S.3p, the slice record and the census stay outside it, since a wrong
  rewrite fails a seat at `ck-fn` and a call U1 or `ck-fn` did not see never reaches bytes.

### Step 2b: Phase 25's base revision names step 2's commit

- As step 1b, naming step 2's commit.

## 4. Conformance gate

- **Baseline:** Phase 168 does not exist. Nothing was measured by this run; step 0 takes the
  suite's summary line and Phases 25, 58, 61, 115, 143 and 164 at their pins, and every
  phase green there stays green.
- **Expected:** Phase 168 green with each landed step's rows and every mutant killed;
  Phases 115, 143 and 164 green; Phases 25, 58 and 61 green on the re-pins each step names.
- **Named phase:** Phase 168, "a proved slice call enters a check-free entry (E369)",
  `tools/test/slice-entry.sh`, judge `prog/gate-slice-entry.chiral` built with the promoted
  binary through `tools/test/judge.sh`, subject `prog/e369-slice-entry-subject.chiral`,
  fixtures `tools/test/samples/e369/`. Every judgment native; the front end builds and
  judges nothing.

**Step 1 rows** (the subject, over the promoted `lib/` or a mutant's scratch copy).

| row | input | expected | mutant |
|---|---|---|---|
| A1 | `admit` | B5 admits `nb-bslice-in` and `nb-bslice` | MB1 `nb-bslice`'s end compare removed: refused at seat `j`; MB2 its order compare removed: refused at seat `i`'s `(s-le, 2)`; MB3 its start compare removed: refused at seat `i`'s floor; MB4 `nb-bslice` passing `j` as `n`: substituting `n` makes `j`'s own seat `(s-le, j)`, so at step 1 refused at seat `j`, and from step 2, where M1 meets that atom by identity, refused at `tt-len 0` |
| K1 | `E176`'s Phase 115 rows N, T, S and C, unchanged | green: in range, today's bytes; out of range, exit 70 and `E176`'s line | (Phase 115's own, their red sets re-read at step 1, §3) |
| R1 | `check`: a call to `nb-bslice-in` with `i` holding no floor, every other seat met | refused, F7 at `i` | MK1 `nb-bslice-in`'s `i` seat without its floor `[0, +inf)`: accepted |
| R2 | `check`: `j` holding `(s-le, m)` with `m` unrelated to `n`, every other seat met | refused, F7 at `j` | MK2 `j`'s seat without `(s-le, 3)`: accepted |
| R3 | `check`: `n` tied to another cell's length, `j` holding `(s-le, n)` | refused, `tt-len 0` | MK3 `n`'s seat `tt-i64` in place of `tt-len 0`: accepted |
| R4 | `check`: a `tt-word` subject with `n` from `i-blen` of it, `j` holding `(s-le, n)` | refused, `tt-len 0` (F2 makes no tie from `tt-word`) | MK3: accepted |

Each MK mutant weakens a seat of `nb-bslice-in` alone: the body never reads its seats and
`nb-bslice`'s call meets a weaker seat, so A1 still admits both blocks and the R row is the
one that moves. Each R row's other seats are met, so its refusal names the one seat the
row is about.

**Step 2 rows.** The subject's `settle` rows are hand-built typed pools in the shape the
lowering writes (an `i-prim` of `str-sub` or `bslice` under `tt-case` guards in tail position)
and carry the mutants; P1f to P6f and D1f to D12f are the same patterns as source fixtures
compiled by the promoted compiler, end to end, carrying none. Every row but D7 sits in a
function `N8` checks, so a kept call names its bound and never `unchecked`; every tied
register a row names is used by a guard or the call, so no fold before S drops it. A
demoted row with a run exits 70 only if the slice runs at the stated values, so D2 to D4
and D11 are P1 with one guard removed or replaced, and the run's values pass every guard
the row keeps: each guard of P1 is shown load-bearing by the row that drops it.

| row | input | expected | mutant |
|---|---|---|---|
| P1 | `bslice b i j` under `(<=i 0 i)`, `(<=i i j)`, `(<=i j n)`, `n` let-bound to `(blen b)` | rewritten; `ck-fn` admits; the run prints today's slice | MS3 S.6 skipped: kept, the census reads `rewritten 0` |
| P2 | P1 with `str-sub` and `(str-len s)` | rewritten (F2s, J1) | MF F2s dropped: kept, `no tie`; MJ J1 dropped: kept, `subject` (seat 0 fails before the others) |
| P3 | `(str-sub l k n)`, `n` let-bound to `(str-len l)`, under `(<=i 0 k)` and `(<i k n)` | rewritten (`E346`'s install, M1 at `j = n`) | MM1 M1 dropped: kept, `end`; MIN: kept, `order` |
| P4 | P1 with the strict end guard `(<i j n)` | rewritten (`E346`'s install) | MIN `E346`'s install of `(s-le, r)` beside `(s-lt, r)` at F5 dropped, in the scratch `check.chiral`: kept, `end` (M1 does not reach P4, so MM1 leaves it rewritten) |
| P5 | `bslice b i n` under `(<=i 0 i)`, `(<=i i n)`, `n` tied: `j = len`, `j` the tied register | rewritten (M1) | MM1: kept, `end` |
| P6 | `bslice b k k` under `(<=i 0 k)`, `(<=i k n)`: `i = j`, one register | rewritten (M1) | MM1: kept, `order` |
| D1 | `bslice b i n`, `n` let-bound to `(blen b)`, no guard | kept, `start` (the candidate `j = n` is tied; `i` holds no floor) | MS2: rewritten, `ck-fn` refuses at `i`, the compile fails closed |
| D2 | P1 without `(<=i 0 i)`; `i = -1` at run time | kept, `start`; the run exits 70, `bounds: nb-bslice start` | MS2 S.6 rewriting a call whose record names a failing bound: `ck-fn` refuses, the compile fails closed; MK1: rewritten, the run exits 0 past the start |
| D3 | P1 without `(<=i i j)`; `i = j + 1` at run time | kept, `order`; exits 70 on `order` | MS2: as D2 |
| D4 | P1 without `(<=i j n)`; `j = n + 1` at run time | kept, `end`; exits 70 on `end` | MM2 M1 meeting any argument at an `(s-le, k)` atom: rewritten, `ck-fn` sharing the mutant admits, the run no longer exits 70 |
| D5 | P1 with `n` let-bound to `(blen c)` of another cell `c`, no register tied to `len(b)` | kept, `no tie` | MS7 S.6 taking a register tied to any cell's length as `r`: rewritten with `n`, `ck-fn` refuses at `tt-len 0`, the compile fails closed |
| D6 | a slice of a `pack-u32` result | kept, `no tie` (`LE77`) | (none: it pins the limit `LE77` lifts) |
| D7 | P1's pattern in a function `N8` leaves unchecked | kept, `unchecked` | MS5 S.6 over T9 functions: rewritten, U1 refuses the image |
| D8 | a callee slicing at its carried seats, one caller unproven beside a proven one | S weakens the callee's seat; the slice kept, its bound named | MS6 S.3p pinning every declared seat, carried ones included: the callee's seat stays, the unproven caller's call fails it at `ck-fn`, the compile fails closed |
| D9 | D9a: `(str-sub l k (str-len l))` under `(<=i 0 k)`, `(<i k n)`, `n` a second `(str-len l)` let-bound before the guards, so its register is below the inner application's `m`. D9b: `bslice b i m` under `(<=i 0 i)`, `(<=i i m)`, `(<=i m n)`, `n` and then `m` let-bound to `(blen b)` before the guards, so `n`'s register is below `m`'s | D9a: kept, `order` under either candidate (seat `i`'s `(s-le, 2)` substitutes to `m` and `k` holds only `(s-le, n)`; two ties, no rule equates them, §2). D9b: rewritten, `ck-fn` admits, the settled call passing `m` at seat `n` (`j` is tied and tried first; seat `j`'s `(s-le, m)` met by M1) | MS4 candidates in ascending order: D9b rewritten passing `n` (seat `j`'s `(s-le, n)` met by `m`'s fact from `(<=i m n)`), `ck-fn` admits; D9a unmoved, kept `order`, since no candidate order changes a kept call's bound (§2) |
| D10 | P1's guards in a non-tail `case` (outlined) | kept, the bound named (§2) | (none: it pins §2's limit, which `LE76` lifts once built; the ⚑ at the foot of this file) |
| D11 | a reverse fact at the end seat (FD-234, `records/findings.md:6704`): `bslice b i j` under `(<=i 0 i)`, `(<=i i j)` and `(<=i n j)`, so `j` holds `(s-ge, n)` and no fact `j <= n`; `j = n + 2` at run time | kept, `end`; the run exits 70, `bounds: nb-bslice end` | F5 puts the true branch's facts on both operands (`LE64.md:427`), so `j` holds `(s-ge, n)` and `n` holds `(s-le, j)`, and each half of the confusion is its own mutant. MM3 M1 meeting `(s-le, k)` where the argument holds the reverse `(s-ge, k)`; MM3k M1 meeting it where `k` holds `(s-le, r)` of the argument `r`. Under each: rewritten, `ck-fn` sharing the mutant admits, the run no longer exits 70. MM2 also moves this row; MM3 and MM3k leave D4, whose `j` holds no fact naming `n` |
| D12 | Go issue #34802's shape (FD-234, `:6702`; `GOPOSETFIX:32`, `GOI34802C:317`): a one-byte subject `b`, `n` let-bound to `(blen b)`, a self-recursive index `i` starting at `-1` and stepping to `0`, each step `bslice b i n` under `(<=i i 0)` and `(<=i i n)`, so `i` holds a non-strict ceiling at 0 and no floor | kept, `start`, never rewritten to `nb-bslice-in`; the first step's run exits 70, `bounds: nb-bslice start` | MF5r F5 giving the `true` branch of `(<=i i 0)` the reverse fact `0 <= i`, #34802's clause (`GOPOSETFIX:48-49`): rewritten, `ck-fn` sharing the mutant admits, the run returns two bytes read from offset `-1` and exits 0 |
| R5 | `check`: a direct `i-call` of `nb-bslice` (any label but `nb-bslice-in`) passing a `tt-str` subject at its `tt-bytes` seat | refused, `tal-sub?` at `tt-bytes` (J's one-cell reading is the connector's join, `LE56.md:427-429`, never `ck-fn`'s meet) | MJ2 J1 keyed on every label: accepted |
| PN1 | `settle` over a hand-built pool holding `i-call` of `nb-bslice-in` on a `tt-bytes` subject with `i` unproved, `-1` at run time (a `tt-str` subject would demote to a call R5 refuses, failing closed, reachable only from a hand-built pool) | S keeps the seat, rewrites the call to `nb-bslice`; `ck-fn` admits; the run exits 70 on `start` | MS1 the library entry in S's written list: S weakens the seat, `ck-fn` reading the admitted block refuses, the compile fails closed; MS1c the same with `ck-fn` reading S's list: the pool compiles and the run exits 0 past the start |
| U1 | `image`: a hand-built `NFn` outside the admitted list calling `nb-bslice-in` | refused, U1, naming it | MU1 U1 admitting every function: emitted |
| U2 | `image`: the same function inside the admitted list | emitted | (U1's) |
| U3 | `image`: a `ti-calln` with two destinations naming `nb-bslice-in` from an admitted function, over the live `lib/` | refused, `E263 result arity REFUSED emit`, before U1 (§2) | (none: construction, `E263`'s rules 2 and 4) |
| U3u | U3's image over a scratch `lib/` whose `emit-elf-m` omits the `arity-offender` call | refused, U1, naming the function | MU2 U1 skipping `ti-calln`, over the same scratch `lib/`: emitted |
| X1 | a program declaring `(extern nb-bslice-in (-> Bytes I64 I64 I64 Bytes))` and calling it | refused before emit, "prim not in native subset" | (none: construction, `erase.chiral:280-282`) |
| X2 | a program defining a def named `nb-bslice-in` | refused, duplicate label | (none: construction, `compile-emit.chiral:463-465`) |
| I2 | every corpus ELF | byte-identical to step 1's except the rows holding a rewritten call, each listed with its count | (the rows above move it) |
| C1 | S.6's census for the corpus and the self-compile, joined per def to `census.tsv` | pinned in `tools/test/samples/e369/census.tsv`; unjoined defs listed | (the rows above move it) |
| T1 | the self-compile and a slice loop of P1's pattern, timed against step 0 | printed, no bar (unrun here) | (none) |

- **Mutant:** every row names one except K1 (Phase 115's own), U2, U3, X1, X2, D6, D10,
  I2, C1 and T1, which pin a construction, a limit or a measure; each named mutant runs on
  the subject over a scratch `lib/` (MK1 to MK3 edit `bytes.chiral`'s seats, MIN, MF5r and
  the M and J mutants `check.chiral`, the MS mutants `settle.chiral`, MU1 and MU2
  `entry-judge.chiral`). A row whose mutant does not move it fails the phase.
- **Done when:** Phase 168 reads green with every row of the landed steps and every mutant
  killed, Phases 115, 143 and 164 stay green, Phases 25, 58 and 61 green on exactly the
  re-pins each step lists, and the compiler converges at `C2 == C3` at each step.

## 5. Residue and links

- **Deliberately unbuilt:** `bget` (`N19`, `LE68`, `diagnostics/L7`); the `:796` split of a
  kept call into upper-unproved and lower-demoted, which needs the kernel's verdict per call
  and lands with `enforcement/N18`; a constant-length result (`lowering-and-emit/LE77`);
  `nb-copy`'s accesses under `N19` (design R5, `E41`'s sum); the other caller-indexed
  routines (R6, `diagnostics/L8`, `E302`); speculation (`records/author-calls.md:656`); two
  registers tied to one length read as equal (D9a pins it).
- **Owed, from this run, for the orchestrating session:**
  - (1) A note for `LE56`'s SPEC, or a `revisit` on its design with this file as trigger:
    B1's literal set reads `refine.chiral`'s `constraint` and `SymOp` constructors and
    `index-mark.chiral`'s `Bx`, since `E346`'s seats and marks and this element's block are
    literals of them (§2). Recorded on that design as its ⚑ of 2026-11-19
    (`docs/arcs/parts/lowering-and-emit-LE56.md:777`), with the library signature home and
    B5 on the trap arms; `LE56`'s SPEC answers them.
  - (2) Homed: a guard's comparison facts carried into the block `outline` makes of a
    non-tail `case` is `lowering-and-emit/LE76`'s `tt-cmp` seat (designed, unbuilt; the ⚑
    at the foot of this file). Until it builds every guard outside tail position loses its
    facts, so its slice demotes (D10) and its access stays open; once it builds, D10 is
    re-read as a proved row.
  - (3) The design's R2 stands: no bank refracts the bounds class.
  - (4) Closed: the design's R9 is FD-234 (`records/findings.md:6692`, `e7640772`), cited at
    §2's prior art; its two asks are rows D11 and D12 with mutants MM3, MM3k and MF5r.
- **Follow-on:** `enforcement/N18` and `N22` widen what reaches S.6; `enforcement/N19` sheds
  the trap in `nb-copy` once `E41`'s sum reaches the walk; `LE77` lets the 70 constant-length
  slices prove.
- **Related:** [[arcs/lowering-and-emit-arc]] `LE51` (`E330`), `LE56`, `LE64` (`E346`),
  `LE68` (`E363`), `LE71` (`E368`), `LE72` (this element), `LE76`, `LE77`;
  [[arcs/enforcement-arc]] `N8`, `N18`, `N19`, `N22`; [[arcs/diagnostics-arc]] `L5`
  (`E176`), `L6` (`E314`), `L7`, `L8`; `E204`, `E266`, `E300`; [[records/findings]] FD-26,
  FD-40, FD-63, FD-175, FD-214, FD-228, FD-234; [[banks/text]], [[banks/attack-position]],
  [[banks/erasure]].

⚑ *2026-11-19, from `lowering-and-emit/LE76`'s design (R4): `LE76`'s `tt-cmp` seat carries a non-tail guard's comparison into the outlined block, so D10's tail-position limit lifts once it builds and D10 becomes a proved row.*

⚑ *2026-11-19, settled by revisit against `lowering-and-emit/LE78`'s R1 (`records/lowering-and-emit.md` LE-29), by reading, unrun: this SPEC said MS4 moves D9 to "kept, `end`" (`:88`, `:331`). S.6's candidate fills position 3 alone and seat `i` precedes seat `j`, so no candidate order changes a kept call's bound and MS4 moved no kept row. D9 now holds D9a, the old shape, kept `order`, and D9b, two tied lengths each meeting every seat, where MS4 changes the register the rewritten call passes; `:88`, `:119-120` and `:198` corrected. Once `E377` (`LE78`) lands after this element: D9a becomes a rewritten row, `ck-fn` admitting through `tck-rep`, its mutant `E377`'s MR1; S.6's search collapses to `j` where tied, so MS4 retires; D9b keeps its output, passing `m`, and its mutant becomes the collapsed rule's (the least tied register taken over `j`, passing `n`), for `E377`'s SPEC to name.*
