---
row: checker-core/CK33
arc: checker-core
title: the entry's type judged against what the stub supplies
kind: law
origin: new
req: 3
status: audited
updated: 2026-11-07
---

# checker-core/CK33: the entry's type judged against what the stub supplies

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** the entry's declared type is judged at compile time against the
  value the entry stub passes and the value it reads back. An entry whose domain
  does not admit that value is refused at check with a named judgment, so
  `tools/test/samples/punch/runs_entry_refinement_trusted.prog` is refused, and
  the refusal is read by an assertion beside admit controls.
- **Boundary:** PRB-132 (`records/lenses/problems.md:1848-1860`), the entry half.
  Its neighbour E-F8, a refined extern result taken on trust, is the punch fixture
  `runs_extern_refined_result_trusted.prog`, which `E262`'s SPEC hands back to this
  row as "a re-measure of E-F8 at a row's text"
  (`docs/elements/specs/E262-one-table-every-compiler-known-SPEC.md:322-327`,
  `records/enforcement-arc.md:754`). §5 question 6 disposes it. An uninhabitable
  refinement is `checker-core/CK34`'s.
- **Serves:** requirement 3 of [[arcs/checker-core-arc]] (`docs/arcs/checker-core-arc.md:155`),
  "A rule the tree records as refusing refuses every case it claims to refuse".
  The rule is `E9`'s refinement check, whose claim PRB-132 states as "A value of a
  refinement type satisfies its refinement" (`records/lenses/problems.md:1855`);
  the entry is a binder that receives a value no check reaches. The new arm joins
  requirement 1's count (`:142`), and its assertion is the reader that keeps
  requirement 1 whole.
- **Goal:** [[goals/enforcement]] condition 1, through the out-of-range values row
  of [[bug-classes]], which names this row in its refusal cell
  (`docs/definitions/bug-classes.md:84`).

## 2. What the tree holds

- **Bank:** [[banks/runtime]] shard C holds the one refraction of an entry
  contract the tree has had. The Python CLI's `_spawn_run` "checked `node-main`
  conv-equals `(=> (1 peer Sock) Unit)`" and handed the child one `Sock`; none of
  that is in `bin/chirality`, which "fixes the entry symbol at `compile-main`"
  (`docs/banks/runtime.md:151-157`). So the tree once judged an entry's type
  against what the runtime hands in, held the judgment in the CLI, and lost it
  with the CLI. [[banks/capability]] shard B states non-forgeability as four
  mechanisms, the first being that a porttype value is obtained only from a
  host-bound `extern` (`docs/banks/capability.md:131-139`); P7 below shows the stub
  handing the entry an `Fd` no extern produced. No bank holds the judgment itself, as
  the arc records.

Every citation is read from the working tree at HEAD `30818cf3`. Of the files
cited, `lib/runtime/proc.chiral` carries an uncommitted edit; none of
`lib/lowering/compile-emit.chiral`, `compile-all.chiral`, `compile-front.chiral`,
`lib/typing/kernel.chiral`, `lib/typing/diag.chiral` or `bin/chirality` does.

| what exists | where | rung | reached by |
|---|---|---|---|
| the stub passes a constant: `xor edi, edi` with the comment "dummy arg0 = 0", then `call <entry>`, then `mov edi, eax` so the result is the exit status | `entry-stub-v2`, `lib/lowering/compile-emit.chiral:105-108`; the header calls it "the dummy arg0" at `:22-23` | IMPLEMENTED | every ELF |
| the entry name reaches emit as a string and is looked up as a label; its type is read by nothing | `emit-elf-m`, `compile-emit.chiral:376-397`, the lookup and its one refusal "no emitted label for entry" at `:396-397` | IMPLEMENTED | every compile |
| the compiler holds the checked `Sig` and the entry name together at one point, before the closure rounds | `compile-all`, `lib/lowering/compile-all.chiral:65-69`, `(ca-round sig entry nil)` at `:69`; the readers' face `compile-front`, `lib/lowering/compile-front.chiral:521-525`; the load and the totality gate in `front-load`, `:511-518` | IMPLEMENTED | every compile |
| the compiler's own entry is `(=> I64 I64)` and passes `"compile-main"` | `prog/compiler.prog:15`, `:18` | IMPLEMENTED | the fixpoint |
| a def's declared type is one lookup away | `sig-global-ty`, `lib/typing/kernel.chiral:398-399` | IMPLEMENTED | the loader |
| subtyping with a contravariant Pi domain, a covariant codomain, and refinement rules: a base type sits under a refinement only when the refinement is top | `subtype`, `kernel.chiral:906-930`; `subtype-into`, `:931-932` | IMPLEMENTED | `subsume`, every check |
| a literal checked against a refinement is decided by `satisfies` | `check-against`, `kernel.chiral:1632-1644`, the literal arm at `:1643`; `satisfies`, `lib/typing/refine.chiral:127-132` | IMPLEMENTED, asserted at `tools/test/recording.sh:278` | every refined binder a value reaches |
| the shell writes the entry contract twice, both `(=> I64 I64)`: the `--entry` alias applies the named def to an opaque `I64`, and `check` appends a trivial entry to a file that has none | `_blob_for`, `bin/chirality:91-97`, the alias at `:95`; `cmd_check`, `:171-172` | IMPLEMENTED | `bin/chirality compile --entry`, `bin/chirality check` |
| a subject for a def and a closed judgment sum, 46 arms, the refinement refusal among them | `Subject`, `lib/typing/diag.chiral:80-92`, `subj-def` at `:86`; `Judg`, `:99-116`; `jg-refine-unproved` at `:107`, rendered "cannot prove refinement" at `:459` | IMPLEMENTED | every refusal |
| the punch sweep reads `reject_*` only, so a `runs_*` fixture is judged by no phase | `tools/test/test-floor.sh:44`; `prog/gate-test-floor.chiral:16`, `:29` (untracked) | IMPLEMENTED | Phase 12 |
| `E266`'s SPEC grows the stub by a `sub rsp` and keeps `xor edi, edi` | `docs/elements/specs/E266-tail-call-past-argument-registers-SPEC.md:78` | DESIGNED (specced) | nothing yet |

**Probes, run 2026-11-07** with `(ulimit -s unlimited; bin/chirality check FILE)`
and `bin/chirality run FILE` on the working tree's `bin/chirality-bin`, sha256
`17a6769dc042…`. The scratch probes are one `compile-main` each over
`prelude/prelude` and `ports/stdio` (P7 over `ports/fd`) and sit in the session
scratchpad, untracked.

| # | source | check | run |
|---|---|---|---|
| P1 | `runs_entry_refinement_trusted.prog`: `(=> (refine I64 (> 100)) I64)` | OK | prints `entry got 0`, exit 9 |
| P2 | `(=> I64 I64)` entry calling `f : (=> (refine I64 (> 100)) I64)` on its argument | `load: cannot prove refinement`, exit 1 | |
| P3 | the same entry calling `(f 0)` | `load: cannot prove refinement`, exit 1 | |
| P4 | `(=> (refine I64 (>= 0)) I64)` | OK | `entry got 0`, exit 9 |
| P5 | `(=> Str I64)` printing its argument | OK | segfault, exit 139 |
| P6 | `(=> Unit I64)` | OK | exit 9 |
| P7 | `(=> (1 h Fd) I64)` closing `h` with `fd-close` | OK | exit 9: the stub's 0 is taken as an `Fd` and closed |
| P8 | `g : (=> (refine I64 (> 100)) I64)` compiled with `--entry g` | `load: cannot prove refinement`, exit 1: the alias at `bin/chirality:95` is judged | |
| P9 | `(=> Unit I64)` casing its argument on `unit` | OK | prints `unit cased`, exit 9 |
| P10 | `runs_extern_refined_result_trusted.prog`: `write-fd` declared `(=> I64 Bytes (refine I64 (> 0)))` | OK | prints `p got -9`, exit 247 |

So the entry's domain is trusted at every type. PRB-132 measured a refinement;
P5 and P7 show a pointer type and a linear porttype taking the same 0, one
crashing and one minting a capability the program was never given. P2, P3 and P8
show the existing refinement check refusing the same program the moment the
call is written as a term.

**The entry census, 2026-11-07, working tree.** A reader over every file under
`lib/`, `prog/` and `tools/test/samples/` holding `(def compile-main` or
`(declare compile-main`, 433 files, taking the declared type from the `declare`
when one exists: 316 `(=> I64 I64)`, 56 `(-> I64 I64)`, 49 `(-> Unit I64)`, 10
`(=> Unit I64)`, one `(-> I64)` in `prog/demo/_recurse-ceiling.prog:15`, which
fails check today at "arrow needs at least a domain and codomain", and one
refined domain, P1. Every codomain is `I64`. No entry binds its argument at a
quantity.

**Prior art.** FD-152 maps LiquidHaskell issue 2410 onto this class: row 21, "an
inferred refinement exports `False` into the importer", cites
`LHI2410:11 "Inferred types cause unsoundness in the importing module (leaking `False`)?"`
and lists `runs_entry_refinement_trusted` and `runs_extern_refined_result_trusted`
as its reproductions here (`records/findings.md:5045`, `:5073`). That pin names the
class and says nothing of an entry contract. A grep of `records/findings.md` for
`E0580`, `main function`, `Termination trait`, `main :: IO`, `program entry` and
`entry point` finds no row pinning how a published compiler types its entry.
GHC's check of `main` against `IO t` and Rust's `main` signature rule with its
`Termination` bound are the two cases this design leans on by shape; FD-162
(`records/findings.md:5298`, 2026-11-07) pins both, with Go's refusal of any
shaped `main` beside them and C's undefined behaviour as the counter-case.

## 3. The delta

The stub passes a constant and reads an `I64` (`compile-emit.chiral:105-108`),
and nothing compares that with the type the entry declares: `emit-elf-m` reads
the entry as a label (`:396-397`), and `compile-all` hands the name through
(`compile-all.chiral:69`). The judgment that would refuse P1 exists, since P2 and
P3 are refused by it, and no term ever applies the entry. Missing:

1. the contract stated once in the compiler: the entry's domain admits what the
   stub passes, and its codomain is below what the stub reads;
2. that contract judged against the entry's declared type at the point that holds
   the `Sig` and the name together, before any lowering;
3. a refusal arm naming the entry, so the text is distinct from a refinement
   failure inside a body;
4. P1 refused under an assertion, with P5 and P7 beside it, the admitted forms the
   census finds as controls, and a mutant per clause of the contract.

The stub itself, the shell's two written contracts and the refinement check stay
as they are.

**Verdict:** a real delta, wider than PRB-132 measured: the domain is trusted at
every type.

## 4. The shapes

### Shape A: judge the stub's call as a term
- **Form:** the front builds `(compile-main 0)` and checks it against `I64`
  through the kernel, so `check-against` decides a refined domain by `satisfies`
  (`kernel.chiral:1643`). A `Unit` domain needs `(compile-main unit)` in its
  place, chosen by the domain's head.
- **Costs:** a synthesized term, a case on the domain to pick the argument, and the
  refusal arrives as `cannot prove refinement` or `type mismatch`, the text of a
  body's error.
- **Forbids:** P1, P5 and P7. It admits P4, because 0 satisfies `(>= 0)`. That
  admission turns the stub's dummy into a promise about its value, and gives the
  boundary two contracts: the `--entry` alias applies the entry to an opaque `I64`
  (`bin/chirality:95`) and refuses P4's domain through it, while this shape admits
  it written as `compile-main`.

### Shape B: judge the declared type against the stub's contract
- **Form:** one function beside `front-load` reads the entry's type with
  `sig-global-ty`, requires a Pi, and asks two questions with the kernel's own
  `subtype`: the domain admits every `I64` (`I64 <: D`) or is `Unit` by `conv`, and
  the codomain at the fresh variable is below `I64`. The binder's quantity and the
  arrow's row are unconstrained. `compile-all` and `compile-front` call it on
  `fl-ok`; a failure is `r-judged (subj-def entry) (jg-entry-type)`, rendered
  through `dg-msg` under the `load:` prefix `front-load` already uses
  (`compile-front.chiral:514`). A name the `Sig` lacks is left to emit's existing
  refusal (`compile-emit.chiral:397`).
- **Costs:** about 20 lines in the front, one `Judg` arm and its message, and no
  emitted byte: every ELF the tree builds today is unchanged, the compiler's own
  included.
- **Forbids:** P1, P4, P5, P7, a codomain other than `I64` or a refinement of it,
  and an entry of two arguments, whose codomain is an arrow. It admits 431 of
  the census's 432 well-formed entries, every one but P1. Under this shape the compiler states the same
  contract the shell already writes at `bin/chirality:95` and `:172`.

### Shape C: a runtime guard at the entry
- **Form:** a generated wrapper tests the stub's argument against the domain's
  constraint and exits with a fixed status on failure, the row's second option.
- **Costs:** emitted code in every ELF with a refined entry, a wrapper label, a
  reserved status, and the stub or the emit path changed under `E266`'s pending
  edit to the same bytes.
- **Forbids:** P1 at run time. It cannot test P5 or P7, since a guard sees an
  integer in `rdi` and no type. Its verdict is fixed when the program is compiled,
  because the argument is the constant at `compile-emit.chiral:105`, so the guard
  reports at run time a fact the checker holds at check.

### Shape D: the contract in the shell
- **Form:** `bin/chirality` always writes the alias wrapper of `:95`, so every
  entry is applied to an `I64` inside a term the kernel checks.
- **Costs:** one line of shell.
- **Forbids:** P1 and P5 through `bin/chirality` alone. Every gate script and the
  fixpoint that feed `bin/chirality-bin` directly pass around it, and a `Unit`
  entry needs a second wrapper. [[banks/runtime]] shard C is the worked case: the
  entry check that lived in the Python CLI left the tree with the CLI
  (`docs/banks/runtime.md:151-157`).

## 5. The call

- **Chosen:** Shape B. The value the stub passes is a constant
  (`compile-emit.chiral:105`), so the question is provable at compile time, and
  `PRINCIPLES.md:156` puts a provable thing under the type as its proof. A guard
  over that constant reports at run time a verdict fixed at compile, and it sees
  an integer in `rdi` and no type, so it cannot refuse P5 or P7 (Shape C). That
  rules out C. D holds the contract outside the compiler, where the runtime bank
  records it dying once. A and B refuse the same census and differ on one class,
  a refinement 0 satisfies, of which the tree holds no entry; B keeps the stub's
  argument a dummy, matches the contract the shell writes, and names its refusal.

**The rule, as the SPEC will state it.**

1. **Contract.** The entry stub supplies one argument and reads one `I64`. An
   entry `e` is admitted iff `sig-global-ty sig e` evaluates to `v-pi q s D C`
   with `subtype 0 I64 D` or `conv 0 D Unit`, and
   `subtype 1 (clos-apply C (fresh 0)) I64`. `q` and `s` are unread.
2. **Site.** The judgment runs once per compile, after `front-load` answers
   `fl-ok` and before the closure rounds, in `compile-all` and in `compile-front`.
3. **Refusal.** `(r-judged (subj-def e) (jg-entry-type))`, rendered as
   `entry type takes I64 or Unit and returns I64: compile-main`, with the
   `load: ` prefix of `front-load`'s other refusals.
4. **Absent entry.** Unchanged: emit refuses with "no emitted label for entry".

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Refuse at check, or guard at run time | RESOLVED: refuse at check, Shape B | `PRINCIPLES.md:156`; the argument is a constant (`compile-emit.chiral:105`), so a guard's verdict is fixed at compile, and a guard reads no type, so it misses P5 and P7 (Shape C) |
| 2 | Admit a refinement the stub's 0 satisfies (Shape A's P4) | RESOLVED: no | the stub calls the value a dummy (`compile-emit.chiral:22-23`, `:105`), the alias contract applies an opaque `I64` (`bin/chirality:95`), and the census holds no entry that would use the admission |
| 3 | Admit a `Unit` domain | RESOLVED: yes | 59 of 433 entries take `Unit` (census, §2) and P9 cases the stub's 0 as `unit` and runs |
| 4 | Judge the codomain in the same rule | RESOLVED: yes | the stub reads `eax` as the exit status (`compile-emit.chiral:108`); every census codomain is `I64`, so the clause refuses nothing in the tree and closes the same trust in the other direction |
| 5 | Dedicated arm or reuse `jg-refine-unproved` | RESOLVED: dedicated | P5 and P7 fail on no refinement, so the reused text would be false for them; requirement 1 counts arms (`docs/arcs/checker-core-arc.md:142`) |
| 6 | E-F8, a refined extern result taken on trust (P10) | DEFERRED to `E262` | `E262` refuses P10 at load and leaves E-F8 only where a row's own text carries a refinement (`E262-one-table-every-compiler-known-SPEC.md:35-38`, `:322-327`). The re-measure owed to this row can run only once `E262` is built; the candidate texts are the refined fields of `lib/runtime/proc.chiral`'s results, `exited` and `signaled` at `:78-79` (working tree). An extern's result is a value a crossing returns at run time, so it does not share this row's shape |
| 7 | The entry contract if the runtime hands in root capabilities | RESOLVED: the rule's form holds, and its table changes with the stub | `records/author-calls.md:754`, `unreviewed`, option (b) "touches `compile-main`'s contract". Under (b) the stub passes capabilities, and the contract of rule 1 widens in the same commit that changes the stub; under (a) or (c) nothing here moves. Shape B is the form in which that change is one table edit, and today it refuses P7, the stub minting an `Fd` |

## 6. The mint packet

- **Elements:** one. The contract, the site and the refusal arm constrain each
  other: the arm has no subject without the site, and the site has nothing to ask
  without the contract.
- **Band:** `UNASSIGNED`. The arc reserves no block.
- **Catalog row:**
  `| E<NN> | **The entry's type is judged against the stub's contract**: once per compile, after the load, the entry's declared type must be a Pi whose domain admits every `I64` or is `Unit` and whose codomain is below `I64`, judged with the kernel's `subtype` and `conv`; otherwise `r-judged (subj-def e) (jg-entry-type)`. The stub passes the constant 0 (`compile-emit.chiral:105`) and reads the result as the exit status, and no check compared either with the declared type, so a refined, pointer or linear domain received the 0 (PRB-132; a `Str` entry segfaults and an `Fd` entry closes fd 0). No emitted byte changes | design; `lib/lowering/compile-front.chiral`, `lib/lowering/compile-all.chiral`, `lib/typing/diag.chiral` | the program entry contract, GHC's `main :: IO t` and Rust's `main` signature (law) | SH |`
- **Ledger row:**
  `| E<NN> | kernel | design | The entry's type judged against the stub's contract: the contract, the judgment after `front-load`, the `jg-entry-type` arm. Check: a gate phase with R1 `punch/runs_entry_refinement_trusted.prog` moved out of `punch/` into the reject group under a `*_reject_*` name with a `; want:` line, R2 `(=> (refine I64 (>= 0)) I64)`, R3 `(=> Str I64)`, R4 `(=> (1 h Fd) I64)`, R5 `(=> I64 Str)`, R6 `(=> I64 I64 I64)`, R7 `(def compile-main I64 0)`, each refused with the new text; A1 `(=> I64 I64)`, A2 `(-> I64 I64)`, A3 `(=> Unit I64)`, A4 `(-> Unit I64)`, A5 `(=> I64 (refine I64 (>= 0)))`, A6 `(=> (1 n I64) I64)`, each admitted and A1 run to its exit status; control: P2's body refusal still reads `cannot prove refinement`; three mutants, each with its pinned red set: the domain clause removed (R1, R2, R3, R4 check), the codomain clause removed (R5, R6 check), the `Unit` arm removed (A3, A4 refused); every census entry that checks today still checks; no ELF byte moves (Phase 58's N61 corpus unchanged); BUILD RULE `C1 == C2` | `checker-core/CK33` | SH |`
- **Size:** about 6 files and 120 lines. The judgment in `compile-front.chiral`,
  about 18 lines on the pattern of `front-load`, plus 2 at each of the two call
  sites. The arm and its message in `diag.chiral`, 2 lines, as `jg-buf-unit` sits
  at `:115` and `:482`. A gate script with seven refusals, six admits and three
  mutants, about 90 lines on the scale `checker-core/CK35` §6 sized for eight
  refusals and four mutants, and one `run_phase` line in `tools/test/run-tests.sh`.
  The punch fixture moved out of `punch/` to
  `tools/test/samples/e<NN>_reject_entry_refinement_trusted.prog` with a
  `; want: exit 1, `NEEDLE`` line, which Phase 12's reject sweep then reads
  (`tools/test/test-floor.sh:43`, `prog/gate-test-floor.chiral:25-28`). A
  `punch/reject_*` name would not be read for its want: the punch sweep
  (`tools/test/test-floor.sh:44`) sends every such file to `gtf-acc-row`, which
  is red as "unlisted" without a `KNOWN_ACCEPT` row and red as "refused now"
  with one (`prog/gate-test-floor.chiral:327-341`). `punch/README.md` names no
  fixture and is untouched. The shell is untouched.
- **Related:** [[arcs/checker-core-arc]], `checker-core/CK10` (`E9`),
  `checker-core/CK34`, `enforcement/N70` (`E262`), `E266`,
  `records/lenses/problems.md` PRB-132, [[banks/runtime]] shard C,
  [[records/findings]] FD-152, `records/author-calls.md:754`.

### Needed and unrostered

| what | why this row needs it | where it would go |
|---|---|---|
| pinned sources for GHC's `main` type check and Rust's `main` signature rule with `Termination` | §2's prior art leans on both and no pin in the tree carries either | a `research` run, an `FD` row |
| PRB-132's measurement widened to P5 and P7 | the row records a refinement only (`records/lenses/problems.md:1856`); a `Str` entry crashes and an `Fd` entry is handed a forged capability | a dated line on PRB-132 by its owner's next run, or the SPEC's §2 |
| the E-F8 re-measure at a row's text | §5 question 6 | this row's next `revisit`, triggered by `E262`'s build |
| the stub's contract beside `E266`'s stub edit | both touch `entry-stub-v2`; this row reads it and `E266` changes its bytes and keeps `xor edi, edi` (`E266-tail-call-past-argument-registers-SPEC.md:78`) | the SPEC's §2, re-read at build |

## 7. Design audit, 2026-11-07

`pipeline-audit` at DESIGN level, at `560c12d1`. **Verdict: PASS.** No blocking
FLAG. The mint is the session's: this run does not write the arc, the catalog
or the ledger, so `python3 tools/pack/pack.py checker-core/CK33 --mint` is
owed, and it takes the next number free tree-wide, since the arc holds no band.
`lib/lowering/compile-emit.chiral`, `compile-all.chiral`, `compile-front.chiral`,
`lib/typing/kernel.chiral`, `lib/typing/diag.chiral` and `bin/chirality` carry
no working-tree edit; `lib/runtime/proc.chiral` does, as §2 says.

**What holds.** Every §2 citation says what §2 says, apart from the FIXes below:
the stub at `compile-emit.chiral:105-108` and its header at `:22-23`;
`emit-elf-m` and its one entry refusal at `:396-397`; `compile-all` at
`compile-all.chiral:65-69`; `front-load` `:511-518`, its `load:` prefix at
`:514`, `compile-front` `:521-525`; `prog/compiler.prog:15`, `:18`;
`sig-global-ty` `kernel.chiral:398-399`; `subtype` `:906-930` and
`subtype-into` `:931-932`; the literal arm at `:1643` and `satisfies`
`refine.chiral:127-132`; `bin/chirality:91-97`, `:95`, `:171-172`; `Subject`,
`subj-def`, `Judg` at 46 arms, `jg-refine-unproved` at `:107` and `:459`,
`jg-buf-unit` at `:115` and `:482`; `test-floor.sh:44`; `gate-test-floor.chiral:16`,
`:29`; `E266`'s SPEC `:78`; the runtime bank `:151-157`; the capability bank
`:131-139`; PRB-132 at `problems.md:1848-1860`; the arc's `:142`, `:155`;
`bug-classes.md:84`; `E262`'s SPEC `:35-38`, `:322-327`; `enforcement-arc.md:754`;
`author-calls.md:754`; FD-152's row 21 at `findings.md:5073`; `proc.chiral:78-79`.
`seal-erase` rewrites bodies only (`lib/lowering/upper/seal-erase.chiral:166-175`),
so the `Sig` that `fl-ok` carries still holds the entry's declared refinement.
Check 2: no step under `lib/` reads the entry's type; `emit-elf-m` reads its
name. Check 3: the four shapes are distinct, and P4, P5 and P7 separate A, B
and C. Check 5: `E9`, `E262` and `E266` are minted; both rows match their
tables' column shapes (catalog `:93`, ledger's *Cites* form). Check 6 does not
apply: the row is a check-time judgment and designs no primitive; the stub, the
crossing it guards, is unchanged. Its refusal is the `type` answer to shard 7's
CWE 843 at that crossing.

**`PRINCIPLES.md:156` tested.** The line says a single source of truth is right
where the thing is provable, the type being the proof. The entry question is
provable: the stub's argument is the constant at `compile-emit.chiral:105`, and
`bin/chirality run` reaches the same stub. The call held. Its second leg did
not: `:160` names P5's split-truth reconciliation as detection, and a guard that
halts before the body runs is neither split truth nor detection after the fact.
The leg is replaced by Shape C's own limits, which carry the rejection alone.

**Probes re-run** on `bin/chirality-bin`, sha256 prefix `17a6769dc042`, from
sources written afresh in the session scratchpad. P1 checks OK and prints
`entry got 0`, exit 9. P2 and P8 (`compile --entry g`) refuse with
`load: cannot prove refinement`. P4 OK, exit 9; P5 OK, then segfault, exit 139;
P7 OK, exit 9; P9 OK, `unit cased`, exit 9; P10 OK, `p got -9`, exit 247. P3
and P6 were not run alone.

**Census, re-taken in full.** 433 files under `lib/`, `prog/` and
`tools/test/samples/` define or declare `compile-main`, by the same reader.
The declared types are 316 `(=> I64 I64)`, 56 `(-> I64 I64)`, 49 `(-> Unit I64)`,
10 `(=> Unit I64)`, one `(-> I64)` at `prog/demo/_recurse-ceiling.prog:15`, and
P1. No entry binds its argument at a quantity.

**FIXes made here.**
- §2 census: 316 `(=> I64 I64)`, not 317. The six figures summed to 434 over
  433 files.
- §4 Shape B: it admits 431 of the 432 well-formed entries, every one but P1,
  which it exists to refuse; it read "all 432".
- §5 call and question 1: the `:160` leg dropped, as tested above; the
  rationale now rests on `:156` and Shape C's limits.
- §6 ledger row and size: the fixture moves out of `punch/` to a `*_reject_*`
  name under `tools/test/samples/`. Renamed `punch/reject_*` with a `; want:`
  line, as written, Phase 12 would go red: the punch sweep never reads a want
  and calls an unlisted punch reject red (`prog/gate-test-floor.chiral:327-341`).
  The punch README line is dropped, since the README names no fixture.
- §6 size: about 6 files, not 5; the `run_phase` line is a sixth, in
  `tools/test/run-tests.sh`.

**Residue for the session, none blocking.**
- **R1.** GHC's `main :: IO t` and Rust's `main` rule with `Termination` were
  unpinned at audit time; FD-162 pins them (2026-11-07).
- **R2.** §2's "at HEAD `30818cf3`" was not checked against history, since this
  run does not run git. The spans were re-opened in the working tree at
  `560c12d1`.
- **R3.** The judgment reads the `Sig` after `specialize-singletons`. This run
  did not confirm that pass leaves `compile-main`'s type in place; the SPEC's §2
  opens `lib/lowering/upper/specialize-singleton.chiral:229`.

**Next.** The session runs `pack.py checker-core/CK33 --mint`, then
`design-to-spec` on the minted element.
