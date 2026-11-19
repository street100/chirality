---
row: enforcement/N77
arc: enforcement
title: every run-time safety check goes through N76, a census of the checks written by hand in emitted code and lib/, each moved onto the guard or listed with reason and owner, and a gate that reddens on a new hand-written check or a deleted guard
kind: law
origin: new
req: 6, 1
status: audited
updated: 2026-11-19
---

# enforcement/N77: every run-time safety check goes through N76

> One roster row worked up by the `element-design` run, before any element
> number exists. Measured at `4663d769`, 2026-11-19, `lib/` clean in the
> working tree. No probe ran: every count below is a `grep` over the tracked
> `lib/` and `prog/` at that commit, named beside its figure, and the SPEC's
> parsed walk re-takes each one. `pack.py --start` moved the roster row to
> `designed`.

## 1. The obligation

- **The row:** every check the tree decides at run time and ends on is written
  through `N76`'s guard, `(guard class T BODY [else V])`, or stands in a
  residue entry naming its `file:line`, its reason and the row that moves it;
  a gate finds each such check mechanically, blocks on one nobody listed, and
  reddens when a guard's check is deleted.
- **Serves:** requirement 6 of [[arcs/enforcement-arc]] (the row's `req`
  cell), "Every gate row names a mutant that is actually run", in its
  2026-09-10 note that a class with no row is invisible to it
  (`docs/arcs/enforcement-arc.md:467-486`, requirement 6): the census is
  the row that makes "every check" countable. It also carries requirement 1
  for the bounds and capacity classes: `N76` §1 names this row as "the census
  that makes 'every' checkable" (`docs/arcs/parts/enforcement-N76.md:44-48`).
- **Goal:** [[goals/enforcement]], condition 4, "A passing gate means the
  property holds" (`docs/goals/enforcement.md:52`), and condition 1
  (`:27`).
- **The author's direction this serves**, `records/author-calls.md:762`,
  2026-11-17: traps *"easy to produce and be proved in one place"*. A trap
  written by hand is proved nowhere; the census is what keeps the one place
  the only place.

## 2. What the tree holds

### The banks

[[banks/attack-position]] holds the one position this row parses: its gate
reads `N76`'s verdict file, which is "Shard 3, the gate log"
(`docs/banks/attack-position.md:351-365`, FD-220), swept 2026-11-19. Its table
is carried after §5. [[banks/memory]] and [[banks/verification]] name the
bounds class; neither holds a census of hand-written checks. No bank names
the concept "every check through one form", and none is owed: the concept is
a census over `N76`'s form, and its rule is
`docs/decisions/decision-census-gates.md`, which is settled.

### What `N76` hands this row

`N76` (designed, re-audited PASS at `f1da8d75`, blocked on
`records/author-calls.md:809` and `:810`) gives the form, a per-site verdict
(`kept`, `discharged`, `handled`) the check returns beside its result
(`docs/arcs/parts/enforcement-N76.md:319-324`), and `tg-guard`, the one TAL
spelling for hand-written `TIFn`s (`:290-293`). It names this row as the reader
of the verdict list and the mover of the sites (`:211-212`, `:322-324`), and
leaves "the file format and the reader" to its SPEC and this row (`:424`).

Its census table (`:121-145`) is a hand count: 32 checks in emitted code and
`lib/`, one value refusal, 34 demo exits and 701 primitive call sites. A hand
count is the instrument this row replaces, and it already drifts from a rule,
below.

### The hand-written checks, by a mechanical rule

Three rules find a check without reading prose. Each is an ending reached
from code that is not itself an ending.

**Rule E, the emitter below TAL.** A trap is a def in `lib/lowering/x64/` or `lib/lowering/mach/`, holding no `case`, whose bytes hold the `ud2` pair `(b1 15) (b1 11)`
or whose `a-rel` names an ending of rule T (an out-of-line jump, `:741`'s shape), and any parameterless `Bytes` def built of traps and literal bytes: `x-trap`
(`lib/lowering/x64/mach.chiral:468`) and `x-trap-if-zero` (`:266`) today. A site is
a reference to a trap outside its def, or the pair or such an `a-rel` written inline in a def holding a `case`.

| site | what it guards | class |
|---|---|---|
| `mach.chiral:294` | zero divisor, shared by `op-div` and `op-mod` (`:374`, `:376`) | division |
| `mach.chiral:500` | heap bump past `heapend`, `x-alo` | capacity |
| `mach.chiral:685` | the same, the byte-allocation path | capacity |

3 sites (`grep -rn '\bx-trap\b\|x-trap-if-zero' lib/`, comments dropped).

**Rule T, hand-written TAL.** An ending is a `TIFn` holding no `ti-tcase`
whose straight line ends in the exit syscall (`ti-sys _ 231`, `_ 60`) or a call
to an ending, closed to a fixpoint. Two raw exits exist, both inside endings
(`lib/lowering/tal/sys.chiral:122` in `nb-arena-fail`, `:244` in
`nb-sys-exit-group`); `wrap-halt` (`lib/lowering/tal/sys-linkage.chiral:72-78`)
ends by calling `nb-sys-exit-group` at `:77`. So the closure is those three.
A site is a `ti-call` or `ti-calln` naming an ending, in any `lib/` def outside an ending's own form.

| routine | sites | lines (`lib/lowering/tal/sys.chiral`) | class |
|---|---|---|---|
| `nb-arena-commit` | 2 | `:140` ceiling, `:152` mprotect refused | capacity, crossing |
| `nb-pool-create` | 4 | `:1429` size, `:1438`, `:1445`, `:1456` memfd, ftruncate, mmap refused | capacity, crossing |
| `nb-pool-write` | 2 | `:1490`, `:1497` | bounds |
| `nb-pool-read` | 2 | `:1512`, two calls on the line | bounds |
| `nb-spawn-in-pty` and kin | 8 | `:879`, `:884`, `:889`, `:895`, `:901`, `:907`, `:911`, `:912` | child setup |
| `nb-cmd-child` | 5 | `:2752`, `:2803`, `:2815`, `:2843`, `:2855` | child setup |

23 sites: 10 `nb-arena-fail` calls on 9 lines, 13 `nb-sys-exit-group` calls
(`grep -rn 'ti-call [0-9]* "nb-arena-fail"\|ti-call [0-9]* "nb-sys-exit-group"' lib/`,
14 hits, `sys-linkage.chiral:77` being `wrap-halt`'s own ending). No
hand-written `TIFn` calls `wrap-halt`; source `halt` reaches it through the
crossing map (`lib/lowering/tal/crossing-wraps.chiral:26`).

**Rule S, `lib/` source.** A source ending is `halt`, `exit`, or a `lib/` def holding no `case` whose body ends in a call of a source ending, closed to a fixpoint.
A site is a call of a source ending in a parsed `lib/` def outside one. 11 sites:

| site | scrutinee of the arm | class |
|---|---|---|
| `lib/memory/mem-region.chiral:44` | `(<=i (+ used len) cap)`, false | capacity |
| `lib/lowering/mach/asm-reloc.chiral:96` | `(=i (blen b) sz)`, false | invariant |
| `lib/lowering/mach/asm-reloc.chiral:88` | `m-lookup`'s `none` | invariant, constructor match |
| `lib/lowering/mach/emit-core.chiral:388` | a list's `nil` | invariant, constructor match |
| `lib/lowering/mach/emit-core.chiral:497`, `:498` | default `_` arms | invariant, constructor match |
| `lib/evidence/gate-judge.chiral:173`, `:184`, `:203`; `lib/evidence/test-floor.chiral:157`, `:162` | a host refusal received, through the ending `host-stop` (`lib/evidence/host-stop.chiral:83-86`) | the host stop (`E257`) |

`grep -n '(halt '` finds the six `halt`s; `grep -n '(exit '` over `lib/`
finds two lines, and `lib/evidence/gate-judge.chiral:131` is a constructor
field named `exit`, which a parsed walk does not read as a call; the other, `host-stop.chiral:86`, sits inside the ending `host-stop`, whose five callers are the sites.

**Total: 37 sites** in emitted code and `lib/` (3 + 23 + 11). Against `N76`'s
32: the rule adds `sys.chiral:911` (the other arm's exit after a failed
`exec`, twin of `:912`, which `N76` counted) and `host-stop`'s five callers, and
drops `nb-bslice`'s inverted-range clamp (`lib/lowering/tal/bytes.chiral:147-151`),
which reaches no ending. The clamp is held below, by `E198`.

Of the 11 source sites, 5 are the host stop's, excluded (question 7); of the other 6, 2 decide a comparison and fit `N76`'s `P` ("a
comparison or (with `E312`) a conjunction of comparisons over `I64`
operands", `docs/arcs/parts/enforcement-N76.md:297-299`). Four decide a
constructor match, and the guard's `P` cannot carry them: `resolve-label`
binds `o` from `(some o)`, which a predicate does not bind. `mem-region:44`
closes its pool before `halt` (`(do (pool-close n p) (halt ...))`); the
process ends either way, so a move drops a close the kernel performs at
`exit_group`.

`prog/` holds 34 `halt` calls and 9 `exit` calls, all in `prog/demo/`
(`git ls-files prog | xargs grep -n '(halt \|(exit '`, comments dropped; one
further `(exit ` is inside a string literal at `prog/gate-test-floor.chiral:530`).
Every `halt` ends on a refusal the program received (`conn-err`, `send-err`,
`env-none`) or an unset variable. None guards an operation's precondition:
the operations they precede carry their own checks.

### The censuses already built or specced

| census | population | state | residue form |
|---|---|---|---|
| `E314`, `tools/bounds-census/census.py`, Phase 116 | every `str-sub` and `bslice` call, three bounds each: 433 sites, C1 80, C2 327, C3 26 (`records/bounds-census.md:18-27`) | built (`docs/elements/ledger.md:567`) | `verdicts.tsv`, hand verdicts; C3 rows owned by `E176` step 3 and three `scriba` rows (`records/bounds-census.md:51-55`) |
| `E198`, Phase 157 | the prelude externs whose lowering carries a caller value into a byte seat: 8 members of 35, 21 out-of-range cases, every outcome the trap or a residue entry (`docs/elements/specs/E198-bounds-census-SPEC.md:29-53`) | SPEC audited | `tools/test/census/byte-seat.chiral`, one entry per case, owners `E176`, `diagnostics/L7`, `E302`, `diagnostics/L8` (`:232-259`) |
| `E210`, Phase 161 | the refusal sites per profile, each a required negative fixture | SPEC audited (`docs/elements/ledger.md:481`) | `tools/test/census/refusal-*.chiral`; the walk is `lib/evidence/gate-census.chiral`, prefix `gc-`, which `E211`, `E209`, `E213` import |
| `E361`, Phase 161 | refusal sums found by three rules to a fixpoint | SPEC audited (`docs/elements/ledger.md:614`) | `tools/test/census/refusal-sums.chiral`, each sum profiled, declared or excluded with reason and owner by module prefix; shares `E210`'s walk, front end and phase (`docs/elements/specs/E361-refusal-sums-SPEC.md:41-56`, `:85`) |
| `bget` call sites | 268 occurrences (`docs/arcs/parts/enforcement-N76.md:137`) | unbuilt, `diagnostics/L7` | none |

`E198`'s case table holds `nb-bslice`'s clamp twice: cases `t` and `u`
(`str-sub` and `bslice` with `2 1`) read `answer (the guard's empty slice)`,
entry `bytes.chiral:147`, owner `E176`
(`docs/elements/specs/E198-bounds-census-SPEC.md:246`, `:249`). A clamp is a check
whose failure returns a value, so no ending-reach rule can find it;
`E198` finds it by running the extern.

### The rulings that bound the shape

- `docs/decisions/decision-census-gates.md:32-51`: every site fixed or listed
  with `file:line`, reason and owning row; the gate blocks on an unlisted
  site, a stale entry, an entry with no reason or owner; no number edited by
  hand; on failure a tree of only the blocking items.
- `records/author-calls.md:762`: an unprovable check stays a run-time check
  through the class's one fail routine and "sits in a census residue with its
  reason and owning row"; discharged where proven.
- `:741`: one out-of-line fail routine per class, inline `ud2` eliminated.
- `:96`: the clamp is ruled out at `nb-bslice`; two properties.
- `:796`, `:809`, `:810`, open; what each changes is stated in §5.

### Ledger rung

`N76` unminted, so every guard is at DESIGNED. The 37 sites are IMPLEMENTED
as hand checks and reached on the shipping path. No gate counts them, so
nothing about them is ENFORCED; `E314`'s Phase 116 is the only built census
on the bounds class ([[status-ledger]]).

### Prior art

- FD-63: every surveyed source counts a halting bounds check as enforcing
  memory safety (`records/findings.md:1995`). The census counts what halts.
- FD-137: Go and Rust target one out-of-line runtime routine at a bounds
  failure (`records/findings.md:4473`); the moves here retire per-site
  endings onto that shape.
- FD-214: TALx86 checks every access inside `asub` and `aupd`
  (`records/findings.md:6262`), so the check lives in one primitive, as the
  guard inside `str-sub`, `bslice` and `bget` will.
- FD-220: the gate log's classes, carried after §5.
- **Owed, unpinned.** How published toolchains report the run-time checks a
  compiler keeps, and whether any gates on the report: Go's
  `-d=ssa/check_bce` listing, LLVM's optimization remarks for kept checks,
  SPARK `gnatprove`'s unproved-check summary, `cargo-geiger`'s `unsafe`
  census (also owed by `E198`, `docs/elements/specs/E198-bounds-census-SPEC.md:346`).
  One `research` question; it informs the view's form and blocks no call.

## 3. The delta

**`E314` and `E198` take part of the row, and the row narrows.** The 701
primitive call sites leave this row's population: they are where a check is
needed, and each is guarded inside its primitive. `E314` holds the 433
`str-sub` and `bslice` calls, `diagnostics/L7` owes the 268 `bget` calls, and
`enforcement/N18` is the checker that discharges per call. `E198` holds every
extern whose check is missing or returns a value, the `nb-bslice` clamp
included. What stays is the **definition site**: the place a check is
written. Subtracting §2, five things are missing.

1. **A rule.** The 37 are known only by hand count and grep, and the hand
   count is already off by seven. Nothing parses the tree for an ending
   reached outside an ending.
2. **A residue.** No site has an entry, a reason or an owner.
3. **The kept-guard half.** `:762` puts every kept guard in a residue with an
   owner, and `N76` writes the verdicts and leaves their reader here
   (`docs/arcs/parts/enforcement-N76.md:424`). No reader exists, and no file
   format.
4. **The moves.** 23 TAL sites and 6 source sites fit the guard, once
   `N76` and `diagnostics/L9`'s classes exist. The 3 x64 sites move when
   `lowering-and-emit/LE49` lowers a kept guard out of line. The 4
   constructor-match halts are 4 of the 6, as pattern guards (question 1).
5. **The gate.** Nothing reddens on a new hand check or a deleted guard.

**Verdict:** a real delta, narrowed by `E314` and `E198` to the definition
site.

## 4. The shapes

### Shape A: a fold in `E210`'s walk, sharing Phase 161

- **Form.** `gc-checks` in `lib/evidence/gate-census.chiral` reads the parsed
  sources `E210`'s front end already hands (`dsrc` per tracked source) and
  applies rules E, T and S, the ending closure and the trap-constant set each
  derived to a fixpoint as `E361`'s discovery is. The same walk finds every
  syntactic guard site (`(guard `, `alarm`, `recover`, `tg-guard`). A second input is
  `N76`'s verdict file, one per root whose closure holds a guard. Each site is
  accounted in `tools/test/census/hand-checks.chiral` as `moved` (gone,
  entry stale), `residue` (reason, owner) or `excluded` (reason, owner by
  module prefix, `E361`'s third account). Each kept guard carries a residue
  entry by `:762`; a discharged guard carries none; a handled guard is shown
  by class in the view with no entry. `E210`'s judge does the accounting
  through `gj-residue`.
- **Costs.** Waits on `E210`'s step that creates Phase 161 and the walk,
  `E361`'s `dsrc` lines, and `N76`. Phase 161 already runs eleven discoveries in one process
  under an arena that never frees (`docs/elements/specs/E361-refusal-sums-SPEC.md:84`),
  so this adds a base walk and its mutants' walks; the peak is a SPEC measurement.
- **Forbids.** A second source walk and a second front end. A check found by
  grep: string literals and constructor fields are not calls.

### Shape B: its own phase, own front end, native judge

- **Form.** `E198`'s pattern: a shell front end, a producer root, a judge on
  `E208`'s floor, a residue module, one phase number.
- **Costs.** A second parsed walk over the same sources Phase 161 reads, a
  front end of about 130 L (`E198`'s estimate,
  `docs/elements/specs/E198-bounds-census-SPEC.md:210-211`), one more phase
  in the suite.
- **Forbids.** Nothing a program can do. It is independent of `E210`'s order.

### Shape C: widen `E314`'s Python census

- **Form.** `census.py` also classes ending reaches and reads the verdict
  file.
- **Costs.** Mixes a call-site table with a definition-site table in one
  tool; Python, where `enforcement/N10` (`E208`) moves the gate tier native.
- **Forbids.** Nothing; it makes `E314`'s table carry two populations.

### Shape D: make a hand check unconstructible

- **Form.** A `lib/` profile refuses `halt` and `exit` outside a guard's
  elaboration; `ti-call` to an ending is refused outside `tg-guard`.
- **Costs.** TAL and x64 sites are data terms: an ending is a string inside a
  `TIFn` the kernel types as data, and `lowering/tal/check` stays outside the
  compiler closure (`records/lenses/problems.md` PRB-70), so no refusal at
  that level runs on the shipping path. A source-level refusal covers 11 of
  37. `:762` puts kept guards in a residue regardless.
- **Forbids.** The source-level hand check outright; nothing below it.

## 5. The call

- **Chosen: Shape A.** It is `E361`'s precedent for a second discovery over
  the same sources (`docs/elements/specs/E361-refusal-sums-SPEC.md:85`,
  "Phase 161, no second phase"), and decision-census-gates' entry, reason
  and owner are already `gj-residue`'s. B pays a second walk for an
  independence the queue does not need: `N77` already waits on `N76`, which
  waits on `E176`'s routine commit. D is kept as a later hardening for the
  source level, and owes no row now: rule S plus the gate blocks the same
  sites one step later, with the residue `:762` requires.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | The 4 constructor-match halts (`asm-reloc.chiral:88`, `emit-core.chiral:388`, `:497`, `:498`): how do they go through the guard? | **RESOLVED** 2026-11-19 by `N76` decision 10 (EN-101) | each is `(guard invariant (is e PAT) …)`, kept; the note below |
| 2 | What is a check, for the census | RESOLVED | an ending reached from code that is not an ending (rules E, T, S). A refusal returned as a value is the caller's to handle and its type shows it (`nb-sys-send-fd`'s `-22`, `sys.chiral:413-416`, which `N76` counts as "a value, no trap", `docs/arcs/parts/enforcement-N76.md:133`). A clamp hides its failure and is `E198`'s by behaviour; `:96` rules it out at `nb-bslice`. An ending holds no decision of its own (no `ti-tcase`, no `case`), so a decision inside a routine that never returns, `nb-cmd-child`'s, is a check and a call to that routine is none; each rule closes its endings to a fixpoint (⚑ after §5's shape note) |
| 3 | `prog/` in the population | RESOLVED, out | the row bounds the census to emitted code and the prelude, and `N76` §2 counts `lib/`. The 43 demo endings end on refusals the program received, and every primitive they precede guards itself, so no safety property rests on them. The view prints the `prog/` count as a measured line; a widening is a revisit of this row |
| 4 | The 701 call sites | DEFERRED to `E314` (built), `diagnostics/L7`, `enforcement/N18` | §3. This row never recounts a call site |
| 5 | The clamp at `bytes.chiral:147-151` | DEFERRED to `E198`'s cases `t`, `u`, owner `E176` | one entry per finding across censuses. When `E176` builds the trap through `tg-guard`, its commit deletes `E198`'s two entries and adds the kept guard's entry here |
| 6 | Kept guards need entries | RESOLVED | `:762`: the unprovable site "sits in a census residue with its reason and owning row" |
| 7 | Who moves what | RESOLVED | this row moves the 23 TAL and 6 source sites onto `tg-guard` and `(guard ...)`, each under a class `diagnostics/L9` has declared at build time; a site whose class is undeclared stays residue owned by `diagnostics/L9`. The 3 x64 sites are residue owned by `lowering-and-emit/LE49`, whose row lowers a kept guard to a compare and an out-of-line jump (`:741`). `host-stop`'s five callers are excluded, owner `E257`, and `:86` sits inside the ending. The emitter's two no-default tails (`emit-core.chiral:482`, `:529`) are no site until `enforcement/N82` step 2 ends them through the `invariant` alarm; then each is one entry at its definition site, owner `enforcement/N8` (⚑ after §5's shape note) |
| 8 | Exit statuses through a move | RESOLVED, a SPEC obligation | a constant status is kept through `L9`'s status per class (`docs/arcs/parts/enforcement-N76.md:117`, `:313-314`) and the SPEC lists each site's status before and after. 5 of the 13 child exits read 127 (`nb-cmd-child`'s); the 8 in `nb-spawn-in-pty` and `nb-pool-create`'s `:1438`, `:1445`, `:1456` exit with the failing call's return, a status computed at run time that one status per class cannot keep, so those 11 stay residue owned by `diagnostics/L9` (⚑ after §5's shape note) |
| 9 | Build order | DEFERRED to `N76`, `E210`, `E176`, `diagnostics/L9` | census and gate land first and touch no compiler source; the moves are a second, lib-touching step serialized as promotions are |

**Question 1, NEEDS-AUTHOR until 2026-11-19, RESOLVED (the note below).** Four `halt`s in `lib/` end the compiler on an
invariant decided by a constructor match: an unknown label
(`asm-reloc.chiral:88`, Maybe's `none`), a jump-table mismatch
(`emit-core.chiral:388`, a list's `nil`), and two shape mismatches
(`emit-core.chiral:497`, `:498`, default arms). `N76`'s guard decides a
comparison and binds nothing, so it cannot carry them.
(a) Widen `N76` before it mints to a pattern guard, `(guard class (pat e) BODY)`,
whose `BODY` sees the bound fields; the kernel's case already narrows by
constructor, so the soundness statements carry over, and the 4 move here.
(b) Keep them as residue under an invariant class with their own owning
row, discharged once exhaustiveness shows the arm unreachable; the
orchestrator opens that row. (c) Exclude them: they assert the compiler's own
invariants and guard no operation's precondition.
**Recommended (a).** `N76`'s row says *every* run-time safety check, `:762`
asks for one place, and `N76` is unminted and already blocked, so the
widening costs one revisit and no rework. It landed (EN-101); the 4 are residue
owned by `diagnostics/L9` until it declares `invariant`.

⚑ 2026-11-19, design audit at `caee98a6` (`lib/` unchanged since `4663d769`, `git diff --stat` empty). Edits above this line keep their line count, since `docs/arcs/parts/enforcement-N76.md:428`, `:536` and `records/enforcement-arc.md:1003-1004` (EN-101) cite `:97-104`, `:113-138`, `:298` and `:308-324`; each is recorded here.

⚑ 2026-11-19, design audit, the recount: rules E, T and S re-run by the design's own greps reproduce 3, 23 (24 occurrences less `sys-linkage.chiral:77`) and 7, so 33; `prog/` reproduces 34 `halt` and 9 `exit` in `prog/demo/`, one more `(exit ` in a string at `prog/gate-test-floor.chiral:530`. No other `ud2` constant and no other exit syscall (`ti-sys _ 60`) exists under `lib/`. Rule E's `mach.chiral:294` is one reference in `x-guarded`, reached through `x-div-guarded` and `x-mod-guarded` (`:306`, `:312`) from `:374`, `:376` and also from the constant-divisor path at `:959`, `:985` (divisor 0): still one site.

⚑ 2026-11-19, design audit, citations fixed above: §1 read "in its 2026-10-01 widening that a class with no row is invisible to it (requirement 6, last block)"; the 2026-10-01 widening gates the gates, and the invisible-class note is the 2026-09-10 block at `docs/arcs/enforcement-arc.md:467-486`, which leaves the widening to class coverage an author call. §2 read `N76` "audited PASS at `4663d769`" and `tg-guard` at `:442`; `N76` was revisited at `aae5ed6f` and re-audited at `f1da8d75`, and `tg-guard` is decided at `enforcement-N76.md:290-293` (`:442` is a probe note). `E314`'s C3 owners cited `records/bounds-census.md:58-63`, which holds the tree ids; the owners are at `:51-55`.

⚑ 2026-11-19, design audit, question 1 settled. `N76`'s decision 10 (`docs/arcs/parts/enforcement-N76.md:426-553`, EN-101, re-audited `f1da8d75`) widened the test to `P` or `(is e PAT)`, recommended (a) above taken by revisit, so §1's form reads `(guard class T BODY [else V])` and the 4 constructor-match halts go through the one form: each is a pattern guard under `invariant`, kept on today's kernel, residue owned by `diagnostics/L9` until `L9` declares the class (`enforcement-N76.md:501-511`), where this design read `enforcement/N76`. The §2 sentence "the guard's `P` cannot carry them" (`:137`) is history. Moves are 29: 23 TAL onto `tg-guard`, 6 `lib/` onto `(guard ...)` (2 comparisons, 4 patterns); 3 x64 stay residue owned by `LE49`; `host-stop.chiral:86` excluded, owner `E257`. Question 7 gains `N76`'s option (`enforcement-N76.md:513-516`): the SPEC may have `fused-of` return its matched fields, deleting `emit-core.chiral:497`, `:498` by construction, which the census counts as moves. Question 8 gains `asm-reloc.chiral:88`'s message, which names the label `l`, an operand value decision 1 drops; whether an `invariant` line carries it is `L9`'s per-class line content (`enforcement-N76.md:516-519`).

⚑ 2026-11-19, design audit, Shape A: the walk's syntactic guard sites read `(guard ` forms only; `N76` makes a hand-written `case` with an `alarm` arm a guard (`enforcement-N76.md:228-229`, `:476`), so the walk also finds `alarm` and `recover` applications, else such a guard has a verdict row and no site and reddens as stale. Costs: `dsrc` lines arrive with `E361`'s landing (`docs/elements/specs/E210-gate-census-SPEC.md:325-327`), so the shape waits on `E361` as well as `E210`'s step. "Adds one more" discovery understated it: `E361` measured 123 MB per discovery and 11 in one process (`E361-refusal-sums-SPEC.md:84`, about 1.35 GB); this row adds a base walk and M1 to M9, about 10 more if each re-walks, past `E361`'s 2048 MB line, so the SPEC plans its mutants on `E210`'s `mjudge` child route (`E210-gate-census-SPEC.md:324`) and measures the contained peak. The fold still holds: the sources, the judge and `gj-residue` are shared, and Shape B's second walk costs the same memory in another process.

⚑ 2026-11-19, revisit against `E365`'s SPEC (`docs/elements/specs/E365-check-census-SPEC.md` §2, `d2f7ed5b`), EN-102. The edits above keep their line count. Each rule now states what a check is, a decision whose failing arm ends the process, and an ending holds no decision of its own; each is closed to a fixpoint. The counts follow from that and were not the test. Prior art: FD-137's Go `goPanicIndex` and Rust `panic_bounds_check` are straight-line routines with the compare at the caller (`records/findings.md:4473`); `grep -n -i 'noreturn\|never.return' records/findings.md` finds no source on whether a census attributes a check inside a never-returning routine to it or its caller, which joins §2's owed question.

⚑ 2026-11-19, EN-102, rule T. It read "a `TIFn` every path of which ends in the exit syscall (`ti-sys _ 231`) or a call to an ending". At HEAD that fixpoint takes `nb-cmd-child` (`lib/lowering/tal/sys.chiral:2736-2857`, every path ending in `nb-sys-exit-group` before its sentinel `ti-ret`), hides its five checks and makes the fork's child-arm call (`:3081`), which decides nothing, a site: 19 sites. A routine that decides is where checks are written, so an ending now holds no `ti-tcase`; the closure stays three and the sites 23. Rule T also reads `ti-calln` (`lib/lowering/tal/ir.chiral:27`, `:68`); none names an ending at HEAD.

⚑ 2026-11-19, EN-102, rule S. It read "a call of `halt` or `exit`", unclosed, 7 sites with `host-stop.chiral:86` among them, where question 2 defines a check as an ending reached from code that is not one. `host-stop` (`lib/evidence/host-stop.chiral:83-86`) holds no `case` and ends in `exit`, an ending by that definition, and an unclosed rule lets one `lib/` wrapper of `halt` hide every caller behind one site. Closed as T is, rule S reads 11: the 6 that move, `:86` inside the ending, and its five callers (`lib/evidence/gate-judge.chiral:173`, `:184`, `:203`; `lib/evidence/test-floor.chiral:157`, `:162`), each a host refusal received, excluded, owner `E257`. The moves stay 29; the total goes from 33 to 37.

⚑ 2026-11-19, EN-102, rule E. It read only the `ud2` pair in `lib/lowering/x64/`. `:741` rules one out-of-line routine per class with inline `ud2` eliminated, and `E176` fixes the stub `E250` and `E252` will emit as `mov edi, <code>` then a jump to the label `nb-bounds-fail` (`docs/elements/specs/E176-str-sub-bounds-SPEC.md:128-135`): a rule blind to that jump goes blind as the ruled shape lands. A trap now also holds an `a-rel` (`lib/lowering/mach/asm-reloc.chiral:29`) naming a rule T ending, read in `lib/lowering/mach/` beside `lib/lowering/x64/`, and holds no `case`, so such a reach written inline in a deciding def is a site where it stands. The closure is over aliases only (a parameterless `Bytes` def built of traps and literal bytes): a trap's bytes carry their own jump, so the def that splices one after its compare is where the check is written, and a closure over every referencing def would carry `mach.chiral:294` out to `op-div`'s table. No `a-rel` in either directory names an ending at HEAD (`x-fin`'s `"nb-arena-grow"`, `lib/lowering/x64/mach.chiral:566`, returns), so 3 sites. A trap that is the guard's own lowering is excluded, owner `lowering-and-emit/LE49`, as `host-stop` is `E257`'s.

⚑ 2026-11-19, EN-102, question 8. It read "a child-setup exit reads 127 to its parent". 5 of the 13 do (`sys.chiral:2752`, `:2803`, `:2815`, `:2843`, `:2855`); the 8 in `nb-spawn-in-pty` (`:879`, `:884`, `:889`, `:895`, `:901`, `:907`, `:911`, `:912`) exit with the failing call's return, as `nb-pool-create`'s `:1438`, `:1445`, `:1456` do. One status per class (`docs/arcs/diagnostics-arc.md:310`) cannot keep those 11; they stay residue owned by `diagnostics/L9`, whose roster row carries the note. `alarm` already names `Alarm`'s constructor (`lib/runtime/supervisor.chiral:39`): the walk counts a marker only where it resolves to `N76`'s, and the collision is noted in `N76`'s design.

⚑ 2026-11-19, `enforcement/N82`'s question 7 (`docs/arcs/parts/enforcement-N82.md:229`, `3caa8d08`), EN-103. The emitter's two no-default tails (`lib/lowering/mach/emit-core.chiral:482`, `:529`) return the scrutinee word today, reach no ending and are no site; the hole is `N82`'s. Once `N82` step 2 ends them through the `invariant` alarm, each is a check written by hand once, and the census lists it once at its definition site, never once per case the emitter writes: a rule T site if spelled as a literal `ti-call` in the tail's `TCode`, a rule E site if spelled as an `a-rel` to the routine's label, a kept guard if spelled through `tg-guard`. It is no move, being already `:741`'s out-of-line form, so it stays with reason "dead on every case the lowering covers after `N82` step 1; the floor under hand-written `TIFn`s and representation faults", owner `enforcement/N8`, whose call site for `covers-all?` (`lib/lowering/tal/check.chiral:303-307`) is the proof that would discharge it. `N82` step 2's commit adds the two entries, as question 5's `E176` commit does.

### What `:809`, `:810` and `:796` change

- **`:809` (a), out of the type:** the residue is the only record of a kept,
  unhandled guard, so its entries carry the whole claim; nothing here moves.
  The 2 moved source sites keep their `=>` types; relaxing a def to `->` is
  allowed and owed by no one. **(b), in the type:** every kept guard also
  shows in each reaching def's type; the census is unchanged and may add a
  row that every kept guard's def carries the alarm entry, one more mutant.
- **`:810` (a), every class:** handled guards appear in the view by class,
  with no entry, since the written fallback is the reason. **(b),
  recoverable classes only:** no handled verdict on a fatal class reaches the
  file, and the reader refuses one as a malformed row.
- **`:796`** touches the call-site half alone. (a) or (c) at zero: every
  call proven, so each primitive's parameters carry the refinement and the
  guard inside `str-sub`, `bslice` and `bget` is discharged by `N76`'s route
  (i), refined parameters; no entry here. (b): that inner guard is kept,
  with one entry here owned by `enforcement/N18`, and `E314`'s table plus
  `L7`'s owed table are the call-site residue.

⚑ 2026-11-19, design audit, what `:809` and `:810` change, with question 1 settled. Neither turns on the test kind (`docs/arcs/parts/enforcement-N76.md:520-534`). `:809` (b): the defs holding the 4 pattern guards are `=>` already (`resolve-label`, `emit-code`, `emit-jtb-bodies`), so (b) retypes none of the 6 moved source sites today; "may add a row" now reads M10 below, owed under (b) only. `:810` (b): the reader's refusal of a handled verdict on a fatal class reads `L9`'s recoverable flag, so the reader gains that input and R6 below, under (b) only; the 4 carry no `else`. Under (a) of each, nothing here changes. The shape, the rules, the residue and the moves are the same under every answer, so this design waits on neither; its build waits on `N76` built, and `N76`'s mint waits on `:809` (`enforcement-N76.md:564-565`), which is the only route either call reaches this row.

### Attack classes at the gate's position

The gate reads `N76`'s verdict file and the residue module. The residue is a
`.chiral` data module the judge imports, so only the verdict file is parsed
text. [[banks/attack-position]] "Shard 3, the gate log"
(`docs/banks/attack-position.md:351-365`, FD-220), each class and what holds
it at this reader:

| class | CWE | held by |
|---|---|---|
| a forged verdict row: a program under check prints one | 117 | construction: the front end reads the file the compiler writes at a path the front end names, never a program's stdout; `N76`'s writer, its §5 table (`docs/arcs/parts/enforcement-N76.md:415`) |
| one row read as two: a newline or return inside a field | 117, 93 | the reader refuses a line holding a control byte; fields are from closed alphabets (def name, ordinal, `L9` class, three verdicts) |
| a separator inside a field, a field missing or extra | 1286 | four fields, any other count refused |
| two rows for one (def, ordinal), or rows that disagree | 1288 | the reader refuses a second row per key |
| a truncated or interleaved row | 1286 | one writer per file; a row without its terminator refused |
| a row naming a site that no longer exists, or a guard with no row | 20 | the walk's syntactic guard sites against the rows: a row with no site reddens, a site with no row reads `kept` and needs an entry (fail closed) |
| no file read as no kept guard | 20 | a root whose closure holds a syntactic guard and has no file reddens; an empty file for it reddens |
| a file too large to read | 400 | the file is apart from program output; the reader bounds a row's length |
| a forged host stop: a subject prints `E257`'s sentinel as its last line | 117 | not at this reader: the verdict file carries no host stop, and the phase's own runs are judged by `E210`'s judge, whose witness reads a host stop only from exit 99 with the line (the shard's row) |

⚑ 2026-11-19, design audit: the table omitted the shard's forged-host-stop class (`docs/banks/attack-position.md`, Shard 3, second row); its row is added above, held outside this reader.

## 6. The mint packet

- **Elements:** one. The rule, the residue, the verdict reader and the moves
  constrain each other: each move makes an entry stale, each kept guard a
  move produces needs an entry, and the gate's mutants run against all
  three. The census and gate are step 1 and touch no compiler source; the
  moves are step 2.
- **Band:** `E184-E189` is the arc's block and all six are minted.
  **UNASSIGNED**: the next free number tree-wide
  (`docs/decisions/decision-lane-split.md:43-48`).
- **Blocking condition:** `N76` built (the row), `E210`'s Phase 161 step, and
  `E361`'s landing (the `dsrc` lines). The moves wait on `E176`'s routine and `diagnostics/L9`'s
  classes; a site without its class stays residue.
- **Gate (Phase 161, sketch for the SPEC):** R1 every site from rules E, T
  and S accounted, through `gj-residue`; R2 every kept guard has one entry
  and no discharged guard has one; R3 the derived ending closure and
  trap-constant set printed; R4 the verdict file's grammar, the table above;
  R5 handled guards by class in the view. Mutants, each run: M1 a kept guard
  replaced by its `BODY` in a scratch `lib/` (the guard's check deleted, the
  row's mutant), its entry stale; M2, M3, M4 a new `x-trap` reference, a new
  `ti-call` to `nb-arena-fail`, a new `halt`, each unlisted; M5 a new `TIFn`
  ending in `ti-sys _ 231` and called, which a fixed ending list would miss;
  M6 a new def holding `(b1 15) (b1 11)` and referenced; M7 an entry with no
  owner; M8 a deleted verdict file for a root holding a guard; M9 a program
  printing a verdict-shaped line, which must move nothing.
  ⚑ 2026-11-19, design audit: the blocking condition read "question 1 ruled", settled by `N76` decision 10, and lacked `E361`'s `dsrc` lines, which Shape A reads. M1 targets a predicate guard: a pattern guard's `BODY` needs `PAT`'s binders, and its deletion leaves a one-arm case the loader refuses unless the type has one constructor (`enforcement-N76.md:437`, a2), which `N76`'s own phase gates. Conditional rows: R6, under `:810` (b) only, a handled verdict on a class `L9` declares fatal refused by the reader; M10, under `:809` (b) only, a kept guard's reaching def with its alarm entry dropped, refused. The mutants run on `E210`'s `mjudge` child route where the peak needs it (Shape A's note).
- **Catalog row:**
  `| E<NN> | **Every run-time safety check through the guard**: gc-checks in E210's walk finds every check written by hand, an ending reached from code that is not one, at three levels (x64 and mach references to a trap, a ud2 constant or a jump to an ending's label; TAL calls into the exit closure; lib/ calls into the source ending closure), and reads N76's verdict file; each site moved onto the guard, or listed in tools/test/census/hand-checks.chiral with reason and owner, every kept guard with an entry per :762; Phase 161 blocks on an unlisted site, a stale or unowned entry and a deleted guard. The 23 TAL and 6 lib/ sites (4 as pattern guards) move under L9's classes | law | Go's and Rust's one out-of-line check routine (FD-137); a halting check counted as enforcement (FD-63) | PAPER | records/author-calls.md:762's direction, traps proved in one place, and its residue; docs/decisions/decision-census-gates.md; E314 holds the call sites, E198 the clamps | SH |`
- **Ledger row** (`docs/elements/ledger.md`, the section with a Cites column):
  `| E<NN> | check-census | design | every run-time safety check through N76's guard: rules E, T, S over E210's walk, N76's verdict file read under Shard 3's gate-log rows, hand-checks.chiral residue with moved, residue and excluded accounts, kept guards entered per :762, Phase 161 rows and mutants M1 to M9, then 29 sites moved onto tg-guard and guard | enforcement/N77, records/author-calls.md:762, docs/decisions/decision-census-gates.md, E210, E314, E198 | SH |`
- **Size:** about 9 files and 650 lines. Step 1: `gc-checks` with the two
  fixpoints and three rules (~150 L, against `E361`'s `gc-discover`); the
  verdict reader (~60 L, eight grammar rows); the judge's third input and
  view lines in `prog/gate-census.chiral` (~80 L); the front end's verdict
  files (~30 L shell); `tools/test/census/hand-checks.chiral` (~45 entries,
  ~60 L); nine mutant samples (~90 L). Step 2: 23 TAL sites onto `tg-guard`
  in `lib/lowering/tal/sys.chiral` (~5 L changed each, ~120 L) and 2 source
  sites (~10 L), with their entries deleted. The basis: `E198`'s judge and
  residue estimate (`docs/elements/specs/E198-bounds-census-SPEC.md:210-211`)
  less the front end Phase 161 already has.
  ⚑ 2026-11-19, design audit: step 2 read 2 source sites; with the 4 pattern guards it is 6 (~30 L, the 4 each a `case` rewritten as `(guard invariant (is e PAT) …)`), the walk's marker sites and R6, M10 add ~20 L, so about 9 files and 690 lines. The catalog row read "23 TAL and 2 lib/ sites", the ledger row "25 sites"; both now read 29.
- **Related:** [[arcs/parts/enforcement-N76]], [[arcs/enforcement-arc]],
  [[decisions/decision-census-gates]], [[banks/attack-position]],
  `E314`, `E198`, `E210`, `E361`, `E176`, `E257`, `diagnostics/L7`,
  `diagnostics/L9`, `lowering-and-emit/LE49`, `enforcement/N18`.

### NEEDS-AUTHOR, carried out of the run

- **Q1.** Settled 2026-11-19 by `N76`'s revisit (EN-101, decision 10, re-audited `f1da8d75`): (a), the pattern guard `(guard class (is e PAT) BODY [else V])`; the 4 are kept pattern guards under `invariant`, residue owned by `diagnostics/L9` until it declares the class. Nothing is carried.
- `:809`, `:810`, `:796` are `N76`'s and `N18`'s; this design works under
  every answer, as stated in §5, and reaches them only through `N76` built.

⚑ 2026-11-19, design audit: Q1 read NEEDS-AUTHOR, recommended (a), until 2026-11-19; it is now settled by the revisit above and this section carries no open question.
