---
element: E249
slug: keccak-p-1600-inverse-steps
title: **The Keccak-p[1600] inverse steps, test-side and typed by the step they undo**
design: arcs/parts/crypto-primitives-K72.md
status: audited
updated: 2026-10-14
---

# E249 SPEC: **The Keccak-p[1600] inverse steps, test-side and typed by the step they undo**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/crypto-primitives-K72.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

**E249 cannot be built today.** Every step reads records that E205's fixture
writes, and the forward steps that write them wait on E245, E247 and E248
(§3, *Waits*). No `Bits` code runs in the tree yet.

- **After this runs:** `lib/evidence/keccak-inv.chiral` holds θ⁻¹, ρ⁻¹, π⁻¹,
  χ⁻¹ and ι⁻¹ over a 25-lane `Bits 64` state of its own, each typed from the
  output of the step it undoes to the output of the step before, with the
  round inverse and the permutation inverse at 12 and 24 rounds. Phase 38's
  native judge `prog/gate-keccak-p.chiral` runs one law row per step on that
  step's domain, `P⁻¹(P(s)) = s` at 24 and 12 (RT24, RT12), and
  `P(P⁻¹(t)) = t` at 24 and 12 (RT′24, RT′12) through an apply child that
  imports the permutation and never this module. Six mutant judges, MI1 to
  MI6, each turn their pinned rows red.
- **Chosen shape:** A1, B1, C3, D1 and E2, the design's §5 call as the design
  audit amended it (`docs/arcs/parts/crypto-primitives-K72.md:302-318`, row 9
  at `:330`). The interface is the design's table (`:340-359`), with the three
  constructor names §2 adds.
- **Non-goals:** the secrecy label on each inverse's lanes
  (`crypto-primitives/K68`, design row 10); the load-time refusal of a
  non-judge importer (`enforcement/N53`, `N54`, design row 17); an inverse of
  any other permutation, ChaCha20's quarter round included, which has no home
  yet and is outside this element; a proof that
  the module is a bijection over every state (LIM-24); the forward steps and
  the fixture records, which stay E205's.

## 2. What the code forces

Measured 2026-10-14 at `8e84c516`, by reading. No probe was built: the design's
Q1 to Q7 ran today on the promoted binary (`docs/arcs/parts/crypto-primitives-K72.md:69-79`),
and no `Bits` operation is built for a probe to call.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the home, `lib/evidence/keccak-inv.chiral` | a new module importing the preludes alone (design row 1, `:322`) | absent; `lib/evidence/` holds no Keccak step (design audit check 2, `:503-505`) | agrees |
| the `Bits` operations | named by decision 6 (`docs/arcs/parts/crypto-primitives-K66.md:239`) | E245 writes no `lib/prelude/bits.chiral`: the twenty-one names are kernel prims in `base-senv` (`docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md:57`). E248's step 2 target now reads the same, kernel prims needing no import (`docs/elements/specs/E248-pin-reader-sha-256-that-SPEC.md:129`, fixed at `44ee51db`) ⚑ *2026-10-14, SPEC audit: this read that step 2 still imports `prelude/bits`* | constrains: the module imports `prelude/prelude` and `prelude/list` and no `bits` module |
| a rotate count | literal counts at every site (design `:141-144`) | a count is a closed pure term, and a def that takes a count as a parameter cannot hand it to a rotate (`docs/arcs/parts/crypto-primitives-K66.md:236`, *What it costs*) | constrains: θ⁻¹'s six `z` factors are six defs, each with its own literal counts, and no factor helper takes a count. ρ⁻¹ is 25 literal `rotr` sites, the origin's at 0 |
| `I64` spellings | the design's probes ran on `I64` lanes under today's names | after E245 step 2c the `I64` operations are `bandi`, `bori`, `bxori`, `shli`, `shri`, `sari` (`docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md:708-719`); an open count reaches a lane only through the views (`K66.md:236`, *What it does not reach*) | constrains: every bit test and every unit-state build in the judge runs on `I64` under the suffixed names and enters `Bits 64` by `i64->bits`; the lane printer is `(bandi (shri (bits->i64 v) (* 4 i)) 15)` by nibble, E205's form (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:66`) |
| declarations named for a `Bits` operation | design row 1's `ki-` prefix | step 3b refuses a def, declare, data type or constructor named for a `Bits` operation (`docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md:977-996`); a local binder stays admitted | agrees: no name in §3 is one of the twenty-one. Binders avoid them as well, for reading (`add`, `sub`, `eq`) |
| the type names | `KStep`, `KiSt`, `Out`, `IvNr`, `RcTab` (`:340-359`) | none is declared under `lib/` or `prog/` today (`grep -rn '(data \(Out\|KStep\|KiSt\|IvNr\|RcTab\) '`, no match). A second data type of one name is refused at load (`lib/module/loader.chiral:586`); whether `resolve`'s five lists, constructors among them, share one namespace is open at `records/author-calls.md:740`, option (c) ⚑ *2026-10-14, SPEC audit: this read "a constructor shadowing another is open at `:740`"; `:740` asks whether a declaration may shadow a prim, and reaches constructors only through (c)* | agrees for the types. Constrains the constructors: `ki-st` is the interface's accessor, so `KiSt`'s constructor is `ki-state`, `RcTab`'s `ki-rcs`, and §3's five-lane helper record `KiFive`'s `ki-five`. `ks-theta` to `ks-iota`, `iv12` and `iv24` are the design's and match nothing in `lib/` or `prog/` today |
| the step index | `(Out s)` over `KStep`, read at one site generic in `(w s KStep)` (Fork A1, `:150-161`) | Q1 to Q7 load and lower, or refuse, on `bin/chirality-bin` built at `e81a2950`, which carries E243 steps 1 and 2 (`docs/elements/ledger.md:496`). E243's rung is `design`, and its gate sits uncommitted in another lane's working tree (`tools/test/peel-index.sh`, `tools/test/samples/e243/`, `prog/gate-peel-index.chiral`, the phase 46 line in `tools/test/run-tests.sh`) | agrees, with a wait: step 1 builds once E243's gate is committed, so the lowering it rests on is gated (§3). This run touches none of those files. ⚑ *2026-10-14, SPEC audit, measured on the promoted binary and on `bin/chirality-bin` at `44f972b8`, the commit before E243 step 1, run through `CHIRALITY_COMPILE`, scratch files removed:* `ki-st`'s generic accessor `(-> (0 s KStep) (=> (Out s) KiSt))` lowers on both (exit 34). An inverse at `(=> (Out ks-theta) (Out ks-iota))` lowers on the promoted binary (exit 43) and fails on `44f972b8`, *"call target not lowered"*. A2, `(data Inv ((s KStep)) (kinv (f (-> KiSt KiSt))))` with an `undo` at `(-> (0 s KStep) (=> (Inv s) (Out s) KiSt))`, lowers on the promoted binary (exit 43), refuses `(Inv ks-rho)` beside `(Out ks-theta)` with *"type mismatch"*, and fails on `44f972b8`, *"reference stays upper"*. So A2 carries the same concrete data-term index and rests on E243 as A1 does |
| `ki-out` reachable by a judge | the judge reads every `(Out s)` through `ki-read` (`:155-156`) | a module exports every constructor; nothing in the loader limits who builds `(ki-out …)` at a chosen index | constrains: the judge builds no `(Out s)` but through `ki-read`, held by review; the refusal is `enforcement/N54`'s (design row 17) |
| the round index | `ki-rc-at` takes a round index refined to `[0, 24)` (Fork B1, `:172-179`) | a refinement is proven only under guards on both sides of the value passed (E205 SPEC `:62`, probe D) | constrains: `ki-perm-inv` computes `ir` from its loop counter in one expression, then guards `(<=i 0 ir)` and `(<i ir 24)` before `ki-rc-at` |
| a mutant's edit | one edit of the module in a scratch `lib/` (design row 16, `:337`) | `edit` matches its needle within one line (`tools/test/gate-judge.sh:45-54`, `index($0, …)` per line) and refuses a needle found other than once | constrains: each MI needle sits on one source line. π⁻¹'s and ι⁻¹'s rebuilds are each one line; MI2's round-index expression, MI3's first factor call and MI4's sixth leap are each one line and unique in the file. The first and sixth leaps both compute lane 0 by one formula, so they bind distinct names and differ in text (§3 step 1) ⚑ *2026-10-14, SPEC audit: added; two leaps written alike match the needle twice and `edit` refuses it* |
| a mutant judge's build | a judge built over the scratch `lib/` (`tools/test/gate-judge.sh:88-98`) | `judge_build` resolves `${JB_LIB:-$JB_REPO/lib}` (`tools/test/judge.sh:36-38`), and the resolve cache is per shell and stale once a tree is mutated (`bin/chirality-resolve.sh:80-82`; `tools/test/pin.sh:20-24`) | constrains: each mutant judge builds under `JB_LIB=<scratch> CHIRALITY_NO_CACHE=1` |
| the reduced mode | baked lines, never `mode full` (`tools/test/samples/e208_floor_judge.chiral:34-39`, `:92-101`) | the judge `prog/gate-keccak-p.chiral` does not exist; E205 step 1N creates it (E205 SPEC `:162`) | constrains: E249's rows land after step 1N, and the judge gains a baked-lines def on `e208_floor_judge.chiral:92-101`'s form |
| a child's input | the apply child reads the judge's lines (design row 9) | a child runs with no argument (`lib/evidence/gate-judge.chiral:135-136`); a path is baked into a scratch copy of the source by the front end (`tools/test/pin.sh:61`, `:69`) | constrains: the apply child carries `(def e249-in Str "")` and `(def e249-out Str "")`, which the front end's `edit` fills |
| large records | PRB-118's route (design row 15, `:336`) | `gj-write-path` writes a whole file (`lib/evidence/gate-judge.chiral:374-375`); `gj-read-path` reads one (`:87`) | agrees: the judge reads the fixture's record file, writes `P⁻¹(t)` to `e249-in`, and the child writes `P` of each to `e249-out`. No row prints a state |
| wall time | each row's wall time recorded beside it (`:416-418`) | no clock is reachable from `lib/evidence/` or `runtime/proc` | constrains: the time is measured outside the judge, §4 *Cost* |
| PRB-121 | `KiSt` avoids `St` (design row 2) | `lib/crypto/chacha.chiral:66` declares `St`, E205 step 2 declared a second until CP-62 renamed it `KeccakSt`, constructor `keccak-st` (`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:165-174`), and a program importing both failed at load (`records/lenses/problems.md:1700-1711`). The apply child imports `crypto/keccak-p`, `evidence/gate-judge` and `evidence/pin-text`; none imports `crypto/chacha`, and `St` is declared under `lib/` only at `lib/crypto/chacha.chiral:66` and `lib/lowering/upper/lower.chiral:124`, outside that closure | agrees: the apply child holds no `St` and does not reach PRB-121. It spells E205's state `KeccakSt` and its constructor `keccak-st`, as E205 step 2 now declares them. ⚑ *2026-10-15, CP-62: this read "E205 step 2 declares a second", "the apply child holds one `St`" and "a rename that settles PRB-121 before step 2 moves only that spelling"* |

- **Constraints carried into §3:** the imports; one def per θ⁻¹ factor; the
  constructor names `ki-state`, `ki-rcs`, `ki-five`; the both-sided guard on
  `ir`; one-line needles; `JB_LIB` with `CHIRALITY_NO_CACHE=1`; the baked
  paths; wall time outside the judge. ⚑ *2026-10-14, SPEC audit, added:* the
  first and sixth χ⁻¹ leaps bound under distinct names; the same guard on
  L-ι's `ir`; E248 step 2's one-word reader exported by name (§3).
- **Refusals:** none. The live code admits A1, B1, C3, D1 and E2.

## 3. Change plan (ordered, commit-sized)

No file here is in the compiler's closure: `lib/evidence/keccak-inv.chiral` is
imported by the judge alone, and the judge, the apply child and the front end
are test files. So `docs/definitions/working-discipline.md`'s generations
clause does not reach these steps, and no compiler is rebuilt or promoted. Each
step re-runs E205's C1 (the compiler's closure holds no `(module crypto/`) and
K-X1 below, and expects both green.

**The record grammar E249 reads.** E205's fixture writes it through
`gj-write-path` to its record file (E205 SPEC `:136`). One record a line:

```
<step> <set> <index> <in: 25 words> <out: 25 words>
```

- `<step>` is `theta`, `rho`, `pi`, `chi` or `iota`, the last step `out` went
  through. A permutation's output ends in ι, so a sample is tagged `iota`.
- `<set>` is `law`, `p24` or `p12`; the judge's reader passes over a line under any other set word, which E205's own checks write into the same file (⚑ 2026-10-15, E205 SPEC §8).
- `<index>` is decimal: the unit-state number for `theta` and `rho`, the round
  `ir` for `iota law`, a sequence number otherwise.
- a word is 16 hex digits, lowercase as E205's nibble printer writes them
  (E205 SPEC `:66`), the lane-word form at `KECCAKIV1600:61-66`, lanes in the
  order those lines print them, `x + 5y`. The pin itself prints upper case
  (`KECCAKIV1600:137`), and the digit read is case-blind
  (`lib/evidence/pin-text.chiral:124-129`).
- the judge splits a record line on single spaces and reads each word with the
  one-word reader E248 step 2's lane-line parser is built from
  (`docs/elements/specs/E248-pin-reader-sha-256-that-SPEC.md:128-138`: each
  word's digits read on `I64`, entering by `i64->bits`). E248's parsers take a
  pin span, `(-> PinLines I64 I64 …)` (`lib/evidence/pin-text.chiral:274-486`),
  and a record line is no pin line, so the one-word reader has to be exported
  by name. ⚑ *2026-10-14, `93cb6527` (CP-59): E248 step 2 exports it as `pin-word64` (E248 SPEC `:138`); this read "E248 step 2 names none today; the edit is owed (§5)".*
  ⚑ *2026-10-14, SPEC audit: this read "16 lowercase hex digits, the lane-word
  form at `:61-66`", and that E248 step 2's lane-word parser reads a record.*

| records | domain | from |
|---|---|---|
| `theta law 0..1599` | `in` is unit state `i`: lane `⌊i/64⌋`, bit `i mod 64` | check 6 (`docs/arcs/crypto-primitives-arc.md:1048`) |
| `rho law 0..1599` | the same unit states | check 4 (`:1036`) |
| `pi law 0` | check 3's marker state, 25 distinct lanes | check 3 (`:1030`) |
| `chi law 0..` | check 2's states over the 32 row values | check 2 (`:1024`) |
| `iota law 0..23` | check 5's state at each round | check 5 (`:1042`) |
| `iota p24 0..`, `iota p12 0..` | the fixed samples, `out = P(in)` at 24 and at 12 | check 7 (`:1054-1055`) |

The fixture writing these is E205 step 5's, the edit §5 names.

### Step 1: the module, π⁻¹, ρ⁻¹, χ⁻¹, ι⁻¹ and their law rows
- **Waits on:** E205 step 5's records (so E205 steps 1N to 4), E243's gate
  committed, E245 steps 2c, 3, 3b and 4, E247 step 2, and E248 steps 2 and 4,
  step 2 with its one-word reader exported by name (§3, the record grammar).
- **Target:** new `lib/evidence/keccak-inv.chiral`,
  `(module evidence/keccak-inv (cat A) (alt upper))` on
  `lib/evidence/user-refusal.chiral:23`'s form, importing `prelude/prelude` and
  `prelude/list`. `prog/gate-keccak-p.chiral` and `tools/test/keccak-p.sh`.
- **Change, the module:**
  - `KStep`, `Out`, `IvNr` as the design's table (`:344-347`); `KiSt` as
    `(data KiSt () (ki-state (a00 (Bits 64)) … (a44 (Bits 64))))`, fields
    `a<x><y>` in `x + 5y` order; `KiFive`, five `Bits 64` lanes, constructor
    `ki-five`, for a plane and for the column parities; `RcTab`, 24 lanes,
    constructor `ki-rcs`.
  - `ki-step-tag (-> KStep Str)`, the record's `<step>` word.
    `ki-state-of (=> (List (Bits 64)) (Maybe KiSt))`, exactly 25 words.
    `ki-read` as the design's (`:349`), `some` only when the tag equals
    `(ki-step-tag s)`. `ki-st`, `ki-diff` (`:358-359`): lanes compared through
    `bits->i64` and `=i`, the count of differing lanes. `ki-rc-tab` (`:350`)
    and `ki-rc-at (=> RcTab (refine I64 (>= 0) (< 24)) (Bits 64))`, a chain of
    `=i` tests over the 24 fields.
  - `ki-iota-inv`: `bxor` of the constant into lane `(0, 0)`, the rebuild on
    one line.
  - `ki-pi-inv`: `M⁻¹` (design row 5): output lane `(x, y)` is input lane
    `(y, 2x + 3y)`, a rebuild with no operation, on one line.
  - `ki-rho-inv`: 25 sites `(rotr a<x><y> <RhoOffset[x][y]>)`, the counts
    `KECCAKIV1600:30-54`, the origin's `(rotr a00 0)`.
  - `ki-chi-inv`: `ki-chi-row-inv (=> KiFive KiFive)` applied to each of the
    five planes. From the guess `x = y`, the leap
    `x_i ← y_i ⊕ (¬y_{i+1} ∧ x_{i+2})` at `i = 0, 3, 1, 4, 2, 0`, indices mod
    5, one `let` a leap, each on its own line (D1, `:233-243`). The first leap
    binds lane 0 under a name of its own, and the sixth binds the plane's
    output lane 0, so the two lines differ and MI4's needle matches once. 6
    `bnot`, 6 `band`, 6 `bxor` a plane.
- **Change, the judge:** imports `evidence/keccak-inv` beside E205's imports.
  Reads the KECCAKIV1600 pin through `pin-open` under `pv-fixed` (E205 step
  1N's read), its 24 `RC` lines, `:3-26`, by E248 step 2's `RC` parser, whose
  T10 row fixes 24 words in round order (E248 SPEC `:139-141`), into
  `ki-rc-tab`, and the fixture's record file through `gj-read-path`, each
  record once. L-ι reads `ir` from the record's index and guards it on both
  sides before `ki-rc-at`, as `ki-perm-inv` does. Rows L-ρ, L-π, L-χ, L-ι and
  K-X1 (§4). The baked-lines def and the reduced mode:
  a judge whose baked lines are non-empty reads them, never `mode full`, and
  runs E249's rows alone over the base fixture's record file, no fixture and
  no mutant (design row 16).
- **Change, the front end:** MI1, MI4, MI5 and MI6 built as mutant judges:
  `cp -a lib` to a scratch tree, one `edit` of `evidence/keccak-inv.chiral`,
  the reduced lines baked into a judge copy, then
  `JB_LIB=<scratch> CHIRALITY_NO_CACHE=1 judge_build`, the edited
  `keccak-inv.chiral` copied out before the scratch tree is removed
  (`tools/test/gate-judge.sh:97`). The module's closure blob for K-X1,
  `chirality_blob_file "$REPO/lib"` over `lib/evidence/keccak-inv.chiral`. MX1,
  the closure mutant: the same resolve over a scratch tree with MX1's one
  edit, under `CHIRALITY_NO_CACHE=1`. Each mutant's ELF or blob is handed to
  the base judge as a `<key> <path>` line, with the base and edited sources,
  so the judge reads an edit that changed nothing as red
  (`prog/gate-shamir.chiral:641`), `tools/test/pin.sh`'s form (`:16-18`).
- **Size:** M. About 150 module lines, 90 judge lines, 30 front-end lines.

### Step 2: θ⁻¹ and L-θ
- **Waits on:** step 1.
- **Target:** `lib/evidence/keccak-inv.chiral`; the judge; the front end.
- **Change:** C3 (`:202-225`). `ki-th-par (=> KiSt KiFive)`, the column
  parities, 20 `bxor`. Six defs `ki-th-f0` to `ki-th-f5`, each
  `(=> KiFive KiFive)`, factor `k` mapping lane `x` to
  `C[x] ⊕ C[x − a] ⊕ rotl(C[x − b], 2^k)` at the design's terms
  `(a, b) = (1, 4), (2, 3), (4, 1), (3, 2), (1, 4), (2, 3)` for `k = 0..5`,
  every index and count a literal. `ki-th-g (=> KiFive KiFive)`, the factor
  `1 + x² + x³`. `ki-th-d (=> KiFive KiFive)`, `(x + x⁴z)`: lane `x` is
  `C[x − 1] ⊕ rotl(C[x − 4], 1)`. `ki-theta-inv` composes them, the call to
  `ki-th-f0` on a line of its own, and XORs lane `x` of the result into each
  of the five lanes of column `x`, 25 `bxor`. 120 `bxor` and 35 `rotl` a
  call. Row L-θ; mutant judge MI3.
- **Size:** M. About 70 module lines, 25 judge lines, 5 front-end lines.

### Step 3: the round and permutation inverses, RT24 and RT12
- **Waits on:** step 2.
- **Target:** `lib/evidence/keccak-inv.chiral`; the judge; the front end.
- **Change:** `ki-round-inv` (`:356`), θ⁻¹ ∘ ρ⁻¹ ∘ π⁻¹ ∘ χ⁻¹ ∘ ι⁻¹, the one
  order its types admit (Q7). `ki-perm-inv` (`:357`): a case on `k` gives
  `lo`, 12 for `iv12` and 0 for `iv24`; a loop over `j` from 0 below
  `24 − lo` takes `ir` as `(- 23 j)` on its own line, guards it both sides,
  and applies `ki-round-inv` with `(ki-rc-at tab ir)`. Rows RT24 and RT12;
  mutant judge MI2. MI1 and MI3 to MI6 are re-pinned with the RT rows their
  red sets gain.
- **Size:** S. About 25 module lines, 30 judge lines, 5 front-end lines.

### Step 4: the apply child, RT′24 and RT′12, K-X2
- **Waits on:** step 3, and on E205 step 4 for `crypto/keccak-p`'s permutation.
- **Target:** new `tools/test/samples/e249_apply.chiral`, entry `compile-main`;
  the judge; the front end.
- **Change:** the apply child imports `crypto/keccak-p`, `evidence/gate-judge`
  and `evidence/pin-text`, and never `evidence/keccak-inv`. It reads
  `e249-in` through `gj-read-path`: a first line `run <tag>`, then one line a
  state, `<nr> <index> <25 words>`, `nr` 24 or 12. It writes `e249-out`
  through `gj-write-path`: the same `run <tag>` line, then `<nr> <index>
  <25 words>` with the words `P` of the state read, at the count `nr` names;
  its stdout carries the write's result alone. A line it cannot parse ends it
  with exit 3 and no file written. About 60 lines.
  The judge, for each `iota p24` and `iota p12` record, reads `in` as `t` by
  `ki-read` at `ks-iota`, writes `ki-perm-inv` of it at the record's count to
  `e249-in` under a tag naming this run (`base`, or the mutant's name), runs
  the child through `gj-run` under a written `Deadline`, reads `e249-out`, and
  compares each state with its `t`. The base judge runs RT′ before any mutant
  row, and each mutant judge in reduced mode runs the child once on its own
  `P⁻¹` (design row 16, `:337`); the tag line refuses a file left by an
  earlier run. Within one front-end run every judge that runs the child has a
  tag of its own, `base` and `MI1` to `MI6`, and the files sit in the front
  end's `mktemp -d` scratch, made fresh each run (`tools/test/pin.sh:40-41`'s
  form), so a tag repeated across suite runs never meets its old file. A
  child exit other than 0 is red before the file is read. Rows RT′24, RT′12
  and K-X2; closure mutant MX2, the child's scratch copy with one `edit`,
  resolved under `CHIRALITY_NO_CACHE=1`. Every MI
  re-pinned with RT′24 and RT′12.
  The front end builds the child with `$CC` through `chirality_blob_file`
  over `$REPO/lib` (`tools/test/gate-judge.sh:56-62`), the two paths written
  into a scratch copy by `edit`, and resolves the child's closure blob for
  K-X2. The child is built once: it imports no file an MI edits.
- **Size:** M. About 60 child lines, 35 judge lines, 20 front-end lines.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts. These steps touch no file in the
> compiler's closure, and E205's C1 row checks that it stays so.

**The waits, together.**
- **E243**, its gate (step 3, phase 46) committed. Steps 1 and 2 are in the
  promoted binary and Q1 to Q7 ran on it; the gate is another lane's and
  uncommitted. Until it lands the typing rests on an ungated lowering, and no
  typed fallback exists: A2, probed by the SPEC audit, lowers only on a binary
  carrying E243, as A1 does (§2, the step-index row). Only A3, names alone,
  escapes the wait, and `:674` asks for the index. ⚑ *2026-10-14, SPEC audit:
  this read that A2 is unprobed (design audit Q6, `:578-582`).*
- **E245**, audited, steps 1 to 4 implement-ready. Decision 6's names stand.
  The `I64` externs become `bandi` and the rest at step 2c, so the judge is
  written after it. Step 3 gives `bxor`, `band`, `bnot`, `rotl`, `rotr` with
  the count rule; step 3b refuses a declaration named for a `Bits`
  operation; step 4 gives the views.
- **E247**, audited: step 2 lowers the operations at 64, `rotr` among them,
  `x-ror-imm` at a literal count (`docs/elements/specs/E247-bits-n-familys-lowering-width-SPEC.md:153-165`).
  Step 3 reaches E249 through E248.
- **E248** steps 2 and 4: the lane-word and `RC` parsers, and `pin-open`.
- **E205** steps 1N to 4: the judge and front end, and the forward steps the
  fixture and the apply child import. Step 5, the records.
- **E208**'s floor: built (`docs/elements/ledger.md:479`). Met.

## 4. Conformance gate

- **Baseline:** phase 38 is step 1's shell gate, `tools/test/keccak-p.sh`
  (`tools/test/run-tests.sh:395`), with rows P1, C1, G1 to G3 and mutants M1
  to M3, until E205 step 1N ports it. No row names an inverse.
- **Expected:** after step 4, the native judge's tally holds the rows below
  `ok`, MI1 to MI6 each red on its pinned set, MX1 and MX2 each red on theirs,
  and every E205 row unchanged.
- **Named phase:** "the Keccak-p[1600, nr] permutation (E205)",
  `keccak-p.sh`, phase 38 (`tools/test/run-tests.sh:395`). E249's rows are
  rows of E205's one gate, as K16's Shape A requires (E205 SPEC `:134`), so
  E249 registers no `run_phase` line and claims no number. ⚑ *2026-10-14,
  SPEC audit, the ground in full.* Shape A forbids a second gate over E205's
  module (`docs/arcs/parts/crypto-primitives-K16.md:183-186`), and every row
  here reads that module's output: each law row its forward step's records,
  each round trip `P` itself. `records/author-calls.md:674` rules *"which gate
  check 7's round trip"* by option (a), *"test-side, in E205's own gate"*,
  refined only in where the inverse code lives. The minted ledger row puts
  the mutant judges *"in phase 38"* (`docs/elements/ledger.md:502`). An
  element whose named phase is another element's has a precedent,
  `docs/elements/specs/E240-read-only-open-declared-floor-SPEC.md:266`. No
  rule in `docs/definitions/working-discipline.md` or
  `docs/definitions/testing-floors.md` gives each element a phase of its
  own: the floor asks for a phase script that is the work's gate
  (`testing-floors.md:552-556`), and `keccak-p.sh` is it.

**Rows.** Each law row is one row over its whole domain. Its failing reason
carries the count of failures and the first failing index, never a state
(PRB-118, `records/lenses/problems.md:1658`). A domain guard is part of each
row, so a fixture printing too few records, or the wrong inputs, is red.

| row | reads | law | domain guard | expected under |
|---|---|---|---|---|
| L-θ | `theta law` | `ki-diff (ki-st (ki-theta-inv out)) in = 0` | 1600 records, `in` equal to unit state `index`, built on `I64` and entered by `i64->bits` | `pv-meaning`, check 7 (`docs/arcs/crypto-primitives-arc.md:1054`) |
| L-ρ | `rho law` | the same for `ki-rho-inv` | as L-θ | `pv-meaning` |
| L-π | `pi law` | the same for `ki-pi-inv` | one record, its 25 `in` lanes pairwise distinct | `pv-meaning` |
| L-χ | `chi law` | the same for `ki-chi-inv` | the record count E205 step 2 fixes; all 32 row values among the `in` rows, read on `I64` views | `pv-meaning` |
| L-ι | `iota law` | `ki-diff (ki-st (ki-iota-inv out (ki-rc-at tab ir))) in = 0` | 24 records, `index` 0 to 23 once each | `pv-fixed`, the pin, for the constants |
| RT24 | `iota p24` | `ki-diff (ki-st (ki-perm-inv iv24 tab out)) in = 0` | the sample count, at least 2, pinned at build | `pv-meaning` |
| RT12 | `iota p12` | the same at `iv12` | as RT24 | `pv-meaning` |
| RT′24 | `iota p24` | `P(ki-perm-inv iv24 tab t) = t`, `t` the record's `in`, `P` from the apply child | the child's tag equal to this run's, its count equal to the records' | `pv-meaning` |
| RT′12 | `iota p12` | the same at 12 | as RT′24 | `pv-meaning` |
| K-X1 | the module's closure blob | its `(module ` keys are `evidence/keccak-inv` and keys under `prelude/` alone | the blob non-empty | `pv-meaning`, `records/author-calls.md:674` |
| K-X2 | the apply child's closure blob | no key `evidence/keccak-inv` | the blob non-empty, `crypto/keccak-p` among its keys | `pv-meaning`, design row 9 |

RT′'s *Proves* text states the design's bijection argument beside the run
(`:316-318`). **What the rows cannot see**, Rule 1's common mode
(`docs/definitions/testing-floors.md:108-113`): `rotl` and `rotr` lowered
swapped together pass every row here, and E247's B5 and check 1's dumps
convict that (design `:377-380`).

**Mutants.** MI1 to MI6 are mutant judges, built over a scratch `lib/` with
one edit of `evidence/keccak-inv.chiral` under
`JB_LIB=<scratch> CHIRALITY_NO_CACHE=1`, baked in reduced mode, run by the base
judge through `gj-run`. Each red set is pinned whole at build, a survivor is
red (`prog/gate-shamir.chiral:649`), and a mutant source equal to its base is
red (`:641`). Every red set below is the design's prediction, `unmeasured` on
the module (`:386-392`).

| mutant | edit, one line | red set, predicted |
|---|---|---|
| MI1 | `(rotr a10 1)` to `(rotl a10 1)`, ρ⁻¹ the forward way at lane (1, 0) | L-ρ, RT24, RT12, RT′24, RT′12 |
| MI2 | `(- 23 j)` to `(+ lo j)`, the constants in forward order | RT24, RT12, RT′24, RT′12 |
| MI3 | the `ki-th-f0` call replaced by its argument, θ⁻¹ without its first factor | L-θ, RT24, RT12, RT′24, RT′12 |
| MI4 | the sixth leap's `let` binding its input unchanged, five leaps | L-χ, RT24, RT12, RT′24, RT′12 |
| MI5 | π⁻¹'s rebuild line replaced by the forward matrix's, lane `(x, y)` from `(x + 3y, x)` | L-π, RT24, RT12, RT′24, RT′12 |
| MI6 | `(bxor a00 rc) a10` to `a00 (bxor a10 rc)` in ι⁻¹'s rebuild | L-ι, RT24, RT12, RT′24, RT′12 |
| MX1 | `(import "crypto/keccak-p")` added to the module, its closure blob resolved | K-X1 |
| MX2 | `(import "evidence/keccak-inv")` added to the apply child, its closure blob resolved | K-X2 |

MX1 and MX2 are closure mutants, read as blobs. They carry design row 17's
*"C1's kind of closure row"* (`:338`) and Rule 1's separation of the two legs;
neither is a mutant judge.

**Cost.** Per call, counted from the constructions (`:407-415`): θ⁻¹ 120
`bxor`, 35 `rotl`; χ⁻¹ 30 each of `bnot`, `band`, `bxor`; ρ⁻¹ 25 `rotr`; π⁻¹
none; ι⁻¹ one `bxor`. Wall time is measured at build: the base judge is run
once outside the suite with each output line stamped on arrival, and the gap
before a row's line is that row's time. Each figure is written beside its row
in this table at build. No bar is set and no row reads a time. ⚑ *2026-10-14,
SPEC audit, buildable as written:* a row's line is `gj-ok` or `gj-fail`'s `put`
(`lib/evidence/gate-judge.chiral:210`, `:219`), and `put` is one `write` to fd
1 with no buffer (`lib/lowering/tal/sys-linkage.chiral:27-33`), so each line
leaves as its row ends. The stamper is a one-off pipe on the front end's
output, outside the gate, which keeps no clock. The gap before E249's first
row also carries the record file's read and parse, and RT′'s carries the
child run; the table names both. The judge's resident memory after the parse,
before its first mutant fork, is read from `/proc/<pid>/status` in the same run
and written beside the table, since the judge holds about 3,250 parsed records
when it forks, PRB-118's class (`records/lenses/problems.md:1658`), unmeasured.

| row | operations, counted | wall time |
|---|---|---|
| L-θ | about 248,000 over the unit states | recorded at build |
| L-ρ | about 40,000, 25 `rotr` a call, the origin's at 0 ⚑ *2026-10-14, SPEC audit: this read 38,400, the design's 24 sites* | recorded at build |
| L-π, L-ι | under 100 | recorded at build |
| L-χ | 90 a state, times E205's record count | recorded at build |
| RT24, RT12 | about 6,480 a sample at 24, 3,240 at 12 | recorded at build |
| RT′24, RT′12 | as RT, plus one child run | recorded at build |
| each MI | one reduced-mode judge run | recorded at build |

- **Done when:** `prog/gate-keccak-p.chiral`'s `gj-tally` exits 0 through
  `tools/test/keccak-p.sh` with L-θ to L-ι, RT24, RT12, RT′24, RT′12, K-X1 and
  K-X2 `ok`, each of MI1 to MI6, MX1 and MX2 red on its pinned set, and phase
  38 green in `tools/test/run-tests.sh`.

## 5. Residue and links

**The edit E205 step 5 owes.** This run names it and leaves E205's file alone. Step 5
(`docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md:207-219`) shrinks to
the fixture records:
- *Target:* `tools/test/samples/e205_keccak_p_fixture.chiral` alone, writing
  §3's record grammar through `gj-write-path`: checks 2 to 6's domains with
  `in` beside `out` and tagged by step, and the fixed samples at 24 and 12. If
  steps 2 and 3 already write their checks' records in this grammar, step 5
  adds only the samples.
- *Change:* the five inverses, χ⁻¹ *"by check 2's 32-entry table"*, and the
  route by which the fixture reads `P⁻¹(s)` from the judge's file are E249's,
  replaced by the module, D1 and the apply child. The judge's inverse rows
  are E249 §4's.
- *Size:* S, about 30 fixture lines.
- *Waits on:* step 4 alone.
- §4's check 7 row lands at E249 steps 1 to 4, its mutants MI1 (ρ⁻¹ the
  forward way) and MI2 (constants in forward order), with MI3 to MI6 beside
  them. E205's module-mutant red sets stay pinned over E205's own rows; E249's
  rows read the base fixture's records.
- Two E205 lines outside step 5 move with it. §3's judge paragraph (`:135`)
  names its imports, `evidence/gate-judge` and `evidence/expect`; E249 step 1
  adds `evidence/keccak-inv`, and E248's reader brings `evidence/pin-text`.
  §4's *Expected* (`:246-248`) reads check 7's rows green *"After step 5"*,
  and they are green after E249 step 4. ⚑ *2026-10-14, SPEC audit: added.*
- Verdict line: step 5 implement-ready once re-audited against this SPEC.

**Deliberately unbuilt.**
- The secrecy label on the lanes: `crypto-primitives/K68`, after `GS2`.
- The non-judge importer refusal: `enforcement/N53`, `N54` (UNS-55). Until
  then K-X1 and review hold it.
- Whether C3's factors and D1's schedule are re-derived by a run that never
  read KeccakTools: CP-55's open question, the author's
  (`records/crypto-primitives.md:508`).
- The wording of check 7's *Against* line, *"χ⁻¹ check 2's table"*
  (`docs/arcs/crypto-primitives-arc.md:1056`): the revisit the design audit
  owes (`:598-602`).
- ⚑ *2026-10-14, SPEC audit: struck.* It read: *"E248's step 2 target still
  reading `(import "prelude/bits")` (`:129`) against its own §2 (`:46`):
  E248's next revisit."* `44ee51db` fixed step 2. Step 3's target still lists
  `prelude/bits` (E248 SPEC `:148-149`), which E249 does not read. ⚑ *Struck at `93cb6527`.*
- E248 step 2's one-word reader, exported by name (§3, the record grammar).
  E249 step 1 waits on that edit to E248's SPEC as well as on the build. ⚑ *The SPEC edit landed at `93cb6527` as `pin-word64`; the wait on its build stands.*
- A bijection over every state: LIM-24.

**Prior art.** KECCAKREF states four inverses and points away for χ⁻¹:
ρ⁻¹ at KECCAKREF:676, π⁻¹ at :617, θ⁻¹'s object at :507-536. DAEMEN95 gives
the seed and leap (DAEMEN95:5035-5036) and calls the method inherently
sequential (:5071-5072), pinned at FD-138 (`records/findings.md:4494`). D1's
fixed schedule and C3's seven factors are the design's own, derived in full
there and re-derived by its audit (`:507-527`). KeccakTools holds an inverse of
each step (FD-60, `records/findings.md:1832`) and is Tier O; this run read
none of it. A search of `records/findings.md` headings for `inverse`,
`round trip`, `KeccakTools` and `differential` found no row on where a test
suite keeps a permutation's inverse or how it runs `P ∘ P⁻¹` across a module
boundary. The apply child follows the tree's own form, a mutant judge and a
probe on E208's floor. No outside source is owed.

**Follow-on.** E205 step 5's re-spec and re-audit. `crypto-primitives/K68`;
`enforcement/N53`, `N54`.

**Related:** [[arcs/parts/crypto-primitives-K72]], [[arcs/crypto-primitives-arc]],
[[records/author-calls]], [[banks/verification]],
[[definitions/testing-floors]], `docs/elements/specs/E205-keccak-p-1600-nr-five-SPEC.md`,
`docs/elements/specs/E245-spelled-width-family-bits-n-SPEC.md`,
`docs/elements/specs/E248-pin-reader-sha-256-that-SPEC.md`.

## 6. SPEC audit, 2026-10-14

`pipeline-audit` at SPEC level, over `python3 tools/pack/pack.py E249 --audit
spec` at `886a31d2`. **Verdict: PASS, no author-tier FLAG.** Every fix is in
place, each marked ⚑ on its line. The SPEC stays implement-ready behind its
waits, and none of them is an author call.

**Check 1, citation truth.** Opened on their claims: the design at `:69-79`,
`:141-144`, `:150-161`, `:172-179`, `:202-225`, `:233-243`, `:302-318`,
`:322`, `:330`, `:336-359`, `:377-380`, `:386-392`, `:407-418`, `:503-505`,
`:507-527`, `:578-582`, `:598-602`; the E205 SPEC at `:62`, `:66`, `:134`,
`:135`, `:136`, `:162`, `:207-219`; the E245 SPEC at `:57`, `:708-719`,
`:977-996`; the E247 SPEC at `:153-165`; the E248 SPEC at `:46`, `:128-141`;
`docs/arcs/parts/crypto-primitives-K66.md:236`, `:239`;
`docs/arcs/parts/crypto-primitives-K16.md:183-186`;
`docs/arcs/crypto-primitives-arc.md:1024` to `:1056`; `records/author-calls.md:674`,
`:740`; `records/lenses/problems.md:1658`, `:1700-1711`;
`records/findings.md:1832`, `:4494`; `records/crypto-primitives.md:508`;
`docs/definitions/testing-floors.md:108-113`; `docs/elements/ledger.md:479`,
`:496`, `:502`; `lib/evidence/gate-judge.chiral:87`, `:135-136`, `:210`, `:219`,
`:374-375`; `lib/evidence/pin-text.chiral:122-128`, `:274-486`;
`lib/evidence/user-refusal.chiral:23`; `lib/module/loader.chiral:586`;
`tools/test/gate-judge.sh:45-62`, `:88-98`; `tools/test/judge.sh:36-48`;
`tools/test/pin.sh:16-24`, `:40-41`, `:61`, `:69`;
`bin/chirality-resolve.sh:80-82`; `prog/gate-shamir.chiral:641`, `:649`;
`tools/test/samples/e208_floor_judge.chiral:34-39`, `:92-101`;
`KECCAKIV1600:3-26`, `:30-54`, `:61-66`, `:137`; KECCAKREF:617, :676;
DAEMEN95:5035-5036, :5071-5072. Three fixes. E248 step 2's `prelude/bits`
import was fixed at `44ee51db`, after this SPEC's draft, so §2's row and §5's
item were stale. `:740` asks whether a declaration may shadow a prim, and
reaches constructors only through its option (c). The record words are lower
case by E205's printer and the pin's are upper case, so *"the lane-word form
at `:61-66`"* was true of the layout and not the case.

**Check 2, code-forces honesty.** §2 opened every target it names; no shape
the design settled is re-decided. One claim was unmeasured and is measured
now: A2. On the promoted binary A2 loads, lowers (exit 43) and refuses a
mispaired `(Inv ks-rho)` with *"type mismatch"*. On `bin/chirality-bin` at
`44f972b8`, before E243 step 1, read with `git show` and run through
`CHIRALITY_COMPILE`, A2 fails *"reference stays upper"* and A1's concrete
inverse fails *"call target not lowered"*, while `ki-st`'s quantity-0
accessor lowers on both. So the wait on E243 is honest for a stronger reason
than the draft gave: every typed form here rests on E243, A2 included. One
gap in what the code forces: E248 step 2's parsers take a pin span
(`pin-text.chiral:274-486` is step 1's form), and a record line is no pin
line, so E249 needs the one-word reader exported by name, which E248 step 2
does not name. Now stated in §3 and owed to E248.

**Check 3, plan sizing.** Four steps, each one commit: step 1 about 270
lines in three files, step 2 about 100, step 3 about 60, step 4 about 115.
None touches the compiler's closure, and each re-runs C1 and K-X1, so no
generations are owed; the build rule note is carried.

**Check 4, gate soundness.** Every row names a mutant that kills it and
every mutant names its red set, all predictions marked `unmeasured`. Fixes:
MI4's needle would have matched twice, since the first and sixth leaps
compute lane 0 by one formula, so they now bind distinct names; L-ι's
record index takes the both-sided guard before `ki-rc-at`, which its
refinement requires (E205 SPEC `:62`); the front end hands each MI its base
and edited sources so `:641`'s equality guard has both, resolves the base
module blob for K-X1, and resolves MX1 and MX2 under `CHIRALITY_NO_CACHE=1`;
L-ρ's count is 40,000 at the SPEC's 25 sites.

The questions put to this audit.
1. *One gate per element.* Holds, and §4's *Named phase* now gives the
   ground in full. Shape A forbids a second gate over E205's module
   (`K16.md:183-186`) and every E249 row reads that module's output;
   `:674`'s subject is *"which gate check 7's round trip"*, answered (a),
   E205's own gate; the minted ledger row says *"in phase 38"* (`:502`);
   E240's named phase is E208's (`E240 SPEC:266`). The build rule governs
   compiler generations and the floor asks for a phase script that gates
   the work (`testing-floors.md:552-556`); neither gives each element its
   own phase. A phase of its own would be the second gate Shape A forbids.
   The coupling this costs is that E205 reads check 7 green only after
   E249 step 4, now in §5's owed edit.
2. *The waits.* E243's gate is uncommitted in this tree
   (`tools/test/peel-index.sh`, `tools/test/samples/e243/`,
   `prog/gate-peel-index.chiral` untracked, `tools/test/run-tests.sh`
   modified); this run read two of its samples and wrote none of it. A2 is
   probed, above.
3. *θ⁻¹'s six `z` factors.* E245's C7 refuses a count mentioning a binder of
   its def (E245 SPEC `:160`), so a factor helper taking `2^k` is refused
   and six defs at literal counts is the form left. The terms check against
   `p^(2^k) = 1 + x^(2^k) + x^(4·2^k) z^(2^k)` reduced mod `1 + x⁵`: `(1, 4)`,
   `(2, 3)`, `(4, 1)`, `(3, 2)`, `(1, 4)`, `(2, 3)` at counts 1 to 32. The
   counts hold: 20 + 70 + 5 + 25 = 120 `bxor`, 30 + 5 = 35 `rotl`.
   `(x + x⁴z) p⁻¹` is `Q` because `ȳ² = ȳ` over GF(2), so
   `(1 + ȳD)(1 + ȳQ) = 1` gives `Q = D(1 + D)⁻¹`.
4. *The RC parser.* E248 step 2 reads `RC[..][0][0] = <hex16>` lines to
   `Bits 64`, and its T10 row fixes 24 words, so `ki-rc-tab`'s exactly 24
   words in round order is what it yields. The record words are a different
   matter, check 2 above.
5. *Wall time outside the judge.* Buildable: `put` is one unbuffered
   `write(1)`, so a line leaves as its row ends, and the stamper is a pipe
   on the front end's output, outside the gate. What each gap includes is
   now named, and the judge's resident memory before its first mutant fork
   is recorded beside it, PRB-118's class.
6. *The stale-file guard.* Sound with two facts the draft left out, now in
   step 4: each run's tag is distinct within one front-end run, and the
   files sit in a `mktemp -d` scratch made fresh each run. A child exit
   other than 0 is red before the file is read.
7. *K-X1, K-X2, MX1, MX2.* They earn their keep. Each reads a transitive
   closure, which no review of one file's imports sees: `prelude/list`
   already brings `prelude/ord` (`lib/prelude/list.chiral:7`). K-X1 is the
   only mechanical hold on `:674`'s import refusal until N53 and N54; K-X2
   keeps the round trip's two legs apart under Rule 1. Each is a blob read
   on C1's form (E205 SPEC `:65`), and each closure mutant is one `edit` and
   one resolve, so both are buildable on the floor.
8. *Every mutant names its killing row.* Yes; checked by hand: MI2's
   `(+ lo j)` runs rounds 0 to 23 and 12 to 23 forward, MI5's `(x + 3y, x)`
   is π's forward read, MI6's lane is the second field in `x + 5y` order.
9. *PRB-118 and PRB-121.* As the SPEC says: rows print counts and an index,
   the child's stdout carries the write's result, and the large records go
   by file. The apply child's closure holds one `KeccakSt` and no `St`. ⚑ *2026-10-15, CP-62: this read "holds one `St`".*
10. *E205 step 5's owed edit.* Named in §5 and consistent with E205's §6
    (`:357-359`, `:389-395`). Two lines outside step 5 added: the judge's
    import list at `:135` and §4's *Expected*.

**Check 5, residue.** Every `E#` named is minted: E205, E208, E243, E245,
E247, E248. Deferrals go to roster rows that exist, `K68`, `N53`, `N54`.

**Verdict per step.**
- Step 1: PASS, behind E205 step 5, E243's gate, E245, E247 step 2 and
  E248 steps 2 and 4, step 2 with its one-word reader named.
- Step 2: PASS, behind step 1.
- Step 3: PASS, behind step 2.
- Step 4: PASS, behind step 3 and E205 step 4.

**Prior art.** No new fork. A search of `records/findings.md` for a test
suite that keeps a permutation's inverse beside it found the draft's answer,
none; no source is owed.

**Owed outside this file.**
- E248 SPEC step 2: export the one-word `Bits 64` reader its lane-line
  parser is built from, by name, case-blind on `pt-hexv`. E205's judge reads
  its own records with it too.
- E205 SPEC: step 5 as §5 states it, the import list at `:135`, and §4's
  *Expected*.
- `docs/arcs/crypto-primitives-arc.md:1056`, the *Against* line's wording,
  as the design audit owes.
