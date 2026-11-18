---
row: lowering-and-emit/LE50
arc: lowering-and-emit
title: `specialize-singletons` keeps every body the kernel accepted acceptable
kind: law
origin: new
req: 8
status: blocked
updated: 2026-11-18
---

# lowering-and-emit/LE50: `specialize-singletons` keeps every body the kernel accepted acceptable

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

## 1. The obligation

- **The row:** every global body the raw load accepts is still accepted by the
  loader's own check after `specialize-singletons` rewrites the `Sig`, and a
  suite phase re-runs that check after the pass, with a mutant that reddens it.
- **Serves:** requirement 8 of [[arcs/lowering-and-emit-arc]], "Every def that
  loads lowers, or the refusal names why." A body the pass makes ill-typed
  still lowers today with no refusal, so the def that lowers is one the kernel
  no longer accepts and nothing says so.
- **Goal:** [[goals/enforcement]], condition 2, the goal requirement 8 serves
  (`records/author-calls.md:708`).
- **Blocks:** `enforcement/N84` (`docs/arcs/enforcement-arc.md:1691`), whose
  blocking condition names this row: the self-compile fails the re-check while
  PRB-215 stands. That row belongs to the enforcement lane and this design
  edits nothing of it.

## 2. What the tree holds

Measured 2026-11-18 at HEAD `b894f292`. Probes under the session scratchpad
`le50/`: `p1.prog` (the four re-checks below), `libA/` and `libB/` (shapes A
and B as scratch library copies), each compile and run through
`tools/contain/contain.sh -m 1024 -t 900`.

- **Bank:** no bank names `specialize-singletons` as a shard. [[banks/erasure]]
  places the q0 drop at the peel and the closure pass; [[banks/verification]]
  cites the pass once, for its count-1 gate (`docs/banks/verification.md:447`).
  The concept here is narrower than either bank: one front translation that
  retypes a binder's quantity, and the kernel's re-check of the result. No new
  bank is warranted for one pass; the shard census below is the measurement.

| what exists | where | rung | reached by |
|---|---|---|---|
| the pass, the one monomorphizer in the tree, a port of `specialize.py` with no element of its own | `lib/lowering/upper/specialize-singleton.chiral:229`; `docs/arcs/emitted-speed-arc.md:134` | IMPLEMENTED | `front-load`, `lib/lowering/compile-front.chiral:518`, every compile |
| the projector recognizer: a body `(t-lam (t-case (t-var 0) [one arm (t-var k)]))`, so a projector's body scrutinizes its own dict binder by construction | `specialize-singleton.chiral:98-115` | IMPLEMENTED | `find-projs`, `:197` |
| the prune list: the singleton global plus every projector of its dict | `process-mk`, `:202` | IMPLEMENTED | `sp-finish`, `:230-232` |
| the prune keeps a name any surviving body still references, so a projector named bare survives | `prune-live`, `:227`, and its comment at `:207-210` | IMPLEMENTED | `sp-finish`, `:232` |
| the retype: `q0-dom` sets every Pi binder whose domain is a specialized dict type to `q0`, applied by `sp-one` to **every** global, survivors of the prune list included | `dom-q0` `:148-153`, `q0-dom` `:154-158`, `sp-one` `:206` | IMPLEMENTED | `sp-rw-only`, `:205` |
| the rewrite: `(t-app (t-global proj) m)` becomes the field's target, head first; a projector named as a value is left as it is | `sp-rw`, `:124-141` | IMPLEMENTED | `sp-one`, `:206` |
| the two Mach projectors the compiler names bare: `alloc-growing`'s first two fields are `mach-galo` and `mach-gbnw`, unapplied | `lib/memory/alloc-growing.chiral:18-24`; projectors at `lib/lowering/mach/mach.chiral:141-144` | IMPLEMENTED | `alloc-growing` passed whole at `lib/lowering/x64/emit.chiral:9-15` |
| the `Alloc` field types the two projectors fill, `Mach` at quantity many | `lib/memory/alloc.chiral:18-24` | IMPLEMENTED | the kernel's check of `alloc-growing` |
| the binder audit: a lambda's binder used more than its declared quantity refuses as `r-usage`, printed "linear binder usage mismatch" whatever the quantity | `lib/typing/kernel.chiral:681-685`; `lib/typing/diag.chiral:371`; `qfits` `lib/typing/qtt.chiral:40-44` | ENFORCED at load | `check` |
| Pi conversion compares quantities | `conv-struct`, `lib/typing/kernel.chiral:787-789` (`qeq q q2` at `:789`) | ENFORCED at load | `conv` |
| the re-check after the pass: none in the tree. X12's mode 7 ran it once by hand | `docs/arcs/parts/emitted-speed-X12.md:189-203`; PRB-215 at `records/lenses/problems.md:2853` | absent | nothing |

**The three refusals, dug.** `p1.prog` prints each global's Pi quantities
before and after the pass and every refusal with its reason, over
`prog/compiler.prog`:

| def | raw Pi quantities | after the pass | refusal | root cause |
|---|---|---|---|---|
| `mach-galo` | `w w w w` | `0 w w w` | linear binder usage mismatch | retyped. A projector survives the prune through `alloc-growing`'s bare reference, and `sp-one` sets its `Mach` binder to `q0` while its body still scrutinizes that binder once (`mach.chiral:141-142`). One use against a declared 0. |
| `mach-gbnw` | `w w w` | `0 w w` | linear binder usage mismatch | the same, `mach.chiral:143-144` |
| `alloc-growing` | none (type `Alloc`) | none | type mismatch | a consequence of the two above. Its body stores `mach-galo` and `mach-gbnw` in fields typed `(-> Mach ...)` at `Mach` many (`alloc.chiral:20-21`); their retyped `(0 Mach) -> ...` no longer converts, since `conv-struct` compares quantities |

None of the three is a double use. Each linear refusal is one use against a
binder the rewrite retyped to `q0`; the pass changed the quantity in the type
and kept the body that uses the binder. The prune survivors over the compiler
are `alloc-growing`, `x64`, `mach-gbnw` and `mach-galo`, and only the two
projectors carry a Pi binder `q0-dom` touches. `mach-alo`, every other Mach
projector, is pruned (`p1` reads it `absent` after the pass).

Over three roots, with the miniature beside them:

| root | raw | after the pass | shape A | shape B |
|---|---|---|---|---|
| `prog/compiler.prog` | 1,945 ok, 0 bad | 1,912 ok, 3 bad | 1,915 ok, 0 bad | 1,913 ok, 0 bad |
| `prog/test-runner.prog` | 2,062 ok, 0 bad | 2,029 ok, 3 bad (the same three) | 2,032 ok, 0 bad | 2,030 ok, 0 bad |
| `prog/scriba/scriba-runview-test.prog` | 506 ok, 0 bad | 506 ok, 0 bad | 506 | 506 |
| scratch `fx.prog`, 12 lines: a projector `ops-f` of a singleton `Ops` stored bare in a second singleton `the-pol` | 19 ok, 0 bad | 16 ok, 2 bad: `ops-f` linear binder usage mismatch, `the-pol` type mismatch | 18 ok, 0 bad | 17 ok, 0 bad |

The miniature reproduces both reasons with nothing of the compiler in it, and
compiles and exits 42 under the promoted binary and under shape A's.

**Outside this row.** P4's fourth line, 27 refusals after `closconv-sig-x`
(`emitted-speed-X12.md:198`), is the closure pass writing bodies the kernel
cannot type by construction, which X12 records at `:200-204` with the TAL
checker as the judge below the peel. The three above are the only refusals
`specialize-singletons` itself introduces. The dead projectors still reach
`front-round`'s `NDef` list (`p1`: `mach-galo`, `mach-gbnw`, `alloc-growing`
all present); emitting what the entry cannot reach is `lowering-and-emit/LE30`'s.
`lowering-and-emit/LE42` works the projector match at `:99-110` for constructor
resolution by type and leaves the retype alone.

**Prior art.** `records/findings.md` `FD-200` (`:5925`): Linear Core re-types
every intermediate program of every GHC pass for linearity, from scratch, and
GHC's own lint drops linearity after desugaring because passes do not keep it
(GHCLINT:3077, quoted at `emitted-speed-X12.md:221-222`). The defect here is
that class in one pass: a translation that changes a binder's quantity in a
type without the body's usage behind it. The gate shape is the same
precedent, a type re-check after the pass. No new pin is owed; `FD-200`'s
sources stand pinned.

## 3. The delta

1. `sp-one` retypes a projector that survives the prune. The projector
   recognizer guarantees the body uses the binder, so `q0` on a projector is
   false by the pass's own rule, and the holder of that projector then
   mismatches its field type.
2. Nothing re-runs the loader's check after the pass. The three refusals
   were found only when X12 ran mode 7 by hand, and a fourth would land the
   same way.

The position sweep does not apply: the row repairs a translation pass and
designs no primitive that builds, formats, parses, frees, indexes or crosses.

**Verdict:** a real delta, two parts, one pass edit and one gate.

## 4. The shapes

### Shape A: the retype skips the prune list

- **Form:** `sp-one` takes the prune list the pass already builds
  (`SpAccR`'s `prune`) and leaves a listed name's type as it was. The list is
  the singleton globals and their projectors; a singleton's type is its data
  type, which `q0-dom` already leaves alone (`alloc-growing` reads no Pi
  binder before or after), so the guard acts on projectors alone. Measured as
  `libA/`: 5 changed lines in `specialize-singleton.chiral`, the two declares,
  `sp-rw-only`, `sp-one` and the call in `sp-finish`.
- **Costs:** one `mem-str` per global over the prune list, whose length is
  the specialized dicts' projectors plus their singletons. **Moves no emitted byte of the compiler's own lowering:** the
  compiler built over `libA/` by the promoted binary (C1) is byte-identical to
  the one it then builds of itself (C2), so the old pass and the new pass emit
  the same code over that blob. C1 against the committed binary differs by 56
  added instruction lines in one span with every address masked, consistent
  with the guard's own new code, and every other instruction is identical.
- **Forbids:** a `q0` on any projector. A surviving projector keeps its dict
  binder at its declared quantity, which is what its body uses.
- **Leaves:** a non-projector global whose rewritten body still uses its dict
  binder relevantly would still be retyped. None exists today (0 refusals on
  three roots under A), and the gate below refuses the first one.
  ⚑ *The design audit of 2026-11-18 measured one outside the gate's inputs:
  a non-projector that cases directly on the dict compiles with exit 0 and
  segfaults under Shape A, and no gate row reads it. §7, FLAG 1.*

### Shape B: a projector named as a value is rewritten too

- **Form:** `sp-rw` rewrites a bare `(t-global proj)` in value position to
  `(t-lam (t-global target))`, a lambda that ignores its dict argument, and
  keeps the head path as it is. The projectors lose their last reference and
  `prune-live` deletes them. Measured as `libB/`: two arms added to `sp-rw`.
- **Costs:** moves emitted code. `libB/`'s C1 against its C2 differs by 1,054
  normalized instruction lines, and the fixpoint lands at generation three
  (C2 == C3). It adds a term shape, an eta lambda, inside bodies that the
  closure pass then converts, and a bare projector in any position, a type
  included, is now rewritten.
- **Forbids:** a surviving projector at all. Dead code shrinks by two
  functions, which is `LE30`'s territory taken from the side.

### Shape C: the retype follows the rewritten body's usage

- **Form:** `q0-dom` sets a binder to `q0` only where the rewritten body uses
  it at quantity 0, counting a use passed to a callee's retyped `q0` binder as
  0. The rule is exact for every global, projectors and drivers alike.
- **Costs:** the pass computes usage with callee quantities, a second copy of
  the kernel's usage rule inside a translation, iterated to a fixpoint since
  drivers pass the dict to each other. A wrong count leaves a driver's dict at
  many, which the header at `specialize-singleton.chiral:6-9` says blocks the
  lowerer. The kernel re-check would then judge a pass that reimplements the
  kernel, the self-check `docs/arcs/enforcement-arc.md:496` quotes the author
  against.
- **Forbids:** every unearned `q0`, the projectors' included.

## 5. The call

- **Chosen:** Shape A, because the pass's own recognizer settles the case it
  covers: `proj-idx` (`:98-115`) admits only a body that scrutinizes binder 0,
  so every name in the prune list either has no Pi binder or uses its dict
  binder, and `q0` is wrong for each. It moves no byte the compiler emits for
  itself, measured. B deletes the survivors instead, which reaches into
  reachability (`LE30`) and moves 1,054 instruction lines for two dead
  functions. C covers globals no measurement shows failing, at the price of a
  second usage rule; the gate below catches that class when it first appears,
  and the per-pass grade re-check that would generalise it is
  `enforcement/N84`'s.

**The gate.** A suite phase with a native judge, on the shape every judge in
`prog/gate-*.chiral` takes through `tools/test/judge.sh`'s `judge_build`:

| row | input | holds when |
|---|---|---|
| R1 | the compiler's blob, raw load | the kernel's `check` accepts every global body, and the count is above zero (the control: the check is live and the input loads) |
| R2 | the compiler's blob after `specialize-singletons` | `check` accepts every global body |
| R3 | the fixture, raw load | every body accepted |
| R4 | the fixture after the pass | `ops-f` survives the prune, its first Pi binder still `w`, and every body accepted (the witness: the survivor path is exercised whatever the compiler's own sources later do) |
| R5 | the fixture compiled by the promoted binary | it exits 42 (a control: it exits 42 under today's binary as well, and no mutant reddens it) |

| mutant | edit, in a scratch `lib/` | reddens |
|---|---|---|
| M1 | `sp-one` retypes every global again, the line at HEAD | R2 (`mach-galo`, `mach-gbnw` linear binder usage; `alloc-growing` type mismatch) and R4 (`ops-f`, `the-pol`), each measured by `p1` as the shipping column above |
| M2 | the guard reads the dict names in place of the prune list | R2 and R4, the same refusals, since no projector is a dict name. No global is named for a data type, so the guard never fires and M2 is M1 reached by another edit |

The judge links the pass in-process, as `p1` does, so a mutant rebuilds the
judge over its scratch `lib/` and no compiler. Measured for `p1`: 263 MB peak
to build, 465 MB to run over the compiler's blob, 483 MB over
`prog/test-runner.prog`; wall time unmeasured.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Real double use, or a binder retyped without its usage, for each of the three | RESOLVED | measured in §2: `mach-galo` and `mach-gbnw` retyped to `q0` with one use left; `alloc-growing` the field type mismatch that follows. No double use |
| 2 | Guard on the prune list or on the projector names alone | RESOLVED | the same set of Pi-typed names: a singleton's type is its data type and `q0-dom` is the identity on it (`:154-158`; `alloc-growing` reads no Pi binder in `p1`) |
| 3 | Re-check on every compile, inside the compiler, after every pass | DEFERRED(`enforcement/N84`) | that row re-derives grades after every pass on every compile and names this row as its blocker (`docs/arcs/enforcement-arc.md:1691`). This row's gate is one suite phase over one pass. ⚑ *Audit 2026-11-18: `N84`'s checker runs over every TFn at pool build and every TFn a pass rewrote, below the peel; a check of the `Sig` after `specialize-singletons` on every compile is in its text nowhere. §7, FLAG 1* |
| 4 | The dead survivors `mach-galo`, `mach-gbnw` still lowered and emitted | DEFERRED(`lowering-and-emit/LE30`) | the reachability prune before lowering |
| 5 | The closure pass's 24 further refusals after `closconv-sig-x` | DEFERRED(`emitted-speed/X12`) | recorded by X12 at `emitted-speed-X12.md:198-204` as by construction, with the TAL checker the judge below the peel |
| 6 | The phase number and the fixture's tracked name | RESOLVED | assigned at implement as every phase is: the next free number in `tools/test/run-tests.sh` and a `tools/test/samples/le50_*` fixture |

No NEEDS-AUTHOR.

## 6. The mint packet

- **Elements:** one. The pass edit and its gate constrain each other: M1 is
  the edit reverted, and R4 reads the quantity the edit preserves.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/lowering-and-emit-arc.md`, reserved element block: none).
- **Catalog row:**
  `| E<NN> | **A projector the singleton pass keeps keeps its dict binder's quantity**: specialize-singletons' sp-one leaves every name on the prune list (the singleton globals and their projectors) at its own type, so q0-dom retypes only the drivers whose dict use the rewrite removed; a suite phase re-runs the kernel's check over every global after the pass, on the compiler's blob and a bare-projector fixture | law | per-pass type re-check (GHC -dcore-lint; Linear Core re-typing every pass for linearity, FD-200) | PAPER | PRB-215: after the pass the kernel refuses mach-galo and mach-gbnw on linear binder usage, each a projector retyped to q0 that still scrutinizes its binder once, and alloc-growing on the field type mismatch that follows; the raw load accepts all 1,945; blocks enforcement/N84 | SH |`
- **Ledger row:**
  `| E<NN> | lowering | design | A projector the singleton pass keeps keeps its dict binder's quantity: sp-one skips the prune list in q0-dom. Check: a native gate, R1 raw compiler blob all accepted, R2 the blob after specialize-singletons all accepted, R3 and R4 a bare-projector fixture before and after with the survivor's binder at w, R5 the fixture exits 42; M1 (retype every global) and M2 (guard on the dict names) redden R2 and R4 | lowering-and-emit/LE50 | SH |`
- **Size:** four files written and one edited. `lib/lowering/upper/specialize-singleton.chiral`,
  5 changed lines, measured as `libA/`'s diff. A judge
  `prog/gate-<name>.chiral`, about 200 lines on the basis of the smallest
  judges in the tree (`gate-zero-contract` 206, `gate-linear-record` 253),
  with `p1.prog`'s 122 lines holding the re-check and the survivor read. A
  front end under `tools/test/`, about 100 lines on the basis of
  `duplicate-label.sh` 109 and `dep-seat.sh` 107. The fixture, 12 lines. One
  `run_phase` line in `tools/test/run-tests.sh`. The pass edit moves no byte
  of the compiler's own lowering (§4 Shape A), so a promotion rebuilds
  `bin/chirality-bin` for the pass's own new code and the fixpoint holds at
  generation one.
- **Related:** PRB-215 (`records/lenses/problems.md:2853`),
  [[arcs/parts/emitted-speed-X12]] P4, `enforcement/N84`,
  `lowering-and-emit/LE30`, `lowering-and-emit/LE42`, `FD-200`.

## 7. Design audit, 2026-11-18

`pipeline-audit` at DESIGN level, at `c83d2b01`. **Verdict: BLOCKED.** Nothing
is minted and the roster row stays `designed`. `git diff b894f292 HEAD -- lib
prog/compiler.prog bin` is empty, so every `lib/` line §2 read holds on the
binary §2 probed, and `bin/chirality-bin` is byte-identical to §2's `base.c1`.

**What holds.** Every `specialize-singleton.chiral` span says what §2 says:
the pass at `:229`, `proj-idx` `:98-115`, `find-projs` `:197`, `process-mk`
`:202`, `sp-rw-only` `:205`, `sp-one` `:206`, the comment `:207-210`,
`prune-live` `:227`, `sp-finish` `:230-232`, `dom-q0` `:148-153`, `q0-dom`
`:154-158`, `sp-rw` `:124-141`, the header `:6-9`. So do `front-load`'s call at
`compile-front.chiral:518`, `alloc-growing.chiral:18-24`, `mach.chiral:141-144`,
`emit.chiral:9-15`, `alloc.chiral:18-24` and `:20-21`, `strip-binder` at
`kernel.chiral:681-685`, `diag.chiral:371`, `qfits` at `qtt.chiral:40-44`,
`emitted-speed-arc.md:134`, `emitted-speed-X12.md:189-204` and `:221-222`,
PRB-215 at `problems.md:2853`, `verification.md:447`, requirement 8's grant at
`author-calls.md:708`, `N84`'s blocking condition at `enforcement-arc.md:1691`,
the author's line at `:496`, and `FD-200` at `findings.md:5925`. Not phantom:
no phase, probe or gate in `prog/` or `tools/` runs the kernel's `check` over
the `Sig` the pass returns; of the six roots in `prog/` that name the pass,
`e186` and `e256` compose it with `closconv-sig`, `e258` reaches it through
`front-load`, and none re-checks. The deferrals name roster rows, which the
deferral rule admits (`docs/definitions/working-discipline.md:81-84`). The row
designs no primitive in a position the attack-position bank lists, so check 6
does not apply.

**The key measurement, re-run.** `p1.prog` rebuilt from §2's scratch directory
(`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/le50/`)
to an ELF byte-identical to §2's, then run, each step one at a time under
`tools/contain/contain.sh -m 1024 -t 900`:

| run | result | peak |
|---|---|---|
| `p1` over `prog/compiler.prog` | raw 1,945 ok; shipping 1,912 ok, 3 bad (`alloc-growing` type mismatch, `mach-gbnw` and `mach-galo` linear binder usage mismatch); shape A 1,915, 0 bad; shape B 1,913, 0 bad; Pi quantities `wwww` to `0www` and `www` to `0ww`; survivors `alloc-growing x64 mach-gbnw mach-galo` | 462 MB |
| `p1` over `prog/test-runner.prog` | 2,062; 2,029 and the same three; 2,032 and 0; 2,030 and 0 | 482 MB |
| `p1` over `fx.prog` | 19; 16 with `ops-f` and `the-pol`; 18 and 0; 17 and 0 | 8 MB |
| `cc.sh` over `libA/` | C1 == C2, and C1 identical to §2's `A.c1` | 647 MB |
| `fx.prog` by today's binary and by `A.c1` | exit 42 both | 17 MB |

So §2's three refusals reproduce, and their root is fully explained for those
three: `q0-dom` retypes a projector that survives the prune through
`alloc-growing`'s bare reference, and the holder's field no longer converts.

**The class is wider than the instance, measured.** `q0-dom` retypes every
Pi binder whose domain is a specialized dict, and the rewrite removes exactly
one kind of use, a projector applied to the dict. A global that uses the dict
any other way keeps the use and loses the quantity. Shape A guards the prune
list, which holds the projectors and the singletons, so every other such global
is still retyped. Probe `fx2.prog`, seven lines in the same directory:
`(data Ops () (ops (f (-> I64 I64)) (g (-> I64 I64))))`, one value `the-ops`,
and `(def ops-apply (-> Ops I64 I64) (lam (o x) (case o ((ops f g) (f x)))))`,
called once from `compile-main`.

| run | result |
|---|---|
| `p1` over `fx2` | raw 16 ok, 0 bad; shipping, shape A and shape B each 15 ok, 1 bad: `ops-apply` linear binder usage mismatch |
| `fx2` compiled by today's binary | compile exit 0; the program dies on SIGSEGV, exit 139 |
| `fx2` compiled by `A.c1` | compile exit 0; SIGSEGV, exit 139 |
| control `fx3.prog`: the same program over `(ops (f I64) (g I64))`, no function field, so the pass does not touch it | compile exit 0; exit 42 |

The raw load accepts `fx2`, so §1's obligation covers it, and Shape A does not
meet §1 for it. §4 A's "Leaves" said the gate refuses the first such global;
the gate reads the compiler's blob and one fixture, so a program outside them
compiles and miscompiles in silence. Requirement 8 asks that a def that loads
lowers or the refusal names why, and `fx2` gets neither. The class is the one
§2's prior-art paragraph names, a translation that changes a binder's quantity
without the body's usage behind it, and Shape A closes the projector instance
of it.

**Shape A as the projector repair.** Sound for what it covers: `proj-idx`
admits only a body that scrutinizes binder 0, a projector applied to the dict
is always rewritten, so a surviving projector is reached only bare and no
driver passes it the dict; the singletons' types carry no Pi, so the guard
acts on projectors alone (question 2). C1 == C2 re-measured. It is a stand-in
for the row's obligation unless the class above is closed beside it.

**The gate.** M1 reddens R2 and R4, measured above as the shipping column.
M2 never fires, since no global is named `Alloc`, `Mach`, `Ops` or `Pol`, so
it is M1 by another edit and adds no falsifier. R5 exits 42 under today's
binary, so it is a control no mutant reaches. No row reads a non-projector
use of the dict, and under Shape A such a row would be red.

**FIXes, in place.**
- Pi conversion's quantity compare sits at `kernel.chiral:789`; §2 read `:787-788`.
- `p1.prog` is 122 lines; §6 read 130.
- §4 A's "Leaves" carries a dated correction pointing here.
- The gate's R5 row now says it is a control; the M2 row now says it never fires.
- Question 3's rationale carries a dated note: `N84`'s checker runs over TFns
  at pool build and after each TFn pass, below the peel, and its text carries no
  check of the `Sig` after `specialize-singletons` on every compile.
- Frontmatter `status: draft` to `blocked`.

**FLAGs.**

FLAG 1, for the session with an author-tier half, blocking. **Shape A leaves
the retype-without-usage class open for every program outside the gate.**
`fx2` above loads, compiles with exit 0 and segfaults under the shipping pass
and under Shape A alike, and the per-compile check that would name it has no
owner (question 3's note). §4 lists no shape that closes the class without a
second usage rule. Candidates the redesign weighs: (a) Shape A plus a refusal
inside the pass, the kernel's own `check` run over each global whose type the
pass changed and the compile refused naming that def, which is requirement 8's
"the refusal names why" with no second copy of the usage rule; (b) the rewrite
extended to remove a direct case on a dict binder, the singleton's fields
known, with (a) for whatever use remains; (c) Shape C. *Question, verbatim:*
"Does `LE50` close the class for every program the raw load accepts, by (a), by
(b) with (a), or by Shape C, or does it stay on the projector instance with
§1 narrowed and the class opened as its own roster row?" The first three are
the session's to measure in a re-run of `element-design`; narrowing §1 below
requirement 8, which the author added (`records/author-calls.md:708`), is the
author's, and it would leave requirement 8 unmet for `fx2` with the repair
named and unbuilt.

**Owed outside this run.** `enforcement/N84` (`docs/arcs/enforcement-arc.md:1691`)
stays blocked on this row. PRB-215's evidence lacks the `fx2` measurement, and
the problems lens carries no row for the class; registering one is the
session's.

**Next step.** The session re-runs `element-design` on this row against FLAG 1,
with `fx2.prog` and `fx3.prog` as inputs, and this design is re-audited.
