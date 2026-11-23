---
element: E399
slug: primitive-used-value-lowers
title: **A primitive used as a value lowers**
design: arcs/parts/lowering-and-emit-LE90.md
status: draft
updated: 2026-11-22
---

# E399 SPEC: **A primitive used as a value lowers**

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/lowering-and-emit-LE90.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at HEAD `11a24c30`, 2026-11-22. `git diff --stat 62687ce0 HEAD -- lib prog bin` is empty and
`git status --short lib/ prog/compiler.prog bin/` was empty, so `lib/` is `E395`'s promoted tree
(`62687ce0`, binary `104d54dd`, 2,232,703 B). Since the design's base `d1de68cc`, `E384` and
`E395` landed; `lower.chiral:303`, `:319` and `compile-front.chiral:529` still stand where the
design cites them.

Every build and probe for this SPEC ran on shredtower through `tools/contain/remote.sh -c HEAD`
(`tools/contain/remote.sh:6-8`), five runs, peak 621 to 673 MB under a 3072 MB cap. A prototype of
the pass (`proto/lib/lowering/upper/prim-wrap.chiral`, 169 lines) and its mutants were laid over a
fresh checkout's `lib/` by `proto/apply.sh`; `C1` was built from the blob by `bin/chirality-bin`,
`C2` from `C1`, and every fixture compiled by `C1` through `CHIRALITY_COMPILE`. Sources, the
drivers, every log and the sweep are in `records/probes/session-5ac3cc62-e399-spec.tar.xz`
(`e399-spec/`, its `README.txt` maps it; `logs-m2/table.txt` is the whole matrix); no ELF is
archived. The bundle came from `tools/pack/pack.py E399 --spec --start --no-index`, which left the
roster row alone (owed: `lowering-and-emit/LE90` to `specced`).

## 1. Deliverable

- **After this runs:** a primitive the kernel accepted at a value position lowers: passed as an
  argument (`p1`), applied to fewer arguments than its type's Pi count (`p3`, and `a3` under an
  annotation), stored in a constructor field (`p5`), a crossing passed (`p4`), applied at its
  erased type argument alone (`p6`), in a case arm (`n1`); each reaches `E256`'s closure sum as a
  `cs-g` site of one compiler-made global `#(prim:p)` per primitive, where today each refuses
  `prim stays upper` (`lib/lowering/upper/lower.chiral:303`) or `partial application` (`:319`).
  Every program that lowers today keeps its bytes.
- **Chosen shape:** Shape W (design §5, decision 1): the pass `prim-wrap` in `front-load` on
  `seal-erase`'s result (decision 2), the wrapper named through `lbl-prim` (decision 4), typed at
  the extern's type verbatim, body one lambda per binder around the saturated call (§5 step 3).
  §2 fixes the saturation count, the erasure source and one more erased position; the shape is
  unchanged.
- **Prior art:** carried from the design's §Prior art. GHC CorePrep saturates primop
  applications, since a primop has no binding (GHCCOREPREP:82, :1610-1611, FD-143,
  `records/findings.md:4594`); unsaturated constructors are saturated by eta expansion
  (EVALAPPLY04:542-543, FD-201, `records/findings.md:5942`); a created definition carries its own
  identity (FD-21). Queries rerun over `records/findings.md`: `PrimopWrappers`, `primop wrapper`,
  `hasNoBinding`: no row. GHC's shared per-primop wrapper module stays owed to a `research` run.
- **Non-goals:**
  - A primitive at a let's value (`p2`) or under an annotation at an argument (`a4`): both
    become `#(prim:+)` and refuse `reference stays upper: #(prim:+)`, exactly as the same form
    with a hand wrapper refuses today (`h2`, `ha4`). `E387` step 7 and `E390`'s nullary site at
    every position own them (§5).
  - A def whose body is a bare primitive (`p7`) or returns one (`r1`): `E323`'s (decision 7).
  - A primitive value whose result is applied again (`l1`, `((idf T +) 3 4)`): it becomes
    `over-application`, as its hand twin `hl1` is today; `E390`'s over-application split.
  - The `seal` keys: `seal-erase`'s and `E396`'s (decision 5).

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the saturation count, design decision 3 | "the full Pi count of the extern's type", read by `ty-kept-doms` (`compile-front.chiral:200-203`), which it says walks every Pi | `ty-kept-doms` walks every Pi but answers only the kept domains: a `q0` binder is skipped (`:202`). The Term's spine carries the type arguments explicitly (`seal-erase.chiral:5-7`), so `(exit I64)` has one argument of `exit`'s two Pis and only a count of every Pi renames it. Mutant MK, the count read from kept binders, leaves `p6` refused `prim stays upper` and reddens nothing else (archive `logs-m2/out/MK/`) | **constrains:** the pass counts every `t-pi` (`pw-pis`), kept and erased together; MK is a gate mutant |
| the erased-argument skip, design §5 step 2 | the pass reads `ty-erased` (`compile-front.chiral:206-210`) over the head's type | `ty-erased`, `build-emap` and `build-pmap` (`:206-222`) live in `compile-front.chiral`, which imports the pass (step 1), so the pass cannot import them; `compile-front` cannot be a dependency of a module it loads | **constrains:** `front-load` builds the map with `bridge-sig`'s own expression, `(emap-app (build-emap (sig-globals s1)) (build-pmap (sig-prims s1)))` (`:487`), and passes it in, so the pass skips exactly the positions `term->ncore` drops (`:156-167`). Two lookup helpers over the map, `pw-get` and `pw-mem`, are local list walks (`emap-get` and `mem-if`'s shape, `:132-135`) |
| which heads erase, design §5 step 2 | an argument at an erased binder of a global or primitive head | `term->ncore` reads erasure only for a bare `t-global` or `t-prim` head (`compile-front.chiral:160-161`); an annotated head keeps every argument (`(_ nil)`) | **constrains:** the walk takes its erased set from the bare head alone, as `term->ncore` does; the annotation look-through applies only to the saturation test |
| erased positions beyond a head's binders | none named | a `q0` let's value is never lowered: both walkers bind a constant 0 for it (`lower.chiral:309-310`, `:394`). A primitive there lowers today (`e4`, `(let (0 f +) 7)`, exit 7); renamed, its wrapper is appended though nothing calls it, and `e3` against `e2` shows such a global is still emitted (design §2). Mutant MQ, the value walked, moves `e4`'s bytes and nothing else | **constrains:** the walk leaves a `q0` let's value as it is; MQ is a gate mutant, `e4` a gate fixture |
| the annotated head, `a1` (design residue 4) | `((the (-> I64 I64 I64) +) 3 4)` refuses `higher-order application` and no row owns it | `E384` landed `expr-app`'s strip (`lower.chiral:329`, `strip-ann head`); on HEAD `a1` exits 7 and its ELF equals `e2`'s, `(+ 3 4)` (`090b171b` both) | **constrains:** the residue is discharged by `E384`, not owed. The pass's look-through keeps `a1` saturated and its bytes; mutant MA (no look-through) moves `a1`'s bytes alone. The same look-through renames `a3`'s under-applied annotated head inside its annotation, and `E384`'s strip lowers it: exit 7, ELF equal to `p3`'s |
| the seat, `compile-front.chiral:529` | `(fl-ok (prim-wrap (seal-erase …)))` | `((port-ok)    (fl-ok (seal-erase (specialize-singletons sig))))`, inside `port-gate`'s case (`:527-529`); the import list holds `seal-erase` at `:22` | agrees: the line becomes a `let` of `s1` over the same call, then `(fl-ok (prim-wrap <map of s1> s1))`; one import after `:22` |
| the name, `label.chiral:7-17` | `lbl-prim p`, `#(prim:p)`, beside `lbl-lift` | `lbl-shut` builds `#(<kind>:<body>)` (`:11`); `lbl-kind?` (`:8-9`) answers the kind of a name; no `prim` kind exists (`grep -n '"prim"' lib/lowering/label.chiral`: none) | agrees: `(def lbl-prim (-> Str Str) (lam (p) (lbl-shut "prim" p)))` after `:17`; the pass finds the wrappers it owes with `(lbl-kind? "prim" n)` |
| the walk, `seal-erase.chiral:132-151` | the same exhaustive shape over Term's seventeen arms, about 45 lines | the seventeen arms hold (`:135-151`); `sle-rw`'s `t-app` arm sees one node at a time, and the pass must read a whole spine to count arguments | **constrains:** the `t-app` arm unspines (`pw-spine`, the shape of `tspine`, `compile-front.chiral:137`), treats the head (`pw-head`) and each argument (`pw-args`) and refolds (`pw-fold`) |
| one wrapper per renamed primitive, design §5 step 3 | appended by the pass | a pure walk returns its Term; the set of renamed primitives is a second answer | **constrains:** a second exhaustive walk, `pw-uses`, collects every `#(prim:…)` name in the rewritten bodies, and the wrappers are appended in `sig-prims` order for the names it found, so each primitive gets one (`p9`, `+` passed from two defs, exits 20) and the order is the Sig's, not the walk's |
| a primitive with no Pi | not named | `k < 0` never holds, so a bare nullary extern stays `t-prim` and still reaches `:303`. No extern in `lib/` has a non-arrow type: of the 130 `(extern <name> ` matches under `lib/`, the 123 declarations each open their type with `(->` or `(=>`, and the other 7 are comments or strings (`parse.chiral`, `inet.chiral`, `compile-emit.chiral`, `ssa.chiral`) | agrees; a nullary extern used as a value would be `E388`'s fault at `:303`, named in §5 |
| the closure pass on a wrapper, `closconv.chiral:805-848` | a nullary global at an argument or field forms a `cs-g` site (`fv-own`, `:834-841`), an under-applied global a `k`-ary one (`cwalk-app-head`, `:805-822`) | as assumed; on the prototype `p1`, `p3`, `p4`, `p5`, `p6`, `p8`, `p9`, `n1`, `a3` exit as predicted, and `p6`'s wrapper, its codomain the type variable `A`, is applied through a dispatcher whose arm types its arguments at the site's domains (`E395`) | agrees |
| `E384`'s closure dispatcher | a wrapper site makes a family, so a program whose only closure is a primitive value has a dispatcher (design §Order) | `p1` and `p5` have no closure but the wrapper and lower through `$applyn` | agrees |
| the gates on a crossing, `port-gate.chiral:57`, `compile-emit.chiral:214-230` | unchanged at both | on the prototype `p4q` is refused naming `compile-main` before the pass runs; `p4p`, `p4` under `(ports put)`, prints `hi` once and exits 7, its ELF equal to `p4`'s | agrees |
| the compiler's own source | no compiler source writes a primitive value (design §2, the inventory) | on the prototype `C1 == C2` at 2,249,087 B (`54419ad9`), against the base's 2,232,703 | agrees: the build reaches agreement at `C1 == C2` |
| every program that lowers today keeps its bytes (design §4 Costs) | measured on three probes | the sweep over every tracked root, 29 `prog/*.prog` and 388 under `tools/test/samples/`, compiled by `bin/chirality-bin` and by the prototype `C1`: 243 ELFs byte-identical, 174 refusals with the same text, none differing (archive `logs-mut/out/sweep.log`) | agrees |
| the wrapper's own size | about 90 lines in the new module (design §6) | the prototype is 169: the walk 45, the spine read and its erasure 25, the collector 30, the wrapper and its owed list 25, the helpers and header 44 | constrains the size only |

- **Constraints carried into §3:** the full Pi count; the erasure map passed in by `front-load`;
  the bare-head erasure rule; the `q0` let's value left alone; the spine-reading `t-app` arm; the
  collector and `sig-prims` order; MK, MQ and MA among the mutants; the pass-off compiler as the
  gate's byte reference (§4).
- **Order against what landed and what lands next:**
  - **`E384`, `E395` (HEAD):** `a1` and `a3` rest on `E384`'s strip at `lower.chiral:329` and
    `app-head-x` (`closconv.chiral:505`); `p6` rests on `E395`'s arm typing. All measured on
    their promoted tree.
  - **`E392` (landing next):** its only `compile-front.chiral` edit is the comment at `:532`,
    three lines below the seat (E392 SPEC `:196-197`). No shared hunk, but one context: whichever
    lands second is rebuilt and its suite re-run on HEAD before it lands
    (`records/author-calls.md:828`, ruled (a)), and its edits are placed by needle. `put` and
    `exit`, the crossings this gate uses, survive `E392`.
  - **`E383` (landing next):** edits `compile-front.chiral`'s `t-primty` arm, the kind map and
    `datas->n` (`:42-120`, `:390-399`); no shared hunk. The same serial landing.
  - **`E387`, `E390`:** `p2` and `a4` flip from `reference stays upper: #(prim:+)` to exit 7 when
    either lands (`E387`'s `c-global` arm in `cwalk-struct` reaches a let's value and an
    annotation's body, E387 SPEC `:59`; `E390`'s nullary site at every position, ledger `:643`),
    and `l1` flips when `E390`'s over-application split lands. Each re-pins this gate's R12 and
    R13. `E387` adds `lbl-lam` to `label.chiral` beside this element's `lbl-prim`: adjacent
    lines, landed one at a time.
  - **`E323`, `E316`, `E328`:** each rewrites the same `front-load` line (E323 SPEC `:126`).
    `prim-wrap` stays the outermost call, on `seal-erase`'s result, whatever runs inside it.
    Under `E328` a globals entry is `(Pair Str (Pair Term GBody))`: `pw-globals` and `pw-used`
    walk a `gb-defined` body, pass a `gb-declared` entry unchanged, and the wrapper is
    `gb-defined`. After `E323` a def shallower than its type is eta-expanded first, so `p7`'s
    `+` becomes saturated and gets no wrapper.
  - **`E396` (`LE86`):** renames the `seal` keys inside `seal-erase`, before this pass, so none
    reaches it; `pw-seal?` is then dead and may go with `E396`'s landing. Either order.
  - **`E388`:** its debt code at `:303` names `LE86`; after this element and `E396` land, `:303`
    is reached by a nullary extern used as a value alone, which no extern is, so the arm becomes
    `E388`'s fault code in whichever of the three lands last (design §Order).
- **Refusals:** none.

## 3. Change plan (ordered, commit-sized)

Steps 1 and 2 are one source change built once. Every build and every run goes to shredtower
through `tools/contain/remote.sh` (`-w` for the uncommitted working tree, `-o` for each log
brought back), never the VM. Scratch for the build run is a subfolder of its own.

### Step 0: preconditions and the baseline
- **Target:** none in the tree.
- **Change:** (a) one lib-touching build in flight; take the queue's `bin/chirality-bin` LOCK.
  If `E392`, `E383` or any other promotion lands first, rebuild on the new HEAD and re-run the
  suite before landing (`records/author-calls.md:828`). (b) Read the state of `E323`, `E316`,
  `E328` (the `front-load` line and the `GBody` entry, §2), `E387` and `E390` (R12, R13's
  pins), `E396`. (c) Re-grep `tools/test/run-tests.sh`, `.planning/`, `docs/`, `records/`,
  `tools/`, `lib/`, `prog/` for `phase 196`, any case: at this reading `run_phase` lines reach
  165, SPECs claim through 194 (`E393`), and 196 is free; 195 is left for a neighbour. (d) On the
  base binary, compile every fixture of step 3 (the archive's `probes/`): the expected base column
  is `logs-m2/table.txt`'s `base`; anything else is new information for a `revisit`. (e) Save the
  suite baseline the way `gate-check` does.
- **Size:** S (no source).

### Step 1: the pass, its label and its seat
- **Target:** new `lib/lowering/upper/prim-wrap.chiral`; `lib/lowering/label.chiral` after
  `lbl-lift` (`:17`); `lib/lowering/compile-front.chiral` at the imports (`:22`) and `front-load`
  (`:529`).
- **Change:** the archive's `proto/lib/lowering/upper/prim-wrap.chiral` verbatim, its header
  citing this SPEC: `pw-pis` (every `t-pi`), `pw-name` (a non-seal primitive at `k` arguments
  renamed when `k` is below its `pw-pis`, read through `sig-prim-ty`, `kernel.chiral:411`),
  `pw-head` (through `t-ann`), `pw-args` (the bare head's erased positions left untouched),
  `pw-rw` (seventeen arms; nothing inside a Pi, an annotation's type, a `t-tcon`, a refinement
  or a row is walked; a `q0` let's value is left), `pw-uses` (the collector), `pw-wrapper`
  (`n` lambdas around `p` applied to `t-var (n-1)` … `t-var 0`), `pw-owed` (in `sig-prims` order),
  and `prim-wrap : (List (Pair Str (List I64))) -> Sig -> Sig`. In `label.chiral`,
  `(def lbl-prim (-> Str Str) (lam (p) (lbl-shut "prim" p)))`. In `compile-front.chiral`,
  `(import "lowering/upper/prim-wrap")` after `:22`, and `(fl-ok (seal-erase (specialize-singletons sig)))`
  becomes
  `(let (s1 (seal-erase (specialize-singletons sig))) (fl-ok (prim-wrap (emap-app (build-emap (sig-globals s1)) (build-pmap (sig-prims s1))) s1)))`,
  its parens balanced (archive `proto/apply.sh`, which places all three by needle, each matching
  once at `11a24c30`). If `E328` landed, the two globals walks and the wrapper take its `GBody`
  arms (§2).
- **Size:** M (about 170 lines new, 3 changed).

### Step 2: build to agreement
- **Target:** none in the tree; scratch on shredtower.
- **Change:** the build rule (`docs/definitions/working-discipline.md:19-52`): the blob from
  `lib:prog` over `prog/compiler.prog`, `C1` from `bin/chirality-bin`, `C2` from `C1`, a
  non-empty check before every `cmp`, `(ulimit -s unlimited; …)` on every build, a stop at `C4`.
  No compiler source writes a primitive value and emission is untouched, so `C1 == C2` is
  expected, as measured (2,249,087 B on `11a24c30`'s `lib/`). Then the sweep of the archive's
  `proto/sweep.sh` over every tracked root, base against the converged compiler: no `DIFF` line.
- **Size:** S (no source).

### Step 3: Phase 196 and its fixtures
- **Target:** new `tools/test/samples/e399/` (the archive's `probes/` fixtures named in §4, 27
  `.prog` files verbatim); new `tools/test/prim-value.sh`; new `prog/gate-prim-value.chiral`, its
  entry `gate-prim-value-main`; `tools/test/run-tests.sh`, one line,
  `run_phase 196 "a primitive used as a value lowers (E399)" prim-value.sh`.
- **Change:** the front end compiles every fixture with `$CC` (the promoted binary, or the
  candidate under `CHIRALITY_COMPILE`), builds the pass-off reference `P0` and each mutant of §4
  with `tools/test/mutant.sh`'s `mutant_build` (`:130`), one needle each matching once; MK, which
  inserts a helper and edits its call, through `tools/test/default-arm.sh`'s two-needle `edit`
  (`:46`) on a scratch `lib/`. It compiles the fixtures with each, and hands every path to the
  judge on stdin as `<key> <path>` lines, the `tools/test/default-arm.sh` form. The judge runs
  each ELF as a child under its own deadline, compares bytes for B1, and pins each mutant's whole
  red set. The fixtures are reached only through this script, which keeps `registration.sh`'s G9
  reach census whole; run it once after the line is added.
- **Size:** M (fixtures about 140 lines, front end about 100, judge about 180).

### Step 4: promote and run the suite
- **Target:** `bin/chirality-bin`.
- **Change:** promote the converged compiler; run the whole suite once on shredtower through
  `remote.sh -w`, beside step 0's baseline. Phase 196 green, every other phase at its baseline.
- **Size:** S.

### Step 5: landing records
- **Target:** `docs/elements/ledger.md`, `docs/elements/catalog.md`, the `LE90` roster row,
  `docs/arcs/parts/lowering-and-emit-LE87.md`'s debt line for `:303` (`:605`).
- **Change:** `E399` built with its phase and commit; `LE90` built; `:303`'s owner list reads
  `E396` and this element, and once both are built the arm is `E388`'s fault. Each edit through
  the arc's own writer, never by this SPEC.
- **Size:** S.

## 4. Conformance gate

- **Baseline (HEAD `11a24c30`, `bin/chirality-bin` `104d54dd`):** `p1`, `p4`, `p4p`, `p5`, `p6`,
  `p8`, `p9`, `n1`, `p2`, `a4`, `l1` refuse `extern does not lower: prim stays upper`; `p3`, `a3`
  refuse `partial application`; `p7`, `r1` refuse `body is not a lambda chain`; `p4q` refuses
  `profile (ports): def compile-main names crossing put outside the port set of profile P`; the
  B1 fixtures lower as listed there. No Phase 196.
- **Rows:**
  - **R1** `p1`, `(ap +)`: exits 7.
  - **R2** `p3`, `(ap1 (+ 3))`: exits 7.
  - **R3** `p4`, `(ap-s put)`: prints exactly `hi` and a newline, exits 7.
  - **R4** `p5`, `(run2 (op2 +))`, a field: exits 7.
  - **R5** `p6`, `(ap-e (exit I64))`: exits 9.
  - **R6** `p8`, `(+ (ap +) (+ (ap1 (+ 3)) (+ 1 2)))`: exits 17.
  - **R7** `p9`, `+` passed from two defs and `*` from one: exits 20.
  - **R8** `n1`, `+` and `*` passed from the two arms of a case: exits 7.
  - **R9** `a3`, `(ap1 ((the (-> I64 I64 I64) +) 3))`: exits 7.
  - **R10** `p4p`, `p4` under `(profile P (ports put) …)`: prints `hi`, exits 7, its ELF equal to
    `p4`'s.
  - **R11** `p4q`, `p4` under `(ports)`: refused with the baseline's text, naming `compile-main`.
  - **R12** `p2` (a let's value) and `a4` (an annotation at an argument) refuse
    `reference stays upper: #(prim:+)`. Re-pinned to exit 7 by `E387` or `E390`.
  - **R13** `l1`, `((idf (-> I64 I64 I64) +) 3 4)`: refuses `over-application`. Re-pinned to
    exit 7 by `E390`.
  - **B1** `e1` (`+` at an erased binder), `e2` (`(+ 3 4)`), `e3`, `e4` (`+` at a `q0` let),
    `a1` (an annotated saturated head), and the hand-wrapper controls `h1`, `h3`, `h4`, `h5`,
    `h6`, `h8`, `hn1`: each exits as at baseline (7; `h4` prints `hi`; `h6` 9; `h8` 17), and each
    ELF is byte-identical to the same fixture compiled by `P0`, the compiler under test with the
    seat's call replaced by `(fl-ok s1)`, built by the gate each run.
  - **B2** under `P0`, R1 to R10's fixtures each refuse with the baseline's text, so no row passes
    on a compiler that lacks the pass.
- **Expected:** Phase 196 green on the promoted binary, `P0` reading the baseline, each mutant
  red at exactly its set.
- **Named phase:** Phase 196, `tools/test/prim-value.sh`, judged by `prog/gate-prim-value.chiral`.
- **Mutants, each built and run** (measured at `11a24c30` on the prototype, archive
  `logs-m2/table.txt`; `P0` itself read the base's column on every fixture, bytes and texts):
  - **M0** the unedited tree under test: no row red.
  - **MK** the saturation count from kept binders (`pw-kept`, a `q0` Pi not counted), the
    design's decision 3 as written: R5 red (`prim stays upper`), nothing else.
  - **MS** a saturated head renamed (`(<i k (pw-pis ty))` to `(<i 0 (pw-pis ty))`): B1 red at
    every member; R1 to R11 keep their exits.
  - **ME** an erased argument walked (`pw-args`' `(true a)` to `(true (pw-rw em s a))`): B1 red at
    `e1` alone.
  - **MU** an under-applied head left (`pw-head`'s `t-prim` arm to `(t-prim p)`): R2, R5, R6, R9
    red.
  - **MT** the wrapper's first binder dropped from the saturated call (`(pw-vars (- n 1))` to
    `(pw-vars (- n 2))`): R1 to R10 red (`reference stays upper: #(prim:…)`, `partial
    application` at R2, R9) and R13 (`l1` reads `reference stays upper`).
  - **MQ** a `q0` let's value walked: B1 red at `e4` alone.
  - **MA** no look-through at the head (`pw-head`'s `t-ann` arm to `(pw-rw em s h)`): B1 red at
    `a1` alone.
- **Done when:** the promoted binary passes Phase 196 with M0 green, `P0` at the baseline and
  each mutant red at exactly its set; the sweep of step 2 reads no `DIFF`; every other phase
  equals step 0's baseline; and the compiler was generated to agreement.

## 5. Residue and links

- **Deliberately unbuilt:**
  - `p2` and `a4`, a global at a let's value or an annotation's body: `E387` step 7, or `E390`'s
    nullary site at every position, whichever lands first.
  - `l1`, a primitive value applied above its depth through a polymorphic identity: `E390`'s
    over-application split.
  - `p7` and `r1`, a def shallower than its type: `E323` (decision 7).
  - A nullary extern used as a value still reaches `lower.chiral:303`; none exists. Once
    `E396` and this element are built the arm is `E388`'s fault code.
  - One spelling family for `E396`'s `#(seal)` wrappers and this element's `#(prim:p)`: a call
    for `E396`'s build (design residue 1). `pw-seal?` becomes dead when `E396` lands.
  - GHC's per-primop wrapper module: unpinned, owed to a `research` run.
- **Discharged since the design:** the design's residue 4, `a1`, lowers through `E384`
  (`lower.chiral:329`), byte-identical to `(+ 3 4)`; no row is owed for it.
- **Follow-on:** `lowering-and-emit/LE90` to `specced` (the `--no-index` write owed); `E387`,
  `E390` re-pin R12 and R13.
- **Related:** [[arcs/parts/lowering-and-emit-LE90]], [[arcs/parts/lowering-and-emit-LE86]],
  [[arcs/parts/lowering-and-emit-LE82]], [[arcs/parts/lowering-and-emit-LE87]],
  [[banks/erasure]], [[working-discipline]].
