---
element: E372
slug: walks-facts-carried-across-outlined
title: **The walk's facts carried across an outlined block**
design: arcs/parts/lowering-and-emit-LE76.md
status: audited
updated: 2026-11-19
---

# E372 SPEC: **The walk's facts carried across an outlined block**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE76.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at HEAD `6bcf8e12`, 2026-11-19, by reading alone; nothing was compiled or run.
`git status --short lib/` is empty there. The design is audited PASS at `1bb13862`, minted
as `E370` at `17705226` and renumbered `E372` at `062a3487`; design lines below are that
file's own at HEAD. `tools/pack/pack.py E372` keys nothing on `E370`: the catalog row, the
ledger row and the roster cell (`docs/arcs/lowering-and-emit-arc.md:717`) all read `E372`.

**This element builds on `E363`, `E368` and `E369`, whose SPECs are `audited` and
unbuilt**, and on what they bring beneath them (`E330`, `E346` steps 1 to 3,
`enforcement/N8`). Every `lib/` line cited here is one of those builds moves; the table
names each, and step 0 re-takes every one by name at its base.

| cited here | moved by | how |
|---|---|---|
| every path under `lib/lowering/tal/`; `TalTy`, `TalSig`, `tal-ty=?`, `lower-pool` | `E330` | paths to `lib/lowering/lower/`; renamed `LowerTy`, `LowerSig`, `lower-ty=?`, `lowering-pool`, and `E346`'s `tal-sub?` read as `lower-sub?` (`E330 SPEC:44-48`, `:240-243`, `:418-421`). Line counts kept (`:308`) |
| `ssa.chiral:22-23` `TalTy`, `:41` `TalTerm` | `E346` steps 1 and 2, `E363` step 1, `E368` step 1, `E345` step 2 if built, `E319` if built, `LE56` beneath `E369` step 2 if built | `tt-rng`, `tt-len`; `tt-ghost`, `tt-ix`, `i-ghost`, `i-gcopy`; `tt-ro`; `i-cast`; `tt-lin` on `TalTy`, `t-jump`, `t-cont` on `TalTerm` (`E319 SPEC:67`); `tt-addr`, `tt-raw` and `LE56`'s instructions (`E369 SPEC`, its `ssa.chiral` row) |
| `check.chiral:62-89` `tal-ty=?`, `:256-259` `ck-instr`'s `i-call` arm, `:308-327` `ck-term`, `:342-350` `seed-params`, `ck-fn` | `E346` steps 1 to 3, `E363` steps 1 and 2, `E368` step 1, `E369` step 2 with `LE56` beneath it, `E319` if built | the walk state, comparison records, `tal-sub?`, `tck-sig-wf`, the tie tables, `tck-fn-acc`, `tck-elem-meet`, the `CEnv`'s library list, B5's call site; `tal-ty=?`'s `tt-lin` arm, `ck-term`'s `t-jump` arm and Δ threaded through the walk (`E319 SPEC:76`, `:78`, `:168`) |
| `erase.chiral:298-303` `i-const` arm, `:502-506` `erase-fn-code` | `E346` step 2, `E363` step 1, `E368` step 1, `E345` step 2 if built, `E319` if built | `tt-rng`, `tt-len`, `tt-ro` arms; ghost drops, the kept `nparams`; `tt-lin` (`E319 SPEC:74`) |
| `upper/lower.chiral:124` `St`, `:203-212` `last-reg`, `drop-last-env`, `seed-env`, `:288-316` `expr` (the `lc-let` arm `:309-313`), `:357-365` `expr-case`, `:367-377` `outline`, `:378-389` `build-outline`, `:390-402` `tail` (`lc-let` `:394-398`), `:403-415` `tail-case` | `E363` steps 1 and 3, `E368` step 2, `E320` step 1, `E371` step 1, `E319` if built | `LCore`'s ghost arms above `:124`; `St`'s ghost fields; `tt-base`; T7 in `outline` and `build-outline`; `lc-elem` and T7'; `St`'s `open` and `cont`, the jump mode beside `outline` (`E320 SPEC:58-61`); `tail-default` gaining `dn`, `ctors` and `arms`, so `build-outline`'s call at `:384` and `tail-case`'s at `:411` change, and about 30 lines of `lcov-` helpers (`E371 SPEC:63`, `:176`, SPEC `draft`); the `TalTy` cases at `:184-185`, `:364`, `:407` reading `tt-lin` (`E319 SPEC:168-170`) |
| `upper/optimize.chiral:128-142` `fold`'s `tt-case` and `dispatch`, `:258-267` `specialize-raw` | `E363` step 1, `E319` if built | the ghost arms in `fold-instr` above `:128`; `specialize-raw`'s kept range; `fold-block`'s and `uses-block`'s two terminator arms (`E319 SPEC:71-72`) |
| `compile-back.chiral:229-237`, `:250-254` `opt-tfns`, `:259-275` `lower-pool` | `E363` steps 1 and 3, `E368` step 2, `E320` step 1, `E319` if built | the `NTalTy`, `NCore` arms above (`:26-51`); `settle` at the `nil` arm; `nc-elem`; `compile-fn`'s switch at `:267`; `bterm-calls`' two arms above (`:208-218`, `E319 SPEC:70`) |
| `label.chiral:1-4`, `:8-9`, `:18` | `E319` if built | `lbl-cont` added (`E319 SPEC:87`, `:172`), its place the build's |
| `upper/seal-erase.chiral:92-96`, `:116` | `E368` step 2 | `sle-exit-a` and the `seal-arr` arm calling it |
| `lib/lowering/settle.chiral`, `prog/settle-census.chiral`, `tck-fn-acc` | `E363` steps 2 to 4 create them; `E368` step 2 and `E369` step 2 extend them | cited by SPEC section and name; none exists at HEAD |

Unmoved by every prerequisite: `tools/test/samples/e259/`.

## 1. Deliverable

- **After this runs:** `E363`'s settle step, after T8 and before its first round, walks
  each top-level `TFn` and, at the one `i-call` to each outlined `#(case:k:name)` block,
  writes the block's parameters from the facts the walk holds about each argument
  (interval, capacity, element, length, and the scrutinee's comparison as the new `tt-cmp`
  seat), re-keyed to the block's positions; walks the block under them, its own blocks
  first; writes its result as what every return holds; and continues the parent from that
  result. `ck-fn` meets every written seat at the call and at the returns, seeds a
  `tt-cmp` parameter as F5's comparison record, and S's rounds weaken what fails.
  `E363`'s T7 type half and `E368`'s T7' are removed; T7's ghost half stays. The census
  names each block's written, weakened and unprojectable seats and each uncalled block.
  Phase 170 holds every row and runs every mutant. `E368`'s D6 and `E369`'s D10 move into
  it as proved rows. This element's own forms erase, so no byte moves from them; where
  `E369` has landed, S.6 rewrites the slice calls the carried facts now prove, and those
  images move (§2).
- **Chosen shape:** Shape S with the comparison seat (design §5, `:235-241`), specified at
  §5a (`:243-271`), Q1 to Q6 and K1 to K8, dispositioned at decisions 1 to 7
  (`:277-283`). This file sequences it and states what the live files force on it.
- **Non-goals:** K7 at an `E320` continuation entry (decision 5, `:281`; `E320`'s own step 4
  since its revisit, `records/emitted-speed-arc.md` ES-23); a refined Boolean result (decision 7, `:283`); a fact keyed to a temporary the call
  does not pass (decision 4, `:280`); the trap (`enforcement/N19`); `ck-fn`'s shipping
  call site (`enforcement/N8`, beneath `E363`); `E363`'s R3 verdict, which stays
  `E363`'s (§4 says how this gate exposes it).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `lower.chiral:357-377` `expr-case`, `outline` | every non-tail data case outlines; the call passes the env's registers then the scrutinee; the block's params are the env's types then the scrutinee's (`:265`, design §2) | as assumed: `(l-snoc I64 (map-fst env) src)` at `:375`, `(l-snoc TalTy (map-snd env) sty)` at `:370`, `sty` from `case-sty` (`:183-191`, recovering through `ctor-data` at `:177-182`), so a comparison's scrutinee seat is `(tt-data "Bool" nil)` | agrees |
| `lower.chiral:378-389` `build-outline`, `:212` `seed-env` | a block position read as its entry register (K3) | `seed-env` numbers the params from 0 under a fresh `(st 0 ...)`, so position `k` is register `k`; the body's env is `(drop-last-env senv)` and the case reads `(last-reg senv)` | agrees |
| `lower.chiral:290`, `:309-313`, `:394-398`, `:361`, `:375` | one register at several positions (K2's every-position clause) | `lc-var` answers the entry's own register and a `let` of a variable pushes it again; a case on a variable passes it again as `src` | agrees |
| `lower.chiral:310`, `:395`; `:370`, `:379` | R3: an erased `let`'s placeholder is a `tt-i64` register defined 0 (`:373-387`) | `outline` hands the block each env entry's type alone (`(map-snd env)`, `:370`) and `seed-env` draws fresh registers for them, so inside a block the placeholder is an ordinary parameter at whatever type its env entry held, and the `i-const 0` that defined it stays in the parent; F1 gives the parent's placeholder `[0, 0]`, so K writes `tt-rng [0, 0]` at its position whether or not `E363` keeps the alias | constrains the gate: a fix `E363`'s build makes by marking the placeholder anywhere but its env type (a set in `St`, the defining `i-const`) holds in the parent and misses the block, whose lowering sees a plain `tt-i64` parameter; a fix that changes the placeholder's env type reaches the block through `:370`. Rows R3p and R3b (§4) run the probe on both sides; owed note (1), §5 |
| `label.chiral:1-4`, `:8-9`, `:18`; `compile-back.chiral:250-254`, `:275`; `optimize.chiral:128-142`, `:258-267`; `compile-back.chiral:229-237` | K1: one `i-call` per block on the shipping path; zero reachable through `fold`'s `dispatch`; two only through `specialize`'s clone, off the shipping path | as assumed: `lbl-kind?` tests the `#(case:` prefix; `fold` runs on every `TFn` (`opt-tfns`) and `dispatch` drops branches under a known constructor; `optimize` and `specialize` are off the shipping path (`:229-237`) | agrees |
| `E363`'s `tck-fn-acc` (`E363 SPEC:218-220`); `E369`'s slice record (`E369 SPEC:87`) | K walks "with `tck-fn-acc`'s rules and a hook at every `i-call` to an outlined block" and at each `t-ret` (`:265-266`) | `tck-fn-acc` reports per access and per seat; it holds no record of the state at a call or a return, and the walk is `check.chiral`'s; `E369` met the same need with an untrusted per-site record | constrains: the hook is two records `tck-fn-acc` gains, as `E369`'s slice record is: per `i-call` to a `lbl-kind? "case"` label, for each argument position the held interval and symbolic facts, the capacity, element and length ties naming the register, F5's record naming it as `c`, and any ghost aliased to it; per `t-ret`, the same for each returned register. Both are untrusted: `ck-fn` re-checks every seat K writes |
| K4 (`:267`): the parent continues from the block's candidate result | the state at one call can depend on an earlier block's result in the same parent | one `tck-fn-acc` run walks a whole function under one signature table | constrains: K takes a parent's outlined calls one at a time in walk order. It walks the parent, writes the first block whose call the walk reaches and whose seats K has not written, finishes that block (K3, its own blocks first), puts the block's result in S's table, and walks the parent again; it stops when no unwritten block is reached. The state at a call reads only instructions before it and results already written, so each write is final within K. Each walk writes at most one block, so a function calling `c` blocks is walked `c + 1` times and K ends after `B + F` walks, `B` the blocks written and `F` the functions walked, blocks included (K5). Mutant MK6 reads every call from one walk |
| `check.chiral:308-327`; `E346 SPEC:81`, `:216` | Q3: a `tt-cmp` parameter seeds F5's record `p := (op, a', b')`, `a'` the entry register of position `k` "or a constant register pinned `[v, v]`" (`:254`) | F5's record names three registers, and F5 installs `c-atom` where an operand register holds `[k, k]`; a block's entry has no instruction, so no register holds `cr-const v` | constrains: F5's record operand gains a constant form, read by F5 as `c-atom` at `v` and by F8 as naming no register; Q3 seeds `cr-const v` as that form, and F7q (Q4) meets `cr-const v` against a record operand that is the constant `v` or a register pinned `[v, v]` |
| Q2 (`:253`): each `cr-pos k` "at a parameter of base `tt-i64` (or `tt-rng`)" | the guard rows' operands are `tt-i64` or `tt-rng` | `E369`'s guard compares an index with `n` let-bound to `(blen b)` (`E369 SPEC:317`, D10 at `:332`); K writes `n`'s position as `tt-len` (F2's tie lifted), and `tal-sub?` meets `tt-len` to `tt-i64` (`E346 SPEC:205-207`) | constrains: Q2's base test reads the seat at position `k` as one of `tt-i64`, `tt-rng` and `tt-len`, each of which `tal-sub?` meets to `tt-i64`; `tt-ghost`, `tt-word`, `tt-cmp` and every other seat fail it (G1 refuses a ghost as a comparison operand). The test is spelled in `check.chiral`, `tck-`-prefixed: `E363`'s `tt-base` has no `tt-len` arm (`E363 SPEC:69`, `E368 SPEC:83`) and lives in the lowering, which `check.chiral` does not import (`:36-43` imports `prelude` and `ssa`). The same test carries Q2's range and own-position clauses: an out-of-range `k` names no seat, and a `tt-cmp` position's own seat is `tt-cmp`. Read as the literal `tt-i64` or `tt-rng`, Q2 refuses every block K writes for D10; mutant MQ2c |
| `check.chiral:68-77` `tal-ty=?`; `E346`'s `tal-sub?`; `E368 SPEC:87` | Q2: `tal-ty=?` false for `tt-cmp`; `tal-sub?` meets `tt-cmp` to the Boolean base and never the reverse | `tal-ty=?` cases its left side exhaustively and answers true for any right side under `(tt-word)`, so a `tt-cmp` seat reached by a `tt-word` argument through `tal-ty=?` would pass | constrains: F7q decides every `tt-cmp` seat in `ck-app` ahead of `tal-sub?`, as `tck-elem-meet` runs ahead of it, so no `tt-cmp` seat reaches `tal-ty=?`; `tal-ty=?` gains a `tt-cmp` left arm answering false; the Boolean base is `(tt-data "Bool" nil)`, the one data F5 fires on (`E346 SPEC:81`) |
| `E363`'s S weakening (`E363 SPEC:248-254`) | the rounds weaken what fails (K5) | S drops failed `tt-rng` atoms and weakens a failed `tt-ix` to `tt-word`; no arm weakens a `tt-len` seat, since `E346`'s seats are declared and never S's candidates, and none knows `tt-cmp` | constrains: S gains two weakening arms, a failed `tt-len` to `tt-i64` and a failed `tt-cmp` to `(tt-data "Bool" nil)`, and `tt-base` the same `tt-cmp` arm; rows WK1 and WK2 |
| `E363`'s pre-round order in S (`E363 SPEC:248-254`); K8 (`:271`) | K before `E368`'s read-only inference and before round 1; T9 after K | S bases T8's set (entry, values, dispatcher arms) and T9's set before round 1; the design fixes K against T9 and the inference, and leaves T8 unplaced | constrains: T8, then K, then `E368`'s read-only inference, then T9. A block is never in T8's set: its one use is an `i-call`, and its label's kind is `case` (`label.chiral:18`), never the dispatcher or probe kind T8 names (`:15-16`), a block of a dispatcher included, since a kind is read from the label's prefix (`:8-9`). K after T8 reads a parent at the seats T8 leaves it, so no candidate rests on a parameter T8 bases. T9 after K is soundness, not speed: T9 bases each seat a function `N8` leaves unchecked passes, so a block whose parent is unchecked keeps its base seats; with K after T9, K would write seats at that block that no checked call meets. The inference reads T9's set, never its basing, so it may run between them, and after K, so the `tt-ro` it wraps stands on the seats K wrote. A candidate resting on a seat T9 or a round weakens later (a checked parent passed by an unchecked function, a parent's own seat its callers fail) is weakened by the rounds as every candidate is; the order changes how many rounds run, never the settled seats (K5) |
| K2's element seat (`:265`); `E368 SPEC:77`; `E363 SPEC:74` | an element tie written "in the carrier's element position" | a carrier's lowered type spells its arguments as the kind map lowers them, `Buf` `(s A n)`, `Arr` `(A n)`, the element at `Buf`'s argument 1 and `Arr`'s 0, the `I64` index at `E363`'s T4 positions; an env entry's base type keeps that list (`tt-base` maps inside it) | constrains: K writes an element or capacity seat into the lowered argument list at those positions, through the five-carrier table `E363`'s A4 and `E368`'s T10 read; a carrier whose base type holds no argument list takes neither, and the census names it `no carrier shape` |
| `erase.chiral:298-303`, `:502-506` | Q6: `i-const` answers `xi-err` for `tt-cmp`; the kept count counts it | `i-const`'s case is exhaustive over `TalTy`; `E363`'s count skips `tt-ghost` alone | agrees: one `i-const` arm; mutant MQ9 is the count skipping `tt-cmp` |
| `ssa.chiral:22-23`; `E368 SPEC:161-164` | every exhaustive `TalTy` case gains a `tt-cmp` arm | at HEAD only `tal-ty=?` and `erase`'s `i-const` are exhaustive; `E346`, `E363` and `E368` add `tal-sub?`, `tck-sig-wf`, `tt-base` and `tck-elem-meet` | constrains: step 1 re-takes those cases at its base; `tt-cmp` and `CRef` appended last, after `tt-ro`, whichever of `E368` and this element lands second editing the other's patterns |
| `lower.chiral:367-389`, T7 and T7' (`E363 SPEC:69`, `E368 SPEC:83`) | K6: T7's type half and T7' retire at this build; the ghost half stays (`:269`) | T7 lands in `outline` and `build-outline` with `E363` step 3; its ghost half appends the parent's ghosts after the scrutinee and passes them at the call, which K's re-key of a parent ghost needs | agrees: step 2 removes the carried type T7 and T7' write per env entry, leaving every non-ghost block seat as the lowering's base type, and keeps the ghost seats and arguments. `E320` step 1 edits the same two functions; whichever lands second re-takes the other's lines. No needle quotes either (grep of `tools/test/`, 2026-11-19) |
| `E369`'s S.6 (`E369 SPEC:50-62`); `E363`'s and `E368`'s "no emitted byte moves" | "No emitted byte moves" (design `:49-50`) | K writes types only, and every one erases; S.6 reads the settled walk and rewrites each proved slice call to `nb-bslice-in`, an emission change | constrains the gate and the build: where `E369` step 2 has landed, every image holding a slice call K's facts newly prove moves, and the compiler's own where its pool holds one, so step 2 converges at `C2 == C3` and re-pins Phase 58's moved rows, Phase 61's `Q` and Phase 25's base revision (step 2b), each listed. Where it has not, step 2 converges at `C1 == C2` and no image moves. `N19`, once built, moves bytes the same way |
| `prog/settle-census.chiral`; `tools/test/samples/e363/census.tsv`, `e368/census.tsv`, `e369/census.tsv` (`E368 SPEC:93`, `E369 SPEC:98`) | a census of written, weakened and unprojectable seats (the ledger row, design `:316`) | each element's census is a section of its own, pinned in its own file; K changes what S settles, so `E363`'s weakened and proved counts, `E368`'s element census and `E369`'s rewritten counts all move | constrains: K's census is a section of its own, pinned at `tools/test/samples/e372/census.tsv`; step 2 re-pins Phase 164's C1c and C2c, Phase 167's C1e and Phase 168's C1 (where built) in its commit, each moved line listed |
| `tools/test/carried-element.sh` row D6 (`E368 SPEC:276`); `tools/test/slice-entry.sh` row D10 (`E369 SPEC:332`) | D6 and D10 become proved rows at this build (R4, `:388-389`) | both rows pin a limit and carry no mutant; the mutants that convict their promotion are K's | constrains: step 2 retires D6 from Phase 167 and D10 from Phase 168 (where built), each replaced by a comment naming Phase 170's PK1, PK2 and PK3; Phase 170 holds them with mutants |
| `E320` step 3 (`E320 SPEC:22-28`) | outlining is the shipping path (K7 is `E320`'s step 4 after this element's step 2, ES-23) | once `p-cont` joins `shipping-passes`, no shipping `TFn` outlines; without it the lowering outlines as today | constrains the gate: where `E320` step 3 has landed, every Phase 170 fixture compiles at `shipping-passes` without `p-cont`, the off path, through `E280`'s `compile-all-p` as `E320`'s own rows do |
| `tools/test/mutant.sh`; `check.chiral` in the closure once `N8` lands | every row a run mutant (`:317-351`) | a compiler rebuild per mutant is one heavy job under `contain.sh`'s fixed cap | constrains: walk and K mutants run on a subject over a scratch `lib/`, `E369`'s instrument (`E369 SPEC:99`, `:194-202`); the end-to-end fixtures run under the promoted compiler, each tied to a subject twin that carries its mutants (row TW). A mutant of the lowering (MT7, and MR3 where `E363` places its refusal there) never reaches a hand-built pool, so it runs through `tools/test/mutant.sh`'s compiler rebuild on its `fix` row, `E368`'s venue for a translation mutant (`E368 SPEC:204-205`) |

- **Constraints carried into §3:** the hook as two `tck-fn-acc` records; K's walk-order
  loop with a re-walk per block; F5's constant operand; Q2's base test over `tt-i64`,
  `tt-rng` and `tt-len`, in `check.chiral`, carrying the range and own-position clauses;
  F7q ahead of `tal-sub?`, `tal-ty=?`'s false arm, the Boolean base `(tt-data "Bool" nil)`;
  S's `tt-len` and `tt-cmp` weakening arms; T8, K, read-only inference, T9; carrier seats
  through the five-carrier table; the `i-const` arm and the kept count; the exhaustive
  cases re-taken; T7's type half and T7' removed, its ghost half kept; image rows and the
  build's agreement by `E369`'s state; K's census in its own file and the other three
  re-pinned; D6 and D10 retired into Phase 170; the off path where `E320` ships; mutants
  on the subject, the lowering's through the compiler rebuild.
- **Refusals:** none. Every target admits Shape S with the comparison seat. Two readings
  the design left open are fixed above by what the code forces: Q3's constant operand and
  Q2's base test.
- **Prior art for the build's forks.** The design's sources stand for the shape: DTAL's
  label state built from the source annotation (FD-228, `records/findings.md:6574`), the
  JVM's frame (FD-19, `:192`), TAL's precondition at a label (FD-183, `:5718`), Houdini's
  candidates and refutation (FD-228). FD-235 (`records/findings.md:6709`, `761169c8`) now
  closes the design's R6: Q1 is DML's
  `XITHESIS98:6721 "<   :   Πm : int.Πn : int.int(m) ∗ int(n) → bool(m < n)"` at a
  parameter, Q3 its `case` rule, and no typed assembly holds such a Boolean. Two forks
  are new at the build. *Facts at a callee's parameters from its call sites, re-keyed to
  the callee's formals*: GCC's IPA-CP describes each argument by a jump function, a
  pass-through of a caller formal among them,
  `GCCIPACP15:5321 "&& ipa_get_jf_pass_through_formal_id (jfunc) == i"` (FD-204,
  `:6005`), and GCC's called-once stage singles out the one-call case K1 keys on,
  `GCCIPAINLINE:88 "3) Functions called once and not exported from the unit are inlined."`
  (FD-197, `:5894`); neither re-checks what it propagated, where `ck-fn` meets every
  seat K writes. *The state at a call taken by re-walking the caller once per block
  written*: queries "first visit", "re-walk", "single call" over `records/findings.md`
  found nothing on the scheduling; it changes how many walks K runs, never a verdict.

## 3. Change plan (ordered, commit-sized)

Steps 1 and 2 touch `lib/` and owe the build rule (`docs/definitions/working-discipline.md`):
build-new, test, promote, generations from one blob until two consecutive agree, a
non-empty check before every `cmp`, a stop at `C4`. Step 1 moves no emission and converges
at `C1 == C2`; step 2 converges at `C1 == C2` where `E369` step 2 has not landed and at
`C2 == C3` where it has (§2). A step that does not converge where stated is stopped and
reported. One lib-touching build in flight at a time; a step built on an older base is
re-run on HEAD before it lands. Every compile runs under `tools/contain/contain.sh`.

### Step 0: preconditions (no commit)

- **`E363` steps 1 and 2** (SPEC `audited`, unbuilt): **step 1 stops until they land**, with
  `E330` and `E346` steps 1 to 3 beneath them: the walk state, F5's record, `tal-sub?`,
  `tck-sig-wf`, `tck-fn-acc`.
- **`E363` steps 3 and 4**: **step 2 stops until they land**, with `enforcement/N8`: S, T7,
  T8, T9, the proposal and the census. `E363` step 5 (`E319`) is not a prerequisite.
- **`E363`'s R3 verdict**: its ⚑ (`E363 SPEC:412`) has its build verify the placeholder
  copy with a fixture before its step 4 lands. Step 2 reads that fixture and verdict, and
  records where the refusal sits if `E363` made one (the lowering's T6, `check.chiral`'s
  G2) and whether it changes the placeholder's env type; rows R3p and R3b take their
  expected values and MR3's venue from it.
- **`E368` steps 1 and 2** (SPEC `audited`, unbuilt): **step 2 stops until they land**: the
  element tie, T7' to retire, Phase 167's D6. Either order against step 1; whichever
  appends to `TalTy` second edits the other's patterns.
- **`E369` step 2** (SPEC `audited`, unbuilt; waits on `LE56` and `E176`): either order.
  Where it has landed, step 2 carries row PK3, retires D10 and moves images (§2); where it
  has not, PK3 is owed to `E369`'s build (§5), and PK3a carries the comparison seat alone.
- **`E320` step 3**: either order; where it has landed, Phase 170 compiles off the
  `p-cont` path (§2). K7 is not built here.
- **The phase.** Phase 170, re-grepped as `Phase 170`, `phase 170` and `run_phase 170`
  across `tools/test/run-tests.sh`, `docs/elements/specs/`, `docs/arcs/parts/` and
  `.planning/`. At HEAD 161 to 169 are claimed (`E210`, `E361`, `E365` and `E367` share
  161, `E211` 162, `E362` 163, `E363` 164, `E364` 165, `E366` 166, `E368` 167, `E369` 168,
  and the enforcement lane's `E371` 169, `docs/elements/specs/E371-case-with-no-arm-scrutinee-SPEC.md:76`,
  `6b4cf22b`) and 170 is free; that lane is claiming phases today, so if 170 is taken at
  the base, the next free, stated in step 1's commit.
- **The names** `tt-cmp`, `CRef`, `cr-pos`, `cr-const`, `outline-facts` and the subject's
  name grepped free under `lib/`, `prog/` and `tools/` (free at HEAD).
- **One heavy slice measured:** one build of the subject under `contain.sh`, its time and
  peak recorded. Phase 170 builds it once per mutant `lib/`, and rebuilds the compiler
  once for MT7 and once for MR3 where it edits the lowering (§2); if that puts the phase over
  the suite's budget, the mutant tier runs in the expensive tier under
  `records/author-calls.md:549`, every mutant still run.
- **Every cited line re-taken** by name beside the table at the head of this file;
  `E363`'s, `E368`'s and `E369`'s helpers (`tt-base`, `tck-fn-acc`, `settle`, the tie
  table, the five-carrier table) read by their landed names. A moved line is re-pinned,
  never re-decided.
- **Phase 58.** Measure which `corpus.tsv` rows' blobs hold a file of each step.
- **Baselines taken:** `tools/test/run-tests.sh`'s summary line; Phases 25, 58, 61, 143,
  164, 167 and 168 (where built) at their pins.

### Step 1: the comparison seat, on hand-built TFns

- **Target:**
  - `ssa.chiral`: `TalTy` gains `(tt-cmp (op Str) (a CRef) (b CRef))`, appended last;
    `CRef := (cr-pos (k I64)) | (cr-const (v I64))`.
  - `check.chiral`, every new name `tck-`-prefixed: `tal-ty=?`'s `tt-cmp` left arm
    answering false; `tck-sig-wf`'s Q2 (a parameter only; `op` one of `<i`, `<=i`, `=i`;
    each `cr-pos k` naming a position whose seat is `tt-i64`, `tt-rng` or `tt-len`, the
    one test that also holds `k` in range and other than its own position, §2); `tal-sub?` meeting `tt-cmp` to `(tt-data "Bool" nil)` and that base to
    `tt-cmp` never; F5's record operand gains a constant form (§2); the entry seed (F6's
    site) holding a `tt-cmp` parameter at `(tt-data "Bool" nil)` and installing Q3's
    record; F7q in `ck-app` ahead of `tal-sub?` at every `tt-cmp` seat (Q4); `tck-fn-acc`'s
    seat verdicts gaining F7q's.
  - `lower.chiral` (or wherever `E363` landed it): `tt-base`'s `tt-cmp` arm, answering
    `(tt-data "Bool" nil)`.
  - `erase.chiral`: `i-const`'s `tt-cmp` arm answering `xi-err` (unreachable: no constant
    is typed `tt-cmp`).
  - Every other exhaustive `TalTy` case at the base (§2).
- **Gate:** registers Phase 170, `tools/test/outline-facts.sh` behind
  `prog/gate-outline-facts.chiral`, the subject `prog/e372-outline-facts-subject.chiral`,
  fixtures under `tools/test/samples/e372/`, and
  `run_phase 170 "the walk's facts carried across an outlined block (E372)" outline-facts.sh`
  after the last `run_phase` line present when it lands. The subject, on `E369`'s subject's
  shape (`E369 SPEC:194-202`), built with `$CC` over a `lib/`, reads one command on stdin:
  `check <row>` builds a hand-built typed `TFn` and prints `ck-fn`'s verdict and
  `tck-fn-acc`'s seat verdicts; `erase <row>` prints `nparams`; step 2 adds `settle`.
  Rows: §4's step-1 rows.
- **Size:** about 80 lines into the trusted checker (Q2 15, the seed and the constant
  operand 25, F7q 25, `tal-sub?` and `tal-ty=?` 10, the verdict 5), `tt-base` 2, `erase` 3,
  `ssa.chiral` 2; the subject's `check` and `erase` and the rows about 150. No producer
  writes `tt-cmp`, so no verdict over the shipping pool and no byte moves.

### Step 2: K, T7's type half removed, the census (one commit)

One commit: K with T7 still writing would hand S two candidates per seat, and T7 removed
with no K would demote every outlined row `E363` and `E368` prove (`E363 SPEC:344` I2,
design decision 6, `:282`).

- **Target:**
  - `check.chiral` `tck-fn-acc`: the call record and the return record (§2), untrusted.
  - `settle.chiral`, after T8 and before `E368`'s read-only inference: K1's census of
    blocks (a pool `TFn` named `lbl-kind? "case"`, counted by the `i-call`s naming it,
    zero recorded `uncalled`, two or more `census defect`, each left as lowered); K2 to
    K4 as the walk-order loop of §2 over each top-level `TFn`, the projection by the table
    at design §2 (`tt-rng`, `tt-ix`, element, `tt-len`, `tt-cmp`), keys re-keyed from a
    parent register to a position that passes it, a register pinned `[v, v]` to a
    constant, a parent ghost to the block's ghost of the same order, an aliased ghost to
    its source's position, every other key dropped and counted `unprojectable`, a
    register's facts written at every position that passes it; K3's intersection over
    returns (an interval's hull; a symbolic, element or `tt-ix` atom only where every
    return holds it; never `tt-cmp` or `tt-len`); each written seat's lowered type kept
    for the weakening. S's weakening gains the `tt-len` and `tt-cmp` arms (§2). T9 after
    K (K8).
  - `upper/lower.chiral`: T7's carried type and `E368`'s T7' element re-key removed from
    `outline` and `build-outline`; the ghost seats and ghost arguments kept.
  - `prog/settle-census.chiral`: K's section, per block: label, parent, seats written by
    kind, seats weakened by round, keys unprojectable, `no carrier shape`, `uncalled`;
    pinned at `tools/test/samples/e372/census.tsv`.
  - `tools/test/carried-element.sh`: row D6 retired with a comment naming Phase 170's PK1
    and PK2; where `E369` step 2 has landed, `tools/test/slice-entry.sh`'s D10 the same,
    naming PK3.
  - The subject's `settle` command: S over a hand-built pool in the shape `outline` writes
    (§2's first two rows), printing the settled block signatures, the census lines and
    `ck-fn`'s verdict, and writing the ELF from `emit-elf-m`. Rows: §4's step-2 rows.
- **Build:** the cycle; §2 states which agreement. Report the three sizes and the
  self-compile's K census (blocks written, seats written, weakened, unprojectable,
  uncalled).
- **Re-pins in this commit:** Phase 164's C1c and C2c, Phase 167's C1e and, where built,
  Phase 168's C1 and its self-compile lines, each moved line listed; where `E369` has
  landed, Phase 58's rows whose ELF holds a newly rewritten call and Phase 61's `Q` where
  it moves, each listed. Phase 164's M2 (order independence) re-run with K inside S.
- **Size:** about 240 lines of compiler code: the two records 40, the projection and
  re-key 110, the intersection over returns 40, the site count, the walk-order loop and
  recursion 40, S's two weakening arms 10; T7's type half and T7' removed, about minus
  30; the census section about 30 outside the compiler; the subject's `settle` and the
  rows about 330. Of these the two records, about 40, sit in the trusted file and report
  only; K, the census and the weakening stay outside the trusted checker, since `ck-fn`
  re-checks every seat K writes.

### Step 2b: Phase 25's base revision names step 2's commit (only where step 2 moved the compiler's image)

- As `E369 SPEC` step 2b. **Build:** none. Phase 25 green. **Size:** S.

## 4. Conformance gate

- **Baseline:** Phase 170 does not exist. Nothing was measured by this run; step 0 takes
  the suite's summary line and Phases 25, 58, 61, 143, 164, 167 and 168 (where built) at
  their pins, and every phase green there stays green.
- **Expected:** Phase 170 green with each landed step's rows and every mutant killed;
  Phases 143, 164, 167 and 168 green on the re-pins step 2 lists, D6 and D10 retired into
  Phase 170; Phases 25, 58 and 61 green, re-pinned only where `E369` has landed.
- **Named phase:** Phase 170, "the walk's facts carried across an outlined block (E372)",
  `tools/test/outline-facts.sh`, judge `prog/gate-outline-facts.chiral` built with the
  promoted binary, subject `prog/e372-outline-facts-subject.chiral`, fixtures
  `tools/test/samples/e372/`. Every judgment native.

**Step 1 rows** (the subject's `check` and `erase`; each refuse row names its rule, each
accept row is its twin).

| row | input | expected | mutant |
|---|---|---|---|
| PQ3 | a block `(i tt-rng [0, +inf)) (n tt-len 2) (b tt-bytes) (c tt-cmp "<i" (cr-pos 0) (cr-pos 1))` whose `tt-case c` reads `b` at `i` in the `true` branch | the access accepted (Q3's record, F5 in the branch, A2) | MQ3 the seed dropped: refused at the access |
| PQ4, RQ4a | a caller holding `i` at `[0, +inf)`, `n ~ len(b)` and `c := (<i, i, n)`, passing `i, n, b, c` at PQ3's seats; the same with `c := (<i, n, i)`, every other seat met as in PQ4 | accepted; refused, F7q | MQ4b F7q ignoring operand order: RQ4a accepted |
| RQ4b | a record `(<=i, i, n)` at a `<i` seat | refused, F7q | MQ4c F7q ignoring `op`: accepted |
| RQ4c | `c` a `Bool` parameter with no record at the seat | refused, F7q | MQ4a F7q accepting with no record: accepted |
| RQ5 | the record's operand `i` redefined between the comparison and the call | refused, F8 then F7q | MQ5 F8's record kill skipped at the redefinition: accepted |
| PQ6, RQ6 | a seat `tt-cmp "<i" (cr-pos 0) (cr-const 5)`, the caller's record operand a register pinned `[5, 5]`; pinned `[6, 6]` | accepted; refused, F7q | MQ6c F7q ignoring a constant's value: RQ6 accepted |
| PQ7 | PQ6's block, its `true` branch reading a cell of capacity 5 at `i` | accepted (the constant operand read as `c-atom`) | MQ7 F5 reading a constant operand as no fact: refused |
| RQ2a | `tt-cmp` at a result | refused, Q2 | MQ2a Q2 admitting a result: accepted |
| RQ2b | `tt-cmp` naming its own position | refused, Q2 | MQ2b the base test passing a `tt-cmp` seat (the own-position clause it carries dropped): accepted |
| RQ2c, PQ2c | `cr-pos` at a `tt-bytes` position; at a `tt-len` position | refused, Q2; accepted | MQ2c the base test reading the literal `tt-i64` or `tt-rng`: PQ2c refused |
| RQ2d | `cr-pos` out of range | refused, Q2 | MQ2d the base test passing a position that holds no seat (the range clause it carries dropped): accepted |
| T1q | `tal-ty=?` with `tt-cmp` on the left against each `TalTy`; `tal-sub?` of `tt-cmp` to `(tt-data "Bool" nil)` and back | false at every `tal-ty=?` pair; `tal-sub?` true one way, false the other | MQ7t the arm answering as `tt-word`'s: true; MQ7s `tal-sub?` reversed |
| RQ8 | a `tt-word` argument at a `tt-cmp` seat | refused, F7q | MQ8 the seat tried by `tal-sub?` first and by F7q only where it fails: accepted through `tal-ty=?`'s `tt-word` arm |
| EQ1 | `erase` of PQ3's block | `nparams` 4, its `tt-cmp` parameter counted | MQ9 the kept count skipping `tt-cmp`: 3 |

**Step 2 rows.** `settle` rows are hand-built pools in the shape `outline` writes and carry
the mutants; `fix` rows compile the named fixture end to end under the promoted compiler,
read the census and the settled marks, and run it, carrying none. Row TW ties each `fix`
row to its `settle` twin.

| row | input | expected | mutant |
|---|---|---|---|
| PK1 | `fix` `t2_carried.prog` verbatim; `settle` its twin | `t2-gen`'s access settled `bx-proved`, `ck-fn` admits, Phase 61 T2's exit unchanged (`E368`'s D6 promoted) | MK1 K's re-key off by one: the twin demotes, the census moves |
| PK2 | `fix` `t4_guarded_write.prog` verbatim; its twin | the guarded write and the `Arr` read after its seal proved (X3: the block returns `t` tied, `seal-arr exit`'s E2t premise holds) | MK9 the parent not continued from the block's result (K4 skipped): demoted |
| PK3 | where `E369` step 2 has landed: `fix` `E369`'s P1 guards in a non-tail case (D10's fixture); its twin | rewritten to `nb-bslice-in`, `ck-fn` admits, the run prints today's slice (`E369`'s D10 promoted) | MQ3 the seed dropped: kept, the bound named |
| PK3a | `fix` a guard `(<i i n)`, `n` let-bound to `(blen b)`, in a non-tail case whose `true` arm reads `b` at `i` floored by an earlier guard; its twin | the access proved (X2 through `tt-cmp`, `n`'s seat `tt-len`) | MK10 K writing no `tt-cmp`: demoted; MQ2c: `ck-fn` refuses the block and `N8` fails the compile closed |
| PK4 | `fix` a guard in tail position whose `true` branch holds a non-tail case indexing a parameter's cell by the guarded index | proved (X1, a fact derived after entry) | MK7 K projecting only the facts F6 seeds (T7's reach): demoted |
| PK5 | `fix` a let-bound `I64` from a callee with a refined result, used as an index in a block | proved | MK7: demoted |
| PK6 | `fix` a length let-bound from `blen` crossing as `tt-len` | proved | MK8 K writing no `tt-len`: demoted |
| PK7 | `fix` a cell made in the parent read two blocks deep | proved | MK5 K not recursing into a block's blocks: demoted |
| PK8 | `fix` a cell whose capacity is a kept parameter (`ix-pos`) crossing | proved | MK1: demoted |
| PK9 | `fix` a producer's cell bound again by `(let (u t) …)`, written through `u` inside the block | proved, the register's element seat written at both positions | MK4 K writing a register's facts at its first position alone: `F7el`'s invariant edge fails and the row demotes |
| PK10 | `fix` two sequential non-tail cases, the second's block indexing the cell the first block returns | proved | MK6 every call read from one walk (no re-walk): the second block's seat is written before the first block's result, and the row demotes |
| PK11 | `fix` an erased capacity (a ghost) crossing into a block, `t2-get`'s pattern inside it | proved through the block's ghost seat | MT7 T7's ghost half removed with its type half, through the compiler rebuild on this `fix` row (§2): demoted |
| DK1 | `fix` a capacity `(+ k 1)` unbound, crossing | `bx-open`, census `unprojectable` | (none: it pins decision 4's limit) |
| DK2 | `settle` a block whose two arms return cells of capacities 4 and 8, then an access at 5 through the result | `bx-open`; census: the result's `tt-ix` not written | MK2 K3 taking the first return: the `tt-ix` written, weakened in round 1, the census moves |
| DK3 | `fix` a comparison with a temporary operand in a non-tail case | `bx-open`, census `unprojectable` | (none: it pins decision 4's limit) |
| DK4 | `fix` an outlined case under a `tt-case` on a known constructor whose branch `fold` drops | the block `uncalled` in the census, its seats as lowered | (none: it pins K1's zero class) |
| WK1 | `settle` a hand-built block with a `tt-cmp` seat whose one caller holds no record | the seat weakened to `(tt-data "Bool" nil)`, `ck-fn` admits | MS8 no `tt-cmp` weakening arm: `ck-fn` refuses, the compile fails closed |
| WK2 | `settle` a hand-built block with a `tt-len` seat whose one caller passes an untied register | weakened to `tt-i64`, `ck-fn` admits | MS9 no `tt-len` weakening arm: as WK1 |
| RK1 | `check` a block parameter claiming a capacity the argument's tie does not name | refused, F7c | MF7c F7c accepting an untied register: accepted |
| RK2 | `check` a block result claiming a fact one return lacks | refused, F10 | MF10 F10 dropped at a block's return: accepted |
| TW | each `fix` row's settled block signatures in its census beside its `settle` twin's | equal | (each `settle` mutant moves its twin alone, which reddens this row) |
| R3p | `fix` the placeholder probe `E363`'s R3 verification writes (`E363 SPEC:412`), with its erased `let`, its ghost call and the access reading that call's result all in the parent's own body, no case outlined between them; its twin | `E363`'s verdict: no access proved whose run traps | where `E363`'s verdict refuses the copy, MR3 undoes that refusal (on the subject where it sits in `check.chiral`, through the compiler rebuild where it sits in the lowering, §2): an access proved, its run exits 70 on a bounds trap. Where the verdict keeps the copy, none: the row pins `E363`'s verdict |
| R3b | `fix` the same probe with the erased `let` in the parent and the ghost call and the access reading its result inside a non-tail case; its twin | the same verdict as R3p; where the placeholder stays a `tt-i64` register defined 0, the census lists the block seat at its position as `[0, 0]` from a pinned register, and where `E363`'s fix changes its type, no seat written there | MR3: as R3p; MK1 on the twin, wherever the census line is written: the line moves |
| I1k | every corpus ELF of `tools/test/samples/e39/corpus.tsv` | byte-identical to step 0, except where `E369` has landed the rows holding a newly rewritten call, each listed with its count | (the rows above move it) |
| I2k | every `fix` row's ELF | byte-identical between the step-0 and step-2 compilers, except PK3 and any row holding a newly rewritten call | (the rows above move it) |
| C1k | K's census for the corpus and the self-compile | pinned in `tools/test/samples/e372/census.tsv` | (the rows above move it) |
| MK3 | every `PK` row's twin with K skipped | each demotes | (it is the mutant: a row it leaves proved fails the phase) |

**How the gate exposes `E363`'s R3.** R3 is the claim that T6's ghost copy of an erased
`let`'s placeholder, a register F1 pins `[0, 0]`, can stand for the binder's real value
and reach a callee's symbolic result through F7e (design `:373-387`). The verdict is
`E363`'s. This gate meets it from two sides. *The mark against the run:* with `N19`
unbuilt, a `bx-proved` access still emits the checked access, so a forged fact shows as a
proved access whose run exits 70 on a bounds trap; R3p and R3b each assert that no access
in the probe is both. That reads something only if the probe holds an access a forged
fact would prove and whose run index is out of bounds; step 0 confirms `E363`'s probe
holds one, and R3p and R3b add one where it does not. *The outline:* `outline` hands a
block each env entry's type alone (`lower.chiral:370`) and `seed-env` draws fresh
registers for them (`:379`, `:212`), so inside a block the placeholder is a parameter at
its env type, `tt-i64` today, and K, which writes every fact the parent's walk holds,
writes `[0, 0]` there from F1 whatever `E363` decides about the alias. A fix that marks
the placeholder anywhere but its env type, recognised in the `lc-let` arm (`:310`, `:395`)
and kept in `St` or read from the defining `i-const`, holds in the parent and misses the
block: R3p passes and R3b fails, since inside the block T6 meets a plain `tt-i64`
parameter, copies it, and G2 gives the copy K's `[0, 0]`. A fix that changes the
placeholder's env type reaches the block through `:370` and passes both. That split is the
signal, and step 2 then stops and names a `revisit` on `E363` with R3b as trigger. MR3, where
`E363` made a refusal, shows neither row passes by looking at nothing.

- **Mutant:** every row names one except DK1, DK3 and DK4, which pin a limit, R3p where
  `E363`'s verdict keeps the copy, and I1k, I2k and C1k, which the other rows' mutants
  move; each named mutant runs on the subject over a scratch `lib/` (the MQ mutants edit
  `check.chiral` or `erase.chiral`, the MK and MS mutants `settle.chiral`, MF7c and MF10
  `check.chiral`, MR3 `check.chiral` where `E363`'s refusal sits in G2). A mutant of the
  lowering, MT7 and MR3 where the refusal sits in T6, runs through `tools/test/mutant.sh`'s
  compiler rebuild on its `fix` row (§2), since no lowering edit reaches a hand-built pool.
  Every other `fix` row's mutant is its twin's, joined by TW. A row whose mutant does not
  move it fails the phase.
- **Done when:** Phase 170 reads green with every row of the landed steps and every mutant
  killed, Phases 143, 164, 167 and 168 green on exactly the re-pins step 2 lists, every
  corpus ELF and every `fix` ELF byte-identical to step 0 outside the rewrites `E369`'s
  S.6 names, and the compiler converges at the agreement §2 states for each step.

## 5. Residue and links

- **Deliberately unbuilt:** K7 at an `E320` continuation entry (decision 5); a refined
  Boolean result (decision 7; FD-235 notes the published result form exists, so the
  refusal rests on scope); a fact keyed to an unpassed temporary (decision 4, DK1, DK3);
  a block with other than one call (K1, DK4); the trap (`enforcement/N19`).
- **Owed, from this run, for the orchestrating session:**
  - (1) For `E363`'s R3 verification or `revisit` (its ⚑, `E363 SPEC:412`): whatever fix
    it makes must reach an outlined block's parameter, which takes the env entry's type
    alone (`lower.chiral:370`, `:379`), so a fix carried in the placeholder's env type
    reaches it and a mark kept anywhere else does not, and K's `[0, 0]` at the
    placeholder's position re-opens the hole there. Rows R3p and R3b test it.
  - (2) ⚑ *2026-11-19: discharged. `E320`'s revisit (ES-23, `484d0baa`) made K7 its step 4, after this element's step 2, with Phase 120 rows CK1 to CK8 and their mutants; its ⚑ moved to `E320 SPEC:519`.* Before that revisit: `E320`'s SPEC carried a ⚑ for K7 and no rows. Its build, or a
    `revisit` on it with this SPEC as trigger, states K7's rows: a continuation's reads
    from the projection at its binding, its parameter from every jump. Until then, once
    `E320` step 3 ships, the walk's facts reach no continuation entry on the shipping
    path, and Phase 170 runs on the off path.
  - (3) If `E369` builds after this element: its D10 row reads proved at its build and
    moves into Phase 170 as PK3, and its image rows count the calls K's facts prove. Its
    SPEC's ⚑ (`E369 SPEC:389`) says the first half; the second is new.
  - (4) The `E368` and `E369` SPEC texts at D6 (`E368 SPEC:276`) and D10 (`E369 SPEC:332`)
    owe a pointer to Phase 170 once step 2 lands (design R4, `:388-389`).
  - (5) The design's R7 stands: no bank names the state at an invented boundary.
- **Follow-on:** `enforcement/N19` sheds the trap at the accesses this element proves;
  `E320`'s K7.
- **Related:** [[arcs/lowering-and-emit-arc]] `LE51` (`E330`), `LE52` (`E319`), `LE64`
  (`E346`), `LE68` (`E363`), `LE71` (`E368`), `LE72` (`E369`), `LE76` (this element);
  [[arcs/emitted-speed-arc]] `X18` (`E320`); [[arcs/enforcement-arc]] `N8`, `N19`;
  [[records/findings]] FD-19, FD-183, FD-197, FD-204, FD-228, FD-235; [[banks/erasure]],
  [[banks/attack-position]].

⚑ *2026-11-19, from `E363`'s revisit (LE-28): the R3 hole is not real (the placeholder holds 0 at run time, and F7e applies a fact only at a value the callee's seats already checked), so R3p and R3b are unconditional on the keep-the-copy branch and MR3 has nothing to undo. Their exit-70 clause cannot fire on a `bget` today: `bget` emits no bounds check (`lib/lowering/x64/mach.chiral:717-723`; probe p8 in `records/probes/session-5ac3cc62-e363-r3.tar.xz` exits 0), its trap owed to `diagnostics/L7` and `enforcement/N19`. Until one lands, the rows read the census and the walk's pins only, or use a `str-sub`/`bslice` access under `E176`'s trap.*
