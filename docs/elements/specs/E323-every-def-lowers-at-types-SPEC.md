---
element: E323
slug: every-def-lowers-at-types
title: "**Every def lowers at its type's arity and no call has a lambda at its head: eta-expansion at the def, a let at the redex, re-checked by …"
design: arcs/parts/lowering-and-emit-LE57.md
status: audited
updated: 2026-11-22
---

# E323 SPEC: **Every def lowers at its type's arity and no call has a lambda at its head: eta-expansion at the def, a let at the redex, re-checked by …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE57.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

## 1. Deliverable

- **After this runs:** `front-load` hands the closure pass a `Sig` in which every def whose
  residual is cheap (step 1) has a body at least as many lambdas deep, through annotations, as
  its type has Pi binders, every other def is as the pass found it but for its redexes, and no
  application has an annotated lambda at its head, but for a block's body `seal-erase` places at one after the re-check (§5); each global the pass expanded or whose body
  held a lambda-headed application has been re-checked by the loader's own `check` against the
  rewritten `Sig`, and a refusal fails the compile naming the def. `fx7`, `fx20`, `fx20b`, `L1`,
  `L2`, `L4`, `L5` and `L6` exit 42, `f8` and `f8c` exit 7, `e256_short_chain` exits 11,
  `e256_chain_blame` exits 9, and `e256_callee_fails` exits 3 with `hh`'s arm admitted. `pj`, `L3`
  and the five `e323/` fixtures of step 2 are left unexpanded and refused as today.
  `e323/placed-block` exits 41 and `c09_seal_pure` compiles as today, each holding a literal
  `seal` block the re-check reads before `seal-erase` places it. The
  compiler blob compiles in one `ca-round`; `mach-galo` and `mach-gbnw` are left unexpanded.
  R4 is reached from every annotated head, so no application in that `Sig` has at its head an
  annotation over a variable, a global, a primitive, an application or another annotation, but
  for a head `seal-erase` places after the re-check: `e323/ann-prim` exits 7, `e323/ann-prim-targ` 9,
  `e323/ann-prim-app`, `e323/ann-app`, `e323/ann-var` and `e323/ann-nested` 7, each ELF equal to
  its unannotated control's. `e323/ann-let` and `e323/ann-let-bare`, a let under the annotation
  at a literal, keep today's refusal, and `e323/ann-ctor` its load refusal. Over a spine of
  variables R4 drops the annotation over any head but a lambda, quantities read off `T`, and R2
  or R3 follow, so an annotated let applied to a variable lowers: `e323/ann-let-var` exits 7.

  ⚑ *Revisit, 2026-11-22, trigger `LE92`'s design (`docs/arcs/parts/lowering-and-emit-LE92.md`
  §5, §6): R4 was reached only inside an R1 rewrite or `etd-def`'s output (§6), and its head list
  lacked `t-prim` and `t-ann`, so `((the (-> I64 I64 I64) +) 3 4)` and `((the T (g 1)) 2)` kept
  their annotation and were refused at lowering. `LE92` folds here (step 1).*

  ⚑ *Revisit, 2026-11-22, trigger `LE81`'s DESIGN audit (`docs/arcs/parts/lowering-and-emit-LE81.md`
  §3, §6, probe a1): this said every def short of its type is expanded. Expanding a residual that
  runs code changes the program: a1's expansion loads and runs `inc` at each application of a
  stored partial application (§2, the cheap test). The pass now expands only a def whose residual
  is cheap (step 1), and every other shallow def is `LE81`'s, lowered at its own depth. Read
  under the test, `pj`, `mach-galo` and `mach-gbnw` push two or more arguments into a field
  variable and are not cheap, and `L3` scrutinises an application; each was expanded here before.*
- **Chosen shape:** Shape A, eta at the def and a let at the redex as one Term pass after
  `specialize-singletons` and before `seal-erase`, re-checked there, with `LE61` folded (design
  §5, `:358-386`), the change set widened as the DESIGN audit found (design `:199-204`, question
  4 `:381`), and eta gated by the cheap test (step 1), with `LE92` folded: R4 reached from every
  annotated head, `t-prim` and `t-ann` in its head list (`lowering-and-emit-LE92.md` §5, Shape R).

  ⚑ *Revisit, 2026-11-22, trigger `LE86`'s residue item 2
  (`docs/arcs/parts/lowering-and-emit-LE86.md:346-352`): this said the pass and its re-check run
  after `seal-erase`. `seal-erase`'s output is outside kernel typing: it places `s` as the type
  `Unit` and the block's body where the call stood (`seal-erase.chiral:5-10`), and the kernel
  refuses both a `Unit` at a `Region` and a bare lambda at an application's head (§2, placed
  blocks). `c9` (`tools/test/samples/e39/mods/e39-c09.chiral:8`, Phase 58, compiles today) lands
  in the change set by the head `seal-erase` exposes and would be refused. The pass and its
  re-check now run on `specialize-singletons`' result, which the kernel types, and `seal-erase`
  runs on the re-checked `Sig`, as it does at `HEAD`.*
- **Non-goals:**
  - The prototype's measurement devices: `libPX/`'s hold-out of the two Mach projectors by name
    (`le57a/libPW/lowering/upper/eta-def.chiral:157`) and `libPN/`'s skip of a global whose
    input already refuses (`etd-ok?`, `etd-keep`, `:202-208`). Neither ships (design question 5
    `:382`, question 6 `:383`).
  - A def whose computed prefix is shared across calls (`LE29`).
  - A shallow def whose residual is not cheap. The pass leaves it as it found it, and `LE81`
    lowers it at its own lambda depth (`lowering-and-emit-LE81.md` §5, step 4).
  - An application whose head is a let or a case over a non-variable argument: it keeps today's
    `higher-order application` refusal (design Shape A, Forbids, `:328-332`). §4 makes it the
    surviving refusal the re-pointed gate rows read.
  - Removing the closure pass's short-chain cause (`closconv-driver.chiral:192`); §2 records
    which programs still reach it after this build, and §5 names its home.
  - A per-pass value check (`enforcement/N23`, cited by question 4).

## 2. What the code forces

Read against `HEAD` at `ab81cf74` (`lib/` unchanged through `d38d3e98`). The prototype was re-measured on `HEAD`'s `lib/` this run:
`lib/` copied to scratch with `libPW/`'s `eta-def.chiral` added and its `compile-front.chiral`
hunk applied (the tracked file is clean against `HEAD`), C1 built by `bin/chirality-bin` under
`tools/contain/contain.sh -m 1024 -t 900`: rc 0, 2,113,912 B, peak 657 MB, the size the audit
measured on `libPW/`.

⚑ Re-taken at `HEAD` `a760dd07`, 2026-11-18, after `E261` (`ac52688e`), `E260` (`2409f649`) and
`E322` (`6fd43edc`) landed, against `E328`'s audited SPEC. Three rows moved: the seat (`E261`), the
globals entry (`E328`) and the Pi's fifth slot (`E260`), each corrected below. Every other line
this SPEC cites holds at `HEAD`: `compile-front.chiral:11-12`, `:20-22`, `:199-210`;
`closconv.chiral:360-364`, `:445`; `lower.chiral:217-218`, `:420`, `:473`;
`closconv-driver.chiral:181-192`; `loader.chiral:402`; `defunc-blame.sh` (unchanged since
`3a2d7a16`); `gate-closure-dispatch.chiral:190`, `:200`, `:208`, `:370-378`;
`closure-dispatch.sh:97-102`; `ledger.md:569`, `:576`; E315 SPEC `:200-245`, `:235-236`,
`:330-348`; E316 SPEC `:132-135`; the design, unchanged since this SPEC's audit. On `HEAD`'s binary
(`9a34400c`, `E322`'s), under `tools/contain/contain.sh -m 1024 -t 900`, `L7` and `L8` still
check `load: linear binder usage mismatch` and `fx7` still refuses `body is not a lambda chain`.

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the seat, `lib/lowering/compile-front.chiral:527` | the pass runs on `seal-erase`'s result in `front-load` | `((port-ok) (fl-ok (seal-erase (specialize-singletons sig))))`, inside `E261`'s `port-gate` case under the `tot-proven` arm (`:524-527`); `FL` already has `fl-err` (`:516`). `E316` step 1 rewrites this same call to case on `sp-run`'s result, `spr-ok s2` becoming `(fl-ok (seal-erase s2))` (E316 SPEC `:132-135`, which still names `:518`) | constrains: E323 edits `E316`'s `spr-ok` arm, inside `port-ok`, so the build starts from `E316`'s promoted tree, and never from `HEAD`'s line. ⚑ *2026-11-22: the pass ran on `seal-erase`'s result. It runs on `s2`, and `seal-erase` on its re-checked output (§2, placed blocks)* |
| the globals entry, `lib/typing/kernel.chiral:243`, `:252` | the prototype's `(Pair Str (Pair Term Term))` | `E328` lands before `E316` and this element (`.planning/DISPATCH-QUEUE.md:1729`) and makes the entry `(Pair Str (Pair Term GBody))`, `(data GBody () (gb-declared) (gb-defined (body Term)))`, one entry per name, with a `gb-declared` arm in every body reader by its kind (E328 SPEC `:30-33`, `:81-89`, `:103`). The prototype spells the old entry on 3 lines that ship (`etd-globals` `:153`, `etd-changed` `:184`, `etd-lookup` `:190`) and reads a body at 3 shipped sites (`:155-159`, `:186-188`, `:196-201`); its fourth site, `etd-ok?` (`:204-206`), is not carried. On `HEAD`'s loader a restatement leaves the declare's `(t-type 0)` entry behind the def's (`loader.chiral:427`), which `etd-def` expands and `etd-changed` lists a second time; under `E328` that entry does not exist | constrains: the 3 lines spell `GBody`, each body site takes `E328`'s arm (step 1); step 0 measures on `E328`'s tree, which `E316`'s promoted tree already is |
| the Pi, `lib/surface/syntax.chiral:25` | four fields | `E260` added the mark, `(t-pi q s dom cod m)`; the prototype matches four fields at `:27`, `:64`, `:76`, `:107`, `:127` and builds a Pi at `:27`, so it does not load on `HEAD`. A lam checked against a Pi whose mark is not 1 refuses a captured linear binder (`lam-capture`, `kernel.chiral:721-728`) | constrains: each pattern takes the fifth slot; `etd-sh` carries the mark into the Pi it rebuilds and no rule reads it. R1 removes the lambda the mark governed, and the re-check judges every expanded def under `lam-capture` |
| the import, `compile-front.chiral:20-22` | a new module beside `seal-erase` | `seal-erase` is imported at `:22`; `compile-front` cannot import `lower` (`:11-12`), and the prototype imports only `module/loader` | agrees: one import after `:22` |
| the arity, `compile-front.chiral:199-210`, `closconv.chiral:445` | the pass counts Pi binders the way the lowering and the closure pass do | `ty-kept-doms`, `ty-erased` and `arity` (`peel-pi-doms`) each walk the syntactic `t-pi` spine, kept and erased binders together; the prototype's `etd-pis` (`eta-def.chiral:127`) walks the same constructor | agrees |
| the lambda count, `closconv.chiral:360-364`, `lower.chiral:217-218` | through annotations | `peel-lams` skips annotations (`skip-ann`), as does `strip-lams`; `etd-peel` counts through `t-ann` | agrees |
| the short-chain cause, `closconv-driver.chiral:181-192` | `u-site-ok` stops refusing the five defs | after eta every expanded body meets `peel-lams` at `arity`. ⚑ *2026-11-22: this read "the line stays reachable by Phase 123's M1 alone". Every shallow def the cheap test declines still reaches it (`pj`'s `get-f`, `mach-galo`, `mach-gbnw`, step 2's R19, R20 and R22), until `LE81` retires it* | constrains: no gate row may assert that cause of a def the pass expands (`working-discipline.md:98`), so Phase 27 R4 and Phase 57 R17, whose `pick` is cheap, lose it (§3 step 3); Phase 123's rows on declined defs assert it, and `LE81`'s build re-pins them |
| the loader's check, `lib/module/loader.chiral:402` | one call over a global, by its type | `(check s2 (ctx-nil) seat-none bodyt (eval-term nil tyt))`; the prototype's `etd-recheck` makes the same call over the rewritten `Sig` (`eta-def.chiral:195-201`). `E328` rewrites `load-def` around it, and its completion branch makes the same call over `s` against the declared type (E328 SPEC `:58`) | agrees |
| R4's reach, `le57a/libPW/lowering/upper/eta-def.chiral:114-120`, `:78-84`, `:168-175` | R4 drops an annotation over a non-lambda head wherever a head is annotated (`lowering-and-emit-LE92.md` §4 Shape R) | `etd-rw-spine`'s `t-ann` arm hands the spine to `etd-app` only over a lambda and rebuilds any other annotated head as it stands (`:117-119`); R4 recurs through `etd-app` (`:79`, `:81-83`), so a head under two annotations is dropped twice once `t-ann` is in its list; `etd-head-lam?`'s `t-ann` arm answers true only over a lambda (`:172`). `lib/` holds no application whose head is an annotation (a scan of every `.chiral` under `lib/` for `(` then `(the`, comments stripped: 0) | constrains: three edits in step 1; the compiler's `E`, emission and change set do not move |
| names | `etd-*`, `eta-defs`, `EtdArg` free | no match in `lib/` or `prog/` | agrees |
| the refusal string | "naming the def" | the prototype prints `LE57 eta-defs broke a checked def: <def>: <msg>`; `E316` sets the house form `specialize-singletons broke a checked def:\n<msg>` | constrains: the message is `eta-expansion broke a checked def: <def>: <msg>` |
| Phase 27, `tools/test/defunc-blame.sh` | R1 to R5 need a new breaker; R6 does not move (design `:112-119`) | one breaker, `BREAKER` at `:132`, judged once in `measure` (`:199-238`); R6 runs `BASE_CC` (pinned `1a1734eb`, `:152`) over the same blob and expects `D_BASE`, `add2: family arity disagrees with the global's` (`:148`), which only `e256_short_chain` produces on that binary. M2 and M5 (`:330-360`) edit the short-chain path, which the new breaker never reaches | constrains: R1 to R5 read the new breaker; R6 keeps `e256_short_chain` as its own blob, judged as today; M2 and M5 are re-aimed at the arm cause; R5's `SYMPTOM` (`:146`) and R4's discriminant (`:147`) move with the breaker |
| Phase 57, `prog/gate-closure-dispatch.chiral:190`, `:200`, `:208`, fixtures `tools/test/closure-dispatch.sh:97-102` | R17, R24, R28 re-pointed at refusals that survive | each row is `(gcd-row id fixture status needle note)`; fixtures resolve from `tools/test/samples/<name>.prog` by the loop at `:97-102`; the mutant red sets naming R17, R24, R28 are `M6`, `M7`, `M9`, `M10`, `M12`, `M14` (`:370-378`; `M9` at `:373` names R24) | constrains: three new fixtures appended to the loop, three rows rewritten, those six red sets re-pinned from the run |
| R24's subject, `prog/samples/e315/e256-callee-sh.chiral` | an arm calling a def that does not lower | `E315` step a4 moved `sh` there so the root's own extent holds no unlowerable def; `E315`'s refusal (step c, E315 SPEC `:200-245`) refuses a root def at `higher-order application` when the closure pass declined a form in its body | constrains: the re-pointed R24 fixture keeps its non-lowering def in a module under `prog/samples/e323/`, on `E315`'s precedent; `e256_callee_fails` and its module stay as they are and become an admission row |
| `E315` step c, item 6 (E315 SPEC `:235-236`) | not named by the design | `body is not a lambda chain` refuses a non-projector root def. ⚑ *2026-11-22: this read "after this build no def reaches `lower.chiral:473` short". A def the cheap test declines still does (`L3`, step 2's R21)* | constrains: item 6 keeps a reachable subject after this build, and `LE81`'s build is the one that leaves it none; no Phase 114 row (E315 SPEC `:330-348`) names it, so no row moves |
| `E316` Phase 117 R14 | moves to exit 42 here (design question 9 `:386`) | Phase 117 is unbuilt at `HEAD`; its R14 reads `fx7` refused by the lowerer (`docs/elements/ledger.md:569`) | constrains: step 3 flips R14 in `E316`'s judge once it exists |

**The surviving refusals, measured this run.** Three fixtures, each a let-headed call over a
non-variable argument at the bottom of the shape a moved row read, compiled under
`bin/chirality-bin` and under the scratch C1 above, 24 MB peak each:

| fixture (scratch name) | `bin/chirality-bin` | the prototype on `HEAD` |
|---|---|---|
| `g2`: `sh` at `(-> I64 I64 I64)`, body `((let (w a) (the (-> I64 I64) (lam (y) (+ y w)))) (+ b 1))`, passed bare to `ground` and used | refused, `defunctionalization refused: sh: its arm does not lower: higher-order application` | the same, byte for byte |
| `g1`: `g2`'s `sh` under `mid`, `hh`, used, `e256_chain_blame`'s route | refused, `defunctionalization refused: hh: its arm calls mid <- sh: extern does not lower: higher-order application` | the same |
| `g3`: `g2`'s `sh` called from an unused arm `hh`, `e256_callee_fails`'s shape | exit 3 | exit 3 |

The symptom clause of `g2` reads `skip chain for compile-main: compile-main: extern does not
lower: reference stays upper: sh` under both.

**The cheap test, measured 2026-11-22** at `23fa0738`, `lib/` clean, on `bin/chirality-bin`
(sha256 prefix `7aa1941e622d7ab194d0beb8`), each `bin/chirality run` under
`tools/contain/contain.sh -m 1536`, peak 18 to 29 MB. `eff` is `(lam (x) (let (w (write-fd 1
(str->bytes "e"))) (+ x 1)))` at `(=> I64 I64)`, so stdout counts its runs. The last column is
the pass's output as this SPEC specified it before the test, written by hand (the `*_eta` files).

| probe | the def, and the use | source as written | its expansion |
|---|---|---|---|
| a1 (`LE81` §2) | `mk : (=> I64 (=> I64 I64))`, `(lam (x) (let (z (eff x)) eff))`, held once as `(let (h (mk 3)) (+ (h 1) (h 2)))` | refused, `defunctionalization refused: mk: lambda chain shorter than its type` | **loads, prints `eeee`, exit 5** |
| a1's source trace | the same evaluation inlined: `(let (z (eff 3)) (+ (eff 1) (eff 2)))` | prints `eee`, exit 5 | |
| rec | `f : (-> I64 I64 I64)`, `(lam (x) (f x))`, held as `(let (h (f 1)) 7)` | refused, `f: lambda chain shorter than its type` | exit 7, where the source diverges at `(f 1)` |
| nul | `look : (-> I64 I64)`, `(add2 k5)`, `k5 : I64` a parameterless def, `(look 4)` | refused, `compile-main <- look: extern does not lower: body is not a lambda chain` | exit 9, `k5` now run at each application of a stored `look` |
| ovr | `g : (=> I64 I64 (=> I64 I64))`, `(lam (a b) (let (z (eff a)) eff))`, and `f` at the same type, `(lam (x) (g x))`, held as `(let (h (f 3 4)) (+ (h 1) (h 2)))` | refused, `f: lambda chain shorter than its type` | refused, `f: its arm calls g: extern does not lower: body is not a lambda chain` |
| `e256_chain_blame` | `sh` written `(lam (x y) (add2 x y))` | (refused today) | exit 9 |

a1 is the trigger: the expansion is accepted by the kernel at a `=>` residual and runs `eff 3` at
each of two applications where the source runs it once. `rec` and `nul` are the two cheapness
errors `LE81`'s audit found: a self-recursive residual that assumes its own expansion, and a
parameterless global taken as an atom where a reference to it is a call
(`lower.chiral:296-301`, `i-call` with no arguments). `ovr` and the field case below are
two more, found by this revisit, which `LE81`'s rule as written (`lowering-and-emit-LE81.md:260-280`)
admits:

- **A global head applied past its own depth.** `f`'s residual `(g x)` applies `g` to one
  argument, below `g`'s two lambdas, and `LE81`'s rule calls that cheap. The expansion pushes
  two more and calls `g` at three; the source runs `g`'s `let` at `f`'s second application
  and the expansion at its third, so each use of the stored `(f 3 4)` runs `eff 3` again once
  `LE81` lowers `g` at its depth. Today `g` does not lower, so the run shows only that the
  expanded `f` reaches `g` where the source refuses at `f`.
- **A variable head given two or more pushed arguments.** `pj`'s `get-f`, `mach-galo` and
  `mach-gbnw` return a field variable and receive two, three and two pushed arguments. A stored
  `(get-f r 20)` holds one of them: the source applies the field's closure to 20 once, and the
  expansion applies it again at each use. A field closure whose first application runs code is a
  lambda literal with a `let` between its lambdas, or a def `LE81` lowers at its own depth;
  neither lowers as a value today (the probe built one as a record field and the compile refused
  `lambda stays upper`), so this one is shown by the evaluation order alone, as a1's is.

Under the test of step 1 the measured defs fall as follows. Cheap and expanded: `pick`
(`e256_short_chain`, a variable given one argument), `sh` (`add2` at no arguments, two
pushed, `add2` at its full depth), `drv2` (`fx7`), `drv` (`fx20`, `fx20b`: the singleton pass
rewrites `(ops-f o)` to `inc`, `specialize-singleton.chiral:117`), `ops-f` and `voc-draw` (one
pushed into a field variable), `close2` (`L1`, the extern `backend-close` at no arguments),
`tag2` (`L2`), `g` (`L5`, lambdas in both arms), `k2` (`L6`). Not cheap and left: `get-f`
(`pj`), `mach-galo`, `mach-gbnw`, `f` (`L3`, its case scrutinises `(be-peek b)`), and the four
probes above. The probes' sources and outputs are archived in
`records/probes/session-5ac3cc62-le81-audit.tar.xz`, under `e323-rev/pr/` (`b1_*` a1, `b3_*` rec,
`b4_eta` nul, `h1_*` ovr, `b2_chain_eta`, `b5_*` the field closure), with a1's own under
`le81-audit/pr/`.

**Placed blocks, measured 2026-11-22** at `6ed10aee`, `lib/` clean, on `bin/chirality-bin`
(sha256 prefix `7aa1941e622d7ab194d0beb8`), each `bin/chirality check` or `run` under
`tools/contain/contain.sh`, peak 9 to 19 MB. `seal-erase` replaces `(seal A rho (lam (s u)
body))` by `body` with `u` as `(unit)` and `s` as the closed type `Unit`
(`seal-erase.chiral:5-10`, `sle-here` `:36-37`). The prototype's `etd-head-lam?` answers true
for a bare `t-lam` head (`le57a/libPW/lowering/upper/eta-def.chiral:169-173`), and R1' rewrites
only an argument whose quantity is known, which `etd-rw-spine` never supplies (`:106`, `:116`).
Each probe below writes a def as the re-check would read it.

| probe | the def | result |
|---|---|---|
| p0 | `tools/test/samples/e39/c09_seal_pure.prog` over `e39/mods`, as Phase 58 compiles it | compiles, 74,111 B, exit 0 |
| p1 | `c9` after `seal-erase`: `(lam (n) ((lam (x) (+ x 1)) n))` | refused, `load: cannot infer an un-annotated lambda` |
| p2 | `k1`'s `f` after `seal-erase`: `(h-get Unit (h-new Unit n))` at `(-> I64 I64)` | refused, `load: Unit is a type; a non-type was expected` |
| p3 | p2 at `(=> I64 I64)` | the same |
| p4 | `f : (=> I64 I64)`, `(lam (n) (+ ((the (=> I64 I64) (lam (x) (+ x 1))) n) (seal I64 (row) (lam (s u) (h-get s (h-new s n))))))`, `(f 20)` | loads; refused at lowering, `compile-main <- f: extern does not lower: higher-order application` |
| p5 | p4's `f` after `seal-erase`, its R1 site not yet rewritten; the re-check as step 1 first wrote it reads this with R1 applied, which leaves the placed `Unit` the kernel refuses | refused, `load: Unit is a type; a non-type was expected` |
| p6 | p4's `f` after R1 with the block intact, `(+ (let (x (the I64 n)) (the I64 (+ x 1))) (seal …))` | checks; runs, exit 41 |

Two routes put a def holding a placed block in the change set: a head `seal-erase` exposes,
which is `c9`, and an R1 site or an expansion beside a block, which is p4. `c9` is the tree's one
live instance. It sits in the `Sig` of Phase 58's `c09_seal_pure` root, and `etd-changed` reads
every global. `lib/` holds no call of `seal`, `seal-arr`, `seal-bytes` or `seal-harr`, and every
other fixture's block sits in a def at its full depth with no lambda head after placement (`e258/`,
`e259/`); `r3` to `r6`, `c08` and `c10` expose a head and are refused at load. Run before
`seal-erase`, the re-check reads `c9` with its `seal` call at the head and leaves it out of the
set, and it reads p4's `f` as p6, which the kernel admits. On the compiler `seal-erase` is the
identity, so the prototype's measurements above stand under either order. The cheap test reads
the pre-erase input: a residual holding a literal block is no cheap call, since a lambda is no
atom, and no shallow def in the tree holds one, so `E` does not move. Sources and outputs in
`records/probes/session-5ac3cc62-e323-rev2.tar.xz`, `e323-rev2/`.

**Annotated heads, measured 2026-11-22** at `d8c29efd`, `lib/` unchanged since `c8335ebc`, on
`bin/chirality` and on `e384c`, a C1 built by `bin/chirality-bin` from `HEAD`'s `lib/` with
`E384`'s step 2 applied by its SPEC audit's script (`apply.py` in
`records/probes/session-5ac3cc62-e384-audit.tar.xz`), rc 0, 2,183,551 B, peak 611 MB; probes
under `tools/contain/contain.sh`, peak 20 to 23 MB. `LE92`'s probes (a1 to a3, g1, g2, v1, k1,
k2, c1 and the controls s1 to s4, `records/probes/session-5ac3cc62-le92.tar.xz`) fix the
fixtures' text and values: a Term drop of the annotation over every non-lambda head lowers a1,
a2, a3, g1, g2 and v1, each ELF `cmp`-equal to its control's. Two more forms this run:

| probe | the form | `bin/chirality` | `e384c` | E384's M18 on `e384c` | E384's M19 on `e384c` |
|---|---|---|---|---|---|
| n1 | `((the (-> I64 I64 I64) (the (-> I64 I64 I64) +)) 3 4)` | `higher-order application` | exit 7, ELF equal to s1's | | |
| n2 | `((the (-> I64 I64) (the (-> I64 I64) (add 3))) 4)` | `higher-order application` | `higher-order application` | | |
| se4 | `((seal (-> I64 I64) (row) (lam (s u) (the (-> I64 I64) inc))) 6)`: `seal-erase` places `((the (-> I64 I64) inc) 6)` | `higher-order application` | exit 7, ELF equal to se7's | exit 7 | `compile-main: extern does not lower: higher-order application` |
| se6 | se4 over `ap`'s parameter `f`, `(ap inc 41)` | `compile-main <- ap: … higher-order application` | exit 42 | `compile-main <- ap: … higher-order application` | exit 42 |
| se7 | se4 with the block's body a bare `inc` | exit 7 | exit 7 | | |
| se1 | se4 at `(=> I64 I64)` | `load: type mismatch` | | | |
| se5 | `((the (=> I64 I64) (seal (=> I64 I64) (row) (lam (s u) inc))) 6)` | `higher-order application` | exit 7, ELF equal to se2's | | |

What this measures:

- **R4 widened covers what `E384` leaves.** `E384`'s strips stop at an atom (E384 SPEC
  `docs/elements/specs/E384-every-arrow-typed-head-applies-SPEC.md:77`), so an application under
  the annotation (a3, g2) or under two (n2) stays refused on `e384c`. R4's `t-app` clause
  unspines it, and its `t-ann` clause drops a nested annotation before the inner one is read.
  se5 is an annotation over a `seal` call at a head: R4's `t-app` clause drops it before
  placement, as `E384`'s `expr-app` strip does after.
- **`seal-erase` exposes an annotated head after the pass.** se4 and se6 hold the annotation
  inside the block's body, which is no head on the pass's input. The pass runs before
  `seal-erase` (LE-36), so R4 never reads it, and `seal-erase` places it at the head. `E384`'s
  strips lower both: se4 through `expr-app`'s strip (M19 refuses it, M18 does not), se6 through
  `rw-app-disp`'s (M18 refuses it, M19 does not). The kernel admits the form at `->` and
  refuses it at `=>` (se1, as `LE91`'s r4).
- **So `E384`'s strips keep a subject after this build.** `LE92`'s decision 5 retires them and
  M18 and M19 in this build, on the reading that no annotated atom head reaches the closure pass
  or `expr-app` once R4 is widened (`lowering-and-emit-LE92.md:255`). se4 and se6 do,
  and retiring the strips would refuse both. What R4 does take from `E384` is the subject of
  its rows R32 to R35 (E384 SPEC `:334-345`): each fixture's annotation is written in source,
  so R4 drops it before the closure pass, and M18 and M19 redden none of them after this build
  (E384 SPEC `:412-413`). Without new subjects both mutants could not fail
  (`working-discipline.md:97-101`). se4 and se6 are those subjects (step 3).
- **Over a spine of variables R4 drops over every head but a lambda.** Its all-variable arm
  (`le57a/libPW/lowering/upper/eta-def.chiral:79`) applies the annotated term with quantities
  read off `T` whatever it is, and R2 or R3 then push the variables into a let or a case. Handed
  every annotated head, it reaches a source-written let head: kv2, `(let (m 6) ((the (-> I64 I64)
  (let (k 1) (lam (x) (+ x k)))) m))`, is refused `higher-order application` on `bin/chirality`,
  and kv2_r4, its rewrite `(let (m 6) (let (k 1) (let (x m) (+ x k))))`, exits 7 (SPEC audit,
  2026-11-22, §9). R35 holds it. `LE93` keeps the non-variable spine (§5).

The `E384` lines this build reaches:

| `E384` line | what it holds | after this build |
|---|---|---|
| step 2, `app-head-x` and `head-ty` (E384 SPEC `:260-262`) | the strip and its type read | kept; reached by a head `seal-erase` places (se6) |
| step 2, `cwalk-app-head` and `rw-app-disp` (`:263-267`) | the two closure-pass strip sites | kept; `rw-app-disp`'s decides se6 |
| step 2, `expr-app`'s `(case (strip-ann head)` (`:283`) | the lowering strip | kept; decides se4 |
| step 3, M18 (`:309-311`), §4 (`:412`) | `app-head-x` unstripped, red R33 and R35 | kept; red set the se6 row alone |
| step 3, M19 (`:312-313`), §4 (`:413`) | `expr-app` unstripped, red R32 and R34 | kept; red set the se4 row alone |
| step 3, R32 to R35 (`:334-345`) | `e364`, `e384_ann_var`, `e384_ann_global`, `e384_ann_above`, values 42, 42, 42, 4 | values unchanged, each reached through R4; no strip decides them |
| §4's mutant reading (`:415-424`) | which strip each row's mutant reaches | stale after this build: M18 and M19 reach only se6 and se4 |
| §5 residue 3 (`:436-439`) | `((the T (g 1)) 2)`, no row | answered here by R4's `t-app` clause, R29 |

Sources, logs, the build scripts and the three diffs (`e384c`, M18, M19) are in
`records/probes/session-5ac3cc62-e323-rev3.tar.xz`, `e323-rev3/`.

- **Constraints carried into §3:** the build starts on `E316`'s promoted tree, after `E328`, and
  edits its `spr-ok` arm; `E328`'s entry and reader arms; `E260`'s fifth Pi slot; the refusal string above; the two measurement devices dropped; R6 split from
  the breaker; the re-pointed R24 def in a module; six Phase 57 red sets re-pinned; `E316`'s R14
  flipped; Phase 123; the cheap test and its least fixed point, with `pj`, `L3` and the two Mach
  projectors left unexpanded; R4 reached from every annotated head with `t-prim` and `t-ann` in
  its list; `E384`'s strips, M18 and M19 kept, their red sets moved to two Phase 57 rows on heads
  `seal-erase` places.
- **Refusals:** two. The seat: design question 1 (`:378`) puts the pass on `seal-erase`'s result, whose output the kernel refuses (placed blocks, above); `LE-36` (`records/lowering-and-emit.md`) moved it before `seal-erase`. `LE92`'s decision 5 (`lowering-and-emit-LE92.md:255`), retiring `E384`'s strips in this build: `seal-erase` places an annotated head after the pass (annotated heads, above, se4 and se6), so the strips stay; `LE-38` records it. The code admits Shape A and `LE92`'s Shape R otherwise as designed.

## 3. Change plan (ordered, commit-sized)

### Step 0: preconditions and the build condition, no commit
- `E328` and `E316` are built and promoted, in that order: `docs/elements/ledger.md:581` and `:569`
  read `built`, and Phases 127 and 117 are in `tools/test/run-tests.sh`. Otherwise stop; the row
  waits (design §6, blocking condition; the order E315 b to d, `E328`, `E316`, this element,
  `.planning/DISPATCH-QUEUE.md:1729`).
- `E384` is built: Phase 57 holds R30 to R35 and M16 to M19 (E384 SPEC §3 step 3), the order
  `LE92` takes (`lowering-and-emit-LE92.md:255`, §5 order). M11's and M12's pins and step 3's
  Phase 57 rows read `E384`'s strips, and M12 carries M19's edit, which exists only once `E384`
  is built. Otherwise stop; the row waits. ⚑ *2026-11-22, SPEC audit: this let the build go
  ahead without `E384`, step 3's Phase 57 part waiting for it, which left M12 with no M19 edit to
  carry and §4's baseline and expected lines unmet; `LE92` decision 5 (`:255`) and §5 put `E384`
  first.*
- **The build condition.** On `E316`'s promoted tree, copy `lib/` to scratch, add
  `libPW/`'s `eta-def.chiral` **without** the hold-out by name (`:157`) and with step 1's cheap
  test and expanded set in its place, and the `front-load` call in `E316`'s `spr-ok` arm as step 1 writes it, with no
  `etd-keep` (a kept skip would pass a global the build refuses), plus `libPNt/`'s stage marks in
  `compile-all.chiral` (`LE57-FRONTLOAD-DONE`, `LE57-ROUND`, `LE57-EXCL`), and one mark of this build's own in `front-load`, a line `LE57-ETA <name>` per name in `E`, since no `libPNt/` mark prints the expanded set. Build C1 with the
  promoted binary, then run C1 over the compiler blob with `le57a/trace.sh`, one compile, under
  `tools/contain/contain.sh -m 1024 -t 900`. Probes: `records/probes/session-5ac3cc62-le57.tar.xz`,
  `le57a/` (`trace.sh`, `libPNt/`, `libPW/`). The trace's ELF is C2 of the marked tree: its
  size and a `cmp` against C1 are recorded, and they set where step 1 expects its first
  agreement.
  - **Build:** exactly one `LE57-ROUND`, no `LE57-EXCL` line, rc 0, no `LE57-ETA` line naming `mach-galo` or `mach-gbnw`
    (the lines recorded as the compiler's `E`), and the trace's ELF equal to C1, as `libPW/` converged at
    C1 == C2 == C3 with the two projectors held out (design `:212-213`).
  - **Stop:** anything short of the build line: a second `LE57-ROUND`, any `LE57-EXCL`, an
    `LE57-ETA` line naming either Mach projector, or the 1,024 MB cap. Then this SPEC goes to `status: blocked` and
    the row to `revisit` against the design, the trigger this measurement. Nothing is built.

  ⚑ *2026-11-22: the build line read "the trace's `pj`-shaped reading holds for the projectors: no
  dispatcher arm of `mach-galo` or `mach-gbnw` refuses", and the stop named their arms `$p1_5_3`
  and `$p0_10_2` (`branch not a ctor`, `lower.chiral:420`). Under the cheap test neither projector
  is expanded (§2), so the pass leaves the compiler's two shallow defs as they are and design
  question 6 no longer reaches this element; the arms are `LE81`'s if they refuse there. The
  build still starts from `E316`'s promoted tree, since step 1 edits `E316`'s `spr-ok` arm.*
- `run-tests.sh` holds no `run_phase 123`, and no SPEC or part names Phase 123 besides this one.
  117 to 121 are claimed by `E316` to `E321`; 122 is `E322`'s, dispatched at `HEAD`
  (`run-tests.sh:431`); `E325` takes 124 (E325 SPEC `:73`), `E326` 125, `E327` 126, `E328` 127.
  If any SPEC lands first holding 123, this element takes the next free number.
- The suite's baseline saved on the promoted binary, by the one agent holding the gate.

### Step 1: the pass, the re-check, `front-load`
- **Target:** `lib/lowering/upper/eta-def.chiral` (new); `lib/lowering/compile-front.chiral`,
  the import after `:22` and `front-load`'s `spr-ok` arm.
- **Change:**
  - The module from `libPW/` less its measurement devices: `EtdArg`; the shift `etd-sh` and its
    list, entry, atom, arm and `Maybe` walkers, exhaustive over `Term` with no default arm and
    `seal-erase`'s cutoffs; the normaliser `etd-app` with R1, R1', R2, R3, R4 and `etd-arms`;
    `etd-rw`, R1 in every body; `etd-pis`, `etd-peel`, `etd-lams`, `etd-vars`, `etd-def`;
    `etd-globals` calling `etd-def ty b1` for each name in `E` and by no name test; `eta-defs`; the change set
    `etd-changed` as `libPW/` widened it (`etd-redex?`, `etd-head-lam?`, every global expanded
    or holding a lambda-headed application); `etd-recheck` over that set against the rewritten
    `Sig`. `etd-ok?` and `etd-keep` are not carried. A header in `seal-erase`'s form states the
    four rules, the seat, the cutoffs and the change set, citing the design.
  - **The cheap test and the expanded set `E`** (new, about 60 lines, `etd-cheap`, `etd-atom?`,
    `etd-fix`). Read off the pass's input: for each global `g`, `d_g` is its body's leading
    lambdas through annotations (`etd-peel`) and `n_g` its Pi spine (`etd-pis`); for each extern
    `p`, `n_p` is the Pi spine of its type in `sig-prims` (`kernel.chiral:253`). `L_g`, the depth
    `g` lowers at after the pass, is `n_g` when `g` is in `E` or `d_g = n_g`, and `d_g`
    otherwise. A def with `d < n` enters `E` when its residual `R`, the term under its `d`
    lambdas after `etd-rw`, satisfies `cheap(n - d, R)`:
    - `(the T e)`: `cheap(m, e)`.
    - a lambda: true at `m = 1`; above it, `cheap(m - 1, body)`.
    - a case whose scrutinee is a variable: every arm and the default cheap at `m`.
    - a let whose bound value is an atom: its body cheap at `m`.
    - a head applied to `k >= 0` atoms, the spine read through annotations: a variable when
      `k = 0` and `m = 1`; a global `g` when `k + m <= L_g` and either `k < d_g`, or `k = d_g`
      with `g` in `E`; an extern `p` when `k + m <= n_p` and `k < n_p`.
    - anything else is not cheap.

    An **atom** is a variable, a literal, a type term, a global with `d_g >= 1` or in `E`, or an
    extern with `n_p >= 1`. A global with `d_g = 0` outside `E` is a call (`lower.chiral:296-301`),
    so it is no atom. **`E` is the least fixed point:** start empty, add every shallow def whose
    residual is cheap against the set so far, stop when a round adds none. Every clause reads
    `E` positively, so the rounds only grow and end within the count of shallow defs. A def
    cheap only by assuming itself, `(lam (x) (f x))` under `(-> I64 I64 I64)`, never enters.

    Why: a cheap residual performs no effect, cannot trap (the kernel refuses a non-exhaustive case,
    `kernel.chiral:1756`) and cannot diverge (its only calls are to defs entered into `E` before it, at their own depth), so
    delaying it from the `d`-th application to the `n`-th moves no effect, trap or divergence, and a stored partial application holding `j` arguments, `d < j < n`, did
    nothing observable in the source that the expanded form repeats. It does repeat bounded work at each use of such a stored application, which the source ran once: the residual's case and lets, its calls into `E`, and the cell a global-reference atom builds (a nullary `Con`, `closconv.chiral:1118`, a boxed cell when its type is one, `erase.chiral:318`); no row measures that cost. A variable head takes one pushed argument at most,
    since the closure it holds may run code at a partial application. A global head lands at no
    more than `L_g` arguments, since past `d_g` with `g` outside `E` the source runs `g`'s body
    at an earlier application than the pushed call. An extern runs only saturated. The pushed
    arguments are variables and the scrutinee and bound value stay in place, so no argument's
    evaluation moves (`LE81` §5). `etd-globals` calls `etd-def` only for a name in `E`, and
    `etd-changed` lists a name in `E` or a body holding a lambda-headed application. A shallow
    def outside `E` is passed through with `etd-rw` alone.
  - **The entry, as `E328` spells it.** `etd-globals`, `etd-changed` and `etd-lookup` take
    `(Pair Str (Pair Term GBody))`, `etd-lookup` answering `(Maybe (Pair Term GBody))`. Each body
    site takes `E328`'s arm by its kind (E328 SPEC `:84-89`): `etd-globals` rewrites entries, so
    `gb-defined b` becomes `gb-defined` of the rewritten body and `gb-declared` is carried
    unchanged; `etd-changed` collects names and omits a `gb-declared` entry; `etd-recheck` judges a
    body and fails closed on `gb-declared`, `(some (str-cat nm ": declared and never defined"))`.
    No loaded unit holds a pending entry, since `load-close-unit` refuses it at load (E328 SPEC
    `:81-82`).
  - **The Pi's mark.** Each `t-pi` pattern takes `E260`'s fifth slot, and `etd-sh` rebuilds the Pi
    with the mark it read.
  - **R4 from every annotated head** (`LE92`, three edits to the prototype's arms):
    `etd-rw-spine`'s `t-ann` arm hands every annotated head to `etd-app`, its `_` arm
    `(_ (etd-app (t-ann (etd-rw tm) ty) as))` in place of `(_ (etd-spine (etd-rw f) as))`
    (`libPW/…/eta-def.chiral:119`); R4's arm for a spine not all variables drops the annotation
    over `t-prim` and `t-ann` beside `t-app`, `t-global` and `t-var` (`:80-84`), and keeps it
    over a lambda, a let or a case, which are not inferable once bare (§2's p1, `LE92`'s k2s);
    `etd-head-lam?`'s `t-ann` arm answers true over any annotated head (`:172`), so every global
    R4 changes is in `etd-changed`. Each head R4 drops over is inferred by the kernel, so the
    dropped form is checkable, and an annotation has no run-time meaning (`lower.chiral:305`).
    The header's account of R4 says it is reached from every annotated head.
  - **`E384`'s strips are not retired.** `seal-erase` places an annotated head after the pass
    (§2, annotated heads, se4 and se6) and `E384`'s strips lower it. `app-head-x`, `head-ty`,
    the two closure-pass sites and `expr-app`'s `(case (strip-ann head)` stay as `E384` builds
    them. Step 3 gives M18 and M19 their new subjects.
  - `front-load`: `spr-ok s2` becomes `(let (e (etd-fix s2)) (let (s3 (eta-defs e s2)) (case (etd-recheck s3
    (etd-changed e (sig-globals s2))) ((some w) (fl-err (str-cat "eta-expansion broke a checked
    def: " w))) ((none) (fl-ok (seal-erase s3))))))`, inside `E261`'s `port-ok` arm; `E` is read once off `s2` and handed to both, since the extern clause reads `sig-prims` (`kernel.chiral:253`), which the entry list does not carry. Every input
    the re-check reads is a body the loader or `E316`'s re-check judged, with eta's rewrite and
    nothing else; `seal-erase` places blocks in the re-checked `Sig` and nothing re-judges its
    output, as at `HEAD`. The E256 comment above `FL` (`:510-515`) gains one line naming the pass
    and its seat before `seal-erase`, and the module header says why: `seal-erase`'s output is
    outside kernel typing (§2, placed blocks). ⚑ *2026-11-22: this ran `eta-defs` on
    `(seal-erase s2)` and re-checked that, which refuses `c9` and any changed def holding a block
    that names `s`.*
- **Build rule:** build-new from the promoted binary, test, promote. Generations from the same
  blob until two consecutive agree, a non-empty check before every `cmp`, a stop at `C4`. In the
  compiler the pass expands only defs `libPX/` expanded too, the one-push Mach projectors among them (`mach-pro`, `mach-ret`, `mach-lsc`, `mach-lsb`, `mach-dat`, `mach-tca`, `mach-clb`, `mach.chiral:71-130`), and leaves the multi-push ones as `HEAD` has them, so the first agreement is expected at `C1 == C2`, the
  agreement step 0's `cmp` found and its `LE57-ETA` lines list. ⚑ *2026-11-22: this expected the two Mach projectors to expand
  and the compiler's emission to move by 4,096 B (design `:250-260`), first agreement at
  `C2 == C3`.* `lib/` holds no annotated head (§2, R4's reach), so R4's three edits move no
  byte of the compiler and step 0's build condition stands without them.
- **Size:** M, about 244 lines new, about 8 in `compile-front`.

### Step 2: Phase 123 and its fixtures
- **Target:** `tools/test/samples/e323/` (new); `tools/test/eta-def.sh` (new);
  `prog/gate-eta-def.chiral` (new judge); `tools/test/run-tests.sh`.
- **Change:**
  - Fixtures from the archive, each with a header naming its row: `fx7`, `fx20`, `fx20b`, `pj`,
    `f8`, `f8c` (`le57/`), `L1` to `L8` (`le57a/`, importing `prog/prapanca/backend`), each with
    a `compile-main`, so under `tools/test/samples/` (`e256_short_chain.prog:17-19`). Five more
    from §2's cheap-test table and this audit's lambda probe, each importing `prelude/prelude` and `ports/ports` with `eff` as
    §2 gives it: `e323/a1-effect-once.prog` (a1 as written, `mk` shallow), `e323/rec-stored.prog`,
    `e323/nullary-atom.prog` (with `add2`), `e323/over-depth.prog`, `e323/lambda-depth.prog` (§7's `c1`).
    One from §2's placed-block table, importing `prelude/prelude` and `memory/seal` with `H`,
    `h-new` and `h-get` as `k1_pure_caller.prog:6-8` writes them: `e323/placed-block.prog` (p4).
    `tools/test/samples/e39/c09_seal_pure.prog` is read where it stands, resolved over
    `tools/test/samples/e39/mods` as `effect-row.sh:94` resolves it.
    Fourteen from §2's annotated heads, each importing `prelude/prelude`, the text `LE92`'s
    probes and this revisit's give: `e323/ann-prim.prog` (a1), `e323/ann-prim-targ.prog` (a2),
    `e323/ann-prim-app.prog` (a3), `e323/ann-app.prog` (g2), `e323/ann-var.prog` (v1),
    `e323/ann-nested.prog` (n2), `e323/ann-let.prog` (k1), `e323/ann-let-bare.prog` (k2),
    `e323/ann-ctor.prog` (c1), `e323/ann-let-var.prog` (kv2), and the controls written without the annotation,
    `e323/ann-ctl-prim.prog` (s1), `e323/ann-ctl-targ.prog` (s2), `e323/ann-ctl-app.prog` (s3),
    `e323/ann-ctl-var.prog` (s4).
  - Rows: R1 to R3 `fx7`, `fx20`, `fx20b` exit 42; R4 `pj` refused, `get-f: lambda chain
    shorter than its type`; R5, R6 `L1`, `L2` exit 42; R7 `L3` refused at lowering, `body is not
    a lambda chain`; R8 to R10 `L4` to `L6` exit 42; R11,
    R12 `f8`, `f8c` exit 7 under a 5 s timeout; R13, R14 `L7`, `L8` refused at load, `linear
    binder usage mismatch`; R15 `e256_short_chain` exit 11; R16 `e256_callee_fails` exit 3;
    R17 `e256_chain_blame` exit 9; R18 the compiler blob compiled by the candidate in one round,
    ELF non-empty, the trace's single `ca-round` read from a marked mutant-style build of the
    candidate (step 0's marks), no `LE57-ETA` line naming `mach-galo` or `mach-gbnw`, and
    no exclusion line. R19 `a1-effect-once` refused, `defunctionalization refused: mk: lambda
    chain shorter than its type`, stdout empty; R20 `rec-stored` refused, `f: lambda chain
    shorter than its type`; R21 `nullary-atom` refused, `compile-main <- look: extern does not
    lower: body is not a lambda chain`; R22 `over-depth` refused, `f: lambda chain shorter than
    its type`; R23 `lambda-depth` refused, `mk2: lambda chain shorter than its type`. R4, R7 and R19 to R23 read a def the pass leaves; `LE81`'s build flips each to
    what the source computes (R19 prints `eee` and exits 5, R20 times out, R21 exits 9, R22
    prints `eee` and exits 5, R23 prints `eee` and exits 5). R24 `placed-block` exits 41, an
    R1 site beside a literal block that names `s`; R25 `c09_seal_pure` compiles and exits 0, a
    head that `seal-erase` exposes. Each holds a block the re-check must not read placed.
    R26 `ann-prim` exits 7, R27 `ann-prim-targ` 9, R28 `ann-prim-app` 7, R29 `ann-app` 7, R30
    `ann-var` 7, R31 `ann-nested` 7, each ELF `cmp`-equal to its control's compiled by the
    candidate (R26 and R28 to `ann-ctl-prim`, R27 to `ann-ctl-targ`, R29 and R31 to
    `ann-ctl-app`, R30 to `ann-ctl-var`), a non-empty check before each `cmp`: the annotation
    over a primitive, a primitive over its type argument, a primitive applied, an application,
    a variable, and a nested annotation over an application. R32 `ann-let` and R33
    `ann-let-bare` refused, `compile-main: extern does not lower: higher-order application`, a
    let under the annotation at a literal, which R4 keeps (§5); R34 `ann-ctor` refused,
    `load: mk checked against a non-data type`; R35 `ann-let-var` exits 7, an annotated let
    applied to a let-bound variable, which R4's all-variable arm (`:79`) rewrites to `kv2_r4`'s
    lets.
  - Mutants, each a compiler built from the candidate's `lib/` with one edit, under the 1,024 MB
    cap, one at a time: **M1** `etd-def` answers `none`: R1 to R3, R15, R17 refused with
    today's messages, R11 and R12 still exit 7. **M2** every redex let at ω: R8 (`L4`) refused
    by the re-check naming `compile-main`, `let binds a linear value at quantity omega`; R11
    (`f8`) exit 124. **M3** the inner term unshifted: R15 refused by the re-check naming
    `pick`; the rows it reddens besides are pinned from the run. M2's `L4` pin is the falsifier of
    the widened change set: on the prototype's narrower set `L4` compiled under M2 (design
    `:234-238`). **M4** `etd-cheap` answers true: R19 prints `eeee` and exits 5, R7 exits 42, R4
    exits 42, R20 exits 7, R21 exits 9, R22 and R23 print `eeee` and exit 5. **M5** a parameterless global taken as an atom: R21 exits
    9. **M6** no fixed point, every shallow def taken as in `E` when the test asks: R20 exits 7, R22 as under M8.
    **M7** a variable head takes any count of pushed arguments: R4 exits 42, and R18 reads `LE57-ETA` lines naming
    `mach-galo` and `mach-gbnw`. **M8** a global head
    cheap at any `k < d_g`, `L_g` unread: R22 refused naming `f: its arm calls g`. **M9** a lambda cheap at any `m`, its body unread: R23 prints `eeee` and exits 5.
    **M10** the pass and its re-check on `seal-erase`'s output, `front-load` as step 1 first
    wrote it: R24 refused, `eta-expansion broke a checked def: f: Unit is a type; a non-type was
    expected`, and R25 refused, `eta-expansion broke a checked def: c9: cannot infer an
    un-annotated lambda` (§2's p5 and p1). **M11** `etd-rw-spine`'s `t-ann` arm left
    lambda-only, R4 reached only inside an R1 rewrite or `etd-def`'s output: R28, R29, R31 and
    R35 refused, `compile-main: extern does not lower: higher-order application`; R26, R27 and R30
    stay green, lowered by `E384`'s strips (§2, a1 and a2 under `expr-app`'s, v1 under
    `rw-app-disp`'s). **M12** `t-prim` dropped from R4's list, with Phase 57's M19 edit
    (`expr-app` reads the head unstripped): R26 refused, `higher-order application`. M19's edit
    alone leaves R26 green through R4 and M12's alone leaves it green through the strip, so the
    pair isolates the `t-prim` clause; R27 and R28 stay green through the `t-app` clause.
    **M13** `t-ann` dropped from R4's list: R31 refused, `higher-order application`, since the
    outer annotation is kept and `E384`'s strip uncovers an application. **M14** R4's list
    widened to `t-let`: R33 refused by the re-check, `eta-expansion broke a checked def:
    compile-main: cannot infer an un-annotated lambda` (`LE92`'s k2s); R32 stays at its
    lowering refusal, since its inner lambda is annotated. M14's pin is the falsifier of the
    widened `etd-head-lam?`, as M2's `L4` pin is of the widened set: with `etd-head-lam?`
    lambda-only beside M14's edit, `ann-let-bare` is not re-checked and refuses at lowering,
    which the build records once beside M14. Each pin is
    §2's hand-expanded run, §7's, `LE92`'s probes, or the prototype's (`pj`, `L3`, design `:213`, `:225`) and is re-taken
    from the built mutant.
  - `run-tests.sh`: `run_phase 123 "every def lowers at its type's arity, re-checked (E323)"
    eta-def.sh`.
- **Build rule:** `prog/gate-eta-def.chiral` is outside `prog/compiler.prog`'s import closure;
  the compiler blob's sha256 before and after the step is the check that it is byte-identical.
- **Size:** M, thirty-four fixtures of 3 to 10 lines and one read in place, about 125 lines of
  shell, about 185 of judge, fourteen mutant builds and M14's falsifier build. ⚑ *2026-11-22: twenty fixtures and ten
  mutant builds, before R26 to R34 and M11 to M14 (`LE92`); nineteen and nine before R24, R25
  and M10.*

### Step 3: the moved rows
- **Target:** `tools/test/defunc-blame.sh`; `prog/gate-closure-dispatch.chiral`;
  `tools/test/closure-dispatch.sh`; `tools/test/samples/e323_arm_refused.prog`,
  `e323_chain_blame.prog`, `e323_callee_fails.prog`, `e323_seal_ann_global.prog`,
  `e323_seal_ann_var.prog` (new); `prog/samples/e323/e323-callee-let.chiral`
  (new); `tools/test/samples/e256_short_chain.prog` (header); `E316`'s Phase 117 judge,
  `prog/gate-singleton-pass.chiral` (E316 SPEC step 2).
- **Change:**
  - New fixtures: `e323_arm_refused` is §2's `g2`, `e323_chain_blame` is `g1`, and
    `e323_callee_fails` is `g3` with `sh` imported from `prog/samples/e323/e323-callee-let.chiral`.
  - Phase 27: `BREAKER` (`:132`) is `e323_arm_refused.prog`. R3 reads `sh` in the cause segment;
    R4 reads `its arm does not lower` in it and `lambda chain shorter than its type` absent;
    `SYMPTOM` is `skip chain for compile-main: compile-main: extern does not lower: reference
    stays upper: sh`. R6 keeps `e256_short_chain.prog` as its own blob: `BASE_CC` over it must
    read `D_BASE` and the candidate over it must not, which an emitting compile satisfies. M2
    re-aimed: the arm cause spelled as the short-chain's, R4's falsifier. M5 re-aimed: the
    refused arm admitted to the sum. M1, M3, M4 keep their edits. Every expected line re-pinned
    from the run; the header's account of which rows nothing reddens (`:96-108`) re-measured.
  - Phase 57: R17 reads `e323_arm_refused`, status 1, needle `sh: its arm does not lower:
    higher-order application`; R24 reads `e323_callee_fails`, `exit 3`; R28 reads
    `e323_chain_blame`, status 1, `hh: its arm calls mid <- sh: extern does not lower:
    higher-order application`. The three fixtures appended to `closure-dispatch.sh:97-102`.
    The red sets of M6, M7, M9, M10, M12 and M14 re-pinned from the run, with one condition: a
    mutant that reddened R17, R24 or R28 before reddens its re-pointed row, or the row has lost
    its falsifier and the step stops.
  - Phase 57, `E384`'s strips (§2, annotated heads). Two fixtures, each declaring `seal` as
    `e39-c09.chiral:7` does and importing `prelude/prelude` alone: `e323_seal_ann_global` is
    se4, `e323_seal_ann_var` is se6, appended to the fixture loop. Two rows at the next free ids,
    R40 and R41 after `E395`'s R36 to R39 (E395 SPEC §2): `e323_seal_ann_global`, kind 0,
    `exit 7`, a global head under an annotation `seal-erase` places, lowered by `expr-app`'s
    strip; `e323_seal_ann_var`, kind 0, `exit 42`, the same over a variable, lowered by
    `rw-app-disp`'s. M18 and M19 keep their edits; M18's red set becomes the variable row alone
    and M19's the global row alone (§2's M18 and M19 columns), re-pinned from the run. R32 to
    R35 keep their values, reached through R4; the header's account of which strip each row
    measures (E384 SPEC `:334-345`) is re-written to say so. If M18 or M19 reddens no row,
    the strip it reverts has lost its subject and the step stops.
  - `e256_short_chain.prog:1-15`: the header states that the fixture emits since E323 and is
    Phase 123's R15, R6's control blob in Phase 27, and no longer Phase 57's.
  - `E316`'s Phase 117 R14 reads `fx7` exit 42 (design question 9).
- **Build rule:** the three `prog/` files are outside `prog/compiler.prog`'s closure; the blob's
  sha256 checked unchanged.
- **Size:** M, five fixtures and one module of 3 to 10 lines, about 45 lines across the two
  gates and the judge.

### Step 4: records
- **Target:** `docs/elements/ledger.md:576`; `docs/elements/catalog.md` E323 row; the arc's
  `LE57` and `LE92` roster rows; `docs/definitions/status-ledger.md`.
- **Change:** `E323` to `built` with the commit, the counts and Phase 123; the catalog row's
  `PAPER` advanced by the status ledger's rule; `LE57` to `built`, and `LE92`, folded, with it. `LE61` stays `closed`, folded.
  Both cells gain one clause: *an annotation over a variable, global, primitive, application or
  annotation at an application's head is dropped by R4 wherever it stands, and every global it
  changes is re-checked*.
  Both cells state the cheap test, and the catalog cell's sentence on expanding the two Mach
  projectors is replaced by their being left for `LE81`; both cells' seat, after `seal-erase`, reads before it (`LE-36`).
  The `[[banks/erasure]]` shard is owed to a `doc-audit` and is not written here.
- **Size:** S.

## 4. Conformance gate

- **Baseline:** on `bin/chirality-bin` at `HEAD`, `fx7`, `fx20b`, `L1`, `L2`, `L3`, `L5`, `L6`
  refused at lowering `body is not a lambda chain`; `fx20` and `pj` `lambda chain shorter than
  its type`; `f8`, `f8c`, `L4` `higher-order application`; `e256_short_chain` and
  `e256_chain_blame` refused; the five `e323/` fixtures refused as R19 to R23 read;
  `placed-block` refused at lowering, `compile-main <- f: extern does not lower: higher-order
  application`; `c09_seal_pure` compiles and exits 0 (§2, p4 and p0); Phase 27 and
  Phase 57 green on the refusals they assert. Of the `ann-` fixtures, on the promoted binary with
  `E384` built `ann-prim`, `ann-prim-targ` and `ann-var` lower by its strips and `ann-prim-app`,
  `ann-app`, `ann-nested`, `ann-let` and `ann-let-bare` are refused `higher-order application`
  (on today's binary all eight are), `ann-let-var` is refused `higher-order application` on
  both, and `ann-ctor` at load; `e323_seal_ann_global` exits 7 and
  `e323_seal_ann_var` 42 (§2, `e384c`). No Phase 123.
- **Expected:** Phase 123 green with M1 to M14 red at exactly their pins; Phase 27 green on
  the new breaker with R6 on its control blob; Phase 57 green with R17, R24, R28 on the `e323_`
  fixtures, R40 and R41 green, R32 to R35 at their values, M18 red at R41 alone and M19 at R40
  alone; Phase 117 green with R14 at exit 42; every other phase equal to the step 0 baseline
  row for row.
- **Named phase:** Phase 123, `tools/test/eta-def.sh`, judged by `prog/gate-eta-def.chiral`.
- **Mutant:** M1 (no eta) reddens R1 to R3, R15, R17; M2 (redex let at ω) reddens R8 by the
  re-check and R11 by the run; M3 (no shift) reddens R15 by the re-check; M4 (cheap always)
  reddens R4, R7, R19 (an effect run twice), R20, R21, R22 and R23; M5 (parameterless global an atom)
  reddens R21; M6 (no fixed point) reddens R20 and R22; M7 (a variable head takes any count)
  reddens R4 and R18; M8 (`L_g` unread) reddens R22; M9 (a lambda's body unread) reddens R23;
  M10 (the re-check after `seal-erase`) reddens R24 and R25 by the re-check, and Phase 58's
  `c09_seal_pure` row with them; M11 (R4 reached only inside R1) reddens R28, R29, R31 and R35; M12
  (`t-prim` dropped, with M19's edit) reddens R26; M13 (`t-ann` dropped) reddens R31; M14 (R4
  over `t-let`) reddens R33 by the re-check. Each is built and run, never inferred.
- **Done when:** the promoted binary passes Phases 123, 117, 57 and 27 with each mutant red at
  its pinned rows, Phase 57's M18 and M19 each red at its one new row, the compiler blob compiles in one round with neither Mach projector expanded,
  and the suite equals the baseline elsewhere.

## 5. Residue and links

- **Prior art.** No new fork at this stage: the seat, the rules and the change set are the
  design's. FD-200 (Linear Core) pins eta, beta and let-app validated by re-typing the output,
  the warrant the re-check follows; FD-149 pins the generic apply the design declines. Queried
  `records/findings.md` for `CorePrep` and `cheap`: no row. GHC's eta-expansion to manifest
  arity in CorePrep and its cheapness rule stay unpinned, owed to a `research` run; question 3
  rests on the tree's own semantics for a global and does not wait on it.
  ⚑ *2026-11-22, the cheap test:* GHC's CorePrep, pinned as `NMGHCPREP` under FD-236, expands a
  binding to the arity the simplifier recorded for its binder, not to its type
  (`NMGHCPREP:716-718`), and its argument note expands `case z of __DEFAULT -> g x` to
  `\y -> case z of __DEFAULT -> g x y` for a `g` of known arity two (`:1660`, `:1684-1689`): a push into
  a head of known arity, the global clause of step 1. The arity analysis that decides it,
  `GHC.Core.Opt.Arity`, is not pinned, so how GHC treats a lambda-bound variable's arity is not
  claimed here and stays owed research. OCaml expands nothing and calls at manifest arity
  (FD-149), the shape `LE81` takes for every def this test declines. Queried
  `records/findings.md` for `cheap`, `exprArity`, `etaExpand`: none treats the fork.
  ⚑ *2026-11-22, the seat before `seal-erase`:* FD-200 re-types a rewrite's output, which
  assumes the output is in the typed language; `seal-erase`'s is not (§2, placed blocks). GHC's
  CorePrep beta-reduces `runRW#`'s lambda argument (GHCCOREPREP:1101-1113, FD-143), the move
  `seal-erase` makes. The same pin says Core Lint reads `runRW#` applied to its lambda, before that inlining, and relaxes one rule there, jumps to join points inside the argument (GHCCOREPREP:1327-1334): the sealed form judged with its lambda intact, as this re-check now judges a block.
  Whether Lint also judges CorePrep's output, and that rule's text (Note [Linting of runRW#] in `GHC.Core.Lint`), are unpinned: queried `records/findings.md` for `Lint` with `CorePrep` and
  `runRW`, and no row treats it. Owed to a `research` run; the seat rests on the kernel's own
  refusals (p1, p2) and does not wait on it.
  ⚑ *2026-11-22, R4 from every annotated head (`LE92`):* no new fork; the shape is `LE92`'s.
  FD-228 item 3 (`records/findings.md:6582`) pins typed intermediate languages carrying types
  and dropping them before machine code, TIL type-checking each transformation's output: an
  annotation has no run-time meaning, and the dropped form is re-checked here. Queried
  `records/findings.md` for `ascription`, `type annotation` and `runRW`: one `ascription` row
  (`:743`, type parameters), none on erasing an ascription at an application head or on an
  ascription inside a sealed block. GHC's `ExprWithTySig` gone after desugaring stays unpinned,
  owed to a `research` run (`lowering-and-emit-LE92.md` §2, Prior art).
- **Deliberately unbuilt:**
  - The short-chain cause at `closconv-driver.chiral:181-192` and `compile-fn`'s `body is not a
    lambda chain` arm (`lower.chiral:473`): reached after this build by every shallow def the
    cheap test declines, and retired by `LE81` (`lowering-and-emit-LE81.md` §5, what retires).
  - `E315` step c's item 6, `body is not a lambda chain`: keeps a subject until `LE81` lands.
  - **Handed to `LE81`:** every def with `d < n` outside `E`, left by this pass with only `R1`
    to `R4` applied inside it, to be lowered at its own depth `d`: in the tree `pj`'s `get-f`,
    `mach-galo` and `mach-gbnw`, and each projector of LE-33's M records that receives two or
    more pushed arguments; in the gate `L3` and R19 to R23's defs. `LE81` reads `d` after `seal-erase`, which can raise it (a block whose body is a lambda, placed as a def's residual) and never lowers it, since it rewrites applications alone and keeps every type (`seal-erase.chiral:166-175`). The pass produces no
    over-application of a global, since every pushed call lands at no more than its head's
    `L_g`, so `LE81`'s over-application split serves only a user's over-application and the
    full-arity call of a def lowered at its depth. The annotation strip between leading lambdas
    of a def this pass leaves: `etd-def` rebuilds the chain only of a def in `E`, so `voc-draw`
    in `p1a-31` and `p1a-32`, two lambdas around an annotation under a two-domain type, is not
    touched here. A shallow def outside `E` is `LE81`'s by definition, so `LE81` needs no
    cheap test of its own.
  - Sharing a def's computed prefix: `LE29`.
  - A let- or case-headed application over a non-variable argument: today's refusal, the
    subject of the re-pointed rows. Under an annotation R4 keeps it (R32, R33), and
    `lowering-and-emit/LE93` holds it, annotated or not.
  - **An annotated head `seal-erase` places.** R4 never reads it (§2, se4, se6); `E384`'s
    strips lower it, and they stay for it. The kernel refuses the form at `=>` (se1).
  - **A head that `seal-erase` exposes.** The pass runs before placement, so a block's body
    placed at an application's head is not normalised: `c9`'s bare `((lam (x) …) n)` reaches the closure pass as at `HEAD`, which declines it and compiles the root (R25); reached from the root, it is refused at lowering, `compile-main <- c9: extern does not lower: higher-order application`, as at `HEAD` (§8, q1). Neither seat lowers it, since the kernel cannot infer a bare lambda (p1).
    `LE82`'s residue homes `c9` here (`lowering-and-emit-LE82.md:508-518`, `:582-585`), by `seal-erase` keeping `A` as an annotation so that R1 applies after it. Under this seat R1 never reads a placed body, so that home is void; re-homing `c9` is owed to the session holding the queue, and nothing in this SPEC builds it.
    A literal block in a shallow def's residual makes the residual no cheap call, so the pass leaves that def, and `seal-erase` hands `LE81` its placed body at the depth placement leaves, full when the block's body supplies the missing lambdas; none is in
    the tree (§2, placed blocks). `LE86`'s Shape W (`E396`) renames the remaining `seal` forms inside
    `seal-erase`, after this re-check, so no compiler-made `#(seal)` body meets it; an eta-reduced
    def of `seal` is expanded here first when cheap and reaches `seal-erase` saturated over a
    variable block, `LE86`'s rule for `g1`, as its delta item 3 now reads
    (`lowering-and-emit-LE86.md:151-155`).
  - The `[[banks/erasure]]` shard on the lowering's arity reader: a `doc-audit`.
- **Follow-on:** `E328` and `E316` (block this build, in that order); `E384` before it (step 0);
  `E315`; `E322` (Phase 122, built `6fd43edc`); `LE81`, built after this element.
- **Owed outside this SPEC**, written nowhere here: `LE92`'s decision 5
  (`lowering-and-emit-LE92.md:255`) and its packet's retirement bullet read the strips and M18,
  M19 as retired in this build, which §2's se4 and se6 refuse; `E384`'s SPEC, at its next touch,
  points residue 3 (`:436-439`) here and its §4 mutant reading (`:415-424`) at the two rows step 3
  adds.
- **Related:** [[arcs/parts/lowering-and-emit-LE57]], [[arcs/parts/lowering-and-emit-LE92]], [[arcs/lowering-and-emit-arc]],
  [[goals/enforcement]], [[banks/erasure]], `E256`, `E187`, `E188`, `E260`, `E261`, `E328`,
  `LE61`, `LE60`.

## 6. SPEC audit, 2026-11-18

Verdict PASS. Read against `HEAD` `d38d3e98`, `lib/` unchanged since `ab81cf74`, and the
archive `records/probes/session-5ac3cc62-le57.tar.xz`, `le57a/`.

- **Fixed.** Every design citation sat 12 lines low and now resolves (`:358-386`,
  `:199-204`, `:381` to `:383`, `:386`, `:328-332`, `:112-119`, `:250-260`, `:234-238`). E315's
  Phase 114 rows are `:330-348`. `M9` (`gate-closure-dispatch.chiral:373`) names R24, so six
  Phase 57 red sets are re-pinned. Step 0 runs step 1's `front-load` call with no `etd-keep`, and
  its trace ELF, which is C2, is compared with C1 to set step 1's agreement point. Step 3 names
  `E316`'s judge, so it touches three `prog/` files.
- **The re-check set.** `etd-rw-spine` calls the normaliser only under an annotated lambda head,
  so R2, R3 and R4 fire only inside an R1 rewrite or `etd-def`'s output. `etd-redex?` walks every
  position `etd-rw` rewrites (`t-app`, `t-lam`, `t-let`, `t-ann`'s term, `t-con`, `t-case`), and
  `etd-changed` reads the pass's input. Every global the pass changes is in the set, `L4` among
  them; M2 on `L4` is its falsifier.
- **Self-compile.** C1 is 2,113,912 B with the projectors held out, converged at C1 == C2 == C3.
  With them expanded the compiler's own code is expected to move. Step 0 now measures that
  before step 1 builds, and the build rule stops at C4.
- **Moved rows.** R3, R4 and R17, R24, R28 each read a let-headed refusal that a change
  admitting that form reddens. Phase 27 R1 and R5 stay reddened by no mutant, the shortfall
  `defunc-blame.sh:96-108` already states; step 3 re-measures that header.
- **Phase 123** is free: no `run_phase` above 100 in `run-tests.sh`, and no SPEC or part but
  this one names it; `E325`'s SPEC names no phase yet.

## 7. SPEC audit, 2026-11-22

Verdict PASS, scoped to `LE-34`'s revisit: the cheap test and its least fixed point, the three
corrections to `LE81`'s rule, the handoff, R19 to R22, M4 to M8, and the re-pins at 11 and 9.
Read against `HEAD` `bb094d39`, `lib/` clean, `bin/chirality-bin` sha256 prefix
`7aa1941e622d7ab194d0beb8`. Probes `c1` and `c2` below ran as `bin/chirality run` under
`tools/contain/contain.sh -m 512`, peak 18 to 19 MB; sources and outputs in
`records/probes/session-5ac3cc62-e323-audit.tar.xz`, `e323-audit/pr/`.

- **Soundness, clause by clause.** No clause lets an effect, a trap or a divergence move. A case
  on a variable is exhaustive (`kernel.chiral:1756`) and scrutinises a value; a let binds an
  atom; a literal is a constant, a string one a table index (`lower.chiral:292-295`); a variable
  head runs its closure at the `n`-th application in both forms; a global head below `L_g` is a
  partial application in the source, and at `k = d_g` with `g` in `E` it runs a residual already
  cheap; an extern runs only saturated. Fixed: step 1's reason said a cheap residual runs no call
  and moves no work. It calls defs in `E` at their depth, and a stored partial application used
  `u` times repeats the residual's bounded work `u` times, including the boxed cell a
  global-reference atom builds (`closconv.chiral:1118`, `erase.chiral:318`). The reason now says
  so; no row measures it.
- **The least fixed point.** Every clause reads `E` positively: an atom, `k = d_g`, and `L_g`,
  which rises from `d_g` to `n_g` only for a `g` with `d_g < n_g`. Rounds add at least one name
  or stop, so they number at most the shallow defs plus one, and `E` is read off the pass's input
  before `etd-globals` rewrites. Each call a cheap residual makes is to a def entered in an
  earlier round, so the delayed evaluation is well founded; `rec`, and a mutual pair
  `f = (lam (x) (g x))`, `g = (lam (x) (f x))`, never enter.
- **Every mutant can fail.** M4 to M8 checked against the archived runs: `b1_eta` (R19 `eeee`,
  5), `b3_eta` (R20, 7), `b4_eta` (R21, 9), `h1_eta` (R22 under M6 and M8, `f: its arm calls g`),
  and the prototype's `pj` and `L3` (design `:213`, `:225`). Fixed: M4 also reddens R22, which
  "exactly their pins" would have failed on; `c2`, `g` and `f` both expanded, prints `eeee`,
  exit 5. Fixed: the lambda half of correction (2), a lambda cheap at `m` only when its body is
  cheap at `m - 1`, had no falsifier. R23 and M9 added: `c1`, `mk2 : (=> I64 (=> I64 (=> I64
  I64)))`, `(lam (x) (let (v x) (the (=> I64 (=> I64 I64)) (lam (y) (let (z (eff (+ v y)))
  eff)))))`, held as `(let (h (mk2 3 4)) (+ (h 1) (h 2)))`: as written refused,
  `defunctionalization refused: mk2: lambda chain shorter than its type`; expanded by hand, prints
  `eeee`, exit 5; the source's evaluation inlined prints `eee`, exit 5. M4 reddens R23 too.
- **R18 and step 0.** Both read the projectors "outside the expanded set", and no `libPNt/` mark
  prints that set. Fixed: a mark of the build's own, `LE57-ETA <name>` per name in `E`, which
  step 0, R18 and M7's pin read.
- **The compiler's expanded set.** Step 1's build rule said the pass expands no def of the
  compiler. Seven one-push Mach projectors are cheap (a field variable given one argument,
  `mach.chiral:71-130`) and `libPX/` expanded them; the rule now names them, and `C1 == C2` stands
  as step 0 measures it.
- **Citations** hold: `kernel.chiral:253`, `lower.chiral:296-301`,
  `specialize-singleton.chiral:117`, `lowering-and-emit-LE81.md:260-280`, design `:212-213`,
  `:213`, `:225`, `NMGHCPREP:716-718`, `:1660`, `:1684-1689` under FD-236. Fixed: §2 called
  `records/probes/session-5ac3cc62-le81-audit.tar.xz` empty and the probes unarchived; it now
  holds them, and §2 says where; the table's caption named an `_eta` column it does not have.
- **Prior art.** No new fork. Queried `records/findings.md` for `cheap` and work duplication: no
  row treats eta's cheapness. GHC's `GHC.Core.Opt.Arity`, which holds its cheapness rule and how
  much work that rule lets eta repeat, stays unpinned, owed to a `research` run.
- **Outside this audit's scope**, not judged: §2 and step 0 cite `.planning/DISPATCH-QUEUE.md:1729`
  for the build order, an agent-tier citation the 2026-11-18 audit passed.

## 8. SPEC audit, 2026-11-22, the seat before `seal-erase`

Verdict PASS, scoped to `LE-36`'s revisit: step 1's seat, R24, R25 and M10. Read against `HEAD`
`1ae7a8c5`, `lib/` unchanged since `6ed10aee`, where `LE-36` measured, `bin/chirality-bin` sha256 prefix
`7aa1941e622d7ab194d0beb8`. Probe q1 ran as `bin/chirality run` under
`tools/contain/contain.sh -m 512`, peak 20 MB; q1, its output and the seal scan below are in
`records/probes/session-5ac3cc62-e323-audit2.tar.xz`, `e323-audit2/`.

- **The seat sees every def eta must see.** `seal-erase` rewrites application nodes alone and
  keeps every global's type (`seal-erase.chiral:104-151`, `:166-175`), so it lowers no def's
  lambda depth and changes no Pi spine: no def turns shallow after the pass. It can raise a
  depth, when a block whose body is a lambda is a def's residual, and it can turn a residual
  cheap, when placement removes the block; either def holds a literal block on the pass's input,
  is no cheap call there, and reaches `LE81` at the depth placement leaves. The cheap test reads
  depths and atoms on the pass's input, which placement only raises, so the test errs toward
  declining. The tree holds no such def: of the 97 defs in `lib/`, `prog/` and
  `tools/test/samples/` holding a `seal`, `seal-arr`, `seal-bytes` or `seal-harr` call, each sits at
  its full depth (`shallow_seal.py`; `prog/gate-effect-row.chiral` names `seal` only inside
  strings). Seven defs apply a block's result at a head, and of them only `c9` loads: `r3` to `r6`,
  `c08` and `c10` are refused at load, `type mismatch` (`prog/gate-seal.chiral:163-166`,
  `tools/test/samples/e39/corpus.tsv:14`, `:16`). The head placement exposes is bare, so neither
  seat could rewrite it (p1); q1 calls `c9` from the root and is refused at lowering,
  `compile-main <- c9: extern does not lower: higher-order application`, as at `HEAD`.
- **R24, R25 and M10 can fail.** p4 to p6 hold R24's three readings: at `HEAD` refused at lowering,
  under M10 refused by the placed `Unit` (p5, before R1; R1 leaves the `Unit`), under step 1 checked
  and exit 41 (p6). R25: `c09_seal_pure` has no singleton, so `specialize-singletons` returns its
  `Sig` whole (`specialize-singleton.chiral:229`) and `c9` reaches the seat. On `s2` its head is
  `seal`'s spine and `etd-head-lam?` answers false (`le57a/libPW/lowering/upper/eta-def.chiral:169-173`); on `seal-erase`'s
  output the head is a bare `t-lam`, the answer is true, and the re-check refuses `c9` as p1 does.
  No other row of Phase 123 holds a `seal`, and `seal-erase` is the identity on the compiler, so
  M10 reddens R24, R25 and Phase 58's `c09_seal_pure` alone.
- **Fixed.** §1 claimed no annotated lambda at any head in the `Sig` the closure pass receives;
  it now excepts a body placed after the re-check. §2's refusals line said none; the design's seat
  (`:378`) is refused by the kernel, and the line now reports it. p5's row called it the re-check's
  input; it is that input before R1. Step 1's `front-load` handed `etd-changed` the entry list
  alone, which cannot compute `E`, since the extern clause reads `sig-prims`; `E` is now read once
  off `s2` and handed to `eta-defs` and `etd-changed`. M10 said "this step" for step 1. Step 4 now
  restates the seat in the catalog and ledger cells, which both read "after `seal-erase`". §5's
  handoff says `LE81` reads `d` after placement. §5's exposed-head bullet: `LE82` homes `c9` in
  this element by an R1 after `seal-erase` (`lowering-and-emit-LE82.md:508-518`, `:582-585`), which
  this seat voids, and the bullet says so; `LE86`'s delta item 3 sits at `:151-155` and already
  reads the new order; `LE86` minted as `E396`.
- **Prior art.** No new fork. The pinned CorePrep source answers part of what §5 called unpinned:
  Core Lint reads `runRW#` over its lambda before CorePrep inlines it, with one relaxation
  (GHCCOREPREP:1327-1334), the judge-before-placement order this seat takes. The Lint note itself
  and whether Lint runs on CorePrep's output stay owed to a `research` run.
- **Owed outside this SPEC**, written nowhere here: `c9`'s home, void under this seat; the
  catalog row (`catalog.md:754`) and ledger row (`ledger.md:576`) still read "after `seal-erase`".

## 9. SPEC audit, 2026-11-22, R4 from every annotated head

Verdict PASS, scoped to `LE-38`'s revisit: R4 reached from every annotated head with `t-prim`
and `t-ann` in its list, `etd-head-lam?` over any annotated head, Phase 123's R26 to R34 and
M11 to M14, the `E384` table, Phase 57's R40 and R41 with M18 and M19 re-pinned, and `E384`
before this element. Read against `HEAD` `8fc79ee7`, `lib/` clean, and `E384`'s audited SPEC,
unchanged at `HEAD`. `e384c` rebuilt by `E384`'s audit `apply.py` from `HEAD`'s `lib/` under
`tools/contain/contain.sh -m 1280`: rc 0, 2,183,551 B, peak 611 MB, the size `LE-38` measured.
Probes peak 9 to 20 MB. Sources and logs in `records/probes/session-5ac3cc62-e323-audit3.tar.xz`,
`e323-audit3/`.

- **Rows and mutants can fail.** Re-run on `bin/chirality` and the rebuilt `e384c`: n2 refused on
  both; se4 refused, then exit 7 with its ELF `cmp`-equal to se7's; se6 refused, then exit 42; a1
  refused, then exit 7, `cmp`-equal to s1's. `LE-38`'s logs for M18 and M19 on se4 and se6 match
  the red sets step 3 pins (M18 refuses se6 alone, M19 se4 alone). k1, k2, k2s and c1's logs in
  `LE92`'s archive carry R32, R33, M14's re-check message and R34's text. M11 leaves R26, R27
  and R30 to `E384`'s strips, which lower a1, a2 and v1 on `e384c`; M12 needs M19's edit beside
  it, since either strip or R4 alone lowers a1; M13 keeps the outer annotation over n2, which no
  strip unspines.
- **The widened re-check refuses nothing that lowers.** `infer-app2` applies only a `v-pi`
  (`kernel.chiral:1236-1250`), and the drop moves a head's type from `T` to the inferred type
  below it (`subtype`, `:1026-1051`): the quantity and the mark are equal, the row no wider, the
  domain no narrower. A refinement could hide a Pi from `infer-app2`, but the kernel admits
  refinements over `I64` alone (r1 to r4, `load: scaffold refinements are over I64 only`). The
  tree's one source-written annotated non-lambda head, `e364`'s `((the (-> (refine I64 …) I64) g)
  0)` (`tools/test/samples/e364/le73-probe.chiral:7`, `E384`'s R32), checks with the annotation
  dropped (`e364-dropped`, `chirality check … OK`). `lib/` holds none, and the other four
  `((the` heads in `prog/` and the samples are annotated lambdas, which R1 read before `LE-38`.
- **Fixed.** The revisit left R4's all-variable arm (`eta-def.chiral:79`) unstated: handed every
  annotated head, it drops over a let or a case when the spine is variables, and R2 or R3
  follow. kv2, an annotated let applied to a let-bound variable, is refused `higher-order
  application` on `bin/chirality` and on `e384c`; its rewrite kv2_r4 exits 7 on both, the same
  ELF. §1, §2 and §4 now say so, and R35 `ann-let-var` holds it, reddened by M11. Step 0 let the
  build proceed without `E384`, which left M12 no M19 edit to carry; it now stops, as `LE92`
  decision 5 (`:255`) and §5 order it. `E384`'s §4 mutant reading starts at `:415`, not `:416`
  (two cites). Step 2's size counts thirty-four fixtures and M14's falsifier build.
- **Citations.** The prototype lines (`le57a/libPW/lowering/upper/eta-def.chiral:79`, `:80-84`,
  `:117-119`, `:172`), `E384`'s SPEC (`:77`, `:260-267`, `:283`, `:309-313`, `:334-345`,
  `:410-413`, `:436-439`), `LE92`'s decision 5 (`:255`), `lower.chiral:305`,
  `e39-c09.chiral:7`, `records/findings.md:6582` and `:743` hold at `HEAD`. Phase 57's R36 to
  R39 and M20 are `E395`'s (E395 SPEC `:58`, `:99`), so R40 and R41 are the next free ids.
- **Prior art.** No new fork; FD-228 item 3 stands as `LE-38` cited it.
- **Owed outside this SPEC**, written nowhere here: `LE93`'s design reads the non-variable spine
  only, which R35's reach leaves it.
