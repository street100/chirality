---
row: lowering-and-emit/LE86
arc: lowering-and-emit
title: seal lowers when it is not in redex form
kind: form
origin: new
req: 8
status: draft
updated: 2026-11-22
---

# lowering-and-emit/LE86: `seal` lowers when it is not in redex form

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

Measured at HEAD `6fa4b7f5`, 2026-11-22, `bin/chirality-bin` sha256 prefix
`7aa1941e622d7ab194d0beb8`. `git status --short lib` is empty, so every `lib/` line
below reads as committed. The scaffold was not run: `pack.py --start` writes the arc
file, which the orchestrating session holds, so the roster row's move from `open` to
`designed` is that session's.

Every probe ran as `bin/chirality run` under `tools/contain/contain.sh -m 1536`, one
at a time, peak 8 to 26 MB. Sources and logs are archived in
`records/probes/session-5ac3cc62-le86.tar.xz` (`le86/*.prog`, `le86/*.log`).

## 1. The obligation

Every checked program that writes `seal`, or one of its three freeze arms, anywhere
other than a saturated call with a literal two-binder block compiles and runs as the
redex form does: the block runs once, at an erased region and `(unit)`. That covers a
block held in a variable, a block that is a global, a block under `the`, a `seal`
applied to fewer arguments than its type takes, and a def that is `seal` eta-reduced.

Requirement 8 (`docs/arcs/lowering-and-emit-arc.md:245`): *"Every def that loads
lowers, or the refusal names why"*. Its 2026-11-22 flag keeps the refusal clause only
for *"a form with no meaning below the type check"*. The direction at the end of the
arc (`:732-737`) puts every def that fails to lower on this arc. So this row either
lowers the form or argues that it has no meaning below the check. §5 finds that it has
one, and lowers it.

## 2. What the tree holds

**The bank.** No bank holds the seal. [[banks/memory]] names it only through the buffer's
freeze arms (`docs/banks/memory.md:443-454`), and `E258`'s SPEC lists a `doc-audit` of
that bank as owed (`docs/elements/specs/E258-sandboxed-seal-SPEC.md:341-342`).
[[banks/erasure]] does not name it. [[banks/attack-position]] has one class at the
seal, *"the sealed bytes read at another type"*, which its table answers by the
retype's single route through the exit prim (`docs/banks/attack-position.md:75`). §5
keeps that route unchanged. No bank names a phantom feature for this row to collide
with.

**The primitive.** `seal` is a known-key extern with no code
(`lib/memory/seal.chiral:6-10`, type `:18`). The three freeze arms are externs too
(`lib/memory/buf.chiral:67-69`). The loader fixes all four types: the
three arms at `lib/module/loader.chiral:601-607`, and `seal` at `:631-640`, its type by
`jg-seal-type` and the `Unit` by `jg-seal-unit` (`lib/memory/seal.chiral:12-14`).

**The pass.** `seal-erase` (`lib/lowering/upper/seal-erase.chiral`) runs last in
`front-load`, after `specialize-singletons` and before the closure pass
(`lib/lowering/compile-front.chiral:529`). Its `sle-redex` (`:104-121`) matches a
saturated spine whose block is `(t-lam (t-lam b))` and places `b` with `u := (unit)`
and `s := Unit` (`:36-44`, `:80-84`). The exit arms do the same placement and wrap the
result in `"seal-arr exit"`, `"seal-bytes exit"` or `"seal-harr exit"` (`:92-103`),
which erase routes to `nb-id` (`lib/lowering/tal/erase.chiral:200-201`). Any other
occurrence *"is no redex: it stays a `t-prim "seal"` and the existing skip chain
refuses it at lowering"* (`seal-erase.chiral:17-19`). The pass checks nothing: it
substitutes. After the loader, nothing calls `infer` or `check` in the closure pass or
the back end (`docs/arcs/parts/memory-discipline-M9.md:94-96`).

**The refusals.** A `seal` reaching lowering unapplied hits `lower.chiral:303`,
`(lc-prim n) (er-skip "prim stays upper")`. A saturated `seal` whose block is not a
literal reaches the back end as an extern with no routine: `prims->n` drops it, and the
caller files `extern does not lower: seal`. Unrelated externs that do reach erase meet
`prim not in native subset` (`lib/lowering/tal/erase.chiral:282`).

**Why `E258` refused, in its own words.** The design for `E258` filed the variable block
as *"RESOLVED: refused by name at lowering, a recorded limit"*. Its reason was *"D4 is
general and no consumer names a variable block. §6 names the repair"*
(`docs/arcs/parts/memory-discipline-M9.md:200`). D4 is the erased argument through a
closure application, `app does not lower: body: Unit` (`:86`). The design's own words
are *"A block held in a variable does not lower until D4 is repaired"* (`:170`). The
SPEC says the same: *"A block passed in a variable, which waits on the unrostered
erased-argument repair"* (`docs/elements/specs/E258-sandboxed-seal-SPEC.md:34`,
residue `:338-340`). In neither document is the refusal a soundness requirement. It is
a lowering gap, and both name the repair that lifts it.

**The census.** Cause C10 in the inventory
(`records/probes/session-5ac3cc62-lowering-inventory.tar.xz`, `INVENTORY.md:73`) lists
2 P records and 0 M: `compile-main` in `e258/n_unsaturated.prog` and `run` in
`e258/v_variable_block.prog`. The inventory's verdict is *"L. At runtime the block is
applied to two erased arguments, and the literal-redex rule generalizes to that"*.
`records/lowering-and-emit.md` LE-33 files C10 at 2 / 0. `LE85`'s prototype carries
`v_variable_block` past its `Region` field to `seal`
(`docs/arcs/parts/lowering-and-emit-LE85.md:411-412`). `LE82` hands it on too: once
`e258`'s literal converts, `compile-main` *"cascades on `run`, whose `seal` with a
variable block is C10"* (`docs/arcs/parts/lowering-and-emit-LE82.md:504-505`).

**Probes, today's binary.**

| probe | form | result |
|---|---|---|
| `k0` | `(seal I64 (row) (lam (s u) 7))`, the redex control | exit 7 |
| `n1` | `e258/n_unsaturated.prog` verbatim | `compile-main: extern does not lower: prim stays upper` |
| `v1` | `e258/v_variable_block.prog` verbatim | `compile-main: extern does not lower: lambda stays upper` (C7 first) |
| `g1` | a global block `blk`, `(seal I64 (row) blk)` | `compile-main: extern does not lower: seal` |
| `a1` | a literal block under `the`, saturated | `compile-main: extern does not lower: lambda stays upper` |
| `l1` | a literal block bound by `(let (1 b …))`, then `(seal I64 (row) b)` | `lambda stays upper` (C7 first) |
| `e1` | `(def s3 <seal's type> seal)`, called with a literal block | `lambda stays upper` (C7 first) |
| `q1` | `(let (f (idk I64)) (f 7))`, a global applied at its erased argument alone | exit 7 |
| `q2` | `(let (f (app I64)) (f inc 6))`, the same over an arrow-typed parameter | exit 7 |
| `p1` | `(ap +)`, a non-seal primitive passed as a function value | `compile-main: extern does not lower: prim stays upper` |
| `p2` | `(let (f +) (f 3 4))` | `compile-main: extern does not lower: prim stays upper` |

`q1` and `q2` show that n1's shape, after the rewrite §5 chooses, already lowers
today: a global applied at its erased arguments alone, bound by a `let`, then applied.
`LE82`'s `h4r` shows a parameter at `(=> (row (st s)) (0 s Region) Unit I64)`, applied
at its own region binder to a global block, exits 5
(`docs/arcs/parts/lowering-and-emit-LE82.md:162`). `p1` and `p2` show that `:303` is
reached by any primitive used as a value, not by `seal` alone. The census found only
`seal` there because nothing in the tree writes a primitive as a value.

**The dependencies, by ledger state.** `E325` (`LE60`, specced) blanks *"an argument at
a `q0` domain of a local head"* (`docs/elements/specs/E325-lowering-erases-every-position-kernel-SPEC.md:10`,
the rule at `:35-36`), which is D4. `E387` (`LE82`, minted) lifts a literal at an argument position and forms
a nullary site for a function-value global at every value position
(`docs/elements/ledger.md:640`). `E389` (`LE85`, minted) lowers a `Region`-kinded type
through `erased-kind-name` (`lib/typing/kernel.chiral:384-387`, `docs/elements/ledger.md:642`).
`E323` (`LE57`, SPEC audited) runs `eta-defs` on `specialize-singletons`' result,
re-checks every def it changed with the loader's `check`, and only then runs
`seal-erase` on the re-checked `Sig`, so nothing re-judges `seal-erase`'s output
(`docs/elements/specs/E323-every-def-lowers-at-types-SPEC.md:299-303`; moved there from
after `seal-erase` by `records/lowering-and-emit.md` LE-36).

**Prior art.** GHC's `runRW#` is the same primitive: a known key handled by the
compiler (FD-143, which pins `GHCCOREPREP`). CorePrep's `cpe_app` arm takes a saturated
`runRW#`. With a lambda argument it beta-reduces, which is `E258`'s redex rule. With any
other argument it emits `arg realWorld#` (`GHCCOREPREP:1101-1113`).
For the curried case, *"'runRW' is known-key with a NOINLINE definition in GHC.Magic.
This definition is used in cases where runRW is curried"* (`:1310-1311`). GHC therefore
lowers every occurrence and refuses none. Queried `records/findings.md` for
`runRW`, `NOINLINE`, `curried` and `primop wrapper`: FD-143 holds the pin, and no row
treats the curried case. GHC's general primop wrappers, which would serve `LE90`,
are unpinned. That research is owed and blocks nothing here.

## 3. The delta

1. **A meaning for every non-redex occurrence.** The pass has one rule, the literal
   redex, and leaves every other occurrence as a `t-prim` that nothing lowers.
2. **A rule for a saturated call with a non-literal block**: `g1`, `v1`'s `run`, `l1`.
3. **A rule for an unsaturated `seal`**: `n1`. `e1`'s `s3` is not one once `E323` is
   built: its residual `seal` is an extern at no arguments, so cheap (E323 SPEC
   `:266-272`), and `eta-defs` expands it to `(lam (A e k) (seal A e k))` before
   `seal-erase` runs, a saturated call with a variable block under item 2.
4. **The same two rules for the three freeze arms**, which share the refusal
   (`seal-erase.chiral:17-19` covers all four keys).
5. **A literal under `the`**, which the SPEC routes to the variable-block refusal
   (`E258-sandboxed-seal-SPEC.md:54`). It falls with that refusal.

The region discipline is not in the delta: it is discharged where the block is
type-checked, and §5 shows that the redex shape carries none of it.

**Verdict:** a real delta. It is small, and the form lowers.

## 4. The shapes

### Shape R: the one standing refusal
- **Form:** `E367`'s ledger names C10 as permanent, and requirement 8's clause covers it.
- **Costs:** none in code.
- **Forbids:** passing a block to a helper that seals it, which is the shape of every
  `runST` wrapper. It also needs a premise the tree does not hold: that the form has no
  meaning below the check. §5 disproves that premise.

### Shape I: GHC's three rules, inline
- **Form:** the literal redex as today. Any other saturated block `k` becomes
  `(k Unit (unit))` in place, with the exit prim wrapped for the arms. An unsaturated
  `seal` becomes a wrapper global (`GHCCOREPREP:1101-1113`, `:1310-1311`).
- **Costs:** two rules where W has one, since the unsaturated case still needs W's
  wrapper. The inline application sits in the user's def, outside the kernel's typing,
  since `Unit` is no `Region` and the kernel refuses `(k Unit (unit))`
  (`memory-discipline-M9.md:86`). No pass re-judges it today, since `E323`'s re-check
  runs before `seal-erase` (`E323` SPEC `:299-303`), but every user def holding a
  non-literal block then carries a term the kernel refuses, where W confines that term to
  four compiler-made bodies. A non-atom block also needs a `let` whose type is rebuilt
  from the instantiated domain, so that `E325`'s blank can read the head's type.
- **Forbids:** nothing more than W. It saves one call per variable block.

### Shape X: eta-expand in place to an annotated lambda
- **Form:** `(seal A ρ)` becomes `(the <instantiated arrow> (lam (k) (k Unit (unit))))`
  at each occurrence.
- **Costs:** `E387` lifts each such literal into its own global, so this is Shape W
  with one copy per occurrence. The body lands in the user's def, which brings back
  I's refused term in user code.
- **Forbids:** nothing more than W.

### Shape D: a native routine for `seal`
- **Form:** `memory-discipline-M9.md` Shape D (`:178-183`): a hand-written body that
  calls the block.
- **Costs:** the routine would hard-code `E256`'s closure layout and dispatcher arity
  in hand code. `M9` rejected this shape, and that reason still holds.
- **Forbids:** itself.

### Shape W: one wrapper global per key, for every occurrence that is not a literal redex
- **Form:** the literal redex as today, now also matched through `t-ann` on the block
  and between its two lambdas. Every other occurrence of a key `k` (`seal`, `seal-arr`,
  `seal-bytes`, `seal-harr`) becomes `(t-global "#(k)")`, with the occurrence's
  arguments unchanged. `#(k)` is a global typed at the extern's fixed type (read from
  the `Sig`'s prims). Its body is one lambda per binder around that key's redex output
  with the block as a variable. For `#(seal)` that is
  `(lam (A e k) (k Unit (unit)))`. For `#(seal-arr)` it is
  `(lam (A n e k) ("seal-arr exit" (k Unit (unit))))`, and `seal-bytes` and `seal-harr`
  follow with three binders. A wrapper that no rewritten body references is dropped.
- **Costs:** a variable block costs one call into `#(seal)` and one dispatch. A global
  block becomes a closure value, a nullary site under `E387`. The one application
  outside the kernel's typing sits in `#(seal)`'s body. Nothing re-judges that body:
  `seal-erase` makes it after `E323`'s re-check has run (`E323` SPEC `:299-303`), and
  `ck-fn` is outside the compiler (`lib/lowering/compile-back.chiral:239-245`) and
  judges TAL, where `E325` has made the region the constant 0. Even were it re-checked
  by `E323`'s rule, its lambda depth equals its Pi count and it holds no lambda-headed
  application, so it would not be in the change set.
- **Forbids:** nothing a program can write. It does not lower a non-seal primitive used
  as a value (`p1`, `p2`), which is `LE90`'s.

## 5. The call

**Shape W.**

### Why a non-redex `seal` has a meaning below the check

Requirement 8 keeps a refusal only for a form with no meaning below the check.
A non-redex `seal` has one, and the redex rule is an instance of it:

1. **The region is erased.** `s` is bound at `q0` and kinded `Region`, which the kernel
   admits at `q0` alone (`kernel.chiral:384-387`). No value of it exists at run time.
2. **The seal does nothing at run time beyond running its block.** It frees nothing
   (`memory-discipline-M9.md:274-281`), and an exit arm retypes its result word with
   no copy (`seal-erase.chiral:85-91`).
3. **So `seal A ρ k` means `k` applied once, at an erased region and `(unit)`.** The
   redex rule is that application beta-reduced at a literal `k`
   (`seal-erase.chiral:4-10`). Running an arm means the same application, then the
   exit prim.
4. **The discipline is discharged by the block's type, wherever the block is written.**
   `A` and `e` are bound outside `s`, and `s` is bound in the block's own Pi. The kernel
   judges the block against that rank-2 type at whatever position it is written:
   `v_variable_block`'s literal is checked against `run`'s domain, and `g1`'s `blk`
   against its own declaration. `M9`'s soundness argument (`:211-224`) reads the type
   and S2's scoping alone, and the pass checks nothing (`:94-96`). No obligation is
   carried by the literal being at the call.
5. **`M9`'s three obligations hold for a block that is not a literal.** Float-out is
   guarded on the instruction (`:283-296`), and a closure body exposes less than a
   placed one. Re-entry is closed by the type (`:298-309`). The O(1) freeze stays the
   seal's last act, because `#(seal-arr)`, `#(seal-bytes)` and `#(seal-harr)` wrap the
   block's result in the same exit prim, and the block's result names `s` only inside
   its own Pi (`:311-321`). The block's quantity of 1 (`M9` §5 question 6) holds, since
   `#(k)` applies `k` once and binds it at the extern's quantity.
6. **`M9`'s FLAG 2, the seal's own arrow reaching a family, is gone.** It is dissolved
   under `E256` (`memory-discipline-M9.md:238-247`), which has one closure sum with no
   row in its key.
7. **`M9`'s F2, the `Unit` read, holds.** `#(k)` builds `(unit)` from the same `Unit`
   that `jg-seal-unit` fixes, as `sle-here` does (`seal-erase.chiral:36-37`).

`E258` filed the refusal as a recorded limit pending D4 (`M9.md:170`, `:200`; SPEC
`:34`). `E325` is D4's repair. This row is the repair the design named.

| # | Question | Disposition | Rationale |
|---|---|---|---|
| 1 | Does a non-redex `seal` have a meaning below the check? | RESOLVED: yes, application at an erased region and `(unit)` | the argument above; `M9.md:170`, `:200`; SPEC `:34` |
| 2 | Shape | RESOLVED: W | I needs W's wrapper for the unsaturated case and adds a second rule to save one call; I and X put `(k Unit (unit))`, a term the kernel refuses (`M9.md:86`), in user defs, where W keeps it in four compiler-made bodies; D was rejected in `M9` (`:178-183`); R's premise is false |
| 3 | A literal block under `the` | RESOLVED: placed, R1 through `t-ann` | an annotation is checked and has no run-time meaning; placing keeps `E258`'s "no closure-sum member for a literal block" property |
| 4 | The wrapper's name | RESOLVED: `#(seal)`, `#(seal-arr)`, `#(seal-bytes)`, `#(seal-harr)` | the `#(…)` spelling `LE82` reserves for compiler-made globals (`#(lift:<i>:<g>)` at `lowering-and-emit-LE82.md:227`, `#(lam:<n>:<owner>)` in its packet); no source name can spell it |
| 5 | Where the redex matcher looks | RESOLVED: the walk renames `t-prim k` to `t-global "#(k)"` at the `t-prim` arm, and `sle-redex` matches the wrapper names | the walk works children first (`seal-erase.chiral:123-139`), so the head is renamed before the spine is matched; one walk does both |
| 6 | Unreferenced wrappers | RESOLVED: dropped by `sp-refd` over the rewritten bodies | `E387`'s drop (`lowering-and-emit-LE82.md:438-442`, `specialize-singleton.chiral:211-226`); a program with only literal seals emits the same bytes |
| 7 | Over-application, `((seal A ρ k) x)` | RESOLVED: the three-argument node is rewritten first, then the surplus is `E390`'s split | children first, as in row 5 |
| 8 | A non-seal primitive used as a value (`p1`, `p2`) | not this row; `LE90` | its wrapper calls a real routine, so crossing and port attribution are its own obligations |
| 9 | `E323`'s re-check over a placed literal block that names `s` | closed by `E323`'s revisit, `records/lowering-and-emit.md` LE-36 | the re-check now runs before `seal-erase` (`E323` SPEC `:299-303`), so it reads no placed block, the ones the `t-ann` look-through now places included |

**No author question.** Every row above derives from `E258`'s own design, `E323`'s
SPEC, or `LE82`'s precedent.

### The order

The build lands after `E325` (the blank inside `#(seal)`'s body), `E387` (`v1`'s
literal block, and the nullary site for `n1`'s `(#(seal) I64 (row))` and `g1`'s `blk`)
and `E389` (`run`'s `Region` domain). The gate's row E reads `E323` built, and row O
reads `E390` built. Each of those two rows is pinned at the refusal it meets if the
build lands first. In `lib/` the build edits `seal-erase.chiral` and the comment at
`lib/memory/seal.chiral:9-10`, and it promotes a compiler on the tree those three
builds promoted. `E323`'s seat is no dependency: `seal-erase` runs on the re-checked
`Sig` whether or not `E323` has landed (`compile-front.chiral:529`, E323 SPEC
`:299-303`).

### Position sweep

This row designs no new primitive. The one attack class at the seal is the retype
(`docs/banks/attack-position.md:75`). It keeps one route, the exit prim, now reached
from three wrappers as well as the placed body, and the type of the block's result is
unchanged. Inside a wrapper the exit is invisible to a run and to `ck-fn`: it erases to
`nb-id`, and the block's answer arrives through a dispatcher, whose return is the word
(`lib/lowering/upper/closconv.chiral:339-343`), which meets every seat
(`prog/gate-region-buffer.chiral:450-453`, where `E259`'s MB13 reddens no run row). So
the gate reads the exit from the lowering (row W1, mutant MS8).

### What `E258`'s gate rows become

- **V** (`prog/gate-seal.chiral:173`, today `lambda stays upper`; `E387` re-pins it to
  the `run`/`seal` refusal, `docs/elements/ledger.md:640`) becomes a control: kind 0,
  `exit 7`.
- **N** (`:174`, `prim stays upper`) becomes a control: kind 0, `exit 7`.
- The row *"no closure-sum member for a literal block"* stays as it is.
- `E258` SPEC §4 rows V and N (`E258-sandboxed-seal-SPEC.md:289-290`), its §1 sentence
  (`:22-24`), its catalog cell (*"a block in a variable refused at lowering"*,
  `docs/elements/catalog.md:689`) and its ledger check text (*"a variable block, an
  unsaturated `seal`"* among the refused rows, `docs/elements/ledger.md:511`) are
  amended by this element's build. These are consequences, not rows `E258` keeps.
  `lib/memory/seal.chiral:9-10` and `seal-erase.chiral:17-19` are rewritten in the
  same commit.

### What requirement 8 and `E367` get

No standing refusal comes from this row. C10's ledger-1 entries clear: `compile-main`
in `n_unsaturated` and `run` in `v_variable_block`. `lower.chiral:303` stays a live skip
site, because `p1` and `p2` reach it, until `LE90` lands.
`erase.chiral:282` stays for C8 (`LE84`). `LE88`'s refusal clause receives nothing from
`LE86`.

## 6. The mint packet

- **One element.** The rename, the wrapper bodies and the redex matcher constrain each
  other: the matcher reads the renamed head, and the drop reads what the rename left.
- **Band:** `UNASSIGNED`. This arc reserves no block, so the mint takes the next number
  free tree-wide (`docs/decisions/decision-lane-split.md:48`, `:60`).
- **`docs/elements/catalog.md` row:**

  `| E<NN> | **Every seal lowers**: seal-erase places a literal two-binder block as before, now also through the, and renames every other occurrence of seal, seal-arr, seal-bytes and seal-harr to a compiler-made global #(seal), #(seal-arr), #(seal-bytes), #(seal-harr) typed at the extern's fixed type, whose body applies the block once to Unit and (unit) and wraps an arm's exit prim; a block in a variable, a global block, an unsaturated seal and an eta-reduced def of seal lower through the closure sum; unreferenced wrappers dropped, so a program with only literal blocks emits the same bytes; the one application outside kernel typing sits in a body nothing re-judges | law | GHC's runRW#: CorePrep beta-reduces a lambda argument, applies any other to realWorld#, and a NOINLINE definition serves the curried case (GHCCOREPREP:1101-1113, :1310-1311, FD-143) | shape | requirement 8 under the 2026-11-22 direction: cause C10 of the lowering inventory (records/lowering-and-emit.md LE-33), E258's recorded limit (memory-discipline-M9.md:170, :200); designed by lowering-and-emit/LE86 | SH |`

- **`docs/elements/ledger.md` row:**

  `| E<NN> | seal | design | Every seal lowers: lib/lowering/upper/seal-erase.chiral renames t-prim seal, seal-arr, seal-bytes and seal-harr to t-global #(k) at the walk's t-prim arm, sle-redex matches the wrapper names and looks through t-ann on the block and between its lambdas, seal-erase appends one wrapper per key declared in the Sig's prims (type from the prim, body one lambda per binder around (k Unit (unit)) with the arm's exit prim) and drops each one sp-refd finds unreferenced. Check: Phase 60's judge with rows V and N re-pinned to exit 7; new rows G (a global block, exit 7), A (a literal under the, exit 7, and no closure-sum member, read from the lowering), L (a let-bound literal block, exit 7), E (a def that is seal eta-reduced, exit 7 once E323 is built), O (a variable block returning an arrow, applied at one more argument, exit 7 once E390 is built), W1 (seal-arr over a block in a variable, reading back the slot written, exit 7, and #(seal-arr)'s lowered body calling nb-id once, read from the lowering), W2 (seal-bytes unsaturated and let-bound, the Bytes length), T (one def sealing two variable blocks of equal length that write 3 and 4, exit 7), B (k0 and every Phase 60 root holding only literal blocks byte-identical to the base image); mutants MS6 no wrapper appended (V, N, G, L, E, O, W1, W2, T refuse), MS7 the t-ann look-through removed (A's no-closure row red), MS8 the exit prim dropped from #(seal-arr) (W1's lowering read red; its run stays 7, since the exit erases to nb-id and the dispatcher answers the word, as E259's MB13 reddens no run row), MS9 unreferenced wrappers kept (B red); the BUILD RULE at C1 == C2. Blocking condition: E325, E387 and E389 built | lowering-and-emit/LE86, E258, E259, E325, E387, E389 | SH |`

- **Size:** about 45 lines changed in `lib/lowering/upper/seal-erase.chiral`: the
  rename at the `t-prim` arm about 6, the matcher reading the wrapper names about 6,
  the `t-ann` look-through about 6, four wrapper bodies and their append from the
  `Sig`'s prims about 22, the `sp-refd` drop about 5, and the header rewritten. The
  estimate rests on the walk's present arms (`:104-121`, `:132-151`, `:174-175`). Gate
  about 140 lines: about 60 in `prog/gate-seal.chiral` (9 rows, 4 mutant pins), about
  30 in `tools/test/seal.sh` (four mutants), and nine fixtures of 4 to 8 lines.
- **Related:** [[arcs/parts/memory-discipline-M9]], [[arcs/parts/lowering-and-emit-LE60]],
  [[arcs/parts/lowering-and-emit-LE82]], [[arcs/parts/lowering-and-emit-LE85]],
  [[arcs/parts/lowering-and-emit-LE57]], `E258`, `E259`, `E256`, `E323`, `E325`, `E367`,
  `E387`, `E389`, `E390`, FD-143.

## Residue for the orchestrating session

1. **A primitive used as a value lowers: `LE90`.** `p1` (`(ap +)`) and `p2`
   (`(let (f +) (f 3 4))`) are refused at `lower.chiral:303`, `prim stays upper`. The
   census shows no record because nothing in the tree writes the form. Shape W's wrapper
   scheme extends to it, with `#(p)` = one lambda per binder around the saturated call.
   Its own obligations are crossing and port attribution, since the call would move into
   a compiler-made global. Until it lands, `:303` is a live skip site and not a fault.
   The session opened `LE90` from this item (`docs/arcs/lowering-and-emit-arc.md:731`).
2. **`E323`'s re-check over a placed block: closed.** The re-check read
   `seal-erase`'s output, where a changed def holding a placed block that names `s` is
   refused (`memory-discipline-M9.md:83`, `:86`). `E323`'s revisit moved the pass and its
   re-check before `seal-erase` (`records/lowering-and-emit.md` LE-36, `E323` SPEC
   `:299-303`).
3. **`LE87`'s table** files `:303` as *"debt C10, `LE86`"*
   (`docs/arcs/parts/lowering-and-emit-LE87.md:110`). After this row, `:303` is owed to
   `LE90`.
4. The roster row reads `designed` (`docs/arcs/lowering-and-emit-arc.md:727`).
5. Research owed, non-blocking: GHC's primop wrappers, for `LE90`.
