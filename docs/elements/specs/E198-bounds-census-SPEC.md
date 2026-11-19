---
element: E198
slug: bounds-census
title: "**The caller-indexed byte-access census: which of the prelude's 35 externs carry a caller-supplied value into a byte-cell seat, and what …"
design: arcs/parts/enforcement-N20.md
status: audited
updated: 2026-11-19
---

# E198 SPEC: **The caller-indexed byte-access census: which of the prelude's 35 externs carry a caller-supplied value into a byte-cell seat, and what …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/enforcement-N20.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Written at `HEAD` `4287de2d`. Every measurement below was taken there: a scratch
prototype of the behavioural root compiled once by `bin/chirality compile` and run
per case, a scratch skeleton of the structural root's import closure compiled and
run over the prelude, and a scratch model of the fold over `lib/lowering/tal/bytes.chiral`'s
`TIFn` bodies. All three ran under `tools/contain/contain.sh` with `ulimit -s unlimited`
and sit outside the tree. None is the deliverable.

Audited 2026-11-19 at `17b4dfc3`: `git diff 4287de2d 17b4dfc3` touches nothing
cited under `lib/`, `prog/`, `tools/test/`, the design, `records/author-calls.md`
or the position bank. Two cases re-run there through `tools/contain/contain.sh`,
one `bin/chirality run` each: `(str-find-from "abc" "c" -5)` exits 2 and a
2^40 `str-sub` exits 1 with empty stdout and stderr.

## 1. Deliverable

- **After this runs:** suite Phase 157 builds two producer roots and a native
  judge, and reds when the set of prelude externs whose lowering carries a
  caller-supplied value into a byte-cell seat changes, or when any member's
  out-of-range outcome is neither the ruled trap nor an entry in its residue
  with the outcome observed, a reason and an owning row. At `4287de2d` it reads
  8 members of 35 externs, 21 out-of-range cases, 21 residue entries and no
  case at the trap.
- **Chosen shape:** Shape E, the structural and behavioural halves as one
  element with one gate (design §5, `:278-286`), its judge native on `E208`'s
  floor and its residue in `docs/decisions/decision-census-gates.md`'s form
  (design §8, `:558-560`), its fold carrying the base-seat clause (`:554`).
- **Non-goals:**
  - no repair. Each member's trap belongs to its owner: `E176` (`str-sub`,
    `bslice`), `diagnostics/L7` (`bget`), `E302` (`str-find-from`'s negative
    start), `diagnostics/L8` (`unpack-u32`, `unpack-u16`, `brepeat`, `bover`);
  - no call-site count. `E314` holds the `nb-bslice` pair's sites
    (`records/bounds-census.md`); `L7` and `L8` owe the others;
  - no extern outside the prelude's 35 (design §2 `:157-165`, question 1);
  - no dominance analysis: a `ti-blen` anywhere on the chain passes a base seat
    (design `:554`, §2 `:171-173`);
  - no compile-time refusal of an out-of-range call (cell J, `enforcement/N18`
    to `N22`, held by `records/author-calls.md:796`).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the extern list, `lib/prelude/prelude.chiral:59-104`, `:130` | 35 externs, read through `lib/surface/sexp.chiral` (`:261`) | `read-all` (`sexp.chiral:269`) reads the whole prelude; the skeleton counted **35** `(extern …)` heads, matching `grep -c '^(extern '` | agrees |
| the same list once `E337` builds (`docs/elements/specs/E337-prim-port-SPEC.md:23`, audited, in the builds ahead) | the prelude holds the externs | `E337` moves the 35 `->` externs into `lib/ports/prim.port` and names *"E198's title and root reading the extern list from the prelude"* as a revisit it owes (`:327`) | **constrains:** the producer and the judge read whichever file holds the prelude's `->` externs at step 0's `HEAD`. The domain stays the prelude's primitives; the revisit is `E337`'s to run |
| the route read, `erase-prim`, `lib/lowering/tal/erase.chiral:266-282` | call it per name, read the `XI` arm (`:30`) | `xi-ok` wraps an `NInstr` defined in `lib/typing/erased-nf.chiral:28-41`; `erase-prim` yields only `en-prim`, `n-bget`, `n-blen` and `n-call`. The skeleton, `(erase-prim 99 name (0 1))`, read `bget` as `n-bget`, `blen` as `n-blen`, `bover` as `n-call nb-bover`, `+` as `en-prim` | **constrains:** the producer imports `typing/erased-nf` itself (and so stays legal under `E331`'s scope rule if that builds first); its case on `NInstr` names every arm, the nine `erase-prim` never yields printing an `unruled` line |
| the inline route | `n-bget dst p i` reads index `i` of buffer `p` | both seats are the extern's operands: `i` is source 1, `p` source 0, and no `n-blen` of `p` occurs | constrains: an inline `n-bget` emits seat lines for `idx` origin 1 and `base` origin 0, routine `n-bget`; `n-blen` marks its source measured and emits nothing |
| the routine table, `native-lib` (`lib/lowering/tal/bytes.chiral:804`) | 28 `TIFn`s, then 30 (§7) | 30 at `HEAD` (skeleton). `E176` puts `nb-bounds-fail` in `link-lib` (`lib/lowering/tal/sys-linkage.chiral:111`, 116 `TIFn`s; `E176` SPEC §2, the image row) and `nb-bslice` calls it | **constrains:** the fold looks a callee up in `native-lib` then `link-lib`, and a callee in neither is an `unruled` line. Without `link-lib`, `E176` landing would read as an unruled call |
| the fold's vocabulary, `TInstr` and `TCode`, `lib/lowering/tal/ir.chiral:21-39`, `:46-52` | `ti-prim` and `ti-const` propagate, `ti-call` carries taint to the callee's parameter, hits at `ti-bget` / `ti-bput` index and `ti-bnew` length (§4 Shape A `:210-219`) | 15 `TInstr` arms and 4 `TCode` arms. `ti-callee` (`:60-77`) is the precedent for a case with no `_`, so a new arm (`E300`'s `ti-ncase` and `ti-conn`, `E176` SPEC §2) fails the compile | **constrains:** every arm is named. Rules for the arms the design left unnamed, each the least that keeps the measured result: `ti-con`, `ti-lit`, `ti-bnew` results carry no origin; `ti-cona` carries the union of its fields; `ti-bget`'s result carries its base's and index's origins; a boxed `ti-tcase` binder carries its scrutinee's; `ti-calln` gives each result the callee's summary; `ti-sget`, `ti-sput`, `ti-sys` and `ti-bptr` print `unruled` when an operand carries an origin and nothing otherwise (no prelude route reaches one at `HEAD`) |
| a call's result | not stated | measured on the model: if a call's result carries the union of its arguments' origins, `i64->str` becomes a member (`nb-digits`' count reaches `ti-bnew 7 6` in `nb-i64s`, `bytes.chiral:304-328`) | **constrains:** a call's result is the callee's return summary, the union at its `ti-ret` / `ti-retn` registers, kept per routine and origin vector and iterated to a fixpoint. Origins are extern parameter positions, so a vector is a few `I64` bit masks and the memo is finite |
| `ti-blen`'s result | not stated | measured: if it carries its source's origins, `str-cat` and `bcat` become members, and `brepeat` and `bover` gain index seats | **constrains:** a `ti-blen` result carries no origin; a length read off the cell is the cell's own |
| the base-seat clause (design `:554`) | a `ti-bget` or `ti-bput` whose base carries origin *k* is a hit when no `ti-blen` of origin *k* occurs on the chain | measured: `nb-bover` takes `blen` of operands 0 and 1 (`bytes.chiral:778-779`) and none of 2; `nb-bover-go` reads operand 3, the `Pix`, at constants (`:676`, `:689`, `:706`, `:723`, `:739`). The model finds `bover` through the base seat alone. Removing the measured-mark makes `str-eq`, `str-find`, `str-cat` and `bcat` base members | agrees. Of §2's five negative controls (`:104-105`) none hits with the clause and four hit without the `ti-blen` mark, so the mark is load-bearing |
| the population at `HEAD` | 7 of 34 at 2026-09-10, `bover` an eighth (§8) | the model and the inline rule give **8 members of 35**: `bget` (idx, base), `str-sub` and `bslice` (len in `nb-bslice`, idx and base in `nb-copy`), `str-find-from` (idx in `nb-match`), `unpack-u32` and `unpack-u16` (idx, base), `brepeat` (len), `bover` (base). 17 seat lines | agrees |
| who runs a case | the front end runs one process per case and writes each status to a file it names (§6 `:360-362`; §8's position table, row 1) | `tools/test/guard-audit.sh:28-29`: *"No `timeout`: every deadline is the judge's, through gj-run"*; `gj-run-argv` (`lib/evidence/gate-judge.chiral:163-190`) holds the deadline and reads the status from `wait`; Phase 116's judge runs its subjects that way (`prog/gate-guard-audit.chiral:113-127`) | **constrains:** the front end builds and writes one input file per case; the judge runs each case through `gj-run-argv` as `/bin/sh -c 'exec "$0" <"$1"' <probe> <case-file>`. The `exec` keeps a signal a signal: a pipe through the shell turns SIGSEGV into exit 139, the forged-status class row 2 of the table names. The status comes from `wait`, which no subject can write, and that holds row 1 more strongly than a file the front end writes |
| the outcome set | four values, death split into the trap and the fault (§5 `:290-293`, §7 `:446`) | measured, 32 runs: a fifth outcome, **exit 1 with no output**, `nb-arena-fail`'s ceiling code (`lib/lowering/tal/sys.chiral:118-128`) when `nb-bslice` asks `ti-bnew` for 2^40 bytes; and a clamp the probe cannot see: `(str-find-from "abc" "c" -5)` returns 2, the in-range answer, because the read before the buffer lands in the cell's length word | **constrains:** the vocabulary is `answer` (a returned value equal to the case's in-range or clamped answer), `sentinel`, `value`, `trap` (status 70 with a `bounds: ` line on stderr, `E176` SPEC `:20-21`), `ceiling` (exit 1, empty stdout and stderr) and `signal-<n>`. Anything else reds. Shape E is unchanged and the target stays the trap (§7 `:444`) |
| `str-find-from`'s forward side | a member case (§2 `:93`) | `nb-bfind-from` returns `-1` before any read when `start + needle_len > haystack_len` (`bytes.chiral:359`); no access leaves the buffer there, and §8 lists only the negative start as `E302`'s entry (`:558`) | agrees: the forward case is a control row asserting the guard's sentinel, origin `bytes.chiral:359`. Removing the guard reds it |
| `str-find-from`'s negative cases after `E302` builds (`docs/elements/specs/E302-splitting-string-costs-length-byte-SPEC.md:125`) | none | `E302` refines the start `(>= 0)`; a negative start then fails to compile (*"cannot prove refinement"*, the same row) | constrains: `E302`'s build deletes the two cases and their entries, or the probe stops compiling and Phases 7 and 157 red. The seat also reaches the probe's in-range `str-find-from` control and `j`: their start is a constant plus the input digit `d`, so they compile under `E302` only if the checker proves that sum `(>= 0)`. Step 1 forms `d` so it can, or `E302`'s build carries those two cases with `k` and `l`. Stated to `E302` in §5 |
| constant operands under `E333` (`docs/elements/specs/E333-fold-rules-SPEC.md`, in the builds ahead) | none | a fold rule that evaluates a byte operation on constants would move a case to compile time | constrains: every probe operand is offset by a digit read from the case file (`0`), so no operand is a compile-time constant |
| the residue entry, `GjEntry` (`gate-judge.chiral:296`) | an entry names its routine's `file:line`, the outcome, the reason and the owner (§8 `:558`) | `gj-entry` carries site, reason and owner; `gj-residue` (`:349`) gives unlisted, stale, unreasoned and unowned | constrains: the residue module declares its own entry (case site, outcome, routine `file:line`, reason, owner), maps each to a `GjEntry` keyed `<extern> <side>` for `gj-residue`, and the judge compares the outcome separately |
| the view (`decision-census-gates.md:44-51`) | the judge prints the decision's view (§8 `:558`) | on a pass the view prints each node's change since the last dated reading; `records/census-readings.md` holds such readings, appended by a judge under `--record` (`prog/gate-registration.chiral:19`, `:49`) | **constrains:** a `## Byte seats (E198)` section in `records/census-readings.md`, its `CR-byteseat-<n>` rows written only by `bash tools/test/byte-seat.sh --record`. One file beyond §6's list |
| Phase 7, `tools/test/run-tests.sh:184` | three roots, 104 → 107 (§6 `:368-372`) | at `4287de2d` 115 tracked files carry `^(def compile-main`, 8 are `*_reject_*`, 3 are `KNOWN_FAIL`: **104**. A judge's entry is `<basename>-main`, aliased to `compile-main` only inside `judge_blob` (`tools/test/judge.sh:6-8`, `:45-48`), so the judge is not swept | **constrains:** two roots enter, **104 → 106** at this `HEAD`; step 0 re-derives it |
| the phase number | the first free (`records/author-calls.md:73`) | claims run to 155 (`E213`); 154 is left to `E358` (`docs/elements/specs/E213-gate-witness-SPEC.md:193-195`); 156 is claimed by `E359`'s SPEC, untracked and written beside this run (`docs/elements/specs/E359-unchecked-code-runs-only-under-SPEC.md:24`); no claim of 157 in `tools/test/`, `docs/`, `records/` or `.planning/` | constrains: **Phase 157**, re-grepped at step 0 |
| the judge's closure (`records/author-calls.md:545`) | imports neither `lowering/tal/erase` nor `lowering/tal/bytes` (§8 `:560`) | the skeleton's closure holds both and compiles to a 1,180,031-byte ELF, peak 347 MB, with no duplicate label among `surface/sexp`, `lowering/tal/sys-linkage` and `lowering/tal/erase`. The floor's own closure, `lib/evidence/gate-judge.chiral:28-34` followed through `evidence/expect`, `evidence/host-stop` and `runtime/proc`, is 19 modules and holds no `lowering/`, `surface/` or `typing/` module (re-read at `17b4dfc3`) | agrees: the producer carries that closure and the judge reads its lines |
| the precedent front end and judge (`tools/test/guard-audit.sh`, 163 L; `prog/gate-guard-audit.chiral`, 331 L; `tools/test/judge.sh`) | the basis for both (§6 `:360-365`) | `judge_build` builds with the promoted binary; mutants are needle and replacement files the front end applies once each and builds (`guard-audit.sh:80-112`); the judge gets paths as stdin lines | agrees |
| what `E314` built (`tools/bounds-census/census.py:1-15`, Phase 116, `run_phase 116` in `tools/test/run-tests.sh`; ledger `docs/elements/ledger.md:567`) | `E198` builds none of it (design §8 `:552`) | `E314` classes every `str-sub` and `bslice` call site by what proves its three bounds, in Python with its own reader, against `verdicts.tsv`; Phase 116 judges that table. Nothing in it enumerates externs, folds a routine or runs an out-of-range case | agrees: no step here counts or classes a call site, and `prog/gate-guard-audit.chiral` and `tools/test/guard-audit.sh` are read as precedent only, never imported or edited |

- **Constraints carried into §3:** the input file is re-read at step 0
  (`E337`); `typing/erased-nf` imported; `link-lib` in the routine table; every
  `TInstr` and `TCode` arm named; return summaries per origin vector; `ti-blen`
  results clean; the judge runs the cases; the six-outcome vocabulary;
  `str-find-from`'s forward side a control; operands offset by an input digit
  the checker bounds at zero or above;
  the residue's own entry type; the readings section; Phase 7 104 → 106;
  Phase 157.
- **Refusals:** one detail, no shape. Design §6 `:360-362` has the front end
  run each case and record its status in a file; the judge runs the cases
  instead (the row "who runs a case"), which `guard-audit.sh:28-29` and
  `records/author-calls.md:546` force and which holds the position table's
  rows 1 and 2 more strongly. Every constraint above leaves Shape E, the
  membership list, the residue form and the target as the design set them.

### Prior art

[[records/findings]] FD-63: every surveyed source counts a halting bounds check
as enforcing, so `:96`'s ENFORCED needs every access path enumerated, which is
the structural half. FD-137: Go and Rust send an index failure to one
out-of-line routine the compiler targets (`goPanicIndex`, `panic_bounds_check`),
the shape `E176`'s `nb-bounds-fail` takes and the `trap` outcome reads. FD-220:
a harness keeps its result lines apart from what its subjects print, which the
judge's grammar and the status-from-`wait` rule carry. Query run:
`grep -i -c geiger records/findings.md`, 0. **Owed research, unpinned:**
cargo-geiger's per-crate count of `unsafe` uses, the nearest published census
by primitive (design `:593`). It bears on the census's form and changes no step
here.

## 3. Change plan (ordered, commit-sized)

None of the new files is in `prog/compiler.prog`'s closure and no step edits
`lib/`. The build rule's check is the compiler's blob: at the end of each step
`chirality_blob_file "lib:prog" prog/compiler.prog` is non-empty and
byte-identical to step 0's, and at the end of step 3 `C1` built from it is
non-empty and `C1 == C2`. Nothing is promoted.

### Step 0: re-take at the step's own `HEAD`
- **Target:** the tree. No commit; record each reading in step 1's message.
- **Change:** measure and record:
  - Phase 157 is still unclaimed in `tools/test/run-tests.sh`, `docs/`,
    `records/` and `.planning/`; if not, the next free;
  - Phase 7's figure, by `tools/test/run-tests.sh:184`'s own grep, less
    `*_reject_*` and `KNOWN_FAIL`: 104 at `4287de2d`;
  - which file holds the prelude's `->` externs (`lib/prelude/prelude.chiral`,
    or `lib/ports/prim.port` once `E337` built) and its `(extern` count, 35;
  - whether `E176` step 3 built: if so the eight `str-sub` and `bslice` cases
    read `trap` and carry no entry;
  - whether `E302` step 2 built: if so the two negative `str-find-from` cases
    are out of the probe and the residue;
  - whether `E300` or another arm landed in `TInstr` or `TCode`
    (`lib/lowering/tal/ir.chiral:21-39`, `:46-52`);
  - the routine `file:line` each entry names (§4's table), re-grepped.
- **Size:** S.

### Step 1: the behavioural root
- **Target:** `prog/byte-seat-probe.prog`, new; Phase 7.
- **Change:** imports `prelude/prelude` and `ports/ports`. `compile-main` reads
  at most 4 bytes of stdin; under 2 bytes it returns 24. Byte 0 is the case
  letter, byte 1 a digit whose value `d` is added to every operand. `d` is
  formed so the refinement checker bounds it at zero or above, which keeps the
  in-range `str-find-from` calls compiling once `E302` builds (§2). One `case`
  arm per letter in §4's table calls one member once and returns 20 when the
  result equals the case's in-range or clamped answer, 21 when it equals the
  case's sentinel, 22 otherwise; an unknown letter returns 23. Each comparison
  picks a constant, so no status is a value the probe read, and it prints
  nothing. Header comment: what it is, the statuses, that the judge in
  `prog/gate-byte-seat.chiral` holds the table. Basis: the scratch prototype,
  32 cases in 62 lines, compiled once and run at `4287de2d`.
- **Size:** S, 80-110 L.

### Step 2: the structural root
- **Target:** `prog/byte-seat-census.prog`, new; Phase 7.
- **Change:** imports `prelude/prelude`, `prelude/list`, `ports/ports`,
  `surface/sexp`, `lowering/tal/ir`, `lowering/tal/bytes`,
  `lowering/tal/sys-linkage`, `lowering/tal/erase`, `typing/erased-nf`. Reads
  stdin to EOF (the loop of `prog/optimizer-census.prog:58-63`), `read-all`,
  keeps the `(extern NAME TYPE)` heads in source order, arity = the arrow
  form's length less two. Per extern, `erase-prim 99 NAME (0 … arity-1)`; per
  route, §2's rules: `en-prim` nothing; `n-bget` the two inline seats; `n-blen`
  nothing; `n-call f` the fold of `f` from the vector where operand *k* carries
  origin *k*. The fold is §2's: origin bit masks per register, a memo of
  routine and vector to return summary iterated to a fixpoint, the extern's
  measured mask the union of every `ti-blen` source on its chain, index and
  length hits as they occur, base hits after the chain is folded (origin not in
  the measured mask). Output, one line each, single spaces, atoms and decimal
  integers only:
  - `extern <name> <arity> <route> <routine>`, route one of `prim`, `inline`,
    `call`, `refused`; routine the `TIFn` name, `n-bget`, `n-blen` or `-`;
  - `seat <extern> <seat> <routine> <origin>`, seat one of `idx`, `len`,
    `base`, deduplicated;
  - `unruled <extern> <routine> <arm>`;
  - last, `count <externs> <members> <lines>`, lines counting every line above
    it and itself; exit 0. A read error prints `read-error <pos>` and exits 1.
  Expected at `4287de2d`: 35 extern lines, 17 seat lines, no `unruled`,
  `count 35 8 53`.
- **Size:** L, 300-380 L (design §6 `:354-356`).

### Step 3: the gate, Phase 157
- **Target:**
  - `tools/test/census/byte-seat.chiral`, new: the residue. A data module
    importing `prelude/prelude` and `evidence/gate-judge`, its header naming the
    owners read and cited, and `byte-seat-entries`, one entry per §4 row,
    with the mapping to `GjEntry`.
  - `prog/gate-byte-seat.chiral`, new: the judge, entry `gate-byte-seat-main`,
    importing the floor, the preludes, `runtime/proc` and `byte-seat`, and
    nothing of `lowering/`, `surface/` or `typing/`. Its header lists the input
    lines, the rows and the mutants of §4. It holds the case table (letter,
    extern, side, kind, the control's status), the six-outcome reader of §2 and V1's constructed results over it, the
    grammar check of §4's position rows, the residue accounting through
    `gj-residue`, the outcome comparison, the view (member, side, outcome,
    owner; on a failure only the blocking items, each with its fix line), and
    under `record yes` the next `CR-byteseat-<n>` row with the previous one
    `RETIRED`, as `prog/gate-registration.chiral` writes `CR-reach-<n>`.
  - `tools/test/byte-seat.sh`, new: the front end on `guard-audit.sh`'s
    pattern. Builds the two roots and the seven source mutants (§4) with the
    promoted binary, writes one case file per letter (`<letter>0`), hands the
    judge stdin lines (`census <elf>`, `probe <elf>`, `externs <path>`,
    `case <letter> <file>`, `mut <M> <kind> <elf>`, `readings <path>`, and under
    `--record` `record yes`, `date`, `commit`), builds the judge with
    `judge_build` and runs it last. It judges nothing and has no `timeout`.
  - `tools/test/samples/e198/mut/<M>.new` and `.old` for MS1-MS5, MB1, MB2.
  - `tools/test/run-tests.sh`: `run_phase 157 "the byte-seat census (E198)" byte-seat.sh`.
  - `records/census-readings.md`: the `## Byte seats (E198)` section and
    `CR-byteseat-1`, written by the first `--record` run, never by hand.
- **Change:** as listed. One commit, since the judge, its residue and its front
  end are one gate. The registration witness (`tools/test/run-tests.sh:461` at `17b4dfc3`, no phase number) stays green: the new script is
  registered, the judge follows `judge.sh`'s naming, both roots are named by a
  run-set script.
- **Size:** L. Judge 330-400 L (`prog/gate-guard-audit.chiral`'s 331 plus the
  readings write), front end about 130 L, residue about 60 L.

### Step 4: on the way out
- **Target:** `docs/elements/catalog.md:650`, `docs/elements/ledger.md:474`,
  the roster row at `docs/arcs/enforcement-arc.md:574`,
  `docs/definitions/status-ledger.md`, `records/enforcement-arc.md`.
- **Change:** the roster row `built` with the date and Phase 157's reading;
  the catalog and ledger rows to built with the measured population; the
  status-ledger rung; one six-field `records/enforcement-arc.md` row for what
  the build measured against the design's claims (the ceiling outcome, the
  clamp hidden by the length word, Phase 7's 106). Appended at the end of each
  cited file, never inserted.
- **Size:** S.

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts.

## 4. Conformance gate

### The case table and the residue at `4287de2d`

Measured with the prototype, one process per case. `signal-11` is the prototype's
shell exit 139; under `gj-run` it is `gj-signaled 11`. `far` is 2^40.

| letter | extern | side | call | outcome | entry: routine, owner |
|---|---|---|---|---|---|
| `A`-`H` | the eight members | control | one in-range call each | `answer` (20) | none: control rows |
| `j` | `str-find-from` | control | `"abc" "c" 99` | `sentinel` (21) | none: the guard at `bytes.chiral:359` |
| `z` | none | control | an unknown letter | status 23 | none |
| `c` | `bget` | lo | `-1` | `value` | `erase.chiral:274`, `diagnostics/L7` |
| `a` | `bget` | hi | `3` of 3 bytes | `value` | same |
| `b` | `bget` | far | `far` | `signal-11` | same |
| `e` | `str-sub` | start | `-5 2` | `value` | `bytes.chiral:147`, `E176` |
| `t` | `str-sub` | order | `2 1` | `answer` (the guard's empty slice) | same |
| `d` | `str-sub` | end | `0 99` | `value` | same |
| `f` | `str-sub` | far | `0 far` | `ceiling` | same |
| `h`, `u`, `g`, `i` | `bslice` | start, order, end, far | as `str-sub` | as `str-sub` | same |
| `k` | `str-find-from` | lo | `"abc" "c" -5` | `answer` | `bytes.chiral:354`, `E302` |
| `l` | `str-find-from` | lofar | `-far` | `signal-11` | same |
| `o`, `m`, `n` | `unpack-u32` | lo, hi, far | `-1`, `1` of 4 bytes, `far` | `value`, `value`, `signal-11` | `bytes.chiral:225`, `diagnostics/L8` |
| `v`, `p`, `q` | `unpack-u16` | lo, hi, far | `-1`, `1` of 2 bytes, `far` | `value`, `value`, `signal-11` | `bytes.chiral:246`, `diagnostics/L8` |
| `r` | `brepeat` | extent | `-3` | `signal-11` | `bytes.chiral:179`, `diagnostics/L8` |
| `s` | `bover` | base | a 1-byte `Pix` over 8 bytes and a 2-byte mask | `value` | `bytes.chiral:666`, `diagnostics/L8` |

21 out-of-range cases, 21 entries. Each entry's reason is one sentence naming
what the routine lacks (no length test, the inverted-range guard alone, the
start refined by `E302` once it builds, no `blen` of the `Pix`).

### Rows

| row | checks | expected |
|---|---|---|
| S0 | the structural root ran under its deadline: exit 0, stdout ends in `count`, the line total equals the count's, every line in §3 step 2's grammar (field count, atoms, no control byte, bounded length), one `extern` line per name | ok |
| S1 | the `count` line's externs equal the judge's own count of lines starting `(extern ` in the extern file, and are not 0 | 35 = 35 |
| S2 | no `unruled` line | ok |
| S3 | the structural members (externs with a `seat` line) equal the externs holding an out-of-range case, as sets compared name for name, so a member swapped for another reds as surely as one added | 8 = 8, no name apart |
| V1 | the outcome reader over constructed run results, constants in the judge: status 70 with a `bounds: ` stderr line reads `trap`; status 70 with no line, and status 70 with the line on stdout, do not; exit 1 with any output is not `ceiling`; a signal reads `signal-<n>` and never a status. It holds the forged-trap row, whose `trap` arm no case reaches until `E176` builds | ok |
| C1-C10 | each control's status: 20 for `A`-`H`, 21 for `j`, 23 for `z`, empty stdout and stderr | 10 ok |
| O1-O21 | each out-of-range case's outcome is in the vocabulary, and is `trap` or equals its entry's outcome | 21 ok, each printed with its owner |
| R1 | `gj-residue` over the sites (cases whose outcome is not `trap`) and the entries finds nothing | ok |
| M0 | the mutants handed in are MS1-MS5, MB1, MB2, in that order | ok |
| MS1-MS5, MB1, MB2, MR1-MR3 | each mutant reads red on its predicted row | 10 ok |

Expected: `byte-seat: 48 passed, 0 failed`.

### Mutants, each run

| mutant | the edit | breaks | predicted red |
|---|---|---|---|
| MS1 | the producer's call result is the union of its arguments' origins | `i64->str` gains `idx` and `len` (measured on the model) | S3 |
| MS2 | `ti-blen`'s result carries its source's origins | `str-cat` and `bcat` become members (measured) | S3 |
| MS3 | `ti-blen` marks nothing measured | `str-eq`, `str-find`, `str-cat`, `bcat` become base members (measured) | S3 |
| MS4 | the base-seat clause dropped | `bover` leaves the members | S3 |
| MS5 | the producer's extern filter drops the last extern form | 34 externs, `bover` gone | S1 |
| MB1 | the probe's case `p` reads offset 0 | `unpack-u16 hi` reads `answer`, its entry says `value` | O row for `p` |
| MB2 | the probe's control `A` returns the byte it read | status 98, outside the set | C1 |
| MR1 | the judge's copy of the entries without `bover base` | an unlisted site | R1 |
| MR2 | a copy with an extra entry `str-cat hi` | a stale entry | R1 |
| MR3 | a copy with one entry's owner emptied | an unowned entry | R1 |

MS1-MS5 and MB1-MB2 are source edits the front end applies and builds; a
refused edit or a failed build empties the mutant's file and its row fails as
not run. MR1-MR3 are pure copies inside the judge, as Phase 116's MC1 is.

### The position: the gate log and its parser

Design §8's table (`:574-589`, [[banks/attack-position]] Shard 3, the gate
log, FD-220; Shard 4) holds with two rows changed by §2: a forged result line
and a forged trap are held by construction and by the status coming from
`wait` through `gj-run-argv`, where the design had a file the front end
writes; V1 exercises the trap reading, which no case reaches at `HEAD`. Every other row is carried as written: the fixed grammar, one line per
extern and per case, the count terminator, fail-closed on zero, the bounded
line, names compared byte for byte.

- **Baseline:** Phase 157 does not exist; nothing reddens when an extern, a
  route or a routine body changes (design §3 delta 3). Phase 7 reads 104
  compiled at `4287de2d`.
- **Expected:** `byte-seat: 48 passed, 0 failed` (fewer `O` rows by two once
  `E302` builds); Phase 7 at 106; every other phase as the saved baseline.
- **Named phase:** Phase 157, `tools/test/byte-seat.sh`.
- **Mutant:** MS1-MS5, MB1, MB2, MR1-MR3 above, each run on every suite run.
  MS4 is the base-seat clause's own: without it `bover` silently leaves the
  census.
- **Done when:** Phase 157 reads 48 passed and 0 failed with every mutant red on
  its predicted row, Phase 7 reads 106 compiled, and the compiler's blob is
  byte-identical to step 0's.

## 5. Residue and links

- **Deliberately unbuilt:**
  - every member's trap: `E176` (`str-sub`, `bslice`), `diagnostics/L7`
    (`bget`), `E302` (`str-find-from`'s negative start), `diagnostics/L8`
    (`unpack-u32`, `unpack-u16`, `brepeat`, `bover`). Each repair makes its
    entries stale and Phase 157 names the lines to delete;
  - the instruction-level trap, `records/author-calls.md:98`'s D, homed at
    `enforcement/N19`;
  - call sites beyond the `nb-bslice` pair: `diagnostics/L7`, `diagnostics/L8`;
  - the 39 externs outside the prelude and the `ti-bget` / `ti-bput` sites in
    routines no prelude extern reaches (design §2 `:157-170`);
  - the slot instructions `ti-sget` and `ti-sput`: an `unruled` line when
    reached with an origin, and no rule here (`E259`'s, if the census ever
    reaches `buf-lib`);
  - the behavioural probes that move once `enforcement/N18`'s checker exists:
    every call of `str-sub`, `bslice` and `bget` in `prog/byte-seat-probe.prog`,
    the eleven out-of-range cases `a` to `i`, `t` and `u` and those three
    members' in-range controls, whose operands the input digit leaves
    unprovable too. `records/author-calls.md:796` is open and blocks no step
    here: `:96` to `:98` fix the outcome target as the trap under every answer.
    Under its (a), or (c) once the residue is zero, the checker refuses those
    calls and Phase 7 reds on the probe, so `N18`'s build moves them below the
    checker, as `tools/test/tal-check.sh` reaches hand-built routines, or lists
    them; under (b) they keep their trap in the call-site residue with `E198` as
    owner (design `:564`);
  - cargo-geiger, owed research.
- **Stated to other elements, none edited here:**
  - `E176`: step 3 turns the eight `str-sub` and `bslice` cases to `trap`, and
    their entries go stale; the same commit deletes them from
    `tools/test/census/byte-seat.chiral` if `E198` is built first;
  - `E302`: step 2 refuses a negative start at compile, so it deletes cases
    `k` and `l` from `prog/byte-seat-probe.prog` and their entries, or Phase 7
    reds on the probe; the in-range `str-find-from` control and `j` stay only
    if their start proves `(>= 0)` (§2, step 1);
  - `E337`: once the externs move, the producer's and the judge's input is
    `lib/ports/prim.port`; the revisit of `enforcement/N20` it names is its own.
- **Follow-on:** `enforcement/N18`, `enforcement/N19`, `enforcement/N21`,
  `diagnostics/L7`, `diagnostics/L8`.
- **Related:** [[arcs/parts/enforcement-N20]], [[arcs/enforcement-arc]],
  [[decisions/decision-census-gates]], [[banks/verification]],
  [[banks/attack-position]], [[records/findings]], `E176`, `E208`, `E302`,
  `E314`, `E337`.
