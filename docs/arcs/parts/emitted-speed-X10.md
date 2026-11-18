---
row: emitted-speed/X10
arc: emitted-speed
title: adopting `specialize`, by call-site constants, as a pool pass beside `X3`'s
kind: law
origin: connect
req: 2, 7
status: audited
updated: 2026-11-18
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
survives only when its fold applies on every execution), a self-call redirect
for a call that brings the binding back, a fixed point over the pairs kept residuals expose,
`fold` alone, sitting on the typed pool after `prune-fix` ahead of `E264`.
Every residual and rewritten caller is re-checked after the pass
(`records/author-calls.md:760`). Grading waits on `X4`, the value check on
`enforcement/N23` and `N43`, and unrolling on `enforcement/N32`. ⚑ This read
"a residual survives only if fold removed an operation or a case", with one
level of copies, which the DESIGN audit (§7) measured keeping 90 first-iteration
peels among the compiler's 104. Ruled 2026-11-18, `records/author-calls.md:765`
and `:766`, option (b): recursion closure (the redirect, built), a fixed point,
no benefit bar (`records/findings.md` FD-204). Re-measured by the DESIGN
re-audit (§8) on HEAD `65ae032f`: 17 residuals kept on the compiler at the
first round and none after it, 12 on ChaCha at the first round and 33 at the
second, 0 on the neuron loop. The ruling's 14 counted three residuals that
recurse through another member of their SCC, which the rule refuses, and the
redirect's register test missed five that the ruled closure keeps (§8).

## 1. The obligation

- **The row:** the written specializer reaches the shipping path, with a source
  of static-argument bindings, and what it does to the emitted code is measured
  and graded alone. Its outcome is one pass at one seam, or a recorded refusal.
- **Serves:** requirement 7 of [[arcs/emitted-speed-arc]], "A transformation
  this tree has already written, or one every surveyed compiler ships, reaches
  the shipping path, and what it did to the emitted code is read out of the
  emitted code" (`docs/arcs/emitted-speed-arc.md:304-306`), first half; and
  requirement 2, "Every transformation this arc adds is graded alone before it
  ships, and the compiler still reproduces itself" (`:261-262`).
- **Goal:** [[goals/emitted-speed]] condition 1 (`docs/goals/emitted-speed.md:52`),
  which requirement 7 measures toward and cannot grade.
- **Rulings it sits under.** `CI20`, recorded at `docs/arcs/emitted-speed-arc.md:574`, option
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
  function, one call site and one constant environment, all in two files, with
  one other specializer in a third (`specialize-singletons`, the table's last
  code row), so the table below is its whole census and no bank is built for it. Shard A of
  [[banks/erasure]] bears on it: `q=0` parameters are gone before tal
  (`X12`'s table, `docs/arcs/parts/emitted-speed-X12.md`), so `specialize`
  never sees one.

### The pass and its seam

| what exists | where | rung | reached by |
|---|---|---|---|
| `SVal`, the static-argument value: an `I64` or a nullary constructor | `lib/lowering/upper/optimize.chiral:33` | IMPLEMENTED | `specialize-raw` |
| `specialize-raw`: renumbers parameters so unbound come first (`mk-remap`), renames the body (`rmap-block`), prepends one `i-const` or nullary `i-con` per bound position (`mk-entry`), names the result `<name>#spec`, then runs `dead (fold …)` | `optimize.chiral:258-267`; `mk-entry` `:248-254`; `#spec` and `dead` at `:266` | built, unadopted | nothing |
| `specialize`, the entry point, which is `specialize-raw` | `optimize.chiral:274-275` | built, unadopted | nothing. The row cites `:270-271`, where the entry point stood at `560c12d1` |
| `rmap-instr` renames registers and leaves the callee name of an `i-call` as it was | `optimize.chiral:213` | IMPLEMENTED | `specialize-raw` |
| `fold`'s constant environment: an `i-const` at `tt-i64` and a nullary `i-con` enter it, a call kills its destinations | `optimize.chiral:99-111` | IMPLEMENTED, shipping | `opt-tfns` |
| `fold-prim` refuses division and remainder by zero, so folding is total on what it folds | `optimize.chiral:61-67` | IMPLEMENTED | `fold` |
| `dead`, excluded from the shipping path as a miscompile: wired whole the compiler runs `293 passed, 98 failed`, `dead` alone `33 passed, 9 failed` | header at `lib/lowering/compile-back.chiral:229-237` | IMPLEMENTED, unwired | `optimize`, `specialize-raw` |
| `opt-tfns`, `fold` per def over that def's own TFns | `compile-back.chiral:250-254`, called at `:275` and `:400` | IMPLEMENTED | `lower-pool`, `probe-arms`. The row and requirement 7 cite `:251-254` since `560c12d1` |
| the whole typed pool, which exists only after `lower-pool`, then `filter-erasable` pairs each TFn with its NFn, then `prune-fix` | `lower-pool` `:260-275`, `filter-erasable` `:188-197`, `back-program-x` `:432-450` (the shipping entry), `lower-defs` `:278-281` | IMPLEMENTED | `ca-round` |
| `E264`'s pool pass, minted: a fixpoint over the typed pool after `prune-fix` at both back entries, re-erasing what it rewrote | `docs/elements/catalog.md:695`; placement at `docs/arcs/parts/emitted-speed-X3.md:311-319`; `docs/elements/specs/E264-product-unboxing-across-direct-calls-SPEC.md`, `status: audited` | specced | nothing yet |
| `specialize-singletons`, a different specializer: a record-of-functions type built exactly once and threaded as a parameter is monomorphized to its one value, on kernel terms before the peel. It binds no `I64` or nullary constant and reads no call site | `lib/lowering/upper/specialize-singleton.chiral:1-14`, `:187`; called at `lib/lowering/compile-front.chiral:518` | IMPLEMENTED, shipping | `front-load`. The in-place form of Shape B, for one value of a function-record type. ⚑ 2026-11-18: `E316` (`lowering-and-emit/LE50`, specced) ends the pass in the loader's kernel check over every global it returns, `front-load` refusing on failure (`docs/elements/catalog.md:747`), the first pass to carry `:760`'s re-check; it runs above the peel, so X10's re-check is the TAL's (§2, grade preservation) |
| the status line | `docs/definitions/status-ledger.md:234`, "built and unadopted", and "meaning-preserving", which `specialize-raw` is not while it runs `dead` | recorded | |

### The grade and the check

| what exists | where | rung |
|---|---|---|
| `uscale`, `q · Γ` | `lib/typing/qtt.chiral:65-69` | IMPLEMENTED |
| `qmul q q0 = q0` for every `q`: `q0` annihilates on the left, `q1` is the unit, and `qw` times `q0` is `q0` | `qtt.chiral:24-29` | IMPLEMENTED |
| the application rule scales the argument's usage by the callee's quantity | `lib/typing/kernel.chiral:1127` | IMPLEMENTED |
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
| pairs on callees of 10 instructions or fewer | 191 | 6 | 0 |
| pairs where fold removes a primitive or a case: **kept** | 104 | 16 | 3 |
| kept residuals' primitives, before and after | 518 to 232 | 157 to 106 | 26 to 15 |
| kept residuals' cases, before and after | 247 to 210 | 17 to 16 | 9 to 7 |
| instructions the kept residuals add as copies | 2,135 (5.5% of the pool) | 363 | 73 |
| pairs folding nothing: **discarded** | 238, 2,794 instructions | 1 | 0 |
| most kept residuals for one callee | 4 (`mf-msg`) | 8 (`cc-u32`) | 2 (`s2i-fold`) |
| kept residuals of a recursive callee whose own recursive call stays, to the original: **one-iteration peels** | 90 | 4 | 3 |
| kept residuals of a non-recursive callee | 14 | 12 | 0 |
| kept residuals the self-call redirect fires on | 0 | 0 | 0 |
| positions where every site passes one constant (no clone needed) | 15 | 0 | 0 |
| positions passed unchanged at every self-call | 634 | 8 | 4 |
| of those, constant at every outside site | 2 | 0 | 1 |
| calls removed | 0 | 0 | 0 |

What the kept residuals are, read from the probe's lines:

- **compiler.** Message selectors called with a constant error constructor
  collapse to their one arm: `mf-msg` 65 instructions to 3 at four sites, `k-msg`
  39 to 3 at two. List walkers restarted with `nil` or `none` drop their base
  test (`spine-args` 37 to 17, `infer-trow` 41 to 18, `rw-args` 23 to 10), and
  each still calls the original from its recursive arm, so the base test goes
  for the first iteration only. Those are three of the 90 peels; the 14
  residuals of non-recursive callees, the message selectors among them, are the
  ones whose fold applies on every call. ⚑ The probe read a callee as recursive
  only when it calls itself. Three of the 14, `parse-arrow` twice and
  `read-form*`, recurse through another member of their SCC, so §5 question 3's
  rule refuses them and keeps 11 at this commit (§8).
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
  `rounds` with `n = 9`. The other three kept residuals are peels outside the
  block: `cx-blocks` from `chacha-xor`, and two of `s2i-fold` from the
  prelude's `str->i64`, which every subject's closure carries.
- **read.** `go` called from `compile-main` binds `i`, `left`, `lim` and `acc`,
  27 instructions to 23 and 3 cases to 1: again one iteration peeled, once in
  10,000,000. Its recursive call names the unspecialized `go`. The other two
  kept residuals are the prelude's `s2i-fold` peels, so nothing kept touches the
  loop's iterations. The textbook static argument is `go`'s parameter 3, `lim`:
  passed unchanged at the self-call and `100000` from outside. The redirect
  (§4) does not reach it: the residual also binds `i`, `left` and `acc`, which
  the self-call changes, and bound alone `lim` folds nothing, since `wrap`
  compares it with a register (re-measured at the DESIGN audit, §7). The
  compiler's two such positions are `m-lookup` and `m-insert`'s comparator,
  passed as the nullary defunctionalized closure `$clo.$k0_6`; their residuals
  fold nothing (0 primitives, 2 cases before and after) and the keep rule
  discards them.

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
once a call; the caller's own constant stays, since `dead` does not run, so
an immediate is materialized twice and no call, effect or allocation is. A
residual's executions are the callee's executions under the binding, one for
one. That keeps the pass outside the class of duplicating, dropping or
precomputing an execution, which `enforcement/N32` holds
(`docs/arcs/enforcement-arc.md:586`). ⚑ This cited "`X12`'s D4"; `X12`'s
redesign of 2026-11-17 renumbered its delta, and its D4 is now grades in the
TAL and the re-check.

⚑ **2026-11-18, the re-check after the pass.** The author's direction at
`records/author-calls.md:760` has every optimisation pass keep the program
checkable at its grades and quantities, re-checked after the pass, and `:765`
applies it to every residual. Two halves exist on paper. Types: `ck-fn`
(`lib/lowering/tal/check.chiral:346`), `T0` as built, off the shipping path
until `enforcement/N8` gives it a call site. Grades: `X12` (§4c Shape R, §5
table 2, where `X10` rests on "the re-check alone") requests a graded re-check
of every TFn a pass rewrote as its R1. ⚑ This read "which no roster row carries
(`X12` §7 FLAG 2)". R1 is `enforcement/N84` (`docs/arcs/enforcement-arc.md:1691`,
in the table of 2026-11-18, second), another lane's row, open and unminted,
whose checker re-derives grades over every TFn a pass rewrote on every compile.
Which quantity it re-derives is `records/author-calls.md:780`, open. X10 reads
no grade, so neither answer changes what it builds; both change what checks it.
Until `N84` is built, X10's grades are held as `fold`'s are, by nothing, and its
own gate re-checks types over every residual and rewritten caller.

### Prior art

`records/findings.md` `FD-51` §6 (`:1218-1227`) is the survey this run leans on.
GCC's IPA-CP creates "specialized versions of functions" when parameters are
constant only in some contexts (`GCCIPACP:31`), crediting "A Methodology for
Procedure Cloning" (`GCCIPACP:50`), with its own growth budget of 10% of the unit
against the inliner's 40% (`GCCPARAMSOPT:290`, `:249`) and a recursive-cloning
depth cap of 8 (`GCCPARAMSOPT:266`), which bounds clones made through a
recursion whose argument changes. The self-call redirect is GCC's own step: a
self-recursive argument is a pass-through "to itself" when it is the same
formal, unchanged (`GCCIPACP:5274-5287`, `self_recursive_pass_through_p`), and
a new clone's self-recursive edges are redirected to the clone
(`GCCIPACP:5213-5220`). LLVM's specialiser refuses functions under 500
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

**Research owed, and it blocks nothing.** GHC's static argument transformation and
call-pattern specialisation (`SpecConstr`) are the closest published forms of
the self-call redirect and are unpinned. A query of `records/findings.md` for
`SpecConstr`, `static argument` and `call-pattern` returns nothing. §5's
redirect rests on GCC's pass-through test, which is pinned. ⚑ Paid since:
FD-174 pins SAT and SpecConstr, and FD-204 (`records/findings.md`, the
2026-11-18 row) pins the full rule at release tags. GCC IPA-CP
(`gcc-15.2.0`), LLVM FunctionSpecialization (`llvmorg-22.1.0`) and GHC
SpecConstr each redirect a copy's self-call that brings the constant back,
iterate over the call patterns copies expose under a bound (GHC 3 rounds,
LLVM 10, GCC depth 8), and keep a copy past a benefit test whose bar is a
constant no source derives (GCC's 500 at 15.2, 1100 on master). None
re-checks a copy's meaning against its original. ⚑ 2026-11-18, the DESIGN
re-audit (§8): in GCC a self-call brings the value in two ways. A
pass-through at the same formal is one (`GCCIPACP:5274-5287`). A constant
argument is a value source with no source value
(`GCCIPACP15:2343-2348`), and such an edge brings the value
(`GCCIPACP15:4294`), so a self-call passing a literal equal to the clone's
value is among the clone's callers (`GCCIPACP15:5209`) and is redirected to
it (`GCCIPACP15:5260`). Across an SCC, `perhaps_add_new_callers`
"can therefore redirect the final edge in a SCC" (`GCCIPACP15:5795`).

## 3. The delta

Subtract §2 from the obligation.

1. **A binding source.** The row reads it as blocked on "an interprocedural
   constant fact". That holds only for the in-place shape, which reaches 15
   positions in the compiler and none in either kernel. Call-site bindings come
   from the caller's own constant environment, which `fold` already computes
   (`optimize.chiral:99-111`). The collection walk is absent.
2. **A driver.** Absent: collecting each call site's bindings over the pool,
   deduplicating by (callee, binding), building and keeping or discarding each
   residual, rewriting each caller's `i-call` to name the residual with the
   bound arguments dropped, and re-erasing what changed.
3. **A keep rule.** Absent, and the probe shows it is what the pass mostly does:
   238 of 342 compiler residuals fold nothing, and 90 of the 104 that fold
   something fold a recursive callee's first iteration only.
3a. **A fixed point.** Absent: the pairs a kept residual's own folded calls
   expose are built and judged like the pool's (§5 question 15).
4. **Residual names.** `<name>#spec` (`optimize.chiral:266`) gives every
   residual of one callee the same name, and the compiler would produce 105
   `b1#spec` before any filter.
5. **`dead` out of `specialize-raw`.** It runs `dead (fold …)` (`:266`), and
   `dead` is the excluded miscompile (`compile-back.chiral:229-237`).
6. **A self-call redirect.** Without it a residual of a recursive function peels
   one iteration and returns to the original: `go` and `rounds` above.
7. **A seam.** `opt-tfns` sees one def's TFns (`compile-back.chiral:250-254`),
   so a pass that needs a callee's body and every caller sits on the whole pool,
   which is where `E264` already sits.
8. **The grade and the value check.** `X4`, `enforcement/N23` and
   `enforcement/N43`, all rostered and unbuilt. The re-check after the pass
   (`:760`): `enforcement/N8` for `ck-fn`'s shipping call site, and the graded
   re-check `X12` requests as R1, `enforcement/N84`, another lane's open row
   (§2, grade preservation).

The row's phrase "no new pass" stands for the residual builder and fails for
everything around it: items 2, 3, 3a, 4 and 6 are new code.

**Verdict:** a real delta, items 1 to 7. Item 8 belongs to existing rows.

## 4. The shapes

### Shape A: call-site cloning with a keep rule
- **Form:** over the typed pool, collect each `i-call`'s bindable constants
  from the caller's environment; build one residual per distinct (callee,
  binding) with `fold` alone; keep it iff its fold applies on every execution
  (§5 question 3); rewrite the sites of every kept pair; repeat over the kept
  residuals' own calls to a fixed point (§5 question 15).
- **Costs:** the driver and the rule, sized in §6. Measured on HEAD
  `65ae032f` (§8): 17 residuals kept on the compiler, 12 on ChaCha and 0 on
  the neuron loop at the first round; the second round adds 0, 33 and 0, and
  no third round seeds anything. The originals stay while any site still
  calls them.
- **Forbids:** clones that buy nothing, which is 238 of 342 on the compiler,
  and first-iteration peels, 90 more. It forbids unrolling, which leaves
  `rounds`'s `10` to `enforcement/N32`, as `FD-64` §7 reads it.
- ⚑ The form read "keep it iff it holds fewer primitives or fewer cases than
  its callee" and "One level: a residual's call that binds new constants is
  not specialized again", and the costs 104 residuals and 2,135 instructions,
  until `records/author-calls.md:765` and `:766` were ruled (b) on 2026-11-18.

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
  the class `enforcement/N32` holds with the effect row beside the verdict
  (`docs/arcs/enforcement-arc.md:586`). ⚑ This cited `X12`'s D4, renumbered by
  its 2026-11-17 redesign.
- **Forbids:** nothing it should, until `N32` reads the classifier.
- ⚑ 2026-11-18: the fixed point ruled at `:765` is narrower than this shape.
  A residual's call into its own callee's recursion seeds nothing (§5 question
  15), so no chain through a changing argument is built and nothing unrolls.

**A refinement every shape can take: the self-call redirect.** In a residual, a
call to its own callee that brings the binding back, passing at each bound
position its own parameter register or a register `fold`'s constant
environment holds at the bound value, is redirected to the residual with those
arguments dropped. It evaluates nothing early and cannot diverge, since the
residual's binding never changes. ⚑ The test read "its own parameter register
unchanged" alone until the DESIGN re-audit (§8); GCC redirects a self-call
passing a literal equal to the value as well (§2, prior art). The figures
from here to the end of the paragraph are the register test's, at
`4a2256d6`. Measured, it fires on no kept residual in any subject. Under
Shape A's binding it applies to 10 compiler residuals, all discarded since they
fold nothing; `go`'s residual binds positions the self-call changes, so it does
not apply. Restricting a recursive callee's binding to its invariant positions
gives 13 compiler residuals and 1 neuron-loop residual (`go` with `lim` alone),
and none folds a primitive or a case (§7). Built under `:766` (b): with it, a
recursive callee's residual is kept when its fold applies, and without it no
such residual is ever kept, since every execution past the first would be the
original's. With the value half of the test it keeps five residuals of
recursive callees on HEAD's compiler (§8): list walkers whose recursive arm
passes a fresh `nil` or `none` at the bound position, `spine-args` among them.

## 5. The call

- **Chosen:** Shape A with the self-call redirect and the fixed point, `fold`
  alone, on the typed pool after `prune-fix` at both back entries and before
  `E264`'s pass. A is the shape that reaches what the probe found: 17 kept
  residuals on the compiler, 12 on ChaCha and 0 on the neuron loop at the
  first round on HEAD `65ae032f` (§8), where B reaches 15, 0 and 0 at
  `4a2256d6`, C reaches nothing until a language change, and D needs `N32`.
  The keep rule is structural and carries no number (`:765`). ⚑ This read
  104, 16 and 3, the counts of the keep rule before `:765` was ruled, then 14,
  12 and 0, which §8 corrects.

| # | Question | Disposition | Rationale / owner |
|---|----------|-------------|-------------------|
| 1 | Where do the bindings come from? | RESOLVED: the caller's constant environment, built as `fold-instr` builds it, kept only where it types against the callee's parameter | `optimize.chiral:99-111`; the probe, 840 sites at `4a2256d6`, 879 on HEAD `65ae032f` (§8) |
| 2 | Does the row wait on an interprocedural constant fact? | RESOLVED: no. That fact serves Shape B, which is not taken | §4 Shape B; `OPT-CANDIDATES` enabler 1 stays condition 3's |
| 3 | Which residuals survive? | RESOLVED by `records/author-calls.md:765`, option (b): a residual whose fold applies on every execution. It holds fewer primitives or fewer cases than its callee, and every call it makes into its callee's call-graph SCC is a redirected self-call (question 9), so no execution returns to the original. A residual of a non-recursive callee, or one whose recursion folded away, passes on the first clause alone. A first-iteration peel fails. ⚑ This read "those with fewer primitives or fewer cases than the callee", which the DESIGN audit (§7, F1) measured keeping 90 peels among the compiler's 104 | measured at the first round on HEAD `65ae032f` (§8): 17, 12 and 0 kept. On the compiler 12 are of callees outside any recursion and 5 of recursive callees the redirect closes; ChaCha's 12 are `cc-u32` and `rotl32`. ⚑ This read "14, 12 and 0 kept, the 14 and 12 all of non-recursive callees, the same as GCC IPA-CP's full rule (FD-204 bearing (b))"; the 14 held three residuals recursing through their SCC, and GCC's closure keeps the five as well (§2, prior art). 238 of 342 fold nothing at `4a2256d6`, 256 of 366 on HEAD; LLVM's floor of 500 instructions (`LLVMFNSPEC:62`) aims at that waste with a number this tree does not hold |
| 4 | A growth budget or clone cap | RESOLVED by `:765`: none. A benefit bar would need code size in the cost type and a number from the author, and every precedent's bar is a constant no source derives (FD-204 §3, NOT FOUND). The fixed point's bound is structural (question 15). ⚑ This read DEFERRED(`enforcement/N30`), citing `X12` §5 question 7, which `X12`'s redesign renumbered | measured on HEAD (§8): 17 kept residuals on the compiler at the first round and none after it, 45 on ChaCha over two rounds, at most 4 per callee on the compiler (`mf-msg`) and 32 on ChaCha (`cc-at`, one per byte offset) |
| 5 | `dead` inside `specialize-raw` | RESOLVED: removed; the residual takes `fold` alone | `compile-back.chiral:229-237`; `dead`'s repair is E17's, and the probe shows a discarded or kept residual's entry constant costs one instruction when unused |
| 6 | Residual names | RESOLVED: a deterministic function of callee and binding, so two bindings never share a name and the fixpoint stays reproducible | `optimize.chiral:266`; the 105 `b1` pairs. ⚑ 2026-11-18: `E310` (specced, its SPEC `status: audited`) owns the constructor every invented lowering label takes, specialized copies named among its kinds (`docs/elements/catalog.md:741`), and `E316` names its workers by it; the residual's name is `E310`'s kind, and the spelling of its fields is the SPEC's |
| 7 | Where it sits | RESOLVED: the typed pool after `prune-fix`, at `back-program-x` (`compile-back.chiral:432-450`, its `prune-fix` at `:443`) and `lower-defs` (`:278-281`), re-erasing the TFns it adds or rewrites | `opt-tfns` sees one def (`:250-254`); `E264`'s placement (`docs/arcs/parts/emitted-speed-X3.md:311-319`); `X12` §5 question 5, the typed SSA pool as the IR every listed pass rewrites and the re-check reads. ⚑ This cited `X12` §5 question 9, renumbered by its redesign |
| 8 | Before or after `E264`? | RESOLVED: before, so `E264`'s fixpoint sees residuals as ordinary TFns | `FD-51` §6, specialise then inline, the composing direction; `E264` reads the whole pool. The same direction puts it before `X22`'s contification and `X15`'s budgeted inliner, neither yet sited. ⚑ This read "before `X11`'s inliner, whose seam `X11` sets"; `X11` (`E306`) is superseded by `X22` (`records/author-calls.md:781`) |
| 9 | The self-call redirect | RESOLVED by `records/author-calls.md:766`, option (b): built, as the recursion closure of the full rule. A residual's call to its own callee that brings the binding back, passing at every bound position its own parameter register or a register `fold`'s constant environment holds at the bound value, names the residual with those arguments dropped; any other call into the callee's SCC names the original. ⚑ The DESIGN audit FLAGged it (§7, F2): under the register test alone it fires on no kept residual measured, and reaches 10 compiler residuals, all discarded for folding nothing. The re-audit (§8) adds the value half, which FD-204 (a)'s closure, "a self-call bringing the constant back", holds: on HEAD it keeps 5 residuals the register test discards. Named limit: a call to another member of the callee's SCC names the original, where GCC can redirect the final edge in an SCC (`GCCIPACP15:5795`); measured, that closure keeps nothing more on any subject (§8) | it evaluates nothing early and its binding is fixed, so `residual(ys) = callee(ys with the binding)` covers the redirected call by fixpoint induction whichever register carries the value (§7); GCC redirects a clone's self-recursive edges when the argument passes through unchanged (`GCCIPACP:5274-5287`, `:5213-5220`) or is a constant equal to the value (`GCCIPACP15:2343-2348`, `:4294`, `:5209`, `:5260`), and LLVM and GHC build the same step with their passes (FD-204 §1) |
| 10 | Unrolling, `rounds` at `10` | DEFERRED(`enforcement/N32`) | early evaluation of a call reads totality (`docs/arcs/enforcement-arc.md:586`); `FD-64` §7 |
| 11 | Graded alone without editing the pipeline | DEFERRED(`emitted-speed/X4`) | requirement 2 (`docs/arcs/emitted-speed-arc.md:261-262`) |
| 12 | The per-rewrite value check | DEFERRED(`enforcement/N23`, `enforcement/N43`) | each kept residual is one rewrite: the obligation is `residual(xs) = callee(xs with the binding)` for every input, a before-and-after pair as `records/author-calls.md:558` asks; a failure refuses the compile |
| 13 | Grade preservation under `uscale` | RESOLVED: preserved at every quantity, since the substituted term is closed | `qtt.chiral:24-29`, `:65-69`; §2 |
| 14 | Calls removed | RESOLVED: none, measured, as `FD-51` §6 finds everywhere. Requirement 7's second half, fewer `call`s in the five-step probe, is `X22`'s, which carries `X11`'s gate row K2 for it (`records/author-calls.md:781`; `records/emitted-speed-arc.md` ES-14). ⚑ This named `X11` | the probe, 0 in all three subjects |
| 15 | The fixed point | RESOLVED by `:765`, option (b). Round 0 seeds pairs from the pool's call sites. Each later round walks the residuals the last round kept, under the constant environment `fold` leaves, and seeds a pair from each call that binds a constant and leaves the residual's callee's call-graph SCC; a pair already built is named and never rebuilt. A call inside the SCC seeds nothing (question 9). The pass stops when a round seeds no new pair. A seeded callee lies strictly below its seeder's callee in the SCC condensation, so the rounds number at most its height, and no count bounds it | FD-204 §2: GHC iterates to no new pattern (`SPCPAPER:737-738`) and argues termination structurally (`SPCPAPER:746-747`) beside counts of 3, 10 and 8; GHC's inliner bounds itself by SCC decomposition and a loop breaker per cycle (FD-51 §3 (b), `GHCOCCANAL:446`). No pinned specialiser restricts seeding to SCC-leaving calls; that form follows from the ruled closure. A call inside the SCC either brings the binding back, which question 9 redirects, or carries a changed constant, which is unrolling and `N32`'s (question 10), or carries none. Counted by the re-audit (§8): rounds past the first add 0 on the compiler, 33 on ChaCha (`cc-at` at its 32 byte offsets from `cc-u32`'s residuals, and `and` at `true`) and 0 on the neuron loop, and a third round seeds nothing; the condensation's height is 23 on the compiler and 8 on ChaCha. The pair count is finite and has no linear bound: a round can seed a pair per call site of each residual the last round kept |
| 16 | The re-check after the pass | RESOLVED for what X10 hands it: every residual and every rewritten caller re-checked once the pass ends, a failure refusing the compile (`records/author-calls.md:760`, `:765`, `:558`). Types by `ck-fn`. DEFERRED(`enforcement/N8`) for the shipping call site. The grade half is `X12`'s R1, carried by `enforcement/N84` (`docs/arcs/enforcement-arc.md:1691`), another lane's open row, whose checker covers every TFn a pass rewrote; X10 takes no deferral on it, and its quantity is `:780`, open. ⚑ This read "the grade half has no row (`X12` §7 FLAG 2)" | §2, grade preservation; `X12` §5 table 2. FD-204 §5: GHC lints a copy's types behind a flag, GCC and LLVM check structure, and none re-checks meaning, which `N23` holds here |

**Two findings for the arc, carried at `560c12d1`.** Requirement 7's first
half now reads "the shipping path running something besides `fold`"
(`docs/arcs/emitted-speed-arc.md:307-308`), which the seam after `prune-fix`
meets. The roster cell now names "a new driver, about 175 lines over two
files" (`:336`). ⚑ Both of the cell's older blocks are carried too: it reads
that the interprocedural constant fact "is no block", the bindings coming from
the caller's folded constants (question 2), and that `specialize` is
meaning-preserving "only once its `specialize-raw` stops running `dead`" (§3
item 5).

No NEEDS-AUTHOR was raised by the design run. Every disposition derives from
the tree, the probe, a standing ruling or a rostered row. The DESIGN audit
raised two FLAGs on questions 3 and 9 (§7), ruled (b) on 2026-11-18 at
`records/author-calls.md:765` and `:766`; questions 15 and 16 carry the
ruling's fixed point and `:760`'s re-check.

## 6. The mint packet

- **Elements:** one. The driver, the keep rule, the fixed point, the names,
  the redirect, the change to `specialize-raw` and the two call sites
  constrain one another, and none ships alone.
- **Band:** `UNASSIGNED`. The arc holds no block (`docs/arcs/emitted-speed-arc.md`
  header), so it mints the next free number tree-wide.
- **Catalog row:**
  `| E<NN> | **Call-site specialization over the typed pool: a residual per distinct static binding, kept only where its fold applies on every execution.** After prune-fix at both back entries and before E264's pass, every i-call's arguments that are a tt-i64 constant or a nullary constructor in the caller's constant environment, and that type against the callee's parameter, form a binding; each distinct (callee, binding) gets one residual from specialize-raw with fold alone and a name from E310's label constructor that is a function of both; a residual's self-call that passes at each bound position its own parameter or a register fold holds at the bound value is redirected to the residual, and any other call into the callee's SCC names the original; a residual is kept iff it holds fewer primitives or fewer cases than its callee and no call it makes reaches the original's recursion; every site of a kept pair names the residual with the bound arguments dropped; the kept residuals' own calls that bind a constant and leave the callee's SCC seed the next round, until a round seeds no new pair; every TFn added or rewritten is re-erased and re-checked after the pass. No benefit bar. Removes no call. Unrolling waits on N32 | law | GCC IPA-CP, LLVM FunctionSpecialization and GHC SpecConstr, each with recursion closure and a fixed point (FD-204); Truffle splitting (FD-51 §6) | published-pattern | requirement 7's first half: specialize is written and reached by nothing; records/author-calls.md:765 and :766 ruled (b), the full rule without a number; measured on HEAD 65ae032f, 17 of 366 distinct bindings on the compiler kept at the first round and none after it, 12 on ChaCha at the first round including the (- 32 n) of all 320 rotates a block and 33 at the second, 0 on the neuron loop | SH |`
- **Ledger row:**
  `| E<NN> | lowering | design | Call-site specialization over the typed pool: a binding walk over each caller's constant environment, one fold-only residual per distinct (callee, binding) under E310's label for a specialized copy, the every-execution keep rule, the self-call redirect, the fixed point over SCC-leaving calls, dead out of specialize-raw, every site of a kept pair rewritten, at both back entries after prune-fix and before E264's pass, with re-erasure. Check: the probe's counts re-taken on the built pass, 17, 12 and 0 at the first round and 0, 33 and 0 at the second on 65ae032f, re-pinned on the build's HEAD; the per-rewrite value check of enforcement/N23 on every kept residual, residual(xs) = callee(xs with the binding), a failure refusing the compile (records/author-calls.md:558); ck-fn over every residual and rewritten caller after the pass (records/author-calls.md:760), from prog/optimizer-census.prog, re-pinned; X4's switch grading the pass alone; every suite subject's output unchanged with the pass off and on; mutants for a residual whose entry constant differs from its sites' binding and a redirect taken on a position the self-call changes, each convicted by the value check, a keep rule admitting a first-iteration peel and a redirect test reading the register alone, each convicted by the count; BUILD RULE to C2 == C3, since the pass changes the compiler's own emission (docs/definitions/working-discipline.md:36-41) | SH |`
- **Size:** two files. `lib/lowering/upper/optimize.chiral`, about 190 lines:
  the binding walk (the probe's is 30), deduplication by key (15), the keep rule
  over a primitive and case count and the SCC test (35), the call-graph SCCs
  (20), the rounds of the fixed point (10), names (10), the caller rewrite
  (40), the self-call redirect (25), and `dead` out of `specialize-raw` with a
  name parameter (5). `lib/lowering/compile-back.chiral`, about 15 lines at its
  two back entries with re-erasure. Basis: the probe root, 248 lines, which
  already holds the walk, the deduplication, the counts and the fold-alone
  residual; the SCC and round lines are estimates with no probe behind them,
  the SCCs on the form of the Tarjan scan `lib/surface/data.chiral` runs over
  data declarations (`:187`, `:395-400`).
  The pass fires on the compiler's own source, 17 residuals at the first
  round on HEAD `65ae032f` (§8), so it owes a full BUILD RULE cycle and `X4`'s
  grade. The redirect's value half reads the environment the binding walk
  already builds, so it adds no line to the estimate. ⚑ This read about 160
  lines and 104 residuals, before `:765` and `:766`, then 14 residuals.
- **Related:** [[arcs/emitted-speed-arc]], [[records/findings]] FD-49, FD-51,
  FD-64, FD-174, FD-204, [[arcs/enforcement-arc]] `N8`, `N23`, `N32`, `N43`,
  `N84`;
  `E264`, `E310`, `E316`; `docs/arcs/parts/emitted-speed-X12.md`;
  `records/author-calls.md:760`, `:765`, `:766`, `:780`, `:781`.

## 7. Design audit, 2026-11-07

`pipeline-audit` at DESIGN level, at `fcf1c9ae`. **Verdict: BLOCKED.** Nothing
was minted. The status is `blocked` until F1 and F2 are answered, by the
author or by `reconcile` on principle. Between `4a2256d6`, where §2 was
measured, and `fcf1c9ae`, no file under `lib/` or `bin/` moved, so §2's code
citations stand.

**Probes re-run** on `bin/chirality-bin` from `git show HEAD`, sha256 prefix
`17a6769dc042e467f5fc6345`, under a `git archive` copy in
`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/x10a/`,
one compile at a time. The compiler blob rebuilt to 992,961 B, sha256 prefix
`506ad79fd88af6f272a42d62`, and the ChaCha and `read` blobs are byte-identical
to the design run's. `x10-census.chiral` reproduces every summary line of §2.
Re-tallied from its per-binding lines, two cells were wrong and are fixed:
ChaCha has 6 pairs on callees of 10 instructions or fewer (`chacha-block` at
10, `rounds`, four of `rotl32`), and `read`'s most kept residuals for one
callee is 2, `s2i-fold`. Two extensions of the same root, `x10-peel.chiral`
and `x10-inv.chiral`, count the calls a residual still makes to its original,
print every self-call position's verdict, and build each recursive callee's
residual on its invariant positions alone:

| figure | compiler | chacha | read |
|---|---|---|---|
| kept residuals of non-recursive callees | 14 | 12 | 0 |
| kept residuals still calling the original from a recursive arm: one-iteration peels | 90 | 4 | 3 |
| kept residuals whose recursion folded away | 0 | 0 | 0 |
| residuals the redirect applies to, under Shape A's binding | 10, all discarded | 0 | 0 |
| recursive callees bound on invariant positions alone, and of those folding anything | 13, 0 | 0, 0 | 1 (`go`, `lim`), 0 |

**What holds.**
- Every §2 code citation opened at `fcf1c9ae` says what §2 says: `SVal`
  `optimize.chiral:33`, `specialize-raw` `:254-263` with `#spec` and
  `dead (fold …)` at `:262`, `specialize` `:270-271`, `rmap-instr` keeping the
  callee name `:209`, `fold-instr` `:96-107`, `fold-prim` `:61-67`, the `dead`
  header `compile-back.chiral:229-237`, `opt-tfns` `:250-254` with calls at
  `:275` and `:394`, `filter-erasable` `:188-199`, `lower-pool` `:260-275`,
  `lower-defs` `:278-281`, `back-program-x` `:427-440`, `ssa.chiral:43`,
  `kernel.chiral:1084`, `mach.chiral:27`, `chacha.chiral:28-29`, the goal at
  `docs/goals/emitted-speed.md:52`, `E264` at `catalog.md:695`, `E57` at
  `:199`, `N32` and `N43` at `enforcement-arc.md:586` and `:597`. The pins
  `GCCIPACP:31`, `:50`, `GCCPARAMSOPT:266`, `:290`, `LLVMFNSPEC:40`, `:62`,
  `:81` and `GRAALSPLIT:27` say what §2 quotes; `FD-51` §6 is `:1218-1227`.
- **The uscale argument holds.** `qmul q q0` is `q0` at all three quantities
  (`qtt.chiral:27`, `:28`, `:29`), so `uscale q` of a zero vector is zero
  (`:65-69`), and the application rule charges `uscale q au` (`kernel.chiral:1084`).
  A closed constant charges the caller nothing, and the callee's binder keeps
  its uses. The statement is about the source reading, as §2 says. One sentence
  read wider than the code: the caller's constant stays, since `dead` does not
  run, so an immediate is materialized twice; fixed. No call, effect or
  allocation is duplicated, and the pass stays outside `X12`'s D4.
- **The redirect is sound when the bound value changes across iterations,
  because it then does not fire.** Its test is syntactic, a bound position
  passed its own parameter register, and a tal function is SSA
  (`ssa.chiral:1`, `:25`), so that register holds the entry value on every
  path: in a residual it is the entry constant. A self-call passing `(- n 1)`,
  another parameter, or a register equal to the constant by value fails the test
  and keeps calling the original. The equation `residual(ys) = callee(ys with
  the binding)` then covers the redirected call by fixpoint induction. A
  residual binding several positions redirects only when every bound position
  passes through, which is GCC's per-formal `self_recursive_pass_through_p`
  (`GCCIPACP:5274-5287`) applied to each.
- **Placement agrees with `X3` and `X12`.** `X3` puts `E264` on the pool after
  `prune-fix` at both back entries, re-erasing what it rewrote
  (`docs/arcs/parts/emitted-speed-X3.md:311-319`); X10 sits at the same seam,
  ahead of it. In `back-program-x` that is between the `prune-fix` at
  `compile-back.chiral:433` and the `br-ok` at `:435`; the second `prune-fix`
  at `:439` feeds only the dispatch diagnostics. Built after the prune, a
  residual calls only survivors, since its calls are its callee's. `X12`
  defers the inliner's seam to `X11` (`emitted-speed-X12.md`, §5 question 9)
  and finds that a pass needing callee bodies sits after the pool is built,
  which this is. X10 runs below the peel, where `ck-fn` and the value check are
  the axes and no quantity is read, as `X12`'s §5 question 9 leaves it.
  Residue for the SPEC: no step drops an original whose every site was
  rewritten, and §6 sizes none.
- **No phantom.** No driver, keep rule, name scheme or redirect exists in
  `lib/`, and nothing outside `optimize.chiral` calls `specialize`. The tree's
  one shipping specializer, `specialize-singletons`
  (`lib/lowering/upper/specialize-singleton.chiral:187`, called at
  `compile-front.chiral:518`), monomorphizes a function-record type built
  once, before the peel; it binds no constant argument, so it covers none of
  §3. §2 omitted it and now carries the row. Band `UNASSIGNED` is right.
- **Check 6 does not apply.** X10 is a compiler pass over the compiler's own
  IR. It adds no primitive that builds, formats, parses, frees, indexes or
  crosses at run time, so no [[banks/attack-position]] shard reaches it. Its
  hazard is a miscompile, held by the value check (`enforcement/N23`, `N43`)
  and `ck-fn`. Residual count is bounded by the call sites, one level, so an
  input program grows the output at most linearly.
- **The roster cell and requirement 7, amended at `560c12d1`.** Requirement 7's
  first half now reads "the shipping path running something besides `fold`"
  (`docs/arcs/emitted-speed-arc.md:306-307`) and matches the design. The cell
  matches on the driver and its size. Its second block, the interprocedural
  constant fact, still stands and question 2 answers it; its
  "meaning-preserving" holds only once `dead` leaves `specialize-raw`. That is
  the session's to carry; this run does not write the arc.

**FIXes made here.**
- §1 cited `.planning/DISPATCH-QUEUE.md:628` for `CI20`, a tier violation; it
  now cites the arc's record of the ruling, `emitted-speed-arc.md:573`.
- §2: a row for `specialize-singletons`, which §2's census left out ("all
  in two files"), and the census sentence names it.
- §2 table: the stale notes on the row's citations (`:264-265`, `:247-250`,
  `:177`) now report the amended row; the status line's "meaning-preserving"
  is flagged against `dead`.
- §2 probe table: ChaCha's small-callee pairs 5 to 6; `read`'s most per callee
  1 to 2; three rows added for peels, non-recursive residuals and redirect
  firings.
- §2 kept-residual notes: the walkers' base test goes for one iteration only;
  ChaCha's 16 include `cx-blocks` and two `s2i-fold` peels; `read`'s 3 are
  `go`'s peel and two `s2i-fold` peels, none in the loop's iterations; the
  sentence saying the redirect reaches `lim` and the comparators replaced by
  the measurement that it reaches neither.
- §2 prior art and §5 question 9: the redirect's precedent was the depth cap
  `GCCPARAMSOPT:266`, which bounds cloning through a changing argument. It now
  cites GCC's pass-through test and edge redirect, `GCCIPACP:5274-5287` and
  `:5213-5220`; the inliner's 40% gains its pin, `GCCPARAMSOPT:249`.
- §4: "It reaches `go`'s `lim` and the two comparator positions" replaced by
  the measured reach, none kept.
- §5: the two findings for the arc reported as carried, with the block still
  in the cell; questions 3 and 9 carry the FLAG marks.
- §6: both rows started `E<next>`, which `pack.py --mint` refuses (it reads
  `| E<NN> |`); the catalog row's class read `compiler pass` and its track
  `emitted-speed`, now `published-pattern` and `SH` as the catalog's rows
  carry; the ledger row put a module key where the state goes and carried no
  title or check, now `| E<NN> | lowering | design | title. Check: … | SH |`,
  the check drawn from §5's own gates.

**FLAGs.**
- **F1, the keep rule keeps first-iteration peels.** 90 of the compiler's 104
  kept residuals, 4 of ChaCha's 16 and all 3 of the neuron loop's bind a
  position the recursion changes, so the residual folds one iteration and
  returns to the original: `go` saves its first iteration in 10,000,000. The
  rule counts primitives and cases removed and weighs no size against them.
  GCC weighs a clone by time saved times call frequency over size added, under
  a threshold (`GCCIPACP:3445-3507`). Question: does the pass keep a peel?
  (a) Yes, as designed: 104, 16 and 3 residuals, 2,135 instructions of copy
  on the compiler. (b) Only a residual whose fold applies on every entry, a
  non-recursive callee or a recursion the redirect closes: 14, 12 and 0 on the
  measured subjects, which leaves the neuron loop untouched. (c) Peels wait for
  `enforcement/N30`'s cost grade, as question 4 already sends the budget.
- **F2, the redirect reaches nothing measured.** Sound, about 25 lines, and it
  fires on no kept residual in any subject under either binding rule.
  Question: is it built now, or cut until a subject needs it? GCC ships it
  (`GCCIPACP:5213-5220`); nothing measured here does. Under F1 (b) it is the
  only way a recursive callee's residual is kept at all.

**Next step.** F1 and F2 to the author, or to `reconcile`; then a DESIGN
re-audit, which mints on PASS. ⚑ 2026-11-18: F1 and F2 ruled (b) at
`records/author-calls.md:765` and `:766` and carried into §4 and §5 questions
3, 4, 9, 15 and 16 (`records/emitted-speed-arc.md` ES-15). The DESIGN
re-audit is next; its probe owes the rounds past the first (question 15),
and its citation pass meets `optimize.chiral` moved since `fcf1c9ae`
(`specialize-raw` now `:258-267`, `#spec` and `dead` at `:266`, `specialize`
`:274-275`) and `back-program-x`'s `prune-fix` now at
`compile-back.chiral:443`.

⚑ **2026-11-08, MO19 landed.** FD-174 (`records/findings.md:5561`) pins GHC's static argument transformation and SpecConstr. On F2: both passes build the redirect as part of the transformation. On F1: the 2007 SpecConstr paper's rule refuses entry-only shapes, which is this design's option (b); SAT pays only when the inliner later inlines the wrapper and GHC ships it off at every level (#9374); SpecConstr's gates are a 2000 size threshold, 3 copies per function halved per nesting level, priced at 3 to 4% code size, and neither pass weighs time saved against size added. The reconcile of F1 and F2 is still the memopts instance's.

## 8. Design re-audit, 2026-11-18

`pipeline-audit` at DESIGN level, at HEAD `65ae032f`, after the revisit of
ES-15 (`records/emitted-speed-arc.md`). **Verdict: PASS.** No author-tier
question stands. The status is `audited`; the mint is the session's step.

**Probe.** One root, `x10-rounds.chiral`, in the session scratchpad
(`/tmp/claude-0/-workspace-chirality/5ac3cc62-1114-4858-b1da-c6a994372da8/scratchpad/x10r/`),
built and run against a `git archive` copy of each commit's `lib/`, `prog/` and
`bin/`, every compile and run under `tools/contain/contain.sh -m 1024 -t 900`,
the largest at a peak of 418 MB. Its pool is the design's seam: `lower-pool`
(`compile-fn`, `fold` per def, `filter-erasable`), then `prune-fix`. It walks
each call under `fold-instr`'s constant environment, binds a constant where it
types against the callee's parameter, builds each distinct pair's residual by
`specialize-raw`'s steps with `fold` alone, and prints every residual's counts
and every call it makes, with that call's binding and the register test's
verdict. The SCCs, the keep rule and the rounds are computed from those lines,
and each round's new pairs are fed back to the root until a round seeds
nothing. At `4a2256d6` (`bin/chirality-bin` sha256 prefix
`17a6769dc042e467f5fc6345`, compiler blob 992,961 B, prefix
`506ad79fd88af6f272a42d62`) it reproduces §2's 1,844 TFns, 840 binding sites,
342 pairs and 104 folding residuals. At `65ae032f` the binary's prefix is
`a2fe716b5717543011fb281d` and the compiler blob is 1,077,110 B, prefix
`c922c3c399687df21604cf26`. ChaCha is `chacha-block` called once from
`compile-main`, the same 17,604 B blob at both commits; `read` is regenerated
from `tools/bench/neuron-loop.sh:65-74` with `LIM=100000` and
`UPDATES=10000000`, over HEAD's `Pool`.

| figure | compiler `4a2256d6` | compiler `65ae032f` | chacha | read |
|---|---|---|---|---|
| TFns in the pool after `prune-fix` | 1,844 | 1,984 | 34 | 16 |
| call sites binding a constant | 840 | 879 | 20 | 3 |
| distinct (callee, binding) pairs | 342 | 366 | 17 | 3 |
| pairs whose fold removes a primitive or a case | 104 | 110 | 16 | 3 |
| kept by question 3's rule with the register test alone | 11 | 12 | 12 | 0 |
| kept by question 3's rule with the redirect as amended here | 16 | 17 | 12 | 0 |
| of those, residuals of recursive callees the redirect closes | 5 | 5 | 0 | 0 |
| folding residuals refused only for a call to another member of their SCC | 3 | 3 | 0 | 0 |
| second round: pairs seeded, and kept | | 0, 0 | 33, 33 | 0, 0 |
| third round: pairs seeded | | | 0 | |
| height of the SCC condensation | 23 | 23 | 8 | 3 |
| instructions in the kept residuals, all rounds | | 106 | 481 | 0 |

**FIXes made here.**
- **The keep count.** §2's probe read a callee as recursive only when it calls
  itself. Three of its 14 recurse through another member of their SCC:
  `parse-arrow` at `proc` 0 and 1, in the parser's SCC of 27, and `read-form*`
  at depth 0, which passes depth 1 to `read-list*`, its SCC's other member.
  Question 3's rule refuses all three, since their recursion returns to the
  original, so the rule as ruled keeps 11 at `4a2256d6` with the register test.
  The rule is the ruling's and the figure is a measurement, so the figure
  moves: §0, §4, §5 questions 1, 3 and 4, and §6 now carry HEAD's counts.
- **The redirect's test.** Question 9 redirected a self-call only when it
  passes each bound position its own parameter register. `:766` builds "the
  recursion closure of the full rule (FD-204)", and FD-204's bearing (a)
  states that closure as "a self-call bringing the constant back goes to the
  copy". GCC's pinned source brings a value by a constant argument as well as
  by a pass-through (`GCCIPACP15:2343-2348`, `:4294`), and redirects every
  self-recursive caller that brings it (`:5209`, `:5260`). Five compiler
  residuals call themselves with a fresh `nil` or `none` at the bound
  position: `build-binders`, `mk-pi`, `scan-fvargs`, `spine-args` and
  `vars-of-kept`. With the value half each folds on every execution and is
  kept; with the register alone each is discarded, and the redirect keeps
  nothing on any subject. The value half is sound by the same induction as the
  register half (§7, "The redirect is sound"): the call's arguments at the
  bound positions equal the binding, so the residual's equation covers it.
  Carried into §4's refinement, question 9 and §6's two rows, with a mutant
  for a register-only test. This is a derivation from the ruling's own
  authority, open to the author's veto.
- **Question 16 and §2.** R1 has a roster row: `enforcement/N84`
  (`docs/arcs/enforcement-arc.md:1691`, under "Roster, rows added 2026-11-18,
  second", `:1685`), another lane's row, open and unminted. Question 16 defers
  to `enforcement/N8` alone (`E18`, `:562`) and names `N84` as the grade
  half's carrier; §2's paragraph and §3 item 8 read the same.
- **Question 15.** The rounds past the first are counted: 0 on the compiler,
  33 on ChaCha, 0 on the neuron loop.
- **Citations moved since `fcf1c9ae`.** `optimize.chiral`: `fold-instr`
  `:99-111`, the `i-call` arm of `rmap-instr` `:213`, `mk-entry` `:248-254`,
  `specialize-raw` `:258-267` with `#spec` and `dead` at `:266`, `specialize`
  `:274-275`. `compile-back.chiral`: `filter-erasable` `:188-197`, the second
  call of `opt-tfns` `:400`, `back-program-x` `:432-450` with its `prune-fix`
  at `:443`. `lib/typing/kernel.chiral:1127` for the application rule.
  `docs/arcs/emitted-speed-arc.md`: requirement 7 `:304-306`, its first half
  `:307-308`, the roster cell `:336`, `CI20`'s record `:574`.
  `docs/definitions/status-ledger.md:234` for the status line. `E264` and
  `E310` are specced, their SPECs `status: audited`. The paragraph on the
  arc's findings now reports the roster cell's two older blocks as carried.

**What holds.**
- Every other citation opened at `65ae032f` says what the design says:
  `optimize.chiral:33`, `:61-67`, `compile-back.chiral:229-237`, `:250-254`,
  `:260-275`, `:278-281`, `ssa.chiral:43`, `qtt.chiral:24-29`, `:65-69`,
  `check.chiral:346`, `mach.chiral:27`, `chacha.chiral:28-29`,
  `keccak-p.chiral:6-7`, `specialize-singleton.chiral:187`,
  `compile-front.chiral:518`, `data.chiral:187`, `:395-400`,
  `catalog.md:199`, `:695`, `:741`, `:747`, `enforcement-arc.md:562`, `:577`,
  `:586`, `:597`, `emitted-speed-arc.md:261-262`, `X3`'s `:311-319`, `X12`'s
  Shape R (`:317`), question 5 (`:363`), table 2 (`:375-386`) and FLAG 2
  (`:566`), `records/author-calls.md:118`, `:556`, `:558`, `:760`, `:765`,
  `:766`, `:780`, `:781`, `records/findings.md` FD-51 §6 `:1218-1227`, FD-64
  `:2037`, `:2091`, `:2097`, `:2100`, FD-174 `:5561`, and the pins
  `GCCIPACP:5213-5220`, `:5274-5287`, `GCCPARAMSOPT:266`, `LLVMFNSPEC:62`,
  `SPCPAPER:737-738`, `:746-747` and `GHCOCCANAL:446`.
- **The fixed point terminates.** A later round seeds a pair only from a call
  that leaves the residual's callee's SCC, and a residual's calls are its
  callee's, so the seeded callee sits strictly lower in the condensation, a
  DAG. A chain of rounds descends it, so the rounds number at most its height,
  23 on the compiler, and each round is finite. Measured, the compiler stops
  after the first round and ChaCha after the second.
- **It is complete against the ruled closure, up to two classes it names.** A
  call inside the SCC that carries a changed constant is unrolling, deferred to
  `enforcement/N32` (question 10). A call that carries the binding to another
  member of the SCC is the closure across an SCC, which GCC can build
  (`GCCIPACP15:5795`) and the ruled words, a copy's self-call, do not reach; it
  is named in question 9 as a limit. Its measured reach is nothing: of the
  three residuals refused only for such a call, `read-form*` carries a changed
  depth, and `parse-arrow`'s chain reaches `parse-arrow-go`, whose call to
  `parse` carries no binding and stays a call into the SCC however the rest
  closes. Two more folding residuals, `digits->i64` and `infer-trow`, are
  refused for a call into their SCC that binds nothing; the probe cannot tell
  whether the binding flows into it, and the rule refuses on the safe side.
- **Growth.** §7's "an input program grows the output at most linearly" was
  the one-level form's and no longer holds: a round can seed a pair per call
  site of each residual the last round kept, so the bound is a product along
  a descending chain. Measured, 106 instructions on the compiler and 481 on
  ChaCha. The track compiles the tree's own source
  (`docs/decisions/decision-scope.md`), and no benefit bar is ruled (`:765`).
- The `uscale` argument, the placement between `prune-fix` (`:443`) and the
  `br-ok` (`:445`) in `back-program-x`, the absence of any driver, keep rule,
  name scheme or redirect in `lib/` (`specialize` is reached by nothing), check
  6's inapplicability, band `UNASSIGNED` and both §6 rows' `| E<NN> |` shape
  stand as §7 found them.

**Outside this file, for the session.** `records/author-calls.md:765` and the
roster cell at `docs/arcs/emitted-speed-arc.md:336` say 14 copies on the
compiler; the cell also cites `optimize.chiral:270-271`, now `:274-275`.
FD-204's bearing (b), "on the measured subjects the full rule keeps what (b)
keeps, 14, 12 and 0", and its §1, which reads a self-call as bringing the
value only by a pass-through, miss the constant argument GCC also counts.

**Next step.** `python3 tools/pack/pack.py emitted-speed/X10 --mint`.
