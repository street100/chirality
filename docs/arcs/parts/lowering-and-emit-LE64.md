---
row: lowering-and-emit/LE64
arc: lowering-and-emit
title: a proof of each index a lower-level byte instruction reads or writes, carried on the instruction and checked by chirality lower's checker, so a block holding a byte access can sit at category A
kind: law
origin: new
req: 4
status: draft
updated: 2026-11-18
---

# lowering-and-emit/LE64: a checked proof of each index at the lower level

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at HEAD `b6a820ec`, 2026-11-18, with no `lib/` edit in the working
tree (`git status --short lib/` empty). Paths are cited as they stand, under
`lib/lowering/tal/`; `E330` moves them to `lib/lowering/lower/` and renames the
`Tal` stem to `Lower` (`docs/elements/specs/E330-chirality-lower-defined-built-SPEC.md:44-48`).
The level is chirality lower (`records/author-calls.md:782`). This run wrote
this file alone: the roster row still reads `open`
(`docs/arcs/lowering-and-emit-arc.md:705`), and its move to `designed` is the
session's.

## 1. The obligation

- **The row:** a byte access at chirality lower, `i-bget`, `i-bput`, `i-sget`
  or `i-sput`, can carry a mark saying its index lies inside its cell, and
  chirality lower's checker accepts the mark only where the register types at
  that point prove it. A block whose every byte access is so proved, and whose
  writes land in cells it may write, can sit in a `(cat A)` module. Today
  `lowering-and-emit/LE56`'s rule B3 sends every block holding a byte access to
  `(cat B)` (`docs/arcs/parts/lowering-and-emit-LE56.md:411`, question 7 at
  `:365`), because "no index is proven at the lower level".
- **The row's own words bound it.** "Every index lies inside its cell": a
  payload address, a raw address and a syscall name no cell, so they are out of
  this row and keep B3's refusal (§5 question 3).
- **Serves:** requirement 4 of [[arcs/lowering-and-emit-arc]], "Every state
  claim over one of this arc's elements names code that says what the claim
  says." A block's category is such a claim: `(cat A)` reads "correctness
  rests on a proof" (`docs/definitions/axis-typeability.md:18-20`), and no
  lower-level code holding a byte access can make it, since the refinement the
  upper level proved is dropped at the lowering
  (`lib/lowering/compile-front.chiral:99`) and the checker types an index as a
  bare `tt-i64` (`lib/lowering/tal/check.chiral:261-273`).
- **Rulings:** `records/author-calls.md:769`, the block grain, "checked
  lower-level code naming its registers"; `:776`'s scope, "no shortcuts even if
  we have priorities we need to cover everything we can", whose subject is the
  register discipline and which this design cites for scope alone; `:782`, the
  name. The bounds rulings it rests on: `:96` (two properties), `:97` ("E:
  trap" at `nb-bslice`), `:98` (D: the byte instructions trap, and "a site
  sheds its check only where the language proves the index in range"), `:741`
  (one fail routine), `:762` (the pattern for what cannot be proved).
- **Goal:** [[goals/self-hosting]], through the arc.

## 2. What the tree holds

### The bank

[[banks/attack-position]] Shard 6, the index into a table, is swept: "swept by
`E267`'s SPEC audit and `text-tools/P6`'s design (2026-11-08), each class
answered in those artifacts" (`docs/banks/attack-position.md:131`), classes at
`:133-134`. `text-tools/P6` carries the table
(`docs/arcs/parts/text-tools-P6.md:352-361`). §5b copies it and answers each
class at this position. [[banks/memory]] Shard 3 is the one upper carrier of an
index bound, `mem-put-checked`, "CONFORMS as scoped (E22); variable-bound is
E9-SEEDED" (`docs/banks/memory.md:118`). No bank holds the lower level; `E330`
writes its definition (`docs/arcs/parts/lowering-and-emit-LE56.md:58-61`).

### How an upper index is proved today

| piece | what it is | where | state |
|---|---|---|---|
| the domain | `Constraint`: an inclusive floor and ceiling, holes, and symbolic facts `(SymOp, level)` keyed by an operand level | `lib/typing/refine.chiral:13-17` | built, `E9` |
| entailment | emptiness first, then floor, ceiling, holes, and the symbolic facts as a syntactic subset, "sound, incomplete" | `refine.chiral:74`, `:93-105` | built |
| builders | `c-atom` (a constant bound), `c-sym-atom` (a bound against a level) | `refine.chiral:113-125` | built |
| narrowing | `narrow` over a `Guard`, `g-lt` and `g-le` against a constant or a variable, keyed by name | `refine.chiral:141`, `:163-168` | built, `E10` |
| bitwise ranges | `band`, `bor`, `bxor`, `shr` at a literal 1 to 63, each answer `[0, h]` with `h >= 0`; "no rule adds, subtracts or calls c-atom, so none wraps" | `refine.chiral:169-203`; the kernel's walk `bt-rng`, `lib/typing/kernel.chiral:1896-1922` | built, `E275`, Phase 72 23/0 (`docs/elements/ledger.md:528`) |
| a seat's fact kept | `fold-atoms` returns `Maybe Constraint`, a dropped atom read as unresolved | `kernel.chiral:1783` | built, `E279`, Phase 77 23/0 (`docs/elements/ledger.md:532`) |
| the refusal | `jg-refine-unproved` | `kernel.chiral:1889-1890` | built |
| an index bound in use | `buf-put` and `bbuf-put` take `(refine I64 (>= 0) (< n))` against the erased capacity `n` | `lib/memory/buf.chiral:42`, `:60` | built, `E259` |
| the bound a buffer's length cannot carry | `(refine I64 (<= (str-len s)))` refused twice over: the binder's scope and the operand's form | `docs/arcs/enforcement-arc.md:576` (`enforcement/N22`); `docs/arcs/parts/enforcement-N18.md:448` question 1 | `N18` designed and blocked, `N22` open |
| the run-time half | `str-sub` and `bslice` through `nb-bslice` trap, ruled `:97`; the guard audit is `E314` (`diagnostics/L6`), built 2026-11-18 (`docs/elements/ledger.md:567`); the trap's routine is `nb-bounds-fail`, status 70 (`docs/elements/specs/E176-str-sub-bounds-SPEC.md:20`, `:117`), `E176` SPEC audited, unbuilt; `bget` past its cell is `diagnostics/L7`, open (`docs/arcs/diagnostics-arc.md:281`) | `docs/decisions/decision-bounds-trap-form.md` (settled) | the trap designed, unbuilt |
| a guard as a primitive | `enforcement/N76`, one form, "Where refinement entailment ... proves the predicate, the guard is discharged at compile time and emits nothing" (`docs/arcs/enforcement-arc.md:1676`); its lowering is `lowering-and-emit/LE49` (`docs/arcs/lowering-and-emit-arc.md` row `LE49`) | | both open |

So the upper level proves an index against a constant or another variable, and
against a buffer's length only through an erased index (`(Pool n)`,
`(Bbuf s n)`), whose tie to the cell's real length is a constructor-site
assertion (`docs/arcs/parts/enforcement-N18.md:449`, question 2). Where it
cannot prove, `:762` settles the pattern: "a declared capacity, checked at run
time, that traps through the bounds class's one fail routine", discharged where
proved.

### The lower level today

- **The forms carry no bound.** `i-bget`, `i-bput`, `i-sget`, `i-sput` name a
  cell and an index (`lib/lowering/tal/ssa.chiral:33-37`); `TalTy` has no
  refined integer (`:22`). `ir.chiral:31` states `ti-bput`'s intent as an
  "initialization write into a fresh cell".
- **The checker types them from constants.** `ck-instr` checks the handle and
  types the index `tt-i64` (`check.chiral:261-273`). The handle check admits
  `tt-word` as any handle (`ck-handle?`, `:225-228`), PRB-74's wildcard.
- **The encoder checks nothing.** `x-bgt` and `x-bpt` load the cell and the
  index and access (`lib/lowering/x64/mach.chiral:710-724`); a slot sits at
  `[rax + rcx*w + 8]`, and "Index -1 at the word width is the length word
  itself, which bbuf-used stores" (`:729-733`). The lowering writes that slot
  for `bbuf-used` (`lib/lowering/upper/lower.chiral:224`).
- **The reference evaluator disagrees with both.** `i-bget` reads through the
  prelude's unchecked `bget` (`lib/lowering/tal/eval.chiral:189-194`);
  `i-bput` refuses an index outside the cell (`:195-205`); `slot-off` refuses
  slot `-1` (`:121-127`), the slot the encoder and the lowering use.
- **The trap at the lower level is ruled and unbuilt.** `:98` (D): `i-bget` and
  `i-bput` "check the index against the cell's length and trap, in the T1
  evaluator and in `x-bgt` and `x-bpt`", owned by `enforcement/N19`, open and
  unminted (`docs/arcs/enforcement-arc.md:573`).
- **The checker is off the shipping path** for lowered output (PRB-70); its
  call site there is `enforcement/N8` (`docs/arcs/enforcement-arc.md:562`).
  `LE56` puts it on the path for blocks, rule B5
  (`docs/arcs/parts/lowering-and-emit-LE56.md:413`).
- **A block's category.** The loader refuses a `(cat A)` module that binds a
  crossing (`lib/module/loader.chiral:284`, `:299-303`); `LE56`'s B3 extends
  it to a block holding `i-sys`, `i-bptr`, `i-rget`, `i-rput` or a byte
  instruction (`LE56.md:411`).

### The hand library's byte accesses

Counted 2026-11-18 by an s-expression walk over every `ti-fn` in `sys.chiral`,
`bytes.chiral` and `sys-linkage.chiral` (script under the session scratchpad's
`le64/census.py`); the totals reproduce `LE56`'s per-form table (`LE56.md:74-76`).

| index | the cell's length read in the function | accesses |
|---|---|---|
| a `ti-const` | the cell made there by `ti-bnew` | 30, of which 28 at a constant length larger than the index, in 11 functions |
| a `ti-const` | read by `ti-blen` | 1 |
| a `ti-const` | not read | 8 |
| a parameter | read by `ti-blen` | 2 |
| a parameter | not read | 21 |
| computed | the cell made there | 13 |
| computed | not read | 45 |

120 accesses (51 `ti-bget`, 63 `ti-bput`, 2 `ti-sget`, 4 `ti-sput`) in 39
functions. No hand function writes slot `-1`. Loops are recursion through a
call: `nb-rep-go` calls itself with the index advanced
(`lib/lowering/tal/bytes.chiral:162-175`), so a loop's index reaches its access
through a parameter.

### Sibling rows that own adjacent halves

`enforcement/N19`, the trapping byte instructions (`:98`); `N18` and `N22`, the
upper carrier and the atom naming a length; `N76` and `LE49`, the guard and its
lowering; `N8`, `ck-fn` on lowered output; `N15`, PRB-74's wildcard
(`docs/arcs/enforcement-arc.md:569`); `E41`, a linear sum of atoms
(`docs/arcs/parts/enforcement-N18.md:451`, question 4); `diagnostics/L7`,
`bget`'s inline read; `memory-discipline/M16` (`E298`), a kernel-written buffer
typed as a region buffer (`docs/arcs/memory-discipline-arc.md:240`);
`LE56`, the forms, admission and the raw split this row builds on.

### Prior art

Pins read for this run. `TALX86`, `COMPCERTCACM` and `LXEBPF049C` were in the
tree; `BPFVERIFIER` (raw, `torvalds/linux` tag `v6.12`,
`Documentation/bpf/verifier.rst`) and `DTAL` (transcribed by `pdftotext
-layout` from `www.cs.cmu.edu/~rwh/papers/dtal/icfp01.pdf`) were pinned this
session with `tools/xlat/xlat.sh pin`. The `FD` row that records them is owed
(§6); this run writes no `records/` file.

- **TALx86 checks inside the instruction.** Array access goes through macro
  instructions,
  `TALX86:646 "instructions (asubandaupd) which take an array"`,
  which
  `TALX86:649 "expand into code sequences that perform a bounds"`
  check, and
  `TALX86:653 "checks are not separated from the subscript or up-"`
  date, so an optimizer cannot remove them. A singleton type ties a register
  to the array's size,
  `TALX86:660 "is called asingletontype, wheresis a compile-time"`
  expression, and the check demands
  `TALX86:689 "only a run-time integer value equal to the size of the"`
  array. This is `:98`'s trap, and the singleton tie is the form question 5
  takes.
- **DTAL separates the check and proves it away.** DTAL enables
  `DTAL:16 "run-time array bound check elimination and tag check elim"`
  ination; array
  `DTAL:68 "access is separated from array bound checks and the type"`
  system guarantees no out-of-bounds access, and where it cannot prove,
  `DTAL:74 "of-bounds, run-time array bound checks can be inserted to"`
  ensure safety. The TAL approach of checking every access it calls too
  conservative,
  `DTAL:377 "TAL for type-safety and then insert run-time checks for all"`
  array operations. Shape A below is DTAL's split with `refine.chiral`'s
  decidable fragment in place of DTAL's integer constraint solving.
- **eBPF tracks a range per register and refuses what it cannot prove.** The
  verifier tracks
  `BPFVERIFIER:114 "the range of possible values in each register and also in each stack slot."`,
  narrows on a branch,
  `BPFVERIFIER:172 "branches.  For instance, if a SCALAR_VALUE is compared > 8, in the 'true' branch"`,
  and ties a packet pointer to its checked extent,
  `BPFVERIFIER:229 "r=14 is the range of safe access which means that bytes [R3, R3 + 14) are ok."`;
  an access outside fails,
  `BPFVERIFIER:73 "so it will fail verification, since it's out of bounds."`.
  It explores paths and prunes states,
  `BPFVERIFIER:308 "subset, the branch is 'pruned' - that is, the fact that the previous state was"`.
  Its range transfer for bitwise operations once produced an inverted
  interval,
  `LXEBPF049C:16 "What can be seen in line '10:' is that 32 bit bounds reach an invalid state"`
  (CVE-2021-3490, the tree's PRB-17 class at `records/findings.md:5090`).
- **CompCert proves bounds once, about the compiler.** An out-of-bounds access
  is a "going wrong" behaviour,
  `COMPCERTCACM:145 "ation that could crash, such as accessing an array out of"`
  bounds, over
  `COMPCERTCACM:791 "Memory is modeled as a collection of disjoint blocks, each"`
  accessed by byte offsets, and the theorem is
  `COMPCERTCACM:320 "importance, is the preservation of type and memory safety,"`:
  if the source
  `COMPCERTCACM:323 "does not go wrong, neither"`
  does the compiled code. No per-program certificate reaches a receiver; the
  source's safety is assumed, which is Shape D's trust.
- **The trap is enforcement.** FD-63 §4: WebAssembly's memory safety rests on a
  trap (`records/findings.md:2005-2011`); FD-137: HACL\* and Jasmin refuse the
  out-of-range access before the program runs (`records/findings.md:4473`).
  FD-202 pins the one-pass checker that compares declared state
  (`records/findings.md:5961`). FD-175 §1, proof-carrying code.
- **Unpinned, owed as research:** Xi and Pfenning's array bound check
  elimination in DML (cited at `DTAL` reference 17), and the kernel's
  `kernel/bpf/verifier.c` source behind `BPFVERIFIER`. The design leans on
  neither.

## 3. The delta

1. **No lower-level type carries an index's range.** `TalTy` has no refined
   integer, and the upper refinement is dropped at
   `compile-front.chiral:99`.
2. **No fact ties a register to a cell's length.** `i-blen` yields a bare
   `tt-i64` (`check.chiral:268`), so a compare against it teaches the checker
   nothing.
3. **The checker derives no fact.** No constant, bitwise or branch fact is
   tracked; `refine.chiral`'s pieces are keyed for the kernel and unused here.
4. **No access can say it is proved,** so the encoder cannot shed `:98`'s check
   where a proof exists, and the evaluator cannot be told which accesses a
   proof covers.
5. **B3 has no proved arm.** A byte access sends a block to `(cat B)` whatever
   is known about its index.
6. **Nothing confines a proof mark to checked code.** Lowered output reaches
   bytes unchecked (PRB-70), so a mark written there would be trusted.
7. **A write's target is unconstrained.** `i-bput` into a `tt-bytes` parameter
   mutates a value the upper level holds immutable; interned literals make it
   live (PRB-195, `docs/arcs/memory-discipline-arc.md:240`).

Out of the delta, cited: the trap and its evaluator half (`N19`, `:98`); the
fail routine (`E176`); the upper carrier and atom (`N18`, `N22`); linear sums
(`E41`); the guard form (`N76`, `LE49`); `ck-fn` on lowered output (`N8`);
the wildcard's repair (`N15`); the forms `i-sys`, `i-bptr`, `i-rget`, `i-rput`,
`tt-raw` and admission (`LE56`).

**Verdict:** a real delta, items 1 to 7.

## 4. The shapes

Two forks the tree does not settle: where the proof lives, and how a register
is tied to a cell's length. A third, what an unproved access does, the tree
settles (§5 question 2).

### Where the proof lives

#### Shape A: refined register types, derived in the walk, declared at boundaries
- **Form:** `TalTy` gains a refined integer holding `refine.chiral`'s
  `Constraint`, its symbolic facts keyed by register number in a body and by
  parameter position in a signature. `ck-fn`'s one forward walk derives facts
  from constants, `E275`'s bitwise rules and the comparison a `tt-case` branches
  on, and reads declared types at parameters, results and continuation entries.
  Each byte access carries a mark, open or proved; the checker accepts proved
  only where the facts at that point entail the bound.
- **Costs:** the walk grows a fact table and a kill rule (about 260 lines);
  signatures grow a refined parameter type and instantiation at calls.
- **Forbids:** a proof needing arithmetic the domain lacks: `i + 1 < n`, a
  scaled slot bound against a variable length, a transitive chain of symbolic
  facts. Those accesses stay open.

#### Shape B: a proof object per access
- **Form:** Necula's proof-carrying code (FD-175 §1): each proved access holds a
  derivation in a small logic; the checker checks the derivation.
- **Costs:** a second proof language and checker beside `refine.chiral`, and a
  producer for every derivation; the forward walk already holds the facts.
- **Forbids:** nothing Shape A permits, and permits richer arithmetic, which is
  `E41`'s and `N22`'s widening at both levels.

#### Shape C: inference only, eBPF's
- **Form:** no declared refinement; the checker explores every path and every
  call with a range per register, pruning states (`BPFVERIFIER:114`, `:308`).
- **Costs:** a fixpoint over recursion, which is every loop here (§2); path
  exploration is outside a one-pass check, and `:769` records the check as one
  forward pass "where the certificate states each continuation's entry location
  and the checker only compares" (FD-202). At a call or a continuation it
  reduces to Shape A's declared boundary.
- **Forbids:** nothing; costs the walk's linearity.

#### Shape D: trust the upper proof
- **Form:** the lowering marks an access proved where the upper level proved its
  index; chirality lower's checker reads no fact. CompCert's stance
  (`COMPCERTCACM:323`).
- **Costs:** none at the lower level.
- **Forbids:** any block written at the lower level proving anything, which is
  the row's subject; and the checker verifying the mark, which the row names.

### How a register is tied to a cell's length

#### Shape L1: a length atom inside `Constraint`
- **Form:** a symbolic fact may name `len(r)` as well as a register.
- **Costs:** `Constraint` is the kernel's type (`refine.chiral:13-17`); a new key
  kind changes upper refinement with no upper producer, since an upper atom
  cannot name a length (`N22`).
- **Forbids:** nothing at the lower level.

#### Shape L2: a separate tie, TALx86's singleton
- **Form:** the checker records that register `r` holds the length word of the
  cell in register `p` (from `i-blen p`, or `i-bnew p r`); a signature declares
  a parameter as the length of another parameter. A bound against a length is
  then a symbolic fact against the tied register, in `Constraint` as it stands.
  `TALX86:689`'s tie of a size register to its array.
- **Costs:** a tie table beside the fact table, killed with it.
- **Forbids:** nothing L1 permits at the lower level.

## 5. The call

- **Chosen:** Shape A with Shape L2. Shape A states the proof in the domain the
  upper level already proves with, read by the walk the checker already runs,
  so one entailment procedure and one set of transfer rules serve both levels
  and are gated once (`E275`'s Phase 72 and this row's mutants). Shape B adds a
  second proof scheme for arithmetic the shared domain does not hold, and
  widening that domain is `E41`'s and `N22`'s, at both levels at once. Shape C
  loses the one-pass check `:769` records. Shape D leaves the row's checker
  nothing to check. Shape L2 keeps `Constraint` unchanged, since no upper
  producer would use L1's atom.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Where the proof lives | RESOLVED: Shape A | above; FD-202 and `:769` for the one-pass check; `DTAL:68`, `:74` for the split |
| 2 | What an open access does | RESOLVED: before `N19` builds it accesses unchecked, as today, and its block sits at `(cat B)`; once `N19` builds it traps through `nb-bounds-fail` | `:98` (D) puts the trap in the instructions and lets a site shed it "only where the language proves the index in range"; `:762`, "where the grade proves the capacity, the check is discharged at compile time", nothing refused outright; `decision-bounds-trap-form.md` for the ending. A refusal of every unproved access, eBPF's and Jasmin's (FD-137), is the refusal `:762` declined |
| 3 | Which forms the proof reaches | RESOLVED: `i-bget`, `i-bput`, `i-sget`, `i-sput`. `i-sys`, `i-bptr`, `i-rget`, `i-rput` keep B3's refusal | the row's words, "inside its cell". A syscall is a crossing, and the loader already refuses a `(cat A)` module binding one (`loader.chiral:284`, `:299-303`); a raw address names memory no cell owns, "raw pointers, physical memory" (`axis-typeability.md:21-24`); a payload address is read by the kernel alone (`LE56.md:412`, B4) |
| 4 | When a block holding byte accesses is `(cat A)` | RESOLVED: when every access is proved, or open once `N19`'s trap is built; every write lands in a cell the block made with `i-bnew` or in a region buffer (`Bbuf`, `E259`); and no slot write can reach slot `-1` | `:96`: "*No access leaves its buffer* is ENFORCED once every access path traps and a gate with a run mutant shows it", and `:98`'s option D, "a well-typed artifact makes no access outside its buffer and the floor's judgment is unchanged", FD-63's WebAssembly reading; the upper level holds a trapping `str-sub` in `(cat A)` code under the same rule. The write target: `ir.chiral:31` states `ti-bput`'s intent as a fresh cell, and a write into a caller's `Bytes` mutates an interned literal (PRB-195); `E298` puts kernel writes on `Bbuf`, so a block parameter at `Bbuf` is the writable seat. Slot `-1` is the length word (`mach.chiral:729-733`), whose write question 9 keeps out. This narrows `LE56`'s B3 (`LE56.md:411`), whose question 7 handed the category of a proved block to this row (`:365`) |
| 5 | How a register is tied to a length | RESOLVED: Shape L2 | above; `TALX86:660`, `:689` |
| 6 | Where facts come from | RESOLVED: F1 to F9 of §5a, `refine.chiral`'s builders and `E275`'s rules called as they stand; no addition, subtraction or multiplication rule | the domain is `E9`'s as built; `E275` "adds, subtracts" nothing so "none wraps" (`refine.chiral:169-173`). A sum such as `i + 1 < n` is a linear sum of atoms, DEFERRED(`E41`), at both levels; `P6` measured the same edge at the upper level (`docs/arcs/parts/text-tools-P6.md:332`) |
| 7 | A register redefined | RESOLVED: its facts, every symbolic fact naming it, and every tie naming it are dropped at the redefinition | `LE59` closed with redefinition legal and the walk sound under it (`docs/arcs/lowering-and-emit-arc.md:700`); under single assignment (`LE56`'s B8) the rule never fires |
| 8 | A slot access at width `w` | RESOLVED: proved only with a constant ceiling: `lo >= 0` and `(hi + 1) * w <= L`, `L` a constant floor of the tied length, `hi` at most 2^59 or refused | the domain has no scaled atom; a slot index bounded only by a variable stays open. 6 of the library's 120 accesses are slot accesses (§2) |
| 9 | The length word | RESOLVED: a proved access needs `lo >= 0`, so it never touches slot `-1`; a block holding a slot write whose index admits `-1` sits at `(cat B)`. A fact read from a length word stays inside the allocation across a later write that shrinks it, and a write that grows it is the `(cat B)` block's | `bbuf-used`'s used length is refined `(<= n)` (`lib/memory/buf.chiral:64`), so the length word only falls below the capacity, and a bound read before the fall still lies inside the allocation; the evaluator refuses slot `-1` (`eval.chiral:121-127`) while the lowering writes it (`lower.chiral:224`), a disagreement that is `N19`'s T1 half under `:98`. Owed note to `N19`: its trapping slot write keeps a length-word write from raising the length, or a fact in a `(cat A)` block can be outgrown |
| 10 | Lowered code | RESOLVED: the lowering writes every access open; an image function that reached bytes without `ck-fn`'s admission (`LE56` B5) and holds a proved access is refused at emit, judge E1 | a mark reaches the encoder only through a check that verified it; `ck-fn` is off the lowered path (PRB-70) until `N8`. Carrying an upper refinement onto a lowered access, so the lowering may write proved, is owed row (1) of §6 |
| 11 | The ending and the evaluator half | DEFERRED(`enforcement/N19`) for the trap at `x-bgt`, `x-bpt` and in the evaluator; `E176` for `nb-bounds-fail` | `:98`; `decision-bounds-trap-form.md`; `E176` SPEC `:117` |
| 12 | Order | RESOLVED: after `LE56`'s element and `E330`; either order with `N19` and `E319` | `LE56` gives B3, B5, the block reader and the `tt-raw` split: before it, five hand functions pass an integer as a cell (`LE56.md:100-109`), and a fact about such a "cell"'s length is a fact about whatever precedes the address. `N19` composes: before it a proved block is `(cat A)` and an open one `(cat B)`. A continuation's declared entry (F9) lands with `E319` |
| 13 | The handle's type | RESOLVED: a proved access needs its cell register at `tt-bytes` or a carrier the byte or slot face admits by name; a `tt-word` handle is refused for proved | PRB-74's wildcard admits `tt-word` as any handle (`check.chiral:225-228`), so a proof about its "length" would be about an integer; the wildcard's repair is `N15` |
| 14 | Speculation past a branch the proof rests on | DEFERRED(`records/author-calls.md:656`, unreviewed) | a fact from a `tt-case` rests on a run-time branch, which a CPU can speculate past, as it can past the trap; a fact from constants rests on no branch |

No question is the author's; the frontmatter reads `status: draft`.

### 5a. The proof, specified

**Forms**, in `ssa.chiral`, carried through `erased-nf.chiral`, `reify.chiral`,
`erase.chiral` and `ir.chiral`:

- `Bx := (bx-open) | (bx-proved)`, a field on `i-bget`, `i-bput`, `i-sget`,
  `i-sput` and on `ti-bget`, `ti-bput`, `ti-sget`, `ti-sput`, on `E259`'s
  precedent of `SlotW` as a field (`ssa.chiral:36-37`). The encoder reads it:
  until `N19` both emit today's access; after `N19`, `bx-open` emits the
  compare and jump to `nb-bounds-fail` and `bx-proved` the bare access.
- `TalTy` gains `(tt-rng (c Constraint))`, an `I64` satisfying `c`, and
  `(tt-len (cell I64))`, an `I64` equal to the length word of the cell at
  parameter position `cell`. `ssa.chiral` imports `typing/refine`, which
  imports the prelude alone (`refine.chiral:8`). A relation `tal-sub?` beside
  `tal-ty=?`: `tt-rng c1` meets `tt-rng c2` iff `(entails c1 c2)`; each meets
  `tt-i64`; `tt-i64` meets neither; `tt-word` meets neither in either
  direction, so PRB-74's wildcard (`check.chiral:68-77`) forges no fact.

**Facts**, tracked by `ck-fn`'s walk per register, with ties `r ~ len(p)`:

| rule | instruction | fact |
|---|---|---|
| F1 | `i-const d k` | `d : [k, k]` |
| F2 | `i-blen d p` | `d ~ len(p)` |
| F3 | `i-bnew p n` | `n ~ len(p)`; a negative `n` makes a cell no index satisfies (PRB-198, `records/lenses/problems.md:2702-2706`), so the tie stays sound |
| F4 | `i-prim d op a b`, `op` one of `band`, `bor`, `bxor`, `shr` with a literal shift 1 to 63 | `refine.chiral`'s `bt-band`, `bt-bor`, `bt-shr` over `bt-nn` of the operands, `bt-ceil-c` of the answer |
| F5 | `i-prim c op a b`, `op` a comparison (`<i`, `<=i`, `=i`, the names `erase.chiral:144` maps), then `tt-case c` | in the branch named `true`, the comparison's facts on `a` and `b`, `c-atom` against a constant register and `c-sym-atom` against any other; in the branch named `false`, the negation. The typed form names each branch's constructor (`ssa.chiral:42`), so the tag inversion `bytes.chiral:131-145` warns of cannot reach it |
| F6 | entry | each parameter's declared `tt-rng` or `tt-len`, positions read as registers `0..n-1` |
| F7 | `i-call` | each argument meets the callee's parameter by `tal-sub?`, the callee's positions substituted by the caller's registers, and a `tt-len k` argument must be tied to the caller's argument at `k`; each result takes the callee's declared result type, whose `Constraint` holds no symbolic fact |
| F8 | any instruction defining `r` | drops `r`'s facts, every symbolic fact naming `r`, every tie naming `r` (question 7) |
| F9 | a jump to an `E319` continuation | the arguments meet its declared entry types as at F7 |

**The access rule**, for each access marked `bx-proved`, each refusal naming the
block, the instruction, the half that failed and the facts held:

| rule | checks |
|---|---|
| A1 | the cell register's type is `tt-bytes` or a carrier admitted by name (question 13) |
| A2 | width 1 (`i-bget`, `i-bput`): the index's facts entail `lo >= 0`, and either hold `(s-lt, r)` with `r ~ len(p)`, or a constant ceiling below a constant floor of a register tied to `len(p)` |
| A3 | width `w` (`i-sget`, `i-sput`): question 8 |

**Admission**, `LE56`'s B3 as narrowed (question 4): a block in a `(cat A)`
module may hold a byte access when each is `bx-proved` (A1 to A3 held), or
`bx-open` once `N19`'s trap is built; each `i-bput` and `i-sput` writes a cell
the block made with `i-bnew` or a `Bbuf` carrier; no `i-sput`'s index admits
`-1`. `i-sys`, `i-bptr`, `i-rget`, `i-rput` keep the refusal.

**Judge E1, at emit:** every image function not admitted through B5 holds no
`bx-proved`; the lowering writes `bx-open`.

**The census:** a tool prints, per block, accesses proved and open, and the
gate pins the library's counts. The library stays `(cat B)` as `LE56` declares
it (`LE56.md:439-441`); each library access the checker proves is marked, the
28 constant accesses of §2 the floor of that count, so `N19`'s trap is shed
there once it builds.

### 5b. Position sweep

An access indexes a cell, so this is [[banks/attack-position]] Shard 6
(`docs/banks/attack-position.md:131-134`), with `P6`'s rows
(`docs/arcs/parts/text-tools-P6.md:352-361`). Each class is answered for this
element.

| class | CWE (`CVCWECSV`) | today at `file:line` | held by |
|---|---|---|---|
| an index not validated against its table | 129 (`:112`), 1285 (`:873`) | every lower byte access is unchecked (`mach.chiral:710-724`) and typed from constants (`check.chiral:261-273`) | type: A2, A3 for a proved access; gate for an open one once `N19` traps; `(cat B)` for an open one before |
| a range compared with no minimum | 839 (`:675`) | no rule reads a floor | type: A2 and A3 demand `lo >= 0` from F1, F4 or F5 |
| a read or write past either end | 125 (`:108`), 787 (`:639`) | `(bget (str->bytes "abc") 999999999)` is SIGSEGV (`docs/arcs/enforcement-arc.md:573`) | type: A2, A3; gate rows at `len - 1` (accepted) and `len` (refused) |
| off by one at the bound | 193 (`:168`) | none | type: F5 adds `(s-lt, r)` only in the branch where `<i` held, and `<=i` yields `(s-le, r)`, which A2 does not accept; a mutant swapping them reddens |
| an offset or product that wraps before the comparison | 190 (`:165`), 680 (`:578`) | `str-find-from` at 2^63 - 1 is SIGSEGV (`P6.md:358`) | construction: no fact rule adds or multiplies (F4, `refine.chiral:169-173`), so a wrapped value carries no fact; A3's product is computed at check time with `hi <= 2^59` |
| a range transfer that is unsound (eBPF's ALU32 bounds, `LXEBPF049C:16`) | 190 (`:165`) | `E275`'s rules, gated by Phase 72 | gate: one implementation in `refine.chiral` read by the kernel and the lower checker, gated by Phase 72 and this gate's mutants; the `:762` direction, proved in one place |
| an index read under speculation past its check | 1342 (`:922`) | no barrier under `lib/lowering` | limit until `records/author-calls.md:656` is ruled (question 14) |
| a secret index used as an address | 208 (`:182`) | none | limit: a proved access is variable-time in its index like any other; a secret is labelled by `E336` (`LE55`) and `crypto-primitives/K68`, and refused where a label reaches a block parameter unlabelled (`LE56.md:369`, question 11) |
| a handle that is an integer at a cell's type | 843 (`:678`) | PRB-74: `tt-word` passes as any handle (`check.chiral:225-228`); five functions pass an integer as a cell (`LE56.md:100-109`) | type: A1 refuses `tt-word` for proved, and `tal-sub?` relates no refined type to it; the integer-as-cell idiom is moved to `tt-raw` by `LE56` first (question 12) |
| a write into a value assumed immutable | 471 (`:403`) | PRB-195, a literal rewritten through `nb-poll` | type: question 4's write target, a cell the block made or a `Bbuf` |
| a cell read after it is freed | 416 (`:360`) | linearity is the upper level's | limit: a proof places an index inside a cell's extent and says nothing of its liveness; usage tags are `chirality-machine/CM10`'s, `E319`'s `tt-lin` the mark (`LE56.md:373`) |
| a length word forged larger than its cell | 787 (`:639`) | the lowering writes slot `-1` (`lower.chiral:224`) | type: a `(cat A)` block writes no slot `-1` (question 9); a `(cat B)` block's write is its quarantine; owed note to `N19` |
| a fact outliving the register it was read from | 367 (`:322`) | none | type: F8 |
| a proof mark no checker verified reaching bytes | 345 (`:303`) | lowered output reaches bytes unchecked (PRB-70) | gate: judge E1 with a mutant |

**For [[bug-classes]]**, two classes the register lacks, both of a checker that
sheds a run-time check: a discharge mark reaching the encoder unverified, and a
fact outliving the register it was read from. And a disagreement for `N19`'s
owner: the evaluator's `i-bget` reads unchecked while its `i-bput` checks
(`eval.chiral:189-205`), and it refuses the slot `-1` the encoder writes.

## 6. The mint packet

- **Elements:** one. The forms, the fact walk, the access rule, the narrowed B3
  and judge E1 constrain each other: a mark without the walk is trusted, the
  walk without the mark sheds nothing, and admission without E1 lets lowered
  code carry a mark nobody checked.
- **Band:** `UNASSIGNED`. The arc holds no reserved block.
- **Catalog row:**
  `| E<NN> | **A checked proof of each index at chirality lower**: i-bget, i-bput, i-sget and i-sput carry Bx (bx-open, bx-proved); TalTy gains tt-rng over refine.chiral's Constraint and tt-len, a tie to a cell's length word, related by tal-sub? and never to tt-word; ck-fn's one walk derives facts from constants, i-blen, i-bnew, E275's bitwise rules and the comparison a tt-case branches on, reads declared types at parameters, results and continuation entries, and drops every fact naming a redefined register; a proved access is accepted only where its index is at least 0 and below its cell's tied length, or a slot's constant ceiling fits; LE56's B3 admits a block at (cat A) when every access is proved, or open once N19 traps, its writes landing in its own cells or a Bbuf and none at slot -1; judge E1 refuses a proved mark in any function ck-fn did not admit | law | TALx86's checking array instructions and singleton size tie (TALX86); DTAL's checks separated from access and proved away (DTAL); eBPF's per-register ranges and branch narrowing (BPFVERIFIER, LXEBPF049C); CompCert's going-wrong memory model (COMPCERTCACM); FD-63, FD-137, FD-202 | PAPER | records/author-calls.md:98's shed half at the lower level: a site sheds its check only where the language proves the index in range, here proved in the upper level's domain and checked by chirality lower's checker, so a block holding a byte access can be category A. Designed by lowering-and-emit/LE64 | SH |`
- **Ledger row:**
  `| E<NN> | lower-level | design | Index proof: Bx on the four byte forms in ssa.chiral and ir.chiral through erased-nf, reify, erase and the x64 arms; tt-rng and tt-len with tal-sub?; facts F1 to F9 and access rules A1 to A3 in check.chiral, importing typing/refine; LE56's B3 narrowed; judge E1 at emit; a per-block proved/open census | lowering-and-emit/LE64, records/author-calls.md:96, :98, :762 | SH |`
- **The gate**, a new phase numbered at SPEC:
  - **Accept rows:** a constant index into a cell made at a constant length;
    an index narrowed by `<i` against `i-blen` of its cell; `(band i 255)`
    into a cell whose length is guarded `>= 256` once; a parameter at `tt-len
    0` passed `i-blen` of its cell by the caller, and an index below it; a
    slot read at a constant index under a constant length floor. Each block in
    a `(cat A)` module, run, exits 42.
  - **Refuse rows**, each naming its rule: a proved access with no fact (A2);
    a floor missing (A2); the bound taken from `<=i` (A2); the tie killed by
    redefining the length register (F8); a `tt-word` handle (A1); a slot
    ceiling with `(hi + 1) * w` above the floor (A3); a `tt-len` argument
    tied to another cell (F7); in `(cat A)`, an open access before `N19`, a
    write into a `tt-bytes` parameter, a slot write admitting `-1` (B3); a
    lowered function holding a proved access (E1).
  - **Census:** the library's proved and open counts printed and pinned, the
    28 constant accesses among the proved.
  - **Agreement:** each accept row run under the reference evaluator
    (`eval.chiral`) gives the encoder's value.
  - **Mutants**, each a substitution `cmp -s`'d against its base: A2's floor
    dropped; F5's `<i` and `<=i` facts swapped; F8 dropped; A1 admitting
    `tt-word`; `tal-sub?` relating `tt-rng` to `tt-word`; E1 dropped; B3's
    write-target clause dropped. Each reddens its row.
  - **Images:** no emitted byte moves, since both marks emit today's access
    until `N19`; the BUILD RULE converges at `C1 == C2`, and every corpus ELF
    compares equal to step 0's.
- **Size:** about 700 lines of compiler code: the forms and carriers 70, the
  types and `tal-sub?` with call instantiation 110, the fact walk 260, the
  access rule 90, B3's arm 40, E1 40, the census 90; the library's marks about
  40 edited lines; the gate about 650 (fixtures 300, judge and script 250,
  mutants 100). The basis: `check.chiral` is 370 lines and its byte arms 13
  (`:261-273`), `refine.chiral`'s 203 lines are called and copied nowhere,
  and §2's counts. Steps in order: the forms with every access open (no byte
  moves); the types and the walk with fixtures; the access rule and E1; B3's
  arm; the library's marks with the census. Each step touching `lib/` owes the
  BUILD RULE.
- **Owed rows**, for the session to open, since this run writes one file:
  **(1)** in this arc, the lowering carries an upper refinement onto the
  access it lowers, so the lowering writes `bx-proved` where the upper level
  proved the index and `ck-fn` re-proves it, after `enforcement/N8` puts
  `ck-fn` on lowered output (question 10). **(2)** in [[bug-classes]], the two
  classes of §5b. **(3)** the `FD` row recording this run's prior art, with
  the pins `BPFVERIFIER` and `DTAL` added 2026-11-18 (the `.meta` stamps read
  2026-11-19 UTC), and `TALX86`, `COMPCERTCACM`, `LXEBPF049C` re-read.
  **(4)** a note on `enforcement/N19`: its trapping slot write keeps a
  length-word write from raising the length (question 9), and its evaluator
  half covers `i-bget` and slot `-1` (§5b).
- **Related:** [[arcs/lowering-and-emit-arc]] `LE49`, `LE51` (`E330`), `LE52`
  (`E319`), `LE55` (`E336`), `LE56`, `LE59`; [[arcs/enforcement-arc]] `N8`
  (`E18`), `N15`, `N18`, `N19`, `N22`, `N76`; [[arcs/diagnostics-arc]] `L5`
  (`E176`), `L6` (`E314`), `L7`; [[arcs/memory-discipline-arc]] `M16`
  (`E298`); [[arcs/chirality-machine-arc]] `CM10`; `E9`, `E41`, `E259`,
  `E275`, `E279`; `records/findings.md` FD-63, FD-137, FD-175, FD-202.

Every `E#` named here is minted. `LE56` is a row, designed and blocked on
`records/author-calls.md:788`, whose question does not reach this element.
