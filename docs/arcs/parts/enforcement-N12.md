---
row: enforcement/N12
arc: enforcement
title: the TFn census as a gate: fold `ck-prog` over every emitted TFn and report accept, reject and the four reject classes. Three record rows rest on this number. The instrument that still cannot be re-run is `ck-prog`, which has zero call sites anywhere under `lib/` or `prog/`, so the four reject classes stay un-taken. The `ck-fn` half does re-run: `prog/optimizer-census.prog` under `tools/test/opt-census.sh` reads `census tfns=1548 ok=1517 err=31`, measured 2026-09-08 at `38ecdba`. It reads 1582/1550/32 before that date, over a blob that still carried `check.chiral`; PRB-70's ruling took the module out of the compiler closure and the probe imports it directly now. ⚑ It became buildable when E154's eleven collisions were prefixed away: measured 2026-09-06, **zero** names in `lowering/tal/check` collide with any module under `lib/`, so a probe imports the real checker instead of keeping a copy
kind: tool
origin: connect
req: 3
status: audited
updated: 2026-11-18
---

# enforcement/N12: the TFn census as a gate

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** `ck-prog` gets a call site over the program the compiler ships,
  for every compile root in the tree, and a native gate reads its verdict on
  every suite run: accept, reject, and the reject classes by message. ⚑ Until
  2026-11-18 this section read that gate as requirement 2's remaining half,
  *"The typed-assembly floor runs on the shipping path"*; §5 question 9 moved it.
- **Serves:** requirement 3 of [[arcs/enforcement-arc]], *"The check agrees with
  the compiler it checks"* (`docs/arcs/enforcement-arc.md:126`). Every TFn the
  compiler ships accepted by `ck-prog`, or listed with a reason and an owner, is that agreement measured.
  Requirement 2 and `N8` owe `ck-prog` on every shipping compile, outside this row (`records/author-calls.md:120`).
- **Goal:** [[goals/enforcement]], condition 3 (`docs/goals/enforcement.md:46-51`), whose row list names `N12`.

## 2. What the tree holds

Readings 1 to 5 were measured 2026-09-29 at `ebe9757` and stand as dated facts. Readings 6 to 9 are
2026-11-18 at `d103262b`, committed `bin/chirality-bin` `e6a7a6cb…`, each step under `tools/contain/contain.sh -m 1536`, unlimited stack.

- **Bank:** [[banks/verification]] shard 2, `preserve-check`, homes the checker:
  `ck-fn` and `ck-prog` at `lib/lowering/tal/check.chiral:346`, `:367`
  (`docs/banks/verification.md:126-135`), built, run by no shipping compile,
  and reached in gates only. The shard names no instrument over compiler output
  beyond `opt-census`'s figure. [[banks/erasure]] covers the erase step the
  subject passes through (`docs/banks/erasure.md:174-180`). The concept is one
  checker entry and one census, both located below, so no new bank is built.

| what exists | where | rung | reached by |
|---|---|---|---|
| `ck-fn`, one TFn under a given `CEnv`; refuses a TFn that declares no result (`E263`) | `lib/lowering/tal/check.chiral:345-349` | IMPLEMENTED | `prog/optimizer-census.prog:78` (`re-check`) |
| `prog-fns`, the signature table read off the program's own TFns | `lib/lowering/tal/check.chiral:351-356` | IMPLEMENTED | `ck-prog` alone |
| `ck-fns`, a fold that stops at the first refusing TFn | `lib/lowering/tal/check.chiral:357-363` | IMPLEMENTED | `ck-prog` alone |
| `ck-prog`, `(-> CEnv Prog TckR)`: replaces `cenv0`'s fns field with `prog-fns`, then `ck-fns` | `lib/lowering/tal/check.chiral:364-370` | SEEDED | no committed caller. The revisit's scratch probe called it once (`:304-309` below) |
| fail-fast inside one TFn, `ck-instrs` | `lib/lowering/tal/check.chiral:281-286` | IMPLEMENTED | PRB-73, FD-14 |
| the shipped pre-erase program: `lower-pool` folds each TFn (`opt-tfns`, `lib/lowering/compile-back.chiral:251-254`) and runs `filter-erasable` (`:262`); `prune-fix` (`:217-223`) then leaves the shipped `(TFn, NFn)` pairs | `lower-pool` `:256-275`; `back-program-x` `:432-450`, its `br-ok` at `:445` | ENFORCED | `ca-round` (`lib/lowering/compile-all.chiral:33-64`), which `prog/compiler.prog:18` reaches through `compile-all` on every compile |
| the census root: replicates `lower-defs`' per-def loop as `cen-defs` under the `def-sigs` `CEnv`, runs `ck-fn` folded and un-folded, prints `census`, `class` and `err` lines, asserts nothing | `prog/optimizer-census.prog:153-163`, `:204-225`; the no-judging rule at `:24-28` | IMPLEMENTED | `tools/test/opt-census.sh`; compiled as a Phase 7 root |
| the census gate: four rows R1 to R4 on exact pins, mutants M3 to M6, judged in bash | `tools/test/opt-census.sh:143-149` pins, `:260-305` mutants | SEEDED | nobody: no `run_phase` line (PRB-226); `tools/test/census/gate-reach.chiral:56` lists it declared out, owner `N39` |

**Reading 1. The committed gate is red at HEAD and nobody saw.**
`bash tools/test/opt-census.sh` exits 1 in 1.8 s:
`line bad bad ok ok census=1551/1520/31 cls=1`,
`opt-census: 2 passed, 2 failed, 4 mutants unmeasured`. R1 and R2 fail on
exact pins, `defs=1519` and `tfns=1549` against `defs=1521` and `tfns=1551`
today. R3 and R4 hold. The gate is held out of dispatch, so the drift between
2026-09-08 and today reddened nothing.

**Reading 2. The 31 refusals belong to the instrument's `CEnv`.** A scratch
probe (the census root plus four tallies, built from the tracked `lib/` and run
over the compiler's own blob of 851,722 B) reads:

| subject | `CEnv` fns | tfns | ok | err | classes |
|---|---|---|---|---|---|
| every folded TFn, pre-prune | `def-sigs` (what `opt-census` uses) | 1551 | 1520 | 31 | `call: unknown tal function` ×31, first `bput-u8` |
| every folded TFn, pre-prune | `prog-fns` (what `ck-prog` uses) | 1551 | 1549 | 2 | `call: unknown tal function` ×2, `$apply6` → `mach-galo`, `$apply5` → `mach-gbnw` |
| every un-folded TFn, pre-prune | `prog-fns` | 1551 | 1549 | 2 | same two |
| the shipped program, after `filter-erasable` and `prune-fix` | `prog-fns` | 1549 | 1549 | **0** | none |
| `ck-prog` over the shipped program | its own | | | | **`ok`** |

`prune-fix` removes exactly `$apply5` and `$apply6` (the name sets differ in
those two and no other), because their callees are among the ten skipped defs.
So `ck-prog` accepts all 1,549 TFns the compiler ships. The `<name>$0`
refusals `opt-census.sh` R3 pins exist because `def-sigs` never carries an
outlined block's signature, and `ck-prog` never consults `def-sigs`: it reads
every signature off the TFns themselves. The three TFns PRB-43 and PRB-73 name
as hidden behind that refusal, `$apply4`, `emit-code` and `emit-args-res`, are
in the shipped set and accept.

**Reading 3. The census reddens on a compiler defect.** The same probe built
from a scratch `lib/` carrying `opt-census.sh`'s M4 (`fold` annotates its
constant `(tt-str)`) reads, over the shipped program, `tfns=1549 ok=1535
err=14` in two classes, `argument arity or type mismatch` ×10 (first
`x-add-rsp`) and `ret: type does not match declared return` ×4 (first
`pow2-k`), and `ck-prog err argument arity or type mismatch`.

**Reading 4. Every root's program passes too.** The probe run
over all 99 `compile-main` roots `run-tests.sh:175-176` enumerates: 97 read
`err=0` and `ck-prog ok`, **38,333 TFns** in all; the two others are
`front-error` and are Phase 7's own `KNOWN_FAIL`
(`tools/test/run-tests.sh:173`). 23 s wall for 99 blob assemblies and four
tallies each.

**Reading 5. Cost against a self-compile.** Self-compile of the same blob:
0.81 s wall, 385 MB max RSS (the dispatch's 0.78 s and 394 MB reproduce within
noise). Building the census root: 0.45 s, 223 MB. Running it over the compiler
blob: 0.66 s and 215 MB with two tallies, 0.89 s and 341 MB with four.
`opt-census.sh` measured 7 s with four mutants at `38ecdba`
(`docs/arcs/enforcement-arc.md:310`).

**The "four reject classes" no longer exist.** PRB-38
(`records/lenses/problems.md:525`) re-measured on 2026-09-06 that `ret`,
`con`, `case on non-data register` and `argument arity` stopped reproducing
after `ddfbc27`, and PRB-73 (`:1025`) corrected the row's own claim on
2026-09-08. The three record rows resting on this number are PRB-38, PRB-43
(`:598`) and PRB-73, all `owner: enforcement/N12`; PRB-69 (`:969`) names the
row for its evidence census too.

**Siblings.** `enforcement/N8` owes `ck-prog` on every shipping compile in a checker process
of its own (`docs/decisions/decision-floor-check-per-compile.md:33-37`), and §6(a) of that
note leaves open what that checker reads (`:159-168`); this row checks a corpus and settles
neither. `enforcement/N7` keeps the per-rewrite re-check (`:184-189`). `enforcement/N10` is
built as `E208`, the judge floor every new gate stands on
(`records/author-calls.md:545-546`). `enforcement/N14` is `E332`, the peel census before
lowering; `enforcement/N24` is `E333`, fold's arms checked by value against the emitted
instruction. `N23` and `N24` judge values; this row judges target types under `ck-prog`, and
no sibling covers that. `enforcement/N41` compares each TFn's own signature against its source signature, which `prog-fns` trusts. `enforcement/N86` gives `N23`'s evaluator a crossing model; `ck-instr` types a crossing as an `i-prim` against its prim signature (`lib/lowering/tal/check.chiral:252-255`), so an effectful TFn is judged here and is not read vacuous.

**Reading 6. The committed census at HEAD.** `lib/` is unchanged since `cec62520`, so the revisit's reading holds
(`:299-303` below): `census tfns=2045 ok=1984 err=61 defs=1975 skipped=4 unfolded-ok=1984`, one class,
`call: unknown tal function` ×61, each the TFn's own `<name>$0`: the `def-sigs` `CEnv` again, as in Reading 2.

**Reading 7. Round one through the compiler's own functions, over every root.** A scratch root (77 lines): `compile-front`,
then `lower-pool` and `prune-fix` with the inputs `back-program-x` builds (`lib/lowering/compile-back.chiral:432-445`),
`ck-fn` on every shipped TFn under `ck-prog`'s own `CEnv`, `ck-prog` itself, then a subject witness: `emit-elf-m` over
its own `fp-nfns`, compared byte for byte with `compile-all`'s output for the same source in the same process. Over
`prog/compiler.prog`'s blob: `tfns=2045 ok=2045 err=0 pool=2045 defs=1975 ck-prog=ok subject=same bytes=2118008`, the
promoted binary's size; build 4.4 s at 668 MB, run 7.5 s at 1,239 MB. Over all 473 `compile-main` roots under `prog/` and
`tools/test/samples/` (`E332`'s population), 356 s wall: 129 stop at the front, 344 lower, **91,834 TFns, every one
accepted, `ck-prog ok` on all 344**; 37 roots' pools exceed their shipped sets. The witness reads `same` on 302 and
`both-refuse` on 36, and **differs on 6**: `tools/test/samples/e256_callee_fails.prog`, `e256_exact_out`,
`e256_lam_names_refused`, `e256_shared`, `e256_through_disp` and `e256_unreached_arm`, whose round one does not emit.

**Reading 8. The rounds followed.** `ca-round` re-enters when the program does not emit and `back-program-x` names a
dispatcher arm not yet excluded (`lib/lowering/compile-all.chiral:33-64`). The same root with that loop (107 lines:
`front-round`, `back-program-x` for the arms, `exn-new`, `exn-count`) reads the six at rounds 2, 2, 3, 2, 2, 2, every
witness `same`, every TFn accepted. Over all 473, 327 s wall at 1,324 MB peak: 129 stop at the front, 344 lower, 335 at round one, 8 at round two, 1 at round three; **91,882 TFns, every one accepted, `ck-prog ok` on all 344**; the witness `same` on 308 and `both-refuse` on 36, none differing. Twenty roots that embed the compiler take 158 s of the 247 s spent inside census runs.

**Reading 9. The mutants, trialled once each.** Each over a scratch copy, with the root printing each round's verdict before it emits, since `emit-elf-m` aborts the process on an unknown label (111 lines). CM1, `fold`'s constant typed `(tt-str)` (`lib/lowering/upper/optimize.chiral:90`), on the compiler: `tfns=2045 ok=2031 err=14`, `argument arity or type mismatch` ×10 (first `x-add-rsp`) and `ret: type does not match declared return` ×4, `ck-prog=err`, then the emit aborts (`asm: unknown label $lit50176`, exit 1): Reading 3 again. CM2, `back-program-x`'s shipped list reversed (`lib/lowering/compile-back.chiral:445`): `subject=differs` at equal length on `prog/compiler.prog`, `prog/resolve.prog` and `e256_exact_out`, every TFn accepted. CM3, the census reading the pool: on `prog/resolve.prog` `tfns=122 ok=120`, two `call: unknown tal function` (`list-dedup-adj`, `ms-sort-n`), `ck-prog=err`, then the emit aborts. CM4, the tally accepting everything over CM1's `lib/`: zero refusals beside `ck-prog=err`. M0 and RM1 to RM4 were not trialled; the RM rows exercise `gj-residue`'s four findings, which Phase 41 already gates.

**Neighbours.** `E332` (`docs/elements/specs/E332-peel-census-SPEC.md:23-47`, `:283-377`) is the form: two roots, a census built by `$CC` as a program under test and a judge that imports no `lowering/` module and runs
it as a child per root (`:52-54`), sites keyed by owner module and name through `evidence/blob-owner` (`:62`), the population above (`:63`), witness-written `CR-<n>` readings (`:64`), a front end that judges nothing.
Its §5 leaves `opt-census` to the re-pin in that form (`:439-446`). `E333` (`docs/elements/specs/E333-fold-rules-SPEC.md:24-36`) checks fold's arms by value; a mistyped constant with the right value is a type-grade
defect, and this census names its refused TFns and class before the emit (Reading 3); CM1's constant also aborts the emit (Reading 9), so a gate that compiles a folded constant reddens on that one too. PRB-226 (`records/lenses/problems.md:2963-2970`) names this row owner of the `opt-census` re-pin, `N7` until `d0288533`; the arc's residue items 34 and 47 name this row
(`docs/arcs/enforcement-arc.md:923`, `:936`). `tools/test/census/gate-reach.chiral:56` lists the script for `N39`'s port; under `records/author-calls.md:546` a gate this row ships is native from its first commit.
`E280` threads a pass set through `ca-round`, `back-program-x` and `lower-pool`, and `E264`, `E296`, `E318` and `E321` run on the typed pool after `prune-fix` (`docs/elements/ledger.md:517`, `:533`, `:549`, `:571`, `:574`), and `lowering-and-emit/LE30` prunes by reach before lowering: each moves the shipped program.

**Prior art.** FD-20: a target checker runs apart from its producer (TALTR:54, NECTHESIS:2159). FD-55 §4: Alive2 runs over LLVM's unit tests, a corpus gate outside the shipping compile. FD-200: Core Lint, FLINT and
MLton re-type each pass behind a flag; translation validation re-checks each run at two to four times the cost. FD-32: strict expected failure (LLVM lit's XPASS, pytest's strict xfail) fails a run whose listed failure is gone, the residue file's stale-entry rule. Suppression baselines in static analysers stay owed to a `research` run, as `E332` records.

## 3. The delta

1. **`ck-prog` has no committed call site** (§2 table), and the committed census folds `ck-fn` under a `CEnv` the
   compiler never builds for checking (Readings 2 and 6).
2. **No gate runs.** `opt-census.sh` is undispatched and red on exact pins (PRB-226), judged in bash, which
   `records/author-calls.md:546` no longer admits.
3. **A census that recomputes the subject needs a witness.** `cen-defs` drifted once (Reading 2); round one alone misses
   six shipped programs today (Reading 7); the queued passes move the subject again (Neighbours).
4. **The subject is one program.** Reading 8 takes every root in 327 s; no phase does today.

Nothing in `lib/` is missing: every function the census calls exists and a `prog/` root calls it (Readings 7, 8).
**Verdict:** a real delta: a census root, a native judge, a residue file and a phase, with `opt-census` retired into them.

## 4. The shapes

The gate's form is settled by the tree and is no shape here: a native judge on `E208`'s floor (`records/author-calls.md:545-547`),
a residue file under [[decisions/decision-census-gates]], `E332`'s layout. The fork is how the census reads the shipped program.

- **Shape A, round one, witnessed.** Reading 7's root. *Costs:* six `subject` sites at HEAD, listed for `LE33`, whose
  shipped programs go unchecked. *Forbids:* an unseen divergence; it leaves the six unexamined by design.
- **Shape B, the rounds followed, witnessed.** Reading 8's root: `ca-round`'s control repeated over the compiler's own
  functions, the bytes compared per root, a differing root a `subject` site. *Costs:* a second compile per root and 25
  lines of control that track `ca-round`, guarded by the witness. *Forbids:* a census reading a program other than the one that ships, on any root, unseen.
- **Shape C, `lowering-and-emit/LE33` first:** one compiler entry returns the shipped program from the run that emits it.
  *Costs:* an edit inside the compiler closure and its BUILD RULE, another lane's open row. *Forbids:* drift by construction.
- **Shape D, the compiler writes its TAL program as an artifact** the census parses, the first form of
  `docs/decisions/decision-floor-check-per-compile.md:160-168`. *Costs:* a printer in the closure, a parser outside, the
  per-compile checker's input, which is `N8`'s to design. *Forbids:* any recomputation.

## 5. The call

- **Chosen: Shape B.** It checks every shipped program today through the compiler's own functions and turns any parting
  into a blocking site. A leaves six unexamined while B costs 25 lines. C's guard is `LE33`'s and stays that row's; D is `N8`'s.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Which `CEnv` the census uses | **RESOLVED → `ck-prog`'s own, `prog-fns` over the shipped program** | `lib/lowering/tal/check.chiral:364-370` defines it that way. Readings 2 and 7 |
| 2 | Which TFns are the subject | **RESOLVED → the TFns of the pairs `prune-fix` leaves in the round that emits, witnessed per root by bytes** | §4 Shape B, Reading 8. The witness binds the checked TFns to the bytes they erase to, against the `compile-all` built into the census from the `lib/` under test: equal to `$CC`'s output where `$CC` is built from that `lib/`, and blind to a TFn difference erasure drops |
| 3 | The four reject classes | **RESOLVED → a class histogram by message, whatever classes appear** | PRB-38 measured the four gone; PRB-73 corrected the claim |
| 4 | Fail-fast inside a TFn (PRB-73) | **DEFERRED → PRB-73** | at zero refusals there is no first refusal to hide behind (Reading 8); the fork returns when one does |
| 5 | Where the check runs | **RESOLVED → a gate outside the closure** | PRB-70 (`records/lenses/problems.md:987`) |
| 6 | Phase number | **RESOLVED → the first free at build time** | `tools/test/run-tests.sh:357-360` at HEAD, ruled 2026-09-06; SPECs claim 130 to 138 today |
| 7 | The judge | **RESOLVED → a native judge on `E208`'s floor, the census a second root it runs per root** | `records/author-calls.md:545`, `:546`, `:547`; `E332`'s two-root form (`docs/elements/specs/E332-peel-census-SPEC.md:52-53`) |
| 8 | Pins: the invariant or the counts whole | **RESOLVED → neither: every refused TFn and every `subject` site fixed or listed with reason and owner; the gate blocks on unlisted, stale and unowned** | ruled 2026-10-03, `records/author-calls.md:551`; [[decisions/decision-census-gates]]. Counts are printed and dated in `records/census-readings.md` |
| 9 | Does this gate discharge `N8`'s *"call site `ck-prog` has never had"* | **RESOLVED → no; dissolved 2026-09-29. `req: 3` alone** | `records/author-calls.md:120`; `docs/decisions/decision-floor-check-per-compile.md:33-37`, §6(f). The roster `req` cell reads `3` since `d0288533` |
| 10 | The un-folded comparison (`unfolded-ok`) | **RESOLVED → out of this census; `N7`'s** | whether the fold costs acceptances is the per-rewrite re-check, `docs/decisions/decision-floor-check-per-compile.md:184-189`; taking it needs a replica of `lower-pool` without `opt-tfns` |
| 11 | A site's key | **RESOLVED → `tfn <owner> <name> <message>` and `subject <root>`, owner by `evidence/blob-owner`; `<name>$<k>` takes `<name>`'s owner, a generated name the root's path; the line printed in the view** | [[decisions/decision-census-gates]] wants a site re-findable; a line moves on every edit, so `E332` keys on owner and name (`docs/elements/specs/E332-peel-census-SPEC.md:62`) |
| 12 | The old pair | **RESOLVED → `prog/optimizer-census.prog` and `tools/test/opt-census.sh` deleted in the build; `Checked` and `re-check` move whole into the new census as its per-TFn verdict, so `tools/test/diag.sh:250`'s row repoints its path; the `gate-reach` entry deleted as stale** | `records/author-calls.md:546`: no gate in shell, and the port of a declared-out script is the row that owns it (items 34 and 47). The diag row's invariant, a sum outside E157's widening keeps its `Str` payload, moves with the sum |
| 13 | A root whose compile refuses (`both-refuse`) | **RESOLVED → the TFns of its last round are still checked and their sites count; it ships nothing, so `subject` is not a site** | requirement 3 reads the checker against what the compiler builds; Reading 8 counts these roots. No witness binds such a root's last round to `compile-all`'s: three of the 36 refuse at round two (`e256_chain_blame`, `e256_dispatch_args`, `e258/v_variable_block`), and the census reaches that round by its own copy of `ca-round`'s control |
| 14 | Order of the census's output | **RESOLVED → each round's verdict and sites printed before that round emits; the judge reads the last round** | `emit-elf-m` aborts the process on an unknown label (Reading 9), so a verdict printed after it would be lost on exactly the defects the census exists for |

## 6. The mint packet

- **Elements:** one. The census prints what the judge accounts, the residue names what the census finds, and the mutants grade all three. **Band:** `E184-E189` is spent and bands are advisory since 2026-09-06 (`docs/decisions/decision-lane-split.md:31-35`, `:40`); the next free number tree-wide, which `pack.py --mint` computes. **Related:** `N7`, `N8`, `N14` (`E332`), `N23`, `N24` (`E333`), `N39`, `N41`, `N86`, `lowering-and-emit/LE33`; PRB-38, PRB-43, PRB-69, PRB-70, PRB-73, PRB-226; FD-14, FD-20, FD-32, FD-55, FD-200; EN-24, EN-25, EN-86.
- **Catalog row:** `| E<NN> | **The TFn census as a gate: `ck-prog` over the program the compiler ships, every compile root, each refused TFn accounted.** `prog/tfn-census.prog` follows ca-round's rounds through front-round, lower-pool, prune-fix and back-program-x, runs ck-fn per shipped TFn under ck-prog's own CEnv and ck-prog itself, and proves its subject by emitting it and comparing the bytes with compile-all's output for the same source; a native judge on E208's floor runs it over every compile-main root and blocks on any refused TFn or differing subject the residue file does not list with reason and owner, on a stale entry and on an unowned one, with readings written by a witness. Retires opt-census. Measured 2026-11-18: 473 roots, 344 lowered, 91,882 TFns all accepted and ck-prog ok on all 344, the witness agreeing on every root, six roots shipped from round two or three and three more refused at round two; the 61 refusals opt-census pins are its own def-sigs CEnv | Not built. No lib/ file changes | OURS (prog/optimizer-census.prog, tools/test/opt-census.sh, E332's form); TAL program typing (PAPER, FD-14); a target checker apart from its producer (PAPER, FD-20) | SH |`
- **Ledger row:** `| E<NN> | tfn-census | design | **ck-prog's first committed call site: the census gate over every shipped program.** Census root following ca-round's rounds, native judge, residue file, phase; subject witnessed by bytes against compile-all; opt-census and its gate-reach entry retired. Answers PRB-38, PRB-43, PRB-73 and PRB-226 | enforcement/N12 | SH |`
- **The gate's rows**, pinned on what each must change, every other figure printed:

  | row | checks | red when |
  |---|---|---|
  | F1 | every root resolved, every census run exited 0 and ended with its `subject` line | a root did not resolve, a run timed out, aborted or was signalled before `subject` |
  | A1 | per root, `ck-prog`'s verdict agrees with the per-TFn tally: `ok` iff zero refusals | a verdict the tally contradicts |
  | G1 | `gj-residue` over every `tfn` and `subject` site | an unlisted site, a stale entry, an entry with no reason or no owner |
  | M0 | a census over an unedited scratch `lib/`, over the mutant subset (`prog/compiler.prog`, `prog/resolve.prog`, `e256_exact_out`, Reading 9's three) | its sites or summary differ from the base run's |
  | CM1 | `fold` annotates its constant `(tt-str)` (`lib/lowering/upper/optimize.chiral:90`), Reading 3's mutant | no `tfn` site added on `prog/compiler.prog`, or `ck-prog=ok` there. Trial: 14 in two classes |
  | CM2 | `back-program-x`'s `br-ok` alone reverses the shipped list (`lib/lowering/compile-back.chiral:445`), so `compile-all` ships what the census does not read | a subset root without a `subject` site, or a `tfn` site moved. Trial: three of three |
  | CM3 | the census source checks and emits the pool before `prune-fix`, Reading 2's defect | no `tfn` site added on `prog/resolve.prog`. Trial: two |
  | CM4 | the census source's tally answers accept, over CM1's `lib/` | A1 stays green |
  | RM1-4 | the residue less an entry, plus a phantom, a reason emptied, an owner emptied, in memory | not exactly one `gj-unlisted`, `gj-stale`, `gj-unreasoned`, `gj-unowned` |

- **Size and closure.** Basis: `E332`'s Step 2 (`docs/elements/specs/E332-peel-census-SPEC.md:270-271`, `:371-374`) and Reading 8's 107-line probe. L.

  | file | change | lines | inside `prog/compiler.prog`'s closure |
  |---|---|---|---|
  | `prog/tfn-census.prog`; `tools/test/census/tfn-residue.chiral` | new: the census, site keys through `evidence/blob-owner`, class lines; the residue, empty at the base (Reading 8), with its header | 200 to 260; 30 to 50 | no, roots nothing in the closure imports |
  | `prog/gate-tfn-census.chiral`, `tools/test/tfn-census.sh` | new: the judge (no `lowering/` import) and the front end | 450 to 550, 120 to 150 | no |
  | `prog/optimizer-census.prog`, `tools/test/opt-census.sh`, `gate-reach.chiral:56` | deleted | -225, -307, -1 | no |
  | `tools/test/run-tests.sh`; `tools/test/diag.sh:250`, `:268-279`; `prog/shape-census.prog:8`, `:14`, `tools/test/shape-census.sh:11`, `prog/e259-region-buffer.prog:29` | one `run_phase` line and its comment; the `Checked` row's path and its comment; comments citing the old root, repointed, `tools/test/samples/e284/op-probe.prog:20` among them; the sha256 pins over `diag.sh` and the cascade behind it (`diag.sh -> doc.sh -> row.sh -> face.sh -> render-doc.sh -> pretty.sh`, `tools/test/pretty.sh:462-474`) at `doc.sh:593`, `row.sh:661-664`, `face.sh:542-546`, `render-doc.sh:504-507` and `pretty.sh:478-482`, re-taken in the commit that edits `diag.sh` | +2; about 7; about 5; about 15 | no |

## Residue

### Needed and unrostered

Grepped 2026-11-18 over every `docs/arcs/*-arc.md` roster for `optimizer-census`, `opt-census`, `tfn-census`, `prune-fix`,
`def-sigs`, `pre-erase` and `replica`: the hits are `emitted-speed/X9`, `substrate-floor/SU8`, `enforcement/N12`, `N23`, `N41`
and `lowering-and-emit/LE4`, `LE27`, `LE30`, `LE33`. The first two rows below are rostered since 2026-09-29, as `LE33` and `N41`;
they keep their lines because four files cite them and stay residue of this design, outside its element. No hit holds
another row below. This element absorbs `opt-census.sh`'s registration and mutants (the arc's residue items 34 and 47,
`docs/arcs/enforcement-arc.md:923`, `:936`), so neither is a row here, and it deletes the `gate-reach` entry that listed
the script for `N39`.

| needed | evidence | arc it belongs to |
|---|---|---|
| one compiler function returning the shipped pre-erase program, called by `back-program` and by every census root, so a census cannot measure a stale copy of the loop | `prog/optimizer-census.prog:153-163` copies `lower-defs`; Reading 2's two TFns that never ship. Rostered: `lowering-and-emit/LE33`. Shape B's witness turns a divergence into a site and keeps this row wanted | lowering-and-emit; inside the closure, BUILD RULE |
| each TFn's own signature, which `prog-fns` trusts, checked equal to the source-declared signature `def-sigs` holds for the same name. Unmeasured | `lib/lowering/tal/check.chiral:351-356`; `def-sigs` at `lib/lowering/compile-back.chiral:84-87`. Rostered: `enforcement/N41` | enforcement, requirement 2 |
| PRB-226's owner moved from `N7` to this row, and the roster `req` cell from `2, 3` to `3` | `records/lenses/problems.md:2970`; `docs/arcs/enforcement-arc.md:566` | clerical, the orchestrating session; both done at `d0288533` |
| `E332` and this census each lower every root once per suite run, this one in 327 s (Reading 8), most of it on twenty roots that embed the compiler | Reading 8; `docs/elements/specs/E332-peel-census-SPEC.md:283-301` | enforcement, a budget row if the suite's time is ever gated |

### Drift against the brief, the row and the tree

- The roster title's "four reject classes" and `1548/1517/31` are 2026-09-08 readings (§2, PRB-38, Reading 6).
- `docs/arcs/enforcement-arc.md:102-103` reads that the `CEnv`-plumbing gap
  stands between the tree and `ck-prog`; Readings 2, 7 and 8 measure
  `ck-prog` accepting the shipped program, and the gap is the census's own `CEnv`.
- `docs/banks/verification.md:132-133` reads `ck-fn` *"accepting 1,928
  of 1,984"*; the committed census reads 1,984 of 2,045 under `def-sigs`
  and the shipped program 2,045 of 2,045 under `prog-fns` (Readings 6, 7).
- `records/lenses/problems.md` PRB rows at `:535` and
  `:607` cite `opt-census.sh` as passing (PRB-226).
- `docs/elements/ledger.md:135` (`E17`) still
  reads *"Wired 2026-09-05"*, cut at `b613a8f`.
- `lib/lowering/compile-back.chiral:248-249` and
  `lib/lowering/upper/optimize.chiral:26-27` name `opt-census.sh` as the running
  census. Both go stale with the deletion and sit inside the closure, left for the next build that touches each file.

## ⚑ Revisit 2026-11-18 (EN-86): REOPEN, kept as the revisit wrote it; the re-design above answers it

The frontmatter read `status: blocked` until 2026-11-18, on §5 questions 8 and
9. Both are settled and no NEEDS-AUTHOR remains, so it reads `draft`. The body
above is left as written on 2026-09-29; what fell is listed here, and the
`element-design` re-run rewrites §1 and §4 to §6 from it.

**The trigger.** `records/author-calls.md:116`, cited at §5 question 9 (`:198`)
as the value-check twin. At HEAD `cec62520` that line is the egress row: the
value-check row sits at `:117` since a row was inserted above it at `9a9b047b`.
It was ruled 2026-09-29: *"Gate now plus a check inside every compile *on the
map queued* obviously."* Its words name the value-agreement check of `N23` and
`N13`, and `docs/decisions/decision-floor-check-per-compile.md:147-151` reads
them the same way: they do not reach `ck-prog`. Scoped to its subject, the
trigger changes nothing here beyond question 9's pointer.

**What moved the design.**

| claim here | true at HEAD | source |
|---|---|---|
| `req: 2, 3`; §1 serves requirement 2 as the census taken from outside the closure (`:22-27`) | question 9's fork dissolved 2026-09-29: the gate discharges neither `N8` nor condition 3, both owe `ck-prog` on every shipping compile in a checker process of its own with the output withheld on `tck-err`, and the census stays requirement 3's instrument alone. Condition 3 now reads *"Observed by `ck-prog` running on every shipping compile"* | `records/author-calls.md:120`; `docs/decisions/decision-floor-check-per-compile.md:33-37`, `:191-194`; `docs/goals/enforcement.md:46-51` |
| §5 Q8 NEEDS-AUTHOR, recommending invariant pins with counts printed (`:197`) | ruled 2026-10-03, neither option as put: every site is fixed or listed in a residue file with its `file:line`, its reason and its owning row; the gate blocks on an unlisted site, a stale entry, and an entry with no reason or owner; no number is edited by hand; the failure view is a tree of the blocking items with each fix | `records/author-calls.md:551`; `docs/decisions/decision-census-gates.md:22-51`, `:64-68`, which names this row |
| §5 Q7: the judge is bash over the root's printed lines, `N10`'s judge floor unbuilt (`:196`) | `N10` is built as `E208`. Every gate is chirality and no new gate is written in shell; a script is a front end; the judge is built by the promoted binary and its closure holds no module that defines what it judges | `records/author-calls.md:545`, `:546`, `:547`; roster `enforcement/N10` `built` |
| §4: Shape A keeps a replica of `lower-defs`' loop, Shape B costs an edit inside the closure (`:144-166`); §5 chooses A (`:183-186`) | `E256` split `lower-defs` at the prune: `lower-pool` (`lib/lowering/compile-back.chiral:256-275`) answers the folded, erasable pool and `prune-fix` (`:217`) leaves the shipped set as `(TFn, NFn)` pairs, both callable from a `prog/` root. B's closure edit exists, made by another element, and the A-or-B fork as written is moot. A root still repeats the prune step (`:280`) and runs round one alone, while `compile-all` re-runs rounds (`lib/lowering/compile-all.chiral:33-69`) | `E256`, ledger `docs/elements/ledger.md:509` |
| §6: catalog row, ledger row and size table (`:210-229`) | written on Q7's bash judge, Q8's invariant pins and the replica; none of the three stands | the rows above |
| §2 Readings 1 to 5, 1,549 TFns (2026-09-29) | dated facts and they stand as such. The subject has grown; measured below | |

**Measured 2026-11-18 at `cec62520`**, committed `bin/chirality-bin`, each step
one call under `tools/contain/contain.sh` with an unlimited stack.

- `prog/optimizer-census.prog`, unchanged since 2026-09-08, builds (995,704 B,
  peak 280 MB) and reads over the 1,109,105-byte compiler blob
  `census tfns=2045 ok=1984 err=61 defs=1975 skipped=4 unfolded-ok=1984`: one
  class, `call: unknown tal function` n=61, first `ra-words`, each instance the
  TFn's own `<name>$0`. PRB-226 read 2042/1982/60 at `4d8d2278`.
- A scratch root reading the compiler's own functions, with no replica:
  `compile-front`, then `lower-pool`, then `prune-fix`. The pool holds 2,045
  TFns and the shipped set 2,045, since `prune-fix` drops none today. Under
  `prog-fns` all 2,045 accept; under `def-sigs` 1,984 accept and 61 refuse,
  first `ra-words`; `ck-prog ok`. Skip records: lower 6, erase 0, prune 0. 3.3 s
  wall and 387 MB peak, contain's own start included.
- So Reading 2's finding holds at HEAD: the compiler's output accepts whole, and
  the refusals belong to the instrument's `CEnv`. Not re-taken: Reading 3's
  mutant, Reading 4 over every root, Reading 5's costs.

**Neighbours since 2026-09-29 that claim part of the delta.**

- PRB-226 (`records/lenses/problems.md:2963`, 2026-11-18): `opt-census.sh`'s
  stale pins and missing dispatch, owner `enforcement/N7` for the re-pin. The
  arc's residue items 34 and 47 (`docs/arcs/enforcement-arc.md:923`, `:936`)
  name this row the gate's owner, and this design finishes that gate. Two
  owners on one file is a home to move: `N7` keeps the per-rewrite re-check
  (`docs/decisions/decision-floor-check-per-compile.md:184-189`).
- `enforcement/N39`, open: ports every declared-out script that judges, and
  `tools/test/census/gate-reach.chiral:56` lists `opt-census.sh` declared out.
  Under `records/author-calls.md:546` this row's gate is native from its first
  commit, so that port is this row's, and the gate-reach entry goes stale when
  the gate registers.
- `E332`, the peel census (`enforcement/N14`, specced): the form to follow, a
  native judge on `E208`'s floor, a residue file, readings written by a witness
  in `records/census-readings.md`, a phase and a front-end script. Its §5
  (`docs/elements/specs/E332-peel-census-SPEC.md:439-447`) leaves `opt-census`
  to this row and says the re-pin should take that form. Its `lowered` and
  `extern` counts meet `opt-census`'s `defs` and `skipped` on the compiler,
  1,975 and 4, unpinned.
- `E331`, import scope (`enforcement/N53`, specced, ledger `:584`): direct reach
  with a carry mark. The probe reads `cenv`, `prog`, `prim-table`, `def-sigs`,
  `lower-pool` and `prune-fix` through two imports; once `E331` lands, a census
  root imports each owning module it reads.
- Passes designed on the typed pool after `prune-fix` at both back entries,
  `E264`, `E280`, `E318` and `E321` (ledger `:517`, `:533`, `:571`, `:574`).
  When one lands, `lower-pool` plus `prune-fix` stops being the shipped set,
  and the arc's residue item 38, one compiler function returning the shipped
  program (`docs/arcs/enforcement-arc.md:927`), is what keeps a census on it.
- `records/author-calls.md:760`, direction of 2026-11-17: every optimisation
  pass keeps the program checkable and is re-checked after the pass. FD-200's
  bearing reads the census as that re-check at the type grade, outside the
  closure.

**Prior art.** FD-20: TAL checks the target apart from its producer (TALTR:54,
NECTHESIS:2159). FD-55 §4: Alive2 runs over LLVM's unit tests, a corpus gate
outside the shipping compile. FD-200: GHC's Core Lint, FLINT's `check` and
MLton's `typeCheck` re-type each pass's output behind a flag. Suppression
baselines in published tools, the residue file's precedent, stay unpinned and
owed to a `research` run, as `E332` records.

**Citations re-taken at `cec62520`.** Lines that did not move: `check.chiral`
none; `prog/optimizer-census.prog` and `tools/test/opt-census.sh` all
(unchanged files); `lib/lowering/upper/lower.chiral:20`, `:115`;
`optimize.chiral:22`; `prog/e186-capture-fields.prog:28-30`;
`compile-all.chiral:14`; `tools/test/shape-census.sh:3`;
`records/lenses/problems.md:525`, `:598`; `docs/arcs/enforcement-arc.md:171-177`;
`docs/arcs/parts/enforcement-N11.md:200-202`;
`docs/decisions/decision-lane-split.md:31-35`, `:40`; `tools/test/run-tests.sh:134-138`.

| cited | at HEAD |
|---|---|
| `lib/lowering/tal/check.chiral:289-291` `ck-fn` | `:345-349`, and `ck-fn` now refuses a TFn that declares no result (`E263`) |
| `check.chiral:293-298` `prog-fns` | `:351-356` |
| `check.chiral:299-305` `ck-fns` | `:357-363` |
| `check.chiral:306-312` `ck-prog` | `:364-370` |
| `check.chiral:225-230` fail-fast | `:281-286` |
| `lib/lowering/compile-back.chiral:249-267` `lower-defs` | `lower-pool` `:256-275`, `lower-defs` `:277-281` |
| `compile-back.chiral:252-253` the `nil` arm | `filter-erasable` at `:262`, `prune-fix` at `:280` |
| `compile-back.chiral:243-247` `opt-tfns` | `:250-254` |
| `compile-back.chiral:327-331` `back-program` | `:341-351`; the compile calls `back-program-x` (`:432-450`, from `compile-all.chiral:39`) |
| `compile-back.chiral:78` `def-sigs` | `:84-87` |
| `lib/lowering/upper/closconv-driver.chiral:126` | `:133` |
| `tools/test/run-tests.sh:173` | `:182` |
| `run-tests.sh:175-176` | `:184-185`, 113 files define `compile-main` |
| `run-tests.sh:347-351` | `:356-358` |
| `run-tests.sh:356-360` | `:364-368`, which still says `tal-check.sh` stays out red on G18 |
| `records/author-calls.md:116` | `:117` |
| `records/lenses/problems.md:968` | `:969` |
| `problems.md:986` | `:987` |
| `problems.md:1024` | `:1025` |
| `docs/arcs/enforcement-arc.md:89-100` | `:89-103` |
| `enforcement-arc.md:99-100` | `:102-103` |
| `enforcement-arc.md:123` | `:126` |
| `enforcement-arc.md:310` | `:311-313` |
| `docs/goals/enforcement.md:33-34` | `:46-51` |
| `docs/arcs/parts/enforcement-N10.md:275` | `N10` built as `E208`; the citation no longer bears |
| `docs/elements/ledger.md:134` (`E17`) | `:135`, still reading *"Wired 2026-09-05"* |
| `.planning/DISPATCH-QUEUE.md:67` | no longer resolves; the queue was rewritten, and `N12` sits at its `E3e` row (`:420`) |

**What the re-run takes.**

1. `req: 3`, and §1 on requirement 3 (`docs/arcs/enforcement-arc.md:126`), with
   `N8` and condition 3 owed by [[decisions/decision-floor-check-per-compile]]
   and outside this row. The roster row's `req` cell reads `2`
   (`docs/arcs/enforcement-arc.md:566`) and owes the same move.
2. The subject read through `lower-pool` and `prune-fix`, with the prune repeat
   and round one against `compile-all`'s rounds stated as residue or closed.
3. The gate as `E332`'s form: a native judge on `E208`'s floor, a residue file
   under [[decisions/decision-census-gates]] whose sites are refused TFns, empty
   at HEAD, and the key a site carries (its def's `file:line` or the TFn name)
   chosen by the design.
4. Questions 4 and 6 hold: 2,045 of 2,045 accept, so fail-fast hides nothing,
   and the phase is the first free (`tools/test/run-tests.sh:356-358`).
5. Mutants re-derived against the native judge; the packet re-sized on `E332`'s
   basis.
6. The homes above: PRB-226's owner, `N39`'s port of this script, and the
   gate-reach entry.

## ⚑ DESIGN audit 2026-11-18: PASS, fixes in place

⚑ 2026-11-18, re-taken at `41d8c95d` (`lib/` unchanged since `d103262b`), committed `bin/chirality-bin` `e6a7a6cb…`, under `tools/contain/contain.sh -m 1536` and `-m 2048`, unlimited stack: Reading 8's root built in 6.7 s at 673 MB and run over 25 roots (`prog/compiler.prog`, `prog/resolve.prog`, every root past round one, twelve drawn at random) reproduced each figure: `prog/compiler.prog` `tfns=2045 ok=2045 err=0 ck-prog=ok subject=same bytes=2118008`, 1,244 MB peak; CM2 rebuilt and run gave `subject=differs` at equal length on `prog/compiler.prog`, `e256_exact_out` and `prog/e259-region-buffer.prog`.
⚑ 2026-11-18: nine roots go past round one, eight to round two and one to round three; six ship (the six of Reading 7, `e256_lam_names_refused` at round three) and three refuse at round two (`e256_chain_blame`, `e256_dispatch_args`, `e258/v_variable_block`). The catalog row read "nine roots shipped from round two or three" and is corrected in place; Q13 names the three.
⚑ 2026-11-18: Reading 8's 473-root run is the 107-line root, which prints the last round; Reading 9's 111-line form prints each round. Reading 8 read "111 lines" and is corrected in place.
⚑ 2026-11-18: Readings 1 to 5 keep their 2026-09-29 citations as dated facts; the revisit's table (`:364-392`) maps each to HEAD.
⚑ 2026-11-18: the Siblings paragraph cited §6(a) of `docs/decisions/decision-floor-check-per-compile.md` at `:153-162`; it is `:159-168`. Q6 cited the phase ruling at `:357-359` and SPECs to 136; it is `:357-360`, and E340 and E341 claim 137 and 138.
⚑ 2026-11-18: three clerical items `d0288533` closed read open: Neighbours said PRB-226 names `N7`, Q9 said the roster `req` cell reads `2`, and the Residue row on both said owed. Each is corrected in place.
⚑ 2026-11-18: the Neighbours paragraph read a mistyped constant as a defect only this census reads. Reading 9's CM1 also aborts the emit, so any gate compiling a folded constant reddens on it; corrected in place to what the census adds, the refused TFns and class before the emit.
⚑ 2026-11-18: the size table missed the pin cascade behind `tools/test/diag.sh:250`: `diag.sh` is sha256-pinned by `doc.sh`, `row.sh`, `face.sh`, `render-doc.sh` and `pretty.sh`, each pinning the ones before it (`tools/test/pretty.sh:462-474` records the 2026-09-08 run of it), and `tools/test/samples/e284/op-probe.prog:20` cites the old root. Both are added to the last row in place.
⚑ 2026-11-18: Q2 and Q13 now state what the witness does not bind: the census's `compile-all` is built from the `lib/` under test, so the witness equals `$CC`'s output where `$CC` is built from that `lib/`; it is blind to a TFn difference erasure drops; and a refusing root's last round has no witness.
⚑ 2026-11-18: seams. `N86` and `N23` judge values and this row types, and `ck-instr` types a crossing as an `i-prim`, so an effectful TFn is not vacuous here (added to Siblings). `N23`, `N86` and FD-32 are added to Related; FD-32 is the pinned precedent for blocking on a stale entry (added to Prior art). `E332` takes round one only by its own SPEC (`docs/elements/specs/E332-peel-census-SPEC.md:44-45`), a different subject from this row's and no conflict.
⚑ 2026-11-18: the position sweep does not apply. The row builds a gate over the tree's own sources and offers no primitive that builds, formats, parses, frees, indexes or crosses for a program to use.
