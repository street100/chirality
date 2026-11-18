---
row: lowering-and-emit/LE50
arc: lowering-and-emit
title: `specialize-singletons` keeps every body the kernel accepted acceptable
kind: law
origin: new
req: 8
status: draft
updated: 2026-11-18
---

# lowering-and-emit/LE50: `specialize-singletons` keeps every body the kernel accepted acceptable

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.
>
> **Revised 2026-11-18 against §7's FLAG 1.** The first draft chose Shape A,
> the projector guard; the DESIGN audit measured `fx2`, a non-projector the
> guard leaves retyped, compiling and segfaulting (PRB-216,
> `records/lenses/problems.md:2861`). §1 to §6 now take the whole class. §7 is
> the audit of the first draft and stands as written. §8 is the re-audit of
> the revision, BLOCKED on its FLAG 1, and stands as written.
>
> **Revised again 2026-11-18 against §8's FLAG 1 and FLAG 2.** Shape D's rule
> read the dict binder's uses and never the uses of the retyped global itself,
> so a driver passed as a value or stored in a field (`fx6`, `fx8`) went from
> exit 42 to a refusal. §2 adds the escape measurements, §4 adds Shapes G and
> H, §5 takes Shape H (D's rule, a worker and wrapper split for every global
> that escapes, and the re-check) and settles FLAG 2, and §6 is re-sized.
>
> **Re-audited 2026-11-18, §9: BLOCKED.** H refuses `fx13`, a program today's
> binary compiles to exit 42 and Shape G accepts. §9 stands as written.
>
> **Revised a third time 2026-11-18 against §9's FLAG 1 and `FD-203`.** H's
> fixpoint credited a use inside an application its escape reading counted as
> an escape. §2 adds the third revision's measurements and corrects Shape G's
> reading of LLVM, §4 H makes the call one rule read by the credit, the escape
> walk and the redirect, §5 adds `fx13`, a credit-at-escape mutant, a
> split-readings mutant and a row for a global every binder of which reaches
> `q0`, and §6 is re-sized.
>
> **Re-audited 2026-11-18, §10: BLOCKED.** Two escaping globals named `drv`
> and `drv$w` both draw the worker name `drv$w$w`; the kernel re-check passes
> the duplicate and the emitter refuses `fx25`, which today's binary compiles
> to exit 42. §10 stands as written.
>
> **Revised a fourth time 2026-11-18 against §10's FLAG 1 (PRB-220).** A
> worker's name is a label the lowering invents, so it takes `E310`'s form:
> the worker of `h` is `#(w:h)`, a new kind in `lowering/label`, which no
> source name can spell and which is distinct for distinct `h`. `ww-fresh` and
> its freshness test go. `E310` joins the blocking condition (§1), §2 adds the
> fourth revision's measurements, §4 H names the worker, §5 adds `fx25`, R18
> and M14, and §6 is re-sized.

## 1. The obligation

- **The row:** for every program the raw load accepts, `specialize-singletons`
  sets a dict binder to `q0` only where the rewritten body uses that binder at
  quantity 0, keeps the declared signature wherever the retyped global is used
  other than as a call that supplies its retyped slots, credits a use at a
  retyped slot only inside such a call, and the compile itself
  re-runs the kernel's check over the `Sig` the pass returns and refuses,
  naming each def, when a body no longer checks. A suite phase convicts the
  shipping pass on `fx2` and `fx9` and carries a mutant per rule.
- **Serves:** requirement 8 of [[arcs/lowering-and-emit-arc]], "Every def that
  loads lowers, or the refusal names why"
  (`docs/arcs/lowering-and-emit-arc.md:245`). `fx2` loads, compiles with exit 0
  and dies on SIGSEGV under the shipping binary (§7), so it gets neither half.
- **Goal:** [[goals/enforcement]], condition 2, the goal requirement 8 serves
  (`records/author-calls.md:708`).
- **Blocks:** `enforcement/N84` (`docs/arcs/enforcement-arc.md:1691`), whose
  blocking condition names this row. This design cites that row and edits
  nothing of it.
- **Blocking condition:** `E310` built. The split names each worker through
  `E310`'s constructor module `lowering/label`, which its SPEC adds
  (`docs/elements/specs/E310-every-label-lowering-invents-one-SPEC.md`, §3
  step 1) and which the tree does not hold yet (§2, the fourth revision). The
  roster row at `docs/arcs/lowering-and-emit-arc.md:691` carries `E310` in its
  blocking condition; it names `checker-core/CK62` there too, which this row
  cites and does not wait on (§5).

## 2. What the tree holds

Measured 2026-11-18. First pass at HEAD `b894f292`; the revision at HEAD
`dc830258`, with `git diff --stat b894f292 HEAD -- lib prog/compiler.prog bin`
empty, so every `lib/` line below reads the same at both. Probes under the
session scratchpad `le50/`, each compile and run one at a time through
`tools/contain/contain.sh -m 1024 -t 900`: `p1.prog` (the first pass's four
re-checks), `libA/` and `libB/` (Shapes A and B), and for the revision
`libD/` (Shape D below as a scratch library), `p2.prog` (Shape D and three
mutant retypes through D's re-check), `p3k0`, `p3k5`, `p3k10` (the re-check
run 0, 5 and 10 times over the compiler's blob), `libM1/` (Shape D with the
fixpoint disabled, a mutant compiler), and fixtures `fx`, `fx2`, `fx3`,
`fx4`, `fx5`.

- **Bank:** no bank names `specialize-singletons` as a shard.
  [[banks/erasure]] places the q0 drop at the peel and the closure pass;
  [[banks/verification]] cites the pass once, for its count-1 gate
  (`docs/banks/verification.md:447`). The concept is one front translation
  that retypes a binder's quantity, and the kernel's re-check of the result.
  No new bank is warranted for one pass; the shard census below is the
  measurement.

| what exists | where | rung | reached by |
|---|---|---|---|
| the pass, the one monomorphizer in the tree, a port of `specialize.py` with no element of its own | `lib/lowering/upper/specialize-singleton.chiral:229`; `docs/arcs/emitted-speed-arc.md:134` | IMPLEMENTED | `front-load`, `lib/lowering/compile-front.chiral:518`, every compile |
| the projector recognizer: a body `(t-lam (t-case (t-var 0) [one arm (t-var k)]))`, so a projector's body scrutinizes its own dict binder by construction | `specialize-singleton.chiral:98-115` | IMPLEMENTED | `find-projs`, `:197` |
| the prune list: the singleton global plus every projector of its dict | `process-mk`, `:202` | IMPLEMENTED | `sp-finish`, `:230-232` |
| the prune keeps a name any surviving body still references, so a projector named bare survives | `prune-live`, `:227`, and its comment at `:207-210` | IMPLEMENTED | `sp-finish`, `:232` |
| the retype: `q0-dom` sets every Pi binder whose domain is a specialized dict type to `q0`, applied by `sp-one` to **every** program global whatever its body does with the binder | `dom-q0` `:148-153`, `q0-dom` `:154-158`, `sp-one` `:206` | IMPLEMENTED | `sp-rw-only`, `:205` |
| the lifted field bodies: appended after the retype, at their field's declared type | `lift-lifted` `:195`; `app-g ... lifted` `:231` | IMPLEMENTED | `sp-finish` |
| the rewrite: `(t-app (t-global proj) m)` becomes the field's target, head first; a projector named as a value is left as it is. It removes exactly one kind of dict use | `sp-rw`, `:124-141` | IMPLEMENTED | `sp-one`, `:206` |
| the two Mach projectors the compiler names bare: `alloc-growing`'s first two fields are `mach-galo` and `mach-gbnw`, unapplied | `lib/memory/alloc-growing.chiral:18-24`; projectors at `lib/lowering/mach/mach.chiral:141-144` | IMPLEMENTED | `alloc-growing` passed whole at `lib/lowering/x64/emit.chiral:9-15` |
| the binder audit: a lambda's binder used more than its declared quantity refuses as `r-usage`, printed "linear binder usage mismatch" whatever the quantity | `lib/typing/kernel.chiral:681-685`; `lib/typing/diag.chiral:371`; `qfits` `lib/typing/qtt.chiral:40-44` | ENFORCED at load | `check` |
| Pi conversion compares quantities | `conv-struct`, `qeq q q2` at `lib/typing/kernel.chiral:789` | ENFORCED at load | `conv` |
| the loader's own per-def check, the call the re-check repeats | `load-def` at `lib/module/loader.chiral:402`, `load-finish` at `:441` | ENFORCED at load | every `def` |
| the front entry's refusal channel | `fl-err` at `compile-front.chiral:510`; `front-load` `:511-518` | IMPLEMENTED | `compile-front`, `compile-all` |
| the re-check after the pass: none in the tree. X12's mode 7 ran it once by hand | `docs/arcs/parts/emitted-speed-X12.md:189-203`; PRB-215 at `records/lenses/problems.md:2853` | absent | nothing |
| the other callers of the pass, two probes in `prog/` composing it with `closconv-sig` | `prog/e186-capture-fields.prog:286`, `prog/e256-closure-dispatch.prog:76` | IMPLEMENTED | their phases |

**The first pass's three refusals.** `p1.prog` over `prog/compiler.prog`
reads `mach-galo` raw `w w w w` and `0 w w w` after the pass, `mach-gbnw` `w w
w` and `0 w w`, both refused on linear binder usage, and `alloc-growing`
refused on a type mismatch. None is a double use. Each linear refusal is one
use against a binder `q0-dom` retyped; `alloc-growing` stores the two retyped
projectors in fields typed `(-> Mach ...)` at many
(`lib/memory/alloc.chiral:20-21`), and `conv-struct` compares quantities.

**The class, measured by the audit.** `fx2`, seven lines, a global `ops-apply`
that runs `case` on the singleton `Ops` it takes: the raw load accepts 16 of
16, the shipping pass leaves 15 and refuses `ops-apply` on linear binder usage,
and the compiled program exits 139 under today's binary and under Shape A's
(§7). Control `fx3`, the same program over a record with no function field,
exits 42. The rewrite removes a projector applied to the dict and no other
use, and `q0-dom` retypes every dict binder, so any global that uses the dict
another way keeps the use and loses the quantity.

**The revision's measurements.**

- *A dict threaded at many lowers today, for this shape.* `fx4` is `fx2` with
  `Ops` built twice, so `find-singleton`'s count gate (`:92`) leaves it
  unspecialized and `ops-apply` takes the dict at its declared many. It
  compiles and exits 42 under today's binary. So a binder the retype leaves
  at its declared quantity costs `fx2` nothing it needs, and the header's
  claim that a threaded dict "blocks the lowerer" (`:6-9`) does not hold for
  a direct `case` on a function-bearing record.
- *Shape D over three roots and the fixtures* (`p2`):

| input | dict binders the rule could retype | kept at `q0` | held at declared | D's re-check | M1 (HEAD rule) | M2 (scrutinee read as erased) | M3 (unused only) |
|---|---|---|---|---|---|---|---|
| `prog/compiler.prog` | 73 | 24 | 49, every one on a projector: 39 `mach-*` and 5 `alo-*` (two binders each) | accepts all 1,915 | refuses `alloc-growing` type mismatch; `mach-gbnw`, `mach-galo` linear binder usage | the same three | accepts; keeps 0 of 73 at `q0` |
| `prog/test-runner.prog` | 73 | 24 | the same 49 | accepts all 2,032 | the same three | the same three | accepts |
| `fx` (bare projector stored in a second singleton) | 5 | 2 | `ops-f`, `pol-h` | accepts 18; `ops-f` reads `w w` | refuses `the-pol` type mismatch, `ops-f` linear binder usage | the same two | accepts; keeps 0 |
| `fx2` (direct `case` on the dict) | 1 | 0 | `ops-apply` | accepts 16; `ops-apply` reads `w w` | refuses `ops-apply` linear binder usage | the same | accepts |
| `fx5` (dict threaded through two mutually recursive drivers to a projector) | 3 | 2 | `ops-f` | accepts 17; `drv-a` and `drv-b` read `0 w` | accepts | accepts | accepts; `drv-a`, `drv-b` held at `w w` |
| `prog/scriba/scriba-runview-test.prog` | no singleton | | | | | | |

  Over the compiler the fixpoint settles on its second pass. The 24 binders
  D keeps at `q0` are the drivers' binders HEAD's rule retypes as well, and
  the 1,915 survivors match Shape A's count from the first pass. *Corrected
  in the second revision:* this table first read 76 and 27 for both roots.
  `p2.elf` had been built from a draft of `libD/` whose candidate set still
  took the three lifted `alloc-growing$k` bodies; `p5` over the final rule
  reads 73 and 24, and the 49 held binders are the same. *Corrected in the
  fourth audit (§10):* the M3 column measured a stronger edit than M3. `p2`,
  `p5` and `p6` call `z-step` with an empty global list, so every body reads
  as `(t-type 0)` and every candidate drops. M3 as named, the bodies read and
  credit given only at a declared `q0`, keeps 2 of 73 at `q0` over the
  compiler (§10's `p6m3`).
- *The emitted compiler.* `libD/` built by today's binary (C1) and by itself
  (C2), `ccT.sh`: C1 == C2, 2,097,528 bytes. So over the compiler's blob the
  revised pass emits what the shipping pass emits. A first build that let the
  rule retype the lifted field bodies as well gave C1 != C2: three lifted
  `alloc-growing$k` bodies earn `q0` on their `Mach` binder and their callers
  change. The revision keeps the rule on `sp-one`'s domain, the program's own
  globals, as HEAD does.
- *The fixtures under the revised compiler.* `D.c1` compiles `fx`, `fx2`,
  `fx3` and `fx5`; each exits 42. `fx5` exits 42 under today's binary too.
- *The refusal through the compile.* `libM1/` is `libD/` with the fixpoint
  replaced by the identity, so every dict binder goes to `q0` as at HEAD. Its
  compiler refuses `fx2` with exit 1 and `specialize-singletons broke a
  checked def: ops-apply: linear binder usage mismatch`, and refuses `fx`
  naming `the-pol` and `ops-f`.
- *The re-check's cost over the compiler's blob* (1,915 globals, `p3k*`):
  peak 117 MB with no re-check, 304 MB with five, 491 MB with ten, so one
  re-check adds 37 MB, linear in the count, since the arena never frees
  (`records/author-calls.md:749`). The full compile of the compiler: `D.c1`
  peaks at 686 to 687 MB, today's binary over the same blob at 643 to 648 MB.
  Time is noisy on this VM: ten re-checks added 0.3 to 5.2 s of user time
  over four paired runs, and the least of each set gives about 0.26 s per
  re-check; four paired full compiles of the same blob read 4.9 to 6.1 s of
  user time for today's binary and 4.9 to 8.2 s for `D.c1`, ranges that
  overlap. The load with its own check and the pass, `p3k0`, took 2.3 to
  5.4 s.

**The second revision's measurements.** Same HEAD lines: `git diff --stat
dc830258 HEAD -- lib prog/compiler.prog bin` is empty at `53dcde30`, and
`bin/chirality-bin` is byte-identical to `base.c1`. New in the scratchpad
`le50/`: `libW/`, Shape H below as a scratch library, which also carries
Shape G and the mutants' switches; `p5.prog`, which runs D, G, H and the
mutants through one re-check; fixtures `fx10`, `fx11`, `fx12`; compilers
`W3.c1` (Shape H) and `W2.c1` (mutant M11). `p5` and `libW/`'s comments
label Shape G `E`; the column below headed G is `p5`'s row `E`.

- *Where the retyped global itself occurs.* §8's `fx6`, `fx7`, `fx8` name
  `drv` bare. `fx10` passes `drv` bare to `app2` and calls it directly from a
  second driver `drv-d`. `fx11` applies `drv : (-> Ops I64 I64)` to the dict
  alone and passes `(drv the-ops)` on. `fx12` applies `drv : (-> I64 Ops I64)`
  to its first argument alone, so the application stops short of the dict
  slot. Today's binary compiles each of `fx6`, `fx8`, `fx10`, `fx11` and
  `fx12` and each exits 42.
- *Three retypes through the same re-check* (`p5`; G and H defined in §4):

| input | D | G, an escaping global keeps every binder | H, worker and wrapper |
|---|---|---|---|
| `prog/compiler.prog`, `prog/test-runner.prog` | accepts; 24 of 73 at `q0` | accepts; 24, no global escapes | accepts; 24, no worker minted |
| `fx`, `fx2`, `fx5`, `fx9` | accepts | accepts, the same reads | accepts, the same reads |
| `fx6`, `fx8` | refuses `compile-main` on type mismatch | accepts; `drv` reads `w w` | accepts; `drv` reads `w w`, `drv$w` reads `0 w` |
| `fx7` | refuses `drv2` on type mismatch | accepts | accepts; `drv$w` reads `0 w` |
| `fx10` | refuses `compile-main` on type mismatch | accepts; `drv` and `drv-d` read `w w` | accepts; `drv-d` reads `0 w`, its call redirected to `drv$w` |
| `fx11` | accepts; `drv` reads `0 w` | accepts; `drv` reads `w w` (G counts a partial application as an escape) | accepts; `drv` reads `0 w`, no worker |
| `fx12` | refuses `compile-main` on type mismatch | accepts | accepts; `drv$w` reads `w 0` |

- *The compile under Shape H.* `libW/` built by today's binary (C1) and by
  itself (C2), `ccT.sh`: C1 == C2 at 2,113,912 bytes, so over the compiler's
  blob H emits what the shipping pass emits. `W3.c1` compiles `fx`, `fx2`,
  `fx3`, `fx4`, `fx5`, `fx6`, `fx8`, `fx9`, `fx10`, `fx11` and `fx12`, and each
  exits 42. `fx7` compiles with exit 1 and the refusal today's binary gives,
  `extern does not lower: body is not a lambda chain` on `drv2`, from `compile-fn`
  (`lib/lowering/upper/lower.chiral:473`), downstream of this pass under every
  shape. `D.c1` refuses `fx10` and `fx12` naming `compile-main`, and compiles
  `fx11` to exit 42.
- *A wrapper the kernel accepts and the lowerer refuses.* The first build of
  H eta-expanded each wrapper to the escape threshold instead of the type's
  Pi count: `(lam (o) (drv$w o))` at `(-> Ops I64 I64)`. The re-check passed
  it, and `W2.c1` refused `fx6`, `fx8` and `fx10` with `defunctionalization
  refused: drv: lambda chain shorter than its type`
  (`lib/lowering/upper/closconv-driver.chiral:192`). The kernel judges type
  preservation and nothing about lowerability, so the gate's compile-and-run
  rows are load-bearing (M11 in §5).
- *The cost, re-measured.* Three paired full compiles of `W3.blob`, one at a
  time: today's binary peaks at 648 to 652 MB, `D.c1` at 687 to 691 MB,
  `W3.c1` at 691 to 694 MB; user time 3.57 to 4.19 s, 3.41 to 3.98 s and 3.82
  to 3.89 s, ranges that overlap. So H adds 39 to 46 MB to the compile's
  peak, of which the re-check is the 37 MB measured above and the escape walk
  and split about 3 MB. `libW/`'s diff against `lib/` is 211 changed lines,
  106 of them over `libD/`, the probe-only G and mutant switches included.

**The third revision's measurements.** HEAD `a4db96ec`: `git diff --stat
1d9a4df4 HEAD -- lib prog/compiler.prog bin` is empty, and
`bin/chirality-bin` is byte-identical to `base.c1`. New: `le50/libX/`, Shape
H with the one call rule of §4 as a scratch library, carrying the probe
switches for G and the mutants; `le50x/p6.prog`, which runs D, G, H and the
mutants through one re-check over `libX/`; fixtures `fx17`, `fx18`, `fx19` in
`le50x/` beside copies of `fx` to `fx16`; compilers `X.c1` (H) and `XM11.c1`
(mutant M11 over `libX/`); `libXM2/`, mutant M2 over `libX/`. In `p6`, `D` is
§4's Shape D, the credit read at every application and no split, and `H1` is
H.

- *The fixpoint and the escape reading, read off one rule* (`p6`):

| input | H as built (§9) | H | M12, credit at an escape | M13, the readings split |
|---|---|---|---|---|
| `fx13` | refuses `g2` on linear binder usage | accepts 19; `g2` reads `w w`, `h` reads `w w w`, `h$w` reads `0 w 0` | refuses `g2` on linear binder usage | accepts |
| `fx15` | accepts 21 | accepts 21; `drv-a$w`, `drv-b$w` read `0 w`, both wrappers `w w` | accepts | refuses `drv-b$w` on linear binder usage |
| `fx11` | accepts; `drv` reads `0 w` | the same, no worker | the same | accepts; `drv` reads `w w`, `drv$w` minted |
| `fx`, `fx2`, `fx5`, `fx6`, `fx7`, `fx8`, `fx9`, `fx10`, `fx12`, `fx14`, `fx16` | accepts | accepts, every binder §2 and §9 report read the same | accepts | accepts |
| `prog/compiler.prog`, `prog/test-runner.prog` | accepts; 24 of 73 at `q0` | accepts 1,915 and 2,032; 24 of 73 at `q0`; no global escapes, no worker | accepts | accepts |

  So the rule moves `fx13` from a refusal to an accept, where `g2` keeps its
  dict at many and `h` splits, and changes nothing else measured. M13 is the
  escape walk reading the type's Pi count while the credit reads the retyped
  slots: `fx15`'s `drv-b` passes its dict into the partial `(drv-a o)`, which
  the credit counts a call and the escape walk an escape.
- *The mutants re-run on the rule.* Over `fx`, `fx2`, `fx5`, `fx6` to `fx12`,
  the compiler and the test runner, through `p6`: M1 refuses
  `mach-galo$w`, `mach-gbnw$w` (R2), `ops-f$w` (R3), `ops-apply` (R4); M3
  holds `fx5`'s `drv-a`, `drv-b` at `w w` (R5); M6 refuses `fx9`'s `drv-c`
  (R6); D (M7) refuses `compile-main` on `fx6`, `fx8`, `fx10`, `fx12` and
  `drv2` on `fx7`; M8 refuses `fx10`'s `drv-d`; M9, now applied to both
  readings, refuses `fx12`'s `compile-main`; M10, applied to both, mints
  `drv$w` on `fx11`. `p6` built over `libXM2/` refuses `ops-f$w` on `fx`,
  `ops-apply` on `fx2`, and `mach-galo$w`, `mach-gbnw$w` on the compiler, with
  68 of 73 at `q0`. `XM11.c1` refuses `fx6`, `fx8` and `fx10` with
  `defunctionalization refused: drv: lambda chain shorter than its type`.
- *A global every binder of which reaches `q0`* (`FD-203`'s open question,
  GHCWWUTILS:419). `fx17`: `k0 : (-> Ops I64)` reaches its dict through a
  projector alone and is called directly; H retypes it in place and it reads
  `0`. `fx18`: the same `k0` passed bare to `app-k`, and `k1 : (-> Ops I64)`
  calling it; H splits, `k0` reads `w`, `k0$w` and `k1` read `0`. Today's
  binary, `W3.c1` and `X.c1` compile each and each exits 42. The worker keeps
  its Pi chain at `q0`, so it stays a function type and the lowerer erases
  the binder at the call, as it does today, where HEAD's rule already retypes
  such a global. In the compiler the pass leaves no such global: the one
  global whose every binder reads `0` after the pass is `m-empty`, whose type
  binders are declared `0` (`lib/prelude/map.chiral:23`).
- *The precision the rule gives up.* `fx19`: `h : (-> Ops I64 Ops I64)`
  scrutinizes its second dict and reaches its first through a projector;
  `g2` passes `(h o x)` on, two arguments. The first round drops `h`'s slot 2
  and, with the threshold still 3, `g2`'s credit; the second round has
  threshold 1 and nothing left to restore. H reads `h` `0 w w`, `g2` `w w`, no
  worker; D's reading, which the re-check accepts here, keeps `g2` at `0 w`.
  Compiled, `X.c1` and `W3.c1` exit 42 and today's binary dies on SIGSEGV, a
  further PRB-216 instance. Today's binary also compiles `fx13` to `fx16` and
  each exits 42.
- *The emitted compiler and the cost.* `libX/` built by today's binary (C1)
  and by itself (C2): C1 == C2 at 2,113,912 bytes. `X.c1` compiles `fx` to
  `fx19` and each exits 42, except `fx7`, refused by `compile-fn` as in §2.
  Three paired full compiles of `X.blob`, one at a time: today's binary peaks
  at 650 to 653 MB, `W3.c1` at 692 to 695 MB, `X.c1` at 692 to 695 MB; user
  time 2.86 to 3.74 s, 3.62 to 4.09 s and 2.92 to 3.35 s, ranges that overlap.
  So H adds 39 to 45 MB to the compile's peak, as before. `libX/`'s
  `specialize-singleton.chiral` diff against `lib/` is 216 lines added and 6
  removed, 11 more than `libW/`'s.

**Outside this row.** P4's fourth line, 27 refusals after `closconv-sig-x`
(`emitted-speed-X12.md:198`), is the closure pass, recorded by X12 at
`:200-204` with the TAL checker as the judge below the peel. The dead
projectors still reach `front-round`'s `NDef` list (`p1`); emitting what the
entry cannot reach is `lowering-and-emit/LE30`'s. `lowering-and-emit/LE42`
works the projector match at `:99-110` for constructor resolution and leaves
the retype alone. A rewrite that is type-correct and value-wrong, a field
index swapped between two fields of one type, passes any type re-check; the
value-agreement evidence for a translation is `enforcement/N50`
(`docs/arcs/enforcement-arc.md:604`), widened to translations by the author at
`records/author-calls.md:556`.

**Prior art.** `records/findings.md` `FD-200` (`:5925`): Linear Core re-types
every intermediate program of every GHC pass for linearity, from scratch;
GHC's lint, FLINT, MLton and TIL re-check types after each pass behind a flag;
translation validation re-checks each run at a factor of two to four; no
pinned compiler re-checks only the rewritten region. The re-check here is that
precedent on one pass, on by default, over every global. The retype's rule,
a parameter is dropped where every use of it reaches a callee's dropped
parameter, settled as a greatest fixpoint over recursive groups, is the shape
of dead-argument elimination over a call graph. The queries `deadarg`,
`absence analysis` and `absent arg` match nothing in `records/findings.md` or
`.planning/sources/` at the first pass; LLVM's DeadArgumentElimination and
the absence half of GHC's demand analyser are the published sites, and
`FD-203` (`records/findings.md:5986`) now pins both, closing MO204. `FD-199`
names GHC's occurrence analyser with its sources unpinned.

*The escape case, pinned by `FD-203`.* LLVM's rule has three parts. A
function with any use other than a direct call is live and cannot be changed
in any way (LLVMDAE:563, LLVMDAE:684); a caller's parameter that flows into a
live callee's argument is live, so the drop climbs the call graph
(LLVMDAE:459); and at the direct calls of an escaping function, a parameter
with no use at all in the body (LLVMDAE:301) receives poison, with the slot
and the signature kept (LLVMDAE:326). GHC splits a function into a worker at
the new type (GHCWORKWRAP:838) and a wrapper that is the original binder at
its original type (GHCWORKWRAP:876), so every escaping use keeps its type;
calls reach the worker by inlining the wrapper (GHCWORKWRAP:461). Where every
value argument is absent, GHC adds a void argument so the worker stays a
function (GHCWWUTILS:419). Shape G below is LLVM's first two parts. The
poison part would not restore what G gives up: `fx10`'s `drv-d` passes its
dict into `drv`'s slot, so that parameter has a use and LLVMDAE:301 fails, and
the slot stays at many in either case. Poison also has no carrier in a
quantity kernel: the kernel types every argument, so a filler would be a term
it types and whose non-use nothing checks, GHC's rubbish literal and its
run-time risk (`FD-203`, bearing (b)). GHC keeps the rewrite for the calls and
the signature for the rest (Shape H).

**The fourth revision's measurements.** HEAD `ca5bbc1b`: `git diff --stat
1d9a4df4 HEAD -- lib prog/compiler.prog bin` is empty, and
`bin/chirality-bin` is byte-identical to `base.c1`. New in the scratchpad
`le50y/`: `libY/`, which is `libX/` with two edits, a scratch
`lowering/label.chiral` holding `E310`'s module text as its SPEC gives it
(§3 step 1) plus one line, `(def lbl-w (-> Str Str) (lam (name) (lbl-shut
"w" name)))`, and `ww-map` naming each worker `(lbl-w nm)` with `ww-fresh`
removed (`specialize-singleton.chiral` 215 lines added and 6 removed against
`lib/`); `p7.prog`, `p6` with the worker names in its watch list and two
reads added, every global named `#(w:`, and every name the returned `Sig`
holds twice; `p7.elf` over `libY/` and `p7x.elf` over `libX/`; compilers
`Y.c1` and `Y.c2`. Each compile and run one at a time under
`tools/contain/contain.sh -m 1024 -t 900`.

- *Where the old name came from.* `ww-fresh` in `libX/` tries `h` plus `$w`
  and adds `$w` while `sp-ty-of` finds the candidate among the program's
  globals; it never reads the workers the same `ww-map` has minted. `fx25`
  (§10) escapes `drv` and `drv$w`, so both draw `drv$w$w`.
- *What `E310` gives.* Every label the lowering invents is
  `#(<kind>:<fields>)`, numeric fields first and fixed in count per kind, the
  one source name last
  (`docs/elements/specs/E310-every-label-lowering-invents-one-SPEC.md:20`,
  `:126-127`, cited below as E310 SPEC), and a source atom ends
  at `(` (`lib/surface/sexp.chiral:72-78`), so no source name equals a label.
  `lbl-shut` writes `#(`, the kind, `:`, the body and `)`, so for one kind
  the label is one-to-one in its fields, and the colon after the kind keeps
  two kinds apart. The form already carries a global this pass mints: the
  lifted field body is appended to the `Sig` (`app-g ... lifted`,
  `specialize-singleton.chiral:231`) under a name built from strings at
  `:195`, and `E310` moves it to `lbl-lift` (SPEC `:48`, `:158`). Its SPEC
  names a new kind as the way a later invention joins the module (`:284`,
  `X18`'s join labels). `E310` is `audited` (SPEC frontmatter `:6`) and
  unbuilt: `lib/lowering/label.chiral` is absent at `ca5bbc1b`.
- *The re-run, through `p7`:*

| input | H over `libY/` (worker `#(w:h)`) | H over `libX/` (worker `h$w`, M14) |
|---|---|---|
| `fx25` | accepts 20; workers `#(w:drv$w)` and `#(w:drv)`, each `0 w`; `drv`, `drv$w` `w w`; no name repeated | accepts 20; no `#(w:` global; `drv$w$w` repeated |
| `fx15` | accepts 21; workers `#(w:drv-a)`, `#(w:drv-b)` `0 w`, wrappers `w w`; M13 refuses | |
| `fx18` | accepts 19; `k0` `w`, `#(w:k0)` and `k1` `0`; the one worker `#(w:k0)` | |
| `prog/compiler.prog` | accepts 1,915; 24 of 73 at `q0`; no escaping survivor, no worker, no name repeated; `mach-galo` `w w w w`, `mach-gbnw` `w w w` | |

  So each read §2 and §10 report under `h$w` holds under `#(w:h)`, and two
  splits never share a name. The kernel re-check passes the repeated name
  under `libX/` because it checks each global against its own type; refusing
  a `Sig` that holds one name twice is `checker-core/CK62`'s
  (`docs/arcs/checker-core-arc.md:680`), opened on PRB-220
  (`records/lenses/problems.md:2911`). Once CK62 builds, M14's repeat would
  be refused at the re-check as well as at the emitter (inference).
- *The compile.* `libY/` built by today's binary (C1) and by itself (C2):
  C1 == C2 at 2,118,008 bytes, peak 711 MB over the pair. `Y.c1` compiles
  `fx25`, `fx15` and `fx18` and each exits 42. `X.c1` refuses `fx25` with
  `duplicate label (an object def collides with the linked runtime):
  drv$w$w`, as §10 measured. Today's binary compiles `fx25` to exit 42 (§10).
- *Prior art.* GHC's worker is a fresh identifier, GHCWORKWRAP:838
  "mkWorkerId work_uniq fn_id" (`FD-203`, `records/findings.md:5992`): its
  identity is a unique the source cannot write. `E310` reaches the same
  property by form, and its own prior art (Lean 4's inaccessible names,
  GHC's `$w`, Scheme's `gensym`) is unpinned, owed to a `research` run by
  E310 SPEC §5.

## 3. The delta

1. **The retype has no reading of the body.** `sp-one` retypes every dict
   binder (`:206`); the rewrite removes one kind of use (`:124-141`). Any
   other use survives at `q0`: a projector named bare (PRB-215), a direct
   `case` (PRB-216), a dict stored, returned or handed to a callee's binder at
   many.
2. **Nothing in the compile re-checks the pass's output.** The three
   refusals of PRB-215 surfaced only through X12's mode 7 by hand, and `fx2`
   compiles with exit 0 and segfaults.
3. **The gate lacks a non-projector row**, and its M2 never fired (§7).
4. **A rule that reads only the binder's uses misses the global's own
   uses** (§8, second revision in §2). Once a driver's binder earns `q0`, every
   place that names the driver other than as a call supplying that slot
   carries a type the holder did not declare: `fx6`, `fx8`, `fx10` and `fx12`
   compile today and are refused under D. And the gate as drawn cannot tell
   the fixpoint from one round (`fx9`).
5. **The credit and the call threshold were two readings** (§9). H as built
   credited a use at a retyped slot whatever the application's length, and
   split on a threshold, so `fx13`'s `(h o x)` was credited and then left
   naming the wrapper. The gate had no fixture with two retyped slots on one
   global, and none with every binder of a global at `q0`.
6. **The worker's name was built from strings** (§10, PRB-220). A freshness
   test against the program's globals let two splits draw one name, and the
   pass invented a global under a spelling a source name can also take. The
   tree's answer for an invented label is `E310`'s form, and the pass did not
   use it.

The position sweep does not apply: the row repairs a translation pass and
designs no primitive that builds, formats, parses, frees, indexes or crosses.

**Verdict:** a real delta, three parts: the retype's rule, read over the
binder's uses and the global's own uses through one call rule, with each
worker named by `E310`'s constructor; the in-compile re-check; and the gate.

## 4. The shapes

### Shape A: the retype skips the prune list

- **Form:** `sp-one` leaves every name on the prune list at its own type.
  Measured as `libA/`, 5 changed lines; C1 == C2.
- **Costs:** one `mem-str` per global over the prune list.
- **Forbids:** a `q0` on a projector.
- **Leaves:** every non-projector use. ⚑ *The design audit of 2026-11-18
  measured one: `fx2` compiles with exit 0 and segfaults under Shape A, and no
  gate row reads it. §7, FLAG 1.* Superseded by the revision.

### Shape B: a projector named as a value is rewritten too

- **Form:** `sp-rw` rewrites a bare `(t-global proj)` to `(t-lam (t-global
  target))`, and the projectors lose their last reference. Measured as
  `libB/`.
- **Costs:** 1,054 normalized instruction lines moved between C1 and C2; the
  fixpoint lands at generation three. An eta lambda enters bodies the closure
  pass then converts.
- **Forbids:** a surviving projector. It leaves `fx2`'s direct `case` retyped,
  so it closes PRB-215 and leaves PRB-216.

### Shape C: the retype counts the rewritten body's usage

- **Form:** `q0-dom` sets a binder to `q0` only where the rewritten body uses
  it at quantity 0, counted with callee quantities, iterated to a fixpoint.
- **Costs:** a second copy of the kernel's usage accounting, multiplicities
  and context splitting included, inside a translation.
- **Forbids:** every unearned `q0`.

### Shape D: the retype reads each binder's occurrences, and the pass re-checks its own output with the kernel

- **Form, the retype.** After `sp-rw`, a dict binder of a program global is a
  candidate for `q0`. A candidate stays one while every occurrence of its
  variable in the rewritten body is an argument at a slot whose callee binder
  is `q0`, a callee's declared `q0` or a candidate still standing, or sits in
  a position the kernel erases, the type of a `t-ann` or the value of a `q0`
  `t-let`. Any other occurrence, a scrutinee, a constructor field, an operand
  of a local application, a body whose leading lambdas stop short of the
  binder, drops the candidate. Candidates only ever drop, so the iteration is
  the greatest fixpoint and ends in at most one pass more than there are candidates; mutually recursive drivers keep `q0` through each other (`fx5`).
  The pass then writes `q0` at the surviving candidates and leaves every other
  binder at its declared quantity. Lifted field bodies keep their field's
  declared type, as at HEAD (§2, the C1 != C2 build).
- **Form, the re-check.** The pass ends in the kernel: every global of the
  `Sig` it returns goes through the same `check` the loader runs
  (`loader.chiral:402`), and the pass returns either the `Sig` or a refusal
  carrying every def that fails with its diagnostic. The composition is one
  function taking the retype as its argument, `sp-run`, and
  `specialize-singletons` is `sp-run` at the occurrence rule, so a suite row
  can hand it a wrong retype and read the refusal. `front-load` turns the
  refusal into `fl-err`, so the compile exits non-zero and prints each def.
- **Costs:** about 95 lines in `specialize-singleton.chiral` measured as
  `libD/`'s diff (107 changed lines, the scratch probe's own names
  included), 4 in `front-load`, two callers adapted. One kernel check per
  global per compile: 37 MB and 0.26 to 0.32 s over the compiler's 1,915
  globals (the least run, and the re-audit's single run, §8), within the
  compile's run-to-run spread, and 38 to 43 MB on the compile's peak. Moves no emitted byte of the compiler (C1 == C2).
- **Forbids:** a `q0` on any binder with a relevant occurrence, by
  construction; and a `Sig` the kernel refuses leaving the pass, whatever the
  retype computes. The rule decides and the kernel judges, so the pass checks
  nothing of its own: the shape the author gave for translations at
  `records/author-calls.md:556`, "Nothing should ever check itself". The rule
  carries no multiplicity and no context split, which is what separates it
  from Shape C; where it is coarser than the kernel it holds a binder at its
  declared quantity, and `fx4` measures that a dict at many lowers.
- **Leaves:** ⚑ *The re-audit of 2026-11-18 measured the retyped global named
  as a value: `fx6` and `fx8` compile today and are refused under D, so the
  "Forbids" above does not hold for a bare reference (§8, FLAG 1).*
  Superseded by Shape H, which keeps D's rule and re-check whole.

### Shape E: the rewrite also removes a direct `case` on the dict, with D for the rest

- **Form:** the audit's candidate (b). `sp-rw` replaces `(t-case (t-var i)
  [one arm of the singleton's constructor])` on a dict binder with the arm's
  body, its field variables substituted by the field targets; D handles what
  remains.
- **Costs:** de Bruijn substitution with shifts inside the pass, a second
  rewrite rule, and emitted code moved for every program with such a `case`.
  None exists in the compiler: the 49 binders D holds there are all on
  projectors.
- **Forbids:** nothing D leaves open. It makes `fx2`'s dict erasable, where D
  threads it at many and `fx2` exits 42 either way. That is a capability of the
  monomorphizer and no requirement asks for it.

### Shape F: Shape A plus the re-check

- **Form:** the audit's candidate (a): keep `q0-dom` as it is outside the
  prune list and refuse in the compile when the kernel rejects the result.
- **Costs:** the projector guard and the re-check.
- **Forbids:** every silent miscompile of the class. It refuses `fx2`, a
  program the kernel accepted and that lowers and exits 42 once its binder
  keeps its quantity (D, `fx4`). The refusal names the pass's wrong retype as
  the program's defect.

### Shape G: D, and a global that escapes keeps every binder (LLVM's rule less its poison part)

- **Form:** before the fixpoint, every candidate global that occurs other than
  as the head of an application of at least its Pi count of arguments leaves
  the candidate set; then D's fixpoint and re-check. Measured as `libW/`'s
  `sp-e-gs`.
- **Costs:** one walk over every body; about 40 lines over D, the escape
  walk H also needs and a filter.
- **Forbids:** a retyped signature at any use other than a direct call.
- **Gives up:** every `q0` that depends on an escaping global. The drop
  climbs the call graph: in `fx10` one bare `drv` passed to `app2` holds
  `drv-d`, which only calls `drv` directly, at many; in `fx11` a partial
  application holds `drv`. Both are erased at HEAD, so G passes a dict that
  today's pass removes. LLVM's third part, poison at the direct calls of an
  escaping function into a parameter with no use, recovers neither: `drv-d`'s
  dict has a use, and the slot keeps its quantity either way. It has no
  carrier here short of a filler term the kernel types and nothing checks
  unused (§2, `FD-203`).

### Shape H: D, with a worker and wrapper for every global that escapes (GHC's split)

- **Form, the call rule.** One predicate decides what a call is, and three
  readers consult it. Given a candidate set, a global `h` with surviving
  candidates has a *threshold*, its highest surviving slot plus one; an
  occurrence of `h` heading an application of `n` arguments is a *call* when
  `n` reaches that threshold, or when `h` has no surviving candidate. Every
  other occurrence, a bare name, a field value, an application that stops
  short, is an *escape*. One function builds the threshold table from a
  candidate set, and one predicate reads it (`z-arm` and `thr-call` in
  `libX/`).
- **Form, the retype.** D's occurrence walk, with one change: an occurrence
  of a candidate's variable as argument `k` of an application headed by `h`
  is credited when `h`'s binder `k` is declared `q0`, or when `(h, k)` is a
  candidate still standing *and the application is a call* under the current
  set's table. An escaping application credits nothing, since it will name
  the wrapper at the declared quantity. Each round rebuilds the table from
  the round's set, candidates only drop, and the iteration stops in at most
  one pass more than there are candidates, at a set every member of which is
  credited under that set's own table. Then the pass reads where each global
  with a surviving candidate occurs, against the same table. The walk covers
  types too; a call inside a type is left naming `h`, which is valid at the
  declared type. A global with no escape is retyped in place, as D does. A
  global `h` with an escape is split: a new global, the worker `#(w:h)`,
  gets `h`'s body and the retyped type; `h` keeps its declared type and its
  body becomes a wrapper, a lambda chain as long as the type's Pi count that
  applies `#(w:h)` to every binder; every call of `h` in every body, the
  worker's own included, is redirected to `#(w:h)`.
- **The worker's name.** ⚑ *The fourth audit measured the name built as `h`
  plus `$w`, freshened against the program's globals: `fx25`'s `drv` and
  `drv$w` both drew `drv$w$w`, and the emitter refused the duplicate (§10,
  FLAG 1).* Two forms close it. (i) Freshen each name against the program's
  globals and every worker already minted, threaded through `ww-map` (§10's
  candidate): the pass keeps a second name table, the worker keeps a
  spelling a source program can also write, and the guarantee rests on that
  test being complete. (ii) Name the worker through `E310`'s constructor, a
  new kind `w` with the source name as its one field, `(lbl-w h)` giving
  `#(w:h)`: no source atom holds `(`, the kind keeps it apart from every
  other invention, and `lbl-shut` is one-to-one in its field, so distinct
  globals get distinct workers with no test at all (§2, the fourth
  revision). The pass's other invented global, the lifted field body at
  `:195`, takes `lbl-lift` from the same module under `E310`.
- **Why the call threshold is the retyped slots.** The retype rewrites Pi
  binders up to the highest retyped slot and no further, so an application
  that supplies those slots has the same type under either signature: `fx11`
  measures it accepted and lowered to 42 with `drv` retyped in place. One
  that stops short does not (`fx12`, refused under D). The published passes
  wait for a full call, since their worker drops the argument from the
  calling convention; here the lowerer erases a `q0` binder at a partial
  application already (`fx11` under `D.c1`).
- **Why one rule.** ⚑ *The third audit measured H as built with the credit
  and the threshold read apart: `fx13`'s `g2` credited at `h`'s slot 0 inside
  an application of two arguments against a threshold of 3, then left naming
  the wrapper, and the re-check refused `g2` (§9, FLAG 1).* With the credit
  read off the predicate the split reads, a credited use is a call under the
  table the split applies, since the iteration stops only when every
  surviving candidate is credited under the final set's table. The two
  readings cannot disagree without one of them leaving that predicate, and
  M12 and M13 are the two ways of leaving it.
- **The rule's precision.** The credit can grow as the candidate set
  shrinks: a drop lowers a threshold, and a lower threshold turns an escape into a
  call. So the iteration from the full set reaches a set each member of which
  is credited, and no largest such set need exist. `fx19` measures the cost:
  `h`'s slot 2 and `g2`'s credit drop in the same round, and `g2` keeps its
  dict at many where D's reading erased it (§2). Two other forms were
  weighed. Seeding the iteration with D's survivors recovers `fx19`, since
  D's set is consistent there, at the price of a second fixpoint; a seed is
  incomparable with the full set in general, since a slot D keeps can raise a
  threshold the full-set run had lowered (inference). Letting a short
  application drop `h`'s slots at or past its length turns it into a call and
  keeps the caller's erasure, at the price of `h`'s: `fx12`'s `drv` would lose
  the `q0` its worker reads today, which is G's trade. The program lowers
  under every form, and requirement 8 asks for that alone.
- **Form, the re-check.** D's: `sp-run` ends in the kernel's `check` over
  every global of the returned `Sig`, and `front-load` refuses naming each
  def.
- **Costs:** about 95 lines over D, measured as `libX/`'s diff less the
  probe-only switches: the call rule, the escape walk, the split, the
  redirect and the worker's name, which is one line in `lowering/label`
  once `E310` has built it. One extra global per escaping survivor, none
  in the compiler. 39 to 45 MB on the compile's peak against the shipping
  pass, about 3 MB of it over D, and time within the spread (§2). Moves no
  emitted byte of the compiler (C1 == C2).
- **Forbids:** a retyped signature at any escape, by construction, since an
  escape names the wrapper at the declared type; a credit at an escape, by
  the one call rule; a `q0` on a binder with a relevant use, by D's walk; a
  worker whose name another global holds or a source name can spell, by
  `E310`'s form; and a `Sig` the kernel refuses leaving the pass. It keeps every `q0` HEAD's pass
  delivers to a direct call (`fx10`'s `drv-d`, `fx11`'s `drv`), which G gives
  up.
- **A global every binder of which reaches `q0`.** GHC adds a void argument
  there, since its worker drops absent arguments from the convention
  (GHCWWUTILS:419). H's worker keeps every binder in its Pi chain at `q0`, so
  it stays a function type, and `fx17` and `fx18` lower and exit 42 (§2).
- **The kernel does not judge lowerability.** An eta-short wrapper checks and
  then fails defunctionalization (`W2.c1`, §2), so the wrapper's length is a
  rule of its own and a compile-and-run row holds it.

## 5. The call

- **Chosen: Shape H.** Under `.planning/protocol/reconcile.md` §Proper or
  not at all (`:102-127`), the proper answer is the one that holds for every
  program the raw load accepts. H keeps D's walk, so a binder reaches `q0`
  only when every occurrence of it sits where the kernel erases it, and adds
  the reading D lacked: wherever the retyped global is itself used other than
  as a call, that use names a wrapper at the declared type. What counts as a
  call is one predicate, read by the credit, the escape walk and the
  redirect, so a use is credited only where it will reach the retyped
  signature. The re-check makes a fault in any reading a named refusal
  instead of a segfault. Requirement 8 then holds for the class: a def that
  loads lowers (`fx`, `fx2`, `fx5`, `fx6`, `fx8` to `fx19` exit 42 under
  `X.c1`, and `fx25`, `fx15` and `fx18` under `Y.c1`, §2), `fx7` gets the lowerer's own named refusal, as today, and were the
  rule wrong the compile refuses naming the def (`libM1/`).
- **The worker's name: `E310`'s form, (ii) of §4 H.** A worker is a label
  the lowering invents, and `E310` is the tree's answer for that class
  (PRB-196, `records/lenses/problems.md:2683`): one constructor module, a
  form no source name can spell. (i) keeps a spelling a source program can
  write and makes distinctness depend on a second table being complete, the
  defect PRB-196 and PRB-220 each found in a string-built name; (ii) makes
  it hold by construction and costs one line in the module. So the split
  waits on `E310`, whose SPEC is `audited` and unbuilt, and the blocking
  condition says so (§1). A `Sig` holding one name twice is refused by the
  check itself under `checker-core/CK62` (`docs/arcs/checker-core-arc.md:680`);
  this row cites that row, edits nothing of it, and does not wait on it,
  since under (ii) no split mints a name another global holds.
- **H over G.** Both are complete and both meet requirement 8 on every
  fixture, `fx13` included (§2). G drops an escaping global from the retype, and the drop climbs to
  every driver that calls it: one higher-order use of `drv` in `fx10` holds
  `drv-d` at many though `drv-d` only calls `drv` directly, and a partial
  application holds `fx11`'s `drv`. Both binders are erased by HEAD's pass
  and by H. G is LLVM's rule less its poison part, which recovers neither
  binder and has no carrier in the kernel; the split is how GHC keeps the
  rewrite for the calls and the signature for everything else (§2, prior
  art, `FD-203`). Over the compiler the two agree, since no global with a
  surviving candidate escapes there.
- **The rest.** D is H without the escape reading and refuses `fx6`, `fx8`,
  `fx10` and `fx12`, programs that compile today (§8). F refuses programs
  that lower, so it ships a refusal in place of the repair. A and B close one
  instance each. C buys exactness H does not need, at the price of a second
  usage accounting. E adds erasure no requirement asks for.
- **The direction of `records/author-calls.md:760`** is scoped to
  optimisation passes; the author's words are "everything must retain the
  checkability" for "our language to be optimized". `specialize-singletons`
  is the monomorphization that lets a function-bearing dict lower
  (`specialize-singleton.chiral:6-9`), so this row takes its re-check from
  requirement 8 and §1 and cites `:760` as the same practice on the
  optimisation side. The re-check above the peel, over the `Sig` after this
  pass, is this row's. `enforcement/N84` re-derives grades over TFns below the
  peel (`docs/arcs/enforcement-arc.md:1691`); this design cites it and edits
  nothing of it.
- **The re-check's placement, §8's FLAG 2, settled by principle.** PRB-70
  (`records/lenses/problems.md:982`), ruled 2026-09-08, is about one module:
  the TAL checker `lib/lowering/tal/check.chiral` had entered the compiler
  closure, and the ruling keeps that judge outside it; the optimizer's
  in-compiler `re-check` called that checker and moved out with it.
  `records/author-calls.md:558`, ruled (a) 2026-10-03, places the in-compile
  value check in the checker's process, on the derivation that a value check
  inside the compiler judges the compiler's own rewrites, against `:556`. The
  re-check here differs on both counts. It adds no module to the closure: it
  calls `check`, which the loader already runs on every def of every compile
  (`lib/module/loader.chiral:402`). And there is no separate type checker to
  move it to: `chirality check` is a compile with the ELF thrown away
  (`bin/chirality:161-165`), so a second process would run the same kernel
  over a serialized `Sig`, the same judge with a serialization to trust
  besides and no independence gained. What `:556` asks of a translation is a
  judge other than the pass and more than one axis: the judge here is the
  kernel that admitted the input, the pass is what it judges, and the value
  axis is `enforcement/N50`'s per-translation check (question 9), which
  `:558` places outside. `FD-200` records the same placement for type
  re-checks: GHC's Lint, Linear Core's plugin, FLINT, MLton and TIL re-type
  inside the compiler after a pass. So the re-check stays in the compiler.
  The derivation is this design's and open to the author's veto.

**The gate.** A suite phase with a native judge, on the shape every judge in
`prog/gate-*.chiral` takes through `tools/test/judge.sh`'s `judge_build`. The
judge links the pass in-process, as `p6` does, so a mutant of the pass's
rules rebuilds the judge over its scratch `lib/` and no compiler. The
compile-and-run rows use the promoted binary, and M11's run rebuilds a
compiler over the mutant `lib/`.

| row | input | holds when |
|---|---|---|
| R1 | the compiler's blob, raw load | the loader accepts every global, and the count is above zero (the control: the check is live and the input loads) |
| R2 | the compiler's blob through `specialize-singletons` | it returns the `Sig`; `mach-galo` and `mach-gbnw` read `w` on their first binder; at least one driver binder reads `0` (the retype still fires); no `#(w:` global is minted |
| R3 | `fx`, the bare projector stored in a second singleton | it returns the `Sig`; `ops-f`'s first binder reads `w` |
| R4 | `fx2`, the direct `case` on the dict | it returns the `Sig`; `ops-apply`'s first binder reads `w` |
| R5 | `fx5`, the dict threaded through two mutually recursive drivers | it returns the `Sig`; `drv-a` and `drv-b` read `0` on their first binder |
| R6 | `fx9`, a drop that propagates one call deep | it returns the `Sig`; `use-d` and `drv-c` read `w` on their first binder |
| R7 | `fx6` and `fx8`, the driver passed as a value and stored in a field | it returns the `Sig`; `drv` reads `w w` and `#(w:drv)` reads `0 w` |
| R8 | `fx10`, the driver escaping and called directly by `drv-d` | it returns the `Sig`; `drv-d` reads `0 w` |
| R9 | `fx11`, an application that supplies the dict slot and stops there | it returns the `Sig`; `drv` reads `0 w` and no `#(w:drv)` exists |
| R10 | `fx12`, an application that stops short of the dict slot | it returns the `Sig`; `drv` reads `w w` and `#(w:drv)` reads `w 0` |
| R11 | `fx7`, an eta-reduced alias of the driver | it returns the `Sig`; `#(w:drv)` reads `0 w` |
| R12 | `sp-run` handed HEAD's rule, every candidate at `q0` and no split | it refuses `fx2` naming exactly `ops-apply`, `fx` naming exactly `ops-f` and `the-pol`, and the compiler's blob naming exactly `mach-galo`, `mach-gbnw` and `alloc-growing` |
| R13 | `fx`, `fx2`, `fx5`, `fx6`, `fx8` to `fx19` and `fx25` compiled by the promoted binary and run | each exits 42. Red on today's binary for `fx2`, `fx9` and `fx19`, which exit 139: the row that convicts the shipping pass |
| R14 | `fx7` compiled by the promoted binary | the compile exits 1 naming `drv2` and `body is not a lambda chain`, with no `specialize-singletons broke a checked def` line: the refusal is the lowerer's and names why |
| R15 | `fx3` and `fx4` compiled and run | each exits 42 (controls: the pass leaves `fx3` alone, and `fx4`'s dict is no singleton) |
| R16 | `fx13`, two retyped slots on `h` and an application supplying the lower one only; `fx15`, two escaping drivers, one calling the other by an application at its threshold | it returns the `Sig`; `fx13`'s `g2` reads `w w` and `#(w:h)` reads `0 w 0`; `fx15`'s `#(w:drv-a)` and `#(w:drv-b)` read `0 w` |
| R17 | `fx17`, a global every binder of which reaches `q0`, called directly; `fx18`, the same global escaping, with a caller every binder of which reaches `q0` | it returns the `Sig`; `fx17`'s `k0` reads `0` and no `#(w:k0)` exists; `fx18`'s `k0` reads `w`, `#(w:k0)` and `k1` read `0`. R13 runs both |
| R18 | `fx25`, two escaping drivers named `drv` and `drv$w`, each passed bare to `app2` | it returns the `Sig`; `#(w:drv)` and `#(w:drv$w)` each read `0 w`, `drv` and `drv$w` read `w w`, and no name occurs twice in the `Sig`. R13 runs it |

| mutant | edit, in a scratch `lib/` | reddens | basis |
|---|---|---|---|
| M1 | the fixpoint returns its input, so every candidate goes to `q0`; the split still runs | R2 (the workers of `mach-galo` and `mach-gbnw` refused), R3 (`ops-f`'s worker), R4 (`ops-apply`) | measured, `p5` and `p6` row `M1-fix-off` |
| M2 | the occurrence walk reads a `case` scrutinee as erased | R2, R3, R4 | measured, `p6` over `libXM2/` row `H1` (§2), and earlier on D's fixpoint, `p2` column M2 (§8) |
| M3 | a candidate stays only when its variable does not occur at all, with no callee credit | R5 (`drv-a`, `drv-b` at `w w`) and R17 (`fx18`'s `k1` at `w`); R2's driver read stays green, 2 of 73 at `q0` | measured, §10's `p6m3` row `M3f-unused-only`; the `M3-no-credit` rows of `p2`, `p5` and `p6` pass no global list and drop every candidate, a stronger edit |
| M4 | `sp-run` returns the retyped `Sig` without the re-check | R12, every refusal read as an accept | by construction of R12; its refusals measured under `libM1/` and `p2` |
| M5 | the re-check visits only the globals whose type the pass changed | R12: `the-pol` and `alloc-growing` go unnamed, since a type with no Pi binder is one the retype never changes | by reading the retype, which rewrites Pi binders alone; the holders' refusals measured under `libM1/` |
| M6 | the fixpoint runs one round | R6 (`drv-c` refused on linear binder usage) | measured, `p5` and `p6` row `M6-one-round` |
| M7 | no escape reading and the credit read at every application, so every survivor is retyped in place: Shape D | R7, R8, R10, R11 (`compile-main` or `drv2` refused on type mismatch) and R13 on `fx6`, `fx8`, `fx10`, `fx12` | measured, `p5` and `p6` row `D` and `D.c1` (§2, §8) |
| M8 | the split runs and every call still names the wrapper | R8 (`drv-d` refused on linear binder usage) | measured, `p5` and `p6` row `M8-no-redirect` |
| M9 | the call rule counts any application a call, so only a bare name escapes | R10 (`compile-main` refused on type mismatch) | measured, `p6` row `M9-bare-only`, the rule edited for every reader, and `p5`, the escape walk alone |
| M10 | the call rule asks for the type's full Pi count | R9 (`drv` reads `w w`, `#(w:drv)` minted) | measured, `p6` row `M10-full-arity`, the rule edited for every reader, and `p5`, the escape walk alone |
| M11 | the wrapper's lambda chain is as long as the call threshold instead of the type's Pi count | R13 on `fx6`, `fx8`, `fx10` (`defunctionalization refused: drv: lambda chain shorter than its type`); every kernel row stays green | measured, `W2.c1` and `XM11.c1` (§2) |
| M12 | the credit ignores the call rule, so a use inside an escaping application is credited: H as built | R16 (`fx13`'s `g2` refused on linear binder usage) | measured, `p6` row `M12-credit-at-escape`; the re-check of §9 |
| M13 | the escape walk and the redirect read their own threshold, the type's Pi count, while the credit reads the call rule | R16 (`fx15`'s `#(w:drv-b)` refused on linear binder usage) and R9 (`#(w:drv)` minted) | measured, `p6` row `M13-split-readings` |
| M14 | the worker is named as `h` plus `$w`, with a further `$w` while the program's globals hold that name: H as built | R18 (no `#(w:` global; `drv$w$w` twice) and R13 on `fx25` (`duplicate label (an object def collides with the linked runtime): drv$w$w`) | measured, `p7` over `libX/` and `X.c1` (§2, the fourth revision; §10) |

M1 to M3 and M6 test the fixpoint, M7 to M11 the escape reading and the
split, M12 and M13 the call rule's one reading, M14 the worker's name, and
M4, M5 the re-check, a mutant per rule. The workers read `#(w:h)` in every
row; §2's measurements before the fourth revision name the same globals
`h$w`, as `libX/` built them, and `p7` re-reads `fx15`, `fx18`, `fx25` and the
compiler under the new name. M3 leaves `fx17`'s `k0` at `0`, since the rewrite removes its only occurrence. M11 is the reason R13 is
in a pass-level gate: the kernel accepts the mutant's wrappers.
`front-load`'s refusal arm is one line that no runtime row reaches while the
retype is right by construction; `libM1/`'s compiler measured it once, and the
SPEC audit reads it.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Real double use, or a binder retyped without its usage, for PRB-215's three | RESOLVED | measured in §2: retyped binders with one use left, and the holder's field mismatch that follows |
| 2 | Close the class, or narrow §1 to the projector instance | RESOLVED | close it: requirement 8 (`docs/arcs/lowering-and-emit-arc.md:245`) covers every def that loads, and `reconcile.md:102-127` refuses a narrowed scope that leaves a stated requirement unmet. FLAG 1's question placed only the narrowing with the author |
| 3 | Re-check on every compile after this pass | RESOLVED | this row's, on requirement 8: `sp-run` ends in the kernel and `front-load` refuses. `enforcement/N84` covers TFns below the peel and its text names no check of the `Sig` after this pass (§7). Its placement is question 14 |
| 4 | Re-check every global, or only the changed defs and their referrers | RESOLVED | every global: a holder whose own type did not change fails on conversion (`the-pol`, `alloc-growing`), so a changed-only set needs a referrer walk to be sound, and the whole check costs 37 MB and about 0.26 to 0.32 s over the compiler. `FD-200` finds no pinned compiler re-checking a region alone |
| 5 | Retype the lifted field bodies as well | RESOLVED | no: HEAD leaves them at the field's declared type (`:195`, `:231`), and including them moves the compiler's emitted code (§2). Erasing more is an optimisation with no requirement behind it here |
| 6 | Remove a direct `case` on the dict in the rewrite (Shape E) | RESOLVED | no: H meets requirement 8 for `fx2`, measured; no roster row is owed for a capability nobody asked for |
| 7 | The dead survivors `mach-galo`, `mach-gbnw` still lowered and emitted | DEFERRED(`lowering-and-emit/LE30`) | the reachability prune before lowering |
| 8 | The closure pass's further refusals after `closconv-sig-x` | DEFERRED(`emitted-speed/X12`) | recorded by X12 at `emitted-speed-X12.md:198-204` as by construction, with the TAL checker the judge below the peel |
| 9 | A type-correct, value-wrong rewrite | DEFERRED(`enforcement/N50`) | the per-translation value check (`docs/arcs/enforcement-arc.md:604`) |
| 10 | The header comment at `:6-9`, "the threaded param blocks the lowerer" | RESOLVED | measured false for `fx4`'s shape; the implement step rewrites the comment beside the code it describes |
| 11 | The phase number and the fixtures' tracked names | RESOLVED | assigned at implement as every phase is: the next free number in `tools/test/run-tests.sh` and `tools/test/samples/le50_*` |
| 12 | An escaping global: drop it from the retype (G) or split it (H) | RESOLVED | H, measured in §2: G holds `fx10`'s `drv-d` and `fx11`'s `drv` at many, binders HEAD erases, and the two agree over the compiler. LLVM's poison part recovers neither and has no carrier in the kernel (`FD-203`). Above |
| 13 | What counts as a call | RESOLVED | an application that supplies every surviving retyped slot: the retype changes no Pi past the highest one, so such an application's type is unchanged; `fx11` measures it accepted and lowered, `fx12` measures a shorter one refused. §4 H. The credit reads the same predicate, question 16 |
| 14 | The re-check inside the compiler against PRB-70 and `records/author-calls.md:558` (§8, FLAG 2) | RESOLVED | it stays: no module enters the closure, since the loader's `check` already runs in every compile (`loader.chiral:402`); the type checker has no process of its own (`bin/chirality:161-165`); PRB-70's subject is the TAL checker and `:558`'s a value check. Derived above, open to veto |
| 15 | `fx7`, a def whose body stops short of a lambda chain, refused at lowering | RESOLVED | not this row's: `compile-fn` refuses it (`lower.chiral:473`) under every shape and under today's binary, after the pass accepts it, and the refusal names the def and why, which is requirement 8's second half. Making such a def lower is `lowering-and-emit/LE57` (`docs/arcs/lowering-and-emit-arc.md:698`) |
| 16 | Does the fixpoint credit a use at a retyped slot only inside an application the escape reading counts as a call (§9, FLAG 1) | RESOLVED | yes: one threshold table built from the round's set and one predicate, read by the credit, the escape walk and the redirect; `fx13` accepted with `g2` at `w w` and lowered to 42, M12 and M13 red, measured in §2 |
| 17 | A global every binder of which reaches `q0` (`FD-203`, GHCWWUTILS:419) | RESOLVED | no void argument: the worker keeps its Pi chain at `q0` and stays a function type; `fx17` and `fx18` lower to 42 under today's binary and under H, and R17 holds them |
| 18 | The rule's precision: the full set, D's survivors as a seed, or a short application dropping the callee's higher slots | RESOLVED | the full set, one fixpoint: every form is sound and lowers `fx19`, the seed costs a second fixpoint and is incomparable in general, and the slot drop trades the callee's erasure for the caller's as G does. `fx19`'s `g2` at many is the measured cost. §4 H |
| 19 | How a worker is named (§10, FLAG 1, PRB-220) | RESOLVED | through `E310`'s constructor, a new kind `#(w:h)`: no source name spells it and distinct globals get distinct workers, by construction; `fx25` accepted with two workers and lowered to 42, M14 red, measured in §2. The duplicate-name refusal in the check is `checker-core/CK62`'s. Above |

No NEEDS-AUTHOR.

## 6. The mint packet

- **Elements:** one. The retype, the split and the re-check constrain each
  other: the split exists because the retype changes a signature, the
  re-check is what makes a fault in either a refusal, R12 hands `sp-run` a
  wrong rule, M1 and M7 are the rule's two readings disabled, and the call
  rule is read by both, so M12 and M13 cut across them.
- **Blocking condition:** `E310` built, since the split names each worker
  through `lowering/label` (§1, §5). The mint does not wait on it; the
  implement step does.
- **Band:** `UNASSIGNED`. The arc holds no reserved block
  (`docs/arcs/lowering-and-emit-arc.md`, reserved element block: none).
- **Catalog row:**
  `| E<NN> | **The singleton pass retypes only the dict binders a body never reads, keeps every escaping signature in a wrapper, and the compile re-checks what it returns**: specialize-singletons keeps a dict binder at q0 only while every occurrence in the rewritten body reaches a callee's q0 binder or an erased position, settled by a fixpoint over the program's globals in which a use at a retyped slot is credited only inside a call; one call rule, an application supplying every surviving retyped slot, is read by that credit, by the escape walk and by the redirect; a retyped global used other than as a call splits into a worker at the new type, named #(w:<global>) by E310's lowering/label constructor so no source name spells it and no two workers share it, and a wrapper at the declared type, with every call redirected to the worker; sp-run then runs the loader's kernel check over every global of the returned Sig and front-load refuses, naming each def, when one fails | law | per-pass type re-check (Linear Core re-typing every pass for linearity, GHC -dcore-lint, FD-200); dead-argument elimination over a call graph and GHC's worker/wrapper split (LLVM DeadArgumentElimination, GHC WorkWrap, FD-203) | PAPER | PRB-215 and PRB-216: the shipping pass retypes every dict binder whatever the body does; mach-galo, mach-gbnw and alloc-growing fail the re-check over the compiler, and fx2 and fx9, programs the loader accepts, compile and segfault; a rule over the binder alone refuses fx6, fx8, fx10 and fx12, a credit read apart from the call threshold refuses fx13, and a worker name built from strings refuses fx25, each of which compiles today; blocked by E310; blocks enforcement/N84 | SH |`
- **Ledger row:**
  `| E<NN> | lowering | design | The singleton pass retypes only unread dict binders, splits every escaping retyped global into worker and wrapper, and re-checks its output: occurrence fixpoint and escape split in specialize-singletons, workers named by lbl-w in lowering/label (E310), sp-run ends in the kernel's check, front-load refuses naming each def. Check: a native gate, R1 the raw compiler blob accepted, R2 the blob through the pass returns its Sig with the two survivors at w and no worker, R3 to R11 fixtures fx, fx2, fx5, fx9, fx6 and fx8, fx10, fx11, fx12, fx7 read their binders, R12 sp-run handed HEAD's rule refuses naming exactly the failing defs, R13 seventeen fixtures compiled exit 42, R14 fx7 refused by the lowerer naming why, R15 controls, R16 fx13 and fx15 read the call rule, R17 fx17 and fx18 every binder at q0, R18 fx25 two distinct workers and no repeated name; M1 (fixpoint off), M2 (scrutinee erased), M3 (no callee credit), M4 (re-check skipped), M5 (changed defs only), M6 (one round), M7 (no escape reading), M8 (no redirect), M9 (bare names only), M10 (full arity), M11 (short wrapper), M12 (credit at an escape), M13 (readings split), M14 (worker named from strings) each redden a named row | lowering-and-emit/LE50 | SH |`
- **Size:** three library files edited, two probes adapted, twenty-two files
  written, one line added. `lib/lowering/upper/specialize-singleton.chiral`,
  about 190 lines added and 3 changed, measured as `libY/`'s 215 added and 6
  removed less the probe-only Shape G and mutant switches, with `sp-run`'s
  argument still to add; `lib/lowering/label.chiral`, as `E310` builds it, one
  line, `lbl-w`, measured in `libY/`; `lib/lowering/compile-front.chiral`, 4 lines in
  `front-load`, measured. `prog/e186-capture-fields.prog:286` and
  `prog/e256-closure-dispatch.prog:76`, a `case` on the pass's result each. A
  judge `prog/gate-<name>.chiral`, about 350 lines on the basis of
  `gate-zero-contract` 206 and `gate-linear-record` 253, with `p6.prog`'s
  core holding R2 to R12 and R16 to R18. A front end under `tools/test/`, about 130 lines on
  the basis of `duplicate-label.sh` 109 and `dep-seat.sh` 107, with R13 to
  R15's compiles and M11's compiler build. Twenty fixtures, `fx`, `fx2` to
  `fx19` and `fx25`, 6 to 14 lines each. One `run_phase` line in
  `tools/test/run-tests.sh`. The pass moves no byte of the compiler's own
  lowering (C1 == C2 on `libY/`), so a promotion rebuilds
  `bin/chirality-bin` for the pass's own new code and the fixpoint holds at
  generation one.
- **Related:** PRB-215 (`records/lenses/problems.md:2853`), PRB-216 (`:2861`),
  PRB-70 (`:982`), `records/author-calls.md:558`,
  [[arcs/parts/emitted-speed-X12]] P4, `enforcement/N84`, `enforcement/N50`,
  `lowering-and-emit/LE30`, `lowering-and-emit/LE42`, `FD-200`, `FD-199`,
  `FD-203`, `E310`, PRB-196 (`:2683`), PRB-220 (`:2911`),
  `checker-core/CK62`.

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

## 8. Design re-audit, 2026-11-18

`pipeline-audit` at DESIGN level on the revision, at `8198972e`. **Verdict:
BLOCKED.** Nothing is minted and the roster row stays `designed`.
`git diff --stat 309d3d31 HEAD -- lib prog/compiler.prog bin` is empty,
`bin/chirality-bin` is byte-identical to §2's `base.c1`, and the compiler's
blob regenerated over `libD/` is byte-identical to §2's `D.blob`, so every
probe below runs on what §2 measured. Each compile and run went one at a time
under `tools/contain/contain.sh -m 1024 -t 900`. New probes sit beside §2's in
the session scratchpad `le50/`: `fx6.prog`, `fx7.prog`, `fx8.prog`,
`fx9.prog`, and `p4.prog`, which runs Shape D's pass beside a one-round
mutant.

**What holds.** Every citation §1 to §6 carries reads as stated:
`specialize-singleton.chiral` at `:6-9`, `:92`, `:98-115`, `:124-141`,
`:148-153`, `:154-158`, `:195`, `:197`, `:202`, `:205`, `:206`, `:207-210`,
`:227`, `:229`, `:230-232`; `alloc-growing.chiral:18-24`,
`mach.chiral:141-144`, `emit.chiral:9-15`, `alloc.chiral:20-21`;
`strip-binder` at `kernel.chiral:681-685`, `qeq` at `:789`, `diag.chiral:371`,
`qfits` at `qtt.chiral:40-44` with its `q0` arm at `:45`; `check` inside
`load-def` at `loader.chiral:402` and inside `load-finish` at `:441`;
`front-load` at `compile-front.chiral:510-518`; the probes' calls at
`e186-capture-fields.prog:286` and `e256-closure-dispatch.prog:76`;
`emitted-speed-arc.md:134`; X12's P4 at `emitted-speed-X12.md:189-204` with
the closure line at `:198`; requirement 8 at `lowering-and-emit-arc.md:245`;
its grant inside the 2026-10-07 note of `author-calls.md:708`; `:556`, `:749`
and `:760` in `records/author-calls.md`; `N84` at `enforcement-arc.md:1691`
and `N50` at `:604`; PRB-215 and PRB-216 at `problems.md:2853` and `:2861`;
`verification.md:447`; `FD-200` at `findings.md:5925` and `FD-199` at
`:5916`; `libD/`'s diff at 107 changed lines; the size bases 206, 253, 109
and 107 lines. Not phantom: no root in `prog/` or `tools/` re-checks the
`Sig` after the pass, as §7 found. The occurrence walk covers every `Term`
constructor that carries a subterm (`lib/surface/syntax.chiral:22-39`), so
its default arm reaches leaves alone. No position sweep applies.

**Re-run.**

| run | result | peak |
|---|---|---|
| `fx2` by `D.c1` | compile exit 0; exit 42 | 18 MB |
| `fx2` by today's binary | compile exit 0; SIGSEGV, exit 139 | 17 MB |
| `p2` over `fx2`, `fx5`, `fx` | each column as §2's table reads it | 16 MB |
| `M1.c1` over `fx2` | compile exit 1, `ops-apply: linear binder usage mismatch` | 8 MB |
| `p3k0`, `p3k10` over the compiler's blob | 1,915 globals; user 1.80 s and 4.95 s, so 0.32 s a re-check | 118 MB, 491 MB |
| full compile of `D.blob`, today's binary and `D.c1` | user 3.17 s and 3.67 s | 643 MB, 681 MB |

So the re-check costs 37 MB, and 0.32 s in this single run against §2's
least-of-four 0.26 s; the compile's peak rises 38 MB here against §2's 43.
§4 D's costs now carry both.

**The retype gets accepted programs wrong, measured.** The rule reads every
occurrence of a candidate's variable inside its own global's body. It never
reads where that global is itself named as a value. Once a binder of `drv`
earns `q0`, a bare `drv`, or an application of `drv` that stops short of the
retyped slot, carries a Pi at `q0` into a position typed at the declared
quantity, and `qeq` at `kernel.chiral:789` refuses the holder.

| probe | the program | raw load | `p2`: D | `D.c1` | today's binary |
|---|---|---|---|---|---|
| `fx6` | `drv` reaches the dict only through a projector, and `compile-main` passes `drv` bare to `app2 : (-> (-> Ops I64 I64) Ops I64 I64)` | accepts | refuses `compile-main` on type mismatch | compile exit 1, `compile-main: type mismatch` | compile exit 0; exit 42 |
| `fx8` | the same `drv` stored bare in a field of `Box`, built twice so `Box` is no singleton | accepts | refuses `compile-main` on type mismatch | compile exit 1, the same | compile exit 0; exit 42 |
| `fx7` | `(def drv2 (-> Ops I64 I64) drv)`, an alias | accepts | refuses `drv2` on type mismatch | compile exit 1, `drv2: type mismatch` | compile exit 1, `extern does not lower: body is not a lambda chain` |

`fx6` and `fx8` lower and exit 42 under the shipping pass and are refused
under Shape D. The refusal names the holder and a type mismatch; the cause is
the pass's retype of `drv`, and the program lowers once `drv` keeps its
quantity. §5 turned down Shape F because it "refuses programs that lower";
Shape D does the same for this class, and §4 D's "Forbids: a `q0` on any
binder with a relevant occurrence, by construction" does not hold, since a
bare reference to the retyped global is a relevant use the rule never reads.
No gate row reaches it: R1 to R8 pass on `libD/` as it stands.

**The fixpoint's iteration has no falsifier.** Over the compiler and every
fixture the fixpoint drops its candidates in its first round and stops in its
second (§2; `p2` reads `rounds 2` on each). `fx9` makes a drop propagate:
`use-d` scrutinizes the dict, and `drv-c` passes the dict to `use-d`. `p4`'s
mutant M6 runs one round and stops.

| input | D | M6, one round |
|---|---|---|
| `prog/compiler.prog` | accepts | accepts |
| `fx`, `fx2`, `fx5` | accepts | accepts |
| `fx9` | accepts | refuses `drv-c` on linear binder usage |

`fx9` by `D.c1` exits 42 and by today's binary exits 139, a further PRB-216
instance Shape D repairs. M6 is red on `fx9` alone, which no row holds, so
the gate as drawn passes a rule that refuses `fx9`. M1 (zero rounds) is the
only iteration mutant §5 carries.

**The mutants.** M1 reddens R2 to R4 and R6's compile-side reading, re-run
above through `p2` and `M1.c1`. `p2`'s M1 column retypes the lifted field
bodies too (`head-all` over the list with `lifted` appended), so `libM1/` is
the faithful HEAD rule and R6's expected names rest on it and on §7's `p1`
shipping column. M2 reddens R2 to R4 as stated; `p2`'s copy of the walk also
drops the Pi, `t-tcon`, refinement and row arms, and the scrutinee is the edit
every reddened row turns on, so the basis cell now says so. M3 reddens R5 and
R2's driver read as stated. M4 and M5 redden R6 by the reading §5 gives:
without the re-check R6 reads an accept, and a re-check over changed types
alone misses `the-pol` and `alloc-growing`, whose types carry no Pi the
retype rewrites.

**FIXes, in place.**
- §4 D's costs: 0.26 to 0.32 s a re-check and 38 to 43 MB on the peak.
- The M2 basis cell names what `p2`'s copy drops beyond the scrutinee.
- Frontmatter `status: draft` to `blocked`; the header notes this section.

**FLAGs.**

FLAG 1, for the session, blocking. **Shape D's retype refuses accepted
programs that lower today, and the gate cannot see it.** `fx6` and `fx8` exit
42 under the shipping binary and fail to compile under `D.c1`. The rule needs
a second reading: a candidate `(h, k)` also drops wherever `h` occurs other
than as the head of an application reaching slot `k`. That reading, applied
inside the same greatest fixpoint, covers `fx6`, `fx7` and `fx8`; it is the
session's to measure over the compiler (the 27 binders kept at `q0`,
`C1 == C2`) and the fixtures. The gate owes a row for a bare reference
(`fx6` or `fx8`) with a mutant that drops the new reading, and a row for a
propagated drop (`fx9`) with M6. *Question, verbatim:* "Does the redesigned
retype drop a candidate wherever its global is named other than as an
application head reaching that slot, and do `fx6`, `fx8` and `fx9` with M6
and a bare-reference mutant join the gate?"

FLAG 2, for the session to reconcile, non-blocking on its own. **The
re-check's placement inside the compiler engages two settled rows §5 does
not cite.** PRB-70 (`records/lenses/problems.md:982`), ruled 2026-09-08 by the
author, keeps the TAL checker outside the compiler closure and removed the
optimizer's in-compiler `re-check`. `records/author-calls.md:558`, ruled (a)
on 2026-10-03, places the in-compile value check in the checker's process on
the derivation "a value check inside the compiler judges its own rewrites,
against the author's *Nothing should ever check itself* (`:556`)". Shape D
calls the kernel's `check` from inside the compiler and reads `:556` as
supporting that. The kernel already runs inside the compiler at load
(`loader.chiral:402`), so the re-check adds no module to the closure; that
distinction is the design's to state. *Question, verbatim:* "Does the
in-compiler kernel re-check stand against PRB-70's ruling and the derivation
recorded at `:558`, on the ground that the loader's own check already runs in
the compiler, or does it move to the checker's process?"

**Tier.** §5 and question 2 cite `.planning/protocol/reconcile.md:102-127`
for the 2026-09-29 ruling, an agent-tier citation in a human-tier artifact.
The same citation stands in at least nine decision docs under
`docs/decisions/` and no human-tier home of that ruling was found by `grep`
over `docs/` and `records/`; noted, and left for the tree-wide fix.

**Prior art.** Unchanged since §2: `FD-200` pins the re-check's precedent;
the retype's rule as dead-argument elimination over a call graph (LLVM
DeadArgumentElimination, the absence half of GHC's demand analyser) stays
unpinned, queued as research MO204, and nothing here waits on it. The bare
reference of FLAG 1 is the case those passes answer by keeping a function's
signature whenever its address escapes, unverified until MO204 pins it.

**Owed outside this run.** `enforcement/N84` stays blocked on this row and is
cited only. PRB-216's evidence lacks `fx6`, `fx8` and `fx9`; adding them is
the session's.

**Next step.** The session re-runs `element-design` on this row against FLAG 1
and FLAG 2, with `fx6.prog`, `fx8.prog` and `fx9.prog` as inputs, and this
design is re-audited.

## 9. Design re-audit, 2026-11-18, third

`pipeline-audit` at DESIGN level on Shape H, at `ee7f3a73`. **Verdict:
BLOCKED.** Nothing is minted and the roster row stays `designed`.
`git diff --stat ee7f3a73 HEAD -- lib prog/compiler.prog bin` is empty,
`bin/chirality-bin` is byte-identical to §2's `base.c1`, and the compiler's
blob regenerated over `libW/` is byte-identical to `W3.blob`. Each compile and
run went one at a time under `tools/contain/contain.sh -m 1024 -t 900`. New
fixtures sit in the session scratchpad `le50/a3/`: `fx13.prog` to `fx16.prog`,
with `run.sh` beside them.

**What holds.** Every citation §1 to §6 carries reads as stated, the new ones
included: `le-skip "body is not a lambda chain"` inside `compile-fn` at
`lower.chiral:473`; `"lambda chain shorter than its type"` at
`closconv-driver.chiral:192`; `cmd_check` and its comment at
`bin/chirality:161-165`; PRB-70, PRB-215 and PRB-216 at `problems.md:982`,
`:2853` and `:2861`; `"Nothing should ever check itself"` at
`author-calls.md:556`, the ruling (a) at `:558`, requirement 8's grant at
`:708`, the direction at `:760`; requirement 8 at
`lowering-and-emit-arc.md:245`; `N84` at `enforcement-arc.md:1691` with this
row in its blocking condition, and `N50` at `:604`; `FD-200` and `FD-199` at
`findings.md:5925` and `:5916`; the `Term` constructors at
`syntax.chiral:22-39`; the size bases 206, 253, 109 and 107 lines.
`libW/`'s `specialize-singleton.chiral` diff against `lib/` is 205 added and 6
removed, the 211 §2 states, and 106 over `libD/`. `W3.c1` and `W3.c2` are
byte-identical at 2,113,912 B. Not phantom: no root in `prog/` or `tools/`
re-checks the `Sig` after the pass, as §7 and §8 found. No position sweep
applies. The tier note of §8 on `.planning/protocol/reconcile.md:102-127`
stands unchanged.

**Re-run.**

| run | result | peak |
|---|---|---|
| `fx10` by `W3.c1` | compile exit 0; exit 42 | 18 MB |
| `fx12` by `W3.c1` | compile exit 0; exit 42 | 17 MB |
| `fx6` by `W2.c1`, mutant M11 | compile exit 1, `defunctionalization refused: drv: lambda chain shorter than its type` | 17 MB |

**The attacks.**

| fixture | the program | `W3.c1` | today's binary |
|---|---|---|---|
| `fx13` | `h : (-> Ops I64 Ops I64)` reaches neither dict binder, so both survive and the call threshold is 3; `g2` passes `(h o x)`, two arguments, to `app-o : (-> (-> Ops I64) Ops I64)` | compile exit 1, `specialize-singletons broke a checked def: g2: linear binder usage mismatch` | compile exit 0; exit 42 |
| `fx14` | `drv` escapes to `app2`; `cap` captures its dict in a local closure `(lam (y) (drv o y))` | exit 42 | |
| `fx15` | `drv-a` and `drv-b` both escape and recurse through each other, `drv-b` by the partial `(drv-a o)` at the threshold | exit 42; `p5` reads 21 globals, both wrappers `w w` | |
| `fx16` | `drv` stored in a field of a field, `(box2 (box1 drv))`, neither type a singleton | exit 42 | |

`p5` over `fx13`: D refuses `g2` on type mismatch, G accepts all 18
globals, H refuses `g2` on linear binder usage, and M3 (no callee credit)
accepts.

**The credit and the threshold disagree, measured.** D's fixpoint credits an
occurrence of `g2`'s `o` at slot 0 of `h` because `(h, 0)` survives
(`occ-args`, `slot-q0`), whatever the application's length. The escape reading
then counts `(h o x)` as an escape, since it supplies 2 arguments against a
threshold of the highest surviving slot plus one, 3, and leaves it naming the
wrapper `h`, whose slot 0 is `w`. `g2`'s `o` is `q0` and is passed at `w`. The
gap opens wherever a global keeps two retyped slots and an application
supplies the lower and stops short of the higher; every fixture in §2 has one
retyped slot per global, so no row reaches it. §4 H's "Forbids: a `q0` on a
binder with a relevant use, by D's rule" does not hold for a use inside an
escape, and §5's "H over G. Both are complete and both meet requirement 8"
does not hold for `fx13`, which G accepts.

**Nothing else broke.** The wrapper passes each binder once at its declared
quantity and passes the retyped ones into the worker's `q0` slots, which the
kernel allows for any binder; the worker carries D's settled body.
Escapes through a closure capture, a nested field, and mutual recursion
between two split globals hold (`fx14` to `fx16`). One reading is left to the
SPEC audit: `ww-rw` leaves a `t-refine`, `t-row`, `t-tcon` or `t-pi` in term
position untouched while `occ-ok` credits occurrences inside them; no fixture
puts a driver call there.

**FIXes, in place.**
- Question 15 cites `lowering-and-emit/LE57` (`lowering-and-emit-arc.md:698`)
  for making `fx7` lower, in place of a home owed.
- §2 says `p5` and `libW/` label Shape G `E`.
- Frontmatter `status: draft` to `blocked`; the header notes this section.

**FLAGs.**

FLAG 1, for the session, blocking. **H refuses `fx13`, an accepted program
that lowers today, and no gate row reaches it.** The fixpoint's callee credit
and the escape reading's call threshold must be one rule: an occurrence earns
credit at `(h, k)` only where its application is a call under the threshold
the split will apply. One sound form, the session's to measure: `occ-args`
grants `slot-q0` only when the application supplies at least `h`'s current
threshold, recomputed each round inside the same fixpoint; a drop only lowers
a threshold, so a credit granted under a higher one stays a call and the
iteration still ends. The gate owes a row for `fx13` reading `g2` at `w` and
exiting 42, and a mutant that grants credit at an escape (H as built).
*Question, verbatim:* "Does the fixpoint credit an occurrence at a retyped
slot only inside an application the escape reading counts as a call, and do
`fx13` and a credit-at-escape mutant join the gate?"

**Prior art.** Unchanged since §2: `FD-200` pins the re-check's precedent;
LLVM DeadArgumentElimination and GHC WorkWrap are read and unpinned, queued as
research MO204, and nothing here waits on it. Both published passes key the
rewrite to a call that saturates the function, so neither credits an argument
inside a partial application; the threshold here departs from them by design
(§4 H), and `fx13` is the edge that departure has to answer.

**Owed outside this run.** `enforcement/N84` stays blocked on this row and is
cited only. PRB-216's evidence lacks `fx13`; adding it is the session's.

**Next step.** The session re-runs `element-design` on this row against FLAG 1,
with `fx13.prog` as input, and this design is re-audited.

## 10. Design re-audit, 2026-11-18, fourth

`pipeline-audit` at DESIGN level on Shape H with the one call rule, at
`d0941879`. **Verdict: BLOCKED.** Nothing is minted and the roster row stays
`designed`. `git diff --stat 1d9a4df4 HEAD -- lib prog/compiler.prog bin` is
empty, `bin/chirality-bin` is byte-identical to §2's `base.c1`, and the saved
`X.c1` and `X.c2` are byte-identical at 2,113,912 B (read with `cmp`, not
rebuilt). Each compile and run went one at a time under
`tools/contain/contain.sh -m 1024 -t 900`. New fixtures sit in the session
scratchpad `le50x/a4/`: `fx20.prog` to `fx25.prog` and `fx20b.prog`, with
`run4.sh`, and `p6m3.prog`, `p6.prog` with one row added for M3 as named.

**What holds.** Every citation §1 to §6 carries reads as stated, the new ones
included: `FD-203` at `findings.md:5986`, and each pin line §2 quotes from it,
LLVMDAE:563, :684, :459, :301 and :326, GHCWORKWRAP:838, :876 and :461,
GHCWWUTILS:419, resolved in `.planning/sources/`; `m-empty`'s binders declared
`0` at `lib/prelude/map.chiral:23`; `LE57` at `lowering-and-emit-arc.md:698`;
`FD-200` and `FD-199` at `:5925` and `:5916`; requirement 8 at
`lowering-and-emit-arc.md:245` and its grant inside the 2026-10-07 note of
`author-calls.md:708`; `:556`, `:558`, `:749`, `:760`; PRB-70, PRB-215 and
PRB-216 at `problems.md:982`, `:2853` and `:2861`; `N84` at
`enforcement-arc.md:1691` and `N50` at `:604`; `lower.chiral:473`,
`closconv-driver.chiral:192`, `bin/chirality:161-165`; the two probe callers
at `e186-capture-fields.prog:286` and `e256-closure-dispatch.prog:76`.
`libX/`'s `specialize-singleton.chiral` diff against `lib/` is 216 added and 6
removed, as §2 states, and `thr-call` is the one predicate `ar-call` wraps for
the credit (`occ-spine`), the escape walk (`esc-t`, `esc-sp`) and the redirect
(`ww-sp`). Nineteen fixtures and twenty-one files in §6 count true; R13's
list is sixteen fixtures. Not phantom: no root in `prog/` or `tools/`
re-checks the `Sig` after the pass. No position sweep applies. The tier note
of §8 on `.planning/protocol/reconcile.md:102-127` stands unchanged. The
peaks of §2 were not re-run.

**Re-run.**

| run | result | peak |
|---|---|---|
| `fx13` by `X.c1`, by today's binary | exit 42, exit 42 | 16 MB, 18 MB |
| `fx19` by `X.c1`, by today's binary | exit 42; SIGSEGV, exit 139 | 18 MB, 19 MB |
| `p6` over `fx13` | H accepts 19, `h` `w w w`, `h$w` `0 w 0`, `g2` `w w`; M12 refuses `g2` on linear binder usage | 9 MB |
| `p6` over `fx15` | H accepts 21, both workers `0 w`; M13 refuses `drv-b$w` on linear binder usage | 9 MB |

**The attacks.**

| fixture | the program | `X.c1` | today's binary | `p6`, H |
|---|---|---|---|---|
| `fx20` | `drv : (-> Ops I64 I64)` with body `(lam (o) (ops-f o))`, passed bare to `app2`; `g2` over-applies it, `(drv o x)` | compile exit 1, `defunctionalization refused: drv: its arm calls drv$w: ... body is not a lambda chain` | compile exit 1, `defunctionalization refused: drv: lambda chain shorter than its type` | accepts; `drv$w` `0 w`, `g2` `0 w` |
| `fx20b` | `fx20` with no escape | compile exit 1, `compile-main <- drv: ... body is not a lambda chain` | the same | |
| `fx21` | `drv-a` and `drv-b` both escape; `drv-a`'s worker calls `drv-b` at its threshold inside a constructor, `drv-b`'s worker calls `drv-a` and passes it bare | exit 42 | exit 42 | accepts; both workers `0 w`; M13 refuses |
| `fx22` | `(box1 (drv 41))`, a wrapper applied short of its dict inside a constructor; `g2`'s `(box2 (h o))`, a call at the threshold inside a constructor, with `h` escaping | exit 42 | exit 42 | accepts; `drv$w` `w 0`, `h$w` `0 w`, `g2` `0` |
| `fx23` | `fx22` with `h` not escaping, so retyped in place and partially applied in the constructor | exit 42 | exit 42 | accepts; `h` `0 w`, `g2` `0` |
| `fx24` | `h : (-> Ops I64 Ops I64)` used at arities 3, 2 and 1; `g2` holds a call and a short application, `k1` a call alone | exit 42 | exit 42 | accepts; `h$w` `0 w 0`, `g2` and `k1` `0 w` |
| `fx25` | two escaping drivers, `drv` and `drv$w`, each passed bare to `app2` | compile exit 1, `duplicate label (an object def collides with the linked runtime): drv$w$w` | exit 42 | accepts 20 globals, two of them named `drv$w$w` |

So over-application, a worker reached from another worker, a wrapper or a
worker partially applied inside a constructor, and one global used at three
arities each hold. `fx20` and `fx20b` are refused at `lower.chiral:473`'s
site under both binaries, the class `LE57` owns, and each refusal names the
def and why.

**The fresh name collides, measured.** §4 H mints `h$w`, "with a further `$w`
while that name is taken". `ww-fresh` tests a candidate name against the
program's globals and never against the workers already minted in the same
pass, and the reader takes `$` inside a symbol. With `drv` and `drv$w` both
escaping, `drv$w` is taken, so `drv`'s worker is `drv$w$w`; `drv$w$w` is not
taken, so `drv$w`'s worker is `drv$w$w` too. The kernel re-check checks each
global against its own type and passes a `Sig` holding two globals of one
name; the emitter refuses the duplicate label. Today's binary compiles `fx25`
to exit 42, so H refuses an accepted program that lowers, and the refusal
names a def the program never wrote and blames the linked runtime. §4 H's
"Forbids" and §5's "a def that loads lowers" do not hold for it, and no gate
row reaches it. GHC takes its worker's identity from a fresh unique,
GHCWORKWRAP:838 "mkWorkerId work_uniq fn_id", so its split has no such clash;
H took the split and derived the worker's identity from a string.

**M3 measured a stronger edit than its name.** `p2`, `p5` and `p6` run M3 as
`z-step` over an empty global list, so `sp-body-of` returns `(t-type 0)` for
every body, `bind-ok` fails on a lambda depth of 0, and every candidate drops.
`p6m3` adds M3 as named, the bodies read and credit only at a declared `q0`:

| input | `M3-no-credit` (the probes' row) | M3 as named |
|---|---|---|
| `fx5` | `drv-a`, `drv-b` `w w` | the same |
| `fx17` | `k0` `w` | `k0` `0`: the rewrite removes its only occurrence |
| `fx18` | `k0` `w`, `k1` `w`, no worker | `k0` `w`, `k0$w` `0`, `k1` `w` |
| `prog/compiler.prog` | 0 of 73 at `q0` | 2 of 73 at `q0` (peak 611 MB) |

So M3 reddens R5 and R17 through `fx18`'s `k1`, and leaves R2's driver read
and `fx17` green. The mutant still reddens named rows.

**FIXes, in place.**
- The M3 row reddens R5 and R17 (`fx18`'s `k1`), names `p6m3` as its basis,
  and says the probes' rows drop every candidate; R2 is struck from it.
- The sentence after the mutant table says M3 leaves `fx17`'s `k0` at `0`.
- §2's revision measurements carry a dated correction on the M3 column.
- Frontmatter `status: draft` to `blocked`; the header notes this section.

**FLAGs.**

FLAG 1, for the session, blocking. **H refuses `fx25`, an accepted program
that lowers today, through a worker name minted twice, and no gate row reaches
it.** One sound form, the session's to measure: the fresh name is drawn
against the program's globals and every worker already minted in the pass,
threaded through `ww-map`, so two splits never share a name; the gate owes a
row for `fx25` reading two distinct workers and exiting 42, and a mutant that
freshens against the program's globals alone (H as built). *Question,
verbatim:* "Does the split draw each worker's name fresh against the program's
globals and every worker the pass has already minted, and do `fx25` and a
mutant that freshens against the program alone join the gate?"

**Prior art.** `FD-203` pins both published passes. GHC's worker carries a
fresh unique (GHCWORKWRAP:838), which is the property FLAG 1 asks of H's
name.

**Owed outside this run.** `enforcement/N84` stays blocked on this row and is
cited only. `FD-203`'s claim cites this design's §2 at `:238-252`, which now
lands in the third revision's measurements; the prior-art paragraph it means
sits at `:313-346`. `records/findings.md` is cited by line, and the repair is
the session's.

**Next step.** The session re-runs `element-design` on this row against FLAG 1,
with `fx25.prog` as input, and this design is re-audited.

## 11. Design re-audit, 2026-11-18, fifth

`pipeline-audit` at DESIGN level on Shape H with workers named by `E310`'s
form, at `b5d8bee4`. **Verdict: PASS.** No blocking FLAG. `git diff --stat
1d9a4df4 HEAD -- lib prog/compiler.prog bin` is empty, `bin/chirality-bin` is
byte-identical to §2's `base.c1`, and the saved `Y.c1` and `Y.c2` are
byte-identical at 2,118,008 B (compared with `cmp`, left unbuilt). Each compile and
run went one at a time under `tools/contain/contain.sh -m 1024 -t 900`. New
fixtures sit in the session scratchpad `le50y/a5/`: `fx26.prog`, `fx27.prog`,
a copy of `fx25.prog`, and `run5.sh`.

**What holds.** Every citation §1 to §6 carries reads as stated, the new ones
included: `E310`'s SPEC at `:6` (`status: audited`), `:20` (the form), `:48`
(the lifted-field site), `:126-127` (the module comment), `:158` (`lbl-lift`
at `:195`) and `:284` (a new kind as the way a later invention joins);
`lib/lowering/label.chiral` absent at HEAD; the delimiter set at
`lib/surface/sexp.chiral:72-78`, `(` among it; `lift-lifted` at
`specialize-singleton.chiral:195` and `app-g ... lifted` at `:231`; PRB-196,
PRB-220 at `problems.md:2683`, `:2911`; `CK62` at `checker-core-arc.md:680`;
`FD-203`'s "mkWorkerId work_uniq fn_id" at `findings.md:5992`, and its claim
now citing this design at `:328-361`, which still lands on §2's prior-art
paragraph. Every citation §7 to §10 held, re-read where a doc moved since
`d0941879` (`findings.md`, `problems.md`, `checker-core-arc.md`), reads the
same. `libY/lowering/label.chiral` is `E310`'s step 1 text verbatim plus the
one `lbl-w` line, and `libY/`'s `specialize-singleton.chiral` differs from
`libX/`'s by the import, `ww-fresh` removed and `ww-map` calling `(lbl-w nm)`,
215 added and 6 removed against `lib/`, as §2 states. R13's list is
seventeen fixtures and §6's twenty-two files count true. Not phantom: no root
in `prog/` or `tools/` re-checks the `Sig` after the pass. The tier note of
§8 on `.planning/protocol/reconcile.md:102-127` stands unchanged.

**The dependency on `E310`.** Honest. The split calls `lbl-w`, which lives in
a module the tree does not hold until `E310`'s step 1 lands, and §1, §5 and
§6 each say the implement step waits on it while the mint does not. `lbl-w`
keeps `E310`'s form: kind `w`, zero numeric fields, the one source name last,
built by `lbl-shut`. None of `E310`'s mutant needles (Phase 112's M1 to M4,
Phase 70's M4 and M5, `opt-census.sh`'s `(lbl-shut "case" `) matches the
added line, so each still matches the module once, and no reader of the
module (`disp?`, the `e256` and `e258` prefix tests) tests a head `#(w:`
could open. `E310` edits `specialize-singleton.chiral:195`, the file this
row edits, and the blocking order serializes the two. The roster row at
`lowering-and-emit-arc.md:691` already carries `E310`; §1's sentence saying
it read "none" was stale.

**Re-run.**

| run | result | peak |
|---|---|---|
| `fx25` by `Y.c1` | compile exit 0; exit 42 | 19 MB |
| `fx25` by `X.c1`, M14 | compile exit 1, `duplicate label (an object def collides with the linked runtime): drv$w$w` | 11 MB |
| `fx25` by today's binary | compile exit 0; exit 42 | 18 MB |
| `p7` over `fx25` (`libY/`) | H accepts 20; `#(w:drv)` and `#(w:drv$w)` `0 w`, `drv` and `drv$w` `w w`, no name repeated; output identical to §2's saved run | 9 MB |
| `p7x` over `fx25` (`libX/`), M14 | H accepts 20; no `#(w:` global; `drv$w$w` repeated | 10 MB |

**The attacks on the name.**

| fixture | the program | result |
|---|---|---|
| `fx26` | `fx25`'s frame with a source `(def #(w:drv) ...)` beside an escaping `drv` | `Y.c1` compile exit 1 at load, `(def name ty body) or (def name body)`: the reader ends the atom `#` at `(`, so the def has the wrong shape |
| `fx27` | source globals `#`, `#w` and `w:drv` beside `drv`, each passed bare to `app2` | `Y.c1` and today's binary exit 42; `p7` reads 24 globals and four workers `#(w:drv)`, `#(w:#)`, `#(w:#w)`, `#(w:w:drv)`, none repeated |

So a source name cannot spell a worker, and a source name holding `#` or `:`
yields a distinct worker. The worker of a worker does not arise: `ww-map`
walks the threshold table built from the program's globals once, so a worker
is never a split candidate, the lifted field bodies stay outside the
candidate domain as at HEAD, and `front-load` runs the pass once per compile
(`compile-front.chiral:518`; the probe callers compose it once). Were a name
field itself a label, `#(w:` plus the field plus `)` is still one-to-one in
the field, and every kind in the module is colon-free, so the first colon
after `#(` fixes the kind and `#(w:...)` equals no other invention
(inference from the module text). A source program with two globals of one
name is the loader's and `CK62`'s, upstream of this pass.

**Position sweep.** The row now formats a label through `lbl-w`. The
position's class, a source name that spells an invented label (PRB-196), is
answered by construction in `E310`'s form and measured above by `fx26` and
`fx27`; `lbl-w` adds a kind to that primitive and designs none of its own.

**Prior art.** GHC's worker identity is a fresh unique (GHCWORKWRAP:838,
`FD-203`); `E310` gets distinctness by form. `E310`'s own prior art stays
unpinned and owed by its SPEC §5; nothing here waits on it.

**FIXes, in place.**
- §1's blocking-condition bullet says the roster row carries `E310` and names
  `CK62`, in place of the stale "still reads none", with the line count held
  so `FD-203`'s `:328-361` still resolves.

**FLAGs.** None blocking.

**Owed outside this run.** The roster row at `lowering-and-emit-arc.md:691`
puts `checker-core/CK62` inside its blocking-condition cell, while §5 says
this row does not wait on it; the cell is the session's to word. PRB-220's
evidence lacks `fx26` and `fx27`; adding them is the session's.
`enforcement/N84` stays blocked on this row and is cited only.

**Next step.** The session runs `python3 tools/pack/pack.py
lowering-and-emit/LE50 --mint`; this run wrote the design file alone.
