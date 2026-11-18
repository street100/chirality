---
element: E321
slug: contification-over-typed-pool-function
title: "**Contification over the typed pool: a function whose every call returns to one location becomes a checked continuation there, and its …"
design: arcs/parts/emitted-speed-X22.md
status: audited
updated: 2026-11-18
---

# E321 SPEC: **Contification over the typed pool: a function whose every call returns to one location becomes a checked continuation there, and its …

> The build half, produced by the `design-to-spec` run. The design at
> `docs/arcs/parts/emitted-speed-X22.md` made the design decisions and an audit gated
> them before this element minted. An implementation run follows THIS file.

Read at HEAD `d4c0f2ac`. `git diff --stat e72d35b8 d4c0f2ac -- lib prog bin` is empty, so
every code citation and every census figure the DESIGN re-audit reproduced at `8d59bdfa`
(design §9) stands. Line numbers into the design are the file's own.

## 1. Deliverable

- **After this runs:** behind a new pass constructor `p-contify`, graded alone and shipped
  once `enforcement/N8` re-checks every compile, both back entries hand the pool
  `prune-fix` leaves, after `E318`'s `csp-seat` and before `E264`'s `unbox-pairs`, to one
  pass. It builds MLton's return graph over the pool with Root edges to the entry, to every
  function the entry does not reach and to every function of more than six runtime
  parameters with two sites or more; takes immediate dominators by Lengauer and Tarjan;
  contifies every function whose ancestor nearest Root is not itself, except the topmost
  function of a placement chain that lies off its final host's recursive path, which gains
  a Root edge before the analysis runs again; then moves each one-entry function into its
  site and binds each several-entry set as one `E319` group at its return location, drops
  the contified pairs and re-erases the hosts. Phase 121 holds the rows and runs every
  mutant. On the compiler the design measured 359 functions and 212 constants taken from
  source (design §2, Probe 6); the pass's own counts on the pool are recorded at step 1
  and pinned at step 3 (§2, the pool row).
- **Chosen shape:** A2, P2, F4 (design §5). The pass is the design's seven steps
  (`:565-606`), and this file sequences them. Question 3, the dominator algorithm, is
  this file's to settle (design `:614`): Lengauer and Tarjan, MLton's choice, pinned at
  FLUETCONTIFY:1965 and MLTONCONTIFY:418 (`Graph.dominators`); the iterative algorithm
  `dom.py` runs stays unpinned, out of the pass, step 1's oracle alone. Both answer one tree, since the
  immediate dominator of a node is unique, so the design's figures carry.
- **Non-goals:** the type re-check on every compile (`enforcement/N8`, which step 4 waits
  on); the grade re-check (`enforcement/N84`, cited only); a seventh parameter on a
  continuation (`emitted-speed/X20`, design question 6); a second run after `X15`
  (`emitted-speed/X15`, question 9); dropping unreached defs (`lowering-and-emit/LE30`,
  question 4); marking linear binders `tt-lin` (`lowering-and-emit/LE52` question 9's
  producer, a row owed); taking C2 moves whose spills fit a recursive host's peak under
  `rd-packed` (design §8 residue). §5 carries each.

**Order.**

- **`E280`, strict first.** `p-contify` is a constructor of `E280`'s `Pass`, the seat reads
  `pass-on?`, and `lower-defs` and `back-program-x` take the pass set `E280` threads
  (`docs/elements/specs/E280-pass-set-grade-SPEC.md:134-158`).
- **`E266`, strict first.** Today `tail-call-of` demotes a tail call of more than six
  arguments to a call and a return (`lib/lowering/mach/emit-core.chiral:454-476`, the
  budget at `:461` and `:470`), so a host recursing through such a pair keeps its frame at
  every level and F4's reading of a tail pair as frameless misses it: 8 functions on the
  compiler (design `:259-269`, §9). `E266` lifts the budget
  (`docs/elements/specs/E266-tail-call-past-argument-registers-SPEC.md:76`, `:171`).
- **`E319`, strict first**, and through it `E301`, `E310`, `E303` and `E294`
  (`docs/elements/specs/E319-checked-continuation-primitive-lower-level-SPEC.md:120-133`).
  This element writes `Cont`, `t-cont` and `t-jump`, and every walker it calls already
  carries their arms.
- **`E320`, strict first.** Serial on shared files (design question 10, `:621`):
  `passes.chiral`, `run-tests.sh`, `optimizer-census.prog`, `corpus.tsv`. With `p-cont`
  off each `name$k` outline is a one-site pool function this pass takes; with it on the
  outline is a `t-cont` inside its TFn, whose labels §2 renumbers.
- **`E318`, strict first through `E319`**, which builds after it (E319 SPEC `:121-127`), so
  the design's "no build order" (question 11) holds for the pair alone. This seat runs after
  `csp-seat` (`docs/elements/specs/E318-call-site-specialization-over-typed-SPEC.md:66-68`),
  and a copy `#(spec:<k>:<name>)` is an ordinary TFn the pass may contify.
- **`E264`, strict first through `E319`** (the same lines). This seat runs ahead of `E264`'s,
  and `E264`'s walkers gain `E319`'s arms under `E319` (design question 14).
- **`enforcement/N8`, strict before step 4 and no other step.** No compile runs `ck-fn`:
  PRB-70 keeps `lowering/tal/check` out of the compiler's closure
  (`lib/lowering/compile-back.chiral:229-249`, `lib/lowering/upper/optimize.chiral:15-27`),
  and `records/author-calls.md:760` directs a re-check after every optimisation pass. So
  steps 1 to 3 land with `p-contify` off, the census runs `ck-fn` over every rewritten host
  from outside the closure, and step 4 ships only once `N8`'s checker process re-checks
  every shipping compile (design question 12; `E318` SPEC `:69-85` for the same wait).
  `N8` is another lane's row (`docs/arcs/enforcement-arc.md:562`), cited only.
- **`enforcement/N84`, cited only.** Another lane's row, unminted
  (`docs/arcs/enforcement-arc.md:1691`). The pass moves code and copies none, so every
  binder's use count stands; that preservation is FD-201's inference, no pin proves it,
  and no grade is read or re-derived for a rewritten host until `N84` is built (design
  question 13).
- **`E296` waits on this element.** `E306` is superseded (`records/author-calls.md:781`),
  and `E296`'s wait on it moved here by the `revisit` ES-18 (`records/emitted-speed-arc.md:177`,
  `e10874e4`): its step 0 stops unless `E321` is built
  (`docs/elements/specs/E296-value-numbering-over-typed-pool-SPEC.md:138-143`), and its
  pass runs after this seat. ES-18 also fixed one home for the register-type map, the
  module `lib/lowering/tal/reg-types.chiral` under `rty-`, which replaces this file's
  `cfy-rtys` and `E296`'s `vn-tymap`, two mirrors of `ck-fn` that already differ on four
  arms (E296 SPEC `:81`). This element builds first, so it creates the module at step 2
  and `contify.chiral` imports it; `E296` imports it as built (its SPEC `:144-147`). No
  edit of `E296`'s SPEC is owed by this element.

## 2. What the code forces

| target | the design assumed | the file admits | verdict |
|---|---|---|---|
| the seat, `lib/lowering/compile-back.chiral:278-281` (`lower-defs`), `:433-445` (`back-program-x`) | after `prune-fix` at both entries, Root to the entry (question 8, pass step 1) | `back-program-x` binds `pruned` at `:443` and builds `br-ok` at `:445`; `lower-defs` at `:280-281`. Neither receives the entry's name. `ca-round` holds it (`lib/lowering/compile-all.chiral:35`) and hands it to `emit-elf-m` alone (`:51`); the entry varies by caller, `"compile-main"` (`prog/compiler.prog:18`) and `"main"` (`lib/evidence/test-floor.chiral:144`). `back-program` (`compile-back.chiral:341-351`) calls `lower-defs`; its one caller outside the file is `prog/e259-region-buffer.prog:151`, which hands `compile-front` `"compile-main"` at `:143` | constrains: `back-program-x` and `lower-defs` take `entry` after `E280`'s `ps`, and `back-program`, which `E280` leaves without `ps` (E280 SPEC `:143-144`), takes `entry` first; `compile-all.chiral:39` passes `entry`, `e259-region-buffer.prog:151` passes `"compile-main"`. One helper `cfy-seat` serves both entries, so `(pass-on? ps (p-contify))` occurs once in the file |
| names called from outside the pool | Root to each, "none on the compiler; the census prints the count" (pass step 1) | the image is `native-lib`, `link-lib`, the buffer routines and the object functions (`lib/lowering/compile-emit.chiral:383-384`); `native-lib` calls no routine outside itself (`:296`); the entry stub is placed at the entry's label (`:405`) | agrees: the outside set is the entry alone, passed as a list; the census prints its size |
| the call walk; `block-calls`, `compile-back.chiral:155-166` | a tail pair is an edge from caller to callee, a non-tail call a continuation node (pass step 1) | `block-calls` lists callees with no tail or non-tail mark, and `contify.chiral` cannot import `compile-back`, which imports the `upper/` modules (`:15-17`). A tail pair is the block's last instruction `i-call dsts f srcs tys` under `t-ret srcs'` with `dsts` equal to `srcs'` (`lib/lowering/upper/lower.chiral:390-401`); the emitter recognises the same pair after erasure (`emit-core.chiral:448-476`, `regs-eq?`), and erasure keeps a call one for one (`lib/lowering/tal/erase.chiral:306-310`) | constrains: `contify.chiral` carries its own walk, recursing into branches, the default and, under `E319`, each `t-cont`'s scope and bodies; the tail test is `regs-eq?`'s, written once in the module |
| a constant read, `lower.chiral:296-302` | a non-tail zero-argument call (question 1, row Z) | `lc-global` lowers to `i-call (d) n nil (ret)` | agrees |
| the call's results, `lower.chiral:261-266`, `:339`, `:375` | `K`'s parameters are the call's `dsts` (Shape P2) | every call the lowering makes has one `dst`: `mk-calls`, `emit-call` behind `sig-ret1`, and the outline call. `E264`'s n-ary workers run after this seat (design question 8) | constrains: at the seat `K` takes one parameter; the census prints the largest `K` parameter count, want 1, and a `K` past six would be an erase refusal (pass step 6) |
| entry and read types | copied from the host's register types at the site (pass step 5) | `ck-fn` computes those types (`lib/lowering/tal/check.chiral:246-275`, `bind-dsts :293-296`, `:328-345`, `seed-params :343-345`, `ck-fn :346-350`), and `check.chiral` may not enter the compiler's closure (PRB-70, `optimize.chiral:15-27`) | constrains: the register-type map per TFn lives in a new module, `lib/lowering/tal/reg-types.chiral` (names `rty-`, importing `prelude/prelude` and `lowering/tal/ssa`, never `lowering/tal/check`), which this element creates and `E296` imports (§1, Order); it mirrors `ck-fn`: parameters from the TFn, `ty` on `i-const`, `i-prim`, `i-con`, `i-sget`, `tys` on `i-call`, `tt-bytes` for `i-bnew`, `tt-i64` for `i-bget` and `i-blen`, branch `dsts` at the field types of the data `tt-case`'s `dn` names (`E294`), and each `Cont` entry at its declared types, scope-aware under `t-cont`. One module, since `E296` needs the same map (E296 SPEC `:81`) |
| the renaming, `rmap-block` `optimize.chiral:203-233` | parameter `i` to the site's `i`th source, every other register past the host's `nregs` (Shape P2) | `rf` (`:204`) leaves a register absent from the map as it is, so a partial map leaves callee registers on host numbers | agrees: the map names every callee register, the parameters to the sources and the rest by `mk-remap` (`:247`) from the host's `nregs`; mutant MP is the partial map. `E319` extends `rmap-block` over entries and jump sources |
| no copy instruction, `lib/lowering/tal/ssa.chiral:27-37` | at a one-leaf site the caller's rest is placed in the leaf (Shape P2) | `Instr` holds no register move | agrees: the rest is renamed, each of the call's `dsts` to the leaf's matching source, and placed after the leaf's instructions; mutant MR leaves it unrenamed |
| labels, `E319`'s Δ (design form at `docs/arcs/parts/lowering-and-emit-LE52.md:255-275`, lookup innermost first at `:312`) and `E320`'s numbering (`docs/elements/specs/E320-lowerings-non-tail-case-bound-SPEC.md:61`) | not named | a label is an `I64` drawn from 0 per function, distinct within a group and looked up innermost first, so an inner binding of a label shadows an outer one (LE52 `:306`, `:312`). A body moved from another TFn carries its own labels from 0, and a leaf rewritten to `t-jump K` inside one of that body's groups whose label equals `K`'s jumps to the inner group. Two rules each drawn "past the host's labels" collide: a body shifted past the host's largest label and a `K` above the host's labels take the same first number | constrains: one label counter per host, starting past the host's largest label; each moved or grouped body's labels are shifted to start at the counter, which then passes the body's largest; `K` and each group label are drawn from the counter after the bodies they bind. Every label in a rewritten host is then distinct, as `E320` leaves them; row LB and mutant MB |
| single assignment, `erase-fn` `erase.chiral:499-517` | not named | the transparent renaming refuses a register defined twice; `E319`'s `tp-collect` counts entry parameters as definitions (E319 SPEC `:152`) | agrees: each placed register is fresh past `nregs`; `K`'s parameters are the removed call's `dsts`, defined once; at a one-leaf site those `dsts` are renamed away |
| the frame, `lib/lowering/x64/mach.chiral:45`, `:53-57`, `:65-69` | a slot per merged register under `rd-param` (design `:241-245`) | `frame` is `8 * nregs` rounded to 16; the listing Mach renders `enter nregs=<n>` (`lib/lowering/listing/mach.chiral:62`) | agrees: the frame rows read `enter nregs=` under the host's label |
| re-erasure | each rewritten host erased again by `erase-fn`; a refusal keeps the input pair and every pair placed in it (pass step 6) | `erase-fn datas` per TFn, answering `xf-err`; `E318` and `E264` re-erase the same way (E318 SPEC `:112`) | agrees: the pass answers, per host, the names placed in it, so the fallback restores them; the census counts refusals, want 0 |
| the pool against the source census | `dom.py` and `frame.py` counted source defs (design `:115-130`, `:222-228`) | the pool also holds each non-tail case's outline `name$k` while `p-cont` is off (`lower.chiral:367-376`), closure conversion's lifted functions and dispatchers (`compile-emit.chiral:283-285`), and `E318`'s copies; the census rooted 37 value-referenced functions the pass's graph has no edge for (design `:125-128`) | constrains: row C pins the pass's own counts on the pool, recorded at step 1, beside the design's figures over the source-named functions, each difference named as an outline, a lifted function, a copy or a value-reference root. An unnamed difference stops step 1 |
| the six-parameter limit | a several-entry function past six parameters is an arity root (question 6); a one-entry callee defining a parameter register takes the group form (question 7) | `E319` refuses a seventh parameter at erasure and halts at `ti-cont` (E319 SPEC `:83`, `:86`). The lowering seeds parameters `0` to `k-1` and fresh registers above (`lower.chiral:211-212`) | agrees: question 7's group of one past six parameters would be an erase refusal; the census prints question 7's count, want 0 |
| the module | a new `lib/lowering/upper/contify.chiral` (design §6) | `optimize.chiral` imports `ssa` alone (`:28-29`); `erase` imports `optimize` (`erase.chiral:27`); `compile-back` imports `lower`, `optimize`, `erase` (`:15-17`); `prelude/map`'s `m-lookup` takes a comparator (`lib/prelude/map.chiral:86`) | agrees: `reg-types.chiral` imports `prelude/prelude` and `lowering/tal/ssa`, where `DData` and `DCtor` live (`ssa.chiral:52-53`); `contify.chiral` imports `lowering/tal/ssa`, `lowering/tal/reg-types`, `lowering/upper/optimize` and `prelude/map`; `compile-back` imports it; no cycle |
| other gates' needles, `tools/test/closure-dispatch.sh:144-152` | not named | M6 at `compile-all.chiral:60`; M12 at `compile-back.chiral:427`, M14 at `:431`, M11 at `:449` | constrains: each needle stays byte-identical and occurs once. The second `prune-fix` keeps reading `filtered`, the pre-pass pool |
| `tools/test/samples/e39/corpus.tsv` | not named | `prog/prose-lint.prog` imports `lowering/compile-all`, so its blob carries `compile-back`'s closure (E318 SPEC `:116`) | constrains: step 2 re-records the `prose-lint` row alone; step 4 moves `elf-sha256` only where the pass fires |
| names | free | no def, declare or constructor matches `cfy-` or `p-contify` in `lib/`, `prog/`, `tools/test/` or any SPEC but `E296`'s mentions of this file (grep, 2026-11-18); no def or declare matches `rty-`, and no file `reg-types.chiral` exists. Tags: `E264` claims 4, `E318` 5; `p-kcell`, `p-cont`, `p-vn`, `p-packed` each claim "the next free tag" | constrains: every new name in `contify.chiral` takes `cfy-`, every name in `reg-types.chiral` `rty-`; `(p-contify)` takes the next free tag at landing, re-taken by text at step 0 |
| Phase 121 | Phase 107 was `E306`'s, named and never registered (design `:373-375`) | `run-tests.sh` dispatches to 100 at `HEAD` (`:426`), and the working copy's uncommitted hunk, another lane's, claims 46; 118 is `E318`'s, 119 `E319`'s (E320 SPEC `:344-347`), 120 `E320`'s (`:163-166`); 107 is still named by `E306`'s SPEC, which a step 0 grep for a free number reads as taken | constrains: Phase 121, re-checked at step 0 |

- **Constraints carried into §3:** `entry` threaded to the seat; one `cfy-seat`; the
  module's own call walk and tail test; `K` of one parameter at the seat; the register-type
  map in `reg-types.chiral`, mirroring `ck-fn`; a total remap; the rest renamed at a one-leaf
  site; one label counter per host; per-host placement lists for the erase fallback; pool counts
  reconciled at step 1; `(p-contify)` at the next free tag; `cfy-` and `rty-` names; the needles
  untouched; `corpus.tsv` re-recorded at steps 2 and 4; Phase 121.
- **Refusals:** none. Every target admits A2, P2 and F4.

## 3. Change plan (ordered, commit-sized)

> A step touching `lib/` or `prog/` is compiler source and owes the build rule in
> [[working-discipline]]: build-new, test, promote, generations from the same
> blob until two consecutive agree, a non-empty check before every `cmp`, a stop
> at `C4`. A comment-only edit counts. Every compile runs under
> `tools/contain/contain.sh`, one compiler-sized build at a time.

### Step 0: preconditions, no commit

- Refuse to start unless each is built, read in the files: `E280` (`Pass`, `pass-tag`,
  `pass-on?`, `shipping-passes` in `lib/lowering/passes.chiral`; `lower-defs` and
  `back-program-x` take `ps`); `E266` (`tail-call-of` holds no `(<=i (length I64 args) 6)`);
  `E319` (`Cont`, `t-cont`, `t-jump` in `ssa.chiral`, their arms in `rmap-block`, `uses`,
  `erase-term`, `tp-collect`, `ck-fn`); `E294` (`tt-case` carries `dn`); `E320` (`p-cont`
  in `Pass`); `E318` (`csp-seat`) and `E264` (its seat), each after `prune-fix`.
- Re-read every line §2 cites; a moved line is re-pinned in the step that edits it.
- Re-take the tag: the highest `pass-tag` in `passes.chiral` plus one. Re-take the phase:
  no `run_phase 121` and no SPEC, part or record naming Phase 121 besides this file; if
  taken, the next free number, stated in step 3's commit.
- Grep the callers of `back-program-x`, `back-program` and `lower-defs` under `lib/`,
  `prog/` and `tools/test/`; any beyond §2's three is added to step 2.
- Save the subjects: the compiler blob (`prog/compiler.prog` over HEAD's `lib/`), and
  `sA.prog`, `rmw.chiral`, `k2_sep.chiral` from `x22/p/` in
  `records/probes/session-5ac3cc62-x22.tar.xz`, extracted to scratch.
- Re-run `dom.py` (`WIDE=1 POOL=1`) and `scripts/frame.py` with `dom.py` copied beside it
  (design `:226-228`) over the saved compiler blob. Probe 6's F4 row reads 359 functions
  (229, 130) and 212 constants, and its counterfactual 351 no longer applies once `E266`
  is built; record both readings.
- List every gate under `tools/test/` that pins an emitted image or a compiled program's
  output, from a grep for `sha256sum` and for `cmp` against a stored file. Step 4 reads
  each before and after.
- Save the gate-check baseline: the suite, ledger-lint and the lens check.

### Step 1: the analysis, in the census only

- **Target:** new `lib/lowering/upper/contify.chiral` (analysis half);
  `prog/optimizer-census.prog`.
- **Change:**
  - `contify.chiral`, a header citing this SPEC, the design and `records/author-calls.md:781`,
    and:
    - `cfy-calls`: one TFn's call sites, each `(callee, tail?, site index)`, by §2's walk;
      a tail pair inside a `t-cont` body returns where the host returns (pass step 1).
    - `cfy-graph`: nodes for every pool function and every non-tail site; Root edges to
      each name in the outside set, to each function not reached from the entry over the
      call edges, to each function of more than six runtime parameters with two sites or
      more, and to each continuation node; a tail pair an edge from caller to callee; a
      continuation node an edge to its callee. Every def's calls count, reached or not
      (question 4).
    - `cfy-idoms`: Lengauer and Tarjan, the simple form with path compression, over
      `prelude/map` keyed by DFS number.
    - `cfy-anc`: `A(f)`, the ancestor of `f` whose immediate dominator is Root, Unknown
      when that is `f` itself (MLTONCONTIFY:310-313).
    - `cfy-frame`: each contified function's final host, `A` followed to an Unknown
      function; the call graph left after contification over the Unknown functions and its
      reachability to each host; a host's recursive sites, the non-tail calls in its merged
      body to an Unknown function that reaches it; each placed function's stack set (design
      `:230-239`); the C0, C1, C2 class; the topmost C2 function of each placement chain
      gains a Root edge.
    - `cfy-analyse : (-> (List Str) (List TFn) CfyA)`, rounds of `cfy-graph`, `cfy-idoms`,
      `cfy-anc`, `cfy-frame` until no Root edge is added. `CfyA` holds, per function, its
      `A`, its form (one-entry, several-entry, kept) and its class, and per round the edges
      added.
  - `optimizer-census.prog`: after `prune-fix` and `csp-seat`,
    `cfy-analyse` over the pool's TFns with the outside set `("compile-main")`. It prints
    `contify round=<r> roots-added=<n>` per round, `contify took <name> <host> <form> <class>`
    per contified function, and
    `contify fn=<f> const=<c> one-entry=<a> several=<b> arity-roots=<w> outside=<o> c0=<..> c1=<..> c2=<..> frame-refused=<..> frame-rounds=<..> c2-noreg=<..> q7=<..>`,
    where a constant is a pool function of no parameter, `c0`, `c1` and `c2` are the
    first round's classes (design §6, row C), `c2-noreg` counts the C2
    functions whose body defines no register past its parameters (design `:312-314`), and
    `q7` counts one-entry callees that define a parameter register or take one source
    register at two parameter types (question 7).
- **Measured here:** on the saved compiler blob the census counts, the source-named subset
  beside step 0's `frame.py` reading, and each difference named as §2's pool row requires.
  The pass's immediate dominators on the compiler's graph, dumped to scratch, agree at
  every node with an independent computation over the same dump (`dom.py`'s iteration run
  on the dumped edges). `sA`, `rmw` and `k2_sep` take 8, 4 and 8, every one C0, as Probe
  6 found (design `:309-310`). `q7=0`. Record time and peak memory beside the census
  without the pass. The probe scripts and dumps go to a new
  `records/probes/session-<id>-e321.tar.xz`.
- **Build rule:** none owed. `contify.chiral` is in no closure the compiler is built from
  until step 2, and the census is outside it.
- **Size:** M. About 260 lines of `contify.chiral` (the walk 30, the graph 50, the
  dominators 90, `A` 15, the frame test 60, the rounds 15), about 25 of census.

### Step 2: the placement, the seat, the switch off

- **Target:** new `lib/lowering/tal/reg-types.chiral`; `contify.chiral` (placement half);
  `lib/lowering/compile-back.chiral` at
  `lower-defs`, `back-program`, `back-program-x` and a new `cfy-seat`;
  `lib/lowering/compile-all.chiral:39`; `prog/e259-region-buffer.prog:151`;
  `lib/lowering/passes.chiral`; `prog/optimizer-census.prog`;
  `tools/test/samples/e39/corpus.tsv`.
- **Change:**
  - `reg-types.chiral`: a header citing this SPEC, `E296`'s SPEC as its second importer,
    PRB-70 as the reason it mirrors `ck-fn` and may not import `lowering/tal/check`, and
    each arm's line in `check.chiral`; the map of §2's entry-and-read-types row, one entry
    per register, scope-aware under `t-cont`, answered per TFn and per position in a block.
  - `contify.chiral`:
    - imports `lowering/tal/reg-types`, whose `rty-` map types every entry and read.
    - `cfy-free`: the registers a block reads and does not define, each at its type from
      the `rty-` map at the site; a `t-cont`'s free set is its scope's with each body's reads.
    - `cfy-relabel`: every label in a block shifted by a base; `cfy-max-label`; the host's
      label counter, threaded through `cfy-place`, from which every shift base and every
      new label is drawn (§2, the labels row).
    - `cfy-place`: one walk over each Unknown function, recursive into what it places
      (pass step 4). At a non-tail site whose callee has `A` at this site, or a tail site
      whose callee has `A` at the host: a one-entry callee, question 7's case aside, is
      remapped by `rmap-block` (parameters to the sources, every other register from the
      host's `nregs`) and relabelled from the counter. At a tail site its leaves stay
      returns. At a non-tail site with one leaf, the rest is renamed `dsts` to the leaf's
      sources and placed after it; with two leaves or more, the rest becomes
      `(cont K dsts reads rest)`, `reads` from `cfy-free` of the rest, each leaf a
      `t-jump K`, and the block ends in `t-cont` with the moved body as its scope. The
      several-entry callees with this `A` form one group, each a `Cont` whose parameters are
      its registers `0` to `k-1` remapped past the host, typed by its declaration, with
      `K`'s reads as its own; bound in `K`'s `t-cont` at a site, or at the top of the host's
      body where `A` is the host; each call to one a `t-jump` carrying the sources (pass
      step 5). Question 7's callee takes the group form with one member.
    - `cfy-pool : (-> (List Str) (List DData) (List TFn) CfyR)`: `cfy-analyse`, then
      `cfy-place`; `CfyR` holds the output TFns, per host the names placed in it, and the
      counts of step 1.
  - `compile-back.chiral`: `cfy-seat ps entry datas pairs`. When
    `(pass-on? ps (p-contify))` holds it runs `cfy-pool (cons entry nil) datas` over the
    pairs' TFns, drops each contified pair, erases each rewritten host by `erase-fn datas`,
    and on an `xf-err` keeps that host's input pair and every pair placed in it. Off, it
    answers its input. `back-program-x` (`:443-445`) and `lower-defs` (`:280-281`) pass
    `pruned` through it after `csp-seat` and ahead of `E264`'s seat; both take `entry`
    after `ps`, and `back-program` takes it first. A header block above `cfy-seat`
    cites this SPEC, `records/author-calls.md:781` and the PRB-70 reason the re-check runs
    in the census.
  - `compile-all.chiral:39` passes `entry`; `e259-region-buffer.prog:151` passes
    `"compile-main"`.
  - `passes.chiral`: `(p-contify)` after the last constructor at step 0's tag, a header
    line naming `E321`. `shipping-passes` unchanged.
  - `optimizer-census.prog`: the analysis call of step 1 becomes `cfy-seat`'s pool step at
    `oc-passes`. Every rewritten host is checked by `ck-fn` under a `CEnv` whose `fns` are
    read off the output pool; a host refused where its input and every function placed in
    it were accepted counts as `refused-new`. The summary line gains
    `k-params-max=<..> erase-refused=<..> refused-new=<..> calls-in-hosts=<c0>:<c1>`, the
    last the rewritten hosts' `i-call` count before and after. The `(chk-err (msg Str))`
    line stays (`tools/test/diag.sh:250`).
  - `corpus.tsv`: re-recorded by `tools/test/effect-row.sh --record` with the candidate;
    the diff is the `prose-lint` row alone.
- **Measured here:** the census with `p-contify` on over the compiler blob and the three
  subjects: step 1's counts unchanged, `k-params-max=1`, `erase-refused=0`,
  `refused-new=0`, and on `k2_sep` no `call` to a pool function left in `compile-main`.
  The suite's subjects compiled with `p-contify` on give the output they give with it off.
- **Build rule:** the compiler's source changes and, with `p-contify` off, its emission
  does not, so `C1 == C2` is expected; `C1 != C2` stops the step for a `revisit`.
- **Size:** L. About 40 lines of `reg-types.chiral` with its header; about 160 of
  `contify.chiral` (the free walk 30, labels and the counter 15, placement 95, the pool
  20), about 25 in `compile-back.chiral` with the header, 1 in
  `compile-all.chiral`, 1 in `e259-region-buffer.prog`, 3 in `passes.chiral`, about 25 of
  census.

### Step 3: Phase 121

- **Target:** new `tools/test/contify.sh`; new judge `prog/gate-contify.chiral`; new driver
  `prog/contify-drive.prog`; new `tools/test/samples/e321/` (the fixtures of §4, `counts.tsv`,
  the three subjects); one `run_phase` line at the end of `run-tests.sh`'s dispatch block,
  its hunk staged alone.
- **Change:**
  - The driver, in `prog/e259-region-buffer.prog`'s form, runs the front and the back
    in-process at a pass set it is handed and the entry `compile-main`, prints each object
    function's listing (`listing/mach.chiral`) and writes the ELF the front end runs. The
    LN and LD rows' hand-built TFns go to `cfy-pool` from the driver, which checks each
    output with `ck-fn`.
  - The front end, after `op-agree.sh`'s form: a scratch `lib/` per leg, `edit` refused
    unless its needle occurs once and the file changed, no verdict of its own, every
    deadline the judge's. Per leg one driver build and one census build, both by the
    promoted binary from the leg's `lib/`, one at a time. The census runs over the
    compiler blob for row C and over each fixture's blob, and rows K2, W, RT, RN, RH and
    RC read their counts (contified, arity roots, frame refusals, frame rounds) off its
    summary line, since the driver's back end answers pairs and no count. The base leg
    runs every fixture at `(p-fold p-peep)` and at the same set with `p-contify`, spelled
    out, so the rows read the same before and after step 4; LB runs at both sets with
    `p-cont` added.
  - The judge imports `prelude/prelude`, `prelude/string`, `ports/stdio` and
    `evidence/gate-judge` and no `lowering/` module, built by `judge_build`
    (`tools/test/judge.sh:51`), so its closure holds nothing it judges
    (`records/author-calls.md:545-546`).
  - `counts.tsv` holds the compiler blob's census summary at the revision this step lands,
    with that revision named; the live blob's counts print beside it, unpinned.
  - `run-tests.sh`: `run_phase 121 "contification over return locations, graded alone (E321)" contify.sh`.
- **Measured here:** every mutant of §4 red at every row it names. If MI convicts no row,
  the compiler's graph holds no node whose semidominator differs from its immediate
  dominator under the pass's DFS order; the step then adds a fixture whose graph holds one,
  names the node in the commit, and MI is re-run until red.
- **Build rule:** none owed. The judge and the driver are outside `prog/compiler.prog`'s
  closure.
- **Size:** L. About 170 lines of script, 160 of judge, 40 of driver, 19 fixtures about 270
  lines.

### Step 4: graded alone, then shipped once `N8` re-checks every compile

- **Precondition, `N8`:** refuse to start unless `enforcement/N8` is built: every shipping
  compile runs the floor check over the program it produced, outside the compiler's
  closure, and withholds the output on a refusal naming the def. Confirm a rewritten host's
  `t-cont` and `t-jump` reach `N8`'s checker as they reach the census's `ck-fn`.
- **Precondition, the grade:** `tools/test/pass-set.sh --grade` over the shipping set with
  `p-contify` added. Every phase's tally equals the shipping series', or each difference
  is a pin step 0 listed that moved because the pass fires on that phase's subject. Any
  other red stops the step.
- **Target:** `lib/lowering/passes.chiral`; `corpus.tsv`; each pin the grade moved.
- **Change:** `shipping-passes` gains `(p-contify)` after `(p-spec)` when present and
  ahead of `(p-unbox)` when present. `corpus.tsv` re-recorded: the diff moves `elf-sha256`
  only, on roots where the census contifies; a moved `blob-sha256` or observation stops the
  run. Outside the phase, read and recorded: `tools/bench/crypto-kernel.sh trace` before and
  after on its six subjects, the byte columns unchanged and `instr` and the slot columns
  falling on `sA`, `sD`, `sR1` and `sF` (design `:690-694`); the
  self-compile's wall time, best of five, base and candidate interleaved.
- **Build rule:** the pass fires on the compiler's own source (571 functions and constants
  by source census), so emission changes and the first agreement is `C2 == C3`
  (`docs/definitions/working-discipline.md:35-41`); stop at `C4`.
- **Size:** S.

### Step 5: records

- `docs/elements/ledger.md:574` reads `built` with the commit, the counts and Phase 121; the
  roster row (`docs/arcs/emitted-speed-arc.md:593`) reads `built`; the next `ES` row of
  `records/emitted-speed-arc.md` holds the census on each subject, the frame rounds, the
  class counts, `refused-new`, the compile time and memory, the bench reading and the
  grade.
- **Size:** S.

## 4. Conformance gate

- **Baseline:** no Phase 121; no pass computes a return location; the census runs no
  contification.
- **Expected:** Phase 121 green, every row `ok`, each mutant red at every row it names. A
  mutant may redden more rows than it names (MO and ME redden RP, whose callee is no longer
  contified); the judge convicts on the named rows.
- **Named phase:** Phase 121, `tools/test/contify.sh`, judged by `prog/gate-contify.chiral`.
- **Rows** (each fixture at the pass set with and without `p-contify`; "output right" is
  the exit code and stdout equal to pass-off's):

  | row | subject | want, pass on |
  |---|---|---|
  | K2 | `k2_sep.chiral` | `compile-main`'s listing names no pool label in a `call` or `tailcall` and holds one back-edge `jmp`; the 8 functions absent from the pool; output right, `heap-allocated` equal; contified 8 |
  | T | a one-site callee at the caller's tail pair | no `tailcall` of it; callee absent; output right |
  | N | a one-site one-leaf callee at an inner site | no `call` of it; no continuation bound; callee absent; output right |
  | L2 | a one-site two-leaf callee at an inner site | no `call`; one continuation bound, each leaf a `jmp` to it; callee absent; output right |
  | H | `f` called once at an inner site, tail-calling `h` from two arms, `h` called nowhere else | `h` a continuation with two jumps; no `call` or `tailcall` of `f` or `h`; output right |
  | LP | a tail-recursive loop called from one inner site | a continuation with a back-edge `jmp`; callee absent; output right |
  | W | the same loop at seven runtime parameters, called from two sites | the loop keeps its label and its calls; arity roots 1 |
  | Z | a constant read at one site, a second read at two | the first absent, the second present with two calls |
  | RT, RN | a one-site callee at the tail pair, and at an inner one-leaf site, of a host recursing through a non-tail self call elsewhere, 100,000 levels deep | the callee keeps its label and its call; frame refusals 2; the host's `enter nregs=` equal to pass-off's; the recursion completes under `ulimit -s 8192`, as with it off |
  | RP | a one-site callee at an inner non-tail site whose body holds the host's only recursive call, 100,000 levels deep (C1) | contified; the host's `enter nregs=` at most the host's and the callee's with it off; completes under `ulimit -s 8192` |
  | RH | `f` called once at an inner site of a host recursing through a non-tail self call elsewhere; `g` called once from `f`; neither recurs | `f` keeps its label and its call; `g` inside `f`; frame refusals 1, frame rounds 2; output right |
  | RC | a host recursing only through a closure it builds and applies, a one-site callee at an inner site off that path, 100,000 levels deep | the callee keeps its label and its call; frame refusals 1; completes under `ulimit -s 8192` |
  | S | an unreached function whose only site is itself, and an unreached pair `f -> g -> f` | compiles; output right; both present |
  | P | a one-site one-leaf callee at an inner site; the caller reads after the call a register number the callee also defines | output right |
  | P2 | a temporary defined before an inner two-leaf call and read after it, in no binder environment | the census's `ck-fn` accepts the host; output right |
  | LB | a one-site two-leaf callee at an inner site whose body holds two non-tail cases in sequence, compiled with `p-cont` on so the callee carries groups labelled 0 and 1, the second inside the first's body and both leaves inside the second's, the second case's result at a type other than the callee's return; placed in a host that holds a group labelled 0 of its own | `ck-fn` accepts the host; every `jmp` reaches its own group; output right |
  | LN | hand-built: a host holding a `tt-lin` register live across an inner two-leaf call, the callee taking a second `tt-lin` source; and the same callee as a several-entry loop | the moved body consumes the passed source; `K` and the group each declare the host's live linear register as a marked read; `ck-fn` accepts every host |
  | LD | hand-built: a one-entry callee that redefines its parameter register 0 | it takes the group form, one member; `ck-fn` accepts the host; the driver's evaluation equals the input's |
  | C | the compiler blob | the summary line equals `counts.tsv` field by field, `k-params-max=1`, `erase-refused=0`, `refused-new=0`, `q7=0` |

- **Mutants** (each one edit in the leg's scratch `lib/`):

  | mutant | edit | red rows |
  |---|---|---|
  | MO | the pass left out of the set | K2, T, N, L2, H, LP, Z |
  | MN | the call analysis in place of the dominators (A1) | H, LP, K2, C |
  | MX | a several-entry callee moved at its first site | H, LP |
  | MJ | a leaf left a return where `K` is bound | L2, P2 |
  | MK | `K`'s reads from the binder environment alone | P2, C |
  | MR | the call's `dsts` left unrenamed at a one-leaf site | N, P, K2 |
  | MP | the remap over the parameters alone | P, K2 |
  | MD | a kept callee's pair dropped | W, Z |
  | MA | the arity root removed | W, C |
  | MS | no Root edge for an unreached function | S, C |
  | ME | the seat's outside set empty, so nothing is reached and every function is a root | K2, T, N, L2, H, LP, C |
  | MU | the pass answering its input unchanged, in the census | C |
  | MG | the frame test removed (F2) | RT, RN, RH, C |
  | MQ | a C1 function refused as well (F1) | RP, C |
  | MT | every failing function of a chain refused in one round | RH, C |
  | MC | the frame test's call graph leaving out the `$applyn<n>` dispatchers' calls | RC, C |
  | MF | the frame test reading the immediate caller's component (`X11`'s) | RP, C |
  | ML | entry types read from the callee's declaration in place of the host's registers at the site | LN |
  | MB | labels in a placed body left unshifted and the counter not advanced past them, so `K` takes 1 (LB) | LB (each leaf's jump to `K` is captured by the callee's group 1, whose parameter type differs: `ck-fn` refuses) |
  | MV | question 7's callee moved by renaming | LD |
  | MI | the semidominator taken as the immediate dominator, Lengauer and Tarjan's last pass skipped | C (step 3 adds a fixture if it convicts nothing) |

- **Outside the phase:** the suite's subjects equal with the pass off and on (`E280`'s
  grade); the census's `refused-new=0`; the bench and wall-time readings of step 4.
- **Done when:** Phase 121 is green on the promoted binary with every mutant red at its
  rows, and the census over the compiler blob prints `refused-new=0` and `erase-refused=0`.
- **Uncovered until `N84` lands:** no row re-derives a rewritten host's grades.

## 5. Residue and links

- **Deliberately unbuilt:**
  - The type re-check on every shipping compile: `enforcement/N8`; step 4 waits on it.
  - The grade re-check: `enforcement/N84`, cited only.
  - A seventh parameter on a continuation, 12 functions on the compiler:
    `emitted-speed/X20`. Its roster row does not yet carry the measured need (design `:714-716`).
  - A second contification after `X15`: `emitted-speed/X15` (question 9).
  - Unreached defs and their calls, 34 functions and 7 constants under F4:
    `lowering-and-emit/LE30`.
  - The producer marking linear binders `tt-lin`: `lowering-and-emit/LE52` question 9, a
    row owed. Until it lands LN is the whole evidence for linearity through the pass.
  - C2 moves under `rd-packed` whose spills fit the host's peak: a `revisit` of the design
    when `records/author-calls.md:776` rules (design §8).
  - A stack grade that reports a frame change at a port: no row holds it (design §8).
- **Owed outside this write:** the `x11r/` probes `records/author-calls.md:781` cites are
  archived nowhere (design §2, Probe 2). `E296`'s re-pointing from `X11` to `E321` is done
  (ES-18, `e10874e4`).
- **Follow-on:** `E264` and `E296` sit after this seat, and `E296` imports
  `reg-types.chiral`; `X15` and `X20` read its census.
- **Prior art:** FD-201 pins the graph, the analysis and its maximality over MLton's graph
  (FLUETCONTIFY:124-126, Theorem 9 at :1886; MLTONCONTIFY:298-313), the cost (FLUETCONTIFY:2092-2093)
  and MLton's dominator algorithm (FLUETCONTIFY:1965, MLTONCONTIFY:418); FD-183 the join's
  typing (TALTOPLAS:201); FD-197 the stack guards of GCC, LLVM and rustc, none keyed on
  whether the moved frame was already on the stack at each level, so F4 has no pinned
  precedent. No new query was run. **Owed, unpinned:** Lengauer and Tarjan's paper (TOPLAS
  1979, FLUETCONTIFY reference 17) and MLton's `Graph.dominators` source, which the step 1
  implementer reads; Cooper, Harvey and Kennedy stays unpinned and unused.
- **Related:** [[arcs/parts/emitted-speed-X22]], [[arcs/emitted-speed-arc]],
  [[arcs/parts/lowering-and-emit-LE52]], [[arcs/enforcement-arc]], [[records/findings]]
  FD-183, FD-197, FD-201; `E266`, `E280`, `E294`, `E301`, `E318`, `E319`, `E320`, `E264`,
  `E296`; `records/author-calls.md:760`, `:767`, `:775`, `:781`.

## 6. SPEC audit, 2026-11-18

`pipeline-audit` at SPEC level, at `HEAD` `e10874e4`. **Verdict: PASS.** No blocking FLAG.
`git diff --stat d4c0f2ac e10874e4 -- lib prog bin tools/test` is empty, so §2's code
reading stands; every code citation was re-opened at `e10874e4`. Nothing is built:
`contify.chiral`, `reg-types.chiral`, `tools/test/contify.sh` and `tools/test/samples/e321/`
are absent.

- **The label rule.** §2 drew a moved body's labels "past the host's largest label" and
  `K` "above every label in the host", so on LB's own fixture both took 1 and each leaf's
  jump to `K` landed in the callee's group: labels shadow, innermost first (LE52 `:306`,
  `:312`). And as drafted LB could not convict MB: with one callee label and the host's 0,
  `K` took 1 and no jump was captured. FIX: one counter per host, every label in a rewritten
  host distinct; LB's callee carries labels 0 and 1, its second case typed apart from the
  return, so MB's captured jump fails `ck-fn`.
- **The register-type map.** One module, `lib/lowering/tal/reg-types.chiral` (`rty-`, no
  import of `check.chiral`, PRB-70), replaces `cfy-rtys` and `E296`'s `vn-tymap`, as the
  `revisit` ES-18 fixed (`records/emitted-speed-arc.md:177`). `E296` waits on this
  element, so this element builds first and creates it at step 2. FIX: §1 Order, §2's map,
  module and names rows, step 2's target, change and size.
- **Order.** `E319` builds after `E318` and `E264` (E319 SPEC `:121-127`) and this element
  after `E319`, so both are strict predecessors; the drafted "no build order" and the
  "when built" seat clauses described a case that cannot occur. FIX: Order, step 0's refuse list, the census
  and seat lines. The chain reads `E266`, `E318` and `E264`, then `E319`, `E320`, `E321`.
- **Gate.** The driver's back end answers pairs, so no row could read a count; the census
  now runs over each fixture and K2, W, RT, RN, RH and RC read its summary line. LB runs
  with `p-cont`. P names a one-leaf site, which MR's edit needs. Row C's `c0` to `c2` are
  the first round's, as the design's row C reads, since the last round holds no C2 by
  construction. "Red exactly at its rows" was false for MO and ME, which also redden RP;
  the judge convicts on the named rows. Every design row and mutant is carried (RP, RH,
  RC, LN and F4's MG, MQ, MT, MC, MF among them); LB, LD, ME, MB, MV and MI are added, each
  traced to §2 or a design question.
- **Citations.** FIX: `run-tests.sh` `:424` to `:426`; E320 SPEC `:58` to `:61` and `:156`
  to `:163-166`, `:344-347`, after its audit moved them; `compile-emit.chiral:383` to
  `:383-384` and `:280-283` to `:283-285`; `back-program` takes `entry` first, since `E280`
  leaves it without `ps` (E280 SPEC `:143-144`); `N8`'s row cited at
  `docs/arcs/enforcement-arc.md:562`; step 4's bench reading restored to the design's
  (`:690-694`); the `E296` bullet re-pointed to its revised SPEC. Every other citation
  says what the SPEC says, the pins FLUETCONTIFY:1965 (Lengauer and Tarjan, reference
  17 at :2275) and MLTONCONTIFY:418 (`Graph.dominators`) among them.
- **Phase 121** is free: no `run_phase 121`, and no SPEC, part or record but this file
  names it; 118, 119 and 120 are `E318`'s, `E319`'s and `E320`'s.
- **Step sizing and the build rule.** Each step is one commit. Steps 1 and 3 touch no file
  in `prog/compiler.prog`'s closure and say so; step 2 converges at `C1 == C2` with the
  switch off, step 4 at `C2 == C3` with a stop at `C4`
  (`docs/definitions/working-discipline.md:35-41`).
- **Prior art.** No new query. Lengauer and Tarjan's paper and MLton's `Graph.dominators`
  source stay owed and unpinned (§5).
