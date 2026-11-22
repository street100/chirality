---
element: E377
slug: two-ties-one-subjects-length
title: **Two ties to one subject's length read as one value**
design: arcs/parts/lowering-and-emit-LE78.md
status: audited
updated: 2026-11-22
---

# E377 SPEC: **Two ties to one subject's length read as one value**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE78.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at HEAD `860af138`, 2026-11-22, by reading alone; nothing was compiled or run.
`git status --short lib/` is empty there. The design is audited PASS at `022fb037` and
minted at `e28a55b6`; design lines below are that file's own. Its end note (`:360`) holds:
`E369`'s revisit (`860af138`, LE-29) split D9 into D9a and D9b, and this file reads them
separately, as `E369`'s own ⚑ asks (`E369 SPEC:391`).

**This element builds on two unbuilt SPECs and what lies beneath them.** `E369` (SPEC
`audited`) step 2 brings F2s, M1, S.6 and the slice record, and beneath it `E346` steps 1 to
3 and 5, `E363` steps 1 to 4, `enforcement/N8`, `E176` step 3 and `LE56`. `E372` (SPEC
`audited`) brings F7q and K, which step 2 here reads, with `E368` steps 1 and 2 beneath it
(`E372 SPEC:22-25`). None of them exists under `lib/`. This file is written against those
SPECs, and every `lib/` and `tools/test/` line it cites is one those builds move. The table
names each; step 0 re-takes every one by name at its base.

| cited here | moved by | how |
|---|---|---|
| every path under `lib/lowering/tal/`; `TalTy`, `TalSig`, `tal-ty=?`, `tal-sub?` | `E330` | paths to `lib/lowering/lower/`; `LowerTy`, `LowerSig`, `lower-ty=?`, `lower-sub?` (`E330 SPEC:44-48`). Every `E330` edit keeps line counts (`:308`) |
| `check.chiral:148-156` `ck-args`, `:169-185` `ck-app`, `ck-src`, `ck-void` | `E346` step 2, `E363` step 2, `E368` step 1, `E369` step 2, `E372` step 1 | `ck-args` on the walk state and `tal-sub?`, facts and ties read at a `tt-rng` or `tt-len` seat (`E346 SPEC:76`); F7's substitution and its `tt-len` tie check in `ck-app`; F7c, F7e, F7k and the aliased ghost read as its source in F7's substitution (`E363 SPEC:200-203`, `:213`); F7el and `tck-elem-meet` (`E368 SPEC:31`, `:87`); J1 and M1 in `ck-app` (`E369 SPEC:89`, `:91`); F7q ahead of `tal-sub?` at a `tt-cmp` seat (`E372 SPEC:187`) |
| `check.chiral:246-275` `ck-instr` (`:268` `i-blen`), `:281-296` the walk, `bind-dsts`, `:328-349` `ck-branches`, `seed-params`, `ck-fn` | `E346` steps 1 to 3, `E363` steps 1 and 2, `E368` steps 1 and 2, `E369` step 2, `E372` steps 1 and 2 | the walk state (register file, facts, length ties, comparison records), F1 to F12 (`E346 SPEC:215-228`); G2's alias and the capacity tie table (`E363 SPEC:208-213`); the element tie; F2s, the library list, the slice record; the `tt-cmp` seed; `tck-fn-acc` and its call and return records (`E372 SPEC:215`). No line keeps its number |
| `lib/lowering/settle.chiral` (S, S.3p, S.6, K, T8, T9), `tck-fn-acc`, `prog/settle-census.chiral` | `E363` steps 2 to 4 create them; `E369` step 2, `E368` step 2, `E372` step 2 extend them | cited by SPEC section and name; none exists at HEAD |
| `lib/lowering/upper/lower.chiral:240` (the `bbuf-used` arm), `:311-313` (`let` binds the value's register) | `E346` step 1, `E363` steps 1, 3 and 4; `E368` step 2, and `E320` step 1 and `E371` step 1 where built (`E372`'s `upper/lower.chiral` row, `E372 SPEC:33`) | the `Bx` field on `i-sput`'s line (`E346`'s `upper/lower.chiral:237-240` row), `i-bget` for `bget`; `LCore`'s ghost arms above `:124` and the ghost env entries; `lc-elem`, the jump mode, the coverage helpers. The store `(i-sput (sw64) p t i)` at slot `-1` and the `let` binding stay |
| `lib/lowering/compile-back.chiral:70` (`seal-bytes exit`), `:251-254` `opt-tfns`, `:259-275` `lower-pool` | `E363` steps 1 and 3, `E368` step 2, `E320` step 1 where built (`E372 SPEC:35`) | the seal exits spelled with `tt-ix (ix-capof 0)`, `seal-bytes exit` carrying none (`E363 SPEC:74`); `settle` called at `lower-pool`'s `nil` arm (`E363 SPEC:79`); `nc-elem`. `Bbuf` in, `tt-bytes` out stays |
| `tools/test/slice-entry.sh`, `prog/gate-slice-entry.chiral`, `prog/e369-slice-entry-subject.chiral`, `tools/test/samples/e369/` (`census.tsv`, the D fixtures) | `E369` steps 1 and 2 create them | Phase 168 (`E369 SPEC:283-287`); cited by row name |
| `tools/test/outline-facts.sh`, `prog/e372-outline-facts-subject.chiral`, `tools/test/samples/e372/` (`census.tsv`) | `E372` steps 1 and 2 create them | Phase 170 (`E372 SPEC:194-197`); cited by row name |
| `prog/gate-region-buffer.chiral:331` (Phase 61's `Q`), `tools/test/apply-word.sh:147` (Phase 25's `E185_BASE_REV`), `tools/test/samples/e39/corpus.tsv` (Phase 58), Phase 164's census lines | every image-moving step before this one | re-pinned in place by each; re-read at the base |
| Phase numbers 168 and 170 | `E369` and `E372` step 0 | each takes the next free number if its own is taken at its base (`E369 SPEC:164-168`, `E372 SPEC:154-160`); read by the landed `run_phase` line |

Unmoved by every prerequisite: `lib/typing/refine.chiral` (`E346 SPEC:87`; `E369 SPEC:45`),
`lib/memory/buf.chiral`, `lib/protocol/wire.chiral`. `lib/lowering/x64/mach.chiral:671`
`x-bnw` and `:757` `x-bln` are re-read by name, since `E319`, if built, appends a `Mach`
field above them.

## 1. Deliverable

- **After this runs:** `ck-fn`'s walk reads two registers as one value where they are
  joined by length ties to subject registers whose file type is not `Bbuf`, the join closed
  transitively: `tck-rep` answers the least register of that class, `ck-args` maps the held
  and the seat `Constraint`'s symbolic keys through it before `tal-sub?` and `entails`, M1
  drops a seat's `(s-le, k)` where the argument and `k` share a representative, `E372`'s F7q
  matches a comparison record's operands by representative, and K re-keys a fact to a
  position passing a register of the key's class; S.6 passes `j` where `j` is tied to the
  subject, else the least tied register at or above 0, and its candidate search goes.
  `E369`'s D9a is rewritten and its run prints the slice; nothing the walk refused before
  is admitted save through a tie class, and no fact or tie is produced.
- **Chosen shape:** Shape R (design §5, `:210-232`), its subjects and representative at
  decisions 2 and 3 (`:222-223`), its soundness at decision 4 (`:224`). This file sequences
  it and states what the four planned shapes force on it.
- **Non-goals:** equality from an `=i` guard, a register copy, or two registers holding one
  cell (decision 9, `:229`, residue R5); a `Bbuf` subject (decision 2); joining through
  `E363`'s capacity ties, its `tt-ix` references or `E368`'s element ties, which keep
  register identity (the design's classes are length ties alone, `:139-140`); the `tt-len`
  seat check itself, which keeps F7's direct tie (a candidate S.6 passes is directly tied,
  and the design names only key reads, `:144-145`); any fact, tie or kill rule.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| `refine.chiral:13-18`, `:77-89`, `:93-104` | keys are bare `I64` registers compared by `fact-eq`; `entails` unchanged (`:73` of the design's table) | `fact-eq` compares tag and key by `=i`; `sym-subset` is membership; `entails` takes two `Constraint`s and nothing else; `E346` keeps the file unchanged (`E346 SPEC:87`) | constrains: the map is applied in `check.chiral` before `entails` is called, as a helper `tck-rep-c` rebuilding a `Constraint` with each symbolic key replaced by its representative; `refine.chiral` stays untouched, so `E363`'s antitone reading of `entails` (`E363 SPEC:80`) is untouched too |
| `E346`'s `ck-args` (`E346 SPEC:76`, `:227-228`) and F7 (`E346 SPEC:222-223`) | the key map sits in `ck-args`, "3" lines (`:176-177`) | F7 substitutes the callee's positions by the caller's registers, then `ck-args` reads the argument's facts and ties at a `tt-rng` seat and calls `tal-sub?`, whose `tt-rng` pair is `entails`; `ck-args` serves F7, F9 and F10 (`:74` of the design's table) | agrees: `ck-args` applies `tck-rep-c` to both the held and the substituted seat `Constraint` at a `tt-rng` seat, so F9 at a jump and F10 at a return read the classes as F7 does. A `tt-len` seat keeps F7's direct tie check (§1) |
| `E346`'s tie table; `E363`'s alias and capacity table (`E363 SPEC:208-213`) | `tck-rep` reads "the tie table" (`:168-171`) and an aliased ghost resolves "through G2's alias first" (`:174`) | `E346` holds length ties `r ~ len(p)`; `E363` enters G2's alias `g = r` "in the tie table" and keeps capacity ties in a table "beside" it; neither SPEC fixes whether the alias shares the length list's entry type; F7 already reads an aliased ghost as `r` in its substitution (`E363 SPEC:211-213`), before `ck-args` reads the seat; G2 enters an alias only for a ghost argument at a call (T6, `E363 SPEC:70`) and gives `g` an interval and no symbolic fact | constrains: `tck-rep` reads length-tie entries alone, capacity ties sitting in their own table (`E363 SPEC:209`) and an alias entry, where it shares the list, skipped by its kind. The design's "through G2's alias first" (`:174`) is met by F7's substitution, so every key reaching `tck-rep` is already resolved and `tck-rep` takes no alias step of its own: one would be dead code, and its mutant equivalent. Step 0 reads the landed representation by name, and row QA, Q2's twin through a ghost copy, pins the order |
| the subject's file type (decision 2) | the exclusion "reads the subject's file type" (`:224`) | the register file maps a register to its `TalTy`; a `Bbuf` handle is `(tt-data "Bbuf" …)`, as `ck-carrier-in?` reads carriers by name (`check.chiral:218-224`); `bbuf-used` lowers to `(i-sput (sw64) p t i)` (`lower.chiral:240`), which defines no register, so F8 kills no tie there | agrees: `tck-rep` skips a tie whose subject's file type names `Bbuf`; the store leaves ties live, which is the exclusion's reason; row Q5 and mutant MR5 |
| the closure (decision 3, `:223`) | a scan "repeated until the class stops growing" (`:177-178`) | the tie table at one instruction is a finite list; each round adds registers drawn from it | constrains: the closure iterates at most as many rounds as the table holds entries, each round adding every register tied to a subject that a member is tied to; the least member is returned. A bounded loop keeps `ck-fn` one pass (decision 6, `records/author-calls.md:775`); mutant MR6 runs one round |
| `E369`'s M1 (`E369 SPEC:91`) | M1 compares representatives (`:173`, decision 8) | M1 sits in F7 after substitution and before `entails`, dropping each `(s-le, r)` whose `r` is the argument's own register | agrees: M1 drops each `(s-le, r)` with `tck-rep r` equal to `tck-rep` of the argument; a `SymOp` is never mapped, so D11 and D12 hold; its own mutant MM1r, apart from the key map's MRk |
| `E369`'s S.6 and slice record (`E369 SPEC:87-88`, `:236-244`) | S.6 collapses: `j` where tied, else the least tied register at or above 0 (`:242-243` of the design) | the slice record holds the registers tied to `len(s)` and, per register, the first failing seat; the candidate fills position 3 alone, deciding seat `j`'s `(s-le, 3)` and seat `n`'s `tt-len 0`. Under `tck-rep` every candidate directly tied to `s` has one representative, so seat `j`'s mapped atom is the same under each, and each passes the `tt-len` check | agrees: S.6 takes `j` if the record lists it, else the least listed register at or above 0, and reads that candidate's verdict; the search and its order go. The record keeps its fields. D9b's output (passing `m`) holds; its mutant MR7 takes the least register over `j` and passes `n` (`E369 SPEC:391`) |
| `E369`'s MS4 (`E369 SPEC:331`) | MS4 retires (`:240-241` of the design, read through the end note `:360`) | MS4 orders the candidate search ascending; with the search gone it names no code | agrees: MS4 is retired from Phase 168 and MR7 takes D9b's mutant slot |
| `E372`'s F7q (`E372 SPEC:187`, Q4) | F7q compares operands by representative (`:173-174`) | F7q reads the caller's record `(op, a, b)` and the seat's operands after substitution, by register | agrees: two comparisons through `tck-rep`; mutant MR3 |
| `E372`'s K and its call record (`E372 SPEC:215`, `:220-224`; its §2 `tck-fn-acc` row) | K re-keys a key to a position passing "an equal register" (`:77` of the design's table) | K lives in `settle.chiral`, untrusted, and reads `tck-fn-acc`'s call record: per argument position the held facts, the ties naming the register, F5's record naming it as `c`, and any ghost aliased to it (`E372 SPEC:76`). It holds no tie table at the call, so it cannot compute a key's class itself | constrains: the call record gains, per argument position, the register's `tck-rep`, per symbolic key in its facts the key's `tck-rep`, and per operand of its F5 record that operand's `tck-rep`; K re-keys a key or a record operand to the first position whose recorded representative equals its own, before counting it `unprojectable`. `ck-fn` re-checks every seat K writes, so the record stays untrusted |
| the order against `E372` | "whichever lands second carrying them" (`:257`, `:333`) | F7q lands at `E372` step 1 with no producer of `tt-cmp`; K, the producer, lands at its step 2 (`E372 SPEC:208-224`) | constrains: step 2 here waits on `E372` step 2. F7q by identity before K writes a `tt-cmp` seat reaches no seat, so the interval holds no split verdict; if `E372` step 2 lands after this element, both reads are owed to its build (§5, owed note 1) |
| `E363`'s S and its monotonicity (`E363 SPEC:80`) | decision 5: fewer ties give a finer class (`:225`) | S drops seat atoms until the walk meets every call; a verdict under `tck-rep` reads ties, and no rule reads a tie's absence | agrees: S weakens less where a caller guarded on a second tie; Phase 164's census lines move where the corpus holds one, re-pinned in the step |
| the census shape (`:117-129` of the design); `lib/protocol/wire.chiral:41-47` | 25 sites hold a second read of the same subject | the live instance guards by `(and (<=i 8 size) (<=i size (blen buf)))`, one `and`, which F5 reads as no `tt-case` on a comparison; `opt-tfns` runs `fold` alone (`compile-back.chiral:251-254`) | agrees: the count is an upper bound, and the gate pins only measured moves (rows I3, C2); no row leans on the census figure |
| `upper/lower.chiral:311-313`; `expr-case` outlining (`E369 SPEC:96`) | proved rows guard in tail position | a `let` binds the value's own register; a non-tail case is outlined | constrains the gate: proved rows nest their guards as tail cases; every tied register a row names is used after the call or by a guard, so no fold drops it; the redefinition in MR-K is a hand-built pool, since lowered code never redefines a `let` register |
| `check.chiral` outside the closure until `N8`; mutants (`E369 SPEC:99`) | every mutant run (`:288-321`) | `E369`'s subject links the `lib/` it was built over | agrees: every mutant here edits `check.chiral` or `settle.chiral` in a scratch `lib/` and runs on `E369`'s or `E372`'s subject; end-to-end fixtures run under the promoted compiler with none |

- **Constraints carried into §3:** `tck-rep-c` in `check.chiral`, `refine.chiral` unchanged;
  length-tie entries alone, an alias already resolved by F7; the `Bbuf` skip by file type; the
  closure bounded by the table's length; M1 by representative; S.6's pick from the existing
  record; MS4 retired, MR7 in its place; F7q by representative; K reading representatives
  from the call record; step 2 after `E372` step 2; tail-position guards and used tied
  registers in proved rows; mutants on the subjects.
- **Refusals:** none. Every target admits Shape R.
- **Prior art for the build's forks.** The design's sources stand for the shape: Go's
  `prove`, `GOPROVE:1436 "// Set all len Values for the same slice as equal in the poset."`,
  its representative the first `OpSliceLen` per slice id (`GOPROVE:1439-1442`, FD-234,
  `records/findings.md:6692`), and its closure the poset's,
  `GOPROVE:1437 "// The poset handles transitive relations, so Values related to"`; eBPF's
  linked scalar ids (LXBPFVERC, FD-214, `records/findings.md:6262`); `E363`'s G2 alias. Two
  forks are new at the build. *How the closure is computed*: Go's poset keeps the relation
  as state, eBPF stamps an id at a copy, both Shape U's model; Shape R recomputes from the
  ties at each read, so the bound is the table's length and no state needs a kill. *What K
  may learn of a class*: K reads representatives the walk wrote, the untrusted-producer
  shape (FD-175, `records/findings.md:5586`) that `E369`'s slice record already takes.
  A query for "union-find", "congruence closure", "transitive closure" and "representative"
  over `records/findings.md` found nothing beyond FD-177's pointer-identity conversion
  (`:5624`), which equates by node identity and does not bear on a tie. Nothing is owed.

## 3. Change plan (ordered, commit-sized)

Steps 1 and 2 touch `lib/` and owe the build rule (`docs/definitions/working-discipline.md`):
build-new, test, promote, generations from one blob until two consecutive agree, a non-empty
check before every `cmp`, a stop at `C4`. Each may move what images hold (S.6 rewrites a call
it kept, the compiler's own among them), so the first agreement is `C2 == C3` and `C1 != C2`
reports a correct build. One lib-touching build in flight at a time; a step built on an
older base is re-run on HEAD before it lands. Every compile runs under
`tools/contain/contain.sh`. Steps 1b and 2b touch `tools/test/` alone.

### Step 0: preconditions (no commit)

- **`E369` step 2** (SPEC `audited`, unbuilt): **both steps stop until it lands**, with
  `E346` steps 1 to 3 and 5, `E363` steps 1 to 4, `enforcement/N8`, `E176` step 3 and
  `LE56` beneath it (`E369 SPEC:142-158`).
- **`E372` step 2** (SPEC `audited`, unbuilt): **step 2 stops until it lands** (§2). Where
  it has not landed when step 1 does, owed note 1 goes to `E372`'s build.
- **The lock.** The promotion lock on `bin/chirality-bin`, taken and released as
  `E176 SPEC:221-227` states it, before and after steps 1 and 2.
- **A worktree of HEAD**, outside the shared tree; no other session's hunk staged.
- **Every cited line re-taken** by name beside the table at the head of this file: `ck-args`,
  `ck-app`, F7, M1, F7q, the tie table and G2's alias, `tck-fn-acc`'s slice and call
  records, `settle`'s S.6 and K, `x-bnw`, `x-bln`. A moved line is re-pinned, never
  re-decided.
- **The phases.** Phase 168 and Phase 170 read by their landed `run_phase` lines. This
  element adds rows to both and claims no phase of its own. At `860af138` 161 to 168 and
  170 are this lane's (`E369` 168, `E372` 170), 169 the enforcement lane's `E371`
  (`E371 SPEC:167`), 171 `E373`'s (uncommitted at `docs/elements/specs/E373-captured-child-stream-accumulates-linear-SPEC.md:318`);
  `E374`'s SPEC claims none.
- **The names** `tck-rep` and `tck-rep-c` grepped free under `lib/`, `prog/` and `tools/`
  (free at HEAD).
- **One heavy slice measured:** one build of `E369`'s subject over a scratch `lib/` under
  `contain.sh`, its time and peak beside `E369`'s step-0 figure; the eight new mutant
  `lib/`s of step 1 (MR1, MRk, MM1r, MR4, MR5, MR6, MR7, `E346`'s R7 mutant), less MS4's
  retired one, add seven such builds to Phase 168, and step 2's MR3 and MR2 add two to
  Phase 170. If that puts a phase over the
  suite's budget, the mutant tier runs in the expensive tier under
  `records/author-calls.md:549`, every mutant still run.
- **Baselines taken:** `tools/test/run-tests.sh`'s summary line; Phases 25, 58, 61, 143,
  164, 167, 168 and 170 (where built) at their pins; `e369/census.tsv` and `e372/census.tsv`;
  Phase 58's rows whose blobs hold `check.chiral` or `settle.chiral`.

### Step 1: `tck-rep`, its key and M1 readers, S.6 collapsed

- **Target:**
  - `check.chiral`, each name `tck-`-prefixed:
    - `tck-rep`: over the walk state's register file and length ties (an aliased ghost
      reaches it already resolved by F7, §2), the class of `x`: start from `x`; each round adds
      every register tied to a subject that a member is tied to, a subject whose file type
      names `Bbuf` skipped; stop when a round adds nothing or after as many rounds as the
      table has entries; answer the least member. `x` with no such tie answers `x`.
      About 20 lines, the closure 8 of them.
    - `tck-rep-c`: a `Constraint` with each symbolic key replaced by `tck-rep` of it, the
      interval, holes and `SymOp`s untouched. About 6 lines.
    - `ck-args` at a `tt-rng` seat: `tck-rep-c` on the held and the substituted seat
      `Constraint` before `tal-sub?`. About 3 lines.
    - M1: the dropped atom is each `(s-le, r)` with `tck-rep r` equal to `tck-rep` of the
      argument. About 2 lines.
  - `settle.chiral` S.6: the candidate is `j` where the slice record lists `j`, else the
    least listed register at or above 0; that candidate's recorded verdict decides the
    rewrite or the kept bound. The search over candidates and its order are deleted. About
    20 lines removed.
  - Phase 168's files: `slice-entry.sh`'s row D9, its D9a half re-pinned rewritten and the
    D9a half of `E369`'s fixture D9f (D9af here) expected to print the slice, its D9b half
    holding; MS4 deleted; D9b's mutant MR7 added; rows Q2 to Q7, QA and QS with mutants
    MR1, MRk, MM1r, MR4, MR5, MR6, MR7 and `E346`'s R7 mutant (§4); the subject's `check`
    and `settle` reading the new rows. `e369/census.tsv` re-pinned.
- **Build:** the cycle. Report the three sizes and the self-compile's S.6 counts beside
  step 0's.
- **Re-pins in this commit:** `e369/census.tsv`; Phase 58's rows whose ELF holds a newly
  rewritten call or whose blob holds a touched file, each listed with its count; Phase 61's
  `Q` where it moves; Phase 164's census lines where S kept a seat it dropped before, each
  listed.
- **Size:** about 31 lines into the trusted `check.chiral`; `settle.chiral` about minus 20;
  rows and fixtures about 110.

### Step 1b: Phase 25's base revision names step 1's commit

- **Target and change:** `tools/test/apply-word.sh`'s `E185_BASE_REV` default and the dated
  note, as `E369` step 1b, only where step 1 moved the compiler's image. **Build:** none.
  Phase 25 green. **Size:** S.

### Step 2: F7q and K read through `tck-rep` (after `E372` step 2)

- **Target:**
  - `check.chiral`: F7q compares the record's operands and the substituted seat operands
    by `tck-rep`, about 2 lines; `tck-fn-acc`'s call record gains each argument position's
    representative, each symbolic key's and each F5 record operand's, about 3 lines,
    untrusted.
  - `settle.chiral` K: before a key or a record operand is counted `unprojectable`, it is
    re-keyed to the first position whose recorded representative equals its own. About 5
    lines.
  - Phase 170's files: rows QF and QK with mutants MR3 and MR2 (§4); `e372/census.tsv`
    re-pinned where `unprojectable` falls.
- **Build:** the cycle; K writes a seat it dropped before only where the corpus holds such a
  block, so images move only there. Report the three sizes.
- **Re-pins in this commit:** `e372/census.tsv`; Phase 58, 61 and 164 where they move, each
  listed.
- **Size:** about 2 lines into the trusted checker and 3 into its untrusted record;
  `settle.chiral` about 5; rows about 30.

### Step 2b: Phase 25's base revision names step 2's commit

- As step 1b, naming step 2's commit, only where step 2 moved the compiler's image.

## 4. Conformance gate

- **Baseline:** Phases 168 and 170 do not exist at HEAD. This run measured nothing; step 0
  takes the summary line and Phases 25, 58, 61, 143, 164, 167, 168 and 170 at their pins,
  every row green there.
- **Expected:** Phase 168 green with step 1's rows and every mutant killed, D9a rewritten,
  MS4 gone; Phase 170 green with step 2's rows; every other `E369` and `E372` row holds its
  verdict (A1, K1, P1 to P6, D1 to D8, D10 to D12, R1 to R5, PN1, U1 to U3u, X1, X2, and
  `E372`'s PQ and PK rows, each holding one tie per subject, `:250-253` of the design);
  Phases 143, 164 and 167 green; Phases 25, 58 and 61 green on the re-pins each step lists.
- **Named phase:** Phase 168, "a proved slice call enters a check-free entry (E369)", for
  step 1; Phase 170, "the walk's facts carried across an outlined block (E372)", for step 2.
  Rows are added to each; no phase is new.

**Step 1 rows** (Phase 168; `check` rows are hand-built `TFn`s through `ck-fn`, `settle`
rows hand-built pools that `settle` rewrites, checks and writes to an ELF, `f` rows source
fixtures under the promoted compiler carrying no mutant). Register numbers follow binding
order.

| row | input | expected | mutant |
|---|---|---|---|
| D9a | `settle`: `(str-sub l k (str-len l))` under `(<=i 0 k)`, `(<i k n)`, `n` a second `(str-len l)` let-bound before the guards, below the inner application's `m` | rewritten passing `m` at seat `n`, `ck-fn` admits; the run prints the slice. Seat `i`'s `(s-le, m)` and `k`'s `(s-le, n)` share the representative `n`; seat `j` met by M1 | MR1 `tck-rep` answering its argument: kept, `order` |
| D9af | D9a's source, end to end | rewritten (the census names it), the run prints the slice | (D9a's) |
| D9b | `E369`'s D9b, unchanged | rewritten passing `m` (`j` tied, taken) | MR7 S.6 taking the least listed register over `j`: rewritten passing `n`, `ck-fn` admits; the printed registers move. Replaces MS4 |
| Q2 | `check`: callee `(p tt-bytes) (n tt-len 0) (i tt-rng (s-lt, 1))`; caller with `n1` and then `n2` from `(blen p)`, `i` guarded `(<i i n1)` in a tail case, passing `p, n2, i` | accepted | MRk the key map dropped from `ck-args`, M1's read kept: refused at F7, seat `i`; MR1: refused |
| Q3 | `check`: `w` and then `n` from `(blen q)`; `i-bnew p n` (F3 ties `n` to `p`); `m` from `(blen p)`; `i` guarded `(<i i w)`; a call at `(c tt-bytes) (k tt-len 0) (i tt-rng (s-lt, 1))` passing `p, m, i` | accepted: `m` and `w` joined through `n` | MR6 the closure run one round: refused at F7 (`m` resolves to `n`, `w` to `w`) |
| Q4 | `settle`: `bslice b i j` under `(<=i 0 i)`, `(<=i i j)`, `(<=i j n)`, `n` from `(blen c)`, `c` longer than `b`, `m` from `(blen b)` let-bound before the guards and printed after the slice; `j` at run time between `len b` and `len c` | kept, `end` (S.6 takes `m`; `n`'s class is `{n}`); the run exits 70, `bounds: nb-bslice end` | MR4 `tck-rep` joining ties to any subjects: rewritten, `ck-fn` sharing the mutant admits, the run reads past `b` and exits 0 |
| Q5 | `check`: `r1` from `(blen p)`, `p` a `Bbuf`; `i` guarded `(<i i r1)`; `bbuf-used` on `p`; `r2` from `(blen p)`; a call at `(p Bbuf) (n tt-len 0) (i tt-rng (s-lt, 1))` passing `p, r2, i` | refused at F7, seat `i` | MR5 `tck-rep` admitting a `Bbuf` subject: accepted |
| QA | `check`: Q2's twin through a ghost copy: callee `(p tt-bytes) (i tt-rng (s-lt, γ))`, `γ` its ghost parameter; the caller as Q2's, `(i-gcopy g n2)` before the call, passing `p`, `i` and `g` at the ghost seat, at `E363`'s representation | accepted: F7 reads `g` as `n2` (G2's alias), then `tck-rep` joins `n2` to `n1` | MR1: refused (the alias resolved, the class unread) |
| QS | `check`: `p` a `Bbuf`; `r1` from `(blen p)`; `i` guarded `(<i i r1)`; `bbuf-used` on `p`; `p` redefined in place by a typed `i-prim` of `seal-bytes exit` over `p`, its `prim-table` signature in the `CEnv`, so `p`'s file type is now `tt-bytes`; `r2` from `(blen p)`; a call at `(c tt-bytes) (n tt-len 0) (i tt-rng (s-lt, 1))` passing `p, r2, i` | refused at F7, seat `i`: F8 dropped `r1`'s tie at `p`'s redefinition, so a tie made while `p` was a `Bbuf` never meets the `tt-bytes` file type the exclusion reads | `E346`'s R7 mutant: `r1`'s tie survives the retype, its subject reads `tt-bytes`, `r1` and `r2` join: accepted. MR5 leaves it refused, since the tie is gone before any read |
| Q6 | `settle`: D9a's pattern over `bslice` with `n` from `(blen b)`; after the guards, `b` redefined by a smaller `i-bnew`, `m` from `(blen b)`, the call `bslice b k m`; `k` at run time between the two lengths | kept, `order` (`n`'s tie died at `b`'s redefinition, F8 cell side); the run exits 70 on `order` | `E346`'s R7 mutant, the cell-side tie kill dropped (`E346 SPEC:372-373`, `:408-409`): rewritten, `ck-fn` sharing the mutant admits, the run no longer exits 70 |
| Q7 | `check`: a direct `i-call` of `nb-bslice-in (b, i, m, n)`, `i` floored and holding `(s-le, m)`, `m` and then `n` from `(blen b)` | accepted: seat `j`'s `(s-le, n)` dropped by M1 | MM1r M1 comparing raw registers, the key map kept: refused at seat `j` |
| I3 | every corpus ELF | byte-identical to step 0's except rows holding a newly rewritten call, each listed with its count | (the rows above move it) |
| C2 | S.6's census for the corpus and the self-compile | `e369/census.tsv` re-pinned; each moved def listed | (the rows above move it) |

**Step 2 rows** (Phase 170, `E372`'s subject).

| row | input | expected | mutant |
|---|---|---|---|
| QF | `check`: a caller record `(<i, i, n)`, `n` and `m` each from `(blen b)`, passed at a `tt-cmp "<i" (cr-pos 0) (cr-pos 1)` seat whose operands substitute to `i` and `m`, every other seat met | accepted | MR3 F7q by register: refused, F7q |
| QK | `settle`: a guard `(<i i n)` in a non-tail case whose block is passed `i`, `m` and `b` and not `n`, `n` and `m` each from `(blen b)`, the `true` arm reading `b` at `i` floored by an earlier guard | the access proved (X2 through `tt-cmp`, as `E372`'s PK3a, `E372 SPEC:302`): K writes the scrutinee's seat `tt-cmp "<i"` at `i`'s and `m`'s positions, the record's `n` re-keyed to `m`'s, and `m`'s seat `tt-len`; `ck-fn` meets the call through QF's read | MR2 K re-keying by register alone: `n` counted `unprojectable`, no `tt-cmp` seat written, the access demoted |

- **Mutant:** every row names one except D9af, I3 and C2, which pin a fixture, a byte image
  or a census. Each mutant edits `check.chiral` (MR1, MRk, MR4, MR5, MR6, MM1r, MR3,
  `E346`'s R7) or `settle.chiral` (MR7, MR2) in a scratch `lib/` and runs on the phase's
  subject. A row whose mutant does not move it fails the phase.
- **The soundness boundary, row by row.** The `Bbuf` exclusion: Q5, MR5. The seal's retype
  (design decision 4, `:224`): the exclusion reads the subject's file type at the read, which
  is sound only because a retype in place is a redefinition F8 kills at; QS, `E346`'s R7. A
  fresh exit destination is a subject of its own, the exit carrying no tie
  (`E363 SPEC:74`), and the order that would move it, a `bbuf-used` after the exit, is a
  named limit (§5). The class closure: Q3, MR6. Ties to two cells: Q4, MR4. A tie killed by
  redefinition: Q6, `E346`'s R7. The
  `(cat B)` limit, a length word moved by a slot write whose index has no floor (design
  decision 4, `LE64.md:377`, `:382`), is not this element's to gate: `E346`'s B3 admits a
  `(cat A)` block only where every `i-sput` index entails `lo >= 0`, its Phase 143 row B3
  with the mutant that narrows the floor to a test for `-1` (`E346 SPEC:291-296`, `:467`,
  `:471`), and that phase is held green here.
- **Done when:** Phases 168 and 170 read green with every row of the landed steps and every
  mutant killed, D9a rewritten and MS4 absent, Phases 143, 164 and 167 green, Phases 25, 58 and
  61 green on exactly the re-pins each step lists, and the compiler converges at
  `C2 == C3` at each step.

## 5. Residue and links

- **Deliberately unbuilt:** equality from an `=i` guard, a copy, or two registers holding
  one cell (design R5, no row opened); `Bbuf` subjects (decision 2); class reads at
  capacity ties, `tt-ix` references and element ties (§1); the `tt-len` seat's direct tie
  (§1). Two named limits the rule shares with `E346`'s ties: a length word written by a
  slot write with no floor, `(cat B)` code (`LE64.md:377`, `:382`), held out of `(cat A)`
  by `E346`'s B3 (§4); and a `bbuf-used` on a `Bbuf` after its seal exit, an order the walk
  does not read and lowered code never writes, since no `Bbuf` outlives its block
  (`lib/memory/buf.chiral:9-13`), and whose write at `-1` sits outside `(cat A)`
  (`LE64.md:382`, question 9).
- **Owed, from this run, for the orchestrating session:**
  - (1) A note for `E372`'s SPEC: if its step 2 lands after this element, F7q's and K's
    reads through `tck-rep`, the call record's representatives, and rows QF and QK with
    MR3 and MR2 are its to carry (§2's order row).
  - (2) `E369`'s SPEC, once this element builds: D9a and §5's "two registers tied to one
    length read as equal" (`E369 SPEC:362-363`) read through this element; S.6's candidate
    order (`:88`) and MS4 (`:331`) retired, MR7 in MS4's place.
  - (3) The design's R3 and R4 stand (`docs/banks/bounds.md` §5 item 8; an FD row quoting
    `GOPROVE:1432-1442` with LXBPFVERC's linked ids).
- **Follow-on:** none minted. `lowering-and-emit/LE77`'s constant-length results and
  `enforcement/N18`, `N22` widen what reaches S.6; this rule reads whatever they tie.
- **Related:** [[arcs/lowering-and-emit-arc]] `LE64` (`E346`), `LE68` (`E363`), `LE71`
  (`E368`), `LE72` (`E369`), `LE76` (`E372`), `LE78` (this element); [[arcs/enforcement-arc]]
  `N8`; [[records/findings]] FD-175, FD-214, FD-234; [[banks/bounds]],
  [[banks/attack-position]].
