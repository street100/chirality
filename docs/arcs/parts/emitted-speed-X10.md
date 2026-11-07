---
row: emitted-speed/X10
arc: emitted-speed
title: adopting `specialize`, by call-site constants, as a pool pass beside `X3`'s
kind: law
origin: connect
req: 2, 7
status: draft
updated: 2026-11-07
---

# emitted-speed/X10: adopting `specialize`, by call-site constants, as a pool pass beside `X3`'s

> One roster row worked up, produced by the `element-design` run. It runs BEFORE
> the row has an element number. §6 is the packet the mint executes.

**Verdict in one paragraph.** The row is a real delta, and it is larger than "a
call site". `specialize-raw` builds one residual per call and nothing drives it:
no code collects the bindings, rewrites the caller, names residuals apart or
redirects a residual's own recursive call. It also runs `dead`, the pass the
shipping path excludes as a miscompile. The bindings need no interprocedural
fact. The caller's own constant environment, the one `fold` already keeps,
yields them: on the compiler itself, 840 of 6,020 call sites pass a bindable
constant, giving 342 distinct (callee, binding) pairs. Folding pays for 104 of
the 342; the other 238 fold nothing and are pure growth. On ChaCha it takes the
`(- 32 n)` out of each of the 320 rotates per block. It removes no call in any
subject. The shape chosen is call-site cloning with a keep rule (a residual
survives only if fold removed an operation or a case), a self-call redirect for
invariant positions, `fold` alone, sitting on the typed pool after `prune-fix`
ahead of `E264`. Grading waits on `X4`, the value check on `enforcement/N23` and
`N43`, and unrolling on `enforcement/N32`. No NEEDS-AUTHOR.

## 1. The obligation

- **The row:** the written specializer reaches the shipping path, with a source
  of static-argument bindings, and what it does to the emitted code is measured
  and graded alone. Its outcome is one pass at one seam, or a recorded refusal.
- **Serves:** requirement 7 of [[arcs/emitted-speed-arc]], "A transformation
  this tree has already written, or one every surveyed compiler ships, reaches
  the shipping path, and what it did to the emitted code is read out of the
  emitted code" (`docs/arcs/emitted-speed-arc.md:303-305`), first half; and
  requirement 2, "Every transformation this arc adds is graded alone before it
  ships, and the compiler still reproduces itself" (`:261-262`).
- **Goal:** [[goals/emitted-speed]] condition 1 (`docs/goals/emitted-speed.md:52`),
  which requirement 7 measures toward and cannot grade.
- **Rulings it sits under.** `CI20` (`.planning/DISPATCH-QUEUE.md:628`), option
  (a), ruled by the author 2026-10-03: `X10` to `X12` move into phase 1. Every
  rewrite is value-checked per rewrite in the checker's process, outside the
  compiler, and a failed rewrite refuses the compile (`records/author-calls.md:558`),
  under the widening that every pass changing emitted code carries its own value
  evidence (`:556`).

## 2. What the tree holds

Measured 2026-11-07. Code read at HEAD `4a2256d6` with `git show`, since the
working tree's `lib/` holds an uncommitted build. Probes ran on that commit's
`bin/chirality-bin`, sha256 prefix `17a6769dc042e467f5fc6345` (the binary
`X12`'s probes used), over a `git archive` copy of `lib/`, `prog/` and `bin/` in
the session scratchpad, one compile at a time.

- **Bank.** No bank holds specialization, partial evaluation or the optimizer.
  [[banks/INDEX]] lists none and the arc's bank census names [[banks/erasure]]
  and [[banks/memory]] for this arc's other groups (`docs/arcs/emitted-speed-arc.md`
  §"What the arc says the tree already holds"). The concept here is one written
  function, one call site and one constant environment, all in two files, so the
  table below is its whole census and no bank is built for it. Shard A of
  [[banks/erasure]] bears on it: `q=0` parameters are gone before tal
  (`X12`'s table, `docs/arcs/parts/emitted-speed-X12.md`), so `specialize`
  never sees one.

### The pass and its seam

| what exists | where | rung | reached by |
|---|---|---|---|
| `SVal`, the static-argument value: an `I64` or a nullary constructor | `lib/lowering/upper/optimize.chiral:33` | IMPLEMENTED | `specialize-raw` |
| `specialize-raw`: renumbers parameters so unbound come first (`mk-remap`), renames the body (`rmap-block`), prepends one `i-const` or nullary `i-con` per bound position (`mk-entry`), names the result `<name>#spec`, then runs `dead (fold …)` | `optimize.chiral:254-263`; `mk-entry` `:244-250`; `#spec` and `dead` at `:262` | built, unadopted | nothing |
| `specialize`, the entry point, which is `specialize-raw` | `optimize.chiral:270-271` | built, unadopted | nothing. The row cites `:264-265`, which at HEAD is the pipeline's section comment |
| `rmap-instr` renames registers and leaves the callee name of an `i-call` as it was | `optimize.chiral:209` | IMPLEMENTED | `specialize-raw` |
| `fold`'s constant environment: an `i-const` at `tt-i64` and a nullary `i-con` enter it, a call kills its destination | `optimize.chiral:96-107` | IMPLEMENTED, shipping | `opt-tfns` |
| `fold-prim` refuses division and remainder by zero, so folding is total on what it folds | `optimize.chiral:61-67` | IMPLEMENTED | `fold` |
| `dead`, excluded from the shipping path as a miscompile: wired whole the compiler runs `293 passed, 98 failed`, `dead` alone `33 passed, 9 failed` | header at `lib/lowering/compile-back.chiral:229-237` | IMPLEMENTED, unwired | `optimize`, `specialize-raw` |
| `opt-tfns`, `fold` per def over that def's own TFns | `compile-back.chiral:250-254`, called at `:275` and `:394` | IMPLEMENTED | `lower-pool`, `probe-arms`. The row and requirement 7 cite `:247-250`; the text is unchanged |
| the whole typed pool, which exists only after `lower-pool`, then `filter-erasable` pairs each TFn with its NFn, then `prune-fix` | `lower-pool` `:260-275`, `filter-erasable` `:188-199`, `back-program-x` `:427-440` (the shipping entry), `lower-defs` `:278-281` | IMPLEMENTED | `ca-round` |
| `E264`'s pool pass, minted: a fixpoint over the typed pool after `prune-fix` at both back entries, re-erasing what it rewrote | `docs/elements/catalog.md:695`; placement at `docs/arcs/parts/emitted-speed-X3.md:311-319` | design | nothing yet |
| the status line | `docs/definitions/status-ledger.md:228`, "built and unadopted". The row cites `:177` | recorded | |

### The grade and the check

| what exists | where | rung |
|---|---|---|
| `uscale`, `q · Γ` | `lib/typing/qtt.chiral:65-69` | IMPLEMENTED |
| `qmul q q0 = q0` for every `q`: `q0` annihilates on the left, `q1` is the unit, and `qw` times `q0` is `q0` | `qtt.chiral:24-29` | IMPLEMENTED |
| the application rule scales the argument's usage by the callee's quantity | `lib/typing/kernel.chiral:1084` | IMPLEMENTED |
| a tal `TFn` carries no quantity and no row | `lib/lowering/tal/ssa.chiral:43`; `X12` §2 | IMPLEMENTED |
| the per-pass switch | `emitted-speed/X4` | open |
| the per-rewrite value check, its gate and its in-compile half | `enforcement/N23` designed; `enforcement/N43` open (`docs/arcs/enforcement-arc.md:597`) | unbuilt |
| compile-time evaluation licensed by totality, naming `specialize` | `enforcement/N32` (`docs/arcs/enforcement-arc.md:586`) | open |

### Probes, 2026-11-07

One probe root, `x10-census.chiral`, in the session scratchpad
(`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/x10/probe/`).
It replicates `lower-pool`'s loop over the program read on stdin (`compile-fn`,
then `opt-tfns`, which is `fold`), so its pool is the shipping pool before
`filter-erasable` and `prune-fix`. It walks every `i-call` under a constant
environment built the way `fold-instr` builds one, keeps a binding only where it
types against the callee's parameter, and runs `specialize-raw`'s steps with
`fold` alone on each distinct (callee, binding) pair. Three subjects:

- **compiler**: the `prog/compiler.prog` blob from HEAD's `lib/`, 992,961 B,
  sha256 prefix `506ad79fd88af6f272a42d62`.
- **chacha**: `chacha-block` called once from `compile-main`, over
  `lib/crypto/chacha.chiral`. `FD-49`'s Keccak factoring has no root in the tree:
  `lib/crypto/keccak-p.chiral` holds the constants alone, and its steps wait on
  `Bits n` (`:6-7`). ChaCha is requirement 1's subject and `FD-64`'s worked case.
- **read**: `tools/bench/neuron-loop.sh`'s `read` subject, regenerated with
  `LIM=100000` and `UPDATES=10000000` (`tools/bench/neuron-loop.sh:65-74`).

| figure | compiler | chacha | read |
|---|---|---|---|
| TFns in the pool, instructions | 1,844, 38,924 | 34, 402 | 16, 189 |
| `i-call` sites, all naming a pool function | 6,020 | 82 | 8 |
| sites passing at least one bindable constant | 840 (14.0%) | 20 | 3 |
| distinct (callee, binding) pairs | 342 | 17 | 3 |
| pairs on callees of 10 instructions or fewer | 191 | 5 | 0 |
| pairs where fold removes a primitive or a case: **kept** | 104 | 16 | 3 |
| kept residuals' primitives, before and after | 518 to 232 | 157 to 106 | 26 to 15 |
| kept residuals' cases, before and after | 247 to 210 | 17 to 16 | 9 to 7 |
| instructions the kept residuals add as copies | 2,135 (5.5% of the pool) | 363 | 73 |
| pairs folding nothing: **discarded** | 238, 2,794 instructions | 1 | 0 |
| most kept residuals for one callee | 4 (`mf-msg`) | 8 (`cc-u32`) | 1 |
| positions where every site passes one constant (no clone needed) | 15 | 0 | 0 |
| positions passed unchanged at every self-call | 634 | 8 | 4 |
| of those, constant at every outside site | 2 | 0 | 1 |
| calls removed | 0 | 0 | 0 |

What the kept residuals are, read from the probe's lines:

- **compiler.** Message selectors called with a constant error constructor
  collapse to their one arm: `mf-msg` 65 instructions to 3 at four sites, `k-msg`
  39 to 3 at two. List walkers restarted with `nil` or `none` drop their base
  test (`spine-args` 37 to 17, `infer-trow` 41 to 18, `rw-args` 23 to 10).
  `b1` (`lib/lowering/x64/mach.chiral:27`) is called with 105 distinct byte
  constants and folds nothing, since `pack-u32` is no `fold-prim` operation: 105
  of the 238 discards.
- **chacha.** `rotl32` (`lib/crypto/chacha.chiral:28-29`) at amounts 16, 12, 8
  and 7 goes from 5 primitives to 4, `(- 32 n)` folded. At 4 rotates a quarter
  round, 8 quarter rounds a double round and 10 double rounds, that is 320
  subtractions a block, and 320 calls to `rotl32` remain. The 4 left match the
  `rotl32=4` [[benchmarks/crypto-kernel-allocation]] §3 counts. `cc-u32` at its
  8 key offsets goes 14 to 9, once a block. `rounds` at `n = 10` goes 9 to 8 with
  its one case resolved: one iteration peeled, its recursive call still naming
  `rounds` with `n = 9`.
- **read.** `go` called from `compile-main` binds `i`, `left`, `lim` and `acc`,
  27 instructions to 23 and 3 cases to 1: again one iteration peeled. Its
  recursive call names the unspecialized `go`. The textbook static argument is
  `go`'s parameter 3, `lim`: passed unchanged at the self-call and `100000` from
  outside. Binding it does nothing for the loop unless the residual's self-call
  is redirected to the residual, which `specialize-raw` does not do (`:209`).
  The compiler's two such positions are `m-lookup` and `m-insert`'s comparator,
  passed as the nullary defunctionalized closure `$clo.$k0_6`.

### Grade preservation under `uscale`

Specialization substitutes a closed constant for a parameter. A closed term's
usage vector is zero, and `uscale q` of the zero vector is zero at every `q`
(`qtt.chiral:24-29`, `:65-69`), so the caller's context loses nothing it was
charged and the binder's uses inside the callee are unchanged, now bound at
entry. **It is grade-preserving at every quantity, because the substituted term
is closed.** Two limits on that sentence. The check cannot run where the pass
runs: a tal `TFn` carries no quantity (`ssa.chiral:43`), so the statement is
about the source reading, and the evidence the pass carries is the value check
of `records/author-calls.md:558`. And a residual executes its entry constant
once a call, as the caller did, so no execution is duplicated, which keeps the
pass outside `X12`'s D4 (`docs/arcs/parts/emitted-speed-X12.md` §3).

### Prior art

`records/findings.md` `FD-51` §6 (`:1218-1227`) is the survey this run leans on.
GCC's IPA-CP creates "specialized versions of functions" when parameters are
constant only in some contexts (`GCCIPACP:31`), crediting "A Methodology for
Procedure Cloning" (`GCCIPACP:50`), with its own growth budget of 10% of the unit
against the inliner's 40% (`GCCPARAMSOPT:290`) and a recursive-cloning depth cap
of 8 (`GCCPARAMSOPT:266`). LLVM's specialiser refuses functions under 500
instructions because the inliner takes them (`LLVMFNSPEC:62`, `:694`, `:1057`),
caps clones at 3 per function (`LLVMFNSPEC:40`) and scores a clone by the
inlining bonus it creates (`LLVMFNSPEC:81`). Truffle splits per call site so the
clone has one caller (`GRAALSPLIT:27`). `FD-51` concludes that specialisation
cannot remove a call and leaves a smaller callee behind (`:1227`). `FD-64`
(`:2037`) adds the binding-time route, a marked parameter as Zig's `comptime`
and Rust's const generics ship it, priced at "one emitted copy per distinct
static argument and a termination guard" (`records/findings.md:2097`), and reads
`rounds`'s literal `10` as the worked case (`:2091`), which needs early
evaluation licensed by totality, `enforcement/N32` (`:2100`).

**Research owed, not blocking.** GHC's static argument transformation and
call-pattern specialisation (`SpecConstr`) are the closest published forms of
the self-call redirect and are unpinned. A query of `records/findings.md` for
`SpecConstr`, `static argument` and `call-pattern` returns nothing. §5 rests on
GCC's recursive cloning, which is pinned.

## 3. The delta

Subtract §2 from the obligation.

1. **A binding source.** The row reads it as blocked on "an interprocedural
   constant fact". That holds only for the in-place shape, which reaches 15
   positions in the compiler and none in either kernel. Call-site bindings come
   from the caller's own constant environment, which `fold` already computes
   (`optimize.chiral:96-107`). The collection walk is absent.
2. **A driver.** Absent: collecting each call site's bindings over the pool,
   deduplicating by (callee, binding), building and keeping or discarding each
   residual, rewriting each caller's `i-call` to name the residual with the
   bound arguments dropped, and re-erasing what changed.
3. **A keep rule.** Absent, and the probe shows it is what the pass mostly does:
   238 of 342 compiler residuals fold nothing.
4. **Residual names.** `<name>#spec` (`optimize.chiral:262`) gives every
   residual of one callee the same name, and the compiler would produce 105
   `b1#spec` before any filter.
5. **`dead` out of `specialize-raw`.** It runs `dead (fold …)` (`:262`), and
   `dead` is the excluded miscompile (`compile-back.chiral:229-237`).
6. **A self-call redirect.** Without it a residual of a recursive function peels
   one iteration and returns to the original: `go` and `rounds` above.
7. **A seam.** `opt-tfns` sees one def's TFns (`compile-back.chiral:250-254`),
   so a pass that needs a callee's body and every caller sits on the whole pool,
   which is where `E264` already sits.
8. **The grade and the value check.** `X4`, `enforcement/N23` and
   `enforcement/N43`, all rostered and unbuilt.

The row's phrase "no new pass" stands for the residual builder and fails for
everything around it: items 2, 3, 4 and 6 are new code.

**Verdict:** a real delta, items 1 to 7. Item 8 belongs to existing rows.

## 4. The shapes

### Shape A: call-site cloning with a keep rule
- **Form:** over the typed pool, collect each `i-call`'s bindable constants
  from the caller's environment; build one residual per distinct (callee,
  binding) with `fold` alone; keep it iff it holds fewer primitives or fewer
  cases than its callee; rewrite the sites of every kept pair. One level: a
  residual's call that binds new constants is not specialized again.
- **Costs:** the driver and the rule, sized in §6. Measured, 104 residuals and
  2,135 instructions of copy on the compiler, and the originals stay while any
  site still calls them.
- **Forbids:** clones that buy nothing, which is 238 of 342 on the compiler.
  It forbids unrolling, which leaves `rounds`'s `10` to `enforcement/N32`, as `FD-64` §7 reads it.

### Shape B: in-place constant propagation, no clone
- **Form:** a position where every call site in the pool passes one constant is
  bound inside the callee itself and dropped from every site. Sound here because
  every call is a direct `i-call` to a pool function (6,020 of 6,020) with
  defunctionalized closures dispatching through `$applyn` by `i-call`, the entry
  excluded.
- **Costs:** a whole-pool agreement fact, `OPT-CANDIDATES` `A57` over enabler
  `B1` (`docs/benchmarks/OPT-CANDIDATES-2026-09.md:80-81`, `:181`).
- **Forbids:** nothing, and it reaches 15 positions in the compiler and none in
  either kernel.

### Shape C: a declared static parameter
- **Form:** `FD-64`'s binding-time mark: the source declares which parameters
  are static, and the pass specializes those at every site.
- **Costs:** a language change. It is `E57`'s fragment, on the build-deferred
  ownership-and-trust track (`docs/elements/catalog.md:199`), and the author
  ruled the quantity-0 lift out (`records/author-calls.md:118`).
- **Forbids:** specializing what nobody marked, which is everything the probe
  found.

### Shape D: polyvariant specialization to a fixpoint
- **Form:** Shape A repeated on each residual's own calls until nothing new
  binds, which unrolls `rounds` ten times and peels `go` to its end.
- **Costs:** a termination guard, which GCC states as depth 8
  (`GCCPARAMSOPT:266`) and this tree states as totality (`enforcement/N32`,
  `docs/decisions/decision-graded-kernel.md:61-64`); evaluating a call early,
  which is `X12`'s D4.
- **Forbids:** nothing it should, until `N32` reads the classifier.

**A refinement every shape can take: the self-call redirect.** In a residual, a
call to its own callee that passes each bound position its own parameter
register unchanged is redirected to the residual with those arguments dropped.
It evaluates nothing early and cannot diverge, since the residual's binding
never changes. It reaches `go`'s `lim` and the two comparator positions.

## 5. The call

- **Chosen:** Shape A with the self-call redirect, `fold` alone, on the typed
  pool after `prune-fix` at both back entries and before `E264`'s pass. A is the
  shape that reaches what the probe found: 104 kept residuals on the compiler,
  16 on ChaCha and 3 on the neuron loop, where B reaches 15, 0 and 0, C reaches
  nothing until a language change, and D needs `N32`. The keep rule is the
  measurement's own lesson and needs no threshold.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Where do the bindings come from? | RESOLVED: the caller's constant environment, built as `fold-instr` builds it, kept only where it types against the callee's parameter | `optimize.chiral:96-107`; the probe, 840 sites |
| 2 | Does the row wait on an interprocedural constant fact? | RESOLVED: no. That fact serves Shape B, which is not taken | §4 Shape B; `OPT-CANDIDATES` enabler 1 stays condition 3's |
| 3 | Which residuals survive? | RESOLVED: those with fewer primitives or fewer cases than the callee | the probe: 238 of 342 fold nothing. LLVM's floor of 500 instructions (`LLVMFNSPEC:62`) aims at the same waste with a number this tree does not hold |
| 4 | A growth budget or clone cap | DEFERRED(`enforcement/N30`) | measured without one: at most 4 kept residuals per compiler callee, 2,135 instructions. The cost threshold is `N30`'s input, as `X12` §5 question 7 leaves it for the inliner |
| 5 | `dead` inside `specialize-raw` | RESOLVED: removed; the residual takes `fold` alone | `compile-back.chiral:229-237`; `dead`'s repair is E17's, and the probe shows a discarded or kept residual's entry constant costs one instruction when unused |
| 6 | Residual names | RESOLVED: a deterministic function of callee and binding, so two bindings never share a name and the fixpoint stays reproducible | `optimize.chiral:262`; the 105 `b1` pairs. The spelling is the SPEC's |
| 7 | Where it sits | RESOLVED: the typed pool after `prune-fix`, at `back-program-x` (`compile-back.chiral:427-440`) and `lower-defs` (`:278-281`), re-erasing the TFns it adds or rewrites | `opt-tfns` sees one def (`:250-254`); `E264`'s placement (`docs/arcs/parts/emitted-speed-X3.md:311-319`); `X12` §5 question 9 |
| 8 | Before or after `E264`? | RESOLVED: before, so `E264`'s fixpoint sees residuals as ordinary TFns | `FD-51` §6, specialise then inline, the composing direction; `E264` reads the whole pool. The same direction puts it before `X11`'s inliner, whose seam `X11` sets |
| 9 | The self-call redirect | RESOLVED: taken | it evaluates nothing early and its binding is fixed; GCC clones self-recursive functions under its own cap (`GCCPARAMSOPT:266`) |
| 10 | Unrolling, `rounds` at `10` | DEFERRED(`enforcement/N32`) | early evaluation of a call reads totality (`docs/arcs/enforcement-arc.md:586`); `FD-64` §7 |
| 11 | Graded alone without editing the pipeline | DEFERRED(`emitted-speed/X4`) | requirement 2 (`docs/arcs/emitted-speed-arc.md:261-262`) |
| 12 | The per-rewrite value check | DEFERRED(`enforcement/N23`, `enforcement/N43`) | each kept residual is one rewrite: the obligation is `residual(xs) = callee(xs with the binding)` for every input, a before-and-after pair as `records/author-calls.md:558` asks; a failure refuses the compile |
| 13 | Grade preservation under `uscale` | RESOLVED: preserved at every quantity, since the substituted term is closed | `qtt.chiral:24-29`, `:65-69`; §2 |
| 14 | Calls removed | RESOLVED: none, measured, as `FD-51` §6 finds everywhere. Requirement 7's second half, fewer `call`s in the five-step probe, is `X11`'s | the probe, 0 in all three subjects |

**Two findings for the arc, the session's to carry by `revisit`.**
Requirement 7's first half reads "`opt-tfns` naming something besides `fold`"
(`docs/arcs/emitted-speed-arc.md:306-308`), and the seam is the pool after
`prune-fix`, where `opt-tfns` is not; the observable wants to read "the
shipping path". And the roster cell's "a call site … and no new pass" is
measured wrong by §3 items 2 to 6.

No NEEDS-AUTHOR. Every disposition derives from the tree, the probe, a standing
ruling or a rostered row.

## 6. The mint packet

- **Elements:** one. The driver, the keep rule, the names, the redirect, the
  change to `specialize-raw` and the two call sites constrain one another, and
  none ships alone.
- **Band:** `UNASSIGNED`. The arc holds no block (`docs/arcs/emitted-speed-arc.md`
  header), so it mints the next free number tree-wide.
- **Catalog row:**
  `| E<next> | **Call-site specialization over the typed pool: a residual per distinct static binding, kept only where folding pays.** After prune-fix at both back entries and before E264's pass, every i-call's arguments that are a tt-i64 constant or a nullary constructor in the caller's constant environment, and that type against the callee's parameter, form a binding; each distinct (callee, binding) gets one residual from specialize-raw with fold alone and a name that is a function of both; a residual is kept iff it holds fewer primitives or fewer cases than its callee; a residual's self-call that passes each bound position its own parameter is redirected to the residual; every site of a kept pair names the residual with the bound arguments dropped, and every TFn added or rewritten is re-erased. Removes no call. One level; unrolling waits on N32 | law | GCC IPA-CP procedure cloning, LLVM function specialization, Truffle splitting (FD-51 §6) | compiler pass | specialize is written and reached by nothing; measured on HEAD 4a2256d6, 104 of 342 distinct bindings on the compiler fold away 286 primitives and 37 cases, and on ChaCha the (- 32 n) of all 320 rotates a block | emitted-speed |`
- **Ledger row:**
  `| E<next> | lowering | lowering/upper/optimize | design | emitted-speed |`
- **Size:** two files. `lib/lowering/upper/optimize.chiral`, about 160 lines:
  the binding walk (the probe's is 30), deduplication by key (15), the keep rule
  over a primitive and case count (25), names (10), the caller rewrite (40), the
  self-call redirect (25), and `dead` out of `specialize-raw` with a name
  parameter (5). `lib/lowering/compile-back.chiral`, about 15 lines at its two
  back entries with re-erasure. Basis: the probe root, 248 lines, which already
  holds the walk, the deduplication, the counts and the fold-alone residual.
  The pass fires on the compiler's own source, 104 residuals, so it owes a full
  BUILD RULE cycle and `X4`'s grade.
- **Related:** [[arcs/emitted-speed-arc]], [[records/findings]] FD-49, FD-51,
  FD-64, [[arcs/enforcement-arc]] `N23`, `N30`, `N32`, `N43`; `E264`;
  `docs/arcs/parts/emitted-speed-X12.md`.
